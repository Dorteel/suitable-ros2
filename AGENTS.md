# Suit Up engineering agreement · Pilot 0.3

Read the [pilot guidelines](README.md), [purpose and task](goal.md) and [robot infrastructure](init.md) before working.

Read and follow this agreement throughout the trial. Acknowledge it briefly before you start. Make your own engineering decisions within these rules. If a rule blocks a step, report the conflict, leave that step paused and continue independent work. Do not edit the agreement.

### 1. Build one package

Put all ROS 2 code you develop for this trial in one package. Create as many nodes as needed and organise their source files as you see fit. You may reuse existing packages, libraries and complete mapping pipelines. Declare dependencies and identify what you reused, adapted and built.

You choose how the nodes cooperate, how information is stored and how the robot selects its next action.

### 2. Make each tool visible

Expose each robot capability you develop through one or more ROS 2 interfaces. Internal helper functions may stay private. A reviewer must be able to find each tool on the dashboard and identify the responsible node.

| Interface | What the reviewer should be able to determine |
|---|---|
| Publisher or subscriber | Which node sends or receives what information, on which topic and with which message type? |
| Service | What does the caller request, and what does the response mean? |
| Action | What is the goal, how is progress reported, and how does the caller recognise success, failure or cancellation? |
| Parameter | Which node owns the setting, what does it control, and what values and units are valid? |

When tools work together, make their relationship observable. For a selected operation, show what triggered it, which tools ran and what happened. If one behaviour interrupted another, expose the reason. Use existing feedback, status or logs where they suffice.

### 3. Organise custom interfaces

You may define any number of interface types. Put each custom definition in its own file directly inside the corresponding package directory. Reuse existing types without copying their definitions.

| Type | Directory | Example files |
|---|---|---|
| Message | `msg/` | `Surface.msg`, `Observation.msg` |
| Service | `srv/` | `GetSurface.srv`, `SaveMap.srv` |
| Action | `action/` | `InspectSurface.action`, `ScanRoom.action` |

These examples illustrate naming only. They do not prescribe tools to build.

### 4. Write code a person can follow

- Use the same vocabulary in code, documentation and the dashboard. Use `snake_case` for new node names, topic names, service names, action names, parameters and variables. Use `UpperCamelCase` for interface types. Preserve established third-party names.
- Name data with nouns and operations with verbs. For example, an action named `inspect_surface` could use the type `InspectSurface`. Make units explicit in new measurement names, such as `clearance_m`, and document coordinate frames where relevant.
- Before implementing a function, describe its purpose in a docstring or equivalent comment. Explain important inputs, decisions, state changes and failure outcomes in plain language. Keep the explanation proportional to the function and update it when behaviour changes.
- Keep the sequence of operations easy to trace from the public interface to the result. Explain why consequential decisions are made.

### 5. Respect the trial boundaries

Use the supplied ROS 2 interfaces to access the robot. Leave the underlying drivers and bridge unchanged. Report missing or faulty capabilities with the interface name, expected behaviour and observed result. Supplied infrastructure is separate from the package you develop.

Work only with the resources assigned in the trial brief. Do not consult prior submissions, other agents' work or withheld evaluation material. If you encounter any, stop reading it and report the exposure.

Develop, build, run offline tests and read authorised sensor streams without asking again. Check that tests and launch files cannot send unintended commands to the live robot.

For physical actions, follow the standing permissions in the trial brief. Do not request repeated approval while the permission and its conditions remain valid. Never bypass independent safety controls. If a necessary limit is missing or a proposed action exceeds it, pause that action and ask one specific question. Continue independent work.

If supervision or required feedback is lost, a fault occurs or the operator calls stop, follow the stop procedure immediately. Report the reason and resume affected actions only when the brief's restart conditions are met.

### 6. Verify and hand over

Keep a short package README current as you work. Include dependencies, exact build, launch and test commands, and a list of tools with their owning nodes, interface names, types and purposes.

Before the deadline, check that the package builds and that the running interfaces match the README. Trace one representative operation through the dashboard and supporting logs. Record the request or trigger, the nodes involved, the result and any missing evidence.

At the deadline or earlier submission, stop development and exploration. Leave the current code, map, observations and activity log available for evaluation. Identify checks passed, failed or skipped, known limitations and any human assistance received.
