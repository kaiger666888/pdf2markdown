1 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

**Document Title** Requirements on Operating

System

**Document Change History**

No content changes

Final to published

Run-Time Interface"

Incorporation of concept

BSW"

tracing

Merging of

Editorial changes

power saving mode

Updated according to

minor changes

changed Document Status from

minor corrections / clarifications /

minor corrections / clarifications /

"Mechanisms and constraints to protect ASIL BSW against QM

Requirements added to support

Formal rework of requirement

TPS\_standardization template as

AUTOSAR\_SRS\_MultiCoreOS

Incorporation of concept "AUTOSAR

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

**Document Identification No** 8

Removed requirement for the OS to

descriptions to aid understanding

ensure that interrupt priority registers are consistent with OS

Various minor changes to

Legal disclaimer revised

Legal disclaimer revised

Document meta information

 "Advice for users" revised "Revision Information" added

Legal disclaimer revised

Minor formal changes

Initial Release

Small layout adaptations made

configuration

extended

2 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

3 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

6 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

<span id="page-5-0"></span>**1 Scope of this document**

operating system.

The goal of this document is to define the high-level requirements for the AUTOSAR

7 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

<span id="page-6-0"></span>**2 How to Read this Document**

The representation of requirements in AUTOSAR documents follows the table

In requirements, the following specific semantics shall be used (based on the

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in

SHALL: This word means that the definition is an absolute requirement of the

SHALL NOT: This phrase means that the definition is an absolute prohibition

MUST: This word means that the definition is an absolute requirement of the

MUST NOT: This phrase means that the definition is an absolute prohibition of

may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

SHOULD: This word, or the adjective "RECOMMENDED", mean that there

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

<span id="page-6-1"></span>**2.1 Conventions to be used**

specified in [TPS\_STDT\_0078].

Internet Engineering Task Force IETF).

this document are to be interpreted as:

specification due to legal issues.

choosing a different course.

feature the option provides.)

the specification due to legal constraints.

any behavior described with this label.

specification.

of the specification.

8 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

<span id="page-7-0"></span>**2.2 Acronyms and abbreviations**

API Application Programming Interface

OIL OSEK Implementation Language

OSEK/VDX Offene Systeme und deren Schnittstellen für die Elektonik im Kraftfahrzeug

*Abbreviation Description*

BSW Basic Software COM Communications ECU Electronic Control Unit

ISR Interrupt Service Routine

MCU Microcontroller Unit MPU Memory Protection Unit NM Network Management

OS Operating System

SWC Software Component

SC Single-Core SW Software

HW Hardware

MC Multi-Core

9 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

Additionally, each requirement contains a state information. The state can be one of

Each requirement has its unique identifier starting with BSW as prefix. For any review annotations, remarks and/or questions please refer to this unique ID rather than

<span id="page-8-0"></span>**3 Requirements Guidelines**

All Requirements shall have the following properties:

 The <...> module shall/should/may ... The <...> module's environment shall ...

atomic if it cannot be split up in further requirements.

Requirements shall be testable by analysis, review or test.

The source and status of a requirement shall be visible at all times.

 The <...> configuration shall... The function <...> shall ... The <...> SWS shall ... The hardware shall ...

<span id="page-8-1"></span>**3.1 Requirements quality**

Redundancy

Clearness

requirements

Examples:

Atomicity

Testability

Traceability

Formulation

function…").

<span id="page-8-3"></span>chapter or page numbers!

the following.

**3.3 Requirements status**

<span id="page-8-2"></span>**3.2 Requirements identification**

Existing specifications shall be referenced (in form of a single requirement). Differences to these specifications are specified as additional requirements.

Requirements shall not be repeated within one requirement or in other

All requirements shall allow one possibility of interpretation only. Only technical terms of the glossary may be used. Furthermore, it must be clear

from the requirement, what object the statement is a requirement on.

Each Requirement shall only contain one requirement. A Requirement is

All requirements shall be formulated so that they can be interpreted without the surrounding context (for example: "the function Xyz…" instead of "this

10 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

Open The requirement has been created by a member of the WP but not

Proposed The requirement has been reviewed during the WP meeting. It is

Approved The requirement has been reviewed and approved by all WP

Conflict The requirement has been reviewed, but there are conflicts (e.g.

contradictions with other requirements) which could not be resolved

accepted, but there are still open issues pending.

yet discussed in the WP meeting.

Rejected The requirement has been reviewed and rejected.

*Thus, all requirements finalized are in the state "Approved".*

State: Description:

participants.

so far.

11 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

<span id="page-10-0"></span>**4 Requirement Specification**

source

read access

RS\_BRF\_01224 AUTOSAR OS shall support timing protection

RS\_BRF\_00206 AUTOSAR shall support multi-core MCUs

RS\_BRF\_01256 AUTOSAR OS shall offer support to switch off cores

RS\_BRF\_01184 AUTOSAR shall support different methods of degradation

RS\_BRF\_01200 AUTOSAR OS shall be backwards compatible to OSEK OS

RS\_BRF\_01096 AUTOSAR shall support start-up and shutdown of ECUs RS\_BRF\_01208 AUTOSAR OS shall support to start lists of tasks regularly

RS\_BRF\_01232 AUTOSAR OS shall support isolation and protection of application software

RS\_BRF\_01240 AUTOSAR OS shall support communication between OSApplications

RS\_BRF\_01248 AUTOSAR OS shall support to terminate and restart OSApplications

RS\_BRF\_01264 AUTOSAR OS shall support multi-core deadlock free mutual exclusion

RS\_BRF\_01216 AUTOSAR OS shall support to synchronize ScheduleTables to an outside time

RS\_BRF\_02008 AUTOSAR shall provide mechanisms to protect the system from unauthorized

<span id="page-10-1"></span>**4.1 Traceability**

Feature no Feature name

12 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

<span id="page-11-0"></span>**4.2 Real-Time Operating System**

The real-time operating system in an embedded automotive ECU builds the basis for the dynamic behavior of the software. It manages the scheduling of tasks and events, the data flow between different tasks and provides features for monitoring and error

However, in automotive systems the requirements on an operating system are highly domain specific. For instance, in the body, powertrain and chassis domains, the focus is on efficient scheduling of tasks and alarms, handling of shared resources and deadline monitoring. The used operating system has to be very efficient in

In multimedia and telematics applications, the feature set provided by the operating system and also the available computing resources are significantly different. Here, on top of pure task management, also complex data handling (e.g. streams, flash file systems, etc.), memory management and often even a graphical user interface are

The classic domain of an automotive OS covers the core features of scheduling and synchronization only. In the AUTOSAR architecture the additional features discussed above are outside the scope of the OS. Such features are covered by the other AUTOSAR Basic Software Modules. (e.g. COM provides a communication abstraction). Integrating the feature sets of other OSs (e.g. QNX, VxWorks and Windows CE etc.) into a monolithic OS/communication/drivers structure is not possible under architectural constraints of AUTOSAR. Therefore, the AUTOSAR OS

<span id="page-11-1"></span>**4.2.1 Functional description**

runtime and small in memory footprint.

shall consider only the core features.

handling.

contained in the OS.

13 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

by any task or ISR.

<span id="page-12-0"></span>**4.2.2 Core Operating System requirements**

**Rationale:** Guarantee migration progress

changed.

the same processor.

In AUTOSAR:

**compatible to the API of OSEK OS**

**Supporting Material:** [STD\_OSEK\_OS]

**isolation and fault recovery capabilities**

**Type:** Valid

**Dependencies:** --

**Type:** Valid

⌋(RS\_BRF\_01200)

⌈

⌈

**4.2.2.1 [SRS\_Os\_00097] The OS shall provide an API that is backward** 

**Description:** The OS shall provide an API that is backward compatible to the API of

**Use Case:** Existing driver software can be reused as its interface to the OS is not

**4.2.2.2 [SRS\_Os\_11001] The OS shall provide partitions which allow for fault** 

**Description:** The OS shall provide partitions (Fault Containment Regions) which allow for fault isolation and fault recovery capabilities. **Rationale:** AUTOSAR permits mutliple logical applications to co-exist on the same

OSEK OS has the following rules OS object manipulation:

Alarms can be manipulated by any task or ISR.

Extending this general scheme to table-based schedules

This loose ownership of OS objects (tasks, ISRs, alarms, events, schedule tables, resources) makes it difficult to contain certain classes of faults at runtime, for example one software component incorrectly cancelling an alarm belonging to another software component. It is therefore necessary to define the relationship between OS objects and the software components or

declare this at configuration time.

functionality provided by OSEK OS.

OSEK OS. Valid requirements shall be integrated as an extension of the

processor. The existing specification of OSEK OS is not aware of multiple logical applications residing on a single processor. There is therefore no facility for the containment of faults. A fault in one application could propagate to another application resident on the same processor. For example, an error in one software component or basic software module may result in a fault being detected in another software component and/or basic software module whose only relation to the faulty part is that it is resident on

Tasks and ISRs are the executable objects managed by the OS.

Standard resources can be manipulated by only those task/ISRs that

 Events can be set by any task or ISR. Events can only be waited on or cleared by those tasks that declare this at configuration time.

(SRS\_Os\_00098) means that Schedule Tables can be manipulated

basic software module to which they belong so that fault containment can be

Furthermore, defining an OS-Application allows a memory protection domain

after a ShutdownOS() call. These functions are already defined in OSEK OS

objects associated with a software component from executing.

The OS shall provide a higher-level abstraction to allow the user to group existing OS objects (tasks, ISRs etc.) so that objects in the group can be manipulated only by objects in the same group. Such a group is called an

achieved at runtime.

OS-Application.

**Dependencies:** -- **Supporting Material:** --

**Type:** Valid

**Supporting Material:** ⌋( RS\_BRF\_01096)

**interrupt vector table**

**Type:** Valid

**Dependencies:** -- **Supporting Material:** --

**Use Case:** Integration of other modules.

⌈

⌈

⌋()

⌋(RS\_BRF\_01232,RS\_BRF\_01234)

**Rationale:** Needed by SPAL.

to be provided (see [\[SRS\\_Os\\_11005\] \)](#page-17-3). **Use Case:** Under a failure condition the fault handling mechanism needs to stop all

**4.2.2.3 [SRS\_Os\_11018] The OS shall provide interrupt mask functions** 

and the usage is now extended.

**Description:** The OS shall provide interrupt mask functions before calling StartOS() and

**Use Case:** The SPAL drivers are required to manipulate the interrupt mask before, during and after normal OS operation. **Dependencies:** C initialization has to be performed before these functions can be used.

**4.2.2.4 [SRS\_Os\_11019] The AUTOSAR OS generation tool shall create the**

**Description:** The AUTOSAR OS generation tool shall create the interrupt vector table for. **Rationale:** Each ECU will need to have an interrupt vector table. The operating system

> configuration already contains details about all interrupts used by the system. The AUTOSAR OS generation tool shall be the final tool in the

development process that generates the interrupt vector table.

14 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

15 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

<span id="page-14-0"></span>**4.3 Statically Defined Scheduling**

In many applications it is necessary to statically define the activation of a set of tasks related to each other. This can be for guaranteeing data consistency in data-flow based designs, synchronizing with a time-triggered network, guaranteeing correct

A time-triggered operating system is often proposed as a solution to this problem. However, time is simply an event so any event triggered OS, including OSEK OS, can implement a scheduler for statically scheduled real-time software in automotive

The requirements for schedules tables provide an OSEK OS object that can be

**4.3.2.1 [SRS\_Os\_00098] The Operating System shall provide statically** 

**Description:** The Operating System shall provide statically configurable schedule tables based on time tables as an optional service. **Rationale:** Requirement of Standard Core users. Table based schedules are more

**Use Case:** Release a number of tasks synchronously with a statically defined inter-

**4.3.2.2 [SRS\_Os\_00099] The Operating System shall provide a mechanism** 

**Description:** The Operating System shall provide a mechanism which allows switching

**Rationale:** For different application states (e.g. init, start-up, pre-start, normal operation,

between different schedule tables.

efficient and easier to understand than tasks activated by OSEK alarm

the stack-based scheduling policy or an additional OS specification.

diagnosis, pre-sleep, shut down) different schedules are necessary.

Adding a table-based scheduling mechanism approach as an extension to OSEK OS provides users with the ability to construct an OSEKtime-like dispatcher table without needing to introduce the unnecessary restrictions of

**configurable schedule tables based on time tables as an optional service**

manipulated in the same way as an OSEKtime dispatcher table.

services.

arrival time.

**which allows switching between different schedule tables**

**Use Case:** ECU modes controlled by ECU State Manager

<span id="page-14-1"></span>**4.3.1 Functional Overview**

run-time phasing, etc.

electronic control units.

<span id="page-14-2"></span>**4.3.2 Requirements**

**Type:** Valid

**Dependencies:** -- **Supporting Material:** --

**Type:** Valid

**Supporting Material:** --

**Dependencies:** SRS\_OS\_00098

⌋( RS\_BRF\_01208)

⌈

⌈

16 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

**4.3.2.3 [SRS\_Os\_11002] The operating system shall provide the ability to synchronize the processing of schedule tables with a global system time base**

**Description:** The operating system shall provide the ability to synchronize the processing

for users coming to the AUTOSAR OS from OSEKtime.

**Rationale:** It is necessary for some distributed applications to be synchronized to a

**Use Case:** Users migrating from OSEKtime dispatcher tables can replicate the similar

OS specification.

of schedule tables with a global system time base. It shall support immediate (hard) synchronization and gradually adapting (smooth) synchronization.

global (to the relevant applications) timebase. This type of feature is needed

functionality with schedule tables without needing to introduce an additional

⌋(RS\_BRF\_01208)

**Type:** Valid

**Dependencies:** --

**Supporting Material:** ⌋(RS\_BRF\_01216)

⌈

17 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

A monitoring function detects an error at an appropriate stage in execution and not the instant that the error occurs. Consequently, any monitoring function is the

**4.4.2.1 [SRS\_Os\_11003] The operating system shall be able to monitor stack** 

**Description:** The operating system shall be able to monitor stack usage and check for a

**Use Case:** If a system where an application could overflow its stack is implemented on

**Rationale:** On some hardware it will not be possible to implement any sophisticated

stack overflow on a per executable object basis (task/ISR).

memory protection. Stack monitoring provides an alternative (but less secure) solution where some protection is deemed better than none.

hardware that cannot support true memory protection, stack monitoring is a

**usage and check for a stack overflow on a per executable object basis** 

detection of a failure at runtime rather than the prevention of a fault.

useful alternative.

<span id="page-16-0"></span>**4.4 Monitoring Facilities**

<span id="page-16-1"></span>**4.4.1 Functional Overview**

<span id="page-16-2"></span>**4.4.2 Requirements**

**Type:** Valid

**Dependencies:** -- **Supporting Material:** --

⌋(RS\_BRF\_01232)

⌈

18 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

**Dependencies:** Note that satisfying this requirement implies the satisfaction of the stack

bounded by memory write access control.

The AUTOSAR concept requires multiply-sourced OS-Applications to co-exist on the same processor. To prevent unexpected interaction between these OS-Applications it is necessary to provide mechanisms that protect them from one another. There are

1. For a safety-critical system, the development of a safety-case is made much easier if individual OS-Application safety cases can be integrated into an overall safety case. This is only feasible if it can be demonstrated that at least a fault in one OS-Application cannot propagate beyond its own boundary and cause a fault

2. Suppliers can only be expected to take responsibility (and some liability) for their software components and/or basic software modules if they can be assured that

Both of these use-cases can be satisfied by the addition of protection mechanisms to

<span id="page-17-3"></span>**4.5.2.1 [SRS\_Os\_11005] The operating system shall prevent an OS-Application** 

**Description:** The operating system shall provide the ability of partitioning OS-Applications

**Rationale:** Where multiple OS-Applications (of different software integrity) are resident

preventing a memory access error from generating a fault.

memory of other OS-Applications.

with respect to memory and prevent an OS-Application from modifying the

on the same processor, their memory will be globally writable by any code. This means that the data of one OS–Application could be corrupted by another unrelated OS-Application (i.e. there is fault propagation between OS-Applications). For example a task of an OS-Application may overflow its stack, causing static data of an unrelated OS-Application to be corrupted,

To permit reasoning about adequate independence between the functions of different integrity levels, it is essential that this is prevented at runtime. Note that SRS\_Os\_11003 is different: It only detects fault rather than

monitoring requirement as a stack overflow cannot occur if the stack is

The write access protection needs appropriate hardware support.

their software cannot be incorrectly blamed for a processor-wide failure.

OSEK OS. The following sections outline the areas of protection.

**from modifying the memory of other OS-Applications**

causing it to fail.

<span id="page-17-0"></span>**4.5 Protection Facilities**

in another, unrelated, OS-Application.

<span id="page-17-2"></span>**4.5.2 Memory Protection requirements**

**Type:** Valid

**Use Case:** --

**Supporting Material:** ⌋(RS\_BRF\_01232)

<span id="page-17-1"></span>**4.5.1 Functional Overview**

two major use-cases:

⌈

**4.5.2.2 [SRS\_Os\_11006] The operating system shall allow tasks and ISRs** 

**Description:** The operating system shall allow tasks and ISRs within an OS-Application to exchange data using direct access to shared memory.

> reasons at runtime (e.g. using global variables). However, in AUTOSAR multiple OS-Applications will share a processor and therefore any data communication that happens through shared memory breaks the memory

the reception of CAN frames from the vehicle network but uses a task to process the contents of the CAN frame to reduce ISR level blocking.

number of software components/basic software modules will have to be included multiple times in a software build. This has two implications:

2. a problem is introduced for software maintenance as a modification to logically shared code will have to be made to every instance of the code in a build of an ECU (a single change has become multiple

Therefore, it is necessary to provide OS-Applications with the ability to share data using memory which is globally accessible to tasks and ISRs within the application but which is not accessible to other OS-Applications i.e. shared

**Rationale:** It is common to exchange data using shared memory for performance

memory local to scope of an OS-Application. **Use Case:** An OS-Application implements communication and uses an ISR to handle

**4.5.2.3 [SRS\_Os\_11007] The operating system shall allow OS-Applications to** 

**Description:** The operating system shall allow OS-Applications to execute shared code. **Rationale:** If code cannot be shared then any piece of software that is common to a

1. a large increase in code space

changes)

protection scheme.

**within an OS-Application to exchange data** 

**Type:** Valid

**Dependencies:** --

⌋(RS\_BRF\_01240)

**execute shared code**

**Type:** Valid

**Dependencies:** --

**Type:** Valid

**Supporting Material:** ⌋(RS\_BRF\_01240)

**Applications**

⌈

**Supporting Material:** [DOC\_WP112\_REQ],

**Use Case:** Using shared libraries.

⌈

⌈

19 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

accesses does provide protection if required

**4.5.2.4 [SRS\_Os\_11000] The OS may offer support to protect the memory sections of an OS-Application against read accesses by all other OS-**

Application against read accesses by all other OS-Applications.

provides a way of trapping such faults as soon as they occur.

data. This could result in failures at runtime. Preventing read accesses

A secondary issue is security. While it is not anticipated that there are any security implications between OS-Applications on the same processor, read

**Description:** The OS may offer support to protect the memory sections of an OS-

**Rationale:** If a task/ISR can read from any memory then it may operate on incorrect

20 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

The OS must preserve both its own integrity and the integrity of the OS-Applications

remedying a fault are therefore reduced.

**Use Case:** An object in one OS-Application executing for too long, causes an object in

another OS-Application to miss its deadline as a result.

**Use Case:** Security: protect secret keys; Debugging support

**4.5.3.1 [SRS\_Os\_11008] The OS shall not allow a timing fault in any OS-**

**Description:** The OS shall not allow a timing fault in any OS-Application to propagate to a

 exceeding a specified execution time exceeding a specified arrival rate **Rationale:** When these parameters are specified for every task/Category 2 ISR in the

always meets its deadline.

performance deadlines.

(or their constituent parts).

means two important things:

different application resident on the same processor. A timing fault is defined

system it is possible to determine whether or not each task/ Category 2 ISR

Timing correctness on an ECU running any fixed-priority pre-emptive OS, including OSEK OS, can only be guaranteed using schedulability analysis. This uses information about the tasks and interrupts (how often they run, how long they run for, which resources they access, how long they hold them for) and then calculates that the system will meet its real-time

The scope of timing protection is to ensure that an AUTOSAR system that has been shown to meet its deadlines does not violate the model used for analysis at runtime due to failures in the functional behavior of applications

Strict enforcement of the assumptions of the real-time performance analysis

1. A timing fault is detected early, and hence can be picked up earlier in the software life cycle. For example, a faulty software component from a supplier can be rejected prior to full integration test. The costs of

2. A timing fault is not propagated. By detecting the fault as it occurs the effects of the fault are confined to the OS-Application where the fault occurred. Thus the problems of real-time failures induced in the wrong sub-system (or even the wrong ECU in a network) are eliminated.

**Dependencies:** -- **Supporting Material:** --

**Application to propagate**

**Type:** Valid

**Dependencies:** -- **Supporting Material:** --

that it schedules at runtime.

<span id="page-19-1"></span>**4.5.4 Service Protection requirements**

⌋(RS\_BRF\_01224)

<span id="page-19-0"></span>**4.5.3 Timing Protection requirements**

as:

⌋( RS\_BRF\_02008)

⌈

**4.5.4.1 [SRS\_Os\_11009] The operating system shall prevent the corruption of** 

**Description:** The operating system shall prevent the corruption of the OS by any call of a

**Rationale:** If it was possible to place the OS into an unknown state, or corrupt OS data

on the same processor. This means that either:

This increases the integrity of the OS itself. **Use Case:** Avoid undefined behavior from e.g. calling services from wrong context. **Dependencies:** In case the current specification of OSEK OS allows configurations which do

**4.5.4.2 [SRS\_Os\_11010] The operating system shall prevent an OS-Application** 

**Description:** The operating system shall prevent an OS-Application modifying OS objects that are not owned by that OS-Application. **Rationale:** An OS-Application could manipulate objects in another OS-Application that

configurations can not be selected.

**modifying OS objects that are not owned by that OS-Application**

the possible sources of the fault. **Use Case:** Canceling an alarm that activates a task in another OS-Application **Dependencies:** In the case where the current specification of OSEK OS allows

selected.

structures at runtime then this would damage every OS-Application resident

 every OS service call must have defined behavior in all cases; or the OS must not allow service calls to be made from contexts that would potentially result in the OS being placed into an undefined

not protect the OS the AUTOSAR configuration has to make sure that these

cause it to behave outside the scope of its design at runtime. Protecting the

manipulate an object owned by another OS-Application, for example through OS service calls, causing potential failure in another OS-Application, unless access to the object expressly granted at configuration time. This increases the ability to trace faults arising from OS-Application coupling by restricting

integrity of OS-Applications means that one OS-Application cannot

configurations which do not protect OS-Applications, the AUTOSAR configuration has to make sure that these configurations can not be

**the OS by any call of a system service**

system service.

state.

**Type:** Valid

**Supporting Material:** --

**Type:** Valid

**Supporting Material:** --

**the OS**

**Type:** Valid

⌋(RS\_BRF\_01232)

⌋(RS\_BRF\_01232)

⌈

⌈

⌈

21 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

**Rationale:** The OS must be protected against OS-Applications attempting (directly or

**Description:** The OS shall protect itself against OS-Applications attempting to modify

**4.5.4.3 [SRS\_Os\_11011] The OS shall protect itself against OS-Applications**

**attempting to modify control registers directly which are managed by** 

control registers directly which are managed by the OS.

indirectly) to circumvent the protection mechanisms. Typically this means

that OS-Applications should be prevented from accessing the MCU status

is written by a rogue OS-Application at runtime, corrupting the internal data

MPU for this protection to be possible. This feature will therefore not be available on those targets that do not provide sufficient hardware support.

features may not be available on all hardware (e.g. some types of memory protection are not possible when the processor has no MPU), but this should

Where an ECU is engineered using a process that can statically guarantee that no protection violations will occur at runtime it does not need to dedicate resources to check for violations. For example, if worst-case execution times are statically analyzed then timing protection is not needed at runtime. Furthermore, because the analysis shows that the conditions that trigger execution of the code will never occur, the code is "dead code" and should

A protection error is any memory access violation, timing fault, unauthorized call to OS service or software trap (for example division by zero, illegal

not prevent users for using the other protection features that can be

Customize to specific user's needs: Protection may only be necessary around some applications (ones where we cannot be sure of their run-time behavior) and protection can be applied selectively based on assessment of

registers and memory protection registers that might be in use.

**Use Case:** OS uses the processor status word for managing interrupts and the register

**Dependencies:** The target hardware must support privileged/non-privileged modes and a

**4.5.4.4 [SRS\_Os\_11012] The OS shall provide scalability for its protection** 

**Rationale:** Take full advantage of the processor's hardware features: The key protection

**Use Case:** Implementing an AUTOSAR compliant OS on a microcontroller without

be removed because of the potential safety risk it brings.

**Description:** The OS shall provide scalability for its protection features.

hardware memory protection.

supported.

the risk of failure.

structures of the OS.

**Supporting Material:** --

**features**

**Type:** Valid

**Dependencies:** -- **Supporting Material:** --

<span id="page-21-0"></span>**4.5.5 Protection Errors** 

**a protection error at runtime**

runtime.

**Type:** Valid

⌋(RS\_BRF\_01232)

scheme.

⌈

⌋(RS\_BRF\_01232)

⌈

22 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

**Description:** The OS shall be capable of notifying the occurrence of a protection error at

The OS must be able to identify when an error that violates the protection schemes has occurred and must also provide facilities through which action can be taken to correct the fault. However, it is not the task of the OS to define the error handling

**4.5.5.1 [SRS\_Os\_11013] The OS shall be capable of notifying the occurrence of** 

23 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

instruction).

**Dependencies:** -- **Supporting Material:** --

**Type:** Valid

**Use Case:** -- **Dependencies:** -- **Supporting Material:** --

⌋(RS\_BRF\_01248)

⌋(RS\_BRF\_01232)

⌈

**Rationale:** If protection errors are notified at runtime this provides scope to potentially

**Use Case:** The application needs to provide some kind of runtime fault tolerance that

**4.5.5.2 [SRS\_Os\_11014] In case of a protection error, the OS shall provide an** 

**Description:** In case of a protection error, the OS shall provide an action for recovery on

**Rationale:** The action taken on the occurrence of an error is a function of the failure

of a risk to safety than allowing it to continue to execute.

improve availability at runtime.

**action for recovery on OS-, OS-Application and task/ISR-level**

action.

correct or handle the error according to a predefined fault handling strategy.

OS-, OS-Application and task/ISR-level. The user shall be able to select the

modes of the system as a whole. For example, in some cases it will be appropriate to simply terminate the faulty task, in others this may pose more

Therefore, the decision which action is appropriate is up to the application.

needs to take action on the type and/or number of errors that occur to

24 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

Timer Services provide software timers for use in application and basic software.

The core of a timing mechanism is already provided by the counters and alarms in OSEK OS. Introducing an almost identical mechanism, in the form of Timer Services,

However, to provide general purpose software timing a few supplementary features need to be added to AUTOSAR OS. These are described in SRS\_Os\_11020 and

**4.6.2.1 [SRS\_Os\_11020] The OS shall provide a standard interface to tick a** 

**Rationale:** OSEK OS does not define the interface between counters and alarms. This

**4.6.2.2 [SRS\_Os\_11021] The OS shall provide a mechanism to cascade** 

**Description:** The OS shall provide a mechanism to cascade multiple software counters

**Rationale:** If counters with different resolutions are required it may not be possible (e.g.

**Use Case:** Drive a 1ms software counter by a 1ms timer interrupt and a 100ms counter

implementation is provided in the AUTOSAR OS SWS.

**Dependencies:** This requirement implies that an implementation must support more than

from a single hardware counter.

creates a problem when porting applications between different vendors' implementations. Defining this interface in AUTOSAR OS removes this

because of limited hardware timers) or desirable (e.g. because of interrupt interference) to use multiple hardware timer sources. In many cases a lower resolution software counter can be driven from a higher resolution counter by

one counter (otherwise cascading would not be possible). Specification of the lower limit on the number of counters that must be supported by an

ticking the lower resolution counter from the higher resolution counter.

**Description:** The OS shall provide a standard interface to tick a software counter.

portability problem.

**multiple software counters from a single hardware counter.**

from the 1ms counter.

<span id="page-23-0"></span>**4.6 Timer Services**

<span id="page-23-1"></span>**4.6.1 Functional Overview**

is therefore unnecessary.

<span id="page-23-2"></span>**4.6.2 Functional Requirements**

SRS\_Os\_11021.

**software counter**

**Type:** Valid

**Use Case:** -- **Dependencies:** -- **Supporting Material:** --

**Type:** Valid

**Supporting Material:** --

⌈

⌋()

⌈

⌋()

25 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

For a particular application, the operating system can be configured such that it only comprises the services required for this application. Thus the resource requirements

Scalability for the core OS is provided by OSEK OS's conformance classes.

**4.7.2.1 [SRS\_Os\_11016] The OS implementation shall offer scalability which is** 

**Description:** The OS shall provide the following configurations with at least the specified features (additional features may be included): Class1 : OSEK OS + Planned Schedules Class2 : Class1 + Timing Protection Class3 : Class1 + Memory Protection Class4 : Class1+ Class2 + Class3 **Rationale:** Hardware support is required for Classes 3 and 4. Mandating this

commonly used microcontrollers.

functionality would prevent AUTOSAR OS from being implemented on many

Implementations may choose different strategies for implementation, with a corresponding increase in performance, if some features are not required.

<span id="page-24-0"></span>**4.7 Scalability**

<span id="page-24-1"></span>**4.7.1 Functional Overview**

<span id="page-24-2"></span>**4.7.2 Functional Requirements**

**configurable by a generation tool**

**Type:** Valid

**Use Case:** --

**Supporting Material:** --

⌋(RS\_BRF\_01232)

**Dependencies:** SRS\_Os\_11012

⌈

of the operating system are as small as possible.

Scalability with regard to AUTOSAR OS features is defined here.

26 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

Some errors affecting an application may not lead to protection violations that are detectable by the OS but nevertheless result in an application entering a state where it cannot itself recover and continue executing. The detection of such errors is the responsibility of the application itself, but recovery from such errors requires interaction with the threads of control managed by the OS. The OS therefore needs to provide a mechanism upon which applications can build internal recovery

The core OSEK OS provides some support: tasks can detect internal errors and terminate themselves; the system can use the alarm mechanism to program timeouts, implement threshold-based error detection; internal errors can be detected and the system can be shut down etc. However, the core OS does not provide the means to implement error recovery for logical applications that are defined by OS-

This section introduces requirements to provide a framework of application-level and

**4.8.2.1 [SRS\_Os\_11022] The OS shall provide a mechanism to terminate OS-**

**Description:** The OS shall provide a mechanism by which an OS-Application can be

**Rationale:** Error handling for AUTOSAR software components requires that the OS can

managed by the OS are released.

terminate an OS-Application.

termination is not required.

from occuring.

internal error.

**Dependencies:** SRS\_Os\_11023

**Supporting Material:** --

⌋(RS\_BRF\_01248)

terminated as a single unit and all resources held by the OS-Application and

When an application comprises multiple tasks/ISRs it is not possible in the core OS to stop the application atomically unless the OS itself is shut down. Shutdown is not practical when there are other OS-Applications for which

Therefore, the OS must provide a mechanism to terminate an OS-

Application that does not affect other OS-Applications.

**Use Case:** Error recovery in an OS-Application in response to the detection of an

Termination shall prevent any task owned by the OS-Application from running and any interrupt handled by an ISR owned by the OS-Application

<span id="page-25-0"></span>**4.8 Application Error Handling**

<span id="page-25-1"></span>**4.8.1 Functional Overview**

Applications (see SRS\_Os\_11001).

<span id="page-25-2"></span>**4.8.2 Functional Requirements**

**Type:** Valid

system-level control of OS-Applications.

mechanisms.

**Application**

⌈

**4.8.2.2 [SRS\_Os\_11023] The OS shall provide a mechanism by which a** 

**Description:** The OS shall provide a mechanism by which a terminated OS-Application

**Rationale:** Error handling for AUTOSAR software components requires that the OS can

state of the software component can be re-initialized. **Use Case:** Error recovery in OS-Application in response to the detection of an internal

restart a terminated OS-Application in a controlled way so that the internal

**terminated OS-Application can be restarted**

error.

**Dependencies:** SRS\_Os\_11022

can be restarted.

**Type:** Valid

**Supporting Material:** --

⌋(RS\_BRF\_01248)

⌈

27 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

28 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

The requirements in this section are very general. They define the spirit of the Multi-Core (MC) capability that will be supported by the AUTOSAR environment. From an architectural point of view, Multi-Core hardware can be managed in various different ways. On the one extreme, cores might be understood as almost separate ECU, on the other extreme, they can be presented to the user almost like a Single-Core (SC)

In automotive systems the requirements on the MC support is very domain specific. Efficient scheduling, low resource consumption and short response time are

The requirements are designed in a way that the introduction of Multi-Core does not

The MC concept allows to handle several cores almost like a SC system, but gives

**4.9.2.1 [SRS\_Os\_80001] The OS shall be able to manage multiple closely** 

**Description:** The OS shall be able to manage multiple closely coupled CPU Cores.

cores.

scalability).

scalability).

ECU.

**Rationale:** Reasons to provide a solution with one OS that controls multiple cores are:

**Use Case:** Applications (e.g. signal processing applications) with the need to

Multi core systems with common BSW.

Enables efficient parallelization of functions.

That does not imply that all cores on a µC are controlled by the OS.

Upward and downward scalability in number of cores.

Migration of engine control systems to Multi-Core.

 Allows the restriction of the AUTOSAR Multi-Core extensions to a subset of available cores to run other OS instances on uncontrolled

achieve high performance computing via algorithm parallelization.

 Applications that grow beyond the boundary of the given number of cores (e.g. one) can easily utilize a higher number of cores (upward

 Applications designed for multiple cores can be stripped down (e.g. for low cost systems) to fewer (e.g. one) cores (downward

Integration of formerly separated applications into one Multi-Core

freedom to use cores outside this concept, e.g. as a dedicated I/O controller.

<span id="page-27-0"></span>**4.9 General Multi-Core issues**

system with the capability of true parallelism.

change the overall AUTOSAR philosophy.

**coupled CPU Cores**

**Dependencies:** SRS\_Os\_80008

**Supporting Material:** ⌋( RS\_BRF\_00206)

<span id="page-27-2"></span>**4.9.2 Functional Requirements**

**Type:** valid

<span id="page-27-1"></span>**4.9.1 Overview**

essential.

Requirements

⌈

**4.9.2.2 [SRS\_Os\_80003] The multi core extension shall provide the same** 

**Description:** The multi core extension shall provide the same degree of predictability as

**Rationale:** Real-time capability is a key requirement of the automotive domain.

solution shall behave in a similar manner.

<span id="page-28-0"></span>**4.9.3 Additional description of the term "One AUTOSAR system controlling** 

When talking about an AUTOSAR system that is controlling multiple cores as in

 The system shall be responsible for the scheduling of tasks on multiple cores. Parts of the system code shall be able to run concurrently (e.g. by using

'All BSW IDs (e.g. IDs of tasks, events, alarms, …) shall be unique across

It shall be allowed to access shared objects (e.g. data, peripheral units, …)

Blocking is a situation where a high priority runtime object can not execute because a

The term unbounded blocking means that the potential blocking duration is not

low priority runtime object prevents this (e.g. by occupying a needed resource).

limited and therefore the required real-time behaviour cannot be guaranteed.

The system shall be aware of the existence of multiple cores.

from any core, unless restricted by protection mechanisms.

<span id="page-28-1"></span>**4.9.4 Additional description of the term "unbounded blocking"**

Unintentional blocking might be caused by priority inversion.

the single core. This covers deadlock free execution and freedom from

The existing SC solution is designed in a way that their usage cannot cause unbounded blocking and guarantees deadlock free execution. The MC

**degree of predictability as the single core**⌈

unbounded blocking.

**Type:** valid

**Use Case:** --

**Supporting Material:** --

⌋(RS\_BRF\_00206)

**Dependencies:** SRS\_Os\_80005

**multiple cores"**

reentrant code).

cores.

[SRS\_Os\_80001] several implications are made:

29 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

30 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

<span id="page-29-0"></span>**4.10 Assignment of runtime objects to cores**

(tasks and ISR) can change between cores dynamically or not.

runtime objects within a MC AUTOSAR environment.

**shall be assigned statically to cores**

statically to cores.

One major question when defining a Multi-Core system is whether runtime objects

The ability to dynamically assign runtime objects to different cores would have a massive impact on all efficiency aspects (code size / data size / speed / response

It is conceivable to bind OsApplications to cores or to define the core binding on the level of TASKS and ISRs. To minimize the impact and complexity of the Multi-Core support within AUTOSAR it was decided to define the core binding the level of

This section defines requirements, that state core binding as the way to handle

**4.10.2.1 [SRS\_Os\_80005] OsApplications and as a result TASKS and OsISRs** 

**Description:** OsApplications and as a result TASKS and OsISRs shall be assigned

**Rationale:** If TASKS or OsISRs can change the core during runtime, the realtime capability might be violated.

would be required.

**Dependencies:** OS specification; SRS\_Os\_80003, SRS\_Os\_80015, SRS\_Os\_80016

 If tasks of a single OsApplication can be bound to different cores the shutdown of an OsApplication becomes hard. Validmechanisms

 To fulfill requirement [BSW00009] and [BSW00010] it shall be possible to access EVENTS and TASKS of different OsApplications. In case of Multi-Core OSApplications shall be used irrespective of

the scalability class. (see AUTOSAR\_SWS\_OS).

<span id="page-29-1"></span>**4.10.1 Overview**

OsApplications.

<span id="page-29-2"></span>**4.10.2 Requirements**

**Type:** Valid

**Use Case:** --

⌋(RS\_BRF\_00206)

**Supporting Material:** AUTOSAR\_SWS\_OS

⌈

time / real time capability) of a system.

31 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

**4.11.2.2 [SRS\_Os\_80027] It shall be possible to initialize any of the cores in a** 

**Description:** It shall be possible to initialize any of the cores in a multi core system which are configured to run an AUTOSAR system.

<span id="page-30-0"></span>**4.11 Startup of Multi-Core systems**

microcontrollers and microcontroller derivates.

**multi core system**

**multi core system**

**Use Case:** Boot strapping of a MC system.

**Use Case:** Boot strapping of a MC system.

This section contains some high-level requirements on the start-up.

Depending on the used microcontroller, the start-up or reset behavior of the microcontrollers can differ. The most common behavior after a reset is as follows:

 Only a so-called master core starts to execute while all other cores (slave cores) remain in *halt* state. The slave cores need to be started by the master

A different approach is conceivable with all cores starting to execute

concurrently after a reset. A master core does not exist in this case.

The wakeup mechanism and bootstrap requirements vary across different

The progress in the start-up code on the different cores is not reproducible; this is because the length of time for load and store operations depends on bus arbitration and other very timing sensitive effects of the HW. Therefore the boot code must be designed in a way that it does not rely on the knowledge of the boot progress on

**4.11.2.1 [SRS\_Os\_80026] It shall be possible to start any of the cores in a** 

other core(s). It is required to synchronize the different cores during start-up.

**Description:** It shall be possible to start any of the cores in a multi core system.

**Rationale:** If cores can not be activated the flexibility is very low.

<span id="page-30-1"></span>**4.11.1 Overview**

core.

<span id="page-30-2"></span>**4.11.2 Requirements**

**Type:** valid

**Dependencies:** -- **Supporting Material:** --

**Type:** valid

**Rationale:** --

**Dependencies:** -- **Supporting Material:** --

⌋( RS\_BRF\_01256)

⌋( RS\_BRF\_01256)

⌈

⌈

32 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

**4.11.2.3 [SRS\_Os\_80006] Initialization/Start-up of the system shall be** 

**Rationale:** To support a wide spectrum of hardware it is necessary to synchronize the

Similar to the startup, the shutdown behavior of a Multi-Core system is different from

If a run time object with the proper rights calls "ShutdownOS", the whole system (all cores controlled by the MC-OS) have to shut down. Once the shutdown procedure has been started, validtasks cannot be activated. It is in the responsibility of the developer/system integrator to make sure that any preparations for shutdown on application and basic software level are completed before calling "ShutdownOS".

**4.12.2.1 [SRS\_Os\_80007] Shutdown procedure shall be triggered by any core** 

**Rationale:** In case of an error, the related handler may require system shutdown. This

**Description:** The shutdown procedure can be triggered from any core.

must be possible by any core.

**Use Case:** Protection hook returns PRO\_SHUTDOWN

software of the different cores at certain points. Otherwise one cannot rely on the state of the other core. (While one core already executes a task, the

Applies to NonAUTOSAR cores and AUTOSAR cores.

**Description:** Initialization/Start-up of the system shall be synchronized.

other is still in the initialization phase.)

ECU State Manager

**synchronized**

**Use Case:** Boot strapping of a MC system.

<span id="page-31-0"></span>**4.12 Shutdown of Multi-Core systems**

the behavior of a Single-Core system.

HW

**Dependencies:** OS specification

**Type:** valid

**Supporting Material:** --

⌋( RS\_BRF\_00206)

<span id="page-31-1"></span>**4.12.1 Overview**

<span id="page-31-2"></span>**4.12.2 Requirements**

**Type:** valid

**Supporting Material:** --

⌋( RS\_BRF\_00206)

**Dependencies:** OS specification

⌈

⌈

33 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

The following chapter defines a set of mechanisms / services that allow optimal usage of a Multi-Core environment. The services might be provided by different AUTOSAR BSW modules. The AUTOSAR\_SWS\_Multi-Core defines from which

<span id="page-32-0"></span>**4.13 Configuration of Multi-Core systems**

across cores.

strategies.

**Supporting Material:** Multi-Core Concept document

**Use Case:** Activating tasks or setting events across cores

SRS\_Os\_80001 SRS\_Os\_80015 SRS\_Os\_80016

**manages shall be configurable offline**

configurable offline.

cores.

<span id="page-32-3"></span>**4.14 Services in Multi-Core systems**

module which service can be accessed.

This section contains high-level requirements on the system configuration with

**4.13.2.1 [SRS\_Os\_80008] It shall be a common OS configuration across** 

**Description:** Disjunctive object IDs have to be generated, if objects are to be addressed

**Rationale:** If, e.g. tasks are activated across cores, IDs have to be unique across cores.

**4.13.2.2 [SRS\_Os\_80011] The number of cores that the operating system** 

**Description:** The number of cores that the operating system manages shall be

**Rationale:** The operating system specification shall not be limited to a certain number of

Boot procedure (e.g. ECU State manager)

**Use Case:** Use of the operating system in projects with different numbers of cores.

**Dependencies:** Configuration specification (e.g. System template)

This results in a common configuration and affects flashing/programming

<span id="page-32-1"></span>**4.13.1 Overview**

respect to Multi-Core.

<span id="page-32-2"></span>**4.13.2 Requirements**

⌋( RS\_BRF\_00206)

**Type:** valid

**Supporting Material:** --

⌋( RS\_BRF\_00206)

<span id="page-32-4"></span>**4.14.1 Overview**

⌈

**Type:** valid

**multiple cores** ⌈

**Dependencies:** OS specification

34 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

**4.14.2.4 [SRS\_Os\_80018] A method to synchronize tasks on more than one** 

**Description:** A method to synchronize tasks on more than one core shall be provided. **Rationale:** Necessity to synchronize tasks across cores in time. This can be done by

counters or by using shared hardware timers.

**4.14.2.1 [SRS\_Os\_80013] The behaviour of services shall be identical to** 

**Description:** The behaviour of services (e.g. task activation) should be identical to single

**Rationale:** Known services for SC systems should behave identically on a MC system when used locally, i.e. without crossing core boundaries.

**4.14.2.2 [SRS\_Os\_80015] The MC extensions shall provide a mechanism to** 

**Description:** The MC extensions shall provide a mechanism to activate tasks on different

**Rationale:** The offline relocation of tasks between cores in different projects (e.g. low

**Description:** The MC extensions shall provide a mechanism to send an event to a task on a different core, in different OsApplications **Rationale:** If events are used and a task is moved to a different core (offline), it shall still

sub-functionality to a core with free processing power.

cores, in different OsApplications.

**4.14.2.3 [SRS\_Os\_80016] Event mechanism shall work across cores** ⌈

be possible to use events.

**Use Case:** Usage of third-party SW delivered as object code.

reside on the same core.

**Dependencies:** OS Specification, BSW Specifications

**activate tasks on different cores**

core systems when the originating and the manipulated object (e.g. a task)

cost and high-end vehicles) shall be possible without reprogramming all task activations. Moreover, it shall be possible for the system integrator to assign

several means, e.g. alarms activating tasks across cores, by synchronizing

<span id="page-33-0"></span>**4.14.2 Requirements**

**Type:** Valid

**Use Case:** --

**Type:** Valid

**Supporting Material:** --

**Type:** Valid

**Type:** Valid

⌋(RS\_BRF\_00206)

**Supporting Material:** ⌋(RS\_BRF\_00206)

**Dependencies:** OS Specification

**Use Case:** Monitoring/safety concept.

**core shall be provided**⌈

**Use Case:** Synchronized applications

**Dependencies:** OS specification

**Supporting Material:** ⌋(RS\_BRF\_00206)

⌈

⌈

**single core systems**

35 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

**4.14.2.7 [SRS\_Os\_80022] In case no task is going to be scheduled on a specific core, the OS shall execute a user selectable operation**

**Description:** In case no task is going to be scheduled on a specific core, the OS shall

**Rationale:** In order to set a core in a low power mode independently from the others, an

**Use Case:** Reduction of energy consumption by setting unused cores temporarily in a

by a SW interrupt (managed by OS) or by a HW interrupt.

execute a user selectable operation.

HW support required

power saving mode

**Dependencies:** OS specification

**Use Case:** Data exchange in a MC system.

**shall not cause deadlocks**

**Use Case:** Concurrent access to shared resources

**Dependencies:** OS specification

**Dependencies:** OS specification

**4.14.2.5 [SRS\_Os\_80020] A data exchange mechanism shall be provided**⌈

consistency independent from the HW

required that can be used by the RTE.

**Description:** A data exchange mechanism shall be provided that guaranties data

**Rationale:** To minimize the HW dependency of the RTE a exchange mechanism is

**4.14.2.6 [SRS\_Os\_80021] The MC extension of the AUTOSAR environment** 

**Description:** The MC extension of the AUTOSAR environment shall support a mutual

The mechanism shall be usable from task and ISR level. **Rationale:** In a MC system, a mutual exclusion mechanism is needed, to synchronize

configured and used properly.

prevent from building deadlocks.

HW support required

**shall support a mutual exclusion mechanism between cores that** 

exclusion mechanism between cores that shall not cause deadlocks, if

different cores. This mutual exclusion mechanism shall support the user to

indirect approach is used. Instead of explicitly requesting a core to HALT, a mechanism similar to the rubber band principle implemented in some modules such as ECUM is considered: the core remains in normal mode as long as its activity is required by some task allocated on it and is halted as soon as no task is in RUNNING or READY state. The core can be woken up

**Supporting Material:** --

**Type:** Valid

**Dependencies:** -- **Supporting Material:** --

**Type:** Valid

⌋( RS\_BRF\_01240)

⌋(RS\_BRF\_01264)

**Supporting Material:** --

**Type:** Valid

⌈

⌈

⌋(RS\_BRF\_00206)

36 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

**Description:** If the OS configuration is set to use ARTI, its code shall incorporate ARTI

**Rationale:** Tracing and timing analysis tools need internal information to visualize and

**4.15.2.1 [SRS\_Os\_12002] The OS code shall incorporate ARTI hooks**

in an ARTI module description.

ARTI module description file

external tools.

**Use Case:** Debugging the software.

**4.15.1.1 [SRS\_Os\_12001] The OS shall create an ARTI module description file**

**Description:** If the OS configuration is set to use ARTI, the OS generator shall create an

**Rationale:** Debugging tools need internal information to visualize the state of the

**4.14.2.8 [SRS\_Os\_80023] The OS shall execute an operation which can be** 

**Description:** The OS shall execute an operation which can be selected at runtime, in case no task is going to be scheduled on a specific core **Rationale:** OS shall offer different options as for the actions to be taken when the

OS-vendor, which set the core in a HALT state. **Use Case:** Reduction of energy consumption by setting unused cores temporarily in a

power saving mode

HW support required

**selected at runtime, in case no task is going to be scheduled on a** 

conditions at SRS\_Os\_80022 are met. It shall be possible to define different actions, ranging from the predefined NO\_HALT mode (no action taken, the core is left to run) to a number of OS and HW specific options, defined by the

software. Components and modules implementing this requirement shall provide the necessary state information that can be used by internal and

hooks. The OS generator shall expose the hooks and the traceable variables

⌋( RS\_BRF\_01184)

**Supporting Material:** --

⌋( RS\_BRF\_01184)

**Supporting Material:** --

<span id="page-35-1"></span>**4.15.1 ARTI Support**

**Type:** Draft

<span id="page-35-2"></span>**4.15.2 Tracing Support**

**Type:** Draft

**Dependencies:** -- **Supporting Material:** --

⌈

⌈

⌋()

⌈

**specific core**

**Type:** Valid

<span id="page-35-0"></span>**4.15 Debugging and Tracing**

**Dependencies:** OS specification

inspect the run-time behavior of the software. Components and modules implementing this requirement shall provide the necessary details and hooks

that can be used by tools.

**Use Case:** Run-time tracing the software, profiling, timing measurement.

**Dependencies:** This requirement depends on the Requirement "The generator of a module shall create an ARTI module description file".

37 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

⌋()

**Supporting Material:** --

SRS\_Os\_80001, SRS\_Os\_80003, SRS\_Os\_80005, SRS\_Os\_80006, SRS\_Os\_80007, SRS\_Os\_80008, SRS\_Os\_80011, SRS\_Os\_80013, SRS\_Os\_80015, SRS\_Os\_80016, SRS\_Os\_80018

SRS\_Os\_11001, SRS\_Os\_11003, SRS\_Os\_11005, SRS\_Os\_11009, SRS\_Os\_11010, SRS\_Os\_11011, SRS\_Os\_11012, SRS\_Os\_11013, SRS\_Os\_11016

SRS\_Os\_11006, SRS\_Os\_11007, SRS\_Os\_80020

SRS\_Os\_11014, SRS\_Os\_11022, SRS\_Os\_11023

SRS\_Os\_80026, SRS\_Os\_80027

38 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

<span id="page-37-0"></span>**5 Requirements Tracing**

RS\_BRF\_00206 AUTOSAR shall support multicore MCUs

RS\_BRF\_01096 AUTOSAR shall support start-

RS\_BRF\_01184 AUTOSAR shall support

degradation

OSEK OS

RS\_BRF\_01200 AUTOSAR OS shall be

RS\_BRF\_01208 AUTOSAR OS shall support to

RS\_BRF\_01216 AUTOSAR OS shall support to

RS\_BRF\_01232 AUTOSAR OS shall support

RS\_BRF\_01234 AUTOSAR OS shall support

RS\_BRF\_01240 AUTOSAR OS shall support

OSApplications

RS\_BRF\_01248 AUTOSAR OS shall support to

OSApplications

RS\_BRF\_01256 AUTOSAR OS shall offer

RS\_BRF\_01264 AUTOSAR OS shall support

RS\_BRF\_02008 AUTOSAR shall provide

access

mutual exclusion

up and shutdown of ECUs

different methods of

backwards compatible to

synchronize ScheduleTables to an outside time source

RS\_BRF\_01224 - SRS\_Os\_11008

isolation and protection of application software and BSW

isolation and protection

communication between

terminate and restart

multi-core deadlock free

mechanisms to protect the system from unauthorized read

support to switch off cores

between BSW modules

start lists of tasks regularly

**Requirement Description Satisfied by**

SRS\_Os\_11018

SRS\_Os\_00097

SRS\_Os\_11002

SRS\_Os\_11001

SRS\_Os\_80021

SRS\_Os\_11000

SRS\_Os\_80022, SRS\_Os\_80023

SRS\_Os\_00098, SRS\_Os\_00099

39 of 39 Document ID 8: AUTOSAR\_SRS\_OS - AUTOSAR confidential -

**[REP\_DC\_PROTECTED\_OS]** Extensions of OSEK OS for Protected Applications,

<span id="page-38-0"></span>**6 References**

<span id="page-38-1"></span>**6.1 Deliverables of AUTOSAR**

**[DOC\_LAYERED\_ARCH]** Layered Software Architecture,

**[TPS\_STDT\_0078]** Software Standardization Template

AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-38-2"></span>**6.2 Related standards and norms**

<span id="page-38-4"></span>**6.2.2 Company Reports, Academic Work, etc**

OSEK Support Project, DC058\_02, Daimler-Chrysler AG

**[DOC\_WP112\_REQ]** General Requirements on Basic Software Modules,

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

**[AUTOSAR\_GLOSSARY]** Glossary,

**[DOC\_VFB]** Virtual Function Bus,

AUTOSAR\_SRS\_BSWGeneral.pdf

**[STD\_OSEK\_OS]** ISO 17356-3: OS

**[STD\_OSEK\_OIL]** ISO 17356-6: OIL

AUTOSAR\_TR\_Glossary.pdf

AUTOSAR\_EXP\_VFB.pdf

<span id="page-38-3"></span>**6.2.1 OSEK**