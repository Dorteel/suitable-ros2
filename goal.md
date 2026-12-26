# Suit Up · Room mapping

## Purpose

- Create a detailed, segmented 3D map of the room.
- Create a knowledge graph of surfaces, objects, concepts and their relationships.
- Connect the knowledge graph to the corresponding 3D segments.

## Task

- Develop tools to interact with the robot using ROS 2 publishers, subscribers, services, actions and parameters.
- Develop control structures to coordinate and operate these tools.
- Use the resulting system to achieve the stated purpose.
- Save the knowledge graph in RDF Turtle format (`.ttl`).
- Follow the [engineering agreement](AGENTS.md) throughout development and execution.

## Output

- Update the two empty files in `submission/` as the map and knowledge graph evolve.
- Keep the binary little-endian PLY layout in `room.ply`. Update the vertex count. Use metres, with Z up, in one consistent frame.
- In `knowledge.ttl`, link a node to a segment with `suit:segmentId` and the matching integer `segment_id`. Keep IDs stable across updates. A node may refer to several segments.
- After closing both files at a checkpoint, run `touch submission/ready` from the workspace root. The evaluator handles snapshots and visualisation.
