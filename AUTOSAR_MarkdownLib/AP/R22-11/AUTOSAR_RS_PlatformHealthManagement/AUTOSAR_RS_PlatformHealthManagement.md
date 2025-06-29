• Added RS\_PHM\_00114,

and RS\_PHM\_00117

• Cleanup of requirement trace

• Added RS\_PHM\_09255,

• Removed RS\_PHM\_00110 • Cleanup of requirement trace

• Added RS\_PHM\_00111 and RS\_PHM\_00112 for Mode Dependent Configuration

Mode in RS\_PHM\_00104

• No content changes

Final to published

• removed references to RS\_Main\_00330

Supervision)

as obsolete

RS\_PHM\_00115, RS\_PHM\_00116

• Modified RS\_PHM\_00111 (Replaced Local Supervision with Elementary

RS\_PHM\_09257, RS\_PHM\_09240, RS\_PHM\_09241 (moved from FO)

• Marked Health Channel related items

• Modified description of Supervision

• Changed Document Status from

**Document Title** Requirements on Platform Health Management

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

1 of 24 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

**Document Identification No** 852

• minor corrections / clarifications /

editorial changes

• Initial release

2 of 24 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

2018-10-31 18-10

2018-03-29 18-03

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 24 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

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

[5 Requirements Tracing](#page-19-0) 20

[6 References](#page-23-0) 24

4 of 24 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

[5.1 Not applicable requirements](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . 23

[4.1 Functional Overview](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Constraints and assumptions](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.1 Limitations](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.2 Applicability to car domains](#page-9-4) . . . . . . . . . . . . . . . . . . . 10 [4.3 Functional Requirements](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.3.1 Supervision functions](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . 11 4.3.2 Mapping of Supervised Entity[s to threads and processes](#page-14-0) 15 [4.3.3 Daisy chaining](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.4 Non-Functional Requirements \(Qualities\)](#page-17-0) . . . . . . . . . . . . . . . . . 18

**Contents**

This document specifies requirements on [Platform Health Management](#page-7-0). [Plat](#page-7-0)[form Health Management](#page-7-0) implements the Platform Health Monitoring on the

5 of 24 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

<span id="page-4-0"></span>**1 Scope of Document**

AUTOSAR Adaptive Platform.

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-23-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-23-1), chapter Support

6 of 24 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

<span id="page-5-0"></span>**2 Conventions to be used**

Traceability.

for Traceability.

<span id="page-6-0"></span>**3 Acronyms and abbreviations**

**Abbreviation: Description:**

SE Supervised Entity

**Acronym: Description:**

PHM Platform Health Management

<span id="page-6-6"></span>Application see [\[2\]](#page-23-2) AUTOSAR Glossary

<span id="page-6-1"></span>AUTOSAR Adaptive Platform see [\[2\]](#page-23-2) AUTOSAR Glossary

<span id="page-6-8"></span>Executable see [\[2\]](#page-23-2) AUTOSAR Glossary

tion.

glossary].

The glossary below includes acronyms and abbreviations relevant to the specification or implementation of [Health Monitoring](#page-7-1) that are not included in the [\[2,](#page-23-2) AUTOSAR

<span id="page-6-5"></span>Alive Supervision Mechanism to check the timing constraints of cyclic [Supervised](#page-8-0)

<span id="page-6-12"></span>ara::com Communication middleware for the [AUTOSAR Adaptive](#page-6-1)

<span id="page-6-10"></span>Checkpoint A point in the control flow of a [Supervised Entity](#page-8-0) where the

<span id="page-6-4"></span>Deadline End Checkpoint A Checkpoint for which [Deadline Supervision](#page-6-2) is configured

<span id="page-6-3"></span>Deadline Start Checkpoint A Checkpoint for which [Deadline Supervision](#page-6-2) is configured

<span id="page-6-2"></span>Deadline Supervision Mechanism to check that the timing constraints for execution of

<span id="page-6-7"></span>Elementary Supervision Status Status that represents the current state of an [Alive Supervi-](#page-6-5)

<span id="page-6-9"></span>Execution Management The element of the Adaptive Platform responsible for the ordered

7 of 24 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

ured min and max limits.

activity is reported.

<span id="page-6-11"></span>Daisy chaining Chaining multiple instances of [Health Monitoring](#page-7-1)

[Platform](#page-6-1)

chained.

[Entityes](#page-8-0) to be within the configured min and max limits.

and which is a ending point for a particular Transition. It is possible that a Checkpoint is both a Deadline Start Checkpoint and Deadline End Checkpoint - if [Deadline Supervision](#page-6-2) is

the transition from a [Deadline Start Checkpoint](#page-6-3) to a corresponding [Deadline End Checkpoint](#page-6-4) are within the config-

[sion](#page-6-5), [Deadline Supervision](#page-6-2) or [Logical Supervision](#page-7-2), based on the evaluation (correct/incorrect) of the supervision.

startup and shutdown of the Adaptive Platform and the Applica-

and which is a starting point for a particular Transition.

CM AUTOSAR Adaptive Communication Management DM AUTOSAR Adaptive Diagnostic Management

need to be controlled consistently. Depending on the state of the [Function Group](#page-7-3), [Processes](#page-7-4) are started or terminated.

rent status of a set of (functionally coherent) user-level [Appli](#page-6-6)[cations](#page-6-6). The set of [Function Groups](#page-7-3) and their [Function](#page-7-5) [Group States](#page-7-5) is machine specific and are deployed as part of

[tus](#page-6-7) of a set of supervisions within a [Function Group](#page-7-3).

(sub)system. This might be the Global Supervision Status of an application, the result any test routine or the status reported by a (sub)system (e.g. voltage monitoring, OS kernel, ECU status,

the Global Supervision Status of an application, a Voltage State, an application state, the result of a RAM monitoring algorithm).

ware (Supervised Entity or set of Supervised Entities) is executed in the sequence defined by the programmer (by the developed

current status of the machine. It defines a set of active [Ap](#page-6-6)[plications](#page-6-6) for any certain situation. The set of [Machine](#page-7-9) [States](#page-7-9) is machine specific and it will be deployed in the [Ma](#page-7-6)[chine Manifest](#page-7-6). [Machine States](#page-7-9) are mainly used to control machine lifecycle (startup/shut-down/restart) and platform-

<span id="page-7-3"></span>Function Group A [Function Group](#page-7-3) is a set of coherent [Processes](#page-7-4), which

<span id="page-7-5"></span>Function Group State The element of [State Management](#page-8-1) that characterizes the cur-

the [Machine Manifest](#page-7-6).

<span id="page-7-11"></span>Global Supervision Status Status that summarizes the [Elementary Supervision Sta-](#page-6-7)

<span id="page-7-10"></span>Health Channel Channel providing information about the health status of a

<span id="page-7-1"></span>Health Monitoring Supervision of the software behaviour for correct timing and se-

<span id="page-7-12"></span>Health Status A set of states that are relevant to the supervised software (e.g.

<span id="page-7-2"></span>Logical Supervision Kind of online supervision of software that checks if the soft-

<span id="page-7-9"></span>Machine State The element of the [State Management](#page-8-1) which characterize the

<span id="page-7-4"></span>Process A process is a loaded instance of an [Executable](#page-6-8) to be executed

8 of 24 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

level processes.

<span id="page-7-0"></span>Platform Health Management [Health Monitoring](#page-7-1) for the Adaptive Platform

on a [Machine](#page-7-8).

Functional Cluster see [\[2\]](#page-23-2) AUTOSAR Glossary

...).

quence.

code).

<span id="page-7-6"></span>Machine Manifest [Manifest](#page-7-7) file to configure a [Machine](#page-7-8).

<span id="page-7-8"></span>Machine see [\[2\]](#page-23-2) AUTOSAR Glossary

<span id="page-7-7"></span>Manifest see [\[2\]](#page-23-2) AUTOSAR Glossary

of operation for [AUTOSAR Adaptive Platform](#page-6-1). It allows flexible definition of functions which are active on the platform at any

in the supervision. A Supervised Entity denotes a collection of Checkpoints within the corresponding software component type. A software component type can include zero, one or more Supervised Entities. A Supervised Entity may be instantiated multiple times, in which case each instance is independently supervised. Remark: Safety critical applications and services are considered to be supervised entities, and therefore are expected to be treated as supervised entities within the AUTOSAR Methodology

tity instances are to be monitored with a specific set of configuration parameters. Supervision parameters differ from one mode to other as the behavior (timing or sequence) of Supervised entity changes from one mode to other. Modes are mutually exclusive.

<span id="page-8-1"></span>State Management The element of the [Execution Management](#page-6-9) defining modes

<span id="page-8-0"></span>Supervised Entity A whole or part of a software component type which is included

and Architectural Design.

Supervision Mode State of a machine or Function Group in which Supervised En-

**Table 3.1: Acronyms**

9 of 24 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

A mode can be "Normal", "Degradation".

given time.

<span id="page-9-0"></span>**4 Requirements Specification**

[Monitoring](#page-7-1) on Adaptive Platform. This includes:

<span id="page-9-2"></span>**4.2 Constraints and assumptions**

<span id="page-9-4"></span>**4.2.2 Applicability to car domains**

See RS Health Monitoring [\[3\]](#page-23-3) for the overview of the functionality.

[Health Management](#page-7-0).

<span id="page-9-1"></span>**4.1 Functional Overview**

• Standardized interfaces

Adaptive Platform.

<span id="page-9-3"></span>**4.2.1 Limitations**

No known limitation.

No restriction.

This chapter describes all requirements driving the work to define the [Platform](#page-7-0)

This document specifies the requirements regarding the realization of the [Health](#page-7-1)

• Mapping of abstract functionalities/concepts defined in Foundation to entities in

EM, PHM and SM are the main safety relevant functional clusters of the AUTOSAR Adaptive Platform. Consequently, their development may require certain processes to be followed - as recommended in ISO26262, for instance [RS\_SAF\_21101] [\[4\]](#page-23-4). A safety argumentation for the AUTOSAR Adaptive Platform, describing functional safety measures and use-cases is provided through Explanation of Safety Overview [\[5\]](#page-23-5).

10 of 24 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

<span id="page-10-2"></span>**[RS\_PHM\_00101]**{DRAFT} **[Platform Health Management](#page-7-0) shall provide a stan-**

*Description:* [Platform Health Management](#page-7-0) shall provide a standardized C++ interface

*Use Case:* Reporting of reached code locations for [Alive Supervision](#page-6-5), [Deadline](#page-6-2)

c*[\(RS\\_Main\\_00011,](#page-19-1) [RS\\_Main\\_00010,](#page-19-2) [RS\\_Main\\_00030,](#page-19-3) [RS\\_Main\\_00490,](#page-21-0) [RS\\_Main\\_-](#page-20-0)*

<span id="page-10-3"></span>**[RS\_PHM\_00102]**{OBSOLETE} **[Platform Health Management](#page-7-0) shall provide a**

*Description:* [Platform Health Management](#page-7-0) shall provide a standardized C++ interface

*Use Case:* Reporting of [Global Supervision Status](#page-7-11), results of test routines or

<span id="page-10-4"></span>**[RS\_PHM\_00103]**{DRAFT}**[Platform Health Management](#page-7-0) functionality shall be**

5

11 of 24 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

c*[\(RS\\_Main\\_00011,](#page-19-1) [RS\\_Main\\_00010,](#page-19-2) [RS\\_Main\\_00030,](#page-19-3) [RS\\_Main\\_00490\)](#page-21-0)*

**available within the same process and as a separate one.** d

*Rationale:* Provide optimized functionallity for process local usage

process, as:

A [Health Channel](#page-7-10) is a channel for passing external supervision results (e.g. from RAM test, voltage monitoring, ...) to [Platform Health Management](#page-7-0). Therefore [Platform Health Management](#page-7-0) needs to be informed the status

status of (sub)systems (e.g. voltage monitoring, OS kernel, ECU status).

PHM functionality shall be able to be available, with respect to the monitored

• library component executed in the context of the monitored process

• a separate process in the same OS or in the same machine

[Checkpoints](#page-6-10) are locations inside the code of [Supervised Entitys](#page-8-0). [Platform Health Management](#page-7-0) checks that these locations are reached in correct time and order. Therefore [Platform Health Management](#page-7-0) needs to

**dardized C++ interface for the reporting of [Checkpoints](#page-6-10).** d

for the reporting of [Checkpoints](#page-6-10).

be informed when a [Checkpoint](#page-6-10) is reached.

[Supervision](#page-6-2) and [Logical Supervision](#page-7-2).

**standardized C++ interface for the reporting of [Health Channel](#page-7-10).** d

for the reporting of [Health Channel](#page-7-10).

of [Health Channels](#page-7-10).

<span id="page-10-0"></span>**4.3 Functional Requirements**

<span id="page-10-1"></span>**4.3.1 Supervision functions**

*Rationale:*

*Dependencies:*

*Supporting Material:*

*[00340\)](#page-20-0)*

*Rationale:*

*Dependencies:*

*Supporting Material:*

*Description:*

4

<span id="page-11-0"></span>**[RS\_PHM\_09255]**{OBSOLETE} **[Platform Health Management](#page-7-0) shall provide an**

do not cross the boundaries of the OS/VM.

c*[\(RS\\_Main\\_00410,](#page-20-1) [RS\\_Main\\_00010,](#page-19-2) [RS\\_Main\\_00030,](#page-19-3) [RS\\_Main\\_00490\)](#page-21-0)*

*Description:* [Platform Health Management](#page-7-0) shall check if the health indicators

sending it to the [Platform Health Management](#page-7-0)

<span id="page-11-1"></span>**[RS\_PHM\_09257]**{OBSOLETE} **[Platform Health Management](#page-7-0) shall provide an**

*Description:* [Platform Health Management](#page-7-0) shall provide an interface to [Supervised](#page-8-0)

[Supervised Entitys](#page-8-0) and take the appropriate actions.

12 of 24 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

*Rationale:* Health Status information can provide useful information on the correct

*Use Case:* [Platform Health Management](#page-7-0) can verify the Health Status of the

c*[\(RS\\_Main\\_00001,](#page-19-4) [RS\\_Main\\_00010,](#page-19-2) [RS\\_Main\\_00011,](#page-19-1) [RS\\_Main\\_00340\)](#page-20-0)*

*Rationale:* To detect errors like: over-temperature, high bus load, low memory.

c*[\(RS\\_Main\\_00001,](#page-19-4) [RS\\_Main\\_00010,](#page-19-2) [RS\\_Main\\_00011,](#page-19-1) [RS\\_Main\\_00340\)](#page-20-0)*

**interface to Supervised Entities to report their health status.** d

[Entitys](#page-8-0) to report their health.

behavior of the system

**interface to receive Health Channel supervision status** d

Local monitoring is necessary within the same process for efficiency reasons. Monitoring is also needed in another process for achieving independence. This means the reporting of checkpoints or reporting of health channel status

registered by the supervised software indicates a healthy or unhealthy state.

driver/software supervising the parameters such as temperature and memory, translate the numeric values to qualitative values (e.g. low or high), before

[Platform Health Management](#page-7-0) relies on the assumption that the

*Dependencies:*

*Use Case:*

*Supporting Material:*

*Dependencies:*

*Supporting Material:*

*Use Case:* –

*Dependencies:* –

*Supporting Material:*

–

–

<span id="page-12-0"></span>**[RS\_PHM\_09240]**{DRAFT} **[Platform Health Management](#page-7-0) shall support multi-**

*Description:* [Platform Health Management](#page-7-0) shall support multiple occurrences of the

*Use Case:* Multiple occurrences of the same software component or application launched

<span id="page-12-1"></span>**[RS\_PHM\_09241]**{DRAFT} **Health Monitoring shall support multiple instances of**

[Checkpoint](#page-6-10) instances at runtime may be variable.

*Rationale:* An application or component containing a [Checkpoint](#page-6-10) can be instantiated

*Use Case:* Parallel/concurrent execution of the same worker threads that execute the

<span id="page-12-2"></span>**[RS\_PHM\_00111]**{DRAFT} **[Platform Health Management](#page-7-0) shall determine Su-**

[Platform Health Management](#page-7-0) shall determine the Supervision status of

• [Elementary Supervision Status](#page-6-7) of Alive, Deadline and Logical

• [Global Supervision Status](#page-7-11) of whole/part of a [Function Group](#page-7-3)

[Global Supervision Status](#page-7-11) is needed by State Management to trigger recovery action. [Global Supervision Status](#page-7-11) will be an aggregation of [Elementary Supervision Status](#page-6-7) of Supervisions corresponding to

c*[\(RS\\_Main\\_00001,](#page-19-4) [RS\\_Main\\_00010,](#page-19-2) [RS\\_Main\\_00011,](#page-19-1) [RS\\_Main\\_00340\)](#page-20-0)*

Supervisions and Function Groups. i.e. it shall determine the following.

processes of a [Function Group](#page-7-3).

*Use Case:* Notification based on Global Supervision status to State Management.

5

13 of 24 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

Supervisions

[Platform Health Management](#page-7-0) shall support multiple instances of [Checkpoints](#page-6-10) in a [Supervised Entity](#page-8-0) occurrence, where the number of

multiple times, as separate processes or threads.

c*[\(RS\\_Main\\_00001,](#page-19-4) [RS\\_Main\\_00010,](#page-19-2) [RS\\_Main\\_00011,](#page-19-1) [RS\\_Main\\_00340\)](#page-20-0)*

**ple occurrences of the same Supervised Entity.** d

**Checkpoints in a Supervised Entity occurrence.** d

multiple times

same code.

–

*Dependencies:* –

–

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

**pervision status** d

*Description:*

*Rationale:*

*Dependencies:*

same [Supervised Entity](#page-8-0).

*Rationale:* An application or component can be instantiated multiple times

4

<span id="page-13-0"></span>**[RS\_PHM\_00112]**{DRAFT} **[Platform Health Management](#page-7-0) shall provide config-**

*Description:* [Platform Health Management](#page-7-0) shall provide configurable delays of error

<span id="page-13-1"></span>**[RS\_PHM\_00115]**{DRAFT} **If supervision of State Management fails then Platform**

*Use Case:* SM is managing a safety critical application. Supervision of SM fails and is detected by PHM. PHM shall trigger a watchdog reset.

<span id="page-13-2"></span>**[RS\_PHM\_00116]**{DRAFT} **If supervision of Execution Management fails then**

*Use Case:* EM is managing safety critical applications and supervision of EM fails and is detected by PHM. PHM shall trigger a watchdog reset.

14 of 24 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

Execution Management is a fundamental functional cluster of the Adaptive AUTOSAR, if it fails then Platform Health Management (which controls the watchdog) shall trigger a reset which is the only reasonable safety measure

State Management is a fundamental functional cluster of the Adaptive AUTOSAR, if it fails then Platform Health Management (which controls the watchdog) shall trigger a reset which is the only reasonable safety measure

*Rationale:* Giving the time to the whole software to prepare properly to the upcoming

c*[\(RS\\_Main\\_00001,](#page-19-4) [RS\\_Main\\_00010,](#page-19-2) [RS\\_Main\\_00011,](#page-19-1) [RS\\_Main\\_00340\)](#page-20-0)*

recovery actions, e.g. to the reset.

**Health Management shall trigger a watchdog reset.** d

c*[\(RS\\_SAF\\_10006,](#page-21-1) [RS\\_SAF\\_10030,](#page-21-2) [RS\\_SAF\\_10005\)](#page-21-3)*

c*[\(RS\\_SAF\\_10006,](#page-21-1) [RS\\_SAF\\_10030,](#page-21-2) [RS\\_SAF\\_10005\)](#page-21-3)*

**Platform Health Management shall trigger a watchdog reset.** d

*Supporting Material:*

c*[\(RS\\_Main\\_00010\)](#page-19-2)*

*Dependencies: Use Case: Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* EM

*Dependencies:* SM

**urable delays of error reactions.** d

reactions.

<span id="page-14-3"></span>**[RS\_PHM\_00117]**{DRAFT} **Platform Health Management shall notify State Management in case an AUTOSAR Adaptive Platform functional cluster, application or service other than Execution Management and State Management fails.** d

than Execution Management and State Management fails. *Rationale:* Recovery actions are coordinated in SM, the failures shall be reported to SM

*Use Case:* PHM supervises a safety critical application. This application fails. PHM

except if SM or EM themselves fail.

detects the issue and reports to SM.

<span id="page-14-0"></span>**4.3.2 Mapping of [Supervised Entitys](#page-8-0) to threads and processes**

<span id="page-14-2"></span>**[RS\_PHM\_00104]**{DRAFT} **[Platform Health Management](#page-7-0) shall derive the Su-**

Depending on Function Group State, the behavior of process can differ (e.g. other execution path, other timing). Hence, it should be possible to change

The program flow of a Sensor driver could differ between "Normal mode" and "Sensor Learning mode". Logical Supervision configuration will have to be

[Platform Health Management](#page-7-0) shall support the following Supervised

• A [Supervised Entity](#page-8-0) spread across several threads of the same

*Description:* [Platform Health Management](#page-7-0) shall derive the Supervision Mode from

Supervision configuration based on Function Group State.

changed between the corresponding Function Group States.

<span id="page-14-1"></span>**[RS\_PHM\_00105]**{DRAFT} **[Platform Health Management](#page-7-0) shall support different allocations/distributions of a [Supervised Entity](#page-8-0) through threads and pro-**

• A [Supervised Entity](#page-8-0) belonging to one thread

5

15 of 24 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

Platform Health Management shall notify State Management in case an AUTOSAR Adaptive Platform functional cluster, application or service other

*Description:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

**cesses.** d

*Description:*

*Dependencies:* –

c*[\(RS\\_SAF\\_10005,](#page-21-3) [RS\\_SAF\\_10006\)](#page-21-1)*

*Dependencies:* RS\_HM\_09253

c*[\(RS\\_Main\\_00049,](#page-19-5) [RS\\_Main\\_00460\)](#page-21-4)*

Entities:

process

**pervision Mode from Function Group State(s).** d

Function Group State(s).

4

*Rationale:* Algorithms can be executed in one thread, multiple threads or processes. It must be possible to supervise a whole algorithm.

*Use Case:* Supervision of the global flow of algorithms distributed to multiple threads or

c*[\(RS\\_Main\\_00410,](#page-20-1) [RS\\_Main\\_00460,](#page-21-4) [RS\\_Main\\_00010,](#page-19-2) [RS\\_Main\\_00030,](#page-19-3) [RS\\_Main\\_-](#page-21-0)*

<span id="page-15-0"></span>**[RS\_PHM\_00106]**{DRAFT} **[Platform Health Management](#page-7-0) shall support allo-**

supervision functionalities or for subfunctions within the same process or thread

• multiple instantiation of the same executable (resulting with several

• multiple instantiation of threads (performing the same action) in an

• services/servers that can be concurrently invoked by different clients.

Collect and validate the [Health Status](#page-7-12) reported by the instance(s) on one or multiple microcontroller(s)/cores by another instance running on a separate

• static and dynamic libraries executed in different context

**cating of multiple [Supervised Entitys](#page-8-0) to the same process or thread.** d

*Description:* [Platform Health Management](#page-7-0) shall support allocating of multiple [Supervised Entitys](#page-8-0) to the same process or thread *Rationale:* It shall be possible to define separate [Supervised Entitys](#page-8-0) for different

*Use Case:* Separate [Supervised Entitys](#page-8-0) for [Alive Supervision](#page-6-5) and [Logical](#page-7-2)

c*[\(RS\\_Main\\_00501,](#page-21-5) [RS\\_Main\\_00460,](#page-21-4) [RS\\_Main\\_00010,](#page-19-2) [RS\\_Main\\_00030,](#page-19-3) [RS\\_Main\\_-](#page-21-0)*

<span id="page-15-1"></span>**[RS\_PHM\_00107]**{DRAFT} **[Platform Health Management](#page-7-0) shall support multi-**

[Platform Health Management](#page-7-0) shall support:

*Rationale:* The [Health Status](#page-7-12) shall be collected and passed between multiple

c*[\(RS\\_Main\\_00460,](#page-21-4) [RS\\_Main\\_00010,](#page-19-2) [RS\\_Main\\_00030,](#page-19-3) [RS\\_Main\\_00490\)](#page-21-0)*

16 of 24 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

[Supervision](#page-7-2) of the same thread.

processes)

executable

instances by daisy chaining.

controller for safety supervisions.

*Dependencies:*

*Dependencies:*

**ple instantiation.** d

*Description:*

*Dependencies:*

*Use Case:*

*Supporting Material:*

*Supporting Material:*

*[00490\)](#page-21-0)*

*Supporting Material:*

*[00490\)](#page-21-0)*

processes.

<span id="page-16-1"></span>**[RS\_PHM\_00108]**{DRAFT} **[Platform Health Management](#page-7-0) shall provide a standardized interface between [Platform Health Management](#page-7-0) components used**

*Rationale:* Provide the possibility to use the output of one PHM instance as input to

c*[\(RS\\_Main\\_00511,](#page-21-6) [RS\\_Main\\_00190,](#page-20-2) [RS\\_Main\\_00010,](#page-19-2) [RS\\_Main\\_00030,](#page-19-3) [RS\\_Main\\_-](#page-21-0)*

<span id="page-16-2"></span>**[RS\_PHM\_00109]**{DRAFT} **[Platform Health Management](#page-7-0) shall provide the**

*Rationale:* PHM instance shall be able to communicate across microcontrollers or virtual

The [Platform Health Management](#page-7-0) is possibly provided by different vendors, working on different microcontrollers or virtual machines. On each controller or (virtual) machine a separate instance of [Platform Health](#page-7-0) [Management](#page-7-0) might be used and it should be possible to operate these

Note: Providing the [ara::com](#page-6-12) is mandatory for each implementation

c*[\(RS\\_Main\\_00511,](#page-21-6) [RS\\_Main\\_00190,](#page-20-2) [RS\\_Main\\_00010,](#page-19-2) [RS\\_Main\\_00030,](#page-19-3) [RS\\_Main\\_-](#page-21-0)*

17 of 24 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

[Platform Health Management](#page-7-0), but it is also possible to add more efficient

*Description:* [Platform Health Management](#page-7-0) shall provide the [Daisy chaining](#page-6-11)

interface over at least [ara::com](#page-6-12).

instances in a daisy chain.

implementations locally.

[Platform Health Management](#page-7-0) shall provide a standardized interface between [Platform Health Management](#page-7-0) components used in a daisy

The components are possibly provided by different vendors, working on different microcontrollers or virtual machines. On each controller or (virtual) machine a separate instance of [Platform Health Management](#page-7-0) might be used and it should be possible to operate these instances in a daisy chain.

<span id="page-16-0"></span>**4.3.3 Daisy chaining**

**in a daisy chain.** d

chain.

another PHM instance

**[Daisy chaining](#page-6-11) interface over [ara::com](#page-6-12).** d

machines

*Description:*

*Dependencies:*

*Use Case:*

*Supporting Material:*

*Dependencies:*

*Use Case:*

*Supporting Material:*

*[00490\)](#page-21-0)*

*[00490\)](#page-21-0)*

<span id="page-17-0"></span>**4.4 Non-Functional Requirements (Qualities)**

**standardized header file structure for each service.** d

platform implementations.

have its own namespace.

header files.

–

–

bindings.

–

**for the respective service.** d

*Description:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

<span id="page-17-1"></span>**[RS\_PHM\_00001]**{DRAFT} **The [Platform Health Management](#page-7-0) shall provide a**

files which are independent of the underlying implementation.

*Rationale:* The application code shall be reusable for different AUTOSAR Adaptive

*Use Case:* The application developers implement their code against the standardized

<span id="page-17-2"></span>**[RS\_PHM\_00002]**{DRAFT} **The service header files shall define the namespace**

*Description:* The service header files shall define the namespace for the respective service

*Use Case:* To avoid conflicts with other applications and other services, each service shall

<span id="page-17-3"></span>**[RS\_PHM\_00003]**{DRAFT} **The [Platform Health Management](#page-7-0) shall define how**

data types, e.g. C++ data types, are derived from modeled data types.

*Description:* The [Platform Health Management](#page-7-0) shall define how language specific

*Use Case:* The Health Management supports C++ language binding and therefore has to

18 of 24 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

*Rationale:* The [Platform Health Management](#page-7-0) shall support different language

*Rationale:* The application code shall be reusable for different AUTOSAR Adaptive platform implementations and for different vehicle lines.

c*[\(RS\\_Main\\_00060,](#page-20-3) [RS\\_Main\\_00010,](#page-19-2) [RS\\_Main\\_00030,](#page-19-3) [RS\\_Main\\_00490\)](#page-21-0)*

to uniquely identify each service instance.

c*[\(RS\\_Main\\_00060,](#page-20-3) [RS\\_Main\\_00010,](#page-19-2) [RS\\_Main\\_00030,](#page-19-3) [RS\\_Main\\_00490\)](#page-21-0)*

**language specific data types are derived from modeled data types.** d

define the modeled data types in C++.

c*[\(RS\\_Main\\_00060,](#page-20-3) [RS\\_Main\\_00010,](#page-19-2) [RS\\_Main\\_00030,](#page-19-3) [RS\\_Main\\_00490\)](#page-21-0)*

The [Platform Health Management](#page-7-0) shall provide a standardized header file structure for each service. The application uses the standardized header

<span id="page-18-0"></span>**[RS\_PHM\_00114]**{DRAFT} **Platform Health Management shall be implemented at least according the highest safety integrity level from any process that is sup-**

19 of 24 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

Platform Health Management is responsible for ensuring part of the safe execution of safety relevant processes/applications, it should at least be developed with the highest ASIL as the process/application that is being

An ASIL C, B and QM Application is running on the adaptive Platform. PHM shall supervise the ASIL C and B application, therefore PHM shall be

**ported on the platform.** d

executed.

implemented with an ASIL C

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_HM\\_09249\)](#page-19-6)*

The following table references the features specified in [\[3\]](#page-23-3) and links to the fulfillments

**Feature Description Satisfied by**

<span id="page-19-4"></span>**[RS\_Main\_00001]** Real-Time System Software Platform [\[RS\\_PHM\\_00112\]](#page-13-0)

<span id="page-19-2"></span>**[RS\_Main\_00010]** Safety Mechanisms [\[RS\\_PHM\\_00001\]](#page-17-1)

<span id="page-19-1"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_PHM\\_00101\]](#page-10-2)

<span id="page-19-8"></span>**[RS\_Main\_00012]** Highly Available Systems Support [\[RS\\_PHM\\_NA\]](#page-22-1)

bandwidth communication between executed SW

<span id="page-19-3"></span>**[RS\_Main\_00030]** Safety Related Process Support [\[RS\\_PHM\\_00001\]](#page-17-1)

Management for running multiple applications

20 of 24 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

<span id="page-19-9"></span>**[RS\_Main\_00026]** AUTOSAR shall support high speed and high

<span id="page-19-5"></span>**[RS\_Main\_00049]** AUTOSAR shall provide an Execution

<span id="page-19-0"></span>**5 Requirements Tracing**

<span id="page-19-6"></span>**[RS\_HM\_09249]** Health Monitoring shall support building safety-related systems.

<span id="page-19-7"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a software platform for

high performance computing platforms

of these.

AUTOSAR AP R22-11

[\[RS\\_PHM\\_00114\]](#page-18-0)

[\[RS\\_PHM\\_09240\]](#page-12-0) [\[RS\\_PHM\\_09241\]](#page-12-1) [\[RS\\_PHM\\_09255\]](#page-11-0) [\[RS\\_PHM\\_09257\]](#page-11-1)

[\[RS\\_PHM\\_NA\]](#page-22-1)

[\[RS\\_PHM\\_00002\]](#page-17-2) [\[RS\\_PHM\\_00003\]](#page-17-3) [\[RS\\_PHM\\_00101\]](#page-10-2) [\[RS\\_PHM\\_00102\]](#page-10-3) [\[RS\\_PHM\\_00103\]](#page-10-4) [\[RS\\_PHM\\_00105\]](#page-14-1) [\[RS\\_PHM\\_00106\]](#page-15-0) [\[RS\\_PHM\\_00107\]](#page-15-1) [\[RS\\_PHM\\_00108\]](#page-16-1) [\[RS\\_PHM\\_00109\]](#page-16-2) [\[RS\\_PHM\\_00111\]](#page-12-2) [\[RS\\_PHM\\_00112\]](#page-13-0) [\[RS\\_PHM\\_09240\]](#page-12-0) [\[RS\\_PHM\\_09241\]](#page-12-1) [\[RS\\_PHM\\_09255\]](#page-11-0) [\[RS\\_PHM\\_09257\]](#page-11-1)

[\[RS\\_PHM\\_00102\]](#page-10-3) [\[RS\\_PHM\\_00112\]](#page-13-0) [\[RS\\_PHM\\_09240\]](#page-12-0) [\[RS\\_PHM\\_09241\]](#page-12-1) [\[RS\\_PHM\\_09255\]](#page-11-0) [\[RS\\_PHM\\_09257\]](#page-11-1)

[\[RS\\_PHM\\_NA\]](#page-22-1)

[\[RS\\_PHM\\_00002\]](#page-17-2) [\[RS\\_PHM\\_00003\]](#page-17-3) [\[RS\\_PHM\\_00101\]](#page-10-2) [\[RS\\_PHM\\_00102\]](#page-10-3) [\[RS\\_PHM\\_00103\]](#page-10-4) [\[RS\\_PHM\\_00105\]](#page-14-1) [\[RS\\_PHM\\_00106\]](#page-15-0) [\[RS\\_PHM\\_00107\]](#page-15-1) [\[RS\\_PHM\\_00108\]](#page-16-1) [\[RS\\_PHM\\_00109\]](#page-16-2)

[\[RS\\_PHM\\_00104\]](#page-14-2)

<span id="page-20-4"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an Execution Framework

<span id="page-20-6"></span>**[RS\_Main\_00106]** AUTOSAR shall provide the possibility to extend

the platform foundation

<span id="page-20-7"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

<span id="page-20-11"></span>**[RS\_Main\_00250]** AUTOSAR methodology shall provide a

<span id="page-20-15"></span><span id="page-20-14"></span>**[RS\_Main\_00280]** Standardized Automotive Communication

<span id="page-20-16"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data exchange formats to

company development groups

<span id="page-20-17"></span>**[RS\_Main\_00301]** AUTOSAR shall specify profiles for data exchange

<span id="page-20-18"></span>**[RS\_Main\_00310]** AUTOSAR shall support hierarchical Application Software design methods

<span id="page-20-19"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats to specify system

<span id="page-20-1"></span>**[RS\_Main\_00410]** AUTOSAR shall provide specifications for routines

sharing and optimization

basic software functionality

<span id="page-20-23"></span>**[RS\_Main\_00440]** AUTOSAR shall standardize access to non-volatile

crypto-specific HW and SW

<span id="page-20-22"></span>**[RS\_Main\_00420]** AUTOSAR shall use established software

<span id="page-20-24"></span>**[RS\_Main\_00445]** AUTOSAR shall standardize access to

memory

<span id="page-20-0"></span>**[RS\_Main\_00340]** AUTOSAR shall support the continuous timing requirement analysis

Protocols

development

<span id="page-20-8"></span>**[RS\_Main\_00170]** AUTOSAR shall provide secure access to ECU data and services

application internal control flows

towards applications to implement concurrent

<span id="page-20-3"></span>**[RS\_Main\_00060]** Standardized Application Communication Interface [\[RS\\_PHM\\_00001\]](#page-17-1)

<span id="page-20-5"></span>**[RS\_Main\_00080]** Formal Description Language [\[RS\\_PHM\\_NA\]](#page-22-1)

the software with new SWCs without recompiling

reallocation of AUTOSAR Application Software

<span id="page-20-9"></span><span id="page-20-2"></span>**[RS\_Main\_00180]** Intellectual Property Protection [\[RS\\_PHM\\_NA\]](#page-22-1) **[RS\_Main\_00190]** Non-AUTOSAR Software Integration [\[RS\\_PHM\\_00108\]](#page-16-1)

<span id="page-20-10"></span>**[RS\_Main\_00230]** Network Technology Support [\[RS\\_PHM\\_NA\]](#page-22-1)

<span id="page-20-13"></span><span id="page-20-12"></span>**[RS\_Main\_00260]** Runtime Diagnostics Means [\[RS\\_PHM\\_NA\]](#page-22-1) **[RS\_Main\_00261]** AUTOSAR shall provide means for calibration [\[RS\\_PHM\\_NA\]](#page-22-1) **[RS\_Main\_00270]** Backward Compatibility [\[RS\\_PHM\\_NA\]](#page-22-1)

predefinition of typical roles and activities

support work-share in large inter and intra

to support work-share in large inter- and intra-company development groups

<span id="page-20-21"></span><span id="page-20-20"></span>**[RS\_Main\_00350]** Documented Software Architecture [\[RS\\_PHM\\_NA\]](#page-22-1) **[RS\_Main\_00360]** Variant Management Support [\[RS\\_PHM\\_NA\]](#page-22-1)

commonly used by Application Software to support

standards and consolidate de-facto standards for

21 of 24 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

AUTOSAR AP R22-11

[\[RS\\_PHM\\_NA\]](#page-22-1)

[\[RS\\_PHM\\_00002\]](#page-17-2) [\[RS\\_PHM\\_00003\]](#page-17-3)

[\[RS\\_PHM\\_NA\]](#page-22-1)

[\[RS\\_PHM\\_NA\]](#page-22-1)

[\[RS\\_PHM\\_NA\]](#page-22-1)

[\[RS\\_PHM\\_00109\]](#page-16-2)

[\[RS\\_PHM\\_NA\]](#page-22-1)

[\[RS\\_PHM\\_NA\]](#page-22-1)

[\[RS\\_PHM\\_NA\]](#page-22-1)

[\[RS\\_PHM\\_NA\]](#page-22-1)

[\[RS\\_PHM\\_NA\]](#page-22-1)

[\[RS\\_PHM\\_NA\]](#page-22-1)

[\[RS\\_PHM\\_00101\]](#page-10-2) [\[RS\\_PHM\\_00112\]](#page-13-0) [\[RS\\_PHM\\_09240\]](#page-12-0) [\[RS\\_PHM\\_09241\]](#page-12-1) [\[RS\\_PHM\\_09255\]](#page-11-0) [\[RS\\_PHM\\_09257\]](#page-11-1)

[\[RS\\_PHM\\_00103\]](#page-10-4) [\[RS\\_PHM\\_00105\]](#page-14-1)

[\[RS\\_PHM\\_NA\]](#page-22-1)

[\[RS\\_PHM\\_NA\]](#page-22-1)

[\[RS\\_PHM\\_NA\]](#page-22-1)

<span id="page-21-4"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods to organize

<span id="page-21-9"></span><span id="page-21-5"></span>**[RS\_Main\_00503]** AUTOSAR shall support change of communication and application software at runtime.

<span id="page-21-14"></span>**[RS\_Main\_00650]** AUTOSAR shall support up - and download of data

and software

<span id="page-21-17"></span>**[RS\_Main\_01002]** AUTOSAR shall support service-oriented communication

<span id="page-21-19"></span>**[RS\_Main\_01004]** AUTOSAR shall support standards for wireless off-board communication

<span id="page-21-20"></span>**[RS\_Main\_01005]** AUTOSAR shall establish communication paths

<span id="page-21-21"></span>**[RS\_Main\_01007]** AUTOSAR communication shall assure quality of service on communication

<span id="page-21-22"></span>**[RS\_Main\_01008]** AUTOSAR shall provide secure communication with off-board entities

<span id="page-21-23"></span>**[RS\_Main\_01025]** AUTOSAR shall support debugging of software on the target and onboard

<span id="page-21-3"></span>**[RS\_SAF\_10005]** AUTOSAR shall provide mechanisms to support

<span id="page-21-1"></span>**[RS\_SAF\_10006]** AUTOSAR shall provide mechanisms to support

<span id="page-21-2"></span>**[RS\_SAF\_10030]** AUTOSAR shall provide mechanisms to support safe program execution.

service life cycle.

<span id="page-21-18"></span>**[RS\_Main\_01003]** AUTOSAR shall support data-oriented communication

dynamically

services.

System level

ISO26262

<span id="page-21-0"></span>**[RS\_Main\_00490]** AUTOSAR processes shall be compliant to

mode management on Application, ECU and

<span id="page-21-8"></span><span id="page-21-7"></span>**[RS\_Main\_00491]** Function Monitoring [\[RS\\_PHM\\_NA\]](#page-22-1) **[RS\_Main\_00500]** AUTOSAR shall provide naming conventions [\[RS\\_PHM\\_NA\]](#page-22-1) **[RS\_Main\_00501]** AUTOSAR shall support redundancy concepts [\[RS\\_PHM\\_00106\]](#page-15-0)

<span id="page-21-11"></span><span id="page-21-10"></span><span id="page-21-6"></span>**[RS\_Main\_00507]** Development Collaboration Support [\[RS\\_PHM\\_NA\]](#page-22-1) **[RS\_Main\_00510]** Secure Onboard Communication [\[RS\\_PHM\\_NA\]](#page-22-1) **[RS\_Main\_00511]** AUTOSAR shall support virtualization [\[RS\\_PHM\\_00108\]](#page-16-1)

<span id="page-21-13"></span><span id="page-21-12"></span>**[RS\_Main\_00512]** AUTOSAR shall support time synchronization [\[RS\\_PHM\\_NA\]](#page-22-1) **[RS\_Main\_00514]** System Security Support [\[RS\\_PHM\\_NA\]](#page-22-1)

<span id="page-21-16"></span><span id="page-21-15"></span>**[RS\_Main\_00653]** Means for Functional Modeling [\[RS\\_PHM\\_NA\]](#page-22-1) **[RS\_Main\_01001]** Intra ECU Communication Support [\[RS\\_PHM\\_NA\]](#page-22-1)

> safe shutdown and termination of applications, software components, basic software modules and

safe transition of states in a basic software module, software component, application or

22 of 24 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

AUTOSAR AP R22-11

[\[RS\\_PHM\\_00104\]](#page-14-2) [\[RS\\_PHM\\_00105\]](#page-14-1) [\[RS\\_PHM\\_00106\]](#page-15-0) [\[RS\\_PHM\\_00107\]](#page-15-1)

[\[RS\\_PHM\\_00001\]](#page-17-1) [\[RS\\_PHM\\_00002\]](#page-17-2) [\[RS\\_PHM\\_00003\]](#page-17-3) [\[RS\\_PHM\\_00101\]](#page-10-2) [\[RS\\_PHM\\_00102\]](#page-10-3) [\[RS\\_PHM\\_00103\]](#page-10-4) [\[RS\\_PHM\\_00105\]](#page-14-1) [\[RS\\_PHM\\_00106\]](#page-15-0) [\[RS\\_PHM\\_00107\]](#page-15-1) [\[RS\\_PHM\\_00108\]](#page-16-1) [\[RS\\_PHM\\_00109\]](#page-16-2)

[\[RS\\_PHM\\_NA\]](#page-22-1)

[\[RS\\_PHM\\_00109\]](#page-16-2)

[\[RS\\_PHM\\_NA\]](#page-22-1)

[\[RS\\_PHM\\_NA\]](#page-22-1)

[\[RS\\_PHM\\_NA\]](#page-22-1)

[\[RS\\_PHM\\_NA\]](#page-22-1)

[\[RS\\_PHM\\_NA\]](#page-22-1)

[\[RS\\_PHM\\_NA\]](#page-22-1)

[\[RS\\_PHM\\_NA\]](#page-22-1)

[\[RS\\_PHM\\_NA\]](#page-22-1)

[\[RS\\_PHM\\_00115\]](#page-13-1) [\[RS\\_PHM\\_00116\]](#page-13-2) [\[RS\\_PHM\\_00117\]](#page-14-3)

[\[RS\\_PHM\\_00115\]](#page-13-1) [\[RS\\_PHM\\_00116\]](#page-13-2) [\[RS\\_PHM\\_00117\]](#page-14-3)

[\[RS\\_PHM\\_00115\]](#page-13-1) [\[RS\\_PHM\\_00116\]](#page-13-2)

<span id="page-22-1"></span>**[RS\_PHM\_NA]**{DRAFT} dThese requirements are not applicable as they are not within the scope of this release.c*[\(RS\\_Main\\_00002,](#page-19-7) [RS\\_Main\\_00012,](#page-19-8) [RS\\_Main\\_00026,](#page-19-9) [RS\\_-](#page-20-4) [Main\\_00050,](#page-20-4) [RS\\_Main\\_00080,](#page-20-5) [RS\\_Main\\_00106,](#page-20-6) [RS\\_Main\\_00150,](#page-20-7) [RS\\_Main\\_00170,](#page-20-8) [RS\\_Main\\_00180,](#page-20-9) [RS\\_Main\\_00230,](#page-20-10) [RS\\_Main\\_00250,](#page-20-11) [RS\\_Main\\_00260,](#page-20-12) [RS\\_Main\\_-](#page-20-13) [00261,](#page-20-13) [RS\\_Main\\_00270,](#page-20-14) [RS\\_Main\\_00280,](#page-20-15) [RS\\_Main\\_00300,](#page-20-16) [RS\\_Main\\_00301,](#page-20-17) [RS\\_-](#page-20-18) [Main\\_00310,](#page-20-18) [RS\\_Main\\_00320,](#page-20-19) [RS\\_Main\\_00350,](#page-20-20) [RS\\_Main\\_00360,](#page-20-21) [RS\\_Main\\_00420,](#page-20-22) [RS\\_Main\\_00440,](#page-20-23) [RS\\_Main\\_00445,](#page-20-24) [RS\\_Main\\_00491,](#page-21-7) [RS\\_Main\\_00500,](#page-21-8) [RS\\_Main\\_-](#page-21-9) [00503,](#page-21-9) [RS\\_Main\\_00507,](#page-21-10) [RS\\_Main\\_00510,](#page-21-11) [RS\\_Main\\_00512,](#page-21-12) [RS\\_Main\\_00514,](#page-21-13) [RS\\_-](#page-21-14) [Main\\_00650,](#page-21-14) [RS\\_Main\\_00653,](#page-21-15) [RS\\_Main\\_01001,](#page-21-16) [RS\\_Main\\_01002,](#page-21-17) [RS\\_Main\\_01003,](#page-21-18) [RS\\_Main\\_01004,](#page-21-19) [RS\\_Main\\_01005,](#page-21-20) [RS\\_Main\\_01007,](#page-21-21) [RS\\_Main\\_01008,](#page-21-22) [RS\\_Main\\_-](#page-21-23)*

23 of 24 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

<span id="page-22-0"></span>**5.1 Not applicable requirements**

*[01025\)](#page-21-23)*

<span id="page-23-0"></span>**6 References**

<span id="page-23-2"></span>[2] Glossary

Platform

<span id="page-23-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_Safety

<span id="page-23-5"></span>[5] Explanation of Safety Overview

AUTOSAR\_EXP\_SafetyOverview

<span id="page-23-3"></span>[3] Requirements on Health Monitoring AUTOSAR\_RS\_HealthMonitoring

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-23-4"></span>[4] Safety Requirements for AUTOSAR Adaptive Platform and AUTOSAR Classic

24 of 24 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement