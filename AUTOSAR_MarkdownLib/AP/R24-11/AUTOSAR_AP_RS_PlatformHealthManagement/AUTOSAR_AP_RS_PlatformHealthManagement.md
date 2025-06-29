• Removed obsolete Health Channel requirements RS\_PHM\_00102,

• Removed obsolete Daisy Chaining requirements RS\_PHM\_00108 and

RS\_PHM\_00109

RS\_PHM\_00003

• Removed requirements

and RS\_PHM\_00119

• Removed RS\_PHM\_00103

replaced by Supervisions

• Cleanup of requirement trace

• Added RS\_PHM\_00114,

RS\_PHM\_00117

Supervision)

5

1 of 24 Document ID 852: AUTOSAR\_AP\_RS\_PlatformHealthManagement

RS\_PHM\_09255 and RS\_PHM\_09257

RS\_PHM\_00001, RS\_PHM\_00002 and

• Clarified requirement RS\_PHM\_00107

• Added requirements RS\_PHM\_00118

• RS\_PHM\_00105: Supervised Entities

RS\_PHM\_00115, RS\_PHM\_00116 and

• Modified RS\_PHM\_00111 (Replaced Local Supervision with Elementary

**Document Title** Requirements on Platform Health

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 852

Management

RS\_PHM\_09257, RS\_PHM\_09240, RS\_PHM\_09241 (moved from FO)

• Marked Health Channel related items as

RS\_PHM\_00112 for Mode Dependent

• Changed Document Status from Final to

• removed references to RS\_Main\_00330

• minor corrections / clarifications /

• Modified description of Supervision

• Added RS\_PHM\_09255,

• Removed RS\_PHM\_00110

obsolete

Configuration

published

• Cleanup of requirement trace

• Added RS\_PHM\_00111 and

Mode in RS\_PHM\_00104

• No content changes

editorial changes

• Initial release

2 of 24 Document ID 852: AUTOSAR\_AP\_RS\_PlatformHealthManagement

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 24 Document ID 852: AUTOSAR\_AP\_RS\_PlatformHealthManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 Conventions to be used](#page-5-0) 6

[3 Acronyms and abbreviations](#page-6-0) 7

[4 Requirements Specification](#page-9-0) 10

[5 Requirements Tracing](#page-18-0) 19

[6 References](#page-20-0) 21

[A Change History of AUTOSAR traceable items](#page-21-0) 22

[lease R22-11](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [A.1.1 Added Requirements in R22-11](#page-21-2) . . . . . . . . . . . . . . . . . 22 [A.1.2 Changed Requirements in R22-11](#page-21-3) . . . . . . . . . . . . . . . . 22 [A.1.3 Deleted Requirements in R22-11](#page-21-4) . . . . . . . . . . . . . . . . . 22

[lease R23-11](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [A.2.1 Added Requirements in R23-11](#page-22-1) . . . . . . . . . . . . . . . . . 23 [A.2.2 Changed Requirements in R23-11](#page-22-2) . . . . . . . . . . . . . . . . 23 [A.2.3 Deleted Requirements in R23-11](#page-22-3) . . . . . . . . . . . . . . . . . 23

[lease R24-11](#page-22-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [A.3.1 Added Requirements in R24-11](#page-22-5) . . . . . . . . . . . . . . . . . 23 [A.3.2 Changed Requirements in R24-11](#page-23-0) . . . . . . . . . . . . . . . . 24 [A.3.3 Deleted Requirements in R24-11](#page-23-1) . . . . . . . . . . . . . . . . . 24

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-21-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-22-0)

[A.3 Traceable item history of this document according to AUTOSAR Re-](#page-22-4)

4 of 24 Document ID 852: AUTOSAR\_AP\_RS\_PlatformHealthManagement

[5.1 Not applicable requirements](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . 20

[4.1 Functional Overview](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Constraints and assumptions](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.1 Limitations](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.2 Applicability to car domains](#page-9-4) . . . . . . . . . . . . . . . . . . . . 10 [4.3 Functional Requirements](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.3.1 Supervision functions](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . 11 4.3.2 Mapping of Supervised Entity[s to threads and processes](#page-15-0) 16 [4.3.3 Daisy chaining](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.4 Non-Functional Requirements \(Qualities\)](#page-17-1) . . . . . . . . . . . . . . . . . . 18

**Contents**

This document specifies requirements on [Platform Health Management](#page-7-0). [Plat](#page-7-0)[form Health Management](#page-7-0) implements the Platform Health Monitoring on the

5 of 24 Document ID 852: AUTOSAR\_AP\_RS\_PlatformHealthManagement

<span id="page-4-0"></span>**1 Scope of Document**

[AUTOSAR Adaptive Platform](#page-6-1).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

6 of 24 Document ID 852: AUTOSAR\_AP\_RS\_PlatformHealthManagement

<span id="page-5-0"></span>**2 Conventions to be used**

([\[1\]](#page-20-1)).

Traceability ([\[1\]](#page-20-1)).

<span id="page-6-0"></span>**3 Acronyms and abbreviations**

**Abbreviation: Description:**

SE Supervised Entity

**Acronym: Description:**

PHM Platform Health Management

<span id="page-6-6"></span>Adaptive Application see [\[2\]](#page-20-2) AUTOSAR Glossary

<span id="page-6-1"></span>AUTOSAR Adaptive Platform see [\[2\]](#page-20-2) AUTOSAR Glossary

<span id="page-6-8"></span>Executable see [\[2\]](#page-20-2) AUTOSAR Glossary

glossary].

The glossary below includes acronyms and abbreviations relevant to the specification or implementation of [Health Monitoring](#page-7-1) that are not included in the [\[2,](#page-20-2) AUTOSAR

**Table 3.1: Abbreviations**

<span id="page-6-5"></span>Alive Supervision Mechanism to check the timing constraints of cyclic [Supervised](#page-8-0)

<span id="page-6-11"></span>ara::com Communication middleware for the [AUTOSAR Adaptive](#page-6-1)

<span id="page-6-9"></span>Checkpoint A point in the control flow of a [Supervised Entity](#page-8-0) where the

<span id="page-6-4"></span>Deadline End Checkpoint A Checkpoint for which [Deadline Supervision](#page-6-2) is configured

<span id="page-6-3"></span>Deadline Start Checkpoint A Checkpoint for which [Deadline Supervision](#page-6-2) is configured

<span id="page-6-2"></span>Deadline Supervision Mechanism to check that the timing constraints for execution of

<span id="page-6-7"></span>Elementary Supervision Status Status that represents the current state of an [Alive Supervi-](#page-6-5)

7 of 24 Document ID 852: AUTOSAR\_AP\_RS\_PlatformHealthManagement

ured min and max limits.

activity is reported.

<span id="page-6-10"></span>Daisy chaining Chaining multiple instances of [Health Monitoring](#page-7-1)

[Platform](#page-6-1)

chained.

[Entityes](#page-8-0) to be within the configured min and max limits.

and which is a ending point for a particular Transition. It is possible that a Checkpoint is both a Deadline Start Checkpoint and Deadline End Checkpoint - if [Deadline Supervision](#page-6-2) is

the transition from a [Deadline Start Checkpoint](#page-6-3) to a corresponding [Deadline End Checkpoint](#page-6-4) are within the config-

[sion](#page-6-5), [Deadline Supervision](#page-6-2) or [Logical Supervision](#page-7-2), based on the evaluation (correct/incorrect) of the supervision.

and which is a starting point for a particular Transition.

CM AUTOSAR Adaptive Communication Management DM AUTOSAR Adaptive Diagnostic Management

ble for the orderly startup and shutdown of the [AUTOSAR Adap-](#page-6-1)

need to be controlled consistently. Depending on the state of the [Function Group](#page-7-3), [Processes](#page-7-4) are started or terminated.

rent status of a set of (functionally coherent) user-level [Adap](#page-6-6)[tive Application](#page-6-6). The set of [Function Groups](#page-7-3) and their [Function Group States](#page-7-5) is machine specific and are de-

[tus](#page-6-7) of a set of supervisions within a [Function Group](#page-7-3).

state, the result of a RAM monitoring algorithm).

the Global Supervision Status of an [Adaptive Application](#page-6-6)

ware (Supervised Entity or set of Supervised Entities) is executed in the sequence defined by the programmer (by the developed

current status of the machine. It defines a set of active [Adaptive](#page-6-6) [Application](#page-6-6)s for any certain situation. The set of [Machine](#page-7-9) [States](#page-7-9) is machine specific and it will be deployed in the [Ma](#page-7-6)[chine Manifest](#page-7-6). [Machine States](#page-7-9) are mainly used to control machine lifecycle (startup/shut-down/restart) and platform-

[tive Platform](#page-6-1) and the [Adaptive Application](#page-6-6).

<span id="page-7-10"></span>Execution Management The element of the [AUTOSAR Adaptive Platform](#page-6-1) responsi-

<span id="page-7-3"></span>Function Group A [Function Group](#page-7-3) is a set of coherent [Processes](#page-7-4), which

<span id="page-7-5"></span>Function Group State The element of [State Management](#page-8-1) that characterizes the cur-

<span id="page-7-11"></span>Global Supervision Status Status that summarizes the [Elementary Supervision Sta-](#page-6-7)

<span id="page-7-1"></span>Health Monitoring Supervision of the software behaviour for correct timing and se-

<span id="page-7-12"></span>Health Status A set of states that are relevant to the supervised software (e.g.

<span id="page-7-2"></span>Logical Supervision Kind of online supervision of software that checks if the soft-

<span id="page-7-9"></span>Machine State The element of the [State Management](#page-8-1) which characterize the

<span id="page-7-0"></span>Platform Health Management [Health Monitoring](#page-7-1) for the [AUTOSAR Adaptive Plat-](#page-6-1)

<span id="page-7-4"></span>Process A process is a loaded instance of an [Executable](#page-6-8) to be executed

8 of 24 Document ID 852: AUTOSAR\_AP\_RS\_PlatformHealthManagement

level processes.

on a [Machine](#page-7-8).

[form](#page-6-1).

Functional Cluster see [\[2\]](#page-20-2) AUTOSAR Glossary

quence.

code).

<span id="page-7-6"></span>Machine Manifest [Manifest](#page-7-7) file to configure a [Machine](#page-7-8).

<span id="page-7-8"></span>Machine see [\[2\]](#page-20-2) AUTOSAR Glossary

<span id="page-7-7"></span>Manifest see [\[2\]](#page-20-2) AUTOSAR Glossary

ployed as part of the [Machine Manifest](#page-7-6).

of operation for [AUTOSAR Adaptive Platform](#page-6-1). It allows flexible definition of functions which are active on the platform at any

in the supervision. A Supervised Entity denotes a collection of Checkpoints within the corresponding software component type. A software component type can include zero, one or more Supervised Entities. A Supervised Entity may be instantiated multiple times, in which case each instance is independently supervised. Remark: Safety critical [Adaptive Application](#page-6-6)s and services are considered to be supervised entities, and therefore are expected to be treated as supervised entities within the

tity instances are to be monitored with a specific set of configuration parameters. Supervision parameters differ from one mode to other as the behavior (timing or sequence) of Supervised entity changes from one mode to other. Modes are mutually exclusive.

AUTOSAR Methodology and Architectural Design.

<span id="page-8-1"></span>State Management The element of the [Execution Management](#page-7-10) defining modes

<span id="page-8-0"></span>Supervised Entity A whole or part of a software component type which is included

Supervision Mode State of a machine or Function Group in which Supervised En-

**Table 3.2: Acronyms**

9 of 24 Document ID 852: AUTOSAR\_AP\_RS\_PlatformHealthManagement

A mode can be "Normal", "Degradation".

given time.

<span id="page-9-0"></span>**4 Requirements Specification**

the [AUTOSAR Adaptive Platform](#page-6-1).

<span id="page-9-2"></span>**4.2 Constraints and assumptions**

<span id="page-9-4"></span>**4.2.2 Applicability to car domains**

See RS Health Monitoring [\[3\]](#page-20-3) for the overview of the functionality.

[Monitoring](#page-7-1) on the [AUTOSAR Adaptive Platform](#page-6-1). This includes:

[Health Management](#page-7-0).

<span id="page-9-1"></span>**4.1 Functional Overview**

• Standardized interfaces

Overview [\[5\]](#page-20-5).

<span id="page-9-3"></span>**4.2.1 Limitations**

No known limitation.

No restriction.

This chapter describes all requirements driving the work to define the [Platform](#page-7-0)

This document specifies the requirements regarding the realization of the [Health](#page-7-1)

• Mapping of abstract functionalities/concepts defined in Foundation to entities in

EM, PHM and SM are the main safety relevant functional clusters of the [AUTOSAR](#page-6-1) [Adaptive Platform](#page-6-1). Consequently, their development may require certain processes to be followed - as recommended in ISO26262, for instance [RS\_SAF\_21101] [\[4\]](#page-20-4). A safety argumentation for the [AUTOSAR Adaptive Platform](#page-6-1), describing functional safety measures and use-cases is provided through Explanation of Safety

10 of 24 Document ID 852: AUTOSAR\_AP\_RS\_PlatformHealthManagement

<span id="page-10-3"></span>**[RS\_PHM\_00101] [Platform Health Management](#page-7-0) shall provide a standardized**

*Upstream requirements:* [RS\\_Main\\_00011,](#page-18-1) [RS\\_Main\\_00010,](#page-18-2) [RS\\_Main\\_00030,](#page-18-3) [RS\\_Main\\_00490,](#page-18-4)

*Description:* [Platform Health Management](#page-7-0) shall provide a standardized C++ interface

*Use Case:* Reporting of reached code locations for [Alive Supervision](#page-6-5), [Deadline](#page-6-2)

<span id="page-10-2"></span>**[RS\_PHM\_09240] [Platform Health Management](#page-7-0) shall support multiple occur-**

*Upstream requirements:* [RS\\_Main\\_00001,](#page-18-7) [RS\\_Main\\_00010,](#page-18-2) [RS\\_Main\\_00011,](#page-18-1) [RS\\_Main\\_00340](#page-18-5)

*Description:* [Platform Health Management](#page-7-0) shall support multiple occurrences of the

*Use Case:* Multiple occurrences of the same software component or [Adaptive](#page-6-6)

*Rationale:* An [Adaptive Application](#page-6-6) or component can be instantiated multiple times

11 of 24 Document ID 852: AUTOSAR\_AP\_RS\_PlatformHealthManagement

[Application](#page-6-6) launched multiple times, as separate processes or threads.

same [Supervised Entity](#page-8-0).

[Checkpoints](#page-6-9) are locations inside the code of [Supervised Entitys](#page-8-0). [Platform Health Management](#page-7-0) checks that these locations are reached in correct time and order. Therefore [Platform Health Management](#page-7-0) needs to

[RS\\_Main\\_00340,](#page-18-5) [RS\\_Main\\_00060](#page-18-6)

be informed when a [Checkpoint](#page-6-9) is reached.

[Supervision](#page-6-2) and [Logical Supervision](#page-7-2).

for the reporting of [Checkpoints](#page-6-9).

<span id="page-10-0"></span>**4.3 Functional Requirements**

**rences of the same Supervised Entity.**

–

*Status:* DRAFT

*Dependencies:* –

*Supporting Material:*

**C++ interface for the reporting of [Checkpoints](#page-6-9).**

<span id="page-10-1"></span>**4.3.1 Supervision functions**

*Status:* DRAFT

d

c

d

c

*Rationale:*

*Dependencies:*

*Supporting Material:*

<span id="page-11-0"></span>**[RS\_PHM\_09241] Health Monitoring shall support multiple instances of Check-**

*Upstream requirements:* [RS\\_Main\\_00001,](#page-18-7) [RS\\_Main\\_00010,](#page-18-2) [RS\\_Main\\_00011,](#page-18-1) [RS\\_Main\\_00340](#page-18-5)

[Checkpoint](#page-6-9) instances at runtime may be variable.

*Use Case:* Parallel/concurrent execution of the same worker threads that execute the

*Rationale:* An [Adaptive Application](#page-6-6) or component containing a [Checkpoint](#page-6-9) can be

<span id="page-11-1"></span>**[RS\_PHM\_00111] [Platform Health Management](#page-7-0) shall determine Supervision**

[Platform Health Management](#page-7-0) shall determine the Supervision status of

• [Elementary Supervision Status](#page-6-7) of Alive, Deadline and Logical

• [Global Supervision Status](#page-7-11) of whole/part of a [Function Group](#page-7-3)

[Global Supervision Status](#page-7-11) is needed by State Management to trigger recovery action. [Global Supervision Status](#page-7-11) will be an aggregation of [Elementary Supervision Status](#page-6-7) of Supervisions corresponding to

[Platform Health Management](#page-7-0) shall support multiple instances of [Checkpoints](#page-6-9) in a [Supervised Entity](#page-8-0) occurrence, where the number of

**points in a Supervised Entity occurrence.**

same code.

–

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00010](#page-18-2)

instantiated multiple times

Supervisions and Function Groups. i.e. it shall determine the following.

processes of a [Function Group](#page-7-3).

*Use Case:* Notification based on Global Supervision status to State Management.

12 of 24 Document ID 852: AUTOSAR\_AP\_RS\_PlatformHealthManagement

Supervisions

*Status:* DRAFT

d

c

d

**status**

*Description:*

*Rationale:*

*Dependencies:*

*Supporting Material:*

c

*Description:*

*Supporting Material:*

*Dependencies:* –

<span id="page-12-0"></span>**[RS\_PHM\_00112] [Platform Health Management](#page-7-0) shall provide configurable**

*Upstream requirements:* [RS\\_Main\\_00001,](#page-18-7) [RS\\_Main\\_00010,](#page-18-2) [RS\\_Main\\_00011,](#page-18-1) [RS\\_Main\\_00340](#page-18-5)

*Description:* [Platform Health Management](#page-7-0) shall provide configurable delays of error

<span id="page-12-1"></span>**[RS\_PHM\_00115] If supervision of State Management fails then Platform Health**

*Use Case:* SM is managing a safety critical [Adaptive Application](#page-6-6)s. Supervision of

13 of 24 Document ID 852: AUTOSAR\_AP\_RS\_PlatformHealthManagement

State Management is a fundamental functional cluster of the Adaptive AUTOSAR, if it fails then Platform Health Management (which controls the watchdog) shall trigger a reset which is the only reasonable safety measure

SM fails and is detected by PHM. PHM shall trigger a watchdog reset.

*Rationale:* Giving the time to the whole software to prepare properly to the upcoming

recovery actions, e.g. to the reset.

*Upstream requirements:* [RS\\_SAF\\_10006,](#page-18-8) [RS\\_SAF\\_10030,](#page-18-9) [RS\\_SAF\\_10005](#page-18-10)

**delays of error reactions.** *Status:* DRAFT

reactions.

**Management shall trigger a watchdog reset.**

*Status:* DRAFT

d

c

d

c

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* SM

*Dependencies: Use Case: Supporting Material:*

<span id="page-13-0"></span>**[RS\_PHM\_00116] If supervision of Execution Management fails then Platform**

*Use Case:* EM is managing safety critical [Adaptive Application](#page-6-6)s and supervision of

<span id="page-13-1"></span>**[RS\_PHM\_00117] Platform Health Management shall notify State Management in case an [AUTOSAR Adaptive Platform](#page-6-1) functional cluster, [Adaptive Applica](#page-6-6)[tion](#page-6-6) or service other than Execution Management and State Management fails.**

Execution Management is a fundamental functional cluster of the Adaptive AUTOSAR, if it fails then Platform Health Management (which controls the watchdog) shall trigger a reset which is the only reasonable safety measure

EM fails and is detected by PHM. PHM shall trigger a watchdog reset.

Platform Health Management shall notify State Management in case an

[Application](#page-6-6) or service other than Execution Management and State

[AUTOSAR Adaptive Platform](#page-6-1) functional cluster, [Adaptive](#page-6-6)

*Rationale:* Recovery actions are coordinated in SM, the failures shall be reported to SM

*Use Case:* PHM supervises a safety critical [Adaptive Application](#page-6-6). This application

14 of 24 Document ID 852: AUTOSAR\_AP\_RS\_PlatformHealthManagement

fails. PHM detects the issue and reports to SM.

**Health Management shall trigger a watchdog reset.**

*Upstream requirements:* [RS\\_SAF\\_10006,](#page-18-8) [RS\\_SAF\\_10030,](#page-18-9) [RS\\_SAF\\_10005](#page-18-10)

*Status:* DRAFT

d

c

d

c

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* EM

*Status:* DRAFT

*Upstream requirements:* [RS\\_SAF\\_10005,](#page-18-10) [RS\\_SAF\\_10006](#page-18-8)

Management fails.

except if SM or EM themselves fail.

<span id="page-14-0"></span>**[RS\_PHM\_00118] PHM shall only process a checkpoint reported from corre-**

*Description:* PHM shall only process a checkpoint reported from corresponding processes.

<span id="page-14-1"></span>**[RS\_PHM\_00119] A security event shall be raised if a checkpoint is reported from**

*Rationale:* A malicious software might try to enforce a false positive or a false negative by reporting checkpoints corresponding to other processes.

15 of 24 Document ID 852: AUTOSAR\_AP\_RS\_PlatformHealthManagement

*Description:* A security event shall be raised if a checkpoint is reported from a

non-corresponding process.

*Dependencies:* RS\_IAM\_00002, RS\_IAM\_00010, RS\_Ids\_00810

*Rationale:* The checkpoint can only be considered valid if it was reported from the

corresponding configured process.

**sponding processes.**

*Use Case:* – *AppliesTo:* AP

*Use Case:* – *AppliesTo:* AP

*Supporting Material:*

*Supporting Material:*

d

c

d

c

*Status:* DRAFT

*Upstream requirements:* [RS\\_SAF\\_10030](#page-18-9)

*Dependencies:* RS\_IAM\_00002, RS\_IAM\_00010

–

**a non-corresponding process.** *Status:* DRAFT

*Upstream requirements:* [RS\\_SAF\\_10030](#page-18-9)

–

<span id="page-15-0"></span>**4.3.2 Mapping of [Supervised Entitys](#page-8-0) to threads and processes**

**Mode from Function Group State(s).**

*Upstream requirements:* [RS\\_Main\\_00049,](#page-18-11) [RS\\_Main\\_00460](#page-18-12)

Function Group State(s).

*Status:* DRAFT

*Dependencies:* RS\_HM\_09253

*Status:* DRAFT

d

c

d

c

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Dependencies:*

*Supporting Material:*

<span id="page-15-2"></span>**[RS\_PHM\_00104] [Platform Health Management](#page-7-0) shall derive the Supervision**

*Description:* [Platform Health Management](#page-7-0) shall derive the Supervision Mode from

Supervision configuration based on Function Group State.

changed between the corresponding Function Group States.

<span id="page-15-1"></span>**[RS\_PHM\_00105] [Platform Health Management](#page-7-0) shall support different allo-**

*Upstream requirements:* [RS\\_Main\\_00410,](#page-18-13) [RS\\_Main\\_00460,](#page-18-12) [RS\\_Main\\_00010,](#page-18-2) [RS\\_Main\\_00030,](#page-18-3)

*Rationale:* Algorithms can be executed in one thread, multiple threads or processes. It must be possible to supervise a whole algorithm.

*Use Case:* Supervision of the global flow of algorithms distributed to multiple threads or

16 of 24 Document ID 852: AUTOSAR\_AP\_RS\_PlatformHealthManagement

[Platform Health Management](#page-7-0) shall support the following Supervision:

• A Supervision spread across several threads of the same process

**cations/distributions of a Supervision through threads and processes.**

• A Supervision belonging to one thread

[RS\\_Main\\_00490](#page-18-4)

processes.

Depending on Function Group State, the behavior of process can differ (e.g. other execution path, other timing). Hence, it should be possible to change

The program flow of a Sensor driver could differ between "Normal mode" and "Sensor Learning mode". Logical Supervision configuration will have to be

<span id="page-16-0"></span>**[RS\_PHM\_00106] [Platform Health Management](#page-7-0) shall support allocating of**

*Upstream requirements:* [RS\\_Main\\_00501,](#page-18-14) [RS\\_Main\\_00460,](#page-18-12) [RS\\_Main\\_00010,](#page-18-2) [RS\\_Main\\_00030,](#page-18-3)

supervision functionalities or for subfunctions within the same process or thread

*Description:* [Platform Health Management](#page-7-0) shall support allocating of multiple [Supervised Entitys](#page-8-0) to the same process or thread *Rationale:* It shall be possible to define separate [Supervised Entitys](#page-8-0) for different

*Use Case:* Separate [Supervised Entitys](#page-8-0) for [Alive Supervision](#page-6-5) and [Logical](#page-7-2)

<span id="page-16-1"></span>**[RS\_PHM\_00107] [Platform Health Management](#page-7-0) shall support multiple instan-**

*Upstream requirements:* [RS\\_Main\\_00460,](#page-18-12) [RS\\_Main\\_00010,](#page-18-2) [RS\\_Main\\_00030,](#page-18-3) [RS\\_Main\\_00490](#page-18-4)

• multiple instantiation of the same executable (resulting with several

Collect and validate the [Health Status](#page-7-12) reported by the instance(s) on one or multiple microcontroller(s)/cores by another instance running on a separate

[Platform Health Management](#page-7-0) shall support:

*Rationale:* The [Health Status](#page-7-12) shall be collected and passed between multiple

17 of 24 Document ID 852: AUTOSAR\_AP\_RS\_PlatformHealthManagement

processes) (...on different platforms)

controller for safety supervisions.

**multiple [Supervised Entitys](#page-8-0) to the same process or thread.**

[Supervision](#page-7-2) of the same thread.

[RS\\_Main\\_00490](#page-18-4)

*Status:* DRAFT

**tiation on different platforms.** *Status:* DRAFT

instances.

d

c

d

c

*Dependencies:*

*Supporting Material:*

*Description:*

*Dependencies:*

*Use Case:*

*Supporting Material:*

<span id="page-17-0"></span>**4.3.3 Daisy chaining**

*Status:* DRAFT

*Upstream requirements:* [RS\\_HM\\_09249](#page-18-15)

executed.

**level**

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

d

<span id="page-17-1"></span>**4.4 Non-Functional Requirements (Qualities)**

<span id="page-17-2"></span>**[RS\_PHM\_00114] [Platform Health Management](#page-7-0) at highest safety integrity**

*Description:* [Platform Health Management](#page-7-0) shall be implemented at least according the

18 of 24 Document ID 852: AUTOSAR\_AP\_RS\_PlatformHealthManagement

shall be implemented with an ASIL C.

highest safety integrity level from any process that is supported on the platform.

[Platform Health Management](#page-7-0) is responsible for ensuring part of the safe execution of safety relevant processes/applications, it should at least be developed with the highest ASIL as the process/application that is being

An ASIL C, B and QM application is running on the [AUTOSAR Adaptive](#page-6-1) [Platform](#page-6-1). PHM shall supervise the ASIL C and B application, therefore PHM

The following table references the features specified in [\[3\]](#page-20-3) and links to the fulfillments

[\[RS\\_PHM\\_00114\]](#page-17-2)

[\[RS\\_PHM\\_09241\]](#page-11-0)

[\[RS\\_PHM\\_00104\]](#page-15-2)

[\[RS\\_PHM\\_00101\]](#page-10-3)

[\[RS\\_PHM\\_00105\]](#page-15-1)

[\[RS\\_PHM\\_00106\]](#page-16-0)

[\[RS\\_PHM\\_00117\]](#page-13-1)

[\[RS\\_PHM\\_00117\]](#page-13-1)

[\[RS\\_PHM\\_00106\]](#page-16-0) [\[RS\\_PHM\\_00107\]](#page-16-1) [\[RS\\_PHM\\_00111\]](#page-11-1) [\[RS\\_PHM\\_00112\]](#page-12-0) [\[RS\\_PHM\\_09240\]](#page-10-2) [\[RS\\_PHM\\_09241\]](#page-11-0)

[\[RS\\_PHM\\_09240\]](#page-10-2) [\[RS\\_PHM\\_09241\]](#page-11-0)

[\[RS\\_PHM\\_00106\]](#page-16-0) [\[RS\\_PHM\\_00107\]](#page-16-1)

[\[RS\\_PHM\\_00101\]](#page-10-3) [\[RS\\_PHM\\_00112\]](#page-12-0) [\[RS\\_PHM\\_09240\]](#page-10-2) [\[RS\\_PHM\\_09241\]](#page-11-0)

[\[RS\\_PHM\\_00104\]](#page-15-2) [\[RS\\_PHM\\_00105\]](#page-15-1) [\[RS\\_PHM\\_00106\]](#page-16-0) [\[RS\\_PHM\\_00107\]](#page-16-1)

[\[RS\\_PHM\\_00101\]](#page-10-3) [\[RS\\_PHM\\_00105\]](#page-15-1) [\[RS\\_PHM\\_00106\]](#page-16-0) [\[RS\\_PHM\\_00107\]](#page-16-1)

[\[RS\\_PHM\\_00115\]](#page-12-1) [\[RS\\_PHM\\_00116\]](#page-13-0)

[\[RS\\_PHM\\_00115\]](#page-12-1) [\[RS\\_PHM\\_00116\]](#page-13-0)

[\[RS\\_PHM\\_00115\]](#page-12-1) [\[RS\\_PHM\\_00116\]](#page-13-0) [\[RS\\_PHM\\_00118\]](#page-14-0) [\[RS\\_PHM\\_00119\]](#page-14-1)

<span id="page-18-0"></span>**5 Requirements Tracing**

<span id="page-18-15"></span>**[RS\_HM\_09249]** Health Monitoring shall support

<span id="page-18-11"></span>**[RS\_Main\_00049]** AUTOSAR shall provide an Execution

analysis

<span id="page-18-12"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods

<span id="page-18-14"></span>**[RS\_Main\_00501]** AUTOSAR shall support redundancy concepts

<span id="page-18-10"></span>**[RS\_SAF\_10005]** AUTOSAR shall provide mechanisms

<span id="page-18-8"></span>**[RS\_SAF\_10006]** AUTOSAR shall provide mechanisms

cycle.

<span id="page-18-9"></span>**[RS\_SAF\_10030]** AUTOSAR shall provide mechanisms

and services.

<span id="page-18-4"></span>**[RS\_Main\_00490]** AUTOSAR processes shall be

<span id="page-18-6"></span>**[RS\_Main\_00060]** Standardized Application

<span id="page-18-13"></span>**[RS\_Main\_00410]** AUTOSAR shall provide

<span id="page-18-5"></span>**[RS\_Main\_00340]** AUTOSAR shall support the

applications

**Requirement Description Satisfied by**

building safety-related systems.

Management for running multiple

Communication Interface

continuous timing requirement

specifications for routines commonly used by Application Software to support sharing and optimization

to organize mode management on Application, ECU and System level

compliant to ISO26262

to support safe shutdown and termination of applications, software components, basic software modules

to support safe transition of states in a basic software module, software component, application or service life

to support safe program execution.

**Table 5.1: Requirements Tracing**

19 of 24 Document ID 852: AUTOSAR\_AP\_RS\_PlatformHealthManagement

<span id="page-18-7"></span>**[RS\_Main\_00001]** Real-Time System Software Platform [\[RS\\_PHM\\_00112\]](#page-12-0) [\[RS\\_PHM\\_09240\]](#page-10-2)

<span id="page-18-2"></span>**[RS\_Main\_00010]** Safety Mechanisms [\[RS\\_PHM\\_00101\]](#page-10-3) [\[RS\\_PHM\\_00105\]](#page-15-1)

<span id="page-18-1"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_PHM\\_00101\]](#page-10-3) [\[RS\\_PHM\\_00112\]](#page-12-0)

<span id="page-18-3"></span>**[RS\_Main\_00030]** Safety Related Process Support [\[RS\\_PHM\\_00101\]](#page-10-3) [\[RS\\_PHM\\_00105\]](#page-15-1)

of these.

*Upstream requirements:* RS\_Main\_00002, RS\_Main\_00012, RS\_Main\_00026, RS\_Main\_00050,

dThese requirements are not applicable as they are not within the scope of this re-

20 of 24 Document ID 852: AUTOSAR\_AP\_RS\_PlatformHealthManagement

RS\_Main\_00080, RS\_Main\_00106, RS\_Main\_00150, RS\_Main\_00170, RS\_Main\_00180, RS\_Main\_00230, RS\_Main\_00250, RS\_Main\_00260, RS\_Main\_00261, RS\_Main\_00270, RS\_Main\_00280, RS\_Main\_00300, RS\_Main\_00301, RS\_Main\_00310, RS\_Main\_00320, RS\_Main\_00350, RS\_Main\_00360, RS\_Main\_00420, RS\_Main\_00440, RS\_Main\_00445, RS\_Main\_00491, RS\_Main\_00500, RS\_Main\_00503, RS\_Main\_00507, RS\_Main\_00510, RS\_Main\_00512, RS\_Main\_00514, RS\_Main\_00650, RS\_Main\_00653, RS\_Main\_01001, RS\_Main\_01002, RS\_Main\_01003, RS\_Main\_01004, RS\_Main\_01005, RS\_Main\_01007, RS\_Main\_01008,

<span id="page-19-0"></span>**5.1 Not applicable requirements**

RS\_Main\_01025

*Status:* DRAFT

**[RS\_PHM\_NA]**

lease.c

<span id="page-20-0"></span>**6 References**

<span id="page-20-2"></span>[2] Glossary

Platform

<span id="page-20-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_RS\_Safety

<span id="page-20-5"></span>[5] Explanation of Safety Overview

<span id="page-20-3"></span>[3] Requirements on Health Monitoring

AUTOSAR\_FO\_RS\_HealthMonitoring

AUTOSAR\_FO\_EXP\_SafetyOverview

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-20-4"></span>[4] Safety Requirements for AUTOSAR Adaptive Platform and AUTOSAR Classic

21 of 24 Document ID 852: AUTOSAR\_AP\_RS\_PlatformHealthManagement

<span id="page-21-0"></span>**A Change History of AUTOSAR traceable items**

items do not appear as hyperlinks in the document.

**AUTOSAR Release R22-11**

platform.

shall trigger a watchdog reset.

Management shall trigger a watchdog reset.

interface for the reporting of [Checkpoints](#page-6-9). [RS\_PHM\_00102] [Platform Health Management](#page-7-0) shall provide a standardized C++ interface for the reporting of Health Channel. [\[RS\\_PHM\\_00111\]](#page-11-1) [Platform Health Management](#page-7-0) shall determine Supervision status

**Table A.2: Changed Requirements in R22-11**

22 of 24 Document ID 852: AUTOSAR\_AP\_RS\_PlatformHealthManagement

Supervised Entity occurrence.

<span id="page-21-2"></span>**A.1.1 Added Requirements in R22-11**

<span id="page-21-3"></span>**A.1.2 Changed Requirements in R22-11**

<span id="page-21-4"></span>**A.1.3 Deleted Requirements in R22-11**

**Number Heading**

**Number Heading**

[\[RS\\_PHM\\_00114\]](#page-17-2)

[\[RS\\_PHM\\_00115\]](#page-12-1)

[\[RS\\_PHM\\_00116\]](#page-13-0)

[\[RS\\_PHM\\_00117\]](#page-13-1)

[\[RS\\_PHM\\_00101\]](#page-10-3)

[\[RS\\_PHM\\_09241\]](#page-11-0)

none

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These constraints and specification

<span id="page-21-1"></span>**A.1 Traceable item history of this document according to**

Platform Health Management shall be implemented at least according the highest safety integrity level from any process that is supported on the

If supervision of State Management fails then Platform Health Management

If supervision of Execution Management fails then Platform Health

than Execution Management and State Management fails.

**Table A.1: Added Requirements in R22-11**

Platform Health Management shall notify State Management in case an AUTOSAR Adaptive Platform functional cluster, application or service other

[Platform Health Management](#page-7-0) shall provide a standardized C++

Health Monitoring shall support multiple instances of Checkpoints in a

<span id="page-22-0"></span>**A.2 Traceable item history of this document according to**

**Table A.3: Added Requirements in R23-11**

[Platform Health Management](#page-7-0) shall support different

**Table A.4: Changed Requirements in R23-11**

[RS\_PHM\_00103] [Platform Health Management](#page-7-0) functionality shall be available within the

**Table A.5: Deleted Requirements in R23-11**

<span id="page-22-4"></span>**A.3 Traceable item history of this document according to**

23 of 24 Document ID 852: AUTOSAR\_AP\_RS\_PlatformHealthManagement

same process and as a separate one.

allocations/distributions of a Supervision through threads and processes.

PHM shall only process a checkpoint reported from corresponding

A security event shall be raised if a checkpoint is reported from a

**AUTOSAR Release R23-11**

processes.

non-corresponding process.

<span id="page-22-1"></span>**A.2.1 Added Requirements in R23-11**

<span id="page-22-2"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-22-3"></span>**A.2.3 Deleted Requirements in R23-11**

**AUTOSAR Release R24-11**

<span id="page-22-5"></span>**A.3.1 Added Requirements in R24-11**

**Number Heading**

**Number Heading**

**Number Heading**

[\[RS\\_PHM\\_00118\]](#page-14-0)

[\[RS\\_PHM\\_00119\]](#page-14-1)

[\[RS\\_PHM\\_00105\]](#page-15-1)

none

[Platform Health Management](#page-7-0) shall support multiple instantiation on

[Platform Health Management](#page-7-0) shall provide a standardized interface between [Platform Health Management](#page-7-0) components used in a daisy

**Table A.6: Changed Requirements in R24-11**

[RS\_PHM\_00001] The [Platform Health Management](#page-7-0) shall provide a standardized header

[RS\_PHM\_00003] The [Platform Health Management](#page-7-0) shall define how language specific data types are derived from modeled data types.

[RS\_PHM\_00002] The service header files shall define the namespace for the respective

[RS\_PHM\_00102] [Platform Health Management](#page-7-0) shall provide a standardized C++ interface for the reporting of Health Channel.

[RS\_PHM\_00109] [Platform Health Management](#page-7-0) shall provide the [Daisy chaining](#page-6-10)

[RS\_PHM\_09255] [Platform Health Management](#page-7-0) shall provide an interface to receive

[RS\_PHM\_09257] [Platform Health Management](#page-7-0) shall provide an interface to Supervised

**Table A.7: Deleted Requirements in R24-11**

24 of 24 Document ID 852: AUTOSAR\_AP\_RS\_PlatformHealthManagement

file structure for each service.

interface over [ara::com](#page-6-11).

Health Channel supervision status

Entities to report their health status.

<span id="page-23-0"></span>**A.3.2 Changed Requirements in R24-11**

<span id="page-23-1"></span>**A.3.3 Deleted Requirements in R24-11**

service.

chain.

different platforms.

**Number Heading**

**Number Heading**

[\[RS\\_PHM\\_00107\]](#page-16-1)

[RS\_PHM\_00108]