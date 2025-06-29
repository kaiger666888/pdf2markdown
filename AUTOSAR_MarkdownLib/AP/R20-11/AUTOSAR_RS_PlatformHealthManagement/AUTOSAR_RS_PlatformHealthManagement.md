Requirements on Platform Health

• Added RS\_PHM\_09255,

• Removed RS\_PHM\_00110 • Cleanup of requirement trace

• Changed Document Status from

• minor corrections / clarifications /

• No content changes

Final to published

editorial changes

• Initial release

1 of 20 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

• removed references to RS\_Main\_00330

RS\_PHM\_09257, RS\_PHM\_09240, RS\_PHM\_09241 (moved from FO)

Management for Adaptive

Platform

**Document Change History**

**Document Title**

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 852

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 20 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-4-0) 5

[3 Acronyms and abbreviations](#page-5-0) 6

[4 Requirements Specification](#page-8-0) 9

[5 Requirements Tracing](#page-16-0) 17

[6 References](#page-19-1) 20

3 of 20 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

[5.1 Not applicable requirements](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . 20

[4.1 Functional Overview](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Constraints and assumptions](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.1 Limitations](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.2 Applicability to car domains](#page-8-4) . . . . . . . . . . . . . . . . . . . 9 [4.3 Functional Requirements](#page-8-5) . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.3.1 Supervision functions](#page-8-6) . . . . . . . . . . . . . . . . . . . . . . 9 4.3.2 Mapping of Supervised Entity[s to threads and processes](#page-11-0) 12 [4.3.3 Daisy chaining](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.4 Non-Functional Requirements \(Qualities\)](#page-14-0) . . . . . . . . . . . . . . . . . 15

**Table of Contents**

This document specifies requirements on [Platform Health Management](#page-6-0). [Plat](#page-6-0)[form Health Management](#page-6-0) implements the Platform Health Monitoring on the

4 of 20 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

<span id="page-3-0"></span>**1 Scope of Document**

AUTOSAR Adaptive Platform.

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-19-2), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-19-2), chapter Support

5 of 20 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

<span id="page-4-0"></span>**2 Conventions to be used**

Traceability.

for Traceability.

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

**Abbreviation: Description:**

SE Supervised Entity

**Acronym: Description:**

PHM Platform Health Management

<span id="page-5-6"></span>Application see [\[2\]](#page-19-3) AUTOSAR Glossary

<span id="page-5-1"></span>AUTOSAR Adaptive Platform see [\[2\]](#page-19-3) AUTOSAR Glossary

<span id="page-5-7"></span>Executable see [\[2\]](#page-19-3) AUTOSAR Glossary

tion.

glossary].

The glossary below includes acronyms and abbreviations relevant to the specification or implementation of [Health Monitoring](#page-6-1) that are not included in the [\[2,](#page-19-3) AUTOSAR

<span id="page-5-10"></span>Alive Supervision Mechanism to check the timing constraints of cyclic [Supervised](#page-7-0)

<span id="page-5-12"></span>ara::com Communication middleware for the [AUTOSAR Adaptive](#page-5-1)

<span id="page-5-9"></span>Checkpoint A point in the control flow of a [Supervised Entity](#page-7-0) where the

<span id="page-5-4"></span>Deadline End Checkpoint A Checkpoint for which [Deadline Supervision](#page-5-2) is configured

<span id="page-5-3"></span>Deadline Start Checkpoint A Checkpoint for which [Deadline Supervision](#page-5-2) is configured

<span id="page-5-2"></span>Deadline Supervision Mechanism to check that the timing constraints for execution of

<span id="page-5-8"></span>Execution Management The element of the Adaptive Platform responsible for the ordered

<span id="page-5-5"></span>Function Group A [Function Group](#page-5-5) is a set of coherent [Processes](#page-6-2), which

6 of 20 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

ured min and max limits.

activity is reported.

<span id="page-5-11"></span>Daisy chaining Chaining multiple instances of [Health Monitoring](#page-6-1)

[Platform](#page-5-1)

chained.

[Entityes](#page-7-0) to be within the configured min and max limits.

and which is a ending point for a particular Transition. It is possible that a Checkpoint is both a Deadline Start Checkpoint and Deadline End Checkpoint - if [Deadline Supervision](#page-5-2) is

the transition from a [Deadline Start Checkpoint](#page-5-3) to a corresponding [Deadline End Checkpoint](#page-5-4) are within the config-

startup and shutdown of the Adaptive Platform and the Applica-

need to be controlled consistently. Depending on the state of the [Function Group](#page-5-5), [Processes](#page-6-2) are started or terminated.

and which is a starting point for a particular Transition.

CM AUTOSAR Adaptive Communication Management DM AUTOSAR Adaptive Diagnostic Management

rent status of a set of (functionally coherent) user-level [Appli](#page-5-6)[cations](#page-5-6). The set of [Function Groups](#page-5-5) and their [Function](#page-6-4) [Group States](#page-6-4) is machine specific and are deployed as part of

(sub)system. This might be the Global Supervision Status of an application, the result any test routine or the status reported by a (sub)system (e.g. voltage monitoring, OS kernel, ECU status,

the Global Supervision Status of an application, a Voltage State, an application state, the result of a RAM monitoring algorithm).

ware (Supervised Entity or set of Supervised Entities) is executed in the sequence defined by the programmer (by the developed

current status of the machine. It defines a set of active [Ap](#page-5-6)[plications](#page-5-6) for any certain situation. The set of [Machine](#page-6-8) [States](#page-6-8) is machine specific and it will be deployed in the [Ma](#page-6-5)[chine Manifest](#page-6-5). [Machine States](#page-6-8) are mainly used to control machine lifecycle (startup/shut-down/restart) and platform-

of operation for [AUTOSAR Adaptive Platform](#page-5-1). It allows flexible definition of functions which are active on the platform at any

<span id="page-6-4"></span>Function Group State The element of [State Management](#page-6-3) that characterizes the cur-

the [Machine Manifest](#page-6-5).

<span id="page-6-11"></span>Global Supervision Status Status that summarizes the Local Supervision Status of all Su-

<span id="page-6-10"></span>Health Channel Channel providing information about the health status of a

<span id="page-6-1"></span>Health Monitoring Supervision of the software behaviour for correct timing and se-

<span id="page-6-12"></span>Health Status A set of states that are relevant to the supervised software (e.g.

<span id="page-6-9"></span>Logical Supervision Kind of online supervision of software that checks if the soft-

<span id="page-6-8"></span>Machine State The element of the [State Management](#page-6-3) which characterize the

<span id="page-6-2"></span>Process A process is a loaded instance of an [Executable](#page-5-7) to be executed

<span id="page-6-3"></span>State Management The element of the [Execution Management](#page-5-8) defining modes

7 of 20 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

level processes.

<span id="page-6-0"></span>Platform Health Management [Health Monitoring](#page-6-1) for the Adaptive Platform

on a [Machine](#page-6-7).

given time.

pervised Entities of a software subsystem.

Functional Cluster see [\[2\]](#page-19-3) AUTOSAR Glossary

...).

quence.

code).

<span id="page-6-5"></span>Machine Manifest [Manifest](#page-6-6) file to configure a [Machine](#page-6-7).

<span id="page-6-7"></span>Machine see [\[2\]](#page-19-3) AUTOSAR Glossary

<span id="page-6-6"></span>Manifest see [\[2\]](#page-19-3) AUTOSAR Glossary

in the supervision. A Supervised Entity denotes a collection of Checkpoints within the corresponding software component type. A software component type can include zero, one or more Supervised Entities. A Supervised Entity may be instantiated multiple times, in which case each instance is independently supervised.

are mutually exclusive and all Supervised Entities are in the same Supervision Mode. A mode can be e.g. Startup, Shutdown, Low

<span id="page-7-0"></span>Supervised Entity A whole or part of a software component type which is included

<span id="page-7-1"></span>Supervision Mode An overall state of a microcontroller or virtual machine. Modes

**Table 3.1: Acronyms**

8 of 20 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

power.

<span id="page-8-0"></span>**4 Requirements Specification**

[Monitoring](#page-6-1) on Adaptive Platform. This includes:

<span id="page-8-2"></span>**4.2 Constraints and assumptions**

<span id="page-8-4"></span>**4.2.2 Applicability to car domains**

<span id="page-8-5"></span>**4.3 Functional Requirements**

<span id="page-8-6"></span>**4.3.1 Supervision functions**

*Type:* draft

See RS Health Monitoring [\[3\]](#page-19-4) for the overview of the functionality.

[Health Management](#page-6-0).

<span id="page-8-1"></span>**4.1 Functional Overview**

• Standardized interfaces

Adaptive Platform.

<span id="page-8-3"></span>**4.2.1 Limitations**

No known limitation.

No restriction.

This chapter describes all requirements driving the work to define the [Platform](#page-6-0)

This document specifies the requirements regarding the realization of the [Health](#page-6-1)

• Mapping of abstract functionalities/concepts defined in Foundation to entities in

<span id="page-8-7"></span>**[RS\_PHM\_00101]**{DRAFT} **[Platform Health Management](#page-6-0) shall provide a**

*Description:* [Platform Health Management](#page-6-0) shall provide a standardized C++ interface

5

9 of 20 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

**standardized C++ interface for the reporting of [Checkpoints](#page-5-9).** d

for the reporting of [Checkpoints](#page-5-9).

4

*Use Case:* Reporting of reached code locations for [Alive Supervision](#page-5-10), [Deadline](#page-5-2)

c*[\(RS\\_Main\\_00011,](#page-16-1) [RS\\_Main\\_00010,](#page-16-2) [RS\\_Main\\_00030,](#page-16-3) [RS\\_Main\\_00490,](#page-18-0) [RS\\_Main\\_-](#page-17-0)*

<span id="page-9-0"></span>**[RS\_PHM\_00102]**{DRAFT} **[Platform Health Management](#page-6-0) shall provide a**

*Description:* [Platform Health Management](#page-6-0) shall provide a standardized C++ interface

*Use Case:* Reporting of [Global Supervision Status](#page-6-11), results of test routines or

c*[\(RS\\_Main\\_00011,](#page-16-1) [RS\\_Main\\_00010,](#page-16-2) [RS\\_Main\\_00030,](#page-16-3) [RS\\_Main\\_00490,](#page-18-0) [RS\\_Main\\_-](#page-18-1)*

<span id="page-9-1"></span>**[RS\_PHM\_00103]**{DRAFT} **[Platform Health Management](#page-6-0) functionality shall**

5

10 of 20 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

A [Health Channel](#page-6-10) is a channel for passing external supervision results (e.g. from RAM test, voltage monitoring, ...) to [Platform Health Management](#page-6-0). Therefore [Platform Health Management](#page-6-0) needs to be informed the status

status of (sub)systems (e.g. voltage monitoring, OS kernel, ECU status).

PHM functionality shall be able to be available, with respect to the monitored

• library component executed in the context of the monitored process

• a separate process in the same OS or in the same machine

be informed when a [Checkpoint](#page-5-9) is reached.

[Supervision](#page-5-2) and [Logical Supervision](#page-6-9).

**standardized C++ interface for the reporting of [Health Channel](#page-6-10).** d

for the reporting of [Health Channel](#page-6-10).

**be available within the same process and as a separate one.** d

*Rationale:* Provide optimized functionallity for process local usage

process, as:

of [Health Channels](#page-6-10).

[Checkpoints](#page-5-9) are locations inside the code of [Supervised Entitys](#page-7-0). [Platform Health Management](#page-6-0) checks that these locations are reached in correct time and order. Therefore [Platform Health Management](#page-6-0) needs to

*Rationale:*

*Dependencies:*

*[00340,](#page-17-0) [RS\\_Main\\_00513\)](#page-18-1)*

*Type:* draft

*Type:* draft

*Description:*

*Dependencies:*

*Supporting Material:*

*Rationale:*

*Dependencies:*

*Supporting Material:*

*[00513\)](#page-18-1)*

4

<span id="page-10-1"></span>**[RS\_PHM\_09255]**{DRAFT} **[Platform Health Management](#page-6-0) shall provide an in-**

do not cross the boundaries of the OS/VM.

c*[\(RS\\_Main\\_00410,](#page-18-2) [RS\\_Main\\_00010,](#page-16-2) [RS\\_Main\\_00030,](#page-16-3) [RS\\_Main\\_00490\)](#page-18-0)*

*Description:* [Platform Health Management](#page-6-0) shall check if the health indicators

sending it to the [Platform Health Management](#page-6-0)

*Rationale:* To detect errors like: over-temperature, high bus load, low memory.

c*[\(RS\\_Main\\_00001,](#page-16-4) [RS\\_Main\\_00010,](#page-16-2) [RS\\_Main\\_00011,](#page-16-1) [RS\\_Main\\_00340\)](#page-17-0)*

**terface to Supervised Entities to report their health status.** d

[Entitys](#page-7-0) to report their health.

behavior of the system

**ple occurrences of the same Supervised Entity.** d

<span id="page-10-2"></span>**[RS\_PHM\_09257]**{DRAFT} **[Platform Health Management](#page-6-0) shall provide an in-**

*Description:* [Platform Health Management](#page-6-0) shall provide an interface to [Supervised](#page-7-0)

[Supervised Entitys](#page-7-0) and take the appropriate actions.

<span id="page-10-0"></span>**[RS\_PHM\_09240]**{DRAFT} **[Platform Health Management](#page-6-0) shall support multi-**

11 of 20 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

*Rationale:* Health Status information can provide useful information on the correct

*Use Case:* [Platform Health Management](#page-6-0) can verify the Health Status of the

c*[\(RS\\_Main\\_00001,](#page-16-4) [RS\\_Main\\_00010,](#page-16-2) [RS\\_Main\\_00011,](#page-16-1) [RS\\_Main\\_00340\)](#page-17-0)*

**terface to receive Health Channel supervision status** d

Local monitoring is necessary within the same process for efficiency reasons. Monitoring is also needed in another process for achieving independence. This means the reporting of checkpoints or reporting of health channel status

registered by the supervised software indicates a healthy or unhealthy state.

driver/software supervising the parameters such as temperature and memory, translate the numeric values to qualitative values (e.g. low or high), before

[Platform Health Management](#page-6-0) relies on the assumption that the

*Use Case:*

*Supporting Material:*

*Type:* draft

*Dependencies:*

*Supporting Material:*

*Use Case:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

–

–

*Description:* [Platform Health Management](#page-6-0) shall support multiple occurrences of the

*Use Case:* Multiple occurrences of the same software component or application launched

<span id="page-11-1"></span>**[RS\_PHM\_09241]**{DRAFT} **Health Monitoring shall support multiple instances of**

[Checkpoint](#page-5-9) instances at runtime may be variable.

*Rationale:* An application or component containing a checkpoint can be instantiated

*Use Case:* Parallel/concurrent execution of the same worker threads that execute the

c*[\(RS\\_Main\\_00001,](#page-16-4) [RS\\_Main\\_00010,](#page-16-2) [RS\\_Main\\_00011,](#page-16-1) [RS\\_Main\\_00340\)](#page-17-0)*

<span id="page-11-0"></span>**4.3.2 Mapping of [Supervised Entitys](#page-7-0) to threads and processes**

**pervision Mode as a tuple of Execution Management states.** d

<span id="page-11-2"></span>**[RS\_PHM\_00104]**{DRAFT} **[Platform Health Management](#page-6-0) shall realize the Su-**

*Description:* [Platform Health Management](#page-6-0) shall realize the [Supervision Mode](#page-7-1) as a tuple <machine state, function group state, application state>. 5

12 of 20 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

[Platform Health Management](#page-6-0) shall support multiple instances of [Checkpoints](#page-5-9) in a [Supervised Entity](#page-7-0) occurrence, where the number of

multiple times, as separate processes or threads.

c*[\(RS\\_Main\\_00001,](#page-16-4) [RS\\_Main\\_00010,](#page-16-2) [RS\\_Main\\_00011,](#page-16-1) [RS\\_Main\\_00340\)](#page-17-0)*

same [Supervised Entity](#page-7-0).

**Checkpoints in a Supervised Entity occurrence.** d

multiple times

same code.

–

*Rationale:* An application or component can be instantiated multiple times

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Description:*

*Supporting Material:*

–

*Supporting Material:*

4

*Use Case:* Depending on those three states, the behavior of processes is different, so the

<span id="page-12-0"></span>**[RS\_PHM\_00105]**{DRAFT} **[Platform Health Management](#page-6-0) shall support different allocations/distributions of a [Supervised Entity](#page-7-0) through threads and pro-**

• A [Supervised Entity](#page-7-0) belonging to one thread

*Rationale:* Algorithms can be executed in one thread, multiple threads or processes. It must be possible to supervise a whole algorithm.

*Use Case:* Supervision of the global flow of algorithms distributed to multiple threads or

c*[\(RS\\_Main\\_00410,](#page-18-2) [RS\\_Main\\_00460,](#page-18-3) [RS\\_Main\\_00010,](#page-16-2) [RS\\_Main\\_00030,](#page-16-3) [RS\\_Main\\_-](#page-18-0)*

<span id="page-12-1"></span>**[RS\_PHM\_00106]**{DRAFT} **[Platform Health Management](#page-6-0) shall support allo-**

5

13 of 20 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

**cating of multiple [Supervised Entitys](#page-7-0) to the same process or thread.** d

*Description:* [Platform Health Management](#page-6-0) shall support allocating of multiple [Supervised Entitys](#page-7-0) to the same process or thread *Rationale:* It shall be possible to define separate [Supervised Entitys](#page-7-0) for different

[Platform Health Management](#page-6-0) shall support the following Supervised

• A [Supervised Entity](#page-7-0) spread across several threads of the same

supervision functionalities or for subfunctions within the same process or thread

supervision functions need to perform differently.

c*[\(RS\\_Main\\_00049,](#page-16-5) [RS\\_Main\\_00010,](#page-16-2) [RS\\_Main\\_00030,](#page-16-3) [RS\\_Main\\_00490\)](#page-18-0)*

There is no need to specify the abstract [Supervision Mode](#page-7-1) in the configuration or in the standardized interface. [Supervision Mode](#page-7-1) is an abstract concept and it is realized by those three states, so they need to be

*Rationale:*

*Dependencies:*

*Supporting Material:*

**cesses.** d

*Description:*

*Dependencies:*

*Type:* draft

*Dependencies:*

*Supporting Material:*

*[00490\)](#page-18-0)*

*Type:* draft

used.

Entities:

processes.

process

4

c*[\(RS\\_Main\\_00501,](#page-18-4) [RS\\_Main\\_00460,](#page-18-3) [RS\\_Main\\_00010,](#page-16-2) [RS\\_Main\\_00030,](#page-16-3) [RS\\_Main\\_-](#page-18-0)*

<span id="page-13-1"></span>**[RS\_PHM\_00107]**{DRAFT} **[Platform Health Management](#page-6-0) shall support multi-**

• multiple instantiation of the same executable (resulting with several

• multiple instantiation of threads (performing the same action) in an

• services/servers that can be concurrently invoked by different clients.

Collect and validate the [Health Status](#page-6-12) reported by the instance(s) on one or multiple microcontroller(s)/cores by another instance running on a separate

• static and dynamic libraries executed in different context

[Platform Health Management](#page-6-0) shall support:

*Rationale:* The [Health Status](#page-6-12) shall be collected and passed between multiple

c*[\(RS\\_Main\\_00460,](#page-18-3) [RS\\_Main\\_00010,](#page-16-2) [RS\\_Main\\_00030,](#page-16-3) [RS\\_Main\\_00490\)](#page-18-0)*

<span id="page-13-2"></span>**[RS\_PHM\_00108]**{DRAFT} **[Platform Health Management](#page-6-0) shall provide a standardized interface between [Platform Health Management](#page-6-0) components**

5

14 of 20 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

[Platform Health Management](#page-6-0) shall provide a standardized interface between [Platform Health Management](#page-6-0) components used in a daisy

*Use Case:* Separate [Supervised Entitys](#page-7-0) for [Alive Supervision](#page-5-10) and [Logical](#page-6-9)

[Supervision](#page-6-9) of the same thread.

processes)

executable

instances by daisy chaining.

controller for safety supervisions.

*Supporting Material:*

**ple instantiation.** d

*Description:*

*Dependencies:*

*Use Case:*

*Supporting Material:*

<span id="page-13-0"></span>**4.3.3 Daisy chaining**

**used in a daisy chain.** d

chain.

*Type:* draft

*Description:*

*Type:* draft

*[00490\)](#page-18-0)*

4

c*[\(RS\\_Main\\_00511,](#page-18-5) [RS\\_Main\\_00190,](#page-17-1) [RS\\_Main\\_00010,](#page-16-2) [RS\\_Main\\_00030,](#page-16-3) [RS\\_Main\\_-](#page-18-0)*

<span id="page-14-2"></span>**[RS\_PHM\_00109]**{DRAFT} **[Platform Health Management](#page-6-0) shall provide the**

*Description:* [Platform Health Management](#page-6-0) shall provide the [Daisy chaining](#page-5-11)

*Rationale:* PHM instance shall be able to communicate across microcontrollers or virtual

The [Platform Health Management](#page-6-0) is possibly provided by different vendors, working on different microcontrollers or virtual machines. On each controller or (virtual) machine a separate instance of [Platform Health](#page-6-0) [Management](#page-6-0) might be used and it should be possible to operate these

Note: Providing the [ara::com](#page-5-12) is mandatory for each implementation

c*[\(RS\\_Main\\_00511,](#page-18-5) [RS\\_Main\\_00190,](#page-17-1) [RS\\_Main\\_00010,](#page-16-2) [RS\\_Main\\_00030,](#page-16-3) [RS\\_Main\\_-](#page-18-0)*

<span id="page-14-1"></span>**[RS\_PHM\_00001]**{DRAFT} **The [Platform Health Management](#page-6-0) shall provide a**

15 of 20 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

[Platform Health Management](#page-6-0), but it is also possible to add more efficient

interface over at least [ara::com](#page-5-12).

instances in a daisy chain.

implementations locally.

<span id="page-14-0"></span>**4.4 Non-Functional Requirements (Qualities)**

**standardized header file structure for each service.** d

The components are possibly provided by different vendors, working on different microcontrollers or virtual machines. On each controller or (virtual) machine a separate instance of [Platform Health Management](#page-6-0) might be used and it should be possible to operate these instances in a daisy chain.

*Rationale:* Provide the possibility to use the output of one PHM instance as input to

another PHM instance

**[Daisy chaining](#page-5-11) interface over [ara::com](#page-5-12).** d

machines

*Dependencies:*

*Use Case:*

*Supporting Material:*

*Type:* draft

*Dependencies:*

*Use Case:*

*Supporting Material:*

*[00490\)](#page-18-0)*

*[00490\)](#page-18-0)*

The [Platform Health Management](#page-6-0) shall provide a standardized header file structure for each service. The application uses the standardized header

files which are independent of the underlying implementation.

*Rationale:* The application code shall be reusable for different AUTOSAR Adaptive

*Use Case:* The application developers implement their code against the standardized

<span id="page-15-0"></span>**[RS\_PHM\_00002]**{DRAFT} **The service header files shall define the namespace**

*Description:* The service header files shall define the namespace for the respective service

*Use Case:* To avoid conflicts with other applications and other services, each service shall

<span id="page-15-1"></span>**[RS\_PHM\_00003]**{DRAFT} **The [Platform Health Management](#page-6-0) shall define**

*Rationale:* The application code shall be reusable for different AUTOSAR Adaptive platform implementations and for different vehicle lines.

c*[\(RS\\_Main\\_00060,](#page-17-2) [RS\\_Main\\_00010,](#page-16-2) [RS\\_Main\\_00030,](#page-16-3) [RS\\_Main\\_00490\)](#page-18-0)*

to uniquely identify each service instance.

c*[\(RS\\_Main\\_00060,](#page-17-2) [RS\\_Main\\_00010,](#page-16-2) [RS\\_Main\\_00030,](#page-16-3) [RS\\_Main\\_00490\)](#page-18-0)*

**how language specific data types are derived from modeled data types.** d

*Description:* The [Platform Health Management](#page-6-0) shall define how language specific

*Use Case:* The Health Management supports C++ language binding and therefore has to

16 of 20 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

*Rationale:* The [Platform Health Management](#page-6-0) shall support different language

define the modeled data types in C++.

c*[\(RS\\_Main\\_00060,](#page-17-2) [RS\\_Main\\_00010,](#page-16-2) [RS\\_Main\\_00030,](#page-16-3) [RS\\_Main\\_00490\)](#page-18-0)*

data types, e.g. C++ data types, are derived from modeled data types.

have its own namespace.

platform implementations.

header files.

–

–

bindings.

–

**for the respective service.** d

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Type:* draft

*Dependencies:* –

*Description:*

*Supporting Material:*

The following table references the features specified in [\[3\]](#page-19-4) and links to the fulfillments

**Feature Description Satisfied by**

high performance computing platforms

<span id="page-16-4"></span>**[RS\_Main\_00001]** AUTOSAR shall provide a software platform for embedded real-time systems

<span id="page-16-6"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a software platform for

related systems

<span id="page-16-1"></span>**[RS\_Main\_00011]** AUTOSAR shall support the development of reliable systems

<span id="page-16-7"></span>**[RS\_Main\_00012]** AUTOSAR shall provide a software platform to

<span id="page-16-8"></span>**[RS\_Main\_00026]** AUTOSAR shall support high speed and high

<span id="page-16-5"></span>**[RS\_Main\_00049]** AUTOSAR shall provide an Execution

<span id="page-16-3"></span>**[RS\_Main\_00030]** AUTOSAR shall support development processes for safety related systems

systems

support the development of highly available

bandwidth communication between executed SW

Management for running multiple applications

17 of 20 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

<span id="page-16-2"></span>**[RS\_Main\_00010]** AUTOSAR shall support the development of safety

<span id="page-16-0"></span>**5 Requirements Tracing**

of these.

Adaptive Platform AUTOSAR AP R20-11

[\[RS\\_PHM\\_09240\]](#page-10-0) [\[RS\\_PHM\\_09241\]](#page-11-1) [\[RS\\_PHM\\_09255\]](#page-10-1) [\[RS\\_PHM\\_09257\]](#page-10-2)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_00001\]](#page-14-1) [\[RS\\_PHM\\_00002\]](#page-15-0) [\[RS\\_PHM\\_00003\]](#page-15-1) [\[RS\\_PHM\\_00101\]](#page-8-7) [\[RS\\_PHM\\_00102\]](#page-9-0) [\[RS\\_PHM\\_00103\]](#page-9-1) [\[RS\\_PHM\\_00104\]](#page-11-2) [\[RS\\_PHM\\_00105\]](#page-12-0) [\[RS\\_PHM\\_00106\]](#page-12-1) [\[RS\\_PHM\\_00107\]](#page-13-1) [\[RS\\_PHM\\_00108\]](#page-13-2) [\[RS\\_PHM\\_00109\]](#page-14-2) [\[RS\\_PHM\\_09240\]](#page-10-0) [\[RS\\_PHM\\_09241\]](#page-11-1) [\[RS\\_PHM\\_09255\]](#page-10-1) [\[RS\\_PHM\\_09257\]](#page-10-2)

[\[RS\\_PHM\\_00101\]](#page-8-7) [\[RS\\_PHM\\_00102\]](#page-9-0) [\[RS\\_PHM\\_09240\]](#page-10-0) [\[RS\\_PHM\\_09241\]](#page-11-1) [\[RS\\_PHM\\_09255\]](#page-10-1) [\[RS\\_PHM\\_09257\]](#page-10-2)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_00001\]](#page-14-1) [\[RS\\_PHM\\_00002\]](#page-15-0) [\[RS\\_PHM\\_00003\]](#page-15-1) [\[RS\\_PHM\\_00101\]](#page-8-7) [\[RS\\_PHM\\_00102\]](#page-9-0) [\[RS\\_PHM\\_00103\]](#page-9-1) [\[RS\\_PHM\\_00104\]](#page-11-2) [\[RS\\_PHM\\_00105\]](#page-12-0) [\[RS\\_PHM\\_00106\]](#page-12-1) [\[RS\\_PHM\\_00107\]](#page-13-1) [\[RS\\_PHM\\_00108\]](#page-13-2) [\[RS\\_PHM\\_00109\]](#page-14-2)

[\[RS\\_PHM\\_00104\]](#page-11-2)

<span id="page-17-3"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an Execution Framework

<span id="page-17-2"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized software

<span id="page-17-4"></span>**[RS\_Main\_00080]** AUTOSAR shall provide means to describe a

the platform foundation

<span id="page-17-6"></span>**[RS\_Main\_00140]** AUTOSAR shall provide network independent

<span id="page-17-7"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

<span id="page-17-8"></span>**[RS\_Main\_00160]** AUTOSAR shall provide means to describe

Classic platforms

<span id="page-17-1"></span>**[RS\_Main\_00190]** AUTOSAR shall support standardized

<span id="page-17-13"></span>**[RS\_Main\_00250]** AUTOSAR methodology shall provide a

<span id="page-17-12"></span>**[RS\_Main\_00230]** AUTOSAR shall support network topologies including gateways

<span id="page-17-16"></span>**[RS\_Main\_00270]** AUTOSAR shall provide mitigation strategies towards new releases

<span id="page-17-14"></span>**[RS\_Main\_00260]** AUTOSAR shall provide diagnostics means during

<span id="page-17-17"></span>**[RS\_Main\_00280]** AUTOSAR shall support standardized automotive communication protocols

<span id="page-17-18"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data exchange formats to

company development groups

<span id="page-17-19"></span>**[RS\_Main\_00301]** AUTOSAR shall specify profiles for data exchange

<span id="page-17-20"></span>**[RS\_Main\_00310]** AUTOSAR shall support hierarchical Application Software design methods

<span id="page-17-21"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats to specify system

<span id="page-17-0"></span>**[RS\_Main\_00340]** AUTOSAR shall support the continuous timing requirement analysis

development

process

interfaces of the entire system

<span id="page-17-9"></span>**[RS\_Main\_00161]** AUTOSAR shall provide a unified way to describe

<span id="page-17-10"></span>**[RS\_Main\_00170]** AUTOSAR shall provide secure access to ECU data and services

<span id="page-17-11"></span>**[RS\_Main\_00180]** AUTOSAR shall provide mechanisms to protect

<span id="page-17-5"></span>**[RS\_Main\_00106]** AUTOSAR shall provide the possibility to extend

application internal control flows

towards applications to implement concurrent

component model for Application Software

communication mechanisms for applications

reallocation of AUTOSAR Application Software

software systems deployed to Adaptive and / or

intellectual property in a shared development

interoperability with non-AUTOSAR software

predefinition of typical roles and activities

support work-share in large inter and intra

to support work-share in large inter- and intra-company development groups

18 of 20 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

runtime, for production and services purposes

<span id="page-17-15"></span>**[RS\_Main\_00261]** AUTOSAR shall provide means for calibration [\[RS\\_PHM\\_NA\]](#page-19-5)

interface for communication between Applications

the software with new SWCs without recompiling

Adaptive Platform AUTOSAR AP R20-11

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_00001\]](#page-14-1) [\[RS\\_PHM\\_00002\]](#page-15-0) [\[RS\\_PHM\\_00003\]](#page-15-1)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_00108\]](#page-13-2) [\[RS\\_PHM\\_00109\]](#page-14-2)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_00101\]](#page-8-7) [\[RS\\_PHM\\_09240\]](#page-10-0) [\[RS\\_PHM\\_09241\]](#page-11-1) [\[RS\\_PHM\\_09255\]](#page-10-1) [\[RS\\_PHM\\_09257\]](#page-10-2)

<span id="page-18-6"></span>**[RS\_Main\_00350]** AUTOSAR specifications shall be analyzable and

<span id="page-18-2"></span>**[RS\_Main\_00410]** AUTOSAR shall provide specifications for routines

sharing and optimization

basic software functionality

<span id="page-18-9"></span>**[RS\_Main\_00440]** AUTOSAR shall standardize access to non-volatile

crypto-specific HW and SW

<span id="page-18-3"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods to organize

<span id="page-18-8"></span>**[RS\_Main\_00420]** AUTOSAR shall use established software

<span id="page-18-10"></span>**[RS\_Main\_00445]** AUTOSAR shall standardize access to

System level

<span id="page-18-11"></span>**[RS\_Main\_00480]** AUTOSAR shall support the test of implementations

ISO26262

<span id="page-18-0"></span>**[RS\_Main\_00490]** AUTOSAR processes shall be compliant to

memory

support according methods to demonstrate the achievement of safety related properties

<span id="page-18-7"></span>**[RS\_Main\_00360]** AUTOSAR shall support variant management [\[RS\\_PHM\\_NA\]](#page-19-5)

commonly used by Application Software to support

standards and consolidate de-facto standards for

mode management on Application, ECU and

<span id="page-18-13"></span><span id="page-18-12"></span>**[RS\_Main\_00491]** AUTOSAR shall provide means for logging [\[RS\\_PHM\\_NA\]](#page-19-5) **[RS\_Main\_00500]** AUTOSAR shall provide naming conventions [\[RS\\_PHM\\_NA\]](#page-19-5) **[RS\_Main\_00501]** AUTOSAR shall support redundancy concepts [\[RS\\_PHM\\_00106\]](#page-12-1)

system development in a formal model description

<span id="page-18-5"></span>**[RS\_Main\_00511]** AUTOSAR shall support virtualization [\[RS\\_PHM\\_00108\]](#page-13-2)

signal-based and service-oriented communication

the vehicle VFB communications independent of

19 of 20 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

<span id="page-18-17"></span>**[RS\_Main\_00512]** AUTOSAR shall support time synchronization [\[RS\\_PHM\\_NA\]](#page-19-5)

<span id="page-18-14"></span><span id="page-18-4"></span>**[RS\_Main\_00503]** AUTOSAR shall support change of communication and application software at runtime.

<span id="page-18-15"></span>**[RS\_Main\_00507]** AUTOSAR shall reflect the stages of a software

<span id="page-18-1"></span>**[RS\_Main\_00513]** AUTOSAR shall support language bindings for

<span id="page-18-18"></span>**[RS\_Main\_00514]** AUTOSAR shall support the development of secure systems

and software

platform

different programming languages

<span id="page-18-19"></span>**[RS\_Main\_00650]** AUTOSAR shall support up - and download of data

<span id="page-18-20"></span>**[RS\_Main\_00652]** AUTOSAR shall support the translation between

<span id="page-18-21"></span>**[RS\_Main\_00653]** AUTOSAR shall provide an abstract description of

<span id="page-18-16"></span>**[RS\_Main\_00510]** AUTOSAR shall support secure onboard communication

Adaptive Platform AUTOSAR AP R20-11

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_00103\]](#page-9-1) [\[RS\\_PHM\\_00105\]](#page-12-0)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_00109\]](#page-14-2)

[\[RS\\_PHM\\_00101\]](#page-8-7) [\[RS\\_PHM\\_00102\]](#page-9-0)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_00001\]](#page-14-1) [\[RS\\_PHM\\_00002\]](#page-15-0) [\[RS\\_PHM\\_00003\]](#page-15-1) [\[RS\\_PHM\\_00101\]](#page-8-7) [\[RS\\_PHM\\_00102\]](#page-9-0) [\[RS\\_PHM\\_00103\]](#page-9-1) [\[RS\\_PHM\\_00104\]](#page-11-2) [\[RS\\_PHM\\_00105\]](#page-12-0) [\[RS\\_PHM\\_00106\]](#page-12-1) [\[RS\\_PHM\\_00107\]](#page-13-1) [\[RS\\_PHM\\_00108\]](#page-13-2) [\[RS\\_PHM\\_00109\]](#page-14-2)

[\[RS\\_PHM\\_00105\]](#page-12-0) [\[RS\\_PHM\\_00106\]](#page-12-1) [\[RS\\_PHM\\_00107\]](#page-13-1)

<span id="page-19-6"></span>**[RS\_Main\_01001]** AUTOSAR shall support intra ECU communication [\[RS\\_PHM\\_NA\]](#page-19-5)

<span id="page-19-5"></span>**[RS\_PHM\_NA]**{DRAFT} dThese requirements are not applicable as they are not within the scope of this release.c*[\(RS\\_Main\\_00002,](#page-16-6) [RS\\_Main\\_00012,](#page-16-7) [RS\\_Main\\_-](#page-16-8) [00026,](#page-16-8) [RS\\_Main\\_00050,](#page-17-3) [RS\\_Main\\_00080,](#page-17-4) [RS\\_Main\\_00106,](#page-17-5) [RS\\_Main\\_00140,](#page-17-6) [RS\\_-](#page-17-7) [Main\\_00150,](#page-17-7) [RS\\_Main\\_00160,](#page-17-8) [RS\\_Main\\_00161,](#page-17-9) [RS\\_Main\\_00170,](#page-17-10) [RS\\_Main\\_00180,](#page-17-11) [RS\\_Main\\_00230,](#page-17-12) [RS\\_Main\\_00250,](#page-17-13) [RS\\_Main\\_00260,](#page-17-14) [RS\\_Main\\_00261,](#page-17-15) [RS\\_Main\\_-](#page-17-16) [00270,](#page-17-16) [RS\\_Main\\_00280,](#page-17-17) [RS\\_Main\\_00300,](#page-17-18) [RS\\_Main\\_00301,](#page-17-19) [RS\\_Main\\_00310,](#page-17-20) [RS\\_-](#page-17-21) [Main\\_00320,](#page-17-21) [RS\\_Main\\_00350,](#page-18-6) [RS\\_Main\\_00360,](#page-18-7) [RS\\_Main\\_00420,](#page-18-8) [RS\\_Main\\_00440,](#page-18-9) [RS\\_Main\\_00445,](#page-18-10) [RS\\_Main\\_00480,](#page-18-11) [RS\\_Main\\_00491,](#page-18-12) [RS\\_Main\\_00500,](#page-18-13) [RS\\_Main\\_-](#page-18-14) [00503,](#page-18-14) [RS\\_Main\\_00507,](#page-18-15) [RS\\_Main\\_00510,](#page-18-16) [RS\\_Main\\_00512,](#page-18-17) [RS\\_Main\\_00514,](#page-18-18) [RS\\_-](#page-18-19) [Main\\_00650,](#page-18-19) [RS\\_Main\\_00652,](#page-18-20) [RS\\_Main\\_00653,](#page-18-21) [RS\\_Main\\_01001,](#page-19-6) [RS\\_Main\\_01002,](#page-19-7) [RS\\_Main\\_01003,](#page-19-8) [RS\\_Main\\_01004,](#page-19-9) [RS\\_Main\\_01005,](#page-19-10) [RS\\_Main\\_01007,](#page-19-11) [RS\\_Main\\_-](#page-19-12)*

20 of 20 Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

<span id="page-19-7"></span>**[RS\_Main\_01002]** AUTOSAR shall support service-oriented communication

<span id="page-19-9"></span>**[RS\_Main\_01004]** AUTOSAR shall support standards for wireless off-board communication

<span id="page-19-10"></span>**[RS\_Main\_01005]** AUTOSAR shall establish communication paths

<span id="page-19-11"></span>**[RS\_Main\_01007]** AUTOSAR communication shall assure quality of service on communication

<span id="page-19-12"></span>**[RS\_Main\_01008]** AUTOSAR shall provide secure communication with off-board entities

<span id="page-19-13"></span>**[RS\_Main\_01025]** AUTOSAR shall support debugging of software on the target and onboard

<span id="page-19-14"></span>**[RS\_Main\_01026]** AUTOSAR shall support tracing and profiling on the target and onboard

<span id="page-19-8"></span>**[RS\_Main\_01003]** AUTOSAR shall support data-oriented communication

dynamically

<span id="page-19-0"></span>**5.1 Not applicable requirements**

*[01008,](#page-19-12) [RS\\_Main\\_01025,](#page-19-13) [RS\\_Main\\_01026\)](#page-19-14)*

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-19-1"></span>**6 References**

<span id="page-19-3"></span>[2] Glossary

<span id="page-19-2"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-19-4"></span>[3] Requirements on Health Monitoring AUTOSAR\_RS\_HealthMonitoring

Adaptive Platform AUTOSAR AP R20-11

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)

[\[RS\\_PHM\\_NA\]](#page-19-5)