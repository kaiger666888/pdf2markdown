• Added architectural decisions made

• Updated the list of affected functional

for release R21-11

clusters

• Initial release

Software Architectural Decisions

**Document Title** Explanation of Adaptive Platform

**Document Change History**

1 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 983

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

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

[5.10 Assert that only APIs from properly initialized functional clusters can](#page-18-0)

[5.11 Provide only interfaces that are intended to be used by AUTOSAR ap-](#page-19-0)

[5.17 Platform-independent development of Software Clusters of category](#page-25-1)

[5.1 Dynamic memory allocation](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . 8 [5.2 Making Adaptive Runtime classes final](#page-8-0) . . . . . . . . . . . . . . . . . . 9 [5.3 Usage of out parameters](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.4 Usage of named constructors for exception-less object creation](#page-10-0) . . . . 11 [5.5 Introduction of a monotonic clock API](#page-11-0) . . . . . . . . . . . . . . . . . . . 12

[Platform Health Management](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . 13

[be called](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

[plications and other Functional Clusters](#page-19-0) . . . . . . . . . . . . . . . . . 20

[APPLICATION\\_LAYER](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26

[5.18 Harmonized logging / tracing](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . 27

3 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

[5.12 AUTOSAR should follow the C++ Core Guidelines](#page-20-0) . . . . . . . . . . . 21 [5.13 Harmonized error handling for lost daemon connection](#page-21-0) . . . . . . . . . 22 [5.14 Granularity of diagnostics](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [5.15 Faults inside constructor](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [5.16 Restart granularity](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26

[5.7 Use of local proxy objects for shared access to objects](#page-15-0) . . . . . . . . . 16 [5.8 Harmonized production errors](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . 17 [5.9 Default arguments are not allowed in virtual functions](#page-17-0) . . . . . . . . . . 18

[1.1 Objectives](#page-3-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 [1.2 Scope](#page-3-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4

[2.1 Acronyms and Abbreviations](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2 Definition of Terms](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Table of Contents**

This explanatory document provides additional information on architectural decisions

The main objective of this document is to provide a **documentation of architectural decisions** made for the AUTOSAR Adaptive Platform to make such decisions comprehensible and reviewable in the future and ultimately get a more maintainable standard.

This document covers decisions made for the software architecture of the AUTOSAR Adaptive Platform. The main audience of this document are architects of the AU-

4 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

TOSAR Adaptive Platform as well as members of other working groups.

<span id="page-3-0"></span>**1 Introduction**

<span id="page-3-1"></span>**1.1 Objectives**

<span id="page-3-2"></span>**1.2 Scope**

made for the AUTOSAR Adaptive Platform standard.

<span id="page-4-0"></span>**2 Definition of Terms and Acronyms**

API Application Programming Interface

STL Standard Template Library

Adaptive Application See [\[1,](#page-28-0) AUTOSAR Glossary].

Process See [\[1,](#page-28-0) AUTOSAR Glossary].

Thread See [\[1,](#page-28-0) AUTOSAR Glossary].

overview.

overview.

overview.

overview.

Execution Management A Functional Cluster. See [\[2,](#page-28-1) EXP\_SWArchitecture] for an

Functional Cluster A logical group of functionality within the AUTOSAR Adaptive

Platform Health Management A Functional Cluster. See [\[2,](#page-28-1) EXP\_SWArchitecture] for an

State Management A Functional Cluster. See [\[2,](#page-28-1) EXP\_SWArchitecture] for an

Watchdog An external component that supervises execution of the AU-

5 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

Software Cluster See [\[1,](#page-28-0) AUTOSAR Glossary] and [\[2,](#page-28-1) EXP\_SWArchitecture].

Platform. Functional Clusters are the subject of the individual specification documents that make up the AUTOSAR Adaptive Platform standard. See [\[2,](#page-28-1) EXP\_SWArchitecture] for an overview of all Functional Clusters in the AUTOSAR Adaptive Platform.

TOSAR Adaptive Platform. See [\[2,](#page-28-1) EXP\_SWArchitecture] for an

<span id="page-4-1"></span>**2.1 Acronyms and Abbreviations**

**Abbreviation / Acronym Description**

**Term Description**

<span id="page-4-2"></span>**2.2 Definition of Terms**

<span id="page-5-0"></span>**3 Related Documentation**

EXP\_SWArchitecture].

This document provides an overview of the architectural decisions that have been made for the AUTOSAR Adaptive Platform and their rationale. A high-level overview of the current AUTOSAR Adaptive Platform architecture is provided in [\[2,](#page-28-1)

6 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

This chapter provides and overview of the organization and structure of decisions listed

A list of architectural clusters that are affected by the decision.

States if the decision has an direct impact on existing applications.

the future and check if some assumptions probably no longer hold.

reference points for future reviews of the decision.

than the decision that has been made.

Lists requirements related to the decision.

**Alternatives** Lists the alternatives that were considered and a rationale why they are worse

7 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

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

**Architectural cluster**

This chapter lists architectural decisions that have been made for the AUTOSAR Adap-

The use of dynamic memory allocation by Adaptive Applications and Functional Clusters is allowed and assumed upon designing the AUTOSAR Adaptive

The use of dynamic memory allocation is essentially indispensable as the AUTOSAR Adaptive Platform standard employs C++ as the language for its

As the AUTOSAR Adaptive Platform standard will be used in safety-related systems, dynamic memory allocation can cause non-deterministic behavior.

allocation/de-allocation processing time. Memory allocators designed for non-safety-critical systems often exhibit such issues, as they are more or less designed for memory efficiency and/or average processing performance. These issues can be controlled by using deterministic memory allocators. Memory allocation is a well-studied area and various techniques have been reported (Refer to references below for some examples). Multiple AUTOSAR partners within the architecture group reportedly have such deterministic memory allocators implemented and have been used in mass-production

Note that such allocators should replace the default malloc()/free() implementations provided in the standard C library, that sits underneath the C++ runtime library providing new()/delete() and also STL that AUTOSAR Adaptive Platform also uses. This frees applications from providing its own custom deterministic allocators and installing it to custom-allocator-aware

Please refer to [\[3\]](#page-28-2), [\[4\]](#page-28-3), [\[5\]](#page-28-4), and [\[6\]](#page-28-5) for further information on memory

• Intrusion Detection System Manager for Adaptive

5

fragmentation and memory allocation in real-time systems.

5

8 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

• Communication Management

• Execution Management • Time Synchronization

• Platform Health Management

• Adaptive Core

Platform • Persistency

Two typical issues are the fragmentation and non-deterministic

4

• Update and Configuration Management

**Constraints** During certain phases of the runtime determinism is required. These are the

run complex code during these phases.

**Decision** Adaptive Runtime types shall use the final specifier unless they are

Making classes final that are not intended to be used as base class

• to derive from a class that is not prepared for sub-classing,

expresses the design (in particular the class hierarchy) more explicit. This will

• to inadvertently create a new virtual function instead of overwriting a function from the base class due to a slightly different signature.

• Intrusion Detection System Manager for Adaptive

5

9 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

5

• Identity and Access Management

• Diagnostic Management

• Log and Trace • Cryptography

**Category** Safety

**Remarks** No remarks.

**Date of approval** 2020-09-15

No

safety purposes.

<span id="page-8-0"></span>**5.2 Making Adaptive Runtime classes final**

avoid problems such as

• Adaptive Core

Platform

meant to be used as a base class.

• Communication Management

**Application affected**

**Assumptions**

**Alternatives**

**Related requirements**

**Rationale**

**Architectural cluster**

• State Management

• Network Management

4

Platform vendors and/or compiler vendors can replace the default memory allocation/deallocation functions to use deterministic versions of those functions during critical phases of the runtime when such determinism is required for

phases in which the allocators need to be replaced with deterministic versions.

• Disallow dynamic memory allocation during certain phases of the

• [RS\_AP\_00129] Public types defined by functional clusters shall be designed to allow implementation without dynamic memory allocation

• Not using dynamic memory allocation is not an alternative for using C++.

runtime in which determinism is required. This makes it very difficult to

4

**Assumptions** A clear expression of the intended design of the public AUTOSAR Runtime for

The alternative is to have a code review of the application code using AUTOSAR types. This is far out-of-scope of AUTOSAR wherefore it is not a

• [RS\_AP\_00140] Usage of "final specifier" in ara types

**Decision** Out parameters can be used for in-place modifications but shall not be used for

performance and to avoid explicit memory management."

**Assumptions** Dynamic memory allocation is allowed for all cases in which the APIs are used,

5

10 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

receive that buffer as a non-const in/out parameter.

even when running time critical safety related code including ASIL D.

In/out parameters, i.e. modifying an already existing parameter within a function is allowed. For example, a function that clears or writes to a buffer should

C++ Core Guidelines [\[7\]](#page-28-6): "F.20: For "out" output values, prefer return values to output parameters. [...] A return value is self-documenting, whereas a & could be either in-out or out-only and is liable to be misused. This includes large objects like standard containers that use implicit move operations for

• Persistency

• Log and Trace • Cryptography

**Category** None

**Remarks** No remarks.

**Date of approval** 2020-09-15

No

<span id="page-9-0"></span>**5.3 Usage of out parameters**

**Constraints** No constraints were identified.

real alternative.

returning values.

Harmonized look and feel.

• Persistency

**Application affected**

**Alternatives**

**Related requirements**

**Rationale**

**Architectural cluster**

**Application affected**

**Constraints**

**Category** None

No

• Execution Management • Time Synchronization

• Diagnostic Management

Adaptive Applications class hierarchy.

• Platform Health Management

4

4

<span id="page-10-0"></span>**5.4 Usage of named constructors for exception-less object cre-**

ara::core::Result should use the "named constructor idiom".

token type cannot be referred to in any other way.

tricky if multiple resources need to be acquired.

Disadvantages of constructor token approach are avoided as follows:

• The constructor token type is an implementation detail of a Class and should thus not be specified, or even accessible from outside. This makes the use of auto for obtaining a token mandatory because the

• Moving the token's content to the SomeClass instance has to be done very carefully to fulfill the always-successful guarantee, which can be

• The token object is "destroyed" by std::move-ing its value into the SomeClass constructor (actually, it is to be in a "valid" but unspecific state according to the C++ standard), but it is easily possible to mistakenly use it again for attempting to create another instance, with

• Intrusion Detection System Manager for Adaptive

• [RS\_AP\_00141] Usage of out parameters

**Decision** Exceptionless functions for creation of objects which returns an

undefined results.

• Adaptive Core

Platform • Persistency

• Communication Management

• Execution Management • Time Synchronization

• Diagnostic Management

• Log and Trace • Cryptography

• State Management

• Network Management

• Platform Health Management

• Identity and Access Management

• Update and Configuration Management

5

11 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

**Alternatives** No alternatives were considered.

**Remarks** No remarks.

**Date of approval** 2020-10-06

**Related requirements**

**Rationale**

**Architectural cluster**

**ation**

4

described in the rationale of this decision.

used in an exception-less design.

No related requirements.

<span id="page-11-0"></span>**5.5 Introduction of a monotonic clock API**

clock with higher accuracy).

• Adaptive Core

daemon with the library.

• Execution Management • Time Synchronization

a basis.

accuracy.

Yes

**Constraints** No constraints were identified.

represents the power-up time of the machine.

• Constructor token approach. It was not considered due to the drawbacks

• Regular constructor calls. Regular constructor calls were not considered because regular constructors may throw exceptions and thus cannot be

The AUTOSAR Runtime for Adaptive Applications shall provide its own monotonic std::chrono::SteadyClock representing the power-up time of the machine. The accuracy of this clock is defined by the platform vendor. The accuracy of this clock could be used as a characteristic value of the platform so that the projects could check whether this clock meets the project-specific requirements (e.g. time synchronization requires typically a

The system start of the machine defines the epoch of the clock. So this clock

Functional Clusters dealing with timestamps or clocks should use this clock as

The timestamps used in the time synchronization cluster should be based on std::chrono. Time synchronization requires a monotonic clock with special

The time synchronization cluster is typically a daemon-based architecture due to a single communication endpoint of the time sync messages. A standardized clock with a special accuracy as a common basis is required to synchronize the

5

12 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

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

**Architectural cluster**

**Application affected**

**Assumptions**

**Category** None

4

<span id="page-12-0"></span>**5.6 Responsibilities of State Management, Execution Manage-**

State Management, Execution Management, and Platform Health Management are the fundament/basis of the AUTOSAR Adaptive Platform. A failure in either State Management, Platform Health Management, or Execution Management process will typically lead to stop triggering the

Triggering of a Machine reset as a last resort should not be an option at all in case of a failing of an Adaptive Application supervision (i.e. apart from Operating System / Execution Management / State Management / Platform Health Management). A supervision failure in an Adaptive Application shall be reported to State Management. State Management may forward this failure based on the criticality to Platform Health Management to wrongly trigger or stop triggering the serviced watchdog.

watchdog. Platform Health Management supervises State Management and Execution Management. Platform Health Management controls the watchdog and is thus in turn supervised by the

Platform Health Management performs a logical supervision of checkpoints within a process or between processes within a Function Group. Platform Health Management reports any supervision failures to State Management. State Management is responsible to perform recovery actions including a switch of the Function Group State, by delegating to the Adaptive Application, or, as a last resort, by advising Platform Health Management to perform a hardware reset. Platform Health Management is intended for supervision of safety-critical processes. Thus, Platform Health Management is an optional part of the AUTOSAR Adaptive Platform

Processes shall never be restarted on their own because they may have unknown runtime dependencies. The relation between a Process and a Function Group is comparable to the relation between a thread and a process. State Management should always trigger a request (Function

simplistic/non-dependent cases. Thus, Platform Health Management

The unrecoverable state interface of Platform Health Management shall

Group State change) to restart processes even in the

does not have a direct interface to Execution Management.

5

13 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

The used clock could also be passed as a template argument. But a standardized clock with a special accuracy as a common basis is required

anyway in case the time synchronization cluster is daemon based.

**Alternatives**

**Related requirements**

**Decision**

**Remarks** No remarks.

**Date of approval** 2020-10-27

No related requirements.

hardware watchdog.

for non safety-critical applications.

be removed.

**ment, and Platform Health Management**

4

The chosen solution leads to a simpler design of Platform Health

Management with a single and well-defined responsibility. The chosen solution also adheres to the single responsibility principle for State Management (control system state) and Execution Management (control processes) as

Recovery actions can be added by extension (open-closed principle) to State Management. There is no need to modify or configure Platform Health

• State Management is a mandatory part of the AUTOSAR Adaptive

• Alternative 1 - Failure recovery coordinated by Platform Health

coordinates the recovery in the following manner:

Recovery in case of a systematic failure is coordinated by Platform Health Management. Several components (Adaptive Application, Execution Management, State Management, watchdog) are involved based on priorities. Platform Health Management

1. Platform Health Management asks the Adaptive Application

3. In case of failure, Platform Health Management asks State Management to recover by switching the Function Group

5. In case of failure, Platform Health Management switches to

2. In case of failure, Platform Health Management asks Execution Management to restart failed processes

4. In case of failure, Platform Health Management stops

Alternative 1 was not considered due to not adhering to the single responsibility principle because several components are responsible for recovery actions. This solution would also require Platform Health Management to have application knowledge because it has to determine 5

triggering the watchdog and resets the Machine

unrecoverable state (not yet fully defined)

5

14 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

• Performance impact / delay of indirect reporting of supervision failures to an Adaptive Application via State Management is negligible in comparison to execution of reasonable recovery actions (such as

Supervision failures may be handled by an Adaptive Application as well if State Management chooses to delegate recovery to the Adaptive Application.

**Rationale**

**Architectural cluster**

**Application affected**

**Assumptions**

**Alternatives**

**Category** Safety

well.

Yes

**Constraints** No constraints were identified.

Management.

• Execution Management

• State Management

starting processes).

to recover

State

Management

Platform.

• Platform Health Management

4

• Alternative 2 - Distributed failure recovery

to recover

to recover

the Machine

reaction via hardware Watchdog.

actions.

No related requirements.

**Remarks**

**Related requirements**

4 the appropriate Function Group State in step 3. Restarting single processes may not be appropriate (step 2) due to runtime dependencies.

Recovery in case of a systematic failure is coordinated by Platform Health Management and State Management. Several components (Adaptive Application, Execution Management, watchdog) are involved based on priorities. Platform Health Management and State Management coordinate the recovery in the following manner: 1. Platform Health Management asks the Adaptive Application

2. In case of failure, Platform Health Management asks State Management to coordinate recovery by restarting the application 3. State Management asks Execution Management to change

4. In case of failure, State Management asks Adaptive Application

5. In case step 2 failed due to application dependencies, Platform Health Management stops triggering the watchdog and resets

Alternative 2 was not considered due to not adhering to the single responsibility principle because Platform Health Management and State Management share responsibility for coordinating recovery

• According to ISO 26262, it has to be ensured that a reaction is triggered after a safety-relevant failure occurred. Therefore, Platform Health Management shall make sure that State Management receives the notification on a detected failure even if they communicate via an unreliable communication channel, for example, an inter-process communication mechanism. To achieve this, Platform Health Management should implement a timeout monitoring. If no response by State Management is received after a configurable timeout and number of tries, Platform Health Management shall trigger a

configuration of Platform Health Management included rules for monitoring (PhmSupervision), arbitration and recovery actions. With this decision, Platform Health Management is only responsible for monitoring. The rules for monitoring (PhmSupervision) are unaffected. However, the responsibilities for arbitration and recovery actions are moved to State Management. In the current design, State

Management is a piece of project-specific, coded software with only little configuration. The configuration for State Management should be extended to support arbitration and recovery actions as well. This will allow to validate such configurations based on standardized rules which

• For release R19-11 of the AUTOSAR Adaptive Platform, the

is extremely hard to achieve on source code level.

15 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

state / switch to degraded state or safe state

<span id="page-15-0"></span>**5.7 Use of local proxy objects for shared access to objects**

**Decision** Local proxy object(s) shall be used to provide shared access to object

shared access inside the proxy class.

<sup>3</sup> Result<KeyValueStorage> kvsRes

• Communication Management

• Execution Management • Time Synchronization

• Diagnostic Management

• Log and Trace • Cryptography

• State Management

• Network Management

• Platform Health Management

• Identity and Access Management

• Update and Configuration Management

5

16 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

<sup>4</sup> = KeyValueStorage::Create(KVS\_ID);

<sup>10</sup> return {std::move(kvsRes).Error()};

<sup>2</sup> Result<void> myFunc() {

• Adaptive Core

Platform • Persistency

<sup>5</sup> if (kvsRes) {

<sup>8</sup> // ... <sup>9</sup> } else {

<sup>11</sup> } <sup>12</sup> }

instance(s) via the AUTOSAR Runtime for Adaptive Applications interface.

An example for the use of a local proxy object by the caller is the following:

<sup>6</sup> KeyValueStorage kvs = std::move(kvsRes).Value(); <sup>7</sup> auto keyRes = kvs.GetAllKeys(); // Value semantics

• Intrusion Detection System Manager for Adaptive

Local proxy objects hide the implementation details of the shared access. The AUTOSAR Runtime for Adaptive Applications interface shall return a proxy object by value. The caller shall use the object as a local proxy for subsequent communication. Return by value is the most straightforward way to return data. This decision enforces harmonization of the AUTOSAR Runtime for Adaptive Applications interface. Stack vendors may freely choose how to implement the

**Date of approval** 2020-10-27

1

**Rationale**

**Architectural cluster**

**Category** None

4

**Alternatives** The alternative of using proxy classes is the usage of handles. These handles

• [RS\_AP\_00135] Avoidance of shared ownership

would however reveal the implementation details of the shared access.

Functional clusters shall standardize production errors for common use-cases demanded by the market. The standardization shall summarize all production errors by a standardized table in all SWS documents specifying production

Production errors are a fact. In order to be able to (semi-)automatically analyze them and react to them, they and their documentation/persistence and their

• Intrusion Detection System Manager for Adaptive

**Application affected**

**Related requirements**

**Decision**

**Rationale**

**Architectural cluster**

**Category** None

Yes

**Application affected**

Yes

**Remarks** No remarks.

**Date of approval** 2021-04-20

**Assumptions** No assumptions were made. **Constraints** No constraints were identified.

<span id="page-16-0"></span>**5.8 Harmonized production errors**

errors.

healing needs to be standardized.

• Execution Management • Time Synchronization

• Diagnostic Management

• Log and Trace • Cryptography

• State Management

• Network Management

• Platform Health Management

• Identity and Access Management

• Update and Configuration Management

5

17 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

• Adaptive Core

Platform • Persistency

• Communication Management

4

**Alternatives** Functional clusters provide interfaces to allow applications to monitor

<span id="page-17-0"></span>**5.9 Default arguments are not allowed in virtual functions**

**Decision** Default arguments shall not be used at all in virtual functions.

• Communication Management

• Execution Management • Time Synchronization

• Diagnostic Management

• Platform Health Management

• Adaptive Core

• Log and Trace • Cryptography

Platform

errors is not necessary.

production errors.

**Constraints** No constraints were identified.

None

Conceptually production errors are taken over from the AUTOSAR Classic Platform. A differentiation between production errors and extended production

The according RQ of the "C++ core guidelines" are too weak .. (they state, that it needs be made sure that a default argument is always the same) ... this would lead to code duplication with dependencies and high risks of inconsistencies, which can easily lead to unexpected behavior.

• Intrusion Detection System Manager for Adaptive

• [RS\_AP\_00148] Default arguments are not allowed in virtual functions

18 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

**Assumptions**

**Related requirements**

**Rationale**

**Architectural cluster**

**Application affected**

**Related requirements**

**Category** None

**Remarks** No remarks.

Yes

**Assumptions** No assumptions were made. **Constraints** No constraints were identified. **Alternatives** No alternatives were considered.

**Remarks** None

**Date of approval** 2021-06-01

<span id="page-18-0"></span>**5.10 Assert that only APIs from properly initialized functional**

If functionality is called that depends on prior initialization via

• Communication Management

• Execution Management • Time Synchronization

• Diagnostic Management

• Log and Trace • Cryptography

• State Management

• Network Management

**Assumptions** Parts of the system need to be initialized statically.

• Platform Health Management

• Identity and Access Management

• Update and Configuration Management

every call (and let them abort themselves).

19 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

• Extend every API that depends on prior initialization with a specific error code (e.g. kNotInitialized ) and force callers to check this error code at

• Adaptive Core

Platform • Persistency

ara::core::Initialize and ara::core::Initialize has not been called, the functional cluster implementation shall treat this as a violation and shall follow SWS\_CORE\_00003 from [\[8,](#page-28-7) Specification of Adaptive Platform

Calling APIs from uninitialized functional clusters that depend on prior initialization cannot perform properly. This results in undefined behavior. The problem is typically caused by misconfiguration or incomplete initialization at an earlier stage of the system startup. This cannot be handled by the caller of the API at the point in time where the error is detected. Aborting execution is the only way to signal this kind of systematic error and prevent later failures.

• Intrusion Detection System Manager for Adaptive

**clusters can be called**

Core].

**Date of approval** 2021-06-08

**Decision**

**Rationale**

**Architectural cluster**

**Category** None

**Remarks** No remarks.

Yes

**Constraints** No constraints were identified.

None

**Application affected**

**Alternatives**

**Related requirements**

<span id="page-19-0"></span>**5.11 Provide only interfaces that are intended to be used by AU-**

It is explicitly prohibited to standardize implementation details, like:

application level or in platform extension APIs • Implementation inheritance in the public APIs

• C++ SFINAE techniques of any kind

• Private members of classes

• Communication Management

• Execution Management • Time Synchronization

• Diagnostic Management

• Log and Trace • Cryptography

• State Management

• Network Management

• Platform Health Management

• Identity and Access Management

• Update and Configuration Management

• [RS\_AP\_00150] Provide only interfaces that are intended to be used by

AUTOSAR applications and other Functional Clusters

20 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

details.

• Adaptive Core

Platform • Persistency

• Classes, base-classes, functions etc. that are not used on the

• Provide only narrow interfaces to avoid coupling to implementation

• Hide implementation details because by AUTOSAR definition the

• Intrusion Detection System Manager for Adaptive

implementation details are on the platform vendor.

**TOSAR applications and other Functional Clusters**

**Date of approval** 2021-06-08

**Decision**

**Rationale**

**Architectural cluster**

**Category** None

**Remarks** No remarks.

Yes

**Assumptions** No assumptions were made. **Constraints** No constraints were identified. **Alternatives** No alternatives were considered.

**Application affected**

**Related requirements**

<span id="page-20-0"></span>**5.12 AUTOSAR should follow the C++ Core Guidelines**

• Communication Management

• Execution Management • Time Synchronization

• Diagnostic Management

• Log and Trace • Cryptography

• State Management

• Network Management

• Platform Health Management

• Identity and Access Management

• Update and Configuration Management

**Constraints** Some exceptions apply like the exception-less handling of the ARA APIs.

• [RS\_AP\_00151] C++ Core Guidelines

21 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

• Adaptive Core

Platform • Persistency

AUTOSAR C++ APIs should follow the [\[7,](#page-28-6) C++ Core Guidelines]. The exceptions for hard-real-time systems shall apply. The AUTOSAR guidelines defined in RS-General shall overrule the "C++ Core Guidelines" in case of conflict. If a part of the AUTOSAR C++ API cannot follow the "C++ Core Guidelines" for some other reason, its specification shall state the rationale (how this is done in detail, shall be aligned with the architecture group).

These guidelines are well accepted in the market. Their aim is to help C++ programmers writing simpler, more efficient, and more maintainable code. Specific guidelines for the automotive domain for C++ 14 are not available. When the upcoming version of the MISRA C++ standard is published, this decision/requirement may be replaced by a decision/requirement to follow

• Intrusion Detection System Manager for Adaptive

**Date of approval** 2021-06-08

MISRA C++.

**Decision**

**Rationale**

**Architectural cluster**

**Category** None

**Remarks** No remarks.

Yes

**Assumptions** No assumptions were made.

**Alternatives** No alternatives were considered.

**Application affected**

**Related requirements**

<span id="page-21-0"></span>**5.13 Harmonized error handling for lost daemon connection**

If a functional cluster communicates with a remote peer (e.g. IPC

a particular group, a suitable notification mechanism shall be selected.

communication to a daemon) adequate error cases for communication failures shall be identified (e.g. lost communication). These error cases shall be grouped (according to the same error recovery mechanism) and if the user of the API shall receive notification (e.g. by callbacks or returning error codes) for

If notification of client is required as immediate action on error occurrence the notification mechanism shall be based on client callback. This mechanism uses registration of a state change callback handler before a client can make use of

If notification shall take place on communication attempt one of the following

• mapping to functional status information inside a data structure (e.g.

• provision of error code, e.g. kServiceNotAvailable of type

• Intrusion Detection System Manager for Adaptive

ara::core::ErrorDomain::CodeType.

class object), which represent an error status

mechanism if it is useful to inform application about lost daemon.

**Rationale** The provider of the service call shall decide individually the most suitable

• Communication Management

• Execution Management • Time Synchronization

• Diagnostic Management

• Log and Trace • Cryptography

• State Management

• Network Management

• Platform Health Management

• Identity and Access Management

• Update and Configuration Management

5

22 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

**Date of approval** 2021-06-08

a service.

options shall be implemented:

• Adaptive Core

Platform • Persistency

**Decision**

**Architectural cluster**

**Category** None

Yes

**Application affected**

4

detection mechanisms of the protocol.

• The implementation does not depend on the type of communication interface, e.g. process local, ara::com or native IPC mechanisms are in

• Connection oriented communication is out of scope due to inherent

Diagnostic entity shall be identical to the deployable unit within a vehicle. Deployable unit means either hardware units (ECUs), partitions or

systems could be kept consistent by stringent workflows.

5

23 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

• Diagnostic Management

AUTOSAR focused on the SoftwareCluster approach because it offers a more easy option to keep the two worlds consistent. The Root-SoftwareCluster is the individual deployable unit from the OEM perspective. Wherefore it is easy to keep the offboard world consistent if the diagnostic has identical boundaries. The production and workshop systems are often bound to the physical device wherefore many OEMs want to start also with this approach in Adaptive. Consequently, until there is no individual software setup with a car (e.g. because the installed options can be chosen by the driver itself) the offboard

DM core doesn't mind if a further diagnostic server is installed (in the context of a new SoftwareCluster) or the current diagnostic server is just extended. Partitions could be Classic Platform, Adaptive Platform or non-AUTOSAR ones.

• There is no polling of communication status required by user of the API. • The cause of disconnected service shall be kept agnostic to the user of

The following assumptions were made:

scope of the decision.

the API.

Root-SoftwareClusters.

**Constraints** No constraints were identified. **Alternatives** No alternatives were considered.

None

<span id="page-22-0"></span>**5.14 Granularity of diagnostics**

**Remarks** No remarks.

**Date of approval** 2021-06-08

**Assumptions**

**Related requirements**

**Decision**

**Rationale**

**Architectural cluster**

**Application affected**

**Assumptions**

**Category** None

No

4

installed SoftwareClusters.

**Alternatives** None, because both options are requested by the market.

Diagnostics is a (non-verbose) offboard-communication using external

the dynamic deployment (offered by Adaptive Platform) it is even more challenging because in worst cases each vehicle has an individual setup of

description to document the communication content. For the development of a vehicle the AUTOSAR DEXT is used; for the offboard world typically the ASAM ODX format is used, because it offers higher flexibility across different carlines. Today it is often already a challenge to keep the two worlds consistent. But with

Calling a constructor that may throw exceptions as part of its defined behavior shall result in a compilation error if the compiler toolchain does not support exceptions. The compilation error shall result from a static\_assert with the

Unintended calls to constructors that may throw exceptions are detected at compile time. static\_assert is the only viable option. Declaring the constructor protected or private is more complicated. Moreover,

• Intrusion Detection System Manager for Adaptive

static\_assert supports a customized error message which explicitly states

error message "This constructor requires exception support.".

• Communication Management

• Execution Management • Time Synchronization

• Diagnostic Management

• Log and Trace • Cryptography

• Platform Health Management

**Assumptions** There are toolchains targeted by AUTOSAR, which do not support exceptions.

5

24 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

• Adaptive Core

Platform • Persistency

**Constraints**

**Related requirements**

**Decision**

**Rationale**

**Architectural cluster**

**Application affected**

**Category** None

Yes

**Constraints** No constraints were identified.

**Remarks** No remarks.

**Date of approval** 2021-06-29

None

<span id="page-23-0"></span>**5.15 Faults inside constructor**

the cause.

4

ara::core::Result::ValueOrThrow()

**–** (Pro) Similar solution as for

Adaptive Platform.

that an exception is thrown.

**–** (Con) Violates [RS\_AP\_00111]

(even if the toolchain supports exceptions).

• Implementation-specific behavior

at compile time.

supports exceptions.

• [RS\_AP\_00152] Faults inside constructor

25 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

happen to follow the AR-specified style.

runtime and only in the case of an error.

exceptions.

• Constructors that may throw exceptions shall not participate in overload resolution when the compiler toolchain does not support exceptions.

**–** (Con) Changes the overload set. Thus, may result in an

overloads and due to conversion functions.

a toolchain without exception support.

• Constructors that may throw exceptions shall call abort instead of throwing an exception when the compiler toolchain does not support

unintended change to the program flow instead of a compiler error. ∗ Unintended changes to the program flow may occur due to

∗ The problem does not exist for Result::ValueOrThrow() because the function has no overloads that are available with

∗ Guidelines regarding constructor overloads might help. ∗ Conversion functions cannot be controlled by the AUTOSAR

**–** (Con) May result in lots of #ifdef in vendor-supplied headers.

**–** (Pro) Constructors that may throw may be used even with a toolchain that does not support exceptions if it can be precluded

**–** (Con) May be difficult to support by vendors, unless they make large-scale changes to their C++ standard library if it does not

**–** (Con) Unintended calls to such constructors are only detected at

• All public constructors shall be declared as noexcept. Instead of public constructors that may throw, the named constructor idiom shall be used

**–** (Con) Unnecessary restriction when a toolchain is used that

**–** (Pro) Unintended calls to constructors that may throw are detected

**Alternatives**

**Remarks** No remarks.

**Related requirements**

Applications can be restarted in the scope of a FunctionGroup. Ideally, the recovery of supervision errors should be handled in the own FunctionGroup. If the recovery cannot be handled within the own FunctionGroup, it has to be escalated within the State Management. There the coordination for the

The coordination of the restart of the entire Machine has to be coordinated within the State Management of the platform-core Software Cluster.

Software Clusters are independently deployable units. They could be added later to the same Machine and then should not harm other Software Clusters (freedom from interference between Software Clusters).

The platform-core Software Cluster is the housekeeping initial Software

Management, and State Management are a mandatory part of (if it is a

Applications can be restarted in the scope of a Software Cluster. The Software Cluster is for deployment and not visible in runtime, wherefore it

recovery should take place. This could typically be:

• the start of other FunctionGroups or

• the restart of the entire Machine.

• Execution Management

• State Management

safety relevant Machine).

cannot be used in this context.

**category APPLICATION\_LAYER**

• Platform Health Management

• the shutdown/restart of multiple FunctionGroups,

Recovery shall always be tried within the Software Cluster.

Cluster which Execution Management, Platform Health

<span id="page-25-1"></span>**5.17 Platform-independent development of Software Clusters of**

**Decision** Functional Cluster daemons and their startup coordination shall be part

5

26 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

of Software Clusters of category PLATFORM\_CORE or PLATFORM.

<span id="page-25-0"></span>**5.16 Restart granularity**

**Date of approval** 2021-06-29

**Decision**

**Rationale**

**Architectural cluster**

**Application affected**

**Assumptions**

**Alternatives**

**Related requirements**

**Category** Safety

**Remarks** No remarks.

**Date of approval** 2021-06-29

No

**Constraints** No constraints were identified.

None

4

Cluster of category APPLICATION\_LAYER.

**Assumptions** Market demand is to deliver Machines with pre-installed Adaptive Platform

**Alternatives** Do not make any limitations of platform software. This can lead to a non-uniform integration of the platform software.

standardized log-/trace messages.

• Adaptive Core

Platform • Persistency

**Rationale** Standardized logging/tracing within Functional Clusters allows a harmonized evaluation of logging/tracing on vehicle-level.

• Communication Management

• Execution Management • Time Synchronization

• Diagnostic Management

• Log and Trace • Cryptography

• Platform Health Management

• Identity and Access Management

5

27 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

• Adaptive Core

This allows uniform and platform-independent integration of Software Clusters of category APPLICATION\_LAYER. Consequently, it shall not be necessary to take care of the platform software when developing an Software

Functional Clusters shall standardize their logging/tracing for common use-cases demanded by the market. The standardization shall be for the non-verbose logging/tracing. If applicable it shall be summarized by two standardized tables (one for logging and a second for tracing) listing all

• Intrusion Detection System Manager for Adaptive

5

**Rationale**

**Architectural cluster**

**Application affected**

**Related requirements**

**Decision**

**Architectural cluster**

**Category** None

**Remarks** No remarks.

**Date of approval** 2021-06-29

Yes

software. **Constraints** No constraints were identified.

None

<span id="page-26-0"></span>**5.18 Harmonized logging / tracing**

4

• Update and Configuration Management

28 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

• State Management

• Network Management

is necessary to enable automated analysis.

**Category** None

**Remarks** No remarks.

Yes

**Constraints** No constraints were identified. **Alternatives** Do not standardize logging at all.

None

**Application affected**

**Assumptions**

**Related requirements** 4

Logging/tracing is necessary for a variety of use cases (root cause analysis, auditing, debugging). Especially, in a distributed environment a harmonization

**References**

<span id="page-28-0"></span>[1] Glossary

AUTOSAR\_TR\_Glossary

[tion\\_and\\_Fragmentation](https://www.researchgate.net/publication/295010953\hskip 0em{}_Dynamic\hskip 0em{}_Memory\hskip 0em{}_Allocation\hskip 0em{}_and\hskip 0em{}_Fragmentation)

<span id="page-28-6"></span>[7] C++ Core Guidelines

AUTOSAR\_EXP\_SWArchitecture

<span id="page-28-1"></span>[2] Explanation of Adaptive Platform Software Architecture

<https://static.lwn.net/images/conf/rtlws-2011/proc/Jianping.pdf>

<span id="page-28-4"></span>[5] TLSF: a new dynamic memory allocator for real-time systems

[https://www.researchgate.net/publication/295010953\\_Dynamic\\_Memory\\_Alloca-](https://www.researchgate.net/publication/295010953\hskip 0em{}_Dynamic\hskip 0em{}_Memory\hskip 0em{}_Allocation\hskip 0em{}_and\hskip 0em{}_Fragmentation)

<https://github.com/isocpp/CppCoreGuidelines/blob/master/CppCoreGuidelines.md>

29 of 29 Document ID 983: AUTOSAR\_EXP\_SWArchitecturalDecisions

<span id="page-28-2"></span>[3] Dynamic Memory Allocation and Fragmentation

<span id="page-28-3"></span>[4] Dynamic Memory Allocation on Real-Time Linux

<https://doi.org/10.1109/EMRTS.2004.1311009>

<span id="page-28-5"></span>[6] The Memory Fragmentation Problem: Solved? <https://doi.org/10.1145/286860.286864>

<span id="page-28-7"></span>[8] Specification of Adaptive Platform Core AUTOSAR\_SWS\_AdaptivePlatformCore