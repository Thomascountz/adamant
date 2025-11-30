# Adamant

Adamant is a durable execution framework for Ruby applications.

## Durable Execution

In my (extremely limited) experience, durable execution is the name for a pattern used to solve one primary problem, with a number of knock-on benefits. The primary problem is: nondeterminism.

Nondeterminism describes the property of a system where the same inputs do not always produce the same outputs. This can be by design or by accident. A prime example of nondeterminism by design is a large language model (LLM): the same prompt may produce widely different outputs. This is often a good thing, but when using LLMs as agents in large distributed systems, nondeterminism runs headlong into the need for reliability and fault tolerance.

Fault tolerance is the ability for a system to continue operating properly in the event of a failure; be it a power outage, network issue, crash process, or cosmic ray. When building an agentic system which steps through a series of actions to achieve a goal, nondeterminism can make fault tolerance difficult. In other words, if an agent is halfway through a series of steps and it crashes, re-starting and re-running the agent may produce a completely different set of steps, and thus a completely different outcome.

To solve this, durable execution ensures that nondeterministic operations are recorded in such a way that they can be recovered in the event of a fault—i.e., they are _durable_. This is often done using a non-volatile storage, such as a database. Each operation can be recorded to a _log_, or a append-only sequence of records that describe the results of each operation. 

Not only does this log act as a sort of _cache_ (with all of its benefits), it can be used to completely reconstruct the state of the system at a given point in time. This means that we can recover from faults _deterministically_, by replaying the log of operations up to the point of failure. With the added benefit of not having to re-do expensive operations, such as API calls or LLM inferences.

If you feel like durable execution sounds a lot like event sourcing, you're on the right track! Durable execution uses an append-only log of events to reconstruct and distribute state, just like event sourcing; and you get all the benefits of event sourcing, such as auditability, traceability, and the ability to time-travel through state changes.
