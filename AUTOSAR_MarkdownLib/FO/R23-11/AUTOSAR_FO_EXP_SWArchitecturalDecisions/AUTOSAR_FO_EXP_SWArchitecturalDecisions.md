• Added architectural decisions for release

• Clarified the expected handling of errors in architectural decision ["Harmonized](#page-20-0)

["Granularity of diagnostics"](#page-21-0) due to the removal of structural dependencies

[error handling for lost daemon](#page-20-0)

• Adapted architectural decision

between Software Clusters

Explanation of Adaptive and

Classic Platform Software

Architectural Decisions

**Document Change History**

1 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

R23-11

[connection"](#page-20-0)

• Initial release

**Document Title**

2023-11-23 R23-11

2022-11-24 R22-11

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R23-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1078

Software Architectural Decisions

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Software Architectural Decisions

[1 Introduction](#page-4-0) 5

[2 Definition of Terms and Acronyms](#page-5-0) 6

[3 Related Documentation](#page-6-0) 7

[4 Overview](#page-7-0) 8

[5 Architectural Decisions](#page-8-0) 9

[5.1 Common Decisions](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [5.1.1 Influence of PRS document changes on AP and CP](#page-8-2) . . . . . . 9 [5.2 Adaptive Platform](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.2.1 Dynamic memory allocation](#page-9-1) . . . . . . . . . . . . . . . . . . . 10

[5.2.2 Types defined in the Adaptive Runtime for Applications](#page-10-0)

[5.2.6 Responsibilities of State Management, Execution Manage-](#page-13-0)

[5.2.10 Assert that only APIs from properly initialized functional clus-](#page-18-0)

[5.2.11 The AUTOSAR Runtime for Adaptive Applications shall de-](#page-18-1)

[5.2.12 AUTOSAR Runtime for Adaptive Applications APIs should](#page-19-0)

[5.2.15 Assert that exception-throwing constructors cannot be used](#page-22-0)

[5.2.17 Platform-independent development of Software Clusters of](#page-24-1)

3 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

[5.2.13 Harmonized error handling for lost daemon connection](#page-20-0) . . . . 21 [5.2.14 Granularity of diagnostics](#page-21-0) . . . . . . . . . . . . . . . . . . . . . 22

[5.2.16 The scope for restarting processes is a FunctionGroup](#page-24-0) . . . . 25

[5.2.18 Functional Clusters shall standardize their logging/tracing](#page-25-0) . . . 26 [5.2.19 Guidance whether to define a service or a C++ interface](#page-26-0) . . . 27

[5.2.3 Usage of out parameters](#page-11-0) . . . . . . . . . . . . . . . . . . . . . 12 [5.2.4 Usage of named constructors for exception-less object creation](#page-11-1) 12 [5.2.5 Introduction of a monotonic clock API](#page-12-0) . . . . . . . . . . . . . . 13

[5.2.7 Use of local proxy objects for shared access to objects](#page-16-0) . . . . 17 [5.2.8 Functional Clusters shall standardize their production errors](#page-17-0) . 18 [5.2.9 Default arguments are not allowed in virtual functions](#page-17-1) . . . . . 18

[should be final](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[ment, and Platform Health Management](#page-13-0) . . . . . . . . . . . . 14

[ters can be called](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . 19

[TOSAR applications and other Functional Clusters](#page-18-1) . . . . . . . 19

[follow the C++ Core Guidelines](#page-19-0) . . . . . . . . . . . . . . . . . . 20

[if the toolchain does not support exceptions](#page-22-0) . . . . . . . . . . . 23

[category APPLICATION\\_LAYER](#page-24-1) . . . . . . . . . . . . . . . . . 25

[fine only interfaces that are intended to be used by AU-](#page-18-1)

[1.1 Objectives](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Scope](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

[2.1 Acronyms and Abbreviations](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Definition of Terms](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

**Contents**

Software Architectural Decisions

[5.2.20 Support only functional dependencies between Software](#page-27-0)

[5.2.21 Responsibility of clusters for error handling](#page-28-0) . . . . . . . . . . . 29 [5.2.22 The introduction of virtual functions requires approval](#page-29-0) . . . . . 30 [5.2.23 Guidelines to introduce a SW function into Adaptive Architecture3](#page-30-0)1 [5.2.24 Guidelines for Extension Interfaces](#page-31-0) . . . . . . . . . . . . . . . 32 [5.3 Classic Platform](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [5.3.1 The ordering of structure elements is a binding part of the](#page-32-1)

[5.3.2 Types of standardized header files](#page-33-0) . . . . . . . . . . . . . . . . 34 [5.3.3 Guidance for incompatible API changes](#page-34-0) . . . . . . . . . . . . . 35 [5.3.4 Handling of Time in the AUTOSAR Classic Platform](#page-35-0) . . . . . . 36

4 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

[Clusters](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28

[standard](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33

Software Architectural Decisions

This explanatory document provides additional information on architectural decisions

The main objective of this document is to provide a documentation of architectural decisions made for the AUTOSAR standards that makes such decisions comprehensible

This document covers decisions made for the software architecture of AUTOSAR standards. The main audience of this document are architects of the AUTOSAR standards

5 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

and reviewable in the future and ultimately get more maintainable standards.

<span id="page-4-0"></span>**1 Introduction**

<span id="page-4-1"></span>**1.1 Objectives**

<span id="page-4-2"></span>**1.2 Scope**

made for the AUTOSAR standards.

as well as members of other working groups.

Software Architectural Decisions

<span id="page-5-0"></span>**2 Definition of Terms and Acronyms**

API Application Programming Interface

STL Standard Template Library

Adaptive Application See [\[1,](#page-37-0) AUTOSAR Glossary].

Process See [\[1,](#page-37-0) AUTOSAR Glossary].

Thread See [\[1,](#page-37-0) AUTOSAR Glossary].

Platform.

overview.

Execution Management A Functional Cluster in the AUTOSAR Adaptive Platform.

Functional Cluster See [\[1,](#page-37-0) AUTOSAR Glossary]. [\[2,](#page-37-1) EXP\_SWArchitecture] provides

Platform Health Management A Functional Cluster in the AUTOSAR Adaptive Platform.

State Management A Functional Cluster in the AUTOSAR Adaptive Platform.

Watchdog An external component that supervises execution of the AU-

6 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

Software Cluster See [\[1,](#page-37-0) AUTOSAR Glossary] and [\[2,](#page-37-1) EXP\_SWArchitecture].

See [\[2,](#page-37-1) EXP\_SWArchitecture] for an overview.

See [\[2,](#page-37-1) EXP\_SWArchitecture] for an overview.

See [\[2,](#page-37-1) EXP\_SWArchitecture] for an overview.

an overview of all Functional Clusters in the AUTOSAR Adaptive

TOSAR Adaptive Platform. See [\[2,](#page-37-1) EXP\_SWArchitecture] for an

<span id="page-5-1"></span>**2.1 Acronyms and Abbreviations**

**Abbreviation / Acronym Description**

**Term Description**

<span id="page-5-2"></span>**2.2 Definition of Terms**

Software Architectural Decisions

<span id="page-6-0"></span>**3 Related Documentation**

EXP\_SWArchitecture] (AUTOSAR Adaptive Platform).

This document provides an overview of the architectural decisions that have been made for the AUTOSAR standards and their rationale. A highlevel overview of the architecture of the AUTOSAR standards is provided in [\[3,](#page-37-2) EXP\_LayeredSoftwareArchitecture] (AUTOSAR Classic Platform) and [\[2,](#page-37-1)

7 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

Software Architectural Decisions

This chapter provides an overview of the organization and structure of decisions listed in this document. All decisions are structured as a table (see table [4.1](#page-7-1) for a template). The architectural decisions are organized into sections according to the platform they

<span id="page-7-1"></span>**Applies to** A list of AUTOSAR platforms to which this architectural decision applies to.

reference points for future reviews of the decision.

than the decision that has been made.

Lists requirements related to the decision.

**Release** First AUTOSAR release that contained the documented decision.

**Alternatives** Lists the alternatives that were considered and a rationale why they are worse

**Table 4.1: Template for Architectural Decisions**

8 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

The decision itself. The impact or direct consequences (for example, changes to interfaces) of the decision are not documented. Changes to the specifications

Lists the assumptions that have been made before making the decision itself. These assumptions are documented in order to be able to review decisions in

Provides an overview of the constraints that were identified to have an impact on possible solutions. The constraints are also documented in order to be

are made during the roll-out process after the decision has been made.

States if the decision has an direct impact on existing applications.

the future and check if some assumptions probably no longer hold.

<span id="page-7-0"></span>**4 Overview**

apply to.

**Decision**

**Application affected**

**Assumptions**

**Constraints**

**Related requirements**

**Rationale** A rationale for the decision. **Category** Category of the decision.

**Remarks** Lists remarks on the decisions.

Software Architectural Decisions

<span id="page-8-0"></span>**5 Architectural Decisions**

This chapter lists architectural decisions that have been made for the AUTOSAR Adap-

If multiple protocol versions shall be supported by AUTOSAR, they shall be standardized in one PRS document in the same release. Each platform can define the level of support by itself. One approach to document the different levels of support can be the use of chapter 4 of the SWS to describe the

We see use cases where different versions of a protocol are used on the different platforms, e.g. AP might support the "old" and the "new" version whereas CP only supports the "old" version. The same applies to "features" of

AUTOSAR follows a trunk-based development approach without any bugfix branches. This means current PRS document versions simply replace older

Allow reference to an older AUTOSAR release like in the DLT v2 example.

Support several versions of a PRS document in the same AUTOSAR release. Introduce "variant-aware" traceability to express different levels of support by

If multiple protocol versions shall be supported by AUTOSAR, they shall be standardized in one PRS document in the same release. Each platform can define the level of support by itself. One approach to document the different levels of support can be the use of chapter 4 of the SWS to describe the

Avoid any ambiguity and allow only one PRS version supported by both AP and

ones. There is no maintenance of older PRS document versions.

**Support several versions in the same AUTOSAR release**

**Support only one version in the same AUTOSAR release**

9 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

**Allow reference to an older AUTOSAR release**

**Support several versions in a single document**

CP within one AUTOSAR release.

<span id="page-8-2"></span>**5.1.1 Influence of PRS document changes on AP and CP**

limitations. (Alternative 3)

protocols of the same protocol version.

<span id="page-8-1"></span>**5.1 Common Decisions**

tive Platform and Classic Platform.

**Applies to** AP, CP

**Category** None

None

**Assumptions** No assumptions were made.

AP and CP.

limitations.

None

**Remarks** No remarks.

**Release** R22-11

**Decision**

**Rationale**

**Application affected**

**Constraints**

**Alternatives**

**Related requirements** Software Architectural Decisions

This section lists architectural decisions that have been made for the AUTOSAR Adap-

The use of dynamic memory allocation by Adaptive Applications and Functional Clusters is allowed and assumed upon designing the AUTOSAR Adaptive

The use of dynamic memory allocation is essentially indispensable as the AUTOSAR Adaptive Platform standard employs C++ as the language for its

As the AUTOSAR Adaptive Platform standard will be used in safety-related systems, dynamic memory allocation can cause non-deterministic behavior.

allocation/de-allocation processing time. Memory allocators designed for non-safety-critical systems often exhibit such issues, as they are more or less designed for memory efficiency and/or average processing performance. These issues can be controlled by using deterministic memory allocators. Memory allocation is a well-studied area and various techniques have been reported (Refer to references below for some examples). Multiple AUTOSAR partners within the architecture group reportedly have such deterministic memory allocators implemented and have been used in mass-production

Note that such allocators should replace the default malloc()/free() implementations provided in the standard C library, that sits underneath the C++ runtime library providing new()/delete() and also STL that AUTOSAR Adaptive Platform also uses. This frees applications from providing its own custom deterministic allocators and installing it to custom-allocator-aware

Please refer to [\[4\]](#page-37-3), [\[5\]](#page-37-4), [\[6\]](#page-37-5), and [\[7\]](#page-37-6) for further information on memory

Platform vendors and/or compiler vendors can replace the default memory allocation/deallocation functions to use deterministic versions of those functions during critical phases of the runtime when such determinism is required for

phases in which the allocators need to be replaced with deterministic versions.

Not using dynamic memory allocation is not an alternative for using C++.

fragmentation and memory allocation in real-time systems.

**Constraints** During certain phases of the runtime determinism is required. These are the

5

10 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

**Do not use dynamic memory allocation**

Two typical issues are the fragmentation and non-deterministic

<span id="page-9-0"></span>**5.2 Adaptive Platform**

<span id="page-9-1"></span>**5.2.1 Dynamic memory allocation**

API.

systems.

classes.

No

safety purposes.

**Category** Safety

**Application affected**

**Assumptions**

**Alternatives**

Platform standard.

tive Platform only.

**Applies to** AP

**Decision**

**Rationale**

Software Architectural Decisions

4 **Limit dynamic memory allocation to certain phases**

to allow implementation without dynamic memory allocation

<span id="page-10-0"></span>**5.2.2 Types defined in the Adaptive Runtime for Applications should be final**

**Decision** Adaptive Runtime types shall use the final specifier unless they are

Making classes final that are not intended to be used as base class

• to derive from a class that is not prepared for sub-classing,

from the base class due to a slightly different signature.

**Assumptions** A clear expression of the intended design of the public AUTOSAR Runtime for

**Ensure proper use of AUTOSAR types by code review**

• [RS\_AP\_00140] Usage of "final specifier" in ara types

11 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

The alternative is to have a code review of the application code using

AUTOSAR types. This is far out-of-scope of AUTOSAR. Therefore, it is not a

expresses the design (in particular the class hierarchy) more explicit. This will

• to inadvertently create a new virtual function instead of overwriting a function

meant to be used as a base class.

Adaptive Applications class hierarchy.

avoid problems such as

during these phases.

**Remarks** No remarks.

**Release** R20-11

**Applies to** AP

**Category** None

**Remarks** No remarks.

**Release** R20-11

No

**Constraints** No constraints were identified.

real alternative.

**Related requirements**

**Rationale**

**Application affected**

**Alternatives**

**Related requirements** Disallow dynamic memory allocation during certain phases of the runtime in which determinism is required. This makes it very difficult to run complex code

• [RS\_AP\_00129] Public types defined by functional clusters shall be designed

Software Architectural Decisions

**Decision** Out parameters can be used for in-place modifications but shall not be used for

performance and to avoid explicit memory management."

**Assumptions** Dynamic memory allocation is allowed for all cases in which the APIs are used,

receive that buffer as a non-const in/out parameter.

• [RS\_AP\_00141] Usage of out parameters

<span id="page-11-1"></span>**5.2.4 Usage of named constructors for exception-less object creation**

cannot be referred to in any other way.

multiple resources need to be acquired.

**Decision** Exceptionless functions for creation of objects which returns an ara::core:: Result should use the "named constructor idiom".

> Disadvantages of constructor token approach are avoided as follows: • The constructor token type is an implementation detail of a Class and should thus not be specified, or even accessible from outside. This makes the use of auto for obtaining a token mandatory because the token type

• Moving the token's content to the SomeClass instance has to be done very carefully to fulfill the always-successful guarantee, which can be tricky if

SomeClass constructor (actually, it is to be in a "valid" but unspecific state according to the C++ standard), but it is easily possible to mistakenly use it again for attempting to create another instance, with undefined results.

• The token object is "destroyed" by std::move-ing its value into the

5

12 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

even when running time critical safety related code including ASIL D.

In/out parameters, i.e. modifying an already existing parameter within a function is allowed. For example, a function that clears or writes to a buffer should

C++ Core Guidelines [\[8\]](#page-37-7): "F.20: For "out" output values, prefer return values to output parameters. [...] A return value is self-documenting, whereas a & could be either in-out or out-only and is liable to be misused. This includes large objects like standard containers that use implicit move operations for

<span id="page-11-0"></span>**5.2.3 Usage of out parameters**

returning values.

Harmonized look and feel.

**Applies to** AP

**Category** None

**Remarks** No remarks.

**Release** R20-11

**Applies to** AP

**Category** Safety

No

**Alternatives** No alternatives were considered.

**Rationale**

**Application affected**

**Constraints**

**Related requirements**

**Rationale**

Software Architectural Decisions

4

It was not considered due to the drawbacks described in the rationale of this

Regular constructor calls were not considered because regular constructors may throw exceptions and thus cannot be used in an exception-less design.

The AUTOSAR Runtime for Adaptive Applications shall provide its own monotonic std::chrono::SteadyClock representing the power-up time of the machine. The accuracy of this clock is defined by the platform vendor. The accuracy of this clock could be used as a characteristic value of the platform so that the projects could check whether this clock meets the project-specific requirements (e.g. time synchronization requires typically a

The system start of the machine defines the epoch of the clock. So this clock

Functional Clusters dealing with timestamps or clocks should use this clock as

The timestamps used in the time synchronization cluster should be based on std::chrono. Time synchronization requires a monotonic clock with special

The time synchronization cluster is typically a daemon-based architecture due to a single communication endpoint of the time sync messages. A standardized clock with a special accuracy as a common basis is required to synchronize the

5

13 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

**Application affected**

**Related requirements**

**Decision**

**Rationale**

**Application affected**

**Assumptions**

**Category** None

Yes

**Assumptions** No assumptions were made. **Constraints** No constraints were identified.

decision. **Alternatives Regular constructor calls**

**Remarks** No remarks.

**Release** R20-11

**Applies to** AP

**Constructor token approach**

No related requirements.

clock with higher accuracy).

daemon with the library.

represents the power-up time of the machine.

<span id="page-12-0"></span>**5.2.5 Introduction of a monotonic clock API**

a basis.

accuracy.

**Constraints** No constraints were identified.

Yes

Software Architectural Decisions

4

**Remarks** The monotonic clock API is realized by means of ara::core::SteadyClock.

<span id="page-13-0"></span>**5.2.6 Responsibilities of State Management, Execution Management, and Plat-**

The used clock could also be passed as a template argument. But a standardized clock with a special accuracy as a common basis is required

anyway in case the time synchronization cluster is daemon based.

• [RS\_AP\_00130] AUTOSAR Adaptive Platform shall represent a rich and

State Management, Execution Management, and Platform Health Management are the fundament/basis of the AUTOSAR Adaptive Platform. A failure in either State Management, Platform Health Management, or Execution Management process will typically lead to stop triggering the

Triggering of a Machine reset as a last resort should not be an option at all in case of a failing of an Adaptive Application supervision (i.e. apart from Operating System / Execution Management / State Management / Platform Health Management). A supervision failure in an Adaptive Application shall be reported to State Management. State Management may forward this failure based on the criticality to Platform Health Management to wrongly trigger or stop triggering the serviced watchdog.

watchdog. Platform Health Management supervises State Management and Execution Management. Platform Health Management controls the watchdog and is thus in turn supervised by the

Platform Health Management performs a logical supervision of checkpoints within a process or between processes within a Function Group. Platform Health Management reports any supervision failures to State Management. State Management is responsible to perform recovery actions including a switch of the Function Group State, by delegating to the Adaptive Application, or, as a last resort, by advising Platform Health Management to perform a hardware reset. Platform Health Management is intended for supervision of safety-critical processes. Thus, Platform Health Management is an optional part of the AUTOSAR Adaptive Platform

Processes shall never be restarted on their own because they may have unknown runtime dependencies. The relation between a Process and a Function Group is comparable to the relation between a thread and a process. State Management should always trigger a request (Function

5

Group State change) to restart processes even in the

5

14 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

**Pass clock type as template argument**

modern programming environment.

**Alternatives**

**Release** R20-11

**Applies to** AP

**form Health Management**

hardware watchdog.

for non safety-critical applications.

**Related requirements**

**Decision**

Software Architectural Decisions

4

does not have a direct interface to Execution Management.

be removed.

Management.

Platform.

**Constraints** No constraints were identified.

following manner:

well.

Yes

**Rationale**

**Application affected**

**Assumptions**

**Alternatives**

**Category** Safety

4 simplistic/non-dependent cases. Thus, Platform Health Management

The unrecoverable state interface of Platform Health Management shall

Management with a single and well-defined responsibility. The chosen solution also adheres to the single responsibility principle for State Management (control system state) and Execution Management (control processes) as

Recovery actions can be added by extension (open-closed principle) to State Management. There is no need to modify or configure Platform Health

Supervision failures may be handled by an Adaptive Application as well if State Management chooses to delegate recovery to the Adaptive Application.

• State Management is a mandatory part of the AUTOSAR Adaptive

**Failure recovery coordinated by Platform Health Management**

Management. Several components (Adaptive Application, Execution Management, State Management, watchdog) are involved based on priorities. Platform Health Management coordinates the recovery in the

• Performance impact / delay of indirect reporting of supervision failures to an Adaptive Application via State Management is negligible in comparison to execution of reasonable recovery actions (such as starting processes).

Recovery in case of a systematic failure is coordinated by Platform Health

1. Platform Health Management asks the Adaptive Application to recover

2. In case of failure, Platform Health Management asks Execution

3. In case of failure, Platform Health Management asks State Management to recover by switching the Function Group State 4. In case of failure, Platform Health Management stops triggering the

5. In case of failure, Platform Health Management switches to

This alternative was not considered due to not adhering to the single responsibility principle because several components are responsible for recovery actions. This solution would also require Platform Health Management to have application knowledge because it has to determine the appropriate Function Group State in step 3. Restarting single processes

may not be appropriate (step 2) due to runtime dependencies. 5

15 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

Management to restart failed processes

unrecoverable state (not yet fully defined)

watchdog and resets the Machine

The chosen solution leads to a simpler design of Platform Health

Software Architectural Decisions

4

coordinate the recovery in the following manner:

switch to degraded state or safe state

achieve on source code level.

No related requirements.

Recovery in case of a systematic failure is coordinated by Platform Health Management and State Management. Several components (Adaptive Application, Execution Management, watchdog) are involved based on priorities. Platform Health Management and State Management

1. Platform Health Management asks the Adaptive Application to recover

3. State Management asks Execution Management to change state /

4. In case of failure, State Management asks Adaptive Application to recover 5. In case step 2 failed due to application dependencies, Platform Health Management stops triggering the watchdog and resets the Machine

responsibility principle because Platform Health Management and State

• According to ISO 26262, it has to be ensured that a reaction is triggered after

2. In case of failure, Platform Health Management asks State Management to coordinate recovery by restarting the application

This alternative was not considered due to not adhering to the single

Management share responsibility for coordinating recovery actions.

a safety-relevant failure occurred. Therefore, Platform Health Management shall make sure that State Management receives the notification on a detected failure even if they communicate via an unreliable communication channel, for example, an inter-process communication mechanism. To achieve this, Platform Health Management should implement a timeout monitoring. If no response by State Management is received after a configurable timeout and number of tries, Platform Health Management shall trigger a reaction via hardware Watchdog. • For release R19-11 of the AUTOSAR Adaptive Platform, the configuration of

Platform Health Management included rules for monitoring ( PhmSupervision), arbitration and recovery actions. With this decision, Platform Health Management is only responsible for monitoring. The rules for monitoring (PhmSupervision) are unaffected. However, the responsibilities for arbitration and recovery actions are moved to State Management. In the current design, State Management is a piece of project-specific, coded software with only little configuration. The configuration for State Management should be extended to support arbitration and recovery actions as well. This will allow to validate such configurations based on standardized rules which is extremely hard to

16 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

**Distributed failure recovery**

**Remarks**

**Related requirements**

**Release** R20-11

Software Architectural Decisions

<span id="page-16-0"></span>**5.2.7 Use of local proxy objects for shared access to objects**

shared access inside the proxy class.

Result<void> myFunc() { Result<void> myFunc() {

if (kvsRes) {

// ...

**Use handles for shared access**

} else {

}

}

Yes

**Assumptions** No assumptions were made. **Constraints** No constraints were identified.

**Category** None

**Remarks** No remarks.

**Release** R20-11

**Application affected**

**Alternatives**

**Related requirements**

**Decision** Local proxy object(s) shall be used to provide shared access to object

Result<KeyValueStorage> kvsRes

instance(s) via the AUTOSAR Runtime for Adaptive Applications interface.

An example for the use of a local proxy object by the caller is the following:

KeyValueStorage kvs = std::move(kvsRes).Value(); auto keyRes = kvs.GetAllKeys(); // Value semantics

= KeyValueStorage::Create(KVS\_ID);

return {std::move(kvsRes).Error()};

The alternative of using proxy classes is the usage of handles. These handles

would however reveal the implementation details of the shared access.

• [RS\_AP\_00135] Avoidance of shared ownership

17 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

Local proxy objects hide the implementation details of the shared access. The AUTOSAR Runtime for Adaptive Applications interface shall return a proxy object by value. The caller shall use the object as a local proxy for subsequent communication. Return by value is the most straightforward way to return data. This decision enforces harmonization of the AUTOSAR Runtime for Adaptive Applications interface. Stack vendors may freely choose how to implement the

**Applies to** AP

**Rationale**

Software Architectural Decisions

<span id="page-17-0"></span>**5.2.8 Functional Clusters shall standardize their production errors**

healing needs to be standardized.

<span id="page-17-1"></span>**5.2.9 Default arguments are not allowed in virtual functions**

**Decision** Default arguments shall not be used at all in virtual functions.

errors is not necessary.

production errors.

Functional clusters shall standardize production errors for common use-cases demanded by the market. The standardization shall summarize all production errors by a standardized table in all SWS documents specifying production

Production errors are a fact. In order to be able to (semi-)automatically analyze them and react to them, they and their documentation/persistence and their

Conceptually production errors are taken over from the AUTOSAR Classic Platform. A differentiation between production errors and extended production

Functional clusters provide interfaces to allow applications to monitor

The according RQ of the "C++ core guidelines" are too weak .. (they state, that it needs be made sure that a default argument is always the same) ... this would lead to code duplication with dependencies and high risks of inconsistencies, which can easily lead to unexpected behavior.

• [RS\_AP\_00148] Default arguments are not allowed in virtual functions

18 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

**Introduce interfaces for monitoring production errors**

**Applies to** AP

**Category** None

**Remarks** None

**Release** R21-11

**Applies to** AP

**Category** None

**Remarks** No remarks.

**Release** R21-11

Yes

**Assumptions** No assumptions were made. **Constraints** No constraints were identified. **Alternatives** No alternatives were considered.

errors.

Yes

**Constraints** No constraints were identified.

None

**Decision**

**Rationale**

**Application affected**

**Assumptions**

**Alternatives**

**Related requirements**

**Rationale**

**Application affected**

**Related requirements** Software Architectural Decisions

<span id="page-18-0"></span>**5.2.10 Assert that only APIs from properly initialized functional clusters can be**

If functionality is called that depends on prior initialization via ara::core:: Initialize and ara::core::Initialize has not been called, the functional cluster implementation shall treat this as a violation and shall follow

Extend every API that depends on prior initialization with a specific error code (e.g. kNotInitialized ) and force callers to check this error code at every call

SWS\_CORE\_00003 from [\[9,](#page-37-8) Specification of Adaptive Platform Core].

Calling APIs from uninitialized functional clusters that depend on prior initialization cannot perform properly. This results in undefined behavior. The problem is typically caused by misconfiguration or incomplete initialization at an earlier stage of the system startup. This cannot be handled by the caller of the API at the point in time where the error is detected. Aborting execution is the only way to signal this kind of systematic error and prevent later failures.

**called**

**Applies to** AP

**Category** None

**Remarks** No remarks.

**Release** R21-11

**Applies to** AP

**Decision**

Yes

**Constraints** No constraints were identified.

None

**Functional Clusters**

**Assumptions** Parts of the system need to be initialized statically.

(and let them abort themselves).

level or in platform extension APIs

• C++ SFINAE techniques of any kind

• Private members of classes

• Implementation inheritance in the public APIs

5

19 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

**Extend all APIs to report a specific error code**

<span id="page-18-1"></span>**5.2.11 The AUTOSAR Runtime for Adaptive Applications shall define only inter-**

**faces that are intended to be used by AUTOSAR applications and other**

It is explicitly prohibited to standardize implementation details, like:

• Classes, base-classes, functions etc. that are not used on the application

**Decision**

**Rationale**

**Application affected**

**Alternatives**

**Related requirements** Software Architectural Decisions

4

implementation details are on the platform vendor.

AUTOSAR applications and other Functional Clusters

<span id="page-19-0"></span>**5.2.12 AUTOSAR Runtime for Adaptive Applications APIs should follow the C++**

**Constraints** Some exceptions apply like the exception-less handling of the ARA APIs.

20 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

• [RS\_AP\_00151] C++ Core Guidelines

AUTOSAR C++ APIs should follow the [\[8,](#page-37-7) C++ Core Guidelines]. The exceptions for hard-real-time systems shall apply. The AUTOSAR guidelines defined in RS-General shall overrule the "C++ Core Guidelines" in case of conflict. If a part of the AUTOSAR C++ API cannot follow the "C++ Core Guidelines" for some other reason, its specification shall state the rationale (how this is done in detail, shall be aligned with the architecture group).

These guidelines are well accepted in the market. Their aim is to help C++ programmers writing simpler, more efficient, and more maintainable code. Specific guidelines for the automotive domain for C++ 14 are not available. When the upcoming version of the MISRA C++ standard is published, this decision/requirement may be replaced by a decision/requirement to follow

• Provide only narrow interfaces to avoid coupling to implementation details.

• [RS\_AP\_00150] Provide only interfaces that are intended to be used by

• Hide implementation details because by AUTOSAR definition the

**Rationale**

**Application affected**

**Related requirements**

**Decision**

**Rationale**

**Application affected**

**Related requirements**

**Category** None

**Remarks** No remarks.

**Core Guidelines**

MISRA C++.

Yes

**Assumptions** No assumptions were made.

**Alternatives** No alternatives were considered.

**Release** R21-11

**Applies to** AP

**Category** None

**Remarks** No remarks.

**Release** R21-11

Yes

**Assumptions** No assumptions were made. **Constraints** No constraints were identified. **Alternatives** No alternatives were considered. Software Architectural Decisions

<span id="page-20-0"></span>**5.2.13 Harmonized error handling for lost daemon connection**

be determined in the following way:

If a functional cluster communicates with a remote peer (e.g. IPC

notification by design (e.g. fire-and-forget methods).

core::ErrorDomain::CodeType.

Adaptive Platform.

Yes

(e.g. class object), which represent an error status

communication to a daemon) adequate error cases for communication failures shall be identified (e.g. lost communication). These error cases shall be grouped (according to the same error recovery mechanism) and if the user of the API shall receive notification (e.g. by callbacks or returning error codes) for a particular group, a suitable notification mechanism shall be selected. Please note that there might be scenarios where the user of an API will not receive any

If an immediate action is required on error occurrence the type of action should

• Functions that are currently defined with return type void (fire-and-forget methods) require no immediate action. Therefore, no return type and error code needs to be provisioned for such functions. The Adaptive Platform should defer the effects of such functions until the connection to the daemon has been (re-)established. Example: calling Offer() on a skeleton in Diagnostic Management should defer the internal registration of callbacks until the daemon connection has been (re-)established.

• Synchronous functions (e.g. getters and setters) require immediate action. One of the following options shall be implemented for synchronous functions: **–** provision of error code, e.g. kServiceNotAvailable of type ara::

**–** mapping to functional status information inside the returned data structure

• Asynchronous functions (e.g., functions that return a ara::core::Future) are a case-by-case decision based on the chance to be able to (re-)connect to the daemon within the usual time-bounds for these functions. If notification

notification mechanism shall be based on the mechanisms in ara::core:: Future or a client callback. A client callback uses registration of a state change callback handler before a client can make use of a service.

of the client is required as immediate action on error occurrence, the

The application needs to be informed in case of disrupted communication infrastructure in order to handle the error and take countermeasures (if any). The provided guide for choosing the type of action increases the usability of the Adaptive Platform APIs because the errors are signaled in a natural way based

on the type of API. In addition, the error handling is partially done in the

5

21 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

**Applies to** AP

**Decision**

**Rationale**

**Application affected**

**Category** None

Software Architectural Decisions

4

• The implementation does not depend on the type of communication interface, e.g. process local, ara::com or native IPC mechanisms are in

• There is no polling of communication status required by user of the API. • The cause of disconnected service shall be kept agnostic to the user of the

• Connection oriented communication is out of scope due to inherent detection

Deployable unit means from hardware units (ECUs), up to Software Clusters.

Thus, many OEMs want to start also with this approach in Adaptive. Consequently, until there is no individual software setup with a car (e.g. because the installed options can be chosen by the driver itself) the offboard

a new Software Cluster) or the current diagnostic server is just extended.

systems could be kept consistent by stringent workflows.

**Assumptions** DM core doesn't mind if a further diagnostic server is installed (in the context of

5

22 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

AUTOSAR focused on the Software Cluster approach because it offers a more easy option to keep the two worlds consistent. A Software Cluster is the individual deployable unit from the OEM perspective. Therefore, it is easy to keep the offboard world consistent if the diagnostic has identical boundaries. The production and workshop systems are often bound to the physical device.

The following assumptions were made:

scope of the decision.

mechanisms of the protocol.

**Decision** Diagnostic entity shall be identical to the deployable unit within a vehicle.

API.

**Constraints** No constraints were identified. **Alternatives** No alternatives were considered.

None

<span id="page-21-0"></span>**5.2.14 Granularity of diagnostics**

**Remarks** No remarks.

**Release** R21-11

**Applies to** AP

**Category** None

No

**Assumptions**

**Related requirements**

**Rationale**

**Application affected**

Software Architectural Decisions

4

<span id="page-22-0"></span>**5.2.15 Assert that exception-throwing constructors cannot be used if the**

error message "This constructor requires exception support.".

**Assumptions** There are toolchains targeted by AUTOSAR, which do not support exceptions.

5

23 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

Calling a constructor that may throw exceptions as part of its defined behavior shall result in a compilation error if the compiler toolchain does not support exceptions. The compilation error shall result from a static\_assert with the

Unintended calls to constructors that may throw exceptions are detected at compile time. static\_assert is the only viable option. Declaring the constructor protected or private is more complicated. Moreover,

static\_assert supports a customized error message which explicitly states

installed Software Clusters.

**toolchain does not support exceptions**

**Alternatives** None, because both options are requested by the market.

Diagnostics is a (non-verbose) offboard-communication using external

the dynamic deployment (offered by Adaptive Platform) it is even more challenging because in worst cases each vehicle has an individual setup of

description to document the communication content. For the development of a vehicle the AUTOSAR DEXT is used; for the offboard world typically the ASAM ODX format is used, because it offers higher flexibility across different carlines. Today it is often already a challenge to keep the two worlds consistent. But with

**Constraints**

**Related requirements**

**Decision**

**Rationale**

**Application affected**

**Remarks** No remarks.

**Release** R21-11

**Applies to** AP

**Category** None

None

the cause.

**Constraints** No constraints were identified.

Yes

Software Architectural Decisions

4

to the program flow instead of a compiler error.

**–** Guidelines regarding constructor overloads might help.

• (Con) May result in lots of #ifdef in vendor-supplied headers. **Constructors that may throw exceptions shall call abort instead of**

exception when the compiler toolchain does not support exceptions.

due to conversion functions.

**resolution**

Platform.

exception support.

**throwing an exception**

AR-specified style.

compile time.

exceptions.

**Remarks** No remarks.

**Release** R21-11

**Related requirements**

only in the case of an error. **Implementation-specific behavior** • (Con) Violates [RS\_AP\_00111]

the toolchain supports exceptions).

**Declare all public constructors as noexcept**

• [RS\_AP\_00152] Faults inside constructor

24 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

thrown.

**Alternatives**

**Constructors that may throw exceptions shall not participate in overload**

Constructors that may throw exceptions shall not participate in overload resolution when the compiler toolchain does not support exceptions.

• (Pro) Similar solution as for ara::core::Result::ValueOrThrow() • (Con) Changes the overload set. Thus, may result in an unintended change

**–** Unintended changes to the program flow may occur due to overloads and

**–** The problem does not exist for Result::ValueOrThrow() because the function has no overloads that are available with a toolchain without

Constructors that may throw exceptions shall call abort instead of throwing an

• (Pro) Constructors that may throw may be used even with a toolchain that does not support exceptions if it can be precluded that an exception is

• (Con) May be difficult to support by vendors, unless they make large-scale changes to their C++ standard library if it does not happen to follow the

• (Con) Unintended calls to such constructors are only detected at runtime and

All public constructors shall be declared as noexcept. Instead of public

• (Pro) Unintended calls to constructors that may throw are detected at

• (Con) Unnecessary restriction when a toolchain is used that supports

constructors that may throw, the named constructor idiom shall be used (even if

**–** Conversion functions cannot be controlled by the AUTOSAR Adaptive

Software Architectural Decisions

Applications can be restarted in the scope of a FunctionGroup. Ideally, the recovery of supervision errors should be handled in the own FunctionGroup. If the recovery cannot be handled within the own FunctionGroup, it has to be escalated within the State Management. There the coordination for the

The coordination of the restart of the entire Machine has to be coordinated within the State Management of the platform-core Software Cluster.

Software Clusters are independently deployable units. They could be added later to the same Machine and then should not harm other Software Clusters (freedom from interference between Software Clusters).

The platform-core Software Cluster is the housekeeping initial Software

Management, and State Management are a mandatory part of (if it is a

Applications can be restarted in the scope of a Software Cluster. The Software Cluster is for deployment and not visible in runtime. Thus, it

Recovery shall always be tried within the Software Cluster.

Cluster which Execution Management, Platform Health

<span id="page-24-1"></span>**5.2.17 Platform-independent development of Software Clusters of category AP-**

**Decision** Functional Cluster daemons and their startup coordination shall be part

5

25 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

of Software Clusters of category PLATFORM\_CORE or PLATFORM.

<span id="page-24-0"></span>**5.2.16 The scope for restarting processes is a FunctionGroup**

recovery should take place. This could typically be: • the shutdown/restart of multiple FunctionGroups,

• the start of other FunctionGroups or

• the restart of the entire Machine.

safety relevant Machine).

cannot be used in this context.

**Restart individual application processes**

**Applies to** AP

**Decision**

**Rationale**

**Application affected**

**Assumptions**

**Alternatives**

**Related requirements**

**Category** Safety

**Remarks** No remarks.

**Release** R21-11

**Applies to** AP

No

**Constraints** No constraints were identified.

None

**PLICATION\_LAYER**

Software Architectural Decisions

4

Cluster of category APPLICATION\_LAYER.

**Assumptions** Market demand is to deliver Machines with pre-installed Adaptive Platform

non-uniform integration of the platform software.

<span id="page-25-0"></span>**5.2.18 Functional Clusters shall standardize their logging/tracing**

standardized log-/trace messages.

**Rationale** Standardized logging/tracing within Functional Clusters allows a harmonized evaluation of logging/tracing on vehicle-level.

is necessary to enable automated analysis.

26 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

This allows uniform and platform-independent integration of Software Clusters of category APPLICATION\_LAYER. Consequently, it shall not be necessary to take care of the platform software when developing an Software

**No limitation for allocation of platform software to Software Clusters**

Functional Clusters shall standardize their logging/tracing for common use-cases demanded by the market. The standardization shall be for the non-verbose logging/tracing. If applicable it shall be summarized by two standardized tables (one for logging and a second for tracing) listing all

Logging/tracing is necessary for a variety of use cases (root cause analysis, auditing, debugging). Especially, in a distributed environment a harmonization

Do not make any limitations of platform software. This can lead to a

**Rationale**

**Application affected**

**Alternatives**

**Related requirements**

**Decision**

**Application affected**

**Assumptions**

**Alternatives**

**Related requirements**

**Category** None

**Remarks** No remarks.

**Release** R21-11

**Applies to** AP

**Category** None

**Remarks** No remarks.

**Release** R21-11

Yes

**Constraints** No constraints were identified.

None

**No standardized logging**

Do not standardize logging at all.

Yes

software. **Constraints** No constraints were identified.

None

Software Architectural Decisions

The decision for a service interface or a C++ library interface should be based on design criteria associated with usability of an interface for the API consumer, efficient usage of Adaptive Platform resources and required capabilities of the

implemented by means of a library interface. The decision should consider the

• Support for various features of service oriented communications: A service interface offers elements such as method, event, trigger, field to satisfy certain types of communication patterns. In addition it is possible to aggregate any types of these elements in a single service interface. Such

communication. In case of conflicting criteria an interface should be

• Using modelled data types that can be used for code generation.

communication features are not offered via library interface.

**might be deployed among different machines.**

Criteria to favor a library based interface design:

as possible for suppliers and application developers".

unsure whether a service interface is beneficial.

• Reduced effort in respect to configuration.

• **Support for flexible discovery of communication endpoints** − **if a service interface is implemented, consumer of the service does not have to care about location of service instances. Possibly a service**

• Reduced overhead on communication control - a library interface doesn't require maintenance of the communication channel between provider and consumer. Certain types of communication patterns might show better performance like infrequent exchange of data, peer-to-peer communication. • **Additional functionality beyond the pure data transport can be realized.**

The quality requirements demand that "the use of the standard shall be as easy

If endpoint configuration, service discovery or remote calls are required, it is sensible to use the existing functionality for services instead of individual solutions. The quality requirements also demand that "the holistic approach

C++ library interfaces are simpler and may be more efficient. They also leave more freedom for the implementation because they allow an implementation that runs in the process of the Adaptive Application. The quality requirements

implementation. Runtime efficiency refers to all resource consumption, CPU, RAM, ROM". Therefore, C++ library interfaces should be preferred if it is

shall not be broken (avoid different approaches in one standard)".

demand that "the specification shall allow for a run-time efficient

5

27 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

Criteria to favor a service based interface design:

<span id="page-26-0"></span>**5.2.19 Guidance whether to define a service or a C++ interface**

various design aspects.

• Is focused on data transport.

**Applies to** AP

**Decision**

**Rationale**

**Category** None

Software Architectural Decisions

4

• Same kind of interface for all Functional Clusters.

• Same kind of interface for all Functional Clusters.

<span id="page-27-0"></span>**5.2.20 Support only functional dependencies between Software Clusters**

**Decision** Only functional dependencies between Software Clusters shall be supported.

5

28 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

individual solutions for service discovery and selection.

• Not always the most natural way for application developers. Unnecessary complexity and implementation restrictions if functionality of Communication

• Not always the most natural way for application developers. Would require

An in-process implementation to be run in the process of the calling Adaptive Application is only possible for Functional Clusters with a C++ library interface. Functional Clusters with a service interface require a dedicated process.

According to this decision, Network Management should provide a C++ library interface. Nevertheless, Network Management keeps using a service interface

A Software Cluster is already a structural deployment entity and is technically the smallest unit that can be individually installed and updated on a Machine (by means of a Software Package). This means that also a delta-update (like updating only a single process within this Software Cluster) requires a new

**Application affected**

**Remarks**

**Related requirements**

**Rationale**

**Application affected**

No

**Assumptions** No assumptions were made. **Constraints** No constraints were identified.

Advantages:

Disadvantages:

**Alternatives** Management is not required.

Advantages:

Disadvantages:

None

**Release** R22-11

**Applies to** AP

**Category** None

No

**Always use service interfaces**

**Always use C++ library interfaces**

to maintain backward compatibility.

version of the Software Cluster.

Software Architectural Decisions

4

The alternative of structurally nested Software Cluster was realized in AUTOSAR, but the market use-cases could also be realized via Software

Functional clusters shall define an error handling strategy for each detectable error - regardless whether the root cause of a runtime issue is internal or external to the cluster. The error handling shall be documented in software specification for all types of detectable errors with the following information:

If error handling may involve several software components, a functional cluster shall avoid to implicitly rely on behavior of other software components (like other functional clusters, adaptive applications, base software such as driver

mechanisms, the "design by contract" principle shall apply. This principle can be realized by a consistent documentation of error handling in the specifications

• requirements on executed or suppressed tasks of other software

and kernel modules ..). For non-obvious or-non trivial error handling

For complex error cases with different involved software components

handling. So far tool support is not considered for this. 5

29 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

consistency of error handling needs to be reviewed. The documentation in the different software specification constitute to a "design by contract" on error

components, defined in terms of pre- or postconditions

**Support nested Software Clusters**

Cluster with their functional dependencies. **Remarks** Discontinue structurally nested Software Clusters (aka Sub-SWCL).

> • mechanism to respond to a detected error • timing constraints on detection and response

of the involved software components.

• Safety • Security

Yes

**Assumptions** No assumptions were made. **Constraints** No constraints were identified.

None

<span id="page-28-0"></span>**5.2.21 Responsibility of clusters for error handling**

**Release** R22-11

**Applies to** AP

**Alternatives**

**Related requirements**

**Decision**

**Rationale**

**Category**

**Application affected**

**Assumptions**

Software Architectural Decisions

4

• obvious errors, e.g. represented by a commonly defined error code returned

• errors with pure local scope to the functional cluster need no design by

Example: If a rollback to a previous software cluster version fails, due to a corrupted file system it is insufficient to stay in state kRollingBack without

Any change to the AUTOSAR Adaptive Platform APIs that introduces new virtual functions shall be presented to the architecture working group for

implemented by a stack vendor. For example, there are in general no abstract classes or virtual functions defined that a stack vendor has to implement. Thus, there is no need to define virtual functions in general. However, for some use cases such virtual functions may be required (for example callbacks that shall be implemented by an application). Such use cases will be collected and

The AUTOSAR Adaptive Platform APIs are designed to be directly

afterwards general design patterns should be derived from them.

The AUTOSAR Adaptive Platform APIs are designed to be directly implemented by a stack vendor (in general no abstract classes, no virtual

functions that need to be implemented by a stack vendor).

30 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

**Remarks** The roll-out shall not affect classes with virtual functions that are already

specified in a released document.

A design by contract documentation is not needed for

to the caller of a method

<span id="page-29-0"></span>**5.2.22 The introduction of virtual functions requires approval**

contract description

**Alternatives** No alternatives were considered.

notification.

approval.

No

**Constraints** No constraints were identified. **Alternatives** No alternatives were considered.

None

None

**Release** R22-11

**Applies to** AP

**Category** None

**Release** R22-11

**Constraints**

**Remarks**

**Related requirements**

**Decision**

**Rationale**

**Application affected**

**Assumptions**

**Related requirements** Software Architectural Decisions

<span id="page-30-0"></span>**5.2.23 Guidelines to introduce a SW function into Adaptive Architecture**

should be guided by a set of criteria:

Application:

functional cluster:

application(s)

**Rationale** No rationale provided.

Yes

**Constraints** No constraints were identified. **Alternatives** No alternatives were considered.

None

**Category** None

**Release** R23-11

**Application affected**

**Remarks**

**Related requirements** The decision about allocation of a SW function within the Adaptive Architecture

The following criteria favor allocation of a SW function to an Adaptive Platform

The following criteria favor allocation of a SW function to an Adaptive

• Function has potential for competitive advantage of OEM business

• Function implements mainly OEM-specific requirement(s)

• Function is reusable by multiple OEMs and multiple projects • Function is reusable by multiple Machines in one project • Function abstracts standardized communication protocol(s)

• Function uses Adaptive Platform internal interface(s)

• Function abstracts direct access to HW resources

**Assumptions** Term "SW function" refers to a SW component that processes data.

31 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

• Function provides a functionality defined by other standards towards

Following criteria favor allocation of a SW function to base software:

Consequently, forwarding of data without processing shall be out of scope.

There are no generally applicable rules for assigning a SW function to a specific domain for the Adaptive architecture. Therefore, this architectural decision should be understood as a guide to support such assignment decisions.

**Applies to** AP

**Decision**

Software Architectural Decisions

The Adaptive Platform shall support extensions of its behavior by means of standardized extension interfaces, so called Platform Extension Interfaces. An implementation of a Platform Extension Interface is provided e.g., by an OEM, an integrator, or other third-party application. Such extensions would be implemented in a programming language without any code generation support

The use of Platform Extension interfaces shall be limited to cases in which it is well justified to provide an implementation of a behavior rather than configuring a generic behavior via the Manifest. Platform Extension Interfaces that make use of the Plugin pattern (see [\[2,](#page-37-1) EXP\_SWArchitecture], section 8.5.4) require

The rationale for allowing Platform Extension Interfaces is a better usability of the Adaptive Platform standard. In particular, the level of fulfillment of following

• "The AUTOSAR Adaptive Platform Standard elements should be easy to use and hard to misuse." because in those cases in which Platform Extension

EXP\_SWArchitecture], section 8.5.4) contributes to fulfill the following quality

• "The AUTOSAR Adaptive Platform Standard should document its decisions

• "The AUTOSAR Adaptive Platform Standard should follow a holistic approach and avoid different approaches in one standard."

It is assumed that a full customization of an Adaptive Platform stack

For some variation points it is assumed to be easier to provide an

5

32 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

an integrator, or other third-party application.

implementation by means of the Manifest does not provide the best usability.

implementation of a behavior rather than configuring a generic behavior. In such cases the Adaptive Platform needs to be extensible by means of

standardized Platform Extension Interfaces that are implemented by an OEM,

Platform Extension interfaces do not interfere with the quality attribute "An application developer should not be able to supply a custom implementation for pre-defined platform functionality" because an implementation of a Platform Extension interfaces does provide functionality that is not provided by the

or any runtime configuration in the Manifest.

quality attributes is raised:

attributes:

platform itself.

No

**Constraints** No constraints were identified.

review and approval by the architecture working group.

interfaces are applicable they are more convenient to use.

Providing patterns for Platform Extension interfaces (see [\[2,](#page-37-1)

including their rationale and consequences."

<span id="page-31-0"></span>**5.2.24 Guidelines for Extension Interfaces**

**Applies to** AP

**Decision**

**Rationale**

**Category** None

**Application affected**

**Assumptions**

Software Architectural Decisions

4

**Remarks** Supported patterns for Platform Extension Interfaces are described in [\[2,](#page-37-1)

This section lists architectural decisions that have been made for the AUTOSAR Clas-

The order of structure elements as defined by the SWS is considered as part of the standard. Implementation specific optimizations, e.g. a re-ordering of structure elements by size to avoid alignment gaps, are therefore not standard

Structure elements are usually accessed via name, which means that the order shouldn't matter. There are however valid use-cases like the initialization of structures without designated initializers (e.g. my\_struct x = {0, 42})

The order of structure elements in the SWS is not prescribed by the standard.

In resource optimized implementations, structure elements are usually ordered by size to avoid alignment gaps. This helps to increase efficiency and reduces memory consumption. Nevertheless some structures defined in AUTOSAR do

<span id="page-32-1"></span>**5.3.1 The ordering of structure elements is a binding part of the standard**

**Rationale** Object code interoperability could be jeopardized by deviating structure type

where no element names are involved at all.

**No standardized order of structure elements**

An implementation is free to do any desired re-ordering.

5

33 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

EXP\_SWArchitecture], section 8.5.4.

This alternative would forbid any Platform Extension Interfaces. Any kind of variation in the behavior of the AUTOSAR Adaptive Platform needs to be configured via the Manifest. This alternative is not considered because for some variation points it is extremely complicated to configure a generic behavior rather than providing an implementation of the behavior itself.

**Use Manifest only**

None

compliant.

definitions.

not follow this rule.

Yes

**Release** R23-11

<span id="page-32-0"></span>**5.3 Classic Platform**

sic Platform only.

**Applies to** CP

**Category** None

**Constraints** None

**Decision**

**Application affected**

**Assumptions**

**Alternatives**

**Remarks**

**Alternatives**

**Related requirements** Software Architectural Decisions

4

1. The module header (e.g. NvM.h, CanIf.h, EcuM.h, ...)

Can\_GeneralTypes.h, ComStackTypes.h, ...)

is however free to have such headers for its own purpose.

• A library cannot have private headers by definition

2. The private header between two modules (e.g. BswM\_Sd.h, Adc\_SchM.h,

Any additional headers are no longer necessary and are dropped/removed from the SWS. This means that they are no longer standardized. An implementation

3. The shared header (e.g. PlatformTypes.h, StandardTypes.h,

• A module which uses types of another BSW in its own interface must consider moving such types into a shared header (Exception: types of service interfaces which are generated by the RTE and are available via

• Shared headers only consist of types and enums (No function prototypes...)

• For callouts to integration code or CDDs: The prototypes are available via

• The tables for types and APIs (C interface) shall have a line "Available via" to

• Shared headers do never depend on other module or private headers

indicate the name of the header which exports the type/function

**Rationale** This is sufficient for an external view to answer the question which header is

5

34 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

**Related requirements**

**Decision**

None

<span id="page-33-0"></span>**5.3.2 Types of standardized header files**

**Rules:**

Rte\_<Mip>.h)

<Mip>\_Externals.h

**Consequences:**

needed by a user.

No

**Category** None

**Assumptions** None **Constraints** None

**Application affected**

There shall be only 3 types of headers:

• All header files are self-contained

Dcm\_Externals.h, ...)

**Release** R21-11

**Applies to** CP

Software Architectural Decisions

4

Keep the current BSW implementation focused header file concept.

If a function from a BSW module requires an incompatible change, the change

**BSW implementation focused header file concept**

of the API name shall be based on this decision matrix:

**--> [API shall be renamed (==new API, old to obsolete)] -------------------------------------------------------------- [Adding/removing of a parameter with change of behavior]**

**[Adding/removing of a parameter without change of behavior]**

information which new API shall be used instead.

**[Changing an existing type / return type with change of behavior]**

**[Changing an existing type / return type without change of behavior]**

**[Major change of the behavior of a function without a change of the prototype]**

If a new API replaces the old one, the old (obsoleted) API shall contain

A) For external APIs, that are not also used by other BSW modules, the

B) For other APIs, which are mainly or exclusively used between the BSW modules, the change shall become immediately visible (direct change of the

The changed function is a normal service function. Callouts (functions where the prototype is defined by the module, but not the code) may be handled

1. Introduction of the new function AND setting the existing old one to "obsolete"

**--> [NO: Direct change, "Bug", "Optimization"]**

following life cycle changes shall apply:

existing function, no "obsolete" setting)

migration time for users.

2. In the release + 1: remove the old function

**Rationale** The approach provides the best backward compatibility rating and offers a

5

35 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

**Alternatives**

**Related requirements**

**Decision**

**Remarks** None

**Release** R21-11

**Applies to** CP

**Category** None

**Constraints** None

No

differently.

**Application affected**

**Assumptions**

None

**[change]**

**--> [YES]**

**--> [YES]**

**--> [NO]**

**--> [YES]**

<span id="page-34-0"></span>**5.3.3 Guidance for incompatible API changes**

Software Architectural Decisions

4

• (Con) Does not support a migration phase for users

arguments could be provided as tag/value pairs.

Instead of adding a new function the existing one can also be directly changed. • (Pro) If only i.e. arguments were added/removed, then the name of the

If it is already known that the function may change in the future then the

• (Pro) Allows compatible extensions of arguments for future use cases

• (Con) Requires variable length arguments ("...") which cause MISRA issues

The drawback of the decision is that the new function requires a new function

For real bugs where the existing prototype can not support the already defined behavior ("does not work at all") a direct change without migration phase is

If a C type is changed (e.g. a structure gets a new field) and such type is used

The Tm module shall handle all use cases related to local time handling. This includes all cases where currently Os is used (e.g. service interface for time

Global time synchronization still requires separate modules (e.g. StbM). Furthermore there are specific timing uses cases in EcuM which are not

Remove the Tm module and integrate the functionality in the Os module.

5

36 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

**Rationale** This reduces overlap and ambiguity of existing time services in the AUTOSAR

in a prototype, the change of the type is considered compatible. So no mandatory change of the function prototype (e.g. function name) is needed.

**Directly change existing function**

function does not change

<span id="page-35-0"></span>**5.3.4 Handling of Time in the AUTOSAR Classic Platform**

**Alternatives Prepare function for future changes**

(?)

name.

None

handling).

Yes

**Assumptions** No assumptions were made.

Classic Platform.

impacted by this decision.

**Integrate functionality in Os module**

**Release** R22-11

**Applies to** CP

**Category** None

preferable.

**Remarks**

**Related requirements**

**Decision**

**Application affected**

**Constraints**

**Alternatives**

Software Architectural Decisions

4

Remove the Tm module with no replacement of functionality.

37 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

Remove the Tm module and integrate the functionality in the StbM module.

**Integrate functionality in StbM module**

**Remove Tm module**

**Remarks** No remarks.

**Release** R23-11

None

**Related requirements** Software Architectural Decisions

**References**

<span id="page-37-0"></span>[1] Glossary

AUTOSAR\_FO\_TR\_Glossary

<span id="page-37-2"></span>[3] Layered Software Architecture

[tion\\_and\\_Fragmentation](https://www.researchgate.net/publication/295010953\hskip 0em{}_Dynamic\hskip 0em{}_Memory\hskip 0em{}_Allocation\hskip 0em{}_and\hskip 0em{}_Fragmentation)

<span id="page-37-7"></span>[8] C++ Core Guidelines

AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-37-1"></span>[2] Explanation of Adaptive Platform Software Architecture

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<https://static.lwn.net/images/conf/rtlws-2011/proc/Jianping.pdf>

<span id="page-37-5"></span>[6] TLSF:a new dynamic memory allocator for real-time systems

[https://www.researchgate.net/publication/295010953\\_Dynamic\\_Memory\\_Alloca-](https://www.researchgate.net/publication/295010953\hskip 0em{}_Dynamic\hskip 0em{}_Memory\hskip 0em{}_Allocation\hskip 0em{}_and\hskip 0em{}_Fragmentation)

<https://github.com/isocpp/CppCoreGuidelines/blob/master/CppCoreGuidelines.md>

38 of 38 Document ID 1078: AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

<span id="page-37-3"></span>[4] Dynamic Memory Allocation and Fragmentation

<span id="page-37-4"></span>[5] Dynamic Memory Allocation on Real-Time Linux

<https://doi.org/10.1109/EMRTS.2004.1311009>

<span id="page-37-6"></span>[7] The Memory Fragmentation Problem:Solved? <https://doi.org/10.1145/286860.286864>

<span id="page-37-8"></span>[9] Specification of Adaptive Platform Core

AUTOSAR\_AP\_SWS\_Core

Software Architectural Decisions