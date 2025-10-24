**Document Title** Requirements on Operating

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 8

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

System

**Document Change History**

• Removed partition restart

• Narrowed scope to cores running

• No content changes

AUTOSAR OS

• Updated traceability

• No content changes

Run-Time Interface"

published

5

1 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

• Added ARTI requirements

• changed Document Status from Final to

• Incorporation of concept "AUTOSAR

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

against QM BSW"

• Editorial changes

saving mode

changes

• Merging of

• Updated according to

aid understanding

• Legal disclaimer revised

• Legal disclaimer revised

• Incorporation of concept "Mechanisms and constraints to protect ASIL BSW

• Requirements added to support power

• Formal rework of requirement tracing

AUTOSAR\_SRS\_MultiCoreOS

• Removed requirement for the OS to

consistent with OS configuration

TPS\_standardization template as minor

ensure that interrupt priority registers are

• Various minor changes to descriptions to

• Document meta information extended

• Small layout adaptations made

• "Revision Information" added

• "Advice for users" revised

• Legal disclaimer revised

Administration • Minor formal changes

Administration • Initial Release

2 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

Administration

Administration

2016-11-30 4.3.0

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of this Document](#page-5-0) 6

[2 How to Read this Document](#page-6-0) 7

[3 Requirements Guidelines](#page-8-0) 9

[4 Requirement Specification](#page-10-0) 11

[4.1 Traceability](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Real-Time Operating System](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2.1 Functional description](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2.2 Core Operating System requirements](#page-11-0) . . . . . . . . . . . . . . 12 [4.3 Statically Defined Scheduling](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.3.1 Functional Overview](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.3.2 Requirements](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.4 Monitoring Facilities](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.4.1 Functional Overview](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.4.2 Requirements](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.5 Protection Facilities](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.5.1 Functional Overview](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.5.2 Memory Protection requirements](#page-16-2) . . . . . . . . . . . . . . . . . 17 [4.5.3 Timing Protection requirements](#page-19-0) . . . . . . . . . . . . . . . . . 20 [4.5.4 Service Protection requirements](#page-20-0) . . . . . . . . . . . . . . . . . 21 [4.5.5 Protection Errors](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [4.6 Timer Services](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [4.6.1 Functional Overview](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . 24 [4.6.2 Functional Requirements](#page-24-0) . . . . . . . . . . . . . . . . . . . . . 25 [4.7 Scalability](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [4.7.1 Functional Overview](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . 25 [4.7.2 Functional Requirements](#page-25-0) . . . . . . . . . . . . . . . . . . . . . 26 [4.8 Application Error Handling](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [4.8.1 Functional Overview](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . 26 [4.8.2 Functional Requirements](#page-26-0) . . . . . . . . . . . . . . . . . . . . . 27 [4.9 General Multi-Core issues](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [4.9.1 Overview](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [4.9.2 Functional Requirements](#page-27-0) . . . . . . . . . . . . . . . . . . . . . 28

[4.9.3 Additional description of the term "One AUTOSAR system](#page-28-0)

4 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

[4.9.4 Additional description of the term "unbounded blocking"](#page-28-1) . . . . 29 [4.10 Assignment of runtime objects to cores](#page-29-0) . . . . . . . . . . . . . . . . . . . 30

[controlling multiple cores"](#page-28-0) . . . . . . . . . . . . . . . . . . . . . 29

[2.1 Conventions to be used](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2 Acronyms and abbreviations](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . 8

[3.1 Requirements quality](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [3.2 Requirements identification](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . 10 [3.3 Requirements status](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

[4.10.1 Overview](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [4.10.2 Requirements](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [4.11 Startup of Multi-Core systems](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . 31 [4.11.1 Overview](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [4.11.2 Requirements](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [4.12 Shutdown of Multi-Core systems](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . 32 [4.12.1 Overview](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [4.12.2 Requirements](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [4.13 Configuration of Multi-Core systems](#page-31-3) . . . . . . . . . . . . . . . . . . . . 32 [4.13.1 Overview](#page-31-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [4.13.2 Requirements](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [4.14 Services in Multi-Core systems](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . 34 [4.14.1 Overview](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [4.14.2 Requirements](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [4.15 Debugging and Tracing](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [4.15.1 ARTI Support](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [4.15.2 Tracing Support](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 38

[5 Requirements Tracing](#page-39-0) 40

[6 References](#page-40-0) 41

[A Change history of AUTOSAR traceable items](#page-41-0) 42

[lease R24-11](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [A.1.1 Added Requirements in R24-11](#page-41-2) . . . . . . . . . . . . . . . . . 42 [A.1.2 Changed Requirements in R24-11](#page-41-3) . . . . . . . . . . . . . . . . 42 [A.1.3 Deleted Requirements in R24-11](#page-41-4) . . . . . . . . . . . . . . . . . 42

[lease R23-11](#page-41-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [A.2.1 Added Requirements in R23-11](#page-41-6) . . . . . . . . . . . . . . . . . 42 [A.2.2 Changed Requirements in R23-11](#page-41-7) . . . . . . . . . . . . . . . . 42 [A.2.3 Deleted Requirements in R23-11](#page-42-0) . . . . . . . . . . . . . . . . . 43

[lease R22-11](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [A.3.1 Added Requirements in R22-11](#page-42-2) . . . . . . . . . . . . . . . . . 43 [A.3.2 Changed Requirements in R22-11](#page-42-3) . . . . . . . . . . . . . . . . 43 [A.3.3 Deleted Requirements in R22-11](#page-42-4) . . . . . . . . . . . . . . . . . 43

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-41-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-41-5)

[A.3 Traceable item history of this document according to AUTOSAR Re-](#page-42-1)

5 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

<span id="page-5-0"></span>**1 Scope of this Document**

operating system.

The goal of this document is to define the high-level requirements for the AUTOSAR

6 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

<span id="page-6-0"></span>**2 How to Read this Document**

Internet Engineering Task Force IETF).

• The representation of requirements in AUTOSAR documents follows the table

• In requirements, the following specific semantics shall be used (based on the

• SHALL: This word means that the definition is an absolute requirement of the

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• MUST: This word means that the definition is an absolute requirement of the

• MUST NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not

include the option (except, of course, for the feature the option provides.)

7 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

specified in [TPS\_STDT\_00078] (see Standardization Template [\[1\]](#page-40-1)).

<span id="page-6-1"></span>**2.1 Conventions to be used**

document are to be interpreted as:

specification due to legal issues.

the specification due to legal constraints.

specification.

the specification.

different course.

this label.

<span id="page-7-0"></span>**2.2 Acronyms and abbreviations**

ISR Interrupt Service Routine

MCU Microcontroller Unit MPU Memory Protection Unit NM Network Management

OS Operating System

SWC Software Component

SC Single-Core SW Software

API Application Programming Interface

OIL OSEK Implementation Language [\[2\]](#page-40-2)

OSEK/VDX Offene Systeme und deren Schnittstellen für die Elektronik im Kraftfahrzeug

8 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

**Abbreviation Description**

BSW Basic Software COM Communications ECU Electronic Control Unit

HW Hardware

MC Multi-Core

<span id="page-8-0"></span>**3 Requirements Guidelines**

All Requirements shall have the following properties:

**–** The <...> module shall/should/may ...

**–** The <...> configuration shall...

**–** The function <...> shall ...

**–** The <...> SWS shall ...

**–** The hardware shall ...

**–** The <...> module's environment shall ...

if it cannot be split up in further requirements.

Requirements shall be testable by analysis, review or test.

The source and status of a requirement shall be visible at all times.

<span id="page-8-1"></span>**3.1 Requirements quality**

• Redundancy

ments

• Clearness

Examples:

• Atomicity

• Testability

• Traceability

• Formulation

tion...").

Existing specifications shall be referenced (in form of a single requirement). Differ-

Requirements shall not be repeated within one requirement or in other require-

All requirements shall allow one possibility of interpretation only. Only technical terms of the glossary [\[3\]](#page-40-3) may be used. Furthermore, it must be clear from the

Each Requirement shall only contain one requirement. A Requirement is atomic

All requirements shall be formulated so that they can be interpreted without the surrounding context (for example: "the function Xyz..." instead of "this func-

9 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

ences to these specifications are specified as additional requirements.

requirement, what object the statement is a requirement on.

<span id="page-9-0"></span>**3.2 Requirements identification**

meeting.

open issues pending.

Rejected The requirement has been reviewed and rejected.

Thus, all requirements finalized are in the state "Approved".

chapter or page numbers!

the following.

<span id="page-9-1"></span>**3.3 Requirements status**

State: Description:

Each requirement has its unique identifier starting with BSW as prefix. For any review annotations, remarks and/or questions please refer to this unique ID rather than

Additionally, each requirement contains a state information. The state can be one of

Open The requirement has been created by a member of the WP but not yet discussed in the WP

Proposed The requirement has been reviewed during the WP meeting. It is accepted, but there are still

Conflict The requirement has been reviewed, but there are conflicts (e.g. contradictions with other

10 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

Approved The requirement has been reviewed and approved by all WP participants.

requirements) which could not be resolved so far.

<span id="page-10-0"></span>**4 Requirement Specification**

RS\_BRF\_01200 AUTOSAR OS shall be backwards compatible to OSEK OS

RS\_BRF\_01096 AUTOSAR shall support start-up and shutdown of ECUs RS\_BRF\_01208 AUTOSAR OS shall support to start lists of tasks regularly

RS\_BRF\_01224 AUTOSAR OS shall support timing protection

RS\_BRF\_00206 AUTOSAR shall support multi-core MCUs

<span id="page-10-2"></span>**4.2 Real-Time Operating System**

<span id="page-10-3"></span>**4.2.1 Functional description**

small in memory footprint.

contained in the OS.

handling.

RS\_BRF\_01256 AUTOSAR OS shall offer support to switch off cores

RS\_BRF\_01184 AUTOSAR shall support different methods of degradation

RS\_BRF\_01232 AUTOSAR OS shall support isolation and protection of application software

RS\_BRF\_01240 AUTOSAR OS shall support communication between OSApplications

RS\_BRF\_01248 AUTOSAR OS shall support to terminate and restart OSApplications

RS\_BRF\_01264 AUTOSAR OS shall support multi-core deadlock free mutual exclusion

RS\_BRF\_01216 AUTOSAR OS shall support to synchronize ScheduleTables to an outside time source

RS\_BRF\_02008 AUTOSAR shall provide mechanisms to protect the system from unauthorized read access

The real-time operating system in an embedded automotive ECU builds the basis for the dynamic behavior of the software. It manages the scheduling of tasks and events, the data flow between different tasks and provides features for monitoring and error

However, in automotive systems the requirements on an operating system are highly domain specific. For instance, in the body, powertrain and chassis domains, the focus is on efficient scheduling of tasks and alarms, handling of shared resources and deadline monitoring. The used operating system has to be very efficient in runtime and

In multimedia and telematics applications, the feature set provided by the operating system and also the available computing resources are significantly different. Here, on top of pure task management, also complex data handling (e.g. streams, flash file systems, etc.), memory management and often even a graphical user interface are

The classic domain of an automotive OS covers the core features of scheduling and synchronization only. In the AUTOSAR architecture the additional features discussed above are outside the scope of the OS. Such features are covered by the other AU-TOSAR Basic Software Modules. (e.g. COM provides a communication abstraction). Integrating the feature sets of other OSs (e.g. QNX, VxWorks and Windows CE etc.)

11 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

<span id="page-10-1"></span>**4.1 Traceability**

**Feature no Feature name**

into a monolithic OS/communication/drivers structure is not possible under architectural constraints of AUTOSAR. Therefore, the AUTOSAR OS shall consider only the

<span id="page-11-2"></span>**[SRS\_Os\_00097] The OS shall provide an API that is backward compatible to the**

*Use Case:* Existing driver software can be reused as its interface to the OS is not changed.

<span id="page-11-1"></span>**[SRS\_Os\_11001] The OS shall provide partitions which allow for fault isolation**

*Description:* The OS shall provide partitions (Fault Containment Regions) which allow for

OSEK OS has the following rules OS object manipulation:

5

12 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

• Tasks and ISRs are the executable objects managed by the OS.

• Standard resources can be manipulated by only those task/ISRs that declare

5

AUTOSAR permits mutliple logical applications to co-exist on the same processor. The existing specification of OSEK OS [\[4\]](#page-40-4) is not aware of multiple logical applications residing on a single processor. There is therefore no facility for the containment of faults. A fault in one application could propagate to another application resident on the same processor. For example, an error in one software component or basic software module may result in a fault being detected in another software component and/or basic software module whose only relation to the faulty part is that it is resident on the same processor.

functionality provided by OSEK OS.

[STD\_OSEK\_OS], see [\[4\]](#page-40-4)

*Upstream requirements:* [RS\\_BRF\\_01232,](#page-39-2) [RS\\_BRF\\_01234](#page-39-3)

fault isolation capabilities.

this at configuration time.

The OS shall provide an API that is backward compatible to the API of OSEK

OS [\[4\]](#page-40-4). Valid requirements shall be integrated as an extension of the

core features.

**API of OSEK OS**

*Description:*

*Supporting Material:*

**capabilities**

*Rationale:*

*Dependencies:* –

d

c

d

<span id="page-11-0"></span>**4.2.2 Core Operating System requirements**

*Upstream requirements:* [RS\\_BRF\\_01200](#page-39-1)

*Rationale:* Guarantee migration progress

4

• Alarms can be manipulated by any task or ISR.

In AUTOSAR:

achieved at runtime.

OS-Application.

*Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_01096](#page-39-4)

*Rationale:* Needed by SPAL.

*Supporting Material:*

*Description:*

*Supporting Material:*

c

d

c

be provided (see [\[SRS\\_Os\\_11005\]](#page-16-3)).

<span id="page-12-0"></span>**[SRS\_Os\_11018] The OS shall provide interrupt mask functions**

and the usage is now extended.

and after normal OS operation.

cleared by those tasks that declare this at configuration time.

4 • Events can be set by any task or ISR. Events can only be waited on or

• Extending this general scheme to table-based schedules ([\[SRS\\_Os\\_00098\]](#page-14-1)) means that Schedule Tables can be manipulated by any task or ISR.

This loose ownership of OS objects (tasks, ISRs, alarms, events, schedule tables, resources) makes it difficult to contain certain classes of faults at runtime, for example one software component incorrectly cancelling an alarm belonging to another software component. It is therefore necessary to define the relationship between OS objects and the software components or basic software module to which they belong so that fault containment can be

The OS shall provide a higher-level abstraction to allow the user to group existing OS objects (tasks, ISRs etc.) so that objects in the group can be manipulated only by objects in the same group. Such a group is called an

*Use Case:* Under a failure condition the fault handling mechanism needs to stop all objects associated with a software component from executing.

Furthermore, defining an OS-Application allows a memory protection domain to

The OS shall provide interrupt mask functions before calling StartOS() and after a ShutdownOS() call. These functions are already defined in OSEK OS [\[4\]](#page-40-4)

*Use Case:* The SPAL drivers are required to manipulate the interrupt mask before, during

13 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

*Dependencies:* C initialization has to be performed before these functions can be used.

**[SRS\_Os\_11019] The AUTOSAR OS generation tool shall create the interrupt**

In many applications it is necessary to statically define the activation of a set of tasks related to each other. This can be for guaranteeing data consistency in data-flow based designs, synchronizing with a time-triggered network, guaranteeing correct run-time

A time-triggered operating system is often proposed as a solution to this problem. However, time is simply an event so any event triggered OS, including OSEK OS [\[4\]](#page-40-4), can implement a scheduler for statically scheduled real-time software in automotive

The requirements for schedules tables provide an OSEK OS object that can be manip-

14 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

Each ECU will need to have an interrupt vector table. The operating system configuration already contains details about all interrupts used by the system. The AUTOSAR OS generation tool shall be the final tool in the development

*Description:* The AUTOSAR OS generation tool shall create the interrupt vector table for.

process that generates the interrupt vector table.

**vector table** d

*Rationale:*

*Supporting Material:*

phasing, etc.

electronic control units.

c

*Dependencies:* –

*Use Case:* Integration of other modules.

<span id="page-13-0"></span>**4.3 Statically Defined Scheduling**

ulated in the same way as an OSEKtime dispatcher table.

<span id="page-13-1"></span>**4.3.1 Functional Overview**

–

<span id="page-14-1"></span>**[SRS\_Os\_00098] The Operating System shall provide statically configurable**

*Description:* The Operating System shall provide statically configurable schedule tables

Requirement of Standard Core users. Table based schedules are more efficient

and easier to understand than tasks activated by OSEK alarm services. Adding a table-based scheduling mechanism approach as an extension to OSEK OS [\[4\]](#page-40-4) provides users with the ability to construct an OSEKtime-like dispatcher table without needing to introduce the unnecessary restrictions of

the stack-based scheduling policy or an additional OS specification.

*Use Case:* Release a number of tasks synchronously with a statically defined inter-arrival

<span id="page-14-2"></span>**[SRS\_Os\_00099] The Operating System shall provide a mechanism which allows**

*Description:* The Operating System shall provide a mechanism which allows switching

*Rationale:* For different application states (e.g. init, start-up, pre-start, normal operation,

15 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

diagnosis, pre-sleep, shut down) different schedules are necessary.

between different schedule tables.

*Use Case:* ECU modes controlled by ECU State Manager

based on time tables as an optional service.

**schedule tables based on time tables as an optional service**

<span id="page-14-0"></span>**4.3.2 Requirements**

d

*Rationale:*

*Supporting Material:*

*Supporting Material:*

c

d

c

*Dependencies:* –

*Upstream requirements:* [RS\\_BRF\\_01208](#page-39-5)

time.

**switching between different schedule tables**

–

*Upstream requirements:* [RS\\_BRF\\_01208](#page-39-5)

*Dependencies:* [\[SRS\\_Os\\_00098\]](#page-14-1)

–

<span id="page-15-4"></span>**[SRS\_Os\_11002] The operating system shall provide the ability to synchronize**

A monitoring function detects an error at an appropriate stage in execution and not the instant that the error occurs. Consequently, any monitoring function is the detection of

<span id="page-15-3"></span>**[SRS\_Os\_11003] The operating system shall be able to monitor stack usage and**

*Description:* The operating system shall be able to monitor stack usage and check for a stack overflow on a per executable object basis (task/ISR).

> solution where some protection is deemed better than none. 5

16 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

On some hardware it will not be possible to implement any sophisticated memory protection. Stack monitoring provides an alternative (but less secure)

The operating system shall provide the ability to synchronize the processing of schedule tables with a global system time base. It shall support immediate (hard) synchronization and gradually adapting (smooth) synchronization.

It is necessary for some distributed applications to be synchronized to a global (to the relevant applications) timebase. This type of feature is needed for users

Users migrating from OSEKtime dispatcher tables can replicate the similar functionality with schedule tables without needing to introduce an additional OS

**the processing of schedule tables with a global system time base**

coming to the AUTOSAR OS from OSEKtime.

*Upstream requirements:* [RS\\_BRF\\_01216](#page-39-6)

specification.

a failure at runtime rather than the prevention of a fault.

**check for a stack overflow on a per executable object basis**

d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

d

*Rationale:*

*Dependencies:* –

<span id="page-15-0"></span>**4.4 Monitoring Facilities**

*Upstream requirements:* [RS\\_BRF\\_01232](#page-39-2)

<span id="page-15-1"></span>**4.4.1 Functional Overview**

<span id="page-15-2"></span>**4.4.2 Requirements**

4

The AUTOSAR concept requires multiply-sourced OS-Applications to co-exist on the same processor. To prevent unexpected interaction between these OS-Applications it is necessary to provide mechanisms that protect them from one another. There are

1. For a safety-critical system, the development of a safety-case is made much easier if individual OS-Application safety cases can be integrated into an overall safety case. This is only feasible if it can be demonstrated that at least a fault in one OS-Application cannot propagate beyond its own boundary and cause a

2. Suppliers can only be expected to take responsibility (and some liability) for their software components and/or basic software modules if they can be assured that

their software cannot be incorrectly blamed for a processor-wide failure.

OSEK OS [\[4\]](#page-40-4). The following sections outline the areas of protection.

memory of other OS-Applications.

Both of these use-cases can be satisfied by the addition of protection mechanisms to

<span id="page-16-3"></span>**[SRS\_Os\_11005] The operating system shall prevent an OS-Application from**

5

17 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

The operating system shall provide the ability of partitioning OS-Applications with respect to memory and prevent an OS-Application from modifying the

useful alternative.

fault in another, unrelated, OS-Application.

<span id="page-16-2"></span>**4.5.2 Memory Protection requirements**

**modifying the memory of other OS-Applications** *Upstream requirements:* [RS\\_BRF\\_01232,](#page-39-2) [RS\\_SAF\\_31201](#page-39-7)

–

<span id="page-16-0"></span>**4.5 Protection Facilities**

<span id="page-16-1"></span>**4.5.1 Functional Overview**

two major use-cases:

If a system where an application could overflow its stack is implemented on hardware that cannot support true memory protection, stack monitoring is a

*Use Case:*

*Supporting Material:*

c

d

*Description:*

*Dependencies:* –

4

preventing a memory access error from generating a fault.

bounded by memory write access control.

unrelated OS-Application (i.e. there is fault propagation between

Where multiple OS-Applications (of different software integrity) are resident on the same processor, their memory will be globally writable by any code. This means that the data of one OS-Application could be corrupted by another

OS-Applications). For example a task of an OS-Application may overflow its stack, causing static data of an unrelated OS-Application to be corrupted,

To permit reasoning about adequate independence between the functions of different integrity levels, it is essential that this is prevented at runtime. Note that [\[SRS\\_Os\\_11003\]](#page-15-3) is different: It only detects fault rather than

Note that satisfying this requirement implies the satisfaction of the stack monitoring requirement as a stack overflow cannot occur if the stack is

The write access protection needs appropriate hardware support.

<span id="page-17-0"></span>**[SRS\_Os\_11006] The operating system shall allow tasks and ISRs within an OS-**

*Description:* The operating system shall allow tasks and ISRs within an OS-Application to exchange data using direct access to shared memory.

the contents of the CAN frame to reduce ISR level blocking.

18 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

memory local to scope of an OS-Application.

[DOC\_WP112\_REQ], see [\[5\]](#page-40-5)

It is common to exchange data using shared memory for performance reasons at runtime (e.g. using global variables). However, in AUTOSAR multiple OS-Applications will share a processor and therefore any data communication that happens through shared memory breaks the memory protection scheme. Therefore, it is necessary to provide OS-Applications with the ability to share data using memory which is globally accessible to tasks and ISRs within the application but which is not accessible to other OS-Applications i.e. shared

An OS-Application implements communication and uses an ISR to handle the reception of CAN frames from the vehicle network but uses a task to process

*Rationale:*

*Use Case:* –

**Application to exchange data**

*Upstream requirements:* [RS\\_BRF\\_01240](#page-39-8)

*Dependencies:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

c

d

causing it to fail.

<span id="page-18-0"></span>**[SRS\_Os\_11007] The operating system shall allow OS-Applications to execute**

*Description:* The operating system shall allow OS-Applications to execute shared code.

1. a large increase in code space

If code cannot be shared then any piece of software that is common to a number of software components/basic software modules will have to be included multiple times in a software build. This has two implications:

2. a problem is introduced for software maintenance as a modification to

build of an ECU (a single change has become multiple changes)

<span id="page-18-1"></span>**[SRS\_Os\_11000] The OS may offer support to protect the memory sections of an**

*Description:* The OS may offer support to protect the memory sections of an OS-Application against read accesses by all other OS-Applications.

19 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

way of trapping such faults as soon as they occur.

accesses does provide protection if required

*Use Case:* Security: protect secret keys; Debugging support

If a task/ISR can read from any memory then it may operate on incorrect data. This could result in failures at runtime. Preventing read accesses provides a

A secondary issue is security. While it is not anticipated that there are any security implications between OS-Applications on the same processor, read

**OS-Application against read accesses by all other OS-Applications**

logically shared code will have to be made to every instance of the code in a

**shared code**

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

c

d

*Dependencies:* –

d

*Upstream requirements:* [RS\\_BRF\\_01240](#page-39-8)

*Use Case:* Using shared libraries.

*Upstream requirements:* [RS\\_BRF\\_02008](#page-39-9)

–

<span id="page-19-0"></span>**4.5.3 Timing Protection requirements**

d

*Description:*

*Rationale:*

*Dependencies:* –

–

*Supporting Material:*

c

*Upstream requirements:* [RS\\_BRF\\_02056,](#page-39-10) [RS\\_SAF\\_31202](#page-39-11)

<span id="page-19-1"></span>**[SRS\_Os\_11008] Timing Fault Detection and Prevention of Propagation**

processor to ensure freedom from interference. Additional information: A timing fault is defined as:

• exceeding a specified execution time • exceeding a specified arrival rate

always meets its deadline.

deadlines.

constituent parts).

means two important things:

are therefore reduced.

the wrong ECU in a network) are eliminated.

*Use Case:* An object in one OS-Application executing for too long, causes an object in another OS-Application to miss its deadline as a result.

20 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

The OS shall provide a mechanism to detect timing faults in OS-Applications and prevent propagation to a different OS-Application resident on the same

When these parameters are specified for every task/Category 2 ISR in the system it is possible to determine whether or not each task/ Category 2 ISR

Timing correctness on an ECU running any fixed-priority pre-emptive OS, including OSEK OS [\[4\]](#page-40-4), can only be guaranteed using schedulability analysis. This uses information about the tasks and interrupts (how often they run, how long they run for, which resources they access, how long they hold them for) and then calculates that the system will meet its real-time performance

The scope of timing protection is to ensure that an AUTOSAR system that has been shown to meet its deadlines does not violate the model used for analysis at runtime due to failures in the functional behavior of applications (or their

Strict enforcement of the assumptions of the real-time performance analysis

1. A timing fault is detected early, and hence can be picked up earlier in the software life cycle. For example, a faulty software component from a supplier can be rejected prior to full integration test. The costs of remedying a fault

2. A timing fault is not propagated. By detecting the fault as it occurs the effects of the fault are confined to the OS-Application where the fault occurred. Thus the problems of real-time failures induced in the wrong sub-system (or even

<span id="page-20-0"></span>**4.5.4 Service Protection requirements**

that it schedules at runtime.

**any call of a system service**

d

*Rationale:*

*Dependencies:*

*Supporting Material:*

*Rationale:*

c

d

*Upstream requirements:* [RS\\_BRF\\_01232](#page-39-2)

–

*Upstream requirements:* [RS\\_BRF\\_01232](#page-39-2)

system service.

The OS must preserve both its own integrity and the integrity of the OS-Applications

<span id="page-20-1"></span>**[SRS\_Os\_11009] The operating system shall prevent the corruption of the OS by**

*Description:* The operating system shall prevent the corruption of the OS by any call of a

the same processor. This means that either:

This increases the integrity of the OS itself.

configurations can not be selected.

**ing OS objects that are not owned by that OS-Application**

sources of the fault.

*Use Case:* Avoid undefined behavior from e.g. calling services from wrong context.

<span id="page-20-2"></span>**[SRS\_Os\_11010] The operating system shall prevent an OS-Application modify-**

*Description:* The operating system shall prevent an OS-Application modifying OS objects

that are not owned by that OS-Application.

*Use Case:* Canceling an alarm that activates a task in another OS-Application

5

21 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

If it was possible to place the OS into an unknown state, or corrupt OS data structures at runtime then this would damage every OS-Application resident on

• the OS must not allow service calls to be made from contexts that would potentially result in the OS being placed into an undefined state.

In case the current specification of OSEK OS allows configurations which do not protect the OS the AUTOSAR configuration has to make sure that these

An OS-Application could manipulate objects in another OS-Application that cause it to behave outside the scope of its design at runtime. Protecting the integrity of OS-Applications means that one OS-Application cannot manipulate an object owned by another OS-Application, for example through OS service calls, causing potential failure in another OS-Application, unless access to the object expressly granted at configuration time. This increases the ability to trace faults arising from OS-Application coupling by restricting the possible

• every OS service call must have defined behavior in all cases; or

4

<span id="page-21-1"></span>**[SRS\_Os\_11011] The OS shall protect itself against OS-Applications attempting**

*Description:* The OS shall protect itself against OS-Applications attempting to modify control

The OS must be protected against OS-Applications attempting (directly or indirectly) to circumvent the protection mechanisms. Typically this means that OS-Applications should be prevented from accessing the MCU status registers

OS uses the processor status word for managing interrupts and the register is written by a rogue OS-Application at runtime, corrupting the internal data

The target hardware must support privileged/non-privileged modes and a MPU for this protection to be possible. This feature will therefore not be available on

Take full advantage of the processor's hardware features: The key protection features may not be available on all hardware (e.g. some types of memory protection are not possible when the processor has no MPU), but this should not prevent users for using the other protection features that can be supported. Customize to specific user's needs: Protection may only be necessary around some applications (ones where we cannot be sure of their run-time behavior) and protection can be applied selectively based on assessment of the risk of

registers directly which are managed by the OS.

and memory protection registers that might be in use.

<span id="page-21-0"></span>**[SRS\_Os\_11012] The OS shall provide scalability for its protection features**

5

22 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

*Description:* The OS shall provide scalability for its protection features.

those targets that do not provide sufficient hardware support.

sure that these configurations can not be selected.

**to modify control registers directly which are managed by the OS**

In the case where the current specification of OSEK OS allows configurations which do not protect OS-Applications, the AUTOSAR configuration has to make

*Dependencies:*

–

*Upstream requirements:* [RS\\_BRF\\_01232](#page-39-2)

–

*Upstream requirements:* [RS\\_BRF\\_01232](#page-39-2)

failure.

structures of the OS.

*Supporting Material:*

*Rationale:*

*Use Case:*

*Dependencies:*

*Supporting Material:*

*Rationale:*

c

d

c

d

4

removed because of the potential safety risk it brings.

The OS must be able to identify when an error that violates the protection schemes has occurred and must also provide facilities through which action can be taken to correct the fault. However, it is not the task of the OS to define the error handling scheme.

<span id="page-22-1"></span>**[SRS\_Os\_11013] The OS shall be capable of notifying the occurrence of a pro-**

*Rationale:* If protection errors are notified at runtime this provides scope to potentially

23 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

The OS shall be capable of notifying the occurrence of a protection error at

A protection error is any memory access violation, timing fault, unauthorized call to OS service or software trap (for example division by zero, illegal

correct or handle the error according to a predefined fault handling strategy.

The application needs to provide some kind of runtime fault tolerance that needs to take action on the type and/or number of errors that occur to improve

hardware memory protection.

Implementing an AUTOSAR compliant OS on a microcontroller without

Where an ECU is engineered using a process that can statically guarantee that no protection violations will occur at runtime it does not need to dedicate resources to check for violations. For example, if worst-case execution times are statically analyzed then timing protection is not needed at runtime. Furthermore, because the analysis shows that the conditions that trigger execution of the code will never occur, the code is "dead code" and should be

*Use Case:*

*Supporting Material:*

c

d

*Description:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

*Dependencies:* –

<span id="page-22-0"></span>**4.5.5 Protection Errors**

**tection error at runtime**

*Upstream requirements:* [RS\\_BRF\\_01232](#page-39-2)

runtime.

instruction).

–

availability at runtime.

–

<span id="page-23-2"></span>**[SRS\_Os\_11014] In case of a protection error, the OS shall provide an error reac-**

*Description:* In case of a protection error, the OS shall provide an error reaction on OS-,

Timer Services provide software timers for use in application and basic software.

The core of a timing mechanism is already provided by the counters and alarms in OSEK OS [\[4\]](#page-40-4). Introducing an almost identical mechanism, in the form of Timer Ser-

However, to provide general purpose software timing a few supplementary features need to be added to AUTOSAR OS. These are described in [\[SRS\\_Os\\_11020\]](#page-24-3) and

24 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

than allowing it to continue to execute.

OS-Application and task/ISR-level. The user shall be able to select the action.

Therefore, the decision which action is appropriate is up to the application.

The action taken on the occurrence of an error is a function of the failure modes of the system as a whole. For example, in some cases it will be appropriate to simply terminate the faulty task, in others this may pose more of a risk to safety

**tion on OS-, OS-Application and task/ISR-level**

*Upstream requirements:* [RS\\_BRF\\_01248](#page-39-12)

–

d

*Rationale:*

*Supporting Material:*

c

*Use Case:* – *Dependencies:* –

<span id="page-23-0"></span>**4.6 Timer Services**

<span id="page-23-1"></span>**4.6.1 Functional Overview**

vices, is therefore unnecessary.

[\[SRS\\_Os\\_11021\]](#page-24-4).

<span id="page-24-0"></span>**4.6.2 Functional Requirements**

–

–

**counters from a single hardware counter.** d

a single hardware counter.

from the 1ms counter.

provided in the AUTOSAR OS SWS.

**counter** d

*Rationale:*

*Supporting Material:*

*Rationale:*

*Dependencies:*

<span id="page-24-1"></span>**4.7 Scalability**

<span id="page-24-2"></span>**4.7.1 Functional Overview**

of the operating system are as small as possible.

*Supporting Material:*

c

c

*Use Case:* – *Dependencies:* –

<span id="page-24-3"></span>**[SRS\_Os\_11020] The OS shall provide a standard interface to tick a software**

<span id="page-24-4"></span>**[SRS\_Os\_11021] The OS shall provide a mechanism to cascade multiple software**

*Description:* The OS shall provide a mechanism to cascade multiple software counters from

*Use Case:* Drive a 1ms software counter by a 1ms timer interrupt and a 100ms counter

For a particular application, the operating system can be configured such that it only comprises the services required for this application. Thus the resource requirements

25 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

If counters with different resolutions are required it may not be possible (e.g. because of limited hardware timers) or desirable (e.g. because of interrupt interference) to use multiple hardware timer sources. In many cases a lower resolution software counter can be driven from a higher resolution counter by ticking the lower resolution counter from the higher resolution counter.

This requirement implies that an implementation must support more than one counter (otherwise cascading would not be possible). Specification of the lower limit on the number of counters that must be supported by an implementation is

OSEK OS [\[4\]](#page-40-4) does not define the interface between counters and alarms. This creates a problem when porting applications between different vendors' implementations. Defining this interface in AUTOSAR OS removes this

*Description:* The OS shall provide a standard interface to tick a software counter.

portability problem.

Scalability for the core OS is provided by OSEK OS's [\[4\]](#page-40-4) conformance classes. Scala-

<span id="page-25-3"></span>**[SRS\_Os\_11016] The OS implementation shall offer scalability which is config-**

features (additional features may be included): Class1 : OSEK OS [\[4\]](#page-40-4) + Planned Schedules

Class2 : Class1 + Timing Protection Class3 : Class1 + Memory Protection Class4 : Class1+ Class2 + Class3

used microcontrollers.

The OS shall provide the following configurations with at least the specified

Hardware support is required for Classes 3 and 4. Mandating this functionality would prevent AUTOSAR OS from being implemented on many commonly

Implementations may choose different strategies for implementation, with a corresponding increase in performance, if some features are not required.

Some errors affecting an application may not lead to protection violations that are detectable by the OS but nevertheless result in an application entering a state where it cannot itself recover and continue executing. The detection of such errors is the responsibility of the application itself, but recovery from such errors requires interaction with the threads of control managed by the OS. The OS therefore needs to provide a

The core OSEK OS [\[4\]](#page-40-4) provides some support: tasks can detect internal errors and terminate themselves; the system can use the alarm mechanism to program timeouts, implement threshold-based error detection; internal errors can be detected and the

26 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

mechanism upon which applications can build internal recovery mechanisms.

bility with regard to AUTOSAR OS features is defined here.

<span id="page-25-0"></span>**4.7.2 Functional Requirements**

*Upstream requirements:* [RS\\_BRF\\_01232](#page-39-2)

**urable by a generation tool**

d

*Description:*

*Rationale:*

*Supporting Material:*

c

*Use Case:* –

*Dependencies:* [\[SRS\\_Os\\_11012\]](#page-21-0)

–

<span id="page-25-1"></span>**4.8 Application Error Handling**

<span id="page-25-2"></span>**4.8.1 Functional Overview**

system can be shut down etc. However, the core OS does not provide the means to implement error recovery for logical applications that are defined by OS-Applications

This section introduces requirements to provide a framework of application-level and

<span id="page-26-3"></span>**[SRS\_Os\_11022] The OS shall provide a mechanism to terminate OS-Application**

managed by the OS are released.

terminate an OS-Application.

termination is not required.

that does not affect other OS-Applications.

*Use Case:* Error reaction in an OS-Application in response to the detection of an internal

The requirements in this section are very general. They define the spirit of the Multi-Core (MC) capability that will be supported by the AUTOSAR environment. From an architectural point of view, Multi-Core hardware can be managed in various different ways. On the one extreme, cores might be understood as almost separate ECU, on

27 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

The OS shall provide a mechanism by which an OS-Application can be terminated as a single unit and all resources held by the OS-Application and

Termination shall prevent any task owned by the OS-Application from running and any interrupt handled by an ISR owned by the OS-Application from

Error handling for AUTOSAR software components requires that the OS can

OS to stop the application atomically unless the OS itself is shut down. Shutdown is not practical when there are other OS-Applications for which

When an application comprises multiple tasks/ISRs it is not possible in the core

Therefore, the OS must provide a mechanism to terminate an OS-Application

(see [\[SRS\\_Os\\_11001\]](#page-11-1)).

d

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

<span id="page-26-2"></span>**4.9.1 Overview**

system-level control of OS-Applications.

<span id="page-26-0"></span>**4.8.2 Functional Requirements**

*Upstream requirements:* [RS\\_BRF\\_01248](#page-39-12)

occuring.

error.

–

<span id="page-26-1"></span>**4.9 General Multi-Core issues**

the other extreme, they can be presented to the user almost like a Single-Core (SC)

In automotive systems the requirements on the MC support is very domain specific. Efficient scheduling, low resource consumption and short response time are essential.

The requirements are designed in a way that the introduction of Multi-Core does not

The MC concept allows to handle several cores almost like a SC system, but gives

<span id="page-27-1"></span>**[SRS\_Os\_80001] The OS shall be able to manage multiple closely coupled CPU**

The OS shall be able to manage multiple closely coupled CPU Cores. That does not imply that all cores on a µC are controlled by the OS.

available cores to run other OS instances on uncontrolled cores.

cost systems) to fewer (e.g. one) cores (downward scalability).

• Migration of engine control systems to Multi-Core.

28 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

high performance computing via algorithm parallelization.

Reasons to provide a solution with one OS that controls multiple cores are:

• Allows the restriction of the AUTOSAR Multi-Core extensions to a subset of

• Applications (e.g. signal processing applications) with the need to achieve

• Applications that grow beyond the boundary of the given number of cores (e.g. one) can easily utilize a higher number of cores (upward scalability). • Applications designed for multiple cores can be stripped down (e.g. for low

• Integration of formerly separated applications into one Multi-Core ECU.

freedom to use cores outside this concept, e.g. as a dedicated I/O controller.

• Enables efficient parallelization of functions.

• Multi core systems with common BSW.

• Upward and downward scalability in number of cores.

system with the capability of true parallelism.

change the overall AUTOSAR philosophy.

<span id="page-27-0"></span>**4.9.2 Functional Requirements**

*Upstream requirements:* [RS\\_BRF\\_00206](#page-39-13)

*Dependencies:* [\[SRS\\_Os\\_80008\]](#page-32-1)

**Cores**

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

d

<span id="page-28-2"></span>**[SRS\_Os\_80003] The multi core extension shall provide the same degree of pre-**

The multi core extension shall provide the same degree of predictability as the single core. This covers deadlock free execution and freedom from unbounded

The existing SC solution is designed in a way that their usage cannot cause unbounded blocking and guarantees deadlock free execution. The MC solution

Real-time capability is a key requirement of the automotive domain.

<span id="page-28-0"></span>**4.9.3 Additional description of the term "One AUTOSAR system controlling**

When talking about an AUTOSAR system that is controlling multiple cores as in

• The system shall be responsible for the scheduling of tasks on multiple cores.

• Parts of the system code shall be able to run concurrently (e.g. by using reentrant

• All BSW IDs (e.g. IDs of tasks, events, alarms, ...) shall be unique across cores.

• It shall be allowed to access shared objects (e.g. data, peripheral units, ...) from

Blocking is a situation where a high priority runtime object can not execute because a

The term unbounded blocking means that the potential blocking duration is not limited

29 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

low priority runtime object prevents this (e.g. by occupying a needed resource).

• The system shall be aware of the existence of multiple cores.

any core, unless restricted by protection mechanisms.

Unintentional blocking might be caused by priority inversion.

<span id="page-28-1"></span>**4.9.4 Additional description of the term "unbounded blocking"**

and therefore the required real-time behaviour cannot be guaranteed.

**dictability as the single core**

d

*Description:*

*Rationale:*

*Supporting Material:*

code).

c

*Use Case:* –

*Dependencies:* [\[SRS\\_Os\\_80005\]](#page-29-3)

**multiple cores"**

[\[SRS\\_Os\\_80001\]](#page-27-1) several implications are made:

–

*Upstream requirements:* [RS\\_BRF\\_00206](#page-39-13)

blocking.

shall behave in a similar manner.

<span id="page-29-0"></span>**4.10 Assignment of runtime objects to cores**

(tasks and ISR) can change between cores dynamically or not.

One major question when defining a Multi-Core system is whether runtime objects

The ability to dynamically assign runtime objects to different cores would have a massive impact on all efficiency aspects (code size / data size / speed / response time /

It is conceivable to bind OsApplications to cores or to define the core binding on the level of TASKS and ISRs. To minimize the impact and complexity of the Multi-Core support within AUTOSAR it was decided to define the core binding the level of Os

This section defines requirements, that state core binding as the way to handle runtime

<span id="page-29-3"></span>**[SRS\_Os\_80005] OsApplications and as a result TASKS and OsISRs shall be**

*Description:* OsApplications and as a result TASKS and OsISRs shall be assigned statically

access EVENTS and TASKS of different OsApplications.

scalability class. (see AUTOSAR\_SWS\_OS).

*Dependencies:* OS specification; [\[SRS\\_Os\\_80003\]](#page-28-2), [\[SRS\\_Os\\_80015\]](#page-33-3), [\[SRS\\_Os\\_80016\]](#page-34-0)

30 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

• If TASKS or OsISRs can change the core during runtime, the real-time

• If tasks of a single OsApplication can be bound to different cores the

shutdown of an OsApplication becomes hard. Valid mechanisms would be

• To fulfill requirement [BSW00009] and [BSW00010] it shall be possible to

• In case of Multi-Core OSApplications shall be used irrespective of the

<span id="page-29-1"></span>**4.10.1 Overview**

Applications.

d

*Rationale:*

*Supporting Material:*

c

*Use Case:* –

<span id="page-29-2"></span>**4.10.2 Requirements**

**assigned statically to cores**

*Upstream requirements:* [RS\\_BRF\\_00206](#page-39-13)

to cores.

required.

AUTOSAR\_SWS\_OS

capability might be violated.

real time capability) of a system.

objects within a MC AUTOSAR environment.

<span id="page-30-0"></span>**4.11 Startup of Multi-Core systems**

trollers and microcontroller derivates.

*Upstream requirements:* [RS\\_BRF\\_00206](#page-39-13)

*Use Case:* Boot strapping of a MC system.

• HW

–

• OS specification • ECU State Manager

<span id="page-30-2"></span>**4.11.2 Requirements**

d

*Rationale:*

*Dependencies:*

*Supporting Material:*

c

This section contains some high-level requirements on the start-up.

after a reset. A master core does not exist in this case.

core(s). It is required to synchronize the different cores during start-up.

*Description:* Initialization/Start-up of the system shall be synchronized.

is still in the initialization phase.)

trollers can differ. The most common behavior after a reset is as follows:

Depending on the used microcontroller, the start-up or reset behavior of the microcon-

• Only a so-called master core starts to execute while all other cores (slave cores) remain in *halt* state. The slave cores need to be started by the master core.

• A different approach is conceivable with all cores starting to execute concurrently

The wakeup mechanism and bootstrap requirements vary across different microcon-

The progress in the start-up code on the different cores is not reproducible; this is because the length of time for load and store operations depends on bus arbitration and other very timing sensitive effects of the HW. Therefore the boot code must be designed in a way that it does not rely on the knowledge of the boot progress on other

<span id="page-30-3"></span>**[SRS\_Os\_80006] Initialization/Start-up of the system shall be synchronized**

• Applies only to cores managed by AUTOSAR Os.

31 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

To support a wide spectrum of hardware it is necessary to synchronize the software of the different cores at certain points. Otherwise one cannot rely on the state of the other core. (While one core already executes a task, the other

<span id="page-30-1"></span>**4.11.1 Overview**

<span id="page-31-0"></span>**4.12 Shutdown of Multi-Core systems**

the behavior of a Single-Core system.

*Upstream requirements:* [RS\\_BRF\\_00206](#page-39-13)

*Dependencies:* OS specification

–

Similar to the startup, the shutdown behavior of a Multi-Core system is different from

If a run time object with the proper rights calls "ShutdownOS", the whole system (all cores controlled by the MC-OS) have to shut down. Once the shutdown procedure has been started, validtasks cannot be activated. It is in the responsibility of the developer/ system integrator to make sure that any preparations for shutdown on application and

basic software level are completed before calling "ShutdownOS".

<span id="page-31-5"></span>**[SRS\_Os\_80007] Shutdown procedure shall be triggered by any core**

*Rationale:* In case of an error, the related handler may require system shutdown. This

This section contains high-level requirements on the system configuration with respect

32 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

*Description:* The shutdown procedure can be triggered from any core.

must be possible by any core.

*Use Case:* Protection hook returns PRO\_SHUTDOWN

<span id="page-31-3"></span>**4.13 Configuration of Multi-Core systems**

<span id="page-31-1"></span>**4.12.1 Overview**

<span id="page-31-2"></span>**4.12.2 Requirements**

d

c

*Supporting Material:*

<span id="page-31-4"></span>**4.13.1 Overview**

to Multi-Core.

<span id="page-32-1"></span>**[SRS\_Os\_80008] It shall be a common OS configuration across multiple cores**

*Description:* Disjunctive object IDs have to be generated, if objects are to be addressed

<span id="page-32-2"></span>**[SRS\_Os\_80011] The number of cores that the operating system manages shall**

*Description:* The number of cores that the operating system manages shall be configurable

*Rationale:* The operating system specification shall not be limited to a certain number of

*Use Case:* Use of the operating system in projects with different numbers of cores.

• Boot procedure (e.g. ECU State manager)

• Configuration specification (e.g. System template)

33 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

If, e.g. tasks are activated across cores, IDs have to be unique across cores. This results in a common configuration and affects flashing/programming

<span id="page-32-0"></span>**4.13.2 Requirements**

d

*Rationale:*

*Dependencies:*

**be configurable offline**

*Dependencies:*

*Supporting Material:*

*Upstream requirements:* [RS\\_BRF\\_00206](#page-39-13)

offline.

cores.

–

*Supporting Material:*

c

d

c

*Upstream requirements:* [RS\\_BRF\\_00206](#page-39-13)

across cores.

strategies.

OS specification [\[SRS\\_Os\\_80001\]](#page-27-1) [\[SRS\\_Os\\_80015\]](#page-33-3) [\[SRS\\_Os\\_80016\]](#page-34-0)

*Use Case:* Activating tasks or setting events across cores

Multi-Core Concept document

<span id="page-33-0"></span>**4.14 Services in Multi-Core systems**

The following chapter defines a set of mechanisms / services that allow optimal usage of a Multi-Core environment. The services might be provided by different AUTOSAR BSW modules. The AUTOSAR\_SWS\_Multi-Core defines from which module which

<span id="page-33-4"></span>**[SRS\_Os\_80013] The behaviour of services shall be identical to single core sys-**

*Rationale:* Known services for SC systems should behave identically on a MC system when used locally, i.e. without crossing core boundaries.

<span id="page-33-3"></span>**[SRS\_Os\_80015] The MC extensions shall provide a mechanism to activate tasks**

*Description:* The MC extensions shall provide a mechanism to activate tasks on different

sub-functionality to a core with free processing power.

5

34 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

The offline relocation of tasks between cores in different projects (e.g. low cost and high-end vehicles) shall be possible without reprogramming all task activations. Moreover, it shall be possible for the system integrator to assign

cores, in different OsApplications.

*Use Case:* Usage of third-party SW delivered as object code.

The behaviour of services (e.g. task activation) should be identical to single core systems when the originating and the manipulated object (e.g. a task)

<span id="page-33-1"></span>**4.14.1 Overview**

service can be accessed.

<span id="page-33-2"></span>**4.14.2 Requirements**

*Upstream requirements:* [RS\\_BRF\\_00206](#page-39-13)

*Upstream requirements:* [RS\\_BRF\\_00206](#page-39-13)

*Dependencies:* OS Specification

reside on the same core.

*Dependencies:* OS Specification, BSW Specifications

**tems**

*Description:*

*Supporting Material:*

*Rationale:*

*Use Case:* –

**on different cores**

d

c

d

4

*Description:* The MC extensions shall provide a mechanism to send an event to a task on a

*Rationale:* If events are used and a task is moved to a different core (offline), it shall still be

<span id="page-34-1"></span>**[SRS\_Os\_80018] A method to synchronize tasks on more than one core shall be**

35 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

Necessity to synchronize tasks across cores in time. This can be done by several means, e.g. alarms activating tasks across cores, by synchronizing

*Description:* A method to synchronize tasks on more than one core shall be provided.

counters or by using shared hardware timers.

<span id="page-34-0"></span>**[SRS\_Os\_80016] Event mechanism shall work across cores**

possible to use events.

different core, in different OsApplications

*Supporting Material:*

*Supporting Material:*

**provided**

*Rationale:*

*Supporting Material:*

c

d

c

d

c

–

*Upstream requirements:* [RS\\_BRF\\_00206](#page-39-13)

*Use Case:* Monitoring/safety concept.

*Upstream requirements:* [RS\\_BRF\\_00206](#page-39-13)

*Use Case:* Synchronized applications

*Dependencies:* OS Specification

–

*Dependencies:* OS Specification

<span id="page-35-0"></span>**[SRS\_Os\_80020] A data exchange mechanism shall be provided**

consistency independent from the HW

required that can be used by the RTE.

configured and used properly.

prevent from building deadlocks.

*Use Case:* Concurrent access to shared resources

• OS specification

• HW support required

*Description:* A data exchange mechanism shall be provided that guaranties data

*Rationale:* To minimize the HW dependency of the RTE a exchange mechanism is

<span id="page-35-1"></span>**[SRS\_Os\_80021] The MC extension of the AUTOSAR environment shall support a mutual exclusion mechanism between cores that shall not cause deadlocks**

The mechanism shall be usable from task and ISR level.

36 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

The MC extension of the AUTOSAR environment shall support a mutual exclusion mechanism between cores that shall not cause deadlocks, if

In a MC system, a mutual exclusion mechanism is needed, to synchronize different cores. This mutual exclusion mechanism shall support the user to

*Upstream requirements:* [RS\\_BRF\\_01240](#page-39-8)

*Use Case:* Data exchange in a MC system.

–

*Upstream requirements:* [RS\\_BRF\\_01264](#page-39-14)

–

d

c

d

*Dependencies:* –

*Supporting Material:*

*Description:*

*Rationale:*

*Dependencies:*

*Supporting Material:*

c

<span id="page-36-0"></span>**[SRS\_Os\_80022] In case no task is going to be scheduled on a specific core, the**

In order to set a core in a low power mode independently from the others, an indirect approach is used. Instead of explicitly requesting a core to HALT, a mechanism similar to the rubber band principle implemented in some modules such as ECUM is considered: the core remains in normal mode as long as its activity is required by some task allocated on it and is halted as soon as no task is in RUNNING or READY state. The core can be woken up by a SW interrupt

*Description:* In case no task is going to be scheduled on a specific core, the OS shall

*Use Case:* Reduction of energy consumption by setting unused cores temporarily in a

<span id="page-36-1"></span>**[SRS\_Os\_80023] The OS shall execute an operation which can be selected at**

*Description:* The OS shall execute an operation which can be selected at runtime, in case no task is going to be scheduled on a specific core

OS shall offer different options as for the actions to be taken when the

is left to run) to a number of OS and HW specific options, defined by the

conditions at [\[SRS\\_Os\\_80022\]](#page-36-0) are met. It shall be possible to define different actions, ranging from the predefined NO\_HALT mode (no action taken, the core

**runtime, in case no task is going to be scheduled on a specific core**

OS-vendor, which set the core in a HALT state.

*Use Case:* Reduction of energy consumption by setting unused cores temporarily in a

37 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

execute a user selectable operation.

(managed by OS) or by a HW interrupt.

power saving mode

• OS specification

power saving mode

• OS specification

• HW support required

–

*Upstream requirements:* [RS\\_BRF\\_01184](#page-39-15)

–

• HW support required

**OS shall execute a user selectable operation**

*Upstream requirements:* [RS\\_BRF\\_01184](#page-39-15)

d

*Rationale:*

*Dependencies:*

*Supporting Material:*

*Rationale:*

*Dependencies:*

*Supporting Material:*

c

c

d

<span id="page-37-0"></span>**4.15 Debugging and Tracing**

*Use Case:* Debugging the software.

–

*Upstream requirements:* [RS\\_Main\\_01025](#page-39-16)

and onboard

–

<span id="page-37-2"></span>**4.15.2 Tracing Support**

<span id="page-37-4"></span>**[SRS\_Os\_12001] The OS shall create an ARTI module description file** d

ARTI module description file

ARTI module description file.

*Description:* If the OS configuration is set to use ARTI, the OS generator shall create an

<span id="page-37-3"></span>**[SRS\_Os\_12003] ARTI module description file shall support all ORTI containers**

*Description:* All information specified in the OSEK ORTI standard shall be provided in the

*Dependencies:* [\[RS\\_Main\\_01025\]](#page-39-16) AUTOSAR shall support debugging of software on the target

If the OS configuration is set to use ARTI, its code shall incorporate ARTI hooks. The OS generator shall expose the hooks and the traceable variables in

5

38 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

*Rationale:* To maintain backward compatibility of OSEK-Realtime-Interface

<span id="page-37-5"></span>**[SRS\_Os\_12002] The OS code shall incorporate ARTI hooks** d

an ARTI module description.

*Use Case:* Displaying information of the state of an application during debugging.

Debugging tools need internal information to visualize the state of the software. Components and modules implementing this requirement shall provide the necessary state information that can be used by internal and external tools.

<span id="page-37-1"></span>**4.15.1 ARTI Support**

*Rationale:*

*Supporting Material:*

*Supporting Material:*

*Description:*

c

d

c

*Dependencies:* –

4

*Dependencies:* This requirement depends on the requirement "The generator of a module shall

39 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

that can be used by tools.

*Use Case:* Run-time tracing the software, profiling, timing measurement.

create an ARTI module description file".

Tracing and timing analysis tools need internal information to visualize and inspect the run-time behavior of the software. Components and modules implementing this requirement shall provide the necessary details and hooks

*Rationale:*

*Supporting Material:*

c

–

[\[SRS\\_Os\\_80001\]](#page-27-1) [\[SRS\\_Os\\_80003\]](#page-28-2) [\[SRS\\_Os\\_80005\]](#page-29-3) [\[SRS\\_Os\\_80006\]](#page-30-3) [\[SRS\\_Os\\_80007\]](#page-31-5) [\[SRS\\_Os\\_80008\]](#page-32-1) [\[SRS\\_Os\\_80011\]](#page-32-2) [\[SRS\\_Os\\_80013\]](#page-33-4) [\[SRS\\_Os\\_80015\]](#page-33-3) [\[SRS\\_Os\\_80016\]](#page-34-0)

[\[SRS\\_Os\\_80022\]](#page-36-0) [\[SRS\\_Os\\_80023\]](#page-36-1)

[\[SRS\\_Os\\_00098\]](#page-14-1) [\[SRS\\_Os\\_00099\]](#page-14-2)

[\[SRS\\_Os\\_11001\]](#page-11-1) [\[SRS\\_Os\\_11003\]](#page-15-3) [\[SRS\\_Os\\_11005\]](#page-16-3) [\[SRS\\_Os\\_11009\]](#page-20-1) [\[SRS\\_Os\\_11010\]](#page-20-2) [\[SRS\\_Os\\_11011\]](#page-21-1) [\[SRS\\_Os\\_11012\]](#page-21-0) [\[SRS\\_Os\\_11013\]](#page-22-1)

[\[SRS\\_Os\\_11006\]](#page-17-0) [\[SRS\\_Os\\_11007\]](#page-18-0)

[\[SRS\\_Os\\_11014\]](#page-23-2) [\[SRS\\_Os\\_11022\]](#page-26-3)

[\[SRS\\_Os\\_80018\]](#page-34-1)

[\[SRS\\_Os\\_11018\]](#page-12-0)

[\[SRS\\_Os\\_00097\]](#page-11-2)

[\[SRS\\_Os\\_11002\]](#page-15-4)

[\[SRS\\_Os\\_11016\]](#page-25-3)

[\[SRS\\_Os\\_11001\]](#page-11-1)

[\[SRS\\_Os\\_80020\]](#page-35-0)

[\[SRS\\_Os\\_80021\]](#page-35-1)

[\[SRS\\_Os\\_11000\]](#page-18-1)

[\[SRS\\_Os\\_11008\]](#page-19-1)

[\[SRS\\_Os\\_12003\]](#page-37-3)

<span id="page-39-0"></span>**5 Requirements Tracing**

<span id="page-39-13"></span>**[RS\_BRF\_00206]** AUTOSAR shall support multi-core MCUs

<span id="page-39-4"></span>**[RS\_BRF\_01096]** AUTOSAR shall support start-up and

<span id="page-39-15"></span>**[RS\_BRF\_01184]** AUTOSAR shall support different

<span id="page-39-1"></span>**[RS\_BRF\_01200]** AUTOSAR OS shall be backwards

<span id="page-39-5"></span>**[RS\_BRF\_01208]** AUTOSAR OS shall support to start

<span id="page-39-2"></span>**[RS\_BRF\_01232]** AUTOSAR OS shall support isolation

and BSW

<span id="page-39-3"></span>**[RS\_BRF\_01234]** AUTOSAR OS shall support isolation

modules

exclusion

<span id="page-39-9"></span>**[RS\_BRF\_02008]** AUTOSAR shall provide mechanisms

<span id="page-39-10"></span>**[RS\_BRF\_02056]** AUTOSAR OS shall support timing protection

<span id="page-39-16"></span>**[RS\_Main\_01025]** AUTOSAR shall support debugging

<span id="page-39-8"></span>**[RS\_BRF\_01240]** AUTOSAR OS shall support

<span id="page-39-12"></span>**[RS\_BRF\_01248]** AUTOSAR OS shall support to

<span id="page-39-14"></span>**[RS\_BRF\_01264]** AUTOSAR OS shall support

<span id="page-39-6"></span>**[RS\_BRF\_01216]** AUTOSAR OS shall support to

shutdown of ECUs

methods of degradation

compatible to OSEK OS

lists of tasks regularly

outside time source

synchronize ScheduleTables to an

and protection of application software

terminate and restart OSApplications

of software on the target and onboard

**Table 5.1: Requirements Tracing**

40 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

<span id="page-39-11"></span><span id="page-39-7"></span>**[RS\_SAF\_31201]** Memory Protection of Applications [\[SRS\\_Os\\_11005\]](#page-16-3) **[RS\_SAF\_31202]** Timing Protection of Applications [\[SRS\\_Os\\_11008\]](#page-19-1)

multi-core deadlock free mutual

to protect the system from unauthorized read access

and protection between BSW

communication between OSApplications

**Requirement Description Satisfied by**

<span id="page-40-0"></span>**6 References**

<span id="page-40-3"></span>[3] Glossary

<span id="page-40-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_FO\_TPS\_StandardizationTemplate

tions – Part 3: OSEK/VDX Operating System (OS)

<span id="page-40-5"></span>[5] General Requirements on Basic Software Modules

tions – Part 6: OSEK/VDX Implementation Language (OIL)

<span id="page-40-2"></span>[2] ISO 17356-6: Road vehicles – Open interface for embedded automotive applica-

<span id="page-40-4"></span>[4] ISO 17356-3: Road vehicles – Open interface for embedded automotive applica-

41 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

<span id="page-41-0"></span>**A Change history of AUTOSAR traceable items**

**TOSAR Release R24-11**

<span id="page-41-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-41-4"></span>**A.1.3 Deleted Requirements in R24-11**

**TOSAR Release R23-11**

<span id="page-41-7"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-41-6"></span>**A.2.1 Added Requirements in R23-11**

can be restarted

**Number Heading**

**Number Heading**

[\[SRS\\_Os\\_11014\]](#page-23-2)

<span id="page-41-2"></span>**A.1.1 Added Requirements in R24-11**

none

none

none

<span id="page-41-1"></span>**A.1 Traceable item history of this document according to AU-**

[\[SRS\\_Os\\_11001\]](#page-11-1) The OS shall provide partitions which allow for fault isolation capabilities

**Table A.1: Changed Requirements in R24-11**

[SRS\_Os\_11023] The OS shall provide a mechanism by which a terminated OS-Application

**Table A.2: Deleted Requirements in R24-11**

<span id="page-41-5"></span>**A.2 Traceable item history of this document according to AU-**

42 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

In case of a protection error, the OS shall provide an error reaction on OS-,

[\[SRS\\_Os\\_11008\]](#page-19-1) Timing Fault Detection and Prevention of Propagation

OS-Application and task/ISR-level [\[SRS\\_Os\\_11022\]](#page-26-3) The OS shall provide a mechanism to terminate OS-Application

<span id="page-42-0"></span>**A.2.3 Deleted Requirements in R23-11**

**TOSAR Release R22-11**

<span id="page-42-3"></span>**A.3.2 Changed Requirements in R22-11**

<span id="page-42-4"></span>**A.3.3 Deleted Requirements in R22-11**

[\[SRS\\_Os\\_12001\]](#page-37-4) The OS shall create an ARTI module description file

[\[SRS\\_Os\\_80006\]](#page-30-3) Initialization/Start-up of the system shall be synchronized

[SRS\_Os\_80026] It shall be possible to start any of the cores in a multi core system [SRS\_Os\_80027] It shall be possible to initialize any of the cores in a multi core system

**Table A.3: Changed Requirements in R22-11**

**Table A.4: Deleted Requirements in R22-11**

43 of 43 Document ID 8: AUTOSAR\_CP\_RS\_OS

[\[SRS\\_Os\\_12002\]](#page-37-5) The OS code shall incorporate ARTI hooks

**Number Heading**

**Number Heading**

<span id="page-42-2"></span>**A.3.1 Added Requirements in R22-11**

<span id="page-42-1"></span>**A.3 Traceable item history of this document according to AU-**

none

none