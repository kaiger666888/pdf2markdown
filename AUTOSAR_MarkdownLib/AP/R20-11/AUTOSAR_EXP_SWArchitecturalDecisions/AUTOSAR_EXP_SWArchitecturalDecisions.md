Software Architectural Decisions

<span id="page-0-0"></span>**Document Title** Explanation of Adaptive Platform

**Document Change History**

1 of 18 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 983

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 18 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-3-0) 4

[2 Definition of Terms and Acronyms](#page-4-0) 5

[3 Related Documentation](#page-5-0) 6

[4 Overview](#page-6-0) 7

[5 Architectural Decisions](#page-7-0) 8

[5.6 Responsibilities of State Management, Execution Management, and](#page-12-0)

[5.1 Dynamic memory allocation](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . 8 [5.2 Making Adaptive Runtime classes final](#page-8-0) . . . . . . . . . . . . . . . . . . 9 [5.3 Usage of out parameters](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.4 Usage of named constructors for exception-less object creation](#page-10-0) . . . . 11 [5.5 Introduction of a monotonic clock API](#page-11-0) . . . . . . . . . . . . . . . . . . . 12

[Platform Health Management](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . 13

[5.7 Use of local proxy objects for shared access to objects](#page-15-0) . . . . . . . . . 16

3 of 18 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

[1.1 Objectives](#page-3-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 [1.2 Scope](#page-3-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4

[2.1 Acronyms and Abbreviations](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2 Definition of Terms](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Table of Contents**

This explanatory document provides additional information on architectural decisions

The main objective of this document is to provide a **documentation of architectural decisions** made for the AUTOSAR Adaptive Platform to make such decisions comprehensible and reviewable in the future and ultimately get a more maintainable standard.

This document covers decisions made for the software architecture of the AUTOSAR Adaptive Platform. The main audience of this document are architects of the AU-

4 of 18 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

TOSAR Adaptive Platform as well as members of other working groups.

<span id="page-3-0"></span>**1 Introduction**

<span id="page-3-1"></span>**1.1 Objectives**

<span id="page-3-2"></span>**1.2 Scope**

made for the AUTOSAR Adaptive Platform standard.

<span id="page-4-0"></span>**2 Definition of Terms and Acronyms**

API Application Programming Interface

STL Standard Template Library

Adaptive Application See [\[1,](#page-17-0) AUTOSAR Glossary].

Process See [\[1,](#page-17-0) AUTOSAR Glossary].

Thread See [\[1,](#page-17-0) AUTOSAR Glossary].

overview.

overview.

overview.

overview.

Execution Management A Functional Cluster. See [\[2,](#page-17-1) EXP\_SWArchitecture] for an

Functional Cluster A logical group of functionality within the AUTOSAR Adaptive

Platform Health Management A Functional Cluster. See [\[2,](#page-17-1) EXP\_SWArchitecture] for an

State Management A Functional Cluster. See [\[2,](#page-17-1) EXP\_SWArchitecture] for an

Watchdog An external component that supervises execution of the AU-

5 of 18 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

Software Cluster See [\[1,](#page-17-0) AUTOSAR Glossary] and [\[2,](#page-17-1) EXP\_SWArchitecture].

Platform. Functional Clusters are the subject of the individual specification documents that make up the AUTOSAR Adaptive Platform standard. See [\[2,](#page-17-1) EXP\_SWArchitecture] for an overview of all Functional Clusters in the AUTOSAR Adaptive Platform.

TOSAR Adaptive Platform. See [\[2,](#page-17-1) EXP\_SWArchitecture] for an

<span id="page-4-1"></span>**2.1 Acronyms and Abbreviations**

**Abbreviation / Acronym Description**

**Term Description**

<span id="page-4-2"></span>**2.2 Definition of Terms**

<span id="page-5-0"></span>**3 Related Documentation**

EXP\_SWArchitecture].

This document provides an overview of the architectural decisions that have been made for the AUTOSAR Adaptive Platform and their rationale. A high-level overview of the current AUTOSAR Adaptive Platform architecture is provided in [\[2,](#page-17-1)

6 of 18 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

This chapter provides and overview of the organization and structure of decisions listed

A list of architectural clusters that are affected by the decision.

States if the decision has an direct impact on existing applications.

the future and check if some assumptions probably no longer hold.

reference points for future reviews of the decision.

than the decision that has been made.

Lists requirements related to the decision.

**Alternatives** Lists the alternatives that were considered and a rationale why they are worse

7 of 18 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

The decision itself. Impact or direct consequences (for example, changes to interfaces) of the decision are not documented in the normal case. Changes are requested during the roll-out process after the decision has been made.

Lists the assumptions that have been made before making the decision itself. These assumptions are documented in order to be able to review decisions in

Provides an overview of the constraints that were identified to have an impact on possible solutions. The constraints are also documented in order to be

in this document. All decisions are organized in a table as described below.

**Date of approval** Date when the decision has been approved by CF-CCB.

**Rationale** A rationale for the decision.

**Category** Category of the decision.

**Remarks** Lists remarks on the decisions.

<span id="page-6-0"></span>**4 Overview**

**Decision**

**Architectural cluster**

**Application affected**

**Assumptions**

**Constraints**

**Related requirements**

<span id="page-7-0"></span>**5 Architectural Decisions**

<span id="page-7-1"></span>**5.1 Dynamic memory allocation**

API.

systems.

classes.

Platform standard.

**Date of approval** 2020-09-15

tive Platform.

**Decision**

**Rationale**

This chapter lists architectural decisions that have been made for the AUTOSAR Adap-

The use of dynamic memory allocation by Adaptive Applications and Functional Clusters is allowed and assumed upon designing the AUTOSAR Adaptive

The use of dynamic memory allocation is essentially indispensable as the AUTOSAR Adaptive Platform standard employs C++ as the language for its

As the AUTOSAR Adaptive Platform standard will be used in safety-related systems, dynamic memory allocation can cause non-deterministic behavior.

allocation/de-allocation processing time. Memory allocators designed for non-safety-critical systems often exhibit such issues, as they are more or less designed for memory efficiency and/or average processing performance. These issues can be controlled by using deterministic memory allocators. Memory allocation is a well-studied area and various techniques have been reported (Refer to references below for some examples). Multiple AUTOSAR partners within the architecture group reportedly have such deterministic memory allocators implemented and have been used in mass-production

Note that such allocators should replace the default malloc()/free() implementations provided in the standard C library, that sits underneath the C++ runtime library providing new()/delete() and also STL that AUTOSAR Adaptive Platform also uses. This frees applications from providing its own custom deterministic allocators and installing it to custom-allocator-aware

Please refer to [\[3\]](#page-17-2), [\[4\]](#page-17-3), [\[5\]](#page-17-4), and [\[6\]](#page-17-5) for further information on memory

fragmentation and memory allocation in real-time systems. 5

8 of 18 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

Two typical issues are the fragmentation and non-deterministic

4

• Communication Management

• Execution Management • Time Synchronization

• Diagnostic Management

• Log and Trace • Cryptography

• State Management

• Network Management

• Platform Health Management

• Identity and Access Management

• Update and Configuration Management

**Constraints** During certain phases of the runtime determinism is required. These are the

run complex code during these phases.

**Decision** Adaptive Runtime types shall use the final specifier unless they are

5

9 of 18 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

Platform vendors and/or compiler vendors can replace the default memory allocation/deallocation functions to use deterministic versions of those functions during critical phases of the runtime when such determinism is required for

phases in which the allocators need to be replaced with deterministic versions.

• Disallow dynamic memory allocation during certain phases of the

• [\[RS\\_AP\\_00129\]](#page-0-0) Public types defined by functional clusters shall be designed to allow implementation without dynamic memory allocation

• Not using dynamic memory allocation is not an alternative for using C++.

runtime in which determinism is required. This makes it very difficult to

• Adaptive Core

• Persistency

• REST

**Architectural cluster**

**Application affected**

**Assumptions**

**Alternatives**

**Related requirements**

**Category** Safety

**Remarks** No remarks.

**Date of approval** 2020-09-15

No

safety purposes.

<span id="page-8-0"></span>**5.2 Making Adaptive Runtime classes final**

meant to be used as a base class.

4

• Communication Management

• Execution Management • Time Synchronization

• Diagnostic Management

Adaptive Applications class hierarchy.

• Platform Health Management

**Assumptions** A clear expression of the intended design of the public AUTOSAR Runtime for

The alternative is to have a code review of the application code using AUTOSAR types. This is far out-of-scope of AUTOSAR wherefore it is not a

• [\[RS\\_AP\\_00140\]](#page-0-0) Usage of "final specifier" in ara types

**Decision** Out parameters can be used for in-place modifications but shall not be used for

performance and to avoid explicit memory management." 5

10 of 18 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

C++ Core Guidelines [\[7\]](#page-17-6): "F.20: For "out" output values, prefer return values to output parameters. [...] A return value is self-documenting, whereas a & could be either in-out or out-only and is liable to be misused. This includes large objects like standard containers that use implicit move operations for

avoid problems such as

• Adaptive Core

• Persistency

• Log and Trace • Cryptography

• REST

Making classes final that are not intended to be used as base class

• to derive from a class that is not prepared for sub-classing,

expresses the design (in particular the class hierarchy) more explicit. This will

• to inadvertently create a new virtual function instead of overwriting a function from the base class due to a slightly different signature.

**Rationale**

**Architectural cluster**

**Application affected**

**Alternatives**

**Related requirements**

**Rationale**

**Category** None

**Remarks** No remarks.

**Date of approval** 2020-09-15

No

<span id="page-9-0"></span>**5.3 Usage of out parameters**

**Constraints** No constraints were identified.

real alternative.

returning values.

Harmonized look and feel.

4

**Assumptions** Dynamic memory allocation is allowed for all cases in which the APIs are used,

receive that buffer as a non-const in/out parameter.

• [\[RS\\_AP\\_00141\]](#page-0-0) Usage of out parameters

**Decision** Exceptionless functions for creation of objects which returns an

undefined results.

• Adaptive Core

• Persistency

• REST

• Communication Management

• Execution Management • Time Synchronization

• Platform Health Management

5

11 of 18 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

<span id="page-10-0"></span>**5.4 Usage of named constructors for exception-less object cre-**

ara::core::Result should use the "named constructor idiom".

token type cannot be referred to in any other way.

tricky if multiple resources need to be acquired.

Disadvantages of constructor token approach are avoided as follows:

• The constructor token type is an implementation detail of a Class and should thus not be specified, or even accessible from outside. This makes the use of auto for obtaining a token mandatory because the

• Moving the token's content to the SomeClass instance has to be done very carefully to fulfill the always-successful guarantee, which can be

• The token object is "destroyed" by std::move-ing its value into the SomeClass constructor (actually, it is to be in a "valid" but unspecific state according to the C++ standard), but it is easily possible to mistakenly use it again for attempting to create another instance, with

5

even when running time critical safety related code including ASIL D.

In/out parameters, i.e. modifying an already existing parameter within a function is allowed. For example, a function that clears or writes to a buffer should

• Persistency

**Architectural cluster**

**Application affected**

**Constraints**

**Related requirements**

**Rationale**

**Architectural cluster**

**ation**

**Category** None

**Remarks** No remarks.

**Date of approval** 2020-10-06

No

**Alternatives** No alternatives were considered.

4

• Update and Configuration Management

described in the rationale of this decision.

used in an exception-less design.

No related requirements.

<span id="page-11-0"></span>**5.5 Introduction of a monotonic clock API**

clock with higher accuracy).

a basis.

accuracy.

represents the power-up time of the machine.

• Identity and Access Management

• Diagnostic Management

• Log and Trace • Cryptography

**Category** Safety

**Remarks** No remarks.

**Date of approval** 2020-10-20

Yes

**Assumptions** No assumptions were made. **Constraints** No constraints were identified.

**Application affected**

**Alternatives**

**Related requirements**

**Decision**

**Rationale**

• State Management

• Network Management

4

• Constructor token approach. It was not considered due to the drawbacks

• Regular constructor calls. Regular constructor calls were not considered because regular constructors may throw exceptions and thus cannot be

The AUTOSAR Runtime for Adaptive Applications shall provide its own monotonic std::chrono::SteadyClock representing the power-up time of the machine. The accuracy of this clock is defined by the platform vendor. The accuracy of this clock could be used as a characteristic value of the platform so that the projects could check whether this clock meets the project-specific requirements (e.g. time synchronization requires typically a

The system start of the machine defines the epoch of the clock. So this clock

Functional Clusters dealing with timestamps or clocks should use this clock as

The timestamps used in the time synchronization cluster should be based on std::chrono. Time synchronization requires a monotonic clock with special

5

12 of 18 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

4

The time synchronization cluster is typically a daemon-based architecture due to a single communication endpoint of the time sync messages. A standardized clock with a special accuracy as a common basis is required to synchronize the

The used clock could also be passed as a template argument. But a standardized clock with a special accuracy as a common basis is required

anyway in case the time synchronization cluster is daemon based.

<span id="page-12-0"></span>**5.6 Responsibilities of State Management, Execution Manage-**

State Management, Execution Management, and Platform Health Management are the fundament/basis of the AUTOSAR Adaptive Platform. A failure in either State Management, Platform Health Management, or Execution Management process will typically lead to stop triggering the

Triggering of a Machine reset as a last resort should not be an option at all in case of a failing of an Adaptive Application supervision (i.e. apart from Operating System / Execution Management / State Management / Platform Health Management). A supervision failure in an Adaptive Application shall be reported to State Management. State Management may forward this failure based on the criticality to Platform Health Management to wrongly trigger or stop triggering the serviced watchdog.

watchdog. Platform Health Management supervises State Management and Execution Management. Platform Health Management controls the watchdog and is thus in turn supervised by the

Platform Health Management performs a logical supervision of checkpoints within a process or between processes within a Function Group. Platform Health Management reports any supervision failures to State Management. State Management is responsible to perform recovery actions including a switch of the Function Group State, by delegating to the Adaptive Application, or, as a last resort, by advising Platform Health 5

5

13 of 18 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

• Adaptive Core

daemon with the library.

No related requirements.

hardware watchdog.

**ment, and Platform Health Management**

• Execution Management • Time Synchronization

**Architectural cluster**

**Application affected**

**Assumptions**

**Alternatives**

**Related requirements**

**Decision**

**Category** None

**Remarks** No remarks.

**Date of approval** 2020-10-27

Yes

**Constraints** No constraints were identified.

4

Group State change) to restart processes even in the

does not have a direct interface to Execution Management.

for non safety-critical applications.

be removed.

Management.

• Execution Management

• State Management

starting processes).

Management

Platform.

• Platform Health Management

well.

Yes

**Constraints** No constraints were identified.

**Rationale**

**Architectural cluster**

**Application affected**

**Assumptions**

**Alternatives**

**Category** Safety

4 Management to perform a hardware reset. Platform Health Management is intended for supervision of safety-critical processes. Thus, Platform Health Management is an optional part of the AUTOSAR Adaptive Platform

Processes shall never be restarted on their own because they may have unknown runtime dependencies. The relation between a Process and a Function Group is comparable to the relation between a thread and a process. State Management should always trigger a request (Function

simplistic/non-dependent cases. Thus, Platform Health Management

The chosen solution leads to a simpler design of Platform Health

The unrecoverable state interface of Platform Health Management shall

Management with a single and well-defined responsibility. The chosen solution also adheres to the single responsibility principle for State Management (control system state) and Execution Management (control processes) as

Recovery actions can be added by extension (open-closed principle) to State Management. There is no need to modify or configure Platform Health

• State Management is a mandatory part of the AUTOSAR Adaptive

• Alternative 1 - Failure recovery coordinated by Platform Health

coordinates the recovery in the following manner:

5

14 of 18 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

Recovery in case of a systematic failure is coordinated by Platform Health Management. Several components (Adaptive Application, Execution Management, State Management, watchdog) are involved based on priorities. Platform Health Management

5

• Performance impact / delay of indirect reporting of supervision failures to an Adaptive Application via State Management is negligible in comparison to execution of reasonable recovery actions (such as

Supervision failures may be handled by an Adaptive Application as well if State Management chooses to delegate recovery to the Adaptive Application.

4

to recover

State

to recover

to recover

the Machine

actions.

**Remarks**

4 1. Platform Health Management asks the Adaptive Application

2. In case of failure, Platform Health Management asks Execution Management to restart failed processes

4. In case of failure, Platform Health Management stops

Alternative 1 was not considered due to not adhering to the single responsibility principle because several components are responsible for recovery actions. This solution would also require Platform Health Management to have application knowledge because it has to determine the appropriate Function Group State in step 3. Restarting single processes may not be appropriate (step 2) due to runtime dependencies.

Recovery in case of a systematic failure is coordinated by Platform Health Management and State Management. Several components (Adaptive Application, Execution Management, watchdog) are involved based on priorities. Platform Health Management and State Management coordinate the recovery in the following manner: 1. Platform Health Management asks the Adaptive Application

2. In case of failure, Platform Health Management asks State Management to coordinate recovery by restarting the application 3. State Management asks Execution Management to change

4. In case of failure, State Management asks Adaptive Application

5. In case step 2 failed due to application dependencies, Platform Health Management stops triggering the watchdog and resets

Alternative 2 was not considered due to not adhering to the single responsibility principle because Platform Health Management and State Management share responsibility for coordinating recovery

• According to ISO 26262, it has to be ensured that a reaction is triggered after a safety-relevant failure occurred. Therefore, Platform Health Management shall make sure that State Management receives the notification on a detected failure even if they communicate via an unreliable communication channel, for example, an inter-process communication mechanism. To achieve this, Platform Health Management should implement a timeout monitoring. If no response by 5

state / switch to degraded state or safe state

5

15 of 18 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

triggering the watchdog and resets the Machine

unrecoverable state (not yet fully defined)

• Alternative 2 - Distributed failure recovery

3. In case of failure, Platform Health Management asks State Management to recover by switching the Function Group

5. In case of failure, Platform Health Management switches to

4

reaction via hardware Watchdog.

No related requirements.

**Related requirements**

**Rationale**

**Date of approval** 2020-10-27

1

4 State Management is received after a configurable timeout and number of tries, Platform Health Management shall trigger a

configuration of Platform Health Management included rules for monitoring (PhmSupervision), arbitration and recovery actions. With this decision, Platform Health Management is only responsible for monitoring. The rules for monitoring (PhmSupervision) are unaffected. However, the responsibilities for arbitration and recovery actions are moved to State Management. In the current design, State

Management is a piece of project-specific, coded software with only little configuration. The configuration for State Management should be extended to support arbitration and recovery actions as well. This will allow to validate such configurations based on standardized rules which

• For release R19-11 of the AUTOSAR Adaptive Platform, the

is extremely hard to achieve on source code level.

instance(s) via the AUTOSAR Runtime for Adaptive Applications interface.

An example for the use of a local proxy object by the caller is the following:

<sup>6</sup> KeyValueStorage kvs = std::move(kvsRes).Value(); <sup>7</sup> auto keyRes = kvs.GetAllKeys(); // Value semantics

Local proxy objects hide the implementation details of the shared access. The AUTOSAR Runtime for Adaptive Applications interface shall return a proxy object by value. The caller shall use the object as a local proxy for subsequent communication. Return by value is the most straightforward way to return data. This decision enforces harmonization of the AUTOSAR Runtime for Adaptive Applications interface. Stack vendors may freely choose how to implement the

<span id="page-15-0"></span>**5.7 Use of local proxy objects for shared access to objects**

**Decision** Local proxy object(s) shall be used to provide shared access to object

shared access inside the proxy class.

<sup>3</sup> Result<KeyValueStorage> kvsRes

<sup>4</sup> = KeyValueStorage::Create(KVS\_ID);

<sup>10</sup> return {std::move(kvsRes).Error()};

5

16 of 18 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

<sup>2</sup> Result<void> myFunc() {

<sup>5</sup> if (kvsRes) {

<sup>8</sup> // ... <sup>9</sup> } else {

<sup>11</sup> } <sup>12</sup> }

4

• Communication Management

• Execution Management • Time Synchronization

• Diagnostic Management

• Log and Trace • Cryptography

• State Management

• Network Management

• Platform Health Management

• Identity and Access Management

• Update and Configuration Management

**Alternatives** The alternative of using proxy classes is the usage of handles. These handles

• [\[RS\\_AP\\_00135\]](#page-0-0) Avoidance of shared ownership

17 of 18 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

would however reveal the implementation details of the shared access.

• Adaptive Core

• Persistency

• REST

**Architectural cluster**

**Category** None

**Remarks** No remarks.

Yes

**Assumptions** No assumptions were made. **Constraints** No constraints were identified.

**Application affected**

**Related requirements**

**References**

<span id="page-17-0"></span>[1] Glossary

AUTOSAR\_TR\_Glossary

[tion\\_and\\_Fragmentation](https://www.researchgate.net/publication/295010953\hskip 0em{}_Dynamic\hskip 0em{}_Memory\hskip 0em{}_Allocation\hskip 0em{}_and\hskip 0em{}_Fragmentation)

<span id="page-17-6"></span>[7] C++ Core Guidelines

AUTOSAR\_EXP\_SWArchitecture

<span id="page-17-1"></span>[2] Explanation of Adaptive Platform Software Architecture

<https://static.lwn.net/images/conf/rtlws-2011/proc/Jianping.pdf>

<span id="page-17-4"></span>[5] TLSF: a new dynamic memory allocator for real-time systems

[https://www.researchgate.net/publication/295010953\\_Dynamic\\_Memory\\_Alloca-](https://www.researchgate.net/publication/295010953\hskip 0em{}_Dynamic\hskip 0em{}_Memory\hskip 0em{}_Allocation\hskip 0em{}_and\hskip 0em{}_Fragmentation)

<https://github.com/isocpp/CppCoreGuidelines/blob/master/CppCoreGuidelines.md>

18 of 18 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

<span id="page-17-2"></span>[3] Dynamic Memory Allocation and Fragmentation

<span id="page-17-3"></span>[4] Dynamic Memory Allocation on Real-Time Linux

<https://doi.org/10.1109/EMRTS.2004.1311009>

<span id="page-17-5"></span>[6] The Memory Fragmentation Problem: Solved? <https://doi.org/10.1145/286860.286864>