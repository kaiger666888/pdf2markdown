Requirements on Platform Health

• minor corrections / clarifications /

editorial changes

• Initial release

Management for Adaptive

Platform

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

**Document Title**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 852

**Document Status** Final

**Part of Standard Release** 18-10

2018-10-31 18-10

2018-03-29 18-03

1 of 15

Adaptive Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 15

writing from the publisher.

Adaptive Platform

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-3-1) 4

[3 Acronyms and abbreviations](#page-3-2) 4

[4 Requirements Specification](#page-5-0) 6

[5 Requirements Tracing](#page-13-0) 14

[6 References](#page-13-1) 14

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

[4.1 Functional Overview](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [4.2 Constraints and assumptions](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2.1 Limitations](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2.2 Applicability to car domains](#page-6-2) . . . . . . . . . . . . . . . . . . . 7 [4.3 Functional Requirements](#page-6-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.3.1 Supervision functions](#page-6-4) . . . . . . . . . . . . . . . . . . . . . . 7 4.3.2 Mapping of Supervised Entity[s to threads and processes](#page-7-0) 8 [4.3.3 Daisy chaining](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.3.4 Interaction with other functional clusters](#page-10-0) . . . . . . . . . . . . 11 [4.4 Non-Functional Requirements \(Qualities\)](#page-11-0) . . . . . . . . . . . . . . . . . 12

**Table of Contents**

3 of 15

Adaptive Platform

This document specifies requirements on [Platform Health Management](#page-5-2). [Plat](#page-5-2)[form Health Management](#page-5-2) implements the Platform Health Monitoring on the

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-13-2), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-13-2), chapter Support

The glossary below includes acronyms and abbreviations relevant to the specification or implementation of [Health Monitoring](#page-4-0) that are not included in the [\[2,](#page-13-3) AUTOSAR

<span id="page-3-6"></span>Alive Supervision Mechanism to check the timing constraints of cyclic [Supervised](#page-5-3)

<span id="page-3-8"></span>ara::com Communication middleware for the [AUTOSAR Adaptive](#page-3-3)

<span id="page-3-5"></span>Checkpoint A point in the control flow of a [Supervised Entity](#page-5-3) where the

— AUTOSAR CONFIDENTIAL —

activity is reported.

<span id="page-3-7"></span>Daisy chaining Chaining multiple instances of [Health Monitoring](#page-4-0)

[Platform](#page-3-3)

[Entityes](#page-5-3) to be within the configured min and max limits.

Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

CM AUTOSAR Adaptive Communication Management DM AUTOSAR Adaptive Diagnostic Management

<span id="page-3-0"></span>**1 Scope of Document**

<span id="page-3-1"></span>**2 Conventions to be used**

<span id="page-3-2"></span>**3 Acronyms and abbreviations**

**Abbreviation: Description:**

SE Supervised Entity

**Acronym: Description:**

PHM Platform Health Management

<span id="page-3-4"></span>Application see [\[2\]](#page-13-3) AUTOSAR Glossary

<span id="page-3-3"></span>AUTOSAR Adaptive Platform see [\[2\]](#page-13-3) AUTOSAR Glossary

AUTOSAR Adaptive Platform.

Traceability.

for Traceability.

glossary].

4 of 15

Adaptive Platform

and which is a ending point for a particular Transition. It is possible that a Checkpoint is both a Deadline Start Checkpoint and Deadline End Checkpoint - if [Deadline Supervision](#page-4-1) is

the transition from a [Deadline Start Checkpoint](#page-4-2) to a corresponding [Deadline End Checkpoint](#page-4-3) are within the config-

startup and shutdown of the Adaptive Platform and the Applica-

need to be controlled consistently. Depending on the state of the [Function Group](#page-4-4), [Processes](#page-5-4) are started or terminated.

rent status of a set of (functionally coherent) user-level [Appli](#page-3-4)[cations](#page-3-4). The set of [Function Groups](#page-4-4) and their [Function](#page-4-5) [Group States](#page-4-5) is machine specific and are deployed as part of

(sub)system. This might be the Global Supervision Status of an application, the result any test routine or the status reported by a (sub)system (e.g. voltage monitoring, OS kernel, ECU status,

the Global Supervision Status of an application, a Voltage State, an application state, the result of a RAM monitoring algorithm).

ware (Supervised Entity or set of Supervised Entities) is executed in the sequence defined by the programmer (by the developed

Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

and which is a starting point for a particular Transition.

<span id="page-4-3"></span>Deadline End Checkpoint A Checkpoint for which [Deadline Supervision](#page-4-1) is configured

<span id="page-4-2"></span>Deadline Start Checkpoint A Checkpoint for which [Deadline Supervision](#page-4-1) is configured

<span id="page-4-1"></span>Deadline Supervision Mechanism to check that the timing constraints for execution of

<span id="page-4-7"></span>Execution Management The element of the Adaptive Platform responsible for the ordered

<span id="page-4-4"></span>Function Group A [Function Group](#page-4-4) is a set of coherent [Processes](#page-5-4), which

<span id="page-4-5"></span>Function Group State The element of [State Management](#page-5-5) that characterizes the cur-

the [Machine Manifest](#page-5-6).

<span id="page-4-10"></span>Global Supervision Status Status that summarizes the Local Supervision Status of all Su-

<span id="page-4-9"></span>Health Channel Channel providing information about the health status of a

<span id="page-4-0"></span>Health Monitoring Supervision of the software behaviour for correct timing and se-

<span id="page-4-11"></span>Health Status A set of states that are relevant to the supervised software (e.g.

<span id="page-4-8"></span>Logical Supervision Kind of online supervision of software that checks if the soft-

— AUTOSAR CONFIDENTIAL —

pervised Entities of a software subsystem.

ured min and max limits.

chained.

<span id="page-4-6"></span>Executable see [\[2\]](#page-13-3) AUTOSAR Glossary

Functional Cluster see [\[2\]](#page-13-3) AUTOSAR Glossary

...).

quence.

code).

5 of 15

tion.

Adaptive Platform

current status of the machine. It defines a set of active [Ap](#page-3-4)[plications](#page-3-4) for any certain situation. The set of [Machine](#page-5-9) [States](#page-5-9) is machine specific and it will be deployed in the [Ma](#page-5-6)[chine Manifest](#page-5-6). [Machine States](#page-5-9) are mainly used to control machine lifecycle (startup/shut-down/restart) and platform-

of operation for [AUTOSAR Adaptive Platform](#page-3-3). It allows flexible definition of functions which are active on the platform at any

vised Entity denotes a collection of Checkpoints within a software component. There may be zero, one or more Supervised Entities in a Software Component. A Supervised Entity may be instantiated multiple times, in which case each instance is independently

are mutually exclusive and all Supervised Entities are in the same Supervision Mode. A mode can be e.g. Startup, Shutdown, Low

Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

<span id="page-5-6"></span>Machine Manifest [Manifest](#page-5-7) file to configure a [Machine](#page-5-8).

<span id="page-5-9"></span>Machine State The element of the [State Management](#page-5-5) which characterize the

<span id="page-5-4"></span>Process A process is a loaded instance of an [Executable](#page-4-6) to be executed

<span id="page-5-5"></span>State Management The element of the [Execution Management](#page-4-7) defining modes

<span id="page-5-3"></span>Supervised Entity A software entity which is included in the supervision. A Super-

<span id="page-5-10"></span>Supervision Mode An overall state of a microcontroller or virtual machine. Modes

**Table 3.1: Acronyms**

This chapter describes all requirements driving the work to define the [Platform](#page-5-2)

— AUTOSAR CONFIDENTIAL —

level processes.

<span id="page-5-2"></span>Platform Health Management [Health Monitoring](#page-4-0) for the Adaptive Platform

on a [Machine](#page-5-8).

given time.

supervised.

power.

See RS Health Monitoring [\[3\]](#page-14-0) for the overview of the functionality.

<span id="page-5-0"></span>**4 Requirements Specification**

[Health Management](#page-5-2).

6 of 15

<span id="page-5-1"></span>**4.1 Functional Overview**

<span id="page-5-8"></span>Machine see [\[2\]](#page-13-3) AUTOSAR Glossary

<span id="page-5-7"></span>Manifest see [\[2\]](#page-13-3) AUTOSAR Glossary

Adaptive Platform

This document specifies the requirements regarding the realization of the [Health](#page-4-0)

• Mapping of abstract functionalities/concepts defined in Foundation to entities in

<span id="page-6-5"></span>**[RS\_PHM\_00101] [Platform Health Management](#page-5-2) shall provide a standardized**

*Description:* [Platform Health Management](#page-5-2) shall provide a standardized C++ interface

*Use Case:* Reporting of reached code locations for [Alive Supervision](#page-3-6), [Deadline](#page-4-1)

<span id="page-6-6"></span>**[RS\_PHM\_00102] [Platform Health Management](#page-5-2) shall provide a standardized**

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

[Checkpoints](#page-3-5) are locations inside the code of [Supervised Entitys](#page-5-3). [Platform Health Management](#page-5-2) checks that these locations are reached in correct time and order. Therefore [Platform Health Management](#page-5-2) needs to

[Monitoring](#page-4-0) on Adaptive Platform. This includes:

<span id="page-6-0"></span>**4.2 Constraints and assumptions**

<span id="page-6-2"></span>**4.2.2 Applicability to car domains**

<span id="page-6-3"></span>**4.3 Functional Requirements**

**C++ interface for the reporting of [Checkpoints](#page-3-5).** d

c*[\(RS\\_Main\\_00330,](#page-13-4) [RS\\_Main\\_00011,](#page-13-5) [RS\\_HM\\_09254\)](#page-13-6)*

**C++ interface for the reporting of [Health Channel](#page-4-9).** d

for the reporting of [Checkpoints](#page-3-5).

be informed when a [Checkpoint](#page-3-5) is reached.

[Supervision](#page-4-1) and [Logical Supervision](#page-4-8).

<span id="page-6-4"></span>**4.3.1 Supervision functions**

*Type:* draft

*Rationale:*

*Dependencies:*

*Supporting Material:*

7 of 15

• Standardized interfaces

Adaptive Platform.

<span id="page-6-1"></span>**4.2.1 Limitations**

No known limitation.

No restriction.

Adaptive Platform

*Description:* [Platform Health Management](#page-5-2) shall provide a standardized C++ interface

*Use Case:* Reporting of [Global Supervision Status](#page-4-10), results of test routines or

<span id="page-7-2"></span>**[RS\_PHM\_00103] [Platform Health Management](#page-5-2) functionality shall be avail-**

A [Health Channel](#page-4-9) is a channel for passing external supervision results (e.g. from RAM test, voltage monitoring, ...) to [Platform Health Management](#page-5-2). Therefore [Platform Health Management](#page-5-2) needs to be informed the status

status of (sub)systems (e.g. voltage monitoring, OS kernel, ECU status).

PHM functionality shall be able to be available, with respect to the monitored

• library component executed in the context of the monitored process

Local monitoring is necessary within the same process for efficiency reasons. Monitoring is also needed in another process for achieving independence. This means the reporting of checkpoints or reporting of health channel status

• a separate process in the same OS or in the same machine

for the reporting of [Health Channel](#page-4-9).

of [Health Channels](#page-4-9).

c*[\(RS\\_Main\\_00330,](#page-13-4) [RS\\_Main\\_00011,](#page-13-5) [RS\\_HM\\_09257\)](#page-13-7)*

process, as:

**able within the same process and as a separate one.** d

*Rationale:* Provide optimized functionallity for process local usage

do not cross the boundaries of the OS/VM.

<span id="page-7-0"></span>**4.3.2 Mapping of [Supervised Entitys](#page-5-3) to threads and processes**

**Mode as a tuple of Execution Management states.** d

<span id="page-7-1"></span>**[RS\_PHM\_00104] [Platform Health Management](#page-5-2) shall realize the Supervision**

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

*Type:* draft

*Type:* draft

*Rationale:*

*Dependencies:*

*Supporting Material:*

*Description:*

*Dependencies:*

*Use Case:*

*Supporting Material:*

8 of 15

c*[\(RS\\_Main\\_00410\)](#page-13-8)*

Adaptive Platform

*Description:* [Platform Health Management](#page-5-2) shall realize the [Supervision Mode](#page-5-10) as a tuple <machine state, function group state, application state>.

*Use Case:* Depending on those three states, the behavior of processes is different, so the

<span id="page-8-0"></span>**[RS\_PHM\_00105] [Platform Health Management](#page-5-2) shall support different allocations/distributions of a [Supervised Entity](#page-5-3) through threads and processes.**

• A [Supervised Entity](#page-5-3) belonging to one thread

*Rationale:* Algorithms can be executed in one thread, multiple threads or processes. It must be possible to supervise a whole algorithm.

*Use Case:* Supervision of the global flow of algorithms distributed to multiple threads or

<span id="page-8-1"></span>**[RS\_PHM\_00106] [Platform Health Management](#page-5-2) shall support allocating of**

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

*Description:* [Platform Health Management](#page-5-2) shall support allocating of multiple [Supervised Entitys](#page-5-3) to the same process or thread 5

[Platform Health Management](#page-5-2) shall support the following Supervised

• A [Supervised Entity](#page-5-3) spread accross different processes

• A [Supervised Entity](#page-5-3) spread across several threads of the same

supervision functions need to perform differently.

There is no need to specify the abstract [Supervision Mode](#page-5-10) in the configuration or in the standardized interface. [Supervision Mode](#page-5-10) is an abstract concept and it is realized by those three states, so they need to be

*Type:* draft

used.

c*[\(RS\\_Main\\_00049,](#page-13-9) [RS\\_HM\\_09253\)](#page-13-10)*

Entities:

processes.

process

c*[\(RS\\_Main\\_00410,](#page-13-8) [RS\\_Main\\_00460,](#page-13-11) [RS\\_HM\\_09242\)](#page-13-12)*

**multiple [Supervised Entitys](#page-5-3) to the same process or thread.** d

*Type:* draft

*Description:*

*Dependencies:*

*Type:* draft

*Supporting Material:*

9 of 15

*Rationale:*

*Dependencies:*

*Supporting Material:*

d

Adaptive Platform

4

supervision functionalities or for subfunctions within the same process or thread

• multiple instantiation of the same executable (resulting with several

• multiple instantiation of threads (performing the same action) in an

• services/servers that can be concurrently invoked by different clients.

Collect and validate the [Health Status](#page-4-11) reported by the instance(s) on one or multiple microcontroller(s)/cores by another instance running on a separate

• static and dynamic libraries executed in different context

*Rationale:* It shall be possible to define separate [Supervised Entitys](#page-5-3) for different

*Use Case:* Separate [Supervised Entitys](#page-5-3) for [Alive Supervision](#page-3-6) and [Logical](#page-4-8)

<span id="page-9-1"></span>**[RS\_PHM\_00107] [Platform Health Management](#page-5-2) shall support multiple in-**

[Platform Health Management](#page-5-2) shall support:

*Rationale:* The [Health Status](#page-4-11) shall be collected and passed between multiple

<span id="page-9-2"></span>**[RS\_PHM\_00108] [Platform Health Management](#page-5-2) shall provide a standardized interface between [Platform Health Management](#page-5-2) components used in a daisy**

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

[Supervision](#page-4-8) of the same thread.

processes)

executable

instances by daisy chaining.

controller for safety supervisions.

*Dependencies:*

c*[\(RS\\_Main\\_00501,](#page-13-13) [RS\\_Main\\_00460\)](#page-13-11)*

c*[\(RS\\_Main\\_00460,](#page-13-11) [RS\\_HM\\_09240\)](#page-13-14)*

<span id="page-9-0"></span>**4.3.3 Daisy chaining**

*Supporting Material:*

**stantiation.** d

*Description:*

*Dependencies:*

*Use Case:*

*Supporting Material:*

**chain.** d

10 of 15

*Type:* draft

Adaptive Platform

[Platform Health Management](#page-5-2) shall provide a standardized interface between [Platform Health Management](#page-5-2) components used in a daisy

The components are possibly provided by different vendors, working on different microcontrollers or virtual machines. On each controller or (virtual) machine a separate instance of [Platform Health Management](#page-5-2) might be used and it should be possible to operate these instances in a daisy chain.

*Rationale:* Provide the possibility to use the output of one PHM instance as input to

<span id="page-10-2"></span>**[RS\_PHM\_00109] [Platform Health Management](#page-5-2) shall provide the [Daisy](#page-3-7)**

*Description:* [Platform Health Management](#page-5-2) shall provide the [Daisy chaining](#page-3-7)

*Rationale:* PHM instance shall be able to communicate across microcontrollers or virtual

The [Platform Health Management](#page-5-2) is possibly provided by different vendors, working on different microcontrollers or virtual machines. On each controller or (virtual) machine a separate instance of [Platform Health](#page-5-2) [Management](#page-5-2) might be used and it should be possible to operate these

Note: Providing the [ara::com](#page-3-8) is mandatory for each implementation

<span id="page-10-1"></span>**[RS\_PHM\_00110] [Platform Health Management](#page-5-2) shall invoke the interfaces of**

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

[Platform Health Management](#page-5-2), but it is also possible to add more efficient

interface over at least [ara::com](#page-3-8).

instances in a daisy chain.

implementations locally.

<span id="page-10-0"></span>**4.3.4 Interaction with other functional clusters**

**[Execution Management](#page-4-7) and [State Management](#page-5-5).** d

*Type:* draft

chain.

c*[\(RS\\_Main\\_00511,](#page-13-15) [RS\\_Main\\_00190\)](#page-13-16)*

**[chaining](#page-3-7) interface over [ara::com](#page-3-8).** d

machines

c*[\(RS\\_Main\\_00511,](#page-13-15) [RS\\_Main\\_00190\)](#page-13-16)*

*Type:* draft

*Dependencies:*

*Use Case:*

*Supporting Material:*

11 of 15

another PHM instance

*Description:*

*Dependencies:*

*Use Case:*

*Supporting Material:*

Adaptive Platform

[Platform Health Management](#page-5-2) shall invoke the interfaces of [Execution](#page-4-7) [Management](#page-4-7) and [State Management](#page-5-5) in order to request error reactions:

might change the state of an application or require the restart of a process.

• request to restart a process

• request to enter a safe state.

unrecoverable error.

c*[\(RS\\_Main\\_00011,](#page-13-5) [RS\\_Main\\_00049,](#page-13-9) [RS\\_HM\\_09251\)](#page-13-17)*

**ized header file structure for each service.** d

header files.

–

<span id="page-11-0"></span>**4.4 Non-Functional Requirements (Qualities)**

platform implementations.

• request to go to another function group state

*Rationale:* Error reactions on failures detected by [Platform Health Management](#page-5-2)

*Use Case:* Restart of a process after [Platform Health Management](#page-5-2) detected an

<span id="page-11-1"></span>**[RS\_PHM\_00001] The [Platform Health Management](#page-5-2) shall provide a standard-**

files which are independent of the underlying implementation.

*Rationale:* The application code shall be reusable for different AUTOSAR Adaptive

*Use Case:* The application developers implement their code against the standardized

<span id="page-11-2"></span>**[RS\_PHM\_00002] The service header files shall define the namespace for the**

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

The [Platform Health Management](#page-5-2) shall provide a standardized header file structure for each service. The application uses the standardized header

*Type:* draft

*Description:*

*Dependencies:*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-13-18)*

**respective service.** d

*Description:*

*Supporting Material:*

12 of 15

*Supporting Material:*

Adaptive Platform

*Description:* The service header files shall define the namespace for the respective service

*Use Case:* To avoid conflicts with other applications and other services, each service shall

<span id="page-12-0"></span>**[RS\_PHM\_00003] The [Platform Health Management](#page-5-2) shall define how lan-**

*Description:* The [Platform Health Management](#page-5-2) shall define how language specific

*Use Case:* The Health Management supports C++ language binding and therefore has to

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

*Rationale:* The [Platform Health Management](#page-5-2) shall support different language

data types, e.g. C++ data types, are derived from modeled data types.

*Rationale:* The application code shall be reusable for different AUTOSAR Adaptive platform implementations and for different vehicle lines.

to uniquely identify each service instance.

**guage specific data types are derived from modeled data types.** d

define the modeled data types in C++.

have its own namespace.

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-13-18)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-13-18)*

*Supporting Material:*

13 of 15

–

bindings.

–

*Supporting Material:*

Adaptive Platform

The following table references the requirements specified in [\[4\]](#page-14-1) and links to the fulfill-

**Feature Description Satisfied by**

occurrences of the same Supervised Entity.

the supervision on the transitions between Checkpoints belonging different Supervision

behavior of Supervised Entities and it shall support

Supervised Entities to report the currently reached

Supervised Entities for report their health status.

Management for running multiple applications

interoperability with non-AUTOSAR software

mode management on Application, ECU and

interface for communication between Applications

<span id="page-13-4"></span>**[RS\_Main\_00330]** No description [\[RS\\_PHM\\_00101\]](#page-6-5)

commonly used by Application Software to support

<span id="page-13-15"></span><span id="page-13-13"></span>**[RS\_Main\_00501]** AUTOSAR shall support redundancy concepts [\[RS\\_PHM\\_00106\]](#page-8-1) **[RS\_Main\_00511]** AUTOSAR shall support virtualization [\[RS\\_PHM\\_00108\]](#page-9-2)

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

within and across Supervised Entities.

<span id="page-13-0"></span>**5 Requirements Tracing**

<span id="page-13-14"></span>**[RS\_HM\_09240]** Health Monitoring shall support multiple

a Supervised entity.

Modes.

Checkpoint.

<span id="page-13-12"></span>**[RS\_HM\_09242]** Health Monitoring shall support the supervision

<span id="page-13-17"></span>**[RS\_HM\_09251]** Health Monitoring shall be able to request a restart

<span id="page-13-10"></span>**[RS\_HM\_09253]** Health Monitoring shall support mode-dependent

<span id="page-13-6"></span>**[RS\_HM\_09254]** Health Monitoring shall provide an interface to

<span id="page-13-7"></span>**[RS\_HM\_09257]** Health Monitoring shall provide an interface to

<span id="page-13-5"></span>**[RS\_Main\_00011]** AUTOSAR shall support the development of reliable systems

<span id="page-13-18"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized software

<span id="page-13-8"></span>**[RS\_Main\_00410]** AUTOSAR shall provide specifications for routines

sharing and optimization

<span id="page-13-11"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods to organize

<span id="page-13-9"></span>**[RS\_Main\_00049]** AUTOSAR shall provide an Execution

<span id="page-13-16"></span>**[RS\_Main\_00190]** AUTOSAR shall support standardized

System level

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-13-1"></span>**6 References**

<span id="page-13-3"></span>[2] Glossary

14 of 15

<span id="page-13-2"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

ments of these.

Adaptive Platform

AUTOSAR AP Release 18-10

[\[RS\\_PHM\\_00107\]](#page-9-1)

[\[RS\\_PHM\\_00105\]](#page-8-0)

[\[RS\\_PHM\\_00110\]](#page-10-1)

[\[RS\\_PHM\\_00104\]](#page-7-1)

[\[RS\\_PHM\\_00101\]](#page-6-5)

[\[RS\\_PHM\\_00102\]](#page-6-6)

[\[RS\\_PHM\\_00101\]](#page-6-5) [\[RS\\_PHM\\_00102\]](#page-6-6) [\[RS\\_PHM\\_00110\]](#page-10-1)

[\[RS\\_PHM\\_00104\]](#page-7-1) [\[RS\\_PHM\\_00110\]](#page-10-1)

[\[RS\\_PHM\\_00001\]](#page-11-1) [\[RS\\_PHM\\_00002\]](#page-11-2) [\[RS\\_PHM\\_00003\]](#page-12-0)

[\[RS\\_PHM\\_00108\]](#page-9-2) [\[RS\\_PHM\\_00109\]](#page-10-2)

[\[RS\\_PHM\\_00102\]](#page-6-6)

[\[RS\\_PHM\\_00103\]](#page-7-2) [\[RS\\_PHM\\_00105\]](#page-8-0)

[\[RS\\_PHM\\_00105\]](#page-8-0) [\[RS\\_PHM\\_00106\]](#page-8-1) [\[RS\\_PHM\\_00107\]](#page-9-1)

[\[RS\\_PHM\\_00109\]](#page-10-2)

<span id="page-14-0"></span>[3] Requirements on Health Monitoring AUTOSAR\_RS\_HealthMonitoring

<span id="page-14-1"></span>[4] Main Requirements

15 of 15

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_PlatformHealthManagement

AUTOSAR\_RS\_Main

Adaptive Platform