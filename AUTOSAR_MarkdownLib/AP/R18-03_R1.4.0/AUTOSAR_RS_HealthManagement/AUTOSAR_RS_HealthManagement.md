Requirements on Health Management for Adaptive

Platform

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_HealthManagement

• Initial release

**Document Title**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 852

**Document Status** Final

**Part of Standard Release** 18-03

2018-03-29 18-03

1 of 13

Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_HealthManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 13

writing from the publisher.

Platform

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-3-1) 4

[3 Acronyms and abbreviations](#page-3-2) 4

[4 Requirements Specification](#page-5-0) 6

[4.1 Functional Overview](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Functional Requirements](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2.1 Supervision functions](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . 7 4.2.2 Mapping of Supervised Entity[s to threads and processes](#page-7-0) 8 [4.2.3 Daisy chaining](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.4 Interaction with other](#page-10-0) functional clusters . . . . . . . 11

[4.3 Non-Functional Requirements \(Qualities\)](#page-10-1) . . . . . . . . . . . . . . . . . 11

[5 Requirements Tracing](#page-12-0) 13

[6 References](#page-12-1) 13

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_HealthManagement

**Table of Contents**

3 of 13

Platform

This document specifies requirements on [Platform Health Management](#page-5-1). [Plat](#page-5-1)[form Health Management](#page-5-1) implements the Platform Health Monitoring on

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-12-2), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-12-2), chapter Support

The glossary below includes acronyms and abbreviations relevant to the specification or implementation of [Health Monitoring](#page-4-0) that are not included in the [\[2,](#page-12-3) AUTOSAR

Alive Counter An independent data resource in context of a Checkpoint to track

Alive Indication An indication of a [Supervised Entity](#page-5-2) to signal its aliveness

<span id="page-3-3"></span>Alive Supervision Mechanism to check the timing constraints of cyclic Supervised

<span id="page-3-4"></span>Checkpoint A point in the control flow of a [Supervised Entity](#page-5-2) where the

— AUTOSAR CONFIDENTIAL —

activity is reported.

and handle its amount of Alive Indications.

by calling a checkpoint used for [Alive Supervision](#page-3-3).

Entities to be within the configured min and max limits.

Document ID 852: AUTOSAR\_RS\_HealthManagement

CM AUTOSAR Adaptive Communication Management DM AUTOSAR Adaptive Diagnostic Management

<span id="page-3-0"></span>**1 Scope of Document**

the AUTOSAR Adaptive Platform.

Traceability.

for Traceability.

glossary].

4 of 13

<span id="page-3-1"></span>**2 Conventions to be used**

<span id="page-3-2"></span>**3 Acronyms and abbreviations**

**Abbreviation: Description:**

SE Supervised Entity

**Acronym: Description:**

PHM Platform Health Management

Platform

and which is a ending point for a particular Transition. It is possible that a Checkpoint is both a Deadline Start Checkpoint and Deadline End Checkpoint - if [Deadline Supervision](#page-4-1) is

the transition from a to a corresponding are within the configured

its two escalation steps (Alive Counter fails the expected amount of Alive Indications (including tolerances) more often than the al-

A Supervision Reference Cycle that ends with a detected deviation (including tolerances) between the Alive Counter and the

least one of Checkpoints is an Initial Checkpoint and there is a path (through Transitions) between any two Checkpoints of the

(sub)system. This might be the Global Supervision Status of an application, the result any test routine or the status reported by a (sub)system (e.g. voltage monitoring, OS kernel, ECU status,

by the supervised software are within the tolerances/limits.

the Global Supervision Status of an application, a Voltage State, an application state, the result of a RAM monitoring algorithm).

ware (Supervised Entity or set of Supervised Entities) is executed in the sequence defined by the programmer (by the developed

Document ID 852: AUTOSAR\_RS\_HealthManagement

and which is a starting point for a particular Transition.

Deadline End Checkpoint A Checkpoint for which [Deadline Supervision](#page-4-1) is configured

Deadline Start Checkpoint A Checkpoint for which [Deadline Supervision](#page-4-1) is configured

<span id="page-4-1"></span>Deadline Supervision Mechanism to check that the timing constraints for execution of

Expired Supervision Cycle A Supervision Cycle where the [Alive Supervision](#page-3-3) has failed

Global Supervision Status Status that summarizes the Local Supervision Status of all Su-

Graph A set of Checkpoints connected through Transitions, where at

<span id="page-4-3"></span>Health Channel Channel providing information about the health status of a

Health Channel Supervision Kind of supervision that checks if the health indicators registered

<span id="page-4-0"></span>Health Monitoring Supervision of the software behaviour for correct timing and se-

<span id="page-4-4"></span>Health Status A set of states that are relevant to the supervised software (e.g.

<span id="page-4-2"></span>Logical Supervision Kind of online supervision of software that checks if the soft-

— AUTOSAR CONFIDENTIAL —

Graph.

...).

quence.

code).

lowed amount of failed reference cycles).

expected amount of Alive Indications.

pervised Entities of a software subsystem.

min and max limits.

chained.

Failed Supervision Reference

Cycle

5 of 13

Platform

Deadline Supervision and Logical Supervision of a single Super-

vised Entity denotes a collection of Checkpoints within an application. There may be zero, one or more Supervised Entities in an application. A Supervised Entity may be instantiated multiple times, in which case each instance is independently supervised.

tity which is updated during each supervision cycle and which is used by the [Alive Supervision](#page-3-3) algorithm to perform the

vised Entity denotes a collection of Checkpoints within a software component. There may be zero, one or more Supervised Entities in a Software Component. A Supervised Entity may be instantiated multiple times, in which case each instance is independently

are mutually exclusive and all Supervised Entities are in the same Supervision Mode. A mode can be e.g. Startup, Shutdown, Low

the [Alive Supervision](#page-3-3) to perform the check of counted Alive

Document ID 852: AUTOSAR\_RS\_HealthManagement

Indications (individually for each Supervised Entity).

Local Supervision Status Status that represents the current result of Alive Supervision,

<span id="page-5-2"></span>Supervised Entity A software entity which is included in the supervision. A Super-

Supervised Entity Identifier An Identifier that identifies uniquely a Supervised Entity within an

Supervision Counter An independent data resource in context of a Supervised En-

Supervision Cycle The time period in which the cyclic [Alive Supervision](#page-3-3) is per-

Supervised Entity A software entity which is included in the supervision. A Super-

<span id="page-5-3"></span>Supervision Mode An overall state of a microcontroller or virtual machine. Modes

Supervision Reference Cycle The amount of Supervision Cycles to be used as reference by

**Table 3.1: Acronyms**

This chapter describes all requirements driving the work to define the [Platform](#page-5-1)

— AUTOSAR CONFIDENTIAL —

check against counted Alive Indications.

vised Entity.

<span id="page-5-1"></span>Platform Health Management [Health Monitoring](#page-4-0) for the Adaptive Platform

Application.

formed.

supervised.

power.

<span id="page-5-0"></span>**4 Requirements Specification**

[Health Management](#page-5-1).

6 of 13

Platform

<span id="page-6-0"></span>**4.1 Functional Overview**

• Standardized interfaces

<span id="page-6-1"></span>**4.2 Functional Requirements**

c*[\(RS\\_Main\\_00330,](#page-12-5) [RS\\_Main\\_00011\)](#page-12-6)*

<span id="page-6-5"></span>c*[\(RS\\_Main\\_00330,](#page-12-5) [RS\\_Main\\_00011\)](#page-12-6)*

Adaptive Platform.

<span id="page-6-2"></span>**4.2.1 Supervision functions**

*Type:* draft

*Type:* draft

*Rationale:*

*Dependencies:*

*Supporting Material:*

*Rationale:*

*Dependencies:*

*Supporting Material:*

7 of 13

See SWS Health Monitoring [\[3\]](#page-12-4) for the overview of the functionality.

[Monitoring](#page-4-0) on Adaptive Platform. This includes:

**C++ interface for the reporting of [Checkpoints](#page-3-4).** d

**C++ interface for the reporting of [Health Channel](#page-4-3).** d

of [Health Channels](#page-4-3).

for the reporting of [Health Channel](#page-4-3).

for the reporting of [Checkpoints](#page-3-4).

be informed when a [Checkpoint](#page-3-4) is reached.

[Supervision](#page-4-1) and [Logical Supervision](#page-4-2).

This document specifies the requirements regarding the realization of the [Health](#page-4-0)

• Mapping of abstract functionalities/concepts defined in Foundation to entities in

<span id="page-6-3"></span>**[RS\_PHM\_00101] [Platform Health Management](#page-5-1) shall provide a standardized**

*Description:* [Platform Health Management](#page-5-1) shall provide a standardized C++ interface

*Use Case:* Reporting of reached code locations for [Alive Supervision](#page-3-3), [Deadline](#page-4-1)

<span id="page-6-4"></span>**[RS\_PHM\_00102] [Platform Health Management](#page-5-1) shall provide a standardized**

*Description:* [Platform Health Management](#page-5-1) shall provide a standardized C++ interface

*Use Case:* Reporting of Global Supervision Status, results of test routines or status of

(sub)systems (e.g. voltage monitoring, OS kernel, ECU status).

— AUTOSAR CONFIDENTIAL —

A [Health Channel](#page-4-3) is a channel for passing external supervision results (e.g. from RAM test, voltage monitoring, ...) to [Platform Health Management](#page-5-1). Therefore [Platform Health Management](#page-5-1) needs to be informed the status

Document ID 852: AUTOSAR\_RS\_HealthManagement

[Checkpoints](#page-3-4) are locations inside the code of [Supervised Entitys](#page-5-2). [Platform Health Management](#page-5-1) checks that these locations are reached in correct time and order. Therefore [Platform Health Management](#page-5-1) needs to

Platform

**[RS\_PHM\_00103] [Platform Health Management](#page-5-1) functionality shall be able to**

PHM functionality shall be able to be available, with respect to the monitored

• library component executed in the context of the monitored process

Local monitoring is necessary within the same process for efficiency reasons. Monitoring is also needed in another process for achieving independence. This means the reporting of checkpoints or reporting of health channel status

• a separate process in the same OS or in the same machine

**be available within the same process and as a separate one.** d

do not cross the boundaries of the OS/VM.

<span id="page-7-0"></span>**4.2.2 Mapping of [Supervised Entitys](#page-5-2) to threads and processes**

**Mode as a tuple of Execution Management states.** d

<span id="page-7-1"></span>**[RS\_PHM\_00104] [Platform Health Management](#page-5-1) shall realize the Supervision**

*Description:* [Platform Health Management](#page-5-1) shall realize the [Supervision Mode](#page-5-3) as a

*Use Case:* Depending on those three states, the behavior of processes is different, so the

<span id="page-7-2"></span>**[RS\_PHM\_00105] [Platform Health Management](#page-5-1) shall support different allocations/distributions of a [Supervised Entity](#page-5-2) through threads and processes.**

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_HealthManagement

supervision functions need to perform differently.

There is no need to specify the abstract [Supervision Mode](#page-5-3) in the configuration or in the standardized interface. [Supervision Mode](#page-5-3) is an abstract concept and it is realized by those three states, so they need to be

tuple <machine state, function group state, application state>.

process, as:

*Type:* draft

*Description:*

*Rationale: Dependencies:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00410\)](#page-12-7)*

*Type:* draft

used.

*Rationale:*

*Dependencies:*

c*[\(RS\\_Main\\_00049\)](#page-12-8)*

*Type:* draft

*Supporting Material:*

d

8 of 13

Platform

[Platform Health Management](#page-5-1) shall support the following Supervised

• A [Supervised Entity](#page-5-2) spread accross different processes

• A [Supervised Entity](#page-5-2) spread across several threads of the same

supervision functionalities or for subfunctions within the same process or thread

• multiple instantiation of the same executable (resulting with several

• multiple instantiation of threads (performing the same action) in an

• services/servers that can be concurrently invoked by different clients.

Document ID 852: AUTOSAR\_RS\_HealthManagement

• static and dynamic libraries executed in different context

• A [Supervised Entity](#page-5-2) belonging to one thread

*Rationale:* Algorithms can be executed in one thread, multiple threads or processes. It must be possible to supervise a whole algorithm.

*Use Case:* Supervision of the global flow of algorithms distributed to multiple threads or

<span id="page-8-0"></span>**[RS\_PHM\_00106] [Platform Health Management](#page-5-1) shall support allocating of**

*Description:* [Platform Health Management](#page-5-1) shall support allocating of multiple [Supervised Entitys](#page-5-2) to the same process or thread *Rationale:* It shall be possible to define separate [Supervised Entitys](#page-5-2) for different

*Use Case:* Separate [Supervised Entitys](#page-5-2) for [Alive Supervision](#page-3-3) and [Logical](#page-4-2)

<span id="page-8-1"></span>**[RS\_PHM\_00107] [Platform Health Management](#page-5-1) shall support multiple in-**

[Platform Health Management](#page-5-1) shall support:

*Rationale:* The [Health Status](#page-4-4) shall be collected and passed between multiple

— AUTOSAR CONFIDENTIAL —

**multiple [Supervised Entitys](#page-5-2) to the same process or thread.** d

[Supervision](#page-4-2) of the same thread.

processes)

executable

instances by daisy chaining.

*Description:*

*Dependencies:*

*Type:* draft

*Dependencies:*

*Supporting Material:*

**stantiation.** d

*Description:*

*Dependencies:*

9 of 13

*Type:* draft

*Supporting Material:*

Entities:

processes.

c*[\(RS\\_Main\\_00410,](#page-12-7) [RS\\_Main\\_00460\)](#page-12-9)*

c*[\(RS\\_Main\\_00501,](#page-12-10) [RS\\_Main\\_00460\)](#page-12-9)*

process

Platform

Collect and validate the [Health Status](#page-4-4) reported by the instance(s) on one or multiple microcontroller(s)/cores by another instance running on a separate

<span id="page-9-1"></span>**[RS\_PHM\_00108] [Platform Health Management](#page-5-1) shall provide a standardized interface between [Platform Health Management](#page-5-1) components used in a daisy**

<span id="page-9-2"></span>**[RS\_PHM\_00109] [Platform Health Management](#page-5-1) shall provide the daisy**

*Description:* [Platform Health Management](#page-5-1) shall provide the daisy chaining

interface over at least ara::com.

instances in a daisy chain.

implementations locally.

[Platform Health Management](#page-5-1) shall provide a standardized interface between [Platform Health Management](#page-5-1) components used in a daisy

The components are possibly provided by different vendors, working on different microcontrollers or virtual machines. On each controller or (virtual) machine a separate instance of [Platform Health Management](#page-5-1) might be used and it should be possible to operate these instances in a daisy chain.

The [Platform Health Management](#page-5-1) is possibly provided by different vendors, working on different microcontrollers or virtual machines. On each controller or (virtual) machine a separate instance of [Platform Health](#page-5-1) [Management](#page-5-1) might be used and it should be possible to operate these

Note: Providing the ara::com is mandatory for each implementation

— AUTOSAR CONFIDENTIAL —

[Platform Health Management](#page-5-1), but it is also possible to add more efficient

Document ID 852: AUTOSAR\_RS\_HealthManagement

controller for safety supervisions.

*Use Case:*

*Supporting Material:*

**chain.** d

*Description:*

*Rationale: Dependencies:*

*Use Case:*

*Supporting Material:*

*Rationale: Dependencies:*

*Use Case:*

*Supporting Material:*

10 of 13

c*[\(RS\\_Main\\_00460\)](#page-12-9)*

<span id="page-9-0"></span>**4.2.3 Daisy chaining**

*Type:* draft

*Type:* draft

chain.

c*[\(RS\\_Main\\_00511,](#page-12-11) [RS\\_Main\\_00190\)](#page-12-12)*

c*[\(RS\\_Main\\_00511,](#page-12-11) [RS\\_Main\\_00190\)](#page-12-12)*

**chaining interface over ara::com.** d

Platform

<span id="page-10-0"></span>**4.2.4 Interaction with other functional clusters**

**Execution Management and State Management.** d

unrecoverable error.

<span id="page-10-1"></span>**4.3 Non-Functional Requirements (Qualities)**

platform implementations.

**ized header file structure for each service.** d

header files.

c*[\(RS\\_Main\\_00011,](#page-12-6) [RS\\_Main\\_00049\)](#page-12-8)*

or application state

*Type:* draft

*Description:*

*Dependencies:*

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00060\)](#page-12-13)*

**respective service.** d

*Type:* draft

*Description:*

*Supporting*

11 of 13

*Supporting Material:*

<span id="page-10-2"></span>**[RS\_PHM\_00110] [Platform Health Management](#page-5-1) shall invoke the interfaces of**

group state or application state.

*Rationale:* Error reactions on failures detected by [Platform Health Management](#page-5-1)

*Use Case:* Restart of a process after [Platform Health Management](#page-5-1) detected an

<span id="page-10-3"></span>**[RS\_PHM\_00001] The [Platform Health Management](#page-5-1) shall provide a standard-**

files which are independent of the underlying implementation.

*Rationale:* The application code shall be reusable for different AUTOSAR Adaptive

*Use Case:* The application developers implement their code against the standardized

<span id="page-10-4"></span>**[RS\_PHM\_00002] The service header files shall define the namespace for the**

*Description:* The service header files shall define the namespace for the respective service

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_HealthManagement

to uniquely identify each service instance.

The [Platform Health Management](#page-5-1) shall provide a standardized header file structure for each service. The application uses the standardized header

[Platform Health Management](#page-5-1) shall invoke the interfaces of Execution Management and State Management in order to request error reactions:

• notification about the need to restart of a process / request to restart it • request to go to another machine state, function group state

• request to reenter properly the current machine state, function

might change the state of an application or require the restart of a process.

Platform

*Rationale:* The application code shall be reusable for different AUTOSAR Adaptive platform implementations and for different vehicle lines.

have its own namespace.

*Use Case:* To avoid conflicts with other applications and other services, each service shall

<span id="page-11-0"></span>**[RS\_PHM\_00003] The [Platform Health Management](#page-5-1) shall define how lan-**

*Description:* The [Platform Health Management](#page-5-1) shall define how language specific

*Use Case:* The Health Management supports C++ language binding and therefore has to

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_HealthManagement

*Rationale:* The [Platform Health Management](#page-5-1) shall support different language

data types, e.g. C++ data types, are derived from modeled data types.

**guage specific data types are derived from modeled data types.** d

define the modeled data types in C++.

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00060\)](#page-12-13)*

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00060\)](#page-12-13)*

*Supporting*

12 of 13

bindings.

*Supporting*

Platform

The following table references the requirements specified in [\[4\]](#page-12-14) and links to the fulfill-

**Feature Description Satisfied by**

Management for running multiple applications

interoperability with non-AUTOSAR software

mode management on Application, ECU and

interface for communication between Applications

<span id="page-12-5"></span>**[RS\_Main\_00330]** No description [\[RS\\_PHM\\_00101\]](#page-6-3)

commonly used by Application Software to support

<span id="page-12-11"></span><span id="page-12-10"></span>**[RS\_Main\_00501]** AUTOSAR shall support redundancy concepts [\[RS\\_PHM\\_00106\]](#page-8-0) **[RS\_Main\_00511]** AUTOSAR shall support virtualization [\[RS\\_PHM\\_00108\]](#page-9-1)

— AUTOSAR CONFIDENTIAL —

Document ID 852: AUTOSAR\_RS\_HealthManagement

<span id="page-12-6"></span>**[RS\_Main\_00011]** AUTOSAR shall support the development of reliable systems

<span id="page-12-13"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized software

<span id="page-12-7"></span>**[RS\_Main\_00410]** AUTOSAR shall provide specifications for routines

sharing and optimization

<span id="page-12-9"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods to organize

<span id="page-12-8"></span>**[RS\_Main\_00049]** AUTOSAR shall provide an Execution

<span id="page-12-12"></span>**[RS\_Main\_00190]** AUTOSAR shall support standardized

System level

AUTOSAR\_TPS\_SystemTemplate

AUTOSAR\_TR\_Glossary

<span id="page-12-4"></span>[3] Specification of Health Monitoring

AUTOSAR\_SWS\_HealthMonitoring

<span id="page-12-0"></span>**5 Requirements Tracing**

ments of these.

<span id="page-12-1"></span>**6 References**

<span id="page-12-2"></span>[1] System Template

<span id="page-12-14"></span>[4] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-12-3"></span>[2] Glossary

13 of 13

Platform

AUTOSAR AP Release 18-03

[\[RS\\_PHM\\_00101\]](#page-6-3) [\[RS\\_PHM\\_00102\]](#page-6-4) [\[RS\\_PHM\\_00110\]](#page-10-2)

[\[RS\\_PHM\\_00104\]](#page-7-1) [\[RS\\_PHM\\_00110\]](#page-10-2)

[\[RS\\_PHM\\_00001\]](#page-10-3) [\[RS\\_PHM\\_00002\]](#page-10-4) [\[RS\\_PHM\\_00003\]](#page-11-0)

[\[RS\\_PHM\\_00108\]](#page-9-1) [\[RS\\_PHM\\_00109\]](#page-9-2)

[\[RS\\_PHM\\_00102\]](#page-6-4)

[\[RS\\_PHM\\_00103\]](#page-6-5) [\[RS\\_PHM\\_00105\]](#page-7-2)

[\[RS\\_PHM\\_00105\]](#page-7-2) [\[RS\\_PHM\\_00106\]](#page-8-0) [\[RS\\_PHM\\_00107\]](#page-8-1)

[\[RS\\_PHM\\_00109\]](#page-9-2)