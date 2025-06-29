Explanation of Adaptive and Classic Platform Software Architectural Decisions

**Document Title**

2022-11-24 R22-11

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Change History**

1 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

• Initial release

**Part of Standard Release** R22-11

**Document Identification No** 1078

Software Architectural Decisions

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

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

[5.1 Common Decisions](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [5.1.1 Influence of PRS document changes on AP and CP](#page-8-2) . . . . . 9 [5.2 Adaptive Platform](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.2.1 Dynamic memory allocation](#page-9-1) . . . . . . . . . . . . . . . . . . 10

[5.2.2 Types defined in the Adaptive Runtime for Applications](#page-10-0)

[5.2.6 Responsibilities of State Management, Execution Manage-](#page-13-0)

[5.2.10 Assert that only APIs from properly initialized functional clus-](#page-18-0)

[5.2.11 The AUTOSAR Runtime for Adaptive Applications shall de-](#page-18-1)

[5.2.12 AUTOSAR Runtime for Adaptive Applications APIs should](#page-19-0)

[5.2.15 Assert that exception-throwing constructors cannot be used](#page-21-1)

[5.2.17 Platform-independent development of Software Clusters of](#page-24-0)

3 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

[5.2.13 Harmonized error handling for lost daemon connection](#page-20-0) . . . 21 [5.2.14 Granularity of diagnostics](#page-21-0) . . . . . . . . . . . . . . . . . . . . 22

[5.2.16 The scope for restarting processes is a FunctionGroup](#page-23-0) . . . 24

[5.2.18 Functional Clusters shall standardize their logging/tracing](#page-25-0) . . 26 [5.2.19 Guidance whether to define a service or a C++ interface](#page-25-1) . . 26

[5.2.3 Usage of out parameters](#page-11-0) . . . . . . . . . . . . . . . . . . . . 12 [5.2.4 Usage of named constructors for exception-less object creation](#page-11-1) 12 [5.2.5 Introduction of a monotonic clock API](#page-12-0) . . . . . . . . . . . . . 13

[5.2.7 Use of local proxy objects for shared access to objects](#page-16-0) . . . 17 [5.2.8 Functional Clusters shall standardize their production errors](#page-17-0) 18 [5.2.9 Default arguments are not allowed in virtual functions](#page-17-1) . . . . 18

[should be final](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[ment, and Platform Health Management](#page-13-0) . . . . . . . . . . . 14

[ters can be called](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . 19

[TOSAR applications and other Functional Clusters](#page-18-1) . . . . . . 19

[follow the C++ Core Guidelines](#page-19-0) . . . . . . . . . . . . . . . . . 20

[if the toolchain does not support exceptions](#page-21-1) . . . . . . . . . . 22

[category APPLICATION\\_LAYER](#page-24-0) . . . . . . . . . . . . . . . . 25

[fine only interfaces that are intended to be used by AU-](#page-18-1)

[1.1 Objectives](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Scope](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

[2.1 Acronyms and Abbreviations](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Definition of Terms](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

**Contents**

Software Architectural Decisions

[5.2.20 Support only functional dependencies between Software](#page-27-0)

[5.2.21 Responsibility of clusters for error handling](#page-28-0) . . . . . . . . . . 29 [5.2.22 The introduction of virtual functions requires approval](#page-29-0) . . . . 30 [5.3 Classic Platform](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [5.3.1 The ordering of structure elements is a binding part of the](#page-29-2)

[5.3.2 Types of standardized header files](#page-31-0) . . . . . . . . . . . . . . . 32 [5.3.3 Guidance for incompatible API changes](#page-32-0) . . . . . . . . . . . . 33

4 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

[Clusters](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28

[standard](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

Software Architectural Decisions

This explanatory document provides additional information on architectural decisions

The main objective of this document is to provide a documentation of architectural decisions made for the AUTOSAR standards that makes such decisions comprehensible

This document covers decisions made for the software architecture of AUTOSAR standards. The main audience of this document are architects of the AUTOSAR standards

5 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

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

Adaptive Application See [\[1,](#page-34-0) AUTOSAR Glossary].

Process See [\[1,](#page-34-0) AUTOSAR Glossary].

Thread See [\[1,](#page-34-0) AUTOSAR Glossary].

Platform.

overview.

Execution Management A Functional Cluster in the AUTOSAR Adaptive Platform.

Functional Cluster See [\[1,](#page-34-0) AUTOSAR Glossary]. [\[2,](#page-34-1) EXP\_SWArchitecture] provides

Platform Health Management A Functional Cluster in the AUTOSAR Adaptive Platform.

State Management A Functional Cluster in the AUTOSAR Adaptive Platform.

Watchdog An external component that supervises execution of the AU-

6 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

Software Cluster See [\[1,](#page-34-0) AUTOSAR Glossary] and [\[2,](#page-34-1) EXP\_SWArchitecture].

See [\[2,](#page-34-1) EXP\_SWArchitecture] for an overview.

See [\[2,](#page-34-1) EXP\_SWArchitecture] for an overview.

See [\[2,](#page-34-1) EXP\_SWArchitecture] for an overview.

an overview of all Functional Clusters in the AUTOSAR Adaptive

TOSAR Adaptive Platform. See [\[2,](#page-34-1) EXP\_SWArchitecture] for an

<span id="page-5-1"></span>**2.1 Acronyms and Abbreviations**

**Abbreviation / Acronym Description**

**Term Description**

<span id="page-5-2"></span>**2.2 Definition of Terms**

Software Architectural Decisions

<span id="page-6-0"></span>**3 Related Documentation**

EXP\_SWArchitecture] (AUTOSAR Adaptive Platform).

This document provides an overview of the architectural decisions that have been made for the AUTOSAR standards and their rationale. A highlevel overview of the architecture of the AUTOSAR standards is provided in [\[3,](#page-34-2) EXP\_LayeredSoftwareArchitecture] (AUTOSAR Classic Platform) and [\[2,](#page-34-1)

7 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

Software Architectural Decisions

This chapter provides an overview of the organization and structure of decisions listed in this document. All decisions are structured as a table (see table [4.1](#page-7-1) for a template). The architectural decisions are organized into sections according to the platform they

<span id="page-7-1"></span>**Applies to** A list of AUTOSAR platforms to which this architectural decision applies to.

reference points for future reviews of the decision.

than the decision that has been made.

Lists requirements related to the decision.

**Release** First AUTOSAR release that contained the documented decision.

**Alternatives** Lists the alternatives that were considered and a rationale why they are worse

**Table 4.1: Template for Architectural Decisions**

8 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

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

9 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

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

Please refer to [\[4\]](#page-34-3), [\[5\]](#page-34-4), [\[6\]](#page-34-5), and [\[7\]](#page-34-6) for further information on memory

Platform vendors and/or compiler vendors can replace the default memory allocation/deallocation functions to use deterministic versions of those functions during critical phases of the runtime when such determinism is required for

phases in which the allocators need to be replaced with deterministic versions.

Not using dynamic memory allocation is not an alternative for using C++.

fragmentation and memory allocation in real-time systems.

**Constraints** During certain phases of the runtime determinism is required. These are the

5

10 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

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

<span id="page-10-0"></span>**5.2.2 Types defined in the Adaptive Runtime for Applications should be final**

**Decision** Adaptive Runtime types shall use the final specifier unless they are

**Assumptions** A clear expression of the intended design of the public AUTOSAR Runtime for

**Ensure proper use of AUTOSAR types by code review**

The alternative is to have a code review of the application code using

• [RS\_AP\_00140] Usage of "final specifier" in ara types

11 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

AUTOSAR types. This is far out-of-scope of AUTOSAR. Therefore, it is not a

Making classes final that are not intended to be used as base class

• to derive from a class that is not prepared for sub-classing,

expresses the design (in particular the class hierarchy) more explicit. This will

• to inadvertently create a new virtual function instead of overwriting a function from the base class due to a slightly different signature.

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

• [RS\_AP\_00129] Public types defined by functional clusters shall be designed to allow implementation without dynamic memory allocation

Software Architectural Decisions

**Decision** Out parameters can be used for in-place modifications but shall not be used for

performance and to avoid explicit memory management."

**Assumptions** Dynamic memory allocation is allowed for all cases in which the APIs are used,

receive that buffer as a non-const in/out parameter.

• [RS\_AP\_00141] Usage of out parameters

<span id="page-11-1"></span>**5.2.4 Usage of named constructors for exception-less object creation**

**Decision** Exceptionless functions for creation of objects which returns an

undefined results.

even when running time critical safety related code including ASIL D.

ara::core::Result should use the "named constructor idiom".

token type cannot be referred to in any other way.

tricky if multiple resources need to be acquired.

5

12 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

Disadvantages of constructor token approach are avoided as follows:

• The constructor token type is an implementation detail of a Class and should thus not be specified, or even accessible from outside. This makes the use of auto for obtaining a token mandatory because the

• Moving the token's content to the SomeClass instance has to be done very carefully to fulfill the always-successful guarantee, which can be

• The token object is "destroyed" by std::move-ing its value into the SomeClass constructor (actually, it is to be in a "valid" but unspecific state according to the C++ standard), but it is easily possible to mistakenly use it again for attempting to create another instance, with

In/out parameters, i.e. modifying an already existing parameter within a function is allowed. For example, a function that clears or writes to a buffer should

C++ Core Guidelines [\[8\]](#page-34-7): "F.20: For "out" output values, prefer return values to output parameters. [...] A return value is self-documenting, whereas a & could be either in-out or out-only and is liable to be misused. This includes large objects like standard containers that use implicit move operations for

<span id="page-11-0"></span>**5.2.3 Usage of out parameters**

returning values.

Harmonized look and feel.

**Applies to** AP

**Category** None

**Remarks** No remarks.

**Release** R20-11

**Applies to** AP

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

13 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

**Category** Safety

**Remarks** No remarks.

**Release** R20-11

**Applies to** AP

Yes

**Assumptions** No assumptions were made. **Constraints** No constraints were identified.

decision. **Alternatives Regular constructor calls**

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

**Application affected**

**Related requirements**

**Decision**

**Rationale**

**Application affected**

**Assumptions**

**Category** None

Software Architectural Decisions

4

**Remarks** The monotonic clock API is realized by means of ara::core::SteadyClock.

<span id="page-13-0"></span>**5.2.6 Responsibilities of State Management, Execution Management, and Plat-**

modern programming environment.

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

14 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

**Pass clock type as template argument**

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

starting processes).

well.

Yes

**Constraints** No constraints were identified.

following manner:

recover

**Rationale**

**Application affected**

**Assumptions**

**Alternatives**

**Category** Safety

4 simplistic/non-dependent cases. Thus, Platform Health Management

The unrecoverable state interface of Platform Health Management shall

Management with a single and well-defined responsibility. The chosen solution also adheres to the single responsibility principle for State Management (control system state) and Execution Management (control processes) as

Recovery actions can be added by extension (open-closed principle) to State Management. There is no need to modify or configure Platform Health

• State Management is a mandatory part of the AUTOSAR Adaptive

• Performance impact / delay of indirect reporting of supervision failures to an Adaptive Application via State Management is negligible in comparison to execution of reasonable recovery actions (such as

Supervision failures may be handled by an Adaptive Application as well if State Management chooses to delegate recovery to the Adaptive Application.

**Failure recovery coordinated by Platform Health Management**

Management. Several components (Adaptive Application, Execution Management, State Management, watchdog) are involved based on priorities. Platform Health Management coordinates the recovery in the

Management to restart failed processes

the watchdog and resets the Machine

unrecoverable state (not yet fully defined)

5

15 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

Recovery in case of a systematic failure is coordinated by Platform Health

1. Platform Health Management asks the Adaptive Application to

3. In case of failure, Platform Health Management asks State Management to recover by switching the Function Group State 4. In case of failure, Platform Health Management stops triggering

5. In case of failure, Platform Health Management switches to

5

This alternative was not considered due to not adhering to the single responsibility principle because several components are responsible for

2. In case of failure, Platform Health Management asks Execution

The chosen solution leads to a simpler design of Platform Health

Software Architectural Decisions

4

may not be appropriate (step 2) due to runtime dependencies.

coordinate the recovery in the following manner:

switch to degraded state or safe state

reaction via hardware Watchdog.

**Distributed failure recovery**

recover

recover

Machine

**Remarks**

4

Recovery in case of a systematic failure is coordinated by Platform Health Management and State Management. Several components (Adaptive Application, Execution Management, watchdog) are involved based on priorities. Platform Health Management and State Management

1. Platform Health Management asks the Adaptive Application to

2. In case of failure, Platform Health Management asks State Management to coordinate recovery by restarting the application 3. State Management asks Execution Management to change state /

4. In case of failure, State Management asks Adaptive Application to

responsibility principle because Platform Health Management and State

• According to ISO 26262, it has to be ensured that a reaction is triggered after a safety-relevant failure occurred. Therefore, Platform Health Management shall make sure that State Management receives the notification on a detected failure even if they communicate via an unreliable communication channel, for example, an inter-process communication mechanism. To achieve this, Platform Health Management should implement a timeout monitoring. If no response by State Management is received after a configurable timeout and number of tries, Platform Health Management shall trigger a

configuration of Platform Health Management included rules for monitoring (PhmSupervision), arbitration and recovery actions. With this decision, Platform Health Management is only responsible for monitoring. The rules for monitoring (PhmSupervision) are unaffected. However, the responsibilities for arbitration and recovery actions are moved to State Management. In the current design, State

Management is a piece of project-specific, coded software with only little configuration. The configuration for State Management should be extended to support arbitration and recovery actions as well. This will allow to validate such configurations based on standardized rules which

5. In case step 2 failed due to application dependencies, Platform Health Management stops triggering the watchdog and resets the

This alternative was not considered due to not adhering to the single

Management share responsibility for coordinating recovery actions.

• For release R19-11 of the AUTOSAR Adaptive Platform, the

is extremely hard to achieve on source code level. 5

16 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

recovery actions. This solution would also require Platform Health Management to have application knowledge because it has to determine the appropriate Function Group State in step 3. Restarting single processes

Software Architectural Decisions

4

No related requirements.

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

17 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

Local proxy objects hide the implementation details of the shared access. The AUTOSAR Runtime for Adaptive Applications interface shall return a proxy object by value. The caller shall use the object as a local proxy for subsequent communication. Return by value is the most straightforward way to return data. This decision enforces harmonization of the AUTOSAR Runtime for Adaptive Applications interface. Stack vendors may freely choose how to implement the

**Related requirements**

**Rationale**

**Release** R20-11

**Applies to** AP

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

18 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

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

If functionality is called that depends on prior initialization via

ara::core::Initialize and ara::core::Initialize has not been called, the functional cluster implementation shall treat this as a violation and shall follow SWS\_CORE\_00003 from [\[9,](#page-34-8) Specification of Adaptive Platform

Extend every API that depends on prior initialization with a specific error code (e.g. kNotInitialized ) and force callers to check this error code at every call

Calling APIs from uninitialized functional clusters that depend on prior initialization cannot perform properly. This results in undefined behavior. The problem is typically caused by misconfiguration or incomplete initialization at an earlier stage of the system startup. This cannot be handled by the caller of the API at the point in time where the error is detected. Aborting execution is the only way to signal this kind of systematic error and prevent later failures.

**called**

**Applies to** AP

**Category** None

**Remarks** No remarks.

**Release** R21-11

**Applies to** AP

**Decision**

Core].

Yes

**Constraints** No constraints were identified.

None

**Functional Clusters**

**Assumptions** Parts of the system need to be initialized statically.

(and let them abort themselves).

**Extend all APIs to report a specific error code**

<span id="page-18-1"></span>**5.2.11 The AUTOSAR Runtime for Adaptive Applications shall define only inter-**

**faces that are intended to be used by AUTOSAR applications and other**

It is explicitly prohibited to standardize implementation details, like:

application level or in platform extension APIs • Implementation inheritance in the public APIs

5

19 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

• C++ SFINAE techniques of any kind

• Private members of classes

• Classes, base-classes, functions etc. that are not used on the

**Decision**

**Rationale**

**Application affected**

**Alternatives**

**Related requirements** Software Architectural Decisions

4

implementation details are on the platform vendor.

AUTOSAR applications and other Functional Clusters

AUTOSAR C++ APIs should follow the [\[8,](#page-34-7) C++ Core Guidelines]. The exceptions for hard-real-time systems shall apply. The AUTOSAR guidelines defined in RS-General shall overrule the "C++ Core Guidelines" in case of conflict. If a part of the AUTOSAR C++ API cannot follow the "C++ Core Guidelines" for some other reason, its specification shall state the rationale (how this is done in detail, shall be aligned with the architecture group).

These guidelines are well accepted in the market. Their aim is to help C++ programmers writing simpler, more efficient, and more maintainable code. Specific guidelines for the automotive domain for C++ 14 are not available. When the upcoming version of the MISRA C++ standard is published, this decision/requirement may be replaced by a decision/requirement to follow

<span id="page-19-0"></span>**5.2.12 AUTOSAR Runtime for Adaptive Applications APIs should follow the C++**

**Constraints** Some exceptions apply like the exception-less handling of the ARA APIs.

• [RS\_AP\_00151] C++ Core Guidelines

20 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

details.

• Provide only narrow interfaces to avoid coupling to implementation

• Hide implementation details because by AUTOSAR definition the

• [RS\_AP\_00150] Provide only interfaces that are intended to be used by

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

If a functional cluster communicates with a remote peer (e.g. IPC

a particular group, a suitable notification mechanism shall be selected.

communication to a daemon) adequate error cases for communication failures shall be identified (e.g. lost communication). These error cases shall be grouped (according to the same error recovery mechanism) and if the user of the API shall receive notification (e.g. by callbacks or returning error codes) for

If notification of client is required as immediate action on error occurrence the notification mechanism shall be based on client callback. This mechanism uses registration of a state change callback handler before a client can make use of

If notification shall take place on communication attempt one of the following

• mapping to functional status information inside a data structure (e.g.

• The implementation does not depend on the type of communication interface, e.g. process local, ara::com or native IPC mechanisms are in

• Connection oriented communication is out of scope due to inherent

• There is no polling of communication status required by user of the API. • The cause of disconnected service shall be kept agnostic to the user of

• provision of error code, e.g. kServiceNotAvailable of type

ara::core::ErrorDomain::CodeType.

class object), which represent an error status

mechanism if it is useful to inform application about lost daemon.

**Rationale** The provider of the service call shall decide individually the most suitable

detection mechanisms of the protocol.

21 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

The following assumptions were made:

scope of the decision.

the API.

**Constraints** No constraints were identified. **Alternatives** No alternatives were considered.

None

**Remarks** No remarks.

**Release** R21-11

**Applies to** AP

**Category** None

**Application affected**

**Assumptions**

**Related requirements** a service.

Yes

options shall be implemented:

**Decision**

Software Architectural Decisions

Diagnostic entity shall be identical to the deployable unit within a vehicle. Deployable unit means either hardware units (ECUs), partitions or

Thus, many OEMs want to start also with this approach in Adaptive. Consequently, until there is no individual software setup with a car (e.g. because the installed options can be chosen by the driver itself) the offboard

systems could be kept consistent by stringent workflows.

AUTOSAR focused on the Software Cluster approach because it offers a more easy option to keep the two worlds consistent. The Root-Software Cluster is the individual deployable unit from the OEM perspective. Therefore, it is easy to keep the offboard world consistent if the diagnostic has identical boundaries. The production and workshop systems are often bound to the physical device.

DM core doesn't mind if a further diagnostic server is installed (in the context of a new Software Cluster) or the current diagnostic server is just extended. Partitions could be Classic Platform, Adaptive Platform or non-AUTOSAR ones.

description to document the communication content. For the development of a vehicle the AUTOSAR DEXT is used; for the offboard world typically the ASAM ODX format is used, because it offers higher flexibility across different carlines. Today it is often already a challenge to keep the two worlds consistent. But with

Diagnostics is a (non-verbose) offboard-communication using external

the dynamic deployment (offered by Adaptive Platform) it is even more challenging because in worst cases each vehicle has an individual setup of

<span id="page-21-1"></span>**5.2.15 Assert that exception-throwing constructors cannot be used if the**

error message "This constructor requires exception support.". 5

22 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

Calling a constructor that may throw exceptions as part of its defined behavior shall result in a compilation error if the compiler toolchain does not support exceptions. The compilation error shall result from a static\_assert with the

<span id="page-21-0"></span>**5.2.14 Granularity of diagnostics**

Root-Software Clusters.

installed Software Clusters.

**toolchain does not support exceptions**

**Alternatives** None, because both options are requested by the market.

**Applies to** AP

**Category** None

**Remarks** No remarks.

**Release** R21-11

**Applies to** AP

None

No

**Decision**

**Rationale**

**Application affected**

**Assumptions**

**Constraints**

**Related requirements**

**Decision**

Software Architectural Decisions

4

**Assumptions** There are toolchains targeted by AUTOSAR, which do not support exceptions.

Unintended calls to constructors that may throw exceptions are detected at compile time. static\_assert is the only viable option. Declaring the constructor protected or private is more complicated. Moreover,

static\_assert supports a customized error message which explicitly states

**Constructors that may throw exceptions shall not participate in overload**

• (Pro) Similar solution as for ara::core::Result::ValueOrThrow()

• (Con) Changes the overload set. Thus, may result in an unintended

**–** Guidelines regarding constructor overloads might help. **–** Conversion functions cannot be controlled by the AUTOSAR

• (Con) May result in lots of #ifdef in vendor-supplied headers. **Constructors that may throw exceptions shall call abort instead of**

Constructors that may throw exceptions shall call abort instead of throwing an

• (Pro) Constructors that may throw may be used even with a toolchain that does not support exceptions if it can be precluded that an exception

large-scale changes to their C++ standard library if it does not happen to

• (Con) Unintended calls to such constructors are only detected at runtime

• (Con) May be difficult to support by vendors, unless they make

exception when the compiler toolchain does not support exceptions.

**–** Unintended changes to the program flow may occur due to

**–** The problem does not exist for Result::ValueOrThrow() because the function has no overloads that are available with a

Constructors that may throw exceptions shall not participate in overload resolution when the compiler toolchain does not support exceptions.

change to the program flow instead of a compiler error.

overloads and due to conversion functions.

toolchain without exception support.

Adaptive Platform.

follow the AR-specified style.

**Implementation-specific behavior** • (Con) Violates [RS\_AP\_00111]

and only in the case of an error.

5

23 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

**throwing an exception**

is thrown.

**Rationale**

**Application affected**

**Alternatives**

**Category** None

the cause.

**Constraints** No constraints were identified.

**resolution**

Yes

Software Architectural Decisions

4

All public constructors shall be declared as noexcept. Instead of public

constructors that may throw, the named constructor idiom shall be used (even if

• (Pro) Unintended calls to constructors that may throw are detected at

• (Con) Unnecessary restriction when a toolchain is used that supports

Applications can be restarted in the scope of a FunctionGroup. Ideally, the recovery of supervision errors should be handled in the own FunctionGroup. If the recovery cannot be handled within the own FunctionGroup, it has to be escalated within the State Management. There the coordination for the

The coordination of the restart of the entire Machine has to be coordinated within the State Management of the platform-core Software Cluster.

Software Clusters are independently deployable units. They could be added later to the same Machine and then should not harm other Software Clusters (freedom from interference between Software Clusters).

The platform-core Software Cluster is the housekeeping initial Software

Management, and State Management are a mandatory part of (if it is a

**Declare all public constructors as noexcept**

• [RS\_AP\_00152] Faults inside constructor

recovery should take place. This could typically be:

• the start of other FunctionGroups or

• the restart of the entire Machine.

• the shutdown/restart of multiple FunctionGroups,

Recovery shall always be tried within the Software Cluster.

Cluster which Execution Management, Platform Health

5

24 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

the toolchain supports exceptions).

<span id="page-23-0"></span>**5.2.16 The scope for restarting processes is a FunctionGroup**

compile time.

exceptions.

**Remarks** No remarks.

**Release** R21-11

**Applies to** AP

**Related requirements**

**Decision**

**Rationale**

**Application affected**

**Assumptions**

**Category** Safety

No

**Constraints** No constraints were identified.

safety relevant Machine).

Software Architectural Decisions

4

<span id="page-24-0"></span>**5.2.17 Platform-independent development of Software Clusters of category AP-**

**Decision** Functional Cluster daemons and their startup coordination shall be part

**Assumptions** Market demand is to deliver Machines with pre-installed Adaptive Platform

non-uniform integration of the platform software.

Cluster of category APPLICATION\_LAYER.

of Software Clusters of category PLATFORM\_CORE or PLATFORM.

This allows uniform and platform-independent integration of Software Clusters of category APPLICATION\_LAYER. Consequently, it shall not be necessary to take care of the platform software when developing an Software

**No limitation for allocation of platform software to Software Clusters**

Do not make any limitations of platform software. This can lead to a

25 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

Applications can be restarted in the scope of a Software Cluster. The Software Cluster is for deployment and not visible in runtime. Thus, it

**Restart individual application processes**

cannot be used in this context.

**Alternatives**

**Related requirements**

**Remarks** No remarks.

**Release** R21-11

**Applies to** AP

**Category** None

**Remarks** No remarks.

**Release** R21-11

**Rationale**

**Application affected**

**Alternatives**

**Related requirements** None

**PLICATION\_LAYER**

Yes

software. **Constraints** No constraints were identified.

None

Software Architectural Decisions

<span id="page-25-0"></span>**5.2.18 Functional Clusters shall standardize their logging/tracing**

standardized log-/trace messages.

**Rationale** Standardized logging/tracing within Functional Clusters allows a harmonized evaluation of logging/tracing on vehicle-level.

is necessary to enable automated analysis.

Functional Clusters shall standardize their logging/tracing for common use-cases demanded by the market. The standardization shall be for the non-verbose logging/tracing. If applicable it shall be summarized by two standardized tables (one for logging and a second for tracing) listing all

Logging/tracing is necessary for a variety of use cases (root cause analysis, auditing, debugging). Especially, in a distributed environment a harmonization

The decision for a service interface or a C++ library interface should be based on design criteria associated with usability of an interface for the API consumer, efficient usage of Adaptive Platform resources and required capabilities of the

implemented by means of a library interface. The decision should consider the

• Using modelled data types that can be used for code generation. • Support for various features of service oriented communications: A service interface offers elements such as method, event, trigger, field to satisfy certain types of communication patterns. In addition it is possible to aggregate any types of these elements in a single service interface. Such communication features are not offered via library interface. • **Support for flexible discovery of communication endpoints** − **if a service interface is implemented, consumer of the service does not** 5

communication. In case of conflicting criteria an interface should be

Criteria to favor a service based interface design:

5

26 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

**Applies to** AP

**Category** None

**Remarks** No remarks.

**Release** R21-11

**Applies to** AP

Yes

**Constraints** No constraints were identified.

None

**No standardized logging**

Do not standardize logging at all.

<span id="page-25-1"></span>**5.2.19 Guidance whether to define a service or a C++ interface**

various design aspects.

**Decision**

**Application affected**

**Assumptions**

**Alternatives**

**Related requirements**

**Decision**

Software Architectural Decisions

4

• Is focused on data transport.

communication.

**realized.**

**Rationale**

**Application affected**

**Alternatives**

**Category** None

No

**Assumptions** No assumptions were made. **Constraints** No constraints were identified.

Advantages:

Disadvantages:

Criteria to favor a library based interface design:

• Reduced effort in respect to configuration.

as possible for suppliers and application developers".

unsure whether a service interface is beneficial.

**Always use service interfaces**

**might be deployed among different machines.**

4 **have to care about location of service instances. Possibly a service**

• Reduced overhead on communication control - a library interface doesn't require maintenance of the communication channel between provider and consumer. Certain types of communication patterns might show better performance like infrequent exchange of data, peer-to-peer

• **Additional functionality beyond the pure data transport can be**

The quality requirements demand that "the use of the standard shall be as easy

If endpoint configuration, service discovery or remote calls are required, it is sensible to use the existing functionality for services instead of individual solutions. The quality requirements also demand that "the holistic approach

C++ library interfaces are simpler and may be more efficient. They also leave more freedom for the implementation because they allow an implementation that runs in the process of the Adaptive Application. The quality requirements

implementation. Runtime efficiency refers to all resource consumption, CPU, RAM, ROM". Therefore, C++ library interfaces should be preferred if it is

shall not be broken (avoid different approaches in one standard)".

demand that "the specification shall allow for a run-time efficient

• Same kind of interface for all Functional Clusters.

of Communication Management is not required. 5

27 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

• Not always the most natural way for application developers.

Unnecessary complexity and implementation restrictions if functionality

Software Architectural Decisions

4

• Same kind of interface for all Functional Clusters.

• Not always the most natural way for application developers. Would require individual solutions for service discovery and selection.

An in-process implementation to be run in the process of the calling Adaptive Application is only possible for Functional Clusters with a C++ library interface. Functional Clusters with a service interface require a dedicated process.

According to this decision, Network Management should provide a C++ library interface. Nevertheless, Network Management keeps using a service interface

A Software Cluster is already a structural deployment entity and is technically the smallest unit that can be individually installed and updated on a Machine (by means of a Software Package). This means that also a delta-update (like updating only a single process within this Software Cluster) requires a new

The alternative of structurally nested Software Cluster was realized in AUTOSAR, but the market use-cases could also be realized via Software

28 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

**Always use C++ library interfaces**

to maintain backward compatibility.

version of the Software Cluster.

**Support nested Software Clusters**

Cluster with their functional dependencies. **Remarks** Discontinue structurally nested Software Clusters (aka Sub-SWCL).

<span id="page-27-0"></span>**5.2.20 Support only functional dependencies between Software Clusters**

**Decision** Only functional dependencies between Software Clusters shall be supported.

Advantages:

Disadvantages:

None

**Release** R22-11

**Applies to** AP

**Category** None

**Release** R22-11

No

**Assumptions** No assumptions were made. **Constraints** No constraints were identified.

None

**Remarks**

**Related requirements**

**Rationale**

**Application affected**

**Alternatives**

**Related requirements** Software Architectural Decisions

Functional clusters shall define an error handling strategy for each detectable error - regardless whether the root cause of a runtime issue is internal or external to the cluster. The error handling shall be documented in software specification for all types of detectable errors with the following information:

• requirements on executed or suppressed tasks of other software

If error handling may involve several software components, a functional cluster shall avoid to implicitly rely on behavior of other software components (like other functional clusters, adaptive applications, base software such as driver

mechanisms, the "design by contract" principle shall apply. This principle can be realized by a consistent documentation of error handling in the specifications

components, defined in terms of pre- or postconditions

and kernel modules ..). For non-obvious or-non trivial error handling

For complex error cases with different involved software components

handling. So far tool support is not considered for this.

A design by contract documentation is not needed for

29 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

returned to the caller of a method

contract description

consistency of error handling needs to be reviewed. The documentation in the different software specification constitute to a "design by contract" on error

• obvious errors, e.g. represented by a commonly defined error code

Example: If a rollback to a previous software cluster version fails, due to a corrupted file system it is insufficient to stay in state kRollingBack without

• errors with pure local scope to the functional cluster need no design by

• mechanism to respond to a detected error • timing constraints on detection and response

of the involved software components.

• Safety • Security

**Alternatives** No alternatives were considered.

notification.

None

**Release** R22-11

Yes

<span id="page-28-0"></span>**5.2.21 Responsibility of clusters for error handling**

**Applies to** AP

**Decision**

**Rationale**

**Category**

**Application affected**

**Assumptions**

**Constraints**

**Remarks**

**Related requirements** Software Architectural Decisions

<span id="page-29-0"></span>**5.2.22 The introduction of virtual functions requires approval**

**Decision** Any change to the AUTOSAR Adaptive Platform APIs that introduces new virtual functions shall be presented to WG-A-AP for approval.

The AUTOSAR Adaptive Platform APIs are designed to be directly

afterwards general design patterns should be derived from them.

The AUTOSAR Adaptive Platform APIs are designed to be directly implemented by a stack vendor (in general no abstract classes, no virtual

functions that need to be implemented by a stack vendor).

This section lists architectural decisions that have been made for the AUTOSAR Clas-

The order of structure elements as defined by the SWS is considered as part of the standard. Implementation specific optimizations, e.g. a re-ordering of structure elements by size to avoid alignment gaps, are therefore not standard

<span id="page-29-2"></span>**5.3.1 The ordering of structure elements is a binding part of the standard**

**Rationale** Object code interoperability could be jeopardized by deviating structure type

5

30 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

**Remarks** The roll-out shall not affect classes with virtual functions that are already

specified in a released document.

implemented by a stack vendor. For example, there are in general no abstract classes or virtual functions defined that a stack vendor has to implement. Thus, there is no need to define virtual functions in general. However, for some use cases such virtual functions may be required (for example callbacks that shall be implemented by an application). Such use cases will be collected and

**Applies to** AP

**Category** None

**Release** R22-11

<span id="page-29-1"></span>**5.3 Classic Platform**

sic Platform only.

**Applies to** CP

**Category** None

**Decision**

No

**Constraints** No constraints were identified. **Alternatives** No alternatives were considered.

None

compliant.

definitions.

**Rationale**

**Application affected**

**Assumptions**

**Related requirements** Software Architectural Decisions

4

where no element names are involved at all.

**No standardized order of structure elements**

An implementation is free to do any desired re-ordering.

31 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

Structure elements are usually accessed via name, which means that the order shouldn't matter. There are however valid use-cases like the initialization of structures without designated initializers (e.g. my\_struct x = {0, 42})

The order of structure elements in the SWS is not prescribed by the standard.

In resource optimized implementations, structure elements are usually ordered by size to avoid alignment gaps. This helps to increase efficiency and reduces memory consumption. Nevertheless some structures defined in AUTOSAR do

**Application affected**

**Assumptions**

**Alternatives**

**Remarks**

**Related requirements**

**Constraints** None

**Release** R21-11

Yes

not follow this rule.

None

Software Architectural Decisions

<span id="page-31-0"></span>**5.3.2 Types of standardized header files**

**Rules:**

There shall be only 3 types of headers:

1. The module header (e.g. NvM.h, CanIf.h, EcuM.h, ...) 2. The private header between two modules (e.g. BswM\_Sd.h,

Can\_GeneralTypes.h, ComStackTypes.h, ...)

is however free to have such headers for its own purpose.

• A library cannot have private headers by definition

**Rationale** This is sufficient for an external view to answer the question which header is

**BSW implementation focused header file concept**

32 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

Keep the current BSW implementation focused header file concept.

• Shared headers only consist of types and enums (No function

• All header files are self-contained

Rte\_<Mip>.h)

prototypes...)

**Consequences:**

needed by a user.

No

None

**Category** None

**Assumptions** None **Constraints** None

**Remarks** None

**Release** R21-11

**Application affected**

**Alternatives**

**Related requirements** via <Mip>\_Externals.h

3. The shared header (e.g. PlatformTypes.h, StandardTypes.h,

Any additional headers are no longer necessary and are dropped/removed from the SWS. This means that they are no longer standardized. An implementation

• A module which uses types of another BSW in its own interface must consider moving such types into a shared header (Exception: types of service interfaces which are generated by the RTE and are available via

• Shared headers do never depend on other module or private headers • For callouts to integration code or CDDs: The prototypes are available

• The tables for types and APIs (C interface) shall have a line "Available via" to indicate the name of the header which exports the type/function

Adc\_SchM.h, Dcm\_Externals.h, ...)

**Applies to** CP

**Decision**

Software Architectural Decisions

If a function from a BSW module requires an incompatible change, the change

of the API name shall be based on this decision matrix:

**--> [API shall be renamed (==new API, old to obsolete)] -------------------------------------------------------------- [Adding/removing of a parameter with change of behavior]**

**[Adding/removing of a parameter without change of behavior]**

information which new API shall be used instead.

2. In the release + 1: remove the old function

**Rationale** The approach provides the best backward compatibility rating and offers a

**[Changing an existing type / return type with change of behavior]**

**[Changing an existing type / return type without change of behavior]**

**[Major change of the behavior of a function without a change of the prototype]**

If a new API replaces the old one, the old (obsoleted) API shall contain

A) For external APIs, that are not also used by other BSW modules, the

1. Introduction of the new function AND setting the existing old one to

B) For other APIs, which are mainly or exclusively used between the BSW modules, the change shall become immediately visible (direct change of the

The changed function is a normal service function. Callouts (functions where the prototype is defined by the module, but not the code) may be handled

Instead of adding a new function the existing one can also be directly changed. • (Pro) If only i.e. arguments were added/removed, then the name of the

• (Con) Does not support a migration phase for users 5

33 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

**--> [NO: Direct change, "Bug", "Optimization"]**

following life cycle changes shall apply:

existing function, no "obsolete" setting)

**Directly change existing function**

function does not change

"obsolete"

migration time for users.

<span id="page-32-0"></span>**5.3.3 Guidance for incompatible API changes**

**[change]**

**--> [YES]**

**--> [YES]**

**--> [NO]**

**--> [YES]**

**Applies to** CP

**Category** None

**Constraints** None

No

differently.

**Application affected**

**Assumptions**

**Alternatives**

**Decision**

Software Architectural Decisions

4

If it is already known that the function may change in the future then the

• (Pro) Allows compatible extensions of arguments for future use cases • (Con) Requires variable length arguments ("...") which cause MISRA

The drawback of the decision is that the new function requires a new function

For real bugs where the existing prototype can not support the already defined behavior ("does not work at all") a direct change without migration phase is

If a C type is changed (e.g. a structure gets a new field) and such type is used

in a prototype, the change of the type is considered compatible. So no mandatory change of the function prototype (e.g. function name) is needed.

34 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

**Prepare function for future changes**

issues (?)

name.

None

**Release** R22-11

preferable.

**Remarks**

**Related requirements** arguments could be provided as tag/value pairs.

Software Architectural Decisions

**References**

<span id="page-34-0"></span>[1] Glossary

AUTOSAR\_TR\_Glossary

<span id="page-34-2"></span>[3] Layered Software Architecture

[tion\\_and\\_Fragmentation](https://www.researchgate.net/publication/295010953\hskip 0em{}_Dynamic\hskip 0em{}_Memory\hskip 0em{}_Allocation\hskip 0em{}_and\hskip 0em{}_Fragmentation)

<span id="page-34-7"></span>[8] C++ Core Guidelines

AUTOSAR\_EXP\_SWArchitecture

<span id="page-34-1"></span>[2] Explanation of Adaptive Platform Software Architecture

[https://www.researchgate.net/publication/295010953\\_Dynamic\\_Memory\\_Alloca-](https://www.researchgate.net/publication/295010953\hskip 0em{}_Dynamic\hskip 0em{}_Memory\hskip 0em{}_Allocation\hskip 0em{}_and\hskip 0em{}_Fragmentation)

<https://github.com/isocpp/CppCoreGuidelines/blob/master/CppCoreGuidelines.md>

35 of 35 Document ID 1078: AUTOSAR\_EXP\_SWArchitecturalDecisions

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

<span id="page-34-3"></span>[4] Dynamic Memory Allocation and Fragmentation

<span id="page-34-4"></span>[5] Dynamic Memory Allocation on Real-Time Linux

<https://doi.org/10.1109/EMRTS.2004.1311009>

<span id="page-34-6"></span>[7] The Memory Fragmentation Problem: Solved? <https://doi.org/10.1145/286860.286864>

<span id="page-34-8"></span>[9] Specification of Adaptive Platform Core AUTOSAR\_SWS\_AdaptivePlatformCore

<https://static.lwn.net/images/conf/rtlws-2011/proc/Jianping.pdf>

<span id="page-34-5"></span>[6] TLSF: a new dynamic memory allocator for real-time systems

Software Architectural Decisions