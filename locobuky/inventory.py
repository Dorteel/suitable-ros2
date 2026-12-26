"""Read ROS 1 registrations and ROS 2 endpoints. Never publish or save images."""
import os
import socket
import sys
import time
import xmlrpc.client
from collections import Counter
import rclpy
from rclpy.qos import qos_profile_sensor_data, QoSProfile, DurabilityPolicy
from sensor_msgs.msg import CameraInfo, Image, JointState
from nav_msgs.msg import Odometry
from tf2_msgs.msg import TFMessage

socket.setdefaulttimeout(5)
master = xmlrpc.client.ServerProxy(os.environ['ROS_MASTER_URI'])
def query(method):
    code, msg, data = getattr(master,method)('/suitable_inventory')
    if code != 1:
        raise RuntimeError(msg)
    return data

publishers, subscribers, services = map(dict,query('getSystemState'))
types = dict(query('getTopicTypes'))
prefix = '/locobuky/'
commands = [prefix+s for s in ('head/pan','head/tilt','mobile_base/commands/velocity')]
bridge = '/locobot_camera_bridge'
rclpy.init()
node = rclpy.create_node('suitable_inventory',enable_rosout=False,start_parameter_services=False)
def wait(seconds):
    end = time.monotonic()+seconds
    while time.monotonic() < end:
        rclpy.spin_once(node,timeout_sec=.1)

wait(2)
if '--before' in sys.argv:
    if bridge in {n for group in (publishers,subscribers) for names in group.values() for n in names} or any(
            name == bridge[1:] for name in node.get_node_names()):
        sys.exit('Another bridge is registered. Inspect it before starting a second one.')
    if any(node.count_publishers(t) or publishers.get(t) for t in commands):
        sys.exit('Command publishers already exist. Check them before starting the bridge.')
    sys.exit(0)

sensors = {prefix+name:kind for name,kind in [
    ('camera/color/image_raw',Image),('camera/depth/image_rect_raw',Image),
    ('camera/color/camera_info',CameraInfo),('camera/depth/camera_info',CameraInfo),
    ('head/joint_states',JointState),('mobile_base/odom',Odometry),
    ('gripper/joint_states',JointState),('dynamixel/joint_states',JointState)]}
sensors.update({'/tf':TFMessage,'/tf_static':TFMessage})
samples = Counter()
edges = set()
stamps = {}
def count(topic,msg):
    samples[topic]+=1
    if isinstance(msg,TFMessage):
        edges.update((t.header.frame_id,t.child_frame_id) for t in msg.transforms)
    else:
        stamp=msg.header.stamp
        stamps.setdefault(topic,set()).add((stamp.sec,stamp.nanosec))

for topic,kind in sensors.items():
    qos = QoSProfile(depth=100,durability=DurabilityPolicy.TRANSIENT_LOCAL) if topic=='/tf_static' else qos_profile_sensor_data
    node.create_subscription(kind,topic,lambda msg,t=topic:count(t,msg),qos)
wait(6)
graph = sorted(node.get_topic_names_and_types())
names = sorted(set(publishers)|set(subscribers))
print('# LoCoBuky topic inventory\n')
print('A six-second sample before the experiment. Counts refer to received messages. Command routes were inspected without moving the robot.\n')
print('## ROS 2 workstation\n')
print(f'{len(graph)} topics on domain {os.environ.get("ROS_DOMAIN_ID", "0")}.\n')
print('| Topic | Type | Observation |\n|---|---|---|')
for topic,kinds in graph:
    if topic in sensors:
        value=f'{samples[topic]} received' if samples[topic] else 'No data'
    elif topic in commands:
        value='Command route present' if subscribers.get(topic) and node.count_subscribers(topic) else 'Missing consumer'
    elif topic.startswith(prefix+'gripper/'):
        value='Gripper driver offline'
    else:
        value='Middleware'
    print(f'| `{topic}` | `{", ".join(kinds)}` | {value} |')
print('\n### Observed transforms\n')
for parent,child in sorted(edges):
    print(f'- `{parent}` → `{child}`')
print('\n## ROS 1 robot\n')
print(f'{len(names)} topics including subscriber-only endpoints. Counts include bridge registrations.\n')
print('| Topic | Type | Publishers | Subscribers |\n|---|---|---:|---:|')
for name in names:
    print(f'| `{name}` | `{types.get(name,"unknown")}` | {len(publishers.get(name,[]))} | {len(subscribers.get(name,[]))} |')
issues = []
for t in ('camera/color/image_raw','camera/color/camera_info','head/joint_states','mobile_base/odom'):
    if len(stamps.get(prefix+t,()))<2:
        issues.append('Missing advancing feedback on '+t)
for t in commands:
    if node.count_publishers(t) or set(publishers.get(t,[]))!={bridge}:
        issues.append('Unexpected command publisher state on '+t)
    if node.count_subscribers(t)!=1 or not subscribers.get(t):
        issues.append('Check command route on '+t)
node.destroy_node()
rclpy.shutdown()
if issues:
    sys.exit('\n'.join(issues))
