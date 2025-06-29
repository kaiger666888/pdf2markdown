• Move AP specific requirements to RS\_PlatformHealthManagement

• Changed Document Status from

• Add requirements for

• Editorial changes

• Editorial changes

• Editorial changes

• Editorial changes

• No content changes

• Initial Release

1 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring

Final to published

SystemHealthMonitoring

**Document Title** Requirements on Health

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-31 1.5.0

2018-03-29 1.4.0

2017-12-08 1.3.0

2017-10-27 1.2.0

**Document Identification No** 878

Monitoring

**Document Change History**

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of this document](#page-3-0) 4

[2 How to read this document](#page-4-0) 5

[3 Acronyms and abbreviations](#page-5-0) 6

[4 Functional overview](#page-8-0) 9

[5 Requirements traceability](#page-9-0) 10

[6 Requirements specification](#page-12-0) 13

[7 References](#page-27-0) 28

3 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring

[6.1 Functional requirements](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [6.1.1 Supervision functions](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . 13 [6.1.2 Interface to Supervised Entities](#page-13-0) . . . . . . . . . . . . . . . . 14 [6.1.3 Features related to supervision functions](#page-14-0) . . . . . . . . . . . 15 [6.1.4 Features related to support for watchdogs](#page-17-0) . . . . . . . . . . . 18 [6.1.5 Supported error handling mechanisms](#page-19-0) . . . . . . . . . . . . 20 [6.1.6 Features related to System Health Monitoring](#page-21-0) . . . . . . . . 22 [6.2 Non functional requirements](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . 27

[2.1 Conventions to be used](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Table of Contents**

<span id="page-3-0"></span>**1 Scope of this document**

release."

ments from this standard.

Health Monitoring]

This document specifies requirements on the Health Monitoring.

Health monitoring has the following error detection functions:

recover from errors detected by the previous supervision functions.

For this release, this document applies to Adaptive Platform only: the alignment with Classic Platform will be done in a subsequent release. The "Applies to" fields in chapter [6](#page-12-0) should be ignored. The alignment with Classic Platform will be done in a subsequent

Health Monitoring is required by [\[1\]](#page-27-1) (under the terms control flow monitoring, external monitoring facility, watchdog, logical monitoring, temporal monitoring, program sequence monitoring) and this specification is supposed to address all relevant require-

1. Alive supervision - checking if Checkpoints happens with a correct frequency

3. Logical supervision - checking for correct sequence of execution of Checkpoints

Health monitoring provides also a configurable error handling mechanism in order to

The Health Supervision is supposed to be implemented by AUTOSAR classic platform and AUTOSAR adaptive platform. It may be implemented by other platforms as well.

The Health Supervision itself is specified in [\[2,](#page-27-2) ASWS Health Monitoring], which specifies the implementation-independent behavior/algorithm of the four supervision functions. System health monitoring allows aggregation and forwarding of health information across several AP/CP or non-AUTOSAR platforms. The specification can be found in [\[2,](#page-27-2) ASWS Health Monitoring] and examples how to use them in [\[3,](#page-27-3) EXP System

4 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring

2. Deadline supervision - checking the delta time between two Checkpoints

4. Health status supervision - checking if Health Status information is valid

<span id="page-4-0"></span>**2 How to read this document**

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

5 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring

<span id="page-4-1"></span>**2.1 Conventions to be used**

[\[4\]](#page-27-4).

Traceability [\[4\]](#page-27-4).

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

**Abbreviation: Description:**

SE Supervised Entity

**Acronym: Description:**

Failed Supervision Reference

Cycle

SHM System Health Monitor

PHM Platform Health Management

glossary].

The glossary below includes acronyms and abbreviations relevant to the specification or implementation of [Health Monitoring](#page-6-0) that are not included in the [\[5,](#page-27-5) AUTOSAR

Alive Counter An independent data resource in context of a Checkpoint to track

Alive Indication An indication of a [Supervised Entity](#page-6-1) to signal its aliveness

<span id="page-5-1"></span>Alive Supervision Mechanism to check the timing constraints of cyclic [Supervised](#page-6-1)

Checkpoint A point in the control flow of a [Supervised Entity](#page-6-1) where the

<span id="page-5-4"></span>Deadline End Checkpoint A Checkpoint for which [Deadline Supervision](#page-5-2) is configured

<span id="page-5-3"></span>Deadline Start Checkpoint A Checkpoint for which [Deadline Supervision](#page-5-2) is configured

<span id="page-5-2"></span>Deadline Supervision Mechanism to check that the timing constraints for execution of

Expired Supervision Cycle A Supervision Cycle where the [Alive Supervision](#page-5-1) has failed

6 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring

lowed amount of failed reference cycles).

expected amount of Alive Indications.

ured min and max limits.

activity is reported.

chained.

and handle its amount of Alive Indications.

by calling a checkpoint used for [Alive Supervision](#page-5-1).

[Entitys](#page-6-1) to be within the configured min and max limits.

and which is a starting point for a particular Transition.

and which is a ending point for a particular Transition. It is possible that a Checkpoint is both a Deadline Start Checkpoint and Deadline End Checkpoint - if [Deadline Supervision](#page-5-2) is

the transition from a [Deadline Start Checkpoint](#page-5-3) to a corresponding [Deadline End Checkpoint](#page-5-4) are within the config-

its two escalation steps (Alive Counter fails the expected amount of Alive Indications (including tolerances) more often than the al-

A Supervision Reference Cycle that ends with a detected deviation (including tolerances) between the Alive Counter and the

CM AUTOSAR Adaptive Communication Management DM AUTOSAR Adaptive Diagnostic Management

Global Supervision Status Status that summarizes the Local Supervision Status of all Su-

Graph A set of Checkpoints connected through Transitions, where at

Health Channel Channel providing information about the health status of a

Health Channel Supervision Kind of supervision that checks if the health indicators registered

<span id="page-6-0"></span>Health Monitoring Supervision of the software behaviour for correct timing and se-

Health Status A set of states that are relevant to the supervised software (e.g.

Logical Supervision Kind of online supervision of software that checks if the soft-

Local Supervision Status Status that represents the current result of Alive Supervision,

<span id="page-6-1"></span>Supervised Entity A whole or part of a software component type which is included

Supervised Entity Identifier An Identifier that identifies uniquely a Supervised Entity within an

Supervision Counter An independent data resource in context of a Supervised En-

Supervision Cycle The time period in which the cyclic [Alive Supervision](#page-5-1) is per-

7 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring

check against counted Alive Indications.

Graph.

...).

quence.

code).

vised Entity.

Platform Health Management [Health Monitoring](#page-6-0) for the Adaptive Platform

Application.

formed.

pervised Entities of a software subsystem.

least one of Checkpoints is an Initial Checkpoint and there is a path (through Transitions) between any two Checkpoints of the

(sub)system. This might be the Global Supervision Status of an application, the result any test routine or the status reported by a (sub)system (e.g. voltage monitoring, OS kernel, ECU status,

by the supervised software are within the tolerances/limits.

the Global Supervision Status of an application, a Voltage State, an application state, the result of a RAM monitoring algorithm).

ware (Supervised Entity or set of Supervised Entities) is executed in the sequence defined by the programmer (by the developed

Deadline Supervision and Logical Supervision of a single Super-

in the supervision. A Supervised Entity denotes a collection of Checkpoints within the corresponding software component type. A software component type can include zero, one or more Supervised Entities. A Supervised Entity may be instantiated multiple times, in which case each instance is independently supervised.

tity which is updated during each supervision cycle and which is used by the [Alive Supervision](#page-5-1) algorithm to perform the

are mutually exclusive and all Supervised Entities are in the same Supervision Mode. A mode can be e.g. Startup, Shutdown, Low

the [Alive Supervision](#page-5-1) to perform the check of counted Alive

Indications (individually for each Supervised Entity).

Supervision Mode An overall state of a microcontroller or virtual machine. Modes

Supervision Reference Cycle The amount of Supervision Cycles to be used as reference by

Local Health Monitor Local Health Monitor gathers health information of the platform on which it is deployed.

**Table 3.1: Acronyms**

8 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring

power.

<span id="page-8-0"></span>**4 Functional overview**

(health supervision).

or subsystems.

tiple instantiation.

ponents depending on mode.

4. Support for multiple hardware watchdogs.

5. Support for several error handling mechanisms.

The Health Monitoring is intended to supervise the execution of supervised entities with respect to timing constraints (alive and deadline supervision) and with respect to the required sequence of execution (logical supervision) and with respect to their health

The Health Monitoring can be performed on supervised entities, which can be any software components or groups of software components or Adaptive Applications.

The supervision results, as well as the output of other monitors (e. g. Voltage monitor) can be used to create HealthIndicators, which give an overall health status for features

1. Supervision of multiple individual supervised entities located on the microproces-

2. Support for parallel and concurrent execution of supervised entities and for mul-

3. Support for different modes of operation, with different behavior of software com-

9 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring

sor or virtual machine, having independent supervision constraints.

The following features are provided by the Health Monitoring:

<span id="page-9-0"></span>**5 Requirements traceability**

of these.

The following table references the features specified in [\[6\]](#page-27-6) and links to the fulfillments

10 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring

**Feature Description Satisfied by**

<span id="page-9-1"></span>**[RS\_Main\_00001]** AUTOSAR shall provide a software platform for embedded real-time systems

<span id="page-9-2"></span>**[RS\_Main\_00010]** AUTOSAR shall support the development of safety

related systems

AUTOSAR FO R20-11

[\[RS\\_HM\\_09028\]](#page-19-1) [\[RS\\_HM\\_09125\]](#page-12-3) [\[RS\\_HM\\_09159\]](#page-19-2) [\[RS\\_HM\\_09163\]](#page-16-0) [\[RS\\_HM\\_09169\]](#page-20-0) [\[RS\\_HM\\_09222\]](#page-12-4) [\[RS\\_HM\\_09226\]](#page-20-1) [\[RS\\_HM\\_09235\]](#page-13-1) [\[RS\\_HM\\_09237\]](#page-14-1) [\[RS\\_HM\\_09242\]](#page-15-0) [\[RS\\_HM\\_09243\]](#page-16-1) [\[RS\\_HM\\_09244\]](#page-17-1) [\[RS\\_HM\\_09245\]](#page-17-2) [\[RS\\_HM\\_09246\]](#page-17-3) [\[RS\\_HM\\_09247\]](#page-18-0) [\[RS\\_HM\\_09248\]](#page-18-1) [\[RS\\_HM\\_09249\]](#page-26-1) [\[RS\\_HM\\_09253\]](#page-14-2) [\[RS\\_HM\\_09254\]](#page-13-2) [\[RS\\_HM\\_09256\]](#page-15-1)

[\[RS\\_HM\\_09028\]](#page-19-1) [\[RS\\_HM\\_09125\]](#page-12-3) [\[RS\\_HM\\_09159\]](#page-19-2) [\[RS\\_HM\\_09163\]](#page-16-0) [\[RS\\_HM\\_09169\]](#page-20-0) [\[RS\\_HM\\_09222\]](#page-12-4) [\[RS\\_HM\\_09226\]](#page-20-1) [\[RS\\_HM\\_09235\]](#page-13-1) [\[RS\\_HM\\_09237\]](#page-14-1) [\[RS\\_HM\\_09242\]](#page-15-0) [\[RS\\_HM\\_09243\]](#page-16-1) [\[RS\\_HM\\_09244\]](#page-17-1) [\[RS\\_HM\\_09245\]](#page-17-2) [\[RS\\_HM\\_09246\]](#page-17-3) [\[RS\\_HM\\_09247\]](#page-18-0) [\[RS\\_HM\\_09248\]](#page-18-1) [\[RS\\_HM\\_09249\]](#page-26-1) [\[RS\\_HM\\_09253\]](#page-14-2) [\[RS\\_HM\\_09254\]](#page-13-2) [\[RS\\_HM\\_09256\]](#page-15-1) [\[RS\\_HM\\_09304\]](#page-24-0) [\[RS\\_HM\\_09305\]](#page-24-1)

<span id="page-10-0"></span>**[RS\_Main\_00011]** AUTOSAR shall support the development of reliable systems

<span id="page-10-2"></span>**[RS\_Main\_00140]** AUTOSAR shall provide network independent

Classic platforms

<span id="page-10-5"></span>**[RS\_Main\_00190]** AUTOSAR shall support standardized

<span id="page-10-4"></span>**[RS\_Main\_00161]** AUTOSAR shall provide a unified way to describe

<span id="page-10-3"></span>**[RS\_Main\_00280]** AUTOSAR shall support standardized automotive communication protocols

<span id="page-10-1"></span>**[RS\_Main\_00340]** AUTOSAR shall support the continuous timing requirement analysis

communication mechanisms for applications

interoperability with non-AUTOSAR software

11 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring

software systems deployed to Adaptive and / or

AUTOSAR FO R20-11

[\[RS\\_HM\\_09028\]](#page-19-1) [\[RS\\_HM\\_09125\]](#page-12-3) [\[RS\\_HM\\_09159\]](#page-19-2) [\[RS\\_HM\\_09163\]](#page-16-0) [\[RS\\_HM\\_09169\]](#page-20-0) [\[RS\\_HM\\_09222\]](#page-12-4) [\[RS\\_HM\\_09226\]](#page-20-1) [\[RS\\_HM\\_09235\]](#page-13-1) [\[RS\\_HM\\_09237\]](#page-14-1) [\[RS\\_HM\\_09242\]](#page-15-0) [\[RS\\_HM\\_09243\]](#page-16-1) [\[RS\\_HM\\_09244\]](#page-17-1) [\[RS\\_HM\\_09245\]](#page-17-2) [\[RS\\_HM\\_09246\]](#page-17-3) [\[RS\\_HM\\_09247\]](#page-18-0) [\[RS\\_HM\\_09248\]](#page-18-1) [\[RS\\_HM\\_09249\]](#page-26-1) [\[RS\\_HM\\_09253\]](#page-14-2) [\[RS\\_HM\\_09254\]](#page-13-2) [\[RS\\_HM\\_09256\]](#page-15-1) [\[RS\\_HM\\_09302\]](#page-22-0) [\[RS\\_HM\\_09308\]](#page-22-1) [\[RS\\_HM\\_09309\]](#page-23-0) [\[RS\\_HM\\_09310\]](#page-23-1)

[\[RS\\_HM\\_09300\]](#page-21-1)

[\[RS\\_HM\\_09303\]](#page-24-2)

[\[RS\\_HM\\_09306\]](#page-25-0) [\[RS\\_HM\\_09307\]](#page-25-1)

[\[RS\\_HM\\_09301\]](#page-21-2)

[\[RS\\_HM\\_09028\]](#page-19-1) [\[RS\\_HM\\_09125\]](#page-12-3) [\[RS\\_HM\\_09159\]](#page-19-2) [\[RS\\_HM\\_09163\]](#page-16-0) [\[RS\\_HM\\_09169\]](#page-20-0) [\[RS\\_HM\\_09222\]](#page-12-4) [\[RS\\_HM\\_09226\]](#page-20-1) [\[RS\\_HM\\_09235\]](#page-13-1) [\[RS\\_HM\\_09237\]](#page-14-1) [\[RS\\_HM\\_09242\]](#page-15-0) [\[RS\\_HM\\_09243\]](#page-16-1) [\[RS\\_HM\\_09244\]](#page-17-1) [\[RS\\_HM\\_09245\]](#page-17-2) [\[RS\\_HM\\_09246\]](#page-17-3) [\[RS\\_HM\\_09247\]](#page-18-0) [\[RS\\_HM\\_09248\]](#page-18-1) [\[RS\\_HM\\_09249\]](#page-26-1) [\[RS\\_HM\\_09253\]](#page-14-2) [\[RS\\_HM\\_09254\]](#page-13-2) [\[RS\\_HM\\_09256\]](#page-15-1)

<span id="page-11-3"></span>**[RS\_Main\_00435]** AUTOSAR shall support automotive microcontrollers

System level

in case it fails.

services.

services.

reset in case it fails.

<span id="page-11-6"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods to organize

<span id="page-11-7"></span>**[RS\_SAF\_21101]** Platform Health Management shall inherit at least

<span id="page-11-4"></span>**[RS\_SAF\_21102]** Platform Health Management shall supervise the

<span id="page-11-5"></span>**[RS\_SAF\_21103]** Platform Health Management shall supervise the

<span id="page-11-1"></span>**[RS\_SAF\_21104]** Platform Health Management shall monitor the

<span id="page-11-0"></span>**[RS\_SAF\_21105]** Platform Health Management shall monitor the

<span id="page-11-2"></span>**[RS\_SAF\_21106]** Platform Health Management shall monitor that

that is running on the platform.

mode management on Application, ECU and

the highest safety integrity level from any Process

State Management and triggers a watchdog reset

Execution Management and triggers a watchdog

aliveness of safety relevant applications and

control flow of safety relevant applications and

the duration between the checkpoints of safety relevant applications and services are within the minimum and maximum configured time limits.

12 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring

AUTOSAR FO R20-11

[\[RS\\_HM\\_09028\]](#page-19-1) [\[RS\\_HM\\_09169\]](#page-20-0) [\[RS\\_HM\\_09226\]](#page-20-1) [\[RS\\_HM\\_09244\]](#page-17-1) [\[RS\\_HM\\_09245\]](#page-17-2) [\[RS\\_HM\\_09246\]](#page-17-3) [\[RS\\_HM\\_09247\]](#page-18-0) [\[RS\\_HM\\_09248\]](#page-18-1)

[\[RS\\_HM\\_09304\]](#page-24-0)

[\[RS\\_HM\\_09249\]](#page-26-1)

[\[RS\\_HM\\_09169\]](#page-20-0) [\[RS\\_HM\\_09226\]](#page-20-1)

[\[RS\\_HM\\_09169\]](#page-20-0) [\[RS\\_HM\\_09226\]](#page-20-1)

[\[RS\\_HM\\_09125\]](#page-12-3)

[\[RS\\_HM\\_09222\]](#page-12-4)

[\[RS\\_HM\\_09235\]](#page-13-1)

<span id="page-12-0"></span>**6 Requirements specification**

condition

<span id="page-12-4"></span>**[RS\_HM\_09222]**{DRAFT} **Health Monitoring shall provide a Logical Supervision**

reached so that the join is performed

*Rationale:* To detect if the sequence in the execution is the same as specified/designed.

*Use Case:* Supervision of any software components: application software components or platform components (e.g. execution manager, state manager).

c*[\(RS\\_Main\\_00001,](#page-9-1) [RS\\_Main\\_00010,](#page-9-2) [RS\\_Main\\_00011,](#page-10-0) [RS\\_Main\\_00340,](#page-10-1) [RS\\_SAF\\_-](#page-11-0)*

<span id="page-12-3"></span>**[RS\_HM\_09125]**{DRAFT} **Health Monitoring shall provide an Alive Supervision** d

*Description:* Health Monitoring shall check if the frequency of reaching a given Checkpoint in

5

13 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring

a Supervised Entity matches specified limits. *Rationale:* To detect if a periodic function is executed periodically according to

specification/design.

branches shall be entered

Health Monitoring shall check if the sequence of Checkpoints in a Supervised Entity at runtime is the same as the one that is specified. This shall include:

• start of if/else branch (decision node): exactly one of the code branches shall be entered, the choice is runtime-specific depending on logical

• end of if/else branch (merge node): exactly one of the branches shall be

• fork of the flow into concurrent execution (fork node): all concurrent

• join of the flow of concurrent execution (join node): all concurrent branches shall be reached so that the join is performed.

<span id="page-12-1"></span>**6.1 Functional requirements**

<span id="page-12-2"></span>**6.1.1 Supervision functions**

*Type:* draft

*Description:*

*Dependencies:* –

*Supporting Material:*

*[21105\)](#page-11-0)*

*AppliesTo:* CP, AP

*Type:* draft

*Dependencies:* –

*AppliesTo:* CP, AP

–

d

4

c*[\(RS\\_Main\\_00001,](#page-9-1) [RS\\_Main\\_00010,](#page-9-2) [RS\\_Main\\_00011,](#page-10-0) [RS\\_Main\\_00340,](#page-10-1) [RS\\_SAF\\_-](#page-11-1)*

<span id="page-13-1"></span>**[RS\_HM\_09235]**{DRAFT} **Health Monitoring shall provide a Deadline Supervision**

c*[\(RS\\_Main\\_00001,](#page-9-1) [RS\\_Main\\_00010,](#page-9-2) [RS\\_Main\\_00011,](#page-10-0) [RS\\_Main\\_00340,](#page-10-1) [RS\\_SAF\\_-](#page-11-2)*

<span id="page-13-2"></span>**[RS\_HM\_09254]**{DRAFT} **Health Monitoring shall provide an interface to Super-**

14 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring

Health Monitoring shall provide an interface to Supervised Entities to report the currently reached Checkpoint by a Supervised Entity, taking into account that a given code location can be achieved from different processes, threads or

**vised Entities to report the currently reached Checkpoint.** d

executed on different cores.

*Rationale:* This is the only way how an application can report its progress.

Health Monitoring shall check if the elapsed time between two Checkpoints is within the specified min and max limits, including the detection if the second

*Use Case:* –

*Type:* draft

*Dependencies:* –

*Use Case:* –

*Type:* draft

*Dependencies:* –

*Use Case:* –

*AppliesTo:* CP, AP

–

*Description:*

*Supporting Material:*

*AppliesTo:* CP, AP

–

<span id="page-13-0"></span>**6.1.2 Interface to Supervised Entities**

*Description:*

*Supporting Material:*

*[21106\)](#page-11-2)*

–

Checkpoint never arrives.

*Rationale:* To detect timeouts or loss of deadlines.

*Supporting Material:*

*[21104\)](#page-11-1)*

d

c*[\(RS\\_Main\\_00001,](#page-9-1) [RS\\_Main\\_00010,](#page-9-2) [RS\\_Main\\_00011,](#page-10-0) [RS\\_Main\\_00340\)](#page-10-1)*

**vised Entities informing them about their Supervision State.** d

• which Supervised Entity failed

*Rationale:* Some applications need to know their health/state.

*Use Case:* Reporting of OK/Failed to Supervised Entities.

<span id="page-14-0"></span>**6.1.3 Features related to supervision functions**

where

*Type:* draft

including:

*Description:*

*Dependencies:* –

*Supporting Material:*

*AppliesTo:* CP, AP

*Type:* draft

*Description:*

–

<span id="page-14-1"></span>**[RS\_HM\_09237]**{DRAFT} **Health Monitoring shall provide an interface to Super-**

Health Monitoring shall provide an interface informing about Supervision State,

• current Global Supervision Status of microcontroller or virtual machine

• current Local Supervision Status of each Supervised Entity

• reason why the last error reactions were performed • upcoming microcontroller or virtual machine reset

This shall be available by notification and by polling.

c*[\(RS\\_Main\\_00001,](#page-9-1) [RS\\_Main\\_00010,](#page-9-2) [RS\\_Main\\_00011,](#page-10-0) [RS\\_Main\\_00340\)](#page-10-1)*

**tions between Checkpoints belonging different Supervision Modes.** d

Supervision Mode

execution path, other timing.

<span id="page-14-2"></span>**[RS\_HM\_09253]**{DRAFT} **Health Monitoring shall support mode-dependent behavior of Supervised Entities and it shall support the supervision on the transi-**

Health Monitoring shall support supervision modes of Supervised entities,

• a Supervised Entity has possibly a different behavior in each

• a Supervision Mode is shared across all Supervised Entities

*Rationale:* In different modes, a Supervised Entity can have a different behavior, e.g. other

5

15 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring

• a Supervision Mode is defined as a flat or hierarchical state machine.

4

<span id="page-15-1"></span>**[RS\_HM\_09256]**{DRAFT} **Health Monitoring shall support a variable number of**

*Rationale:* The number of active supervised entity instances can change depending on the

*Use Case:* Modes or configurations can change at runtime and accordingly the number of active processes and supervised entities changes.

<span id="page-15-0"></span>**[RS\_HM\_09242]**{DRAFT} **Health Monitoring shall support the supervision within**

*Description:* Health Monitoring shall support the supervision (logical, alive and deadline)

*Rationale:* An application can contain multiple Supervised Entities from which the Global

*Use Case:* Activity chains across several activities, where different activities belong to one

5

16 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring

within one Supervised Entity and across different Supervised Entities.

of Execution Management.

c*[\(RS\\_Main\\_00001,](#page-9-1) [RS\\_Main\\_00010,](#page-9-2) [RS\\_Main\\_00011,](#page-10-0) [RS\\_Main\\_00340\)](#page-10-1)*

*Description:* Health Monitoring shall support a varying number of supervised entity

c*[\(RS\\_Main\\_00001,](#page-9-1) [RS\\_Main\\_00010,](#page-9-2) [RS\\_Main\\_00011,](#page-10-0) [RS\\_Main\\_00340\)](#page-10-1)*

Supervision Status is calculated

or to different processes.

In "init" mode, the function init() is supervised with its Checkpoints related to the "init" mode. In "run" mode, the run() function is supervised with its Checkpoints related to the "run" mode. The Supervision Modes are realized in AP as states

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*AppliesTo:* CP, AP

*Type:* draft

*Dependencies:* –

*Supporting Material:*

*AppliesTo:* CP, AP

–

**and across Supervised Entities.** d

*Type:* draft

*Dependencies:* –

*AppliesTo:* CP, AP

–

**supervised entity occurences at runtime** d

instances at runtime.

active mode or processes

4

<span id="page-16-1"></span>**[RS\_HM\_09243]**{DRAFT} **Health Monitoring shall support the supervision of**

Health Monitoring shall support the supervision of Supervised Entities:

• preempted by other Supervised Entities or by any other software

c*[\(RS\\_Main\\_00001,](#page-9-1) [RS\\_Main\\_00010,](#page-9-2) [RS\\_Main\\_00011,](#page-10-0) [RS\\_Main\\_00340\)](#page-10-1)*

• with parallel/concurrent execution

• executed on multiple cores or CPUs.

*Use Case:* Systems with parallel execution on multi-core processors.

c*[\(RS\\_Main\\_00001,](#page-9-1) [RS\\_Main\\_00010,](#page-9-2) [RS\\_Main\\_00011,](#page-10-0) [RS\\_Main\\_00340\)](#page-10-1)*

**ances for detected errors and configurable delays of error reactions.** d

configurable delays of error reactions.

recovery actions, e.g. to the reset.

<span id="page-16-0"></span>**[RS\_HM\_09163]**{DRAFT} **Health Monitoring shall provide configurable toler-**

*Description:* Health Monitoring shall provide configurable tolerances for detected errors and

*Rationale:* Giving the time to the whole software to prepare properly to the upcoming

c*[\(RS\\_Main\\_00001,](#page-9-1) [RS\\_Main\\_00010,](#page-9-2) [RS\\_Main\\_00011,](#page-10-0) [RS\\_Main\\_00340\)](#page-10-1)*

17 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring

*Rationale:* Health Monitoring shall work also for systems with parallel and concurrent

*Supporting Material:*

*Type:* draft

*Dependencies:* –

*AppliesTo:* CP, AP

*Type:* draft

*Dependencies:* –

*Use Case:* –

*Supporting Material:*

*AppliesTo:* CP, AP

–

*Description:*

*Supporting Material:*

–

**concurrent and parallel Supervised Entities.** d

execution

–

<span id="page-17-0"></span>**6.1.4 Features related to support for watchdogs**

troller.

*Rationale:*

*Supporting Material:*

*[00435\)](#page-11-3)*

*Type:* draft

*Dependencies:* –

*Use Case:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

**watchdogs.** d

*[00435\)](#page-11-3)*

*AppliesTo:* CP, AP

*Use Case:* System using a window watchdog

–

*AppliesTo:* CP, AP

–

This section specifies requirements for support of watchdogs. A watchdog is typically a simple hardware entity that expects a simple certain information within a defined time period. It can also be realized by a more complex system, e.g. by another microcon-

<span id="page-17-1"></span>**[RS\_HM\_09244]**{DRAFT} **Health Monitoring shall support timeout watchdogs.** d

*Description:* Health Monitoring shall support simple timeout watchdogs, i.e. watchdogs that require that specific value(s) are written within a defined timeout.

watchdog and a complex question-answer watchdog).

c*[\(RS\\_Main\\_00001,](#page-9-1) [RS\\_Main\\_00010,](#page-9-2) [RS\\_Main\\_00011,](#page-10-0) [RS\\_Main\\_00340,](#page-10-1) [RS\\_Main\\_-](#page-11-3)*

<span id="page-17-2"></span>**[RS\_HM\_09245]**{DRAFT} **Health Monitoring shall support window watchdogs.** d

*Description:* Health Monitoring shall support window watchdogs, i.e. where the watchdog

c*[\(RS\\_Main\\_00001,](#page-9-1) [RS\\_Main\\_00010,](#page-9-2) [RS\\_Main\\_00011,](#page-10-0) [RS\\_Main\\_00340,](#page-10-1) [RS\\_Main\\_-](#page-11-3)*

<span id="page-17-3"></span>**[RS\_HM\_09246]**{DRAFT} **Health Monitoring shall support question-answer**

18 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring

*Rationale:* Window watchdogs are broadly used in automotive systems.

requires a correct value to be written within a defined min/max time window.

Such hardware watchdogs are broadly available. Moreover, systems exist that apply several watchdogs as a redundancy measure (with a simple timeout

Health Monitoring shall support question-answer watchdogs, i.e. where the response provided to the watchdog depends on question from the watchdog

The question-answer watchdog provides a random value as question, which is used as a seed to the Health Monitoring. The result of the supervision - the signature - is returned to the external watchdog as answer. Only if the answer is sent in time and matches the expected response, the external watchdog is

Health Monitoring shall support hardware watchdog modes, where by hardware watchdog mode it is meant the set of defined hardware options like current

and from the current Health Monitoring results.

serviced correctly and sends out the next question.

c*[\(RS\\_Main\\_00001,](#page-9-1) [RS\\_Main\\_00010,](#page-9-2) [RS\\_Main\\_00011,](#page-10-0) [RS\\_Main\\_00340,](#page-10-1) [RS\\_Main\\_-](#page-11-3)*

<span id="page-18-0"></span>**[RS\_HM\_09247]**{DRAFT} **Health Monitoring shall support modes of the hardware**

c*[\(RS\\_Main\\_00001,](#page-9-1) [RS\\_Main\\_00010,](#page-9-2) [RS\\_Main\\_00011,](#page-10-0) [RS\\_Main\\_00340,](#page-10-1) [RS\\_Main\\_-](#page-11-3)*

<span id="page-18-1"></span>**[RS\_HM\_09248]**{DRAFT} **Health Monitoring shall support different watchdog re-**

5

19 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring

*Rationale:* Using systems with such a watchdog.

*Type:* draft

*Dependencies:* –

*AppliesTo:* CP, AP

–

timeout value.

*Rationale:* A watchdog can provide modes like: normal, low, off, sleep.

*Description:*

*Use Case:*

*Supporting Material:*

**watchdogs.** d

*Description:*

*Supporting Material:*

**alizations.** d

*Type:* draft

*[00435\)](#page-11-3)*

*Type:* draft

*Dependencies:* –

*Use Case:* –

*AppliesTo:* CP, AP

–

*[00435\)](#page-11-3)*

4

• internal hardware watchdog (in the microcontroller)

• an application on a separate microcontroller

c*[\(RS\\_Main\\_00001,](#page-9-1) [RS\\_Main\\_00010,](#page-9-2) [RS\\_Main\\_00011,](#page-10-0) [RS\\_Main\\_00340,](#page-10-1) [RS\\_Main\\_-](#page-11-3)*

<span id="page-19-1"></span>**[RS\_HM\_09028]**{DRAFT} **Health Monitoring shall support multiple watchdogs** d

*Description:* Health Monitoring shall support multiple watchdogs, of the same or different

*Rationale:* There are microprocesors including both an internal and an external watchdog for monitoring the system, as a redundancy mechanism.

c*[\(RS\\_Main\\_00001,](#page-9-1) [RS\\_Main\\_00010,](#page-9-2) [RS\\_Main\\_00011,](#page-10-0) [RS\\_Main\\_00340,](#page-10-1) [RS\\_Main\\_-](#page-11-3)*

<span id="page-19-2"></span>**[RS\_HM\_09159]**{DRAFT} **Health Monitoring shall be able to report supervision**

20 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring

In case the internal watchdog uses the same clock as the CPU, then due to the usage of the same clock, the internal watchdog doesn't recognize the "hang-up" of a system. To achieve a higher robustness an external watchdog is used too.

type, with the same or different configuration.

• external hardware watchdog • separate dedicated chip (ASIC)

*Rationale:* Different watchdog realizations already exist on the market.

Health Monitoring shall support different watchdog realizations, including, but

*Description:*

*Dependencies:* –

*Use Case:* –

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*[00435\)](#page-11-3)*

**errors.** d

*AppliesTo:* CP, AP

–

<span id="page-19-0"></span>**6.1.5 Supported error handling mechanisms**

*Supporting Material:*

*[00435\)](#page-11-3)*

*AppliesTo:* CP, AP

–

not limited to:

*Description:* As a possible error reaction, Health Monitoring shall report supervision errors, providing information on what kind of error was detected. *Rationale:* Reporting of errors is needed so that they can be logged and analyzed or so

> Reporting that a Supervised Entity violated its Alive Supervision, but still within limits. Reporting that the entire microcontroller is in such a bad state that it needs to be reset. Handling of the error reported by Health Monitoring by

that a centralized error reaction can take place.

c*[\(RS\\_Main\\_00001,](#page-9-1) [RS\\_Main\\_00010,](#page-9-2) [RS\\_Main\\_00011,](#page-10-0) [RS\\_Main\\_00340\)](#page-10-1)*

the serviced watchdogs.

*Rationale:* In order to provide a quick reset of the microprocessor.

question-answer watchdog)

<span id="page-20-1"></span>**[RS\_HM\_09226]**{DRAFT} **Health Monitoring shall be able to wrongly trigger the**

*Description:* As a possible error reaction, Health Monitoring shall be able to wrongly trigger

(timeout watchdog and window watchdog)

c*[\(RS\\_Main\\_00001,](#page-9-1) [RS\\_Main\\_00010,](#page-9-2) [RS\\_Main\\_00011,](#page-10-0) [RS\\_Main\\_00340,](#page-10-1) [RS\\_Main\\_-](#page-11-3)*

<span id="page-20-0"></span>**[RS\_HM\_09169]**{DRAFT} **Health Monitoring shall be able to trigger microcon-**

21 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring

Typical error reaction provided by hardware watchdogs is a quick reset of the

• Immediate generation of a wrong trigger/notification to the watchdog

• Generation of no answer (timeout watchdog and window watchdog)

microprocessor. A typical wrong triggering of watchdogs includes: • Immediate generation of a answer to a question (in case of a

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*AppliesTo:* CP, AP

**serviced watchdogs.** d

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

**troller reset.** d

*AppliesTo:* CP, AP

–

*[00435,](#page-11-3) [RS\\_SAF\\_21102,](#page-11-4) [RS\\_SAF\\_21103\)](#page-11-5)*

others.

–

As a possible error reaction, Health Monitoring shall trigger microcontroller

• Clean microcontroller reset (e.g. with closing all services, closing

Health Monitoring can perform to recover from the faulty system state.

reset, including, but not limited to:

• Quick microcontroller reset.

*Rationale:* Apart from wrong triggering of watchdog, this is the second main reaction that

*Use Case:* Health manager requesting machine state manager to perform the reset.

c*[\(RS\\_Main\\_00001,](#page-9-1) [RS\\_Main\\_00010,](#page-9-2) [RS\\_Main\\_00011,](#page-10-0) [RS\\_Main\\_00340,](#page-10-1) [RS\\_Main\\_-](#page-11-3)*

<span id="page-21-1"></span>**[RS\_HM\_09300]**{DRAFT} **System Health Monitor shall transmit Health Indicators**

*Description:* Health Indicator transmission shall be done in a standardized way as part of a

E.g. feature HAD is spread over multiple platforms (AP, CP and

<span id="page-21-2"></span>**[RS\_HM\_09301]**{DRAFT} **SHM shall receive relevant health information from lo-**

22 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring

Non-AUTOSAR). SHM determines Health Indicator and transmits it over standardized Health Indicator field to components using feature HAD.

used on platform level for error recovery/degradation

Health Indicators shall be provided as kind of Health of Service/Subsystem in a platform agnostic standardized way to other modules/platforms so they can be

sockets)

*Type:* draft

*Dependencies:* –

*AppliesTo:* CP, AP

–

**as standardized service fields** d

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00140\)](#page-10-2)*

**cal health monitors** d

*AppliesTo:* FO, CP, AP

*Rationale:*

*Use Case:*

*Supporting Material:*

*[00435,](#page-11-3) [RS\\_SAF\\_21102,](#page-11-4) [RS\\_SAF\\_21103\)](#page-11-5)*

<span id="page-21-0"></span>**6.1.6 Features related to System Health Monitoring**

standardized service field.

*Description:*

*Supporting Material:*

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00280\)](#page-10-3)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-10-0)*

*Type:* draft

reliable.

*Supporting Material:*

**protected** d

*AppliesTo:* FO, CP, AP

*AppliesTo:* FO, CP, AP

**tors shall be E2E protected** d

*Description:* SHM shall provide an interface to receive Health Indicators and Health Information through various communication mechanisms. *Rationale:* Received information is used to determine Health Indicators on System Level,

Feature HAD is spread over multiple platforms (AP, CP and Non-AUTOSAR).

SHM needs health information of those platforms for Health Indicator determination. Health Information can e.g. include Supervision States

<span id="page-22-0"></span>**[RS\_HM\_09302]**{DRAFT} **Communication between SHM and local health moni-**

*Rationale:* Exchanged data will be used for safety critical decisions and shall be protected

<span id="page-22-1"></span>**[RS\_HM\_09308]**{DRAFT} **Communication between SHM instances shall be E2E**

*Description:* Communication between SHM instances shall be E2E protected so that it is

*Rationale:* Exchanged data will be used for safety critical decisions and shall be protected

5

23 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring

*Description:* Communication between SHM and Local Health Monitors shall be E2E

*Use Case:* Unreliable transmission of health information could trigger unnecessary

protected so that it is reliable.

against communication errors.

against communication errors.

degradation strategies.

SHM needs to support information reception.

determined by Platform Health Management.

4

<span id="page-23-0"></span>**[RS\_HM\_09309]**{DRAFT} **Cyclic communication between SHM and local health**

<span id="page-23-1"></span>**[RS\_HM\_09310]**{DRAFT} **Cyclic communication between SHM instances shall be**

5

24 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring

*Description:* Cyclic exchange between SHM instances is necessary for aliveness

It is important to detect a failed platform or SHM instance. If communication is configured with fixed cycle times, a failed sender can be detected on the receiver side by using the regularly exchanged health information as a

It is important to detect a failed platform or SHM instance. If communication is configured with fixed cycle times, a failed sender can be detected on the receiver side by using the regularly exchanged health information as a

*Description:* Cyclic exchange between local health monitors and SHM is necessary for

*Use Case:* Unreliable transmission of health information could trigger unnecessary

degradation strategies.

**monitors shall be used for aliveness checks** d

heartbeat signal.

determination

heartbeat signal.

aliveness determination

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-10-0)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-10-0)*

*AppliesTo:* FO, CP, AP

**used for aliveness checks** d

*Type:* draft

*Dependencies:* –

*AppliesTo:* FO, CP, AP

*Supporting Material:*

*Rationale:*

*Use Case: Supporting Material:*

*Rationale:*

*Use Case:*

*AppliesTo:* FO, CP, AP

4

Integration of SHM is project specific and shall provide maximum flexibility where to deploy SHM as different safety considerations like ASIL levels may

Multiple SHM instances are deployed in E/E system. Depending on safety needs (ASIL level) they may be deployed on CP,AP and Non-AUTOSAR

nominal system performance is met and if system degradations are possible.

Automated Driving System has redundant channels. Health Indicator can be used by platforms to react on failure of one channel by activating the redundant

<span id="page-24-2"></span>**[RS\_HM\_09303]**{DRAFT} **SHM shall be platform agnostic** d

influence this decision.

platform.

*Description:* SHM shall be realizable on AP, CP and Non-AUTOSAR platforms.

<span id="page-24-0"></span>**[RS\_HM\_09304]**{DRAFT} **SHM shall determine Health Indicators.** d

*Description:* SHM shall determine Health Indicators as indicators describing whether

*Rationale:* Health Indicators on System Level are needed for fail-degraded systems.

<span id="page-24-1"></span>**[RS\_HM\_09305]**{DRAFT} **SHM should support redundancy concepts** d

25 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00011\)](#page-10-0)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00161\)](#page-10-4)*

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*AppliesTo:* FO, CP, AP

channel.

c*[\(RS\\_Main\\_00010,](#page-9-2) [RS\\_Main\\_00460\)](#page-11-6)*

*AppliesTo:* FO, CP, AP

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00010\)](#page-9-2)*

**ware platforms** d

*Rationale:*

*Use Case:*

*Supporting Material:*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00190\)](#page-10-5)*

**scription information** d

*Type:* draft

*Dependencies:* –

Description.

behavior with AP and CP.

*AppliesTo:* FO, CP, AP

*Supporting Material:*

*AppliesTo:* FO, CP, AP

*Description:* SHM should be implemented with redundancy mechanisms

*Use Case:* Multiple SHM instances for fail-operational behavior

*Rationale:* SHM is a single point of failure for highly safety critical functionality and therefore should be implemented in a redundant way.

<span id="page-25-0"></span>**[RS\_HM\_09306]**{DRAFT} **SHM shall be able to interact with Non-AUTOSAR soft-**

*Description:* Information exchange with Non-AUTOSAR platforms in order to receive and

relevant and needed for System Health Analysis.

<span id="page-25-1"></span>**[RS\_HM\_09307]**{DRAFT} **SHM shall be configurable within Abstract Platform De-**

*Description:* SHM can use abstract interface description provided by Abstract Platform

*Rationale:* Using abstract description of SHM is good way of modeling platform agnostic

5

26 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring

When looking at System Health there is no rationale for restricting it to only AUTOSAR platforms and inclusion of e.g. health information from GENIVI

Automated Driving system uses Non-AUTOSAR platform to implement

User-feedback for switching from L3 to L2 functionality. User feedback is safety

provide Health Indicators is required.

platforms could be safety relevant

4

<span id="page-26-1"></span>**[RS\_HM\_09249]**{DRAFT} **Health Monitoring shall support building safety-related**

*Description:* Health Monitoring shall support building safety-related systems compliant to

*Rationale:* Health Monitoring shall not prevent but facilitate the implementation of safe

c*[\(RS\\_Main\\_00001,](#page-9-1) [RS\\_Main\\_00010,](#page-9-2) [RS\\_Main\\_00011,](#page-10-0) [RS\\_Main\\_00340,](#page-10-1) [RS\\_SAF\\_-](#page-11-7)*

27 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring

systems compliant with ISO 26262.

*AppliesTo:* FO, CP, AP

*Supporting Material:*

**systems.** d

*Type:* draft

*Dependencies:* –

*Supporting Material:*

*[21101\)](#page-11-7)*

*AppliesTo:* CP, AP

c*[\(RS\\_Main\\_00190\)](#page-10-5)*

*Use Case:* E/E system using different platforms.

<span id="page-26-0"></span>**6.2 Non functional requirements**

ISO 26262.

*Use Case:* Building driving assistance systems.

[\[1,](#page-27-1) ISO 26262]

<span id="page-27-0"></span>**7 References**

<http://www.iso.org>

<span id="page-27-4"></span>[4] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-27-6"></span>[6] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-27-5"></span>[5] Glossary

<span id="page-27-2"></span>[2] Specification of Health Monitoring

AUTOSAR\_ASWS\_HealthMonitoring

<span id="page-27-3"></span>[3] Explanation of System Health Monitoring AUTOSAR\_EXP\_SystemHealthMonitoring

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-27-1"></span>[1] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

28 of 28 Document ID 878: AUTOSAR\_RS\_HealthMonitoring