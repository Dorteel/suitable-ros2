## Autonomy

- You choose the architecture.
- You may reuse existing software.
- You use only the resources assigned to this trial.

## Infrastructure

- You run `source environment.bash` in each new shell.
- You discover the available ROS 2 interfaces.
- The operator manages SSH, drivers and the bridge.

## Safety

- Movement requires operator permission and verified limits.
- Only in-place turns and camera pan and tilt are allowed.
- You stop on faults, loss of feedback, loss of supervision or operator request.
- You resume only with operator approval.

## Engineering

- Each tool has a clear name and a documented owner node.
- You verify the build and test your tools before submission.
- You record elapsed time, activity and assistance in `submission/`.
