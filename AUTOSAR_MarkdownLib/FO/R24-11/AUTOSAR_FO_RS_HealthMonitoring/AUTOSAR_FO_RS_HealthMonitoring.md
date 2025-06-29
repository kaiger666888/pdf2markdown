**Document Title** Requirements on Health

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 878

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

Monitoring

**Document Change History**

• No content changes

and Specification Items

with RS\_HM\_09222

RS\_HM\_09235

• Editorial changes

Configuration

• Add requirements for SystemHealthMonitoring

• Editorial changes

published

5

1 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

• Update requirements for SystemHealthMonitoring

• Merged RS\_SAF\_21104 with

• Added Chapter History of Constraints

RS\_HM\_09125 and RS\_SAF\_21105

• Added use case for RS\_HM\_09125 and

• Add requirements for Mode Dependent

• Changed Document Status from Final to

• Move AP specific requirements to RS\_PlatformHealthManagement

4

2 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

• Editorial changes

• Editorial changes

• Editorial changes

• No content changes

• Initial Release

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-03-29 1.5.1

2018-10-31 1.5.0

2018-03-29 1.4.0

2017-12-08 1.3.0

2017-10-27 1.2.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of this document](#page-4-0) 5

[2 How to read this document](#page-5-0) 6

[3 Acronyms and abbreviations](#page-6-0) 7

[4 Functional overview](#page-9-0) 10

[5 Requirements traceability](#page-10-0) 11

[6 Requirements specification](#page-12-0) 13

[7 References](#page-28-0) 29

[A History of Constraints and Specification Items](#page-29-0) 30

[R22-11](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [A.1.1 Added Requirements in R22-11](#page-29-2) . . . . . . . . . . . . . . . . . 30 [A.1.2 Changed Requirements in R22-11](#page-29-3) . . . . . . . . . . . . . . . . 30 [A.1.3 Deleted Requirements in R22-11](#page-29-4) . . . . . . . . . . . . . . . . . 30 [A.1.4 Added Constraints in R22-11](#page-29-5) . . . . . . . . . . . . . . . . . . . 30 [A.1.5 Changed Constraints in R22-11](#page-30-0) . . . . . . . . . . . . . . . . . 31 [A.1.6 Deleted Constraints in R22-11](#page-30-1) . . . . . . . . . . . . . . . . . . 31

[R23-11](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [A.2.1 Added Requirements in R23-11](#page-30-3) . . . . . . . . . . . . . . . . . 31 [A.2.2 Changed Requirements in R23-11](#page-30-4) . . . . . . . . . . . . . . . . 31 [A.2.3 Deleted Requirements in R23-11](#page-30-5) . . . . . . . . . . . . . . . . . 31 [A.2.4 Added Constraints in R23-11](#page-30-6) . . . . . . . . . . . . . . . . . . . 31 [A.2.5 Changed Constraints in R23-11](#page-30-7) . . . . . . . . . . . . . . . . . 31 [A.2.6 Deleted Constraints in R23-11](#page-30-8) . . . . . . . . . . . . . . . . . . 31

[R24-11](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [A.3.1 Added Requirements in R24-11](#page-31-1) . . . . . . . . . . . . . . . . . 32 [A.3.2 Changed Requirements in R24-11](#page-31-2) . . . . . . . . . . . . . . . . 32 [A.3.3 Deleted Requirements in R24-11](#page-31-3) . . . . . . . . . . . . . . . . . 32

[A.1 Change History of this document according to AUTOSAR Release](#page-29-1)

[A.2 Change History of this document according to AUTOSAR Release](#page-30-2)

[A.3 Change History of this document according to AUTOSAR Release](#page-31-0)

4 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

[6.1 Functional requirements](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [6.1.1 Supervision functions](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . 13 [6.1.2 Interface to Supervised Entities](#page-13-0) . . . . . . . . . . . . . . . . . 14 [6.1.3 Features related to supervision functions](#page-15-0) . . . . . . . . . . . . 16 [6.1.4 Features related to support for watchdogs](#page-17-0) . . . . . . . . . . . . 18 [6.1.5 Supported error handling mechanisms](#page-20-0) . . . . . . . . . . . . . 21 [6.1.6 Features related to System Health Monitoring](#page-22-0) . . . . . . . . . 23 [6.2 Non functional requirements](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . 28

[2.1 Conventions to be used](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

**Contents**

<span id="page-4-0"></span>**1 Scope of this document**

release."

ments from this standard.

Health Monitoring]

This document specifies requirements on the Health Monitoring.

Health monitoring has the following error detection functions:

recover from errors detected by the previous supervision functions.

For this release, this document applies to Adaptive Platform only: the alignment with Classic Platform will be done in a subsequent release. The "Applies to" fields in chapter [6](#page-12-0) should be ignored. The alignment with Classic Platform will be done in a subsequent

Health Monitoring is required by [\[1\]](#page-28-1) (under the terms control flow monitoring, external monitoring facility, watchdog, logical monitoring, temporal monitoring, program sequence monitoring) and this specification is supposed to address all relevant require-

1. Alive supervision - checking if Checkpoints happens with a correct frequency

3. Logical supervision - checking for correct sequence of execution of Checkpoints

Health monitoring provides also a configurable error handling mechanism in order to

The Health Supervision is supposed to be implemented by AUTOSAR classic platform and AUTOSAR adaptive platform. It may be implemented by other platforms as well.

The Health Supervision itself is specified in [\[2,](#page-28-2) ASWS Health Monitoring], which specifies the implementation-independent behavior/algorithm of the four supervision functions. System health monitoring allows aggregation and forwarding of health information across several AP/CP or non-AUTOSAR platforms. The specification can be found in [\[2,](#page-28-2) ASWS Health Monitoring] and examples how to use them in [\[3,](#page-28-3) EXP System

5 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

2. Deadline supervision - checking the delta time between two Checkpoints

4. Health status supervision - checking if Health Status information is valid

<span id="page-5-0"></span>**2 How to read this document**

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

6 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

<span id="page-5-1"></span>**2.1 Conventions to be used**

[\[4\]](#page-28-4).

Traceability [\[4\]](#page-28-4).

<span id="page-6-0"></span>**3 Acronyms and abbreviations**

**Abbreviation: Description:**

SE Supervised Entity

**Acronym: Description:**

SHM System Health Monitor

PHM Platform Health Management

glossary].

The glossary below includes acronyms and abbreviations relevant to the specification or implementation of [Health Monitoring](#page-7-0) that are not included in the [\[5,](#page-28-5) AUTOSAR

Alive Counter An independent data resource in context of a Checkpoint to track

Alive Indication An indication of a [Supervised Entity](#page-7-1) to signal its aliveness

<span id="page-6-1"></span>Alive Supervision Mechanism to check the timing constraints of cyclic [Supervised](#page-7-1)

Checkpoint A point in the control flow of a [Supervised Entity](#page-7-1) where the

<span id="page-6-4"></span>Deadline End Checkpoint A Checkpoint for which [Deadline Supervision](#page-6-2) is configured

<span id="page-6-3"></span>Deadline Start Checkpoint A Checkpoint for which [Deadline Supervision](#page-6-2) is configured

<span id="page-6-2"></span>Deadline Supervision Mechanism to check that the timing constraints for execution of

<span id="page-6-5"></span>Elementary Supervision Status Status that represents the current state of an [Alive Supervi-](#page-6-1)

Expired Supervision Cycle A Supervision Cycle where the [Alive Supervision](#page-6-1) has failed

7 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

lowed amount of failed reference cycles).

ured min and max limits.

activity is reported.

chained.

and handle its amount of Alive Indications.

by calling a checkpoint used for [Alive Supervision](#page-6-1).

[Entitys](#page-7-1) to be within the configured min and max limits.

and which is a starting point for a particular Transition.

and which is a ending point for a particular Transition. It is possible that a Checkpoint is both a Deadline Start Checkpoint and Deadline End Checkpoint - if [Deadline Supervision](#page-6-2) is

the transition from a [Deadline Start Checkpoint](#page-6-3) to a corresponding [Deadline End Checkpoint](#page-6-4) are within the config-

[sion](#page-6-1), [Deadline Supervision](#page-6-2) or [Logical Supervision](#page-7-2), based on the evaluation (correct/incorrect) of the supervision.

its two escalation steps (Alive Counter fails the expected amount of Alive Indications (including tolerances) more often than the al-

CM AUTOSAR Adaptive Communication Management DM AUTOSAR Adaptive Diagnostic Management

A Supervision Reference Cycle that ends with a detected deviation (including tolerances) between the Alive Counter and the

rizes the [Local Supervision Status](#page-7-3) of all Supervised Entities. In Adaptive Platform, it is calculated based on a set of [Elementary Supervision Status](#page-6-5) within a single Function

least one of Checkpoints is an Initial Checkpoint and there is a path (through Transitions) between any two Checkpoints of the

(sub)system. This might be the Global Supervision Status of an application, the result any test routine or the status reported by a (sub)system (e.g. voltage monitoring, OS kernel, ECU status,

by the supervised software are within the tolerances/limits.

the Global Supervision Status of an application, a Voltage State, an application state, the result of a RAM monitoring algorithm).

ware (Supervised Entity or set of Supervised Entities) is executed in the sequence defined by the programmer (by the developed

Deadline Supervision and Logical Supervision of a single Super-

in the supervision. A Supervised Entity denotes a collection of Checkpoints within the corresponding software component type. A software component type can include zero, one or more Supervised Entities. A Supervised Entity may be instantiated multiple times, in which case each instance is independently supervised.

expected amount of Alive Indications.

Global Supervision Status Cumulative Supervision Status. In Classic Platform, it summa-

Graph A set of Checkpoints connected through Transitions, where at

Health Channel Channel providing information about the health status of a

Health Channel Supervision Kind of supervision that checks if the health indicators registered

<span id="page-7-0"></span>Health Monitoring Supervision of the software behaviour for correct timing and se-

Health Status A set of states that are relevant to the supervised software (e.g.

<span id="page-7-2"></span>Logical Supervision Kind of online supervision of software that checks if the soft-

<span id="page-7-3"></span>Local Supervision Status Status that represents the current result of Alive Supervision,

<span id="page-7-1"></span>Supervised Entity A whole or part of a software component type which is included

Supervised Entity Identifier An Identifier that identifies uniquely a Supervised Entity within an

8 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

Group.

Graph.

...).

quence.

code).

vised Entity.

Platform Health Management [Health Monitoring](#page-7-0) for the Adaptive Platform

Application.

Failed Supervision Reference

Cycle

tity which is updated during each supervision cycle and which is used by the [Alive Supervision](#page-6-1) algorithm to perform the

of a Function Group (in case of Adaptive Platform). Modes are mutually exclusive. A mode can be e.g. Startup, Shutdown, Low-

the [Alive Supervision](#page-6-1) to perform the check of counted Alive

Indications (individually for each Supervised Entity).

Supervision Counter An independent data resource in context of a Supervised En-

Supervision Cycle The time period in which the cyclic [Alive Supervision](#page-6-1) is per-

Supervision Mode An overall state of a microcontroller or virtual machine or or state

Supervision Reference Cycle The amount of Supervision Cycles to be used as reference by

Local Health Monitor Local Health Monitor gathers health information of the platform on which it is deployed.

**Table 3.1: Acronyms**

9 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

formed.

power.

check against counted Alive Indications.

<span id="page-9-0"></span>**4 Functional overview**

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

10 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

sor or virtual machine, having independent supervision constraints.

The following features are provided by the Health Monitoring:

[\[RS\\_HM\\_09163\]](#page-17-1) [\[RS\\_HM\\_09169\]](#page-21-0) [\[RS\\_HM\\_09222\]](#page-12-4) [\[RS\\_HM\\_09226\]](#page-21-1) [\[RS\\_HM\\_09235\]](#page-13-1) [\[RS\\_HM\\_09237\]](#page-14-0) [\[RS\\_HM\\_09242\]](#page-16-0) [\[RS\\_HM\\_09243\]](#page-16-1) [\[RS\\_HM\\_09244\]](#page-17-2) [\[RS\\_HM\\_09245\]](#page-18-0) [\[RS\\_HM\\_09246\]](#page-18-1) [\[RS\\_HM\\_09247\]](#page-19-0) [\[RS\\_HM\\_09248\]](#page-19-1) [\[RS\\_HM\\_09249\]](#page-27-1) [\[RS\\_HM\\_09253\]](#page-15-1)

[\[RS\\_HM\\_09163\]](#page-17-1) [\[RS\\_HM\\_09169\]](#page-21-0) [\[RS\\_HM\\_09222\]](#page-12-4) [\[RS\\_HM\\_09226\]](#page-21-1) [\[RS\\_HM\\_09235\]](#page-13-1) [\[RS\\_HM\\_09237\]](#page-14-0) [\[RS\\_HM\\_09242\]](#page-16-0) [\[RS\\_HM\\_09243\]](#page-16-1) [\[RS\\_HM\\_09244\]](#page-17-2) [\[RS\\_HM\\_09245\]](#page-18-0) [\[RS\\_HM\\_09246\]](#page-18-1) [\[RS\\_HM\\_09247\]](#page-19-0) [\[RS\\_HM\\_09248\]](#page-19-1) [\[RS\\_HM\\_09249\]](#page-27-1) [\[RS\\_HM\\_09253\]](#page-15-1) [\[RS\\_HM\\_09254\]](#page-13-2) [\[RS\\_HM\\_09257\]](#page-15-2) [\[RS\\_HM\\_09304\]](#page-25-0)

[\[RS\\_HM\\_09163\]](#page-17-1) [\[RS\\_HM\\_09169\]](#page-21-0) [\[RS\\_HM\\_09222\]](#page-12-4) [\[RS\\_HM\\_09226\]](#page-21-1) [\[RS\\_HM\\_09235\]](#page-13-1) [\[RS\\_HM\\_09237\]](#page-14-0) [\[RS\\_HM\\_09242\]](#page-16-0) [\[RS\\_HM\\_09243\]](#page-16-1) [\[RS\\_HM\\_09244\]](#page-17-2) [\[RS\\_HM\\_09245\]](#page-18-0) [\[RS\\_HM\\_09246\]](#page-18-1) [\[RS\\_HM\\_09247\]](#page-19-0) [\[RS\\_HM\\_09248\]](#page-19-1) [\[RS\\_HM\\_09249\]](#page-27-1) [\[RS\\_HM\\_09253\]](#page-15-1) [\[RS\\_HM\\_09254\]](#page-13-2) [\[RS\\_HM\\_09257\]](#page-15-2) [\[RS\\_HM\\_09302\]](#page-23-0) [\[RS\\_HM\\_09308\]](#page-23-1) [\[RS\\_HM\\_09309\]](#page-24-0) [\[RS\\_HM\\_09310\]](#page-24-1)

[\[RS\\_HM\\_09028\]](#page-20-1) [\[RS\\_HM\\_09125\]](#page-12-3) [\[RS\\_HM\\_09159\]](#page-20-2) [\[RS\\_HM\\_09163\]](#page-17-1) [\[RS\\_HM\\_09169\]](#page-21-0) [\[RS\\_HM\\_09222\]](#page-12-4) [\[RS\\_HM\\_09226\]](#page-21-1) [\[RS\\_HM\\_09235\]](#page-13-1) [\[RS\\_HM\\_09237\]](#page-14-0) [\[RS\\_HM\\_09242\]](#page-16-0) [\[RS\\_HM\\_09243\]](#page-16-1) [\[RS\\_HM\\_09244\]](#page-17-2) [\[RS\\_HM\\_09245\]](#page-18-0) [\[RS\\_HM\\_09246\]](#page-18-1) [\[RS\\_HM\\_09247\]](#page-19-0) [\[RS\\_HM\\_09248\]](#page-19-1) [\[RS\\_HM\\_09249\]](#page-27-1) [\[RS\\_HM\\_09253\]](#page-15-1)

[\[RS\\_HM\\_09028\]](#page-20-1) [\[RS\\_HM\\_09169\]](#page-21-0) [\[RS\\_HM\\_09226\]](#page-21-1) [\[RS\\_HM\\_09244\]](#page-17-2) [\[RS\\_HM\\_09245\]](#page-18-0) [\[RS\\_HM\\_09246\]](#page-18-1)

[\[RS\\_HM\\_09254\]](#page-13-2) [\[RS\\_HM\\_09257\]](#page-15-2)

[\[RS\\_HM\\_09300\]](#page-22-1) [\[RS\\_HM\\_09301\]](#page-22-2)

[\[RS\\_HM\\_09254\]](#page-13-2) [\[RS\\_HM\\_09257\]](#page-15-2)

[\[RS\\_HM\\_09247\]](#page-19-0) [\[RS\\_HM\\_09248\]](#page-19-1)

[\[RS\\_HM\\_09304\]](#page-25-0)

[\[RS\\_HM\\_09222\]](#page-12-4)

[\[RS\\_HM\\_09222\]](#page-12-4)

[\[RS\\_HM\\_09222\]](#page-12-4)

[\[RS\\_HM\\_09305\]](#page-26-0)

<span id="page-10-0"></span>**5 Requirements traceability**

<span id="page-10-9"></span>**[RS\_Main\_00280]** Standardized Automotive

<span id="page-10-4"></span>**[RS\_Main\_00340]** AUTOSAR shall support the

analysis

<span id="page-10-8"></span>**[RS\_Main\_00435]** AUTOSAR shall support automotive microcontrollers

<span id="page-10-11"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods

<span id="page-10-5"></span>**[RS\_SAF\_10005]** AUTOSAR shall provide mechanisms

<span id="page-10-6"></span>**[RS\_SAF\_10006]** AUTOSAR shall provide mechanisms

cycle.

<span id="page-10-7"></span>**[RS\_SAF\_10030]** AUTOSAR shall provide mechanisms

and services.

**Requirement Description Satisfied by**

of these.

The following table references the features specified in [\[6\]](#page-28-6) and links to the fulfillments

<span id="page-10-1"></span>**[RS\_Main\_00001]** Real-Time System Software Platform [\[RS\\_HM\\_09028\]](#page-20-1) [\[RS\\_HM\\_09125\]](#page-12-3) [\[RS\\_HM\\_09159\]](#page-20-2)

<span id="page-10-2"></span>**[RS\_Main\_00010]** Safety Mechanisms [\[RS\\_HM\\_09028\]](#page-20-1) [\[RS\\_HM\\_09125\]](#page-12-3) [\[RS\\_HM\\_09159\]](#page-20-2)

<span id="page-10-3"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_HM\\_09028\]](#page-20-1) [\[RS\\_HM\\_09125\]](#page-12-3) [\[RS\\_HM\\_09159\]](#page-20-2)

<span id="page-10-12"></span>**[RS\_Main\_00190]** Non-AUTOSAR Software Integration [\[RS\\_HM\\_09306\]](#page-26-1) [\[RS\\_HM\\_09307\]](#page-27-2)

Communication Protocols

continuous timing requirement

to organize mode management on Application, ECU and System level

<span id="page-10-10"></span>**[RS\_Main\_00653]** Means for Functional Modeling [\[RS\\_HM\\_09303\]](#page-25-1)

to support safe shutdown and termination of applications, software components, basic software modules

to support safe transition of states in a basic software module, software component, application or service life

to support safe program execution.

5

11 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

[\[RS\\_HM\\_09125\]](#page-12-3) [\[RS\\_HM\\_09235\]](#page-13-1)

4

**Table 5.1: Requirements Tracing**

12 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

**Requirement Description Satisfied by**

to detect program execution time

<span id="page-11-0"></span>**[RS\_SAF\_10031]** AUTOSAR shall provide mechanisms

violation

<span id="page-12-0"></span>**6 Requirements specification**

<span id="page-12-4"></span>**[RS\_HM\_09222] Health Monitoring shall provide a Logical Supervision**

reached so that the join is performed

shall be reached so that the join is performed.

<span id="page-12-3"></span>**[RS\_HM\_09125] Health Monitoring shall provide an Alive Supervision**

a Supervised Entity matches specified limits. *Rationale:* To detect if a periodic function is executed periodically according to

[RS\\_SAF\\_10031](#page-11-0)

specification/design.

*Rationale:* To detect if the sequence in the execution is the same as specified/designed.

*Use Case:* Supervision of any software components: application software components or platform components (e.g. execution manager, state manager).

*Upstream requirements:* [RS\\_Main\\_00001,](#page-10-1) [RS\\_Main\\_00010,](#page-10-2) [RS\\_Main\\_00011,](#page-10-3) [RS\\_Main\\_00340,](#page-10-4)

*Description:* Health Monitoring shall check if the frequency of reaching a given Checkpoint in

5

13 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

shall be entered

*Upstream requirements:* [RS\\_Main\\_00001,](#page-10-1) [RS\\_Main\\_00010,](#page-10-2) [RS\\_Main\\_00011,](#page-10-3) [RS\\_Main\\_00340,](#page-10-4) [RS\\_SAF\\_10005,](#page-10-5) [RS\\_SAF\\_10006,](#page-10-6) [RS\\_SAF\\_10030](#page-10-7)

> Health Monitoring shall check if the sequence of Checkpoints in a Supervised Entity at runtime is the same as the one that is specified. This shall include: • start of if/else branch (decision node): exactly one of the code branches shall be entered, the choice is runtime-specific depending on logical condition • end of if/else branch (merge node): exactly one of the branches shall be

> • fork of the flow into concurrent execution (fork node): all concurrent branches

• join of the flow of concurrent execution (join node): all concurrent branches

<span id="page-12-1"></span>**6.1 Functional requirements**

<span id="page-12-2"></span>**6.1.1 Supervision functions**

*Status:* DRAFT

d

*Description:*

*Dependencies:* –

*Supporting Material:*

c

d

*AppliesTo:* CP, AP

–

*Status:* DRAFT

4

*Use Case:* A safety critical application with alive supervision get stuck at some point in

<span id="page-13-1"></span>**[RS\_HM\_09235] Health Monitoring shall provide a Deadline Supervision**

[RS\\_SAF\\_10031](#page-11-0)

Checkpoint never arrives.

*Rationale:* To detect timeouts or loss of deadlines.

the violation.

–

<span id="page-13-0"></span>**6.1.2 Interface to Supervised Entities**

*Status:* DRAFT

**ties to report the currently reached Checkpoint.**

executed on different cores.

*Upstream requirements:* [RS\\_Main\\_00001,](#page-10-1) [RS\\_Main\\_00010,](#page-10-2) [RS\\_Main\\_00011,](#page-10-3) [RS\\_Main\\_00340,](#page-10-4)

<span id="page-13-2"></span>**[RS\_HM\_09254] Health Monitoring shall provide an interface to Supervised Enti-**

*Upstream requirements:* [RS\\_Main\\_00001,](#page-10-1) [RS\\_Main\\_00010,](#page-10-2) [RS\\_Main\\_00011,](#page-10-3) [RS\\_Main\\_00340](#page-10-4)

5

14 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

Health Monitoring shall provide an interface to Supervised Entities to report the currently reached Checkpoint by a Supervised Entity, taking into account that a given code location can be achieved from different processes, threads or

time during execution. HM detects that the supervised application is not alive.

Health Monitoring shall check if the elapsed time between two Checkpoints is within the specified min and max limits, including the detection if the second

A safety critical application is developed to reach specific checkpoints in a defined time window and is suddenly not behaving as intended. PHM detects

*Dependencies:* –

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP, AP

c

d

c

d

*Description:*

*AppliesTo:* CP, AP

–

*Status:* DRAFT

4

<span id="page-14-0"></span>**[RS\_HM\_09237] Health Monitoring shall provide an interface to Supervised Enti-**

*Upstream requirements:* [RS\\_Main\\_00001,](#page-10-1) [RS\\_Main\\_00010,](#page-10-2) [RS\\_Main\\_00011,](#page-10-3) [RS\\_Main\\_00340](#page-10-4)

• current Local Supervision Status of each Supervised Entity

• reason why the last error reactions were performed • upcoming microcontroller or virtual machine reset

This shall be available by notification and by polling.

15 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

Health Monitoring shall provide an interface informing about Supervision State,

• current Global Supervision Status of microcontroller or virtual machine

*Rationale:* This is the only way how an application can report its progress.

*Dependencies:* –

*Use Case:* –

*Supporting Material:*

*Description:*

*Dependencies:* –

*Supporting Material:*

c

*AppliesTo:* CP, AP

–

c

d

*AppliesTo:* CP, AP

–

*Status:* DRAFT

**ties informing them about their Supervision State.**

• which Supervised Entity failed

*Rationale:* Some applications need to know their health/state.

*Use Case:* Reporting of OK/Failed to Supervised Entities.

including:

<span id="page-15-0"></span>**6.1.3 Features related to supervision functions**

**Supervised Entities.**

*Description:*

*Dependencies:* –

*Use Case:*

*Supporting Material:*

c

d

*AppliesTo:* CP, AP

d

*Status:* DRAFT

where

Mode.

Group States.

instances at runtime.

active mode or processes

–

**entity occurences at runtime** *Status:* DRAFT

*Dependencies:* –

*AppliesTo:* CP, AP

Classic Platform.

case of Adaptive Platform.

execution path, other timing.

<span id="page-15-1"></span>**[RS\_HM\_09253] Health Monitoring shall support mode-dependent behavior of**

*Upstream requirements:* [RS\\_Main\\_00001,](#page-10-1) [RS\\_Main\\_00010,](#page-10-2) [RS\\_Main\\_00011,](#page-10-3) [RS\\_Main\\_00340](#page-10-4)

Health Monitoring shall support supervision modes of Supervised entities,

• a Supervised Entity has possibly a different behavior in each Supervision

• a Supervision Mode is shared across all Supervised Entities in case of

• a Supervision Mode is defined as a flat or hierarchical state machine.

*Rationale:* In different modes, a Supervised Entity can have a different behavior, e.g. other

<span id="page-15-2"></span>**[RS\_HM\_09257] Health Monitoring shall support a variable number of supervised**

*Upstream requirements:* [RS\\_Main\\_00001,](#page-10-1) [RS\\_Main\\_00010,](#page-10-2) [RS\\_Main\\_00011,](#page-10-3) [RS\\_Main\\_00340](#page-10-4)

*Rationale:* The number of active supervised entity instances can change depending on the

*Use Case:* Modes or configurations can change at runtime and accordingly the number of active processes and supervised entities changes.

5

16 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

*Description:* Health Monitoring shall support a varying number of supervised entity

• a Supervision mode is shared across multiple Supervised Entity instances in

In "init" mode, the function init() is supervised with its Checkpoints related to the "init" mode. In "run" mode, the run() function is supervised with its Checkpoints related to the "run" mode.In AP, Supervision Modes are derived from Function

4

<span id="page-16-0"></span>**[RS\_HM\_09242] Health Monitoring shall support the supervision within and**

*Upstream requirements:* [RS\\_Main\\_00001,](#page-10-1) [RS\\_Main\\_00010,](#page-10-2) [RS\\_Main\\_00011,](#page-10-3) [RS\\_Main\\_00340](#page-10-4)

*Description:* Health Monitoring shall support the supervision (logical, alive and deadline)

*Rationale:* An application can contain multiple Supervised Entities from which the Global

*Use Case:* Activity chains across several activities, where different activities belong to one

<span id="page-16-1"></span>**[RS\_HM\_09243] Health Monitoring shall support the supervision of concurrent**

*Upstream requirements:* [RS\\_Main\\_00001,](#page-10-1) [RS\\_Main\\_00010,](#page-10-2) [RS\\_Main\\_00011,](#page-10-3) [RS\\_Main\\_00340](#page-10-4)

*Rationale:* Health Monitoring shall work also for systems with parallel and concurrent

17 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

• with parallel/concurrent execution

• executed on multiple cores or CPUs.

*Use Case:* Systems with parallel execution on multi-core processors.

Health Monitoring shall support the supervision of Supervised Entities:

• preempted by other Supervised Entities or by any other software

Supervision Status is calculated

or to different processes.

within one Supervised Entity and across different Supervised Entities.

*Supporting Material:*

c

d

c

d

–

**across Supervised Entities.** *Status:* DRAFT

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Dependencies:* –

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

–

**and parallel Supervised Entities.** *Status:* DRAFT

execution

–

<span id="page-17-1"></span>**[RS\_HM\_09163] Health Monitoring shall provide configurable tolerances for de-**

*Upstream requirements:* [RS\\_Main\\_00001,](#page-10-1) [RS\\_Main\\_00010,](#page-10-2) [RS\\_Main\\_00011,](#page-10-3) [RS\\_Main\\_00340](#page-10-4)

*Description:* Health Monitoring shall provide configurable tolerances for detected errors. *Rationale:* In case of Alive Supervision, a single failure need not trigger error reaction.

This section specifies requirements for support of watchdogs. A watchdog is typically a simple hardware entity that expects a simple certain information within a defined time period. It can also be realized by a more complex system, e.g. by another microcon-

*Upstream requirements:* [RS\\_Main\\_00001,](#page-10-1) [RS\\_Main\\_00010,](#page-10-2) [RS\\_Main\\_00011,](#page-10-3) [RS\\_Main\\_00340,](#page-10-4)

*Description:* Health Monitoring shall support simple timeout watchdogs, i.e. watchdogs that require that specific value(s) are written within a defined timeout.

watchdog and a complex question-answer watchdog).

18 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

Such hardware watchdogs are broadly available. Moreover, systems exist that apply several watchdogs as a redundancy measure (with a simple timeout

<span id="page-17-2"></span>**[RS\_HM\_09244] Health Monitoring shall support timeout watchdogs.**

[RS\\_Main\\_00435](#page-10-8)

**tected errors and configurable delays of error reactions.**

*Status:* DRAFT

*Dependencies:* –

*Use Case:* –

*Supporting Material:*

*AppliesTo:* CP, AP

–

*Status:* DRAFT

<span id="page-17-0"></span>**6.1.4 Features related to support for watchdogs**

d

c

troller.

d

c

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Use Case:* –

*AppliesTo:* CP, AP

–

<span id="page-18-0"></span>**[RS\_HM\_09245] Health Monitoring shall support window watchdogs.**

*Rationale:* Window watchdogs are broadly used in automotive systems.

[RS\\_Main\\_00435](#page-10-8)

[RS\\_Main\\_00435](#page-10-8)

*Rationale:* Using systems with such a watchdog.

*Use Case:* System using a window watchdog

–

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00001,](#page-10-1) [RS\\_Main\\_00010,](#page-10-2) [RS\\_Main\\_00011,](#page-10-3) [RS\\_Main\\_00340,](#page-10-4)

*Description:* Health Monitoring shall support window watchdogs, i.e. where the watchdog

<span id="page-18-1"></span>**[RS\_HM\_09246] Health Monitoring shall support question-answer watchdogs.**

and from the current Health Monitoring results.

serviced correctly and sends out the next question.

19 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

*Upstream requirements:* [RS\\_Main\\_00001,](#page-10-1) [RS\\_Main\\_00010,](#page-10-2) [RS\\_Main\\_00011,](#page-10-3) [RS\\_Main\\_00340,](#page-10-4)

Health Monitoring shall support question-answer watchdogs, i.e. where the response provided to the watchdog depends on question from the watchdog

The question-answer watchdog provides a random value as question, which is used as a seed to the Health Monitoring. The result of the supervision - the signature - is returned to the external watchdog as answer. Only if the answer is sent in time and matches the expected response, the external watchdog is

requires a correct value to be written within a defined min/max time window.

*Status:* DRAFT

*Dependencies:* –

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

*AppliesTo:* CP, AP

–

*AppliesTo:* CP, AP

d

c

d

<span id="page-19-0"></span>**[RS\_HM\_09247] Health Monitoring shall support modes of the hardware watch-**

*Upstream requirements:* [RS\\_Main\\_00001,](#page-10-1) [RS\\_Main\\_00010,](#page-10-2) [RS\\_Main\\_00011,](#page-10-3) [RS\\_Main\\_00340,](#page-10-4)

<span id="page-19-1"></span>**[RS\_HM\_09248] Health Monitoring shall support different watchdog realizations.**

*Upstream requirements:* [RS\\_Main\\_00001,](#page-10-1) [RS\\_Main\\_00010,](#page-10-2) [RS\\_Main\\_00011,](#page-10-3) [RS\\_Main\\_00340,](#page-10-4)

• internal hardware watchdog (in the microcontroller)

20 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

• an application on a separate microcontroller

*Rationale:* Different watchdog realizations already exist on the market.

Health Monitoring shall support different watchdog realizations, including, but

Health Monitoring shall support hardware watchdog modes, where by hardware watchdog mode it is meant the set of defined hardware options like current

[RS\\_Main\\_00435](#page-10-8)

[RS\\_Main\\_00435](#page-10-8)

• external hardware watchdog • separate dedicated chip (ASIC)

not limited to:

*Rationale:* A watchdog can provide modes like: normal, low, off, sleep.

timeout value.

**dogs.**

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* –

*Use Case:* –

*Supporting Material:*

c

*AppliesTo:* CP, AP

–

*Dependencies:* –

*Use Case:* –

*AppliesTo:* CP, AP

–

*Status:* DRAFT

d

c

d

*Status:* DRAFT

<span id="page-20-1"></span>**[RS\_HM\_09028] Health Monitoring shall support multiple watchdogs**

type, with the same or different configuration.

[RS\\_Main\\_00435](#page-10-8)

*Upstream requirements:* [RS\\_Main\\_00001,](#page-10-1) [RS\\_Main\\_00010,](#page-10-2) [RS\\_Main\\_00011,](#page-10-3) [RS\\_Main\\_00340,](#page-10-4)

*Description:* Health Monitoring shall support multiple watchdogs, of the same or different

<span id="page-20-2"></span>**[RS\_HM\_09159] Health Monitoring shall be able to report supervision errors.**

*Upstream requirements:* [RS\\_Main\\_00001,](#page-10-1) [RS\\_Main\\_00010,](#page-10-2) [RS\\_Main\\_00011,](#page-10-3) [RS\\_Main\\_00340](#page-10-4)

*Description:* As a possible error reaction, Health Monitoring shall report supervision errors, providing information on what kind of error was detected. *Rationale:* Reporting of errors is needed so that they can be logged and analyzed or so

21 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

Reporting that a Supervised Entity violated its Alive Supervision, but still within limits. Reporting that the entire microcontroller is in such a bad state that it needs to be reset. Handling of the error reported by Health Monitoring by

that a centralized error reaction can take place.

*Rationale:* There are microprocesors including both an internal and an external watchdog for monitoring the system, as a redundancy mechanism.

> In case the internal watchdog uses the same clock as the CPU, then due to the usage of the same clock, the internal watchdog doesn't recognize the "hang-up" of a system. To achieve a higher robustness an external watchdog is used too.

*Status:* DRAFT

*Dependencies:* –

*Use Case:*

*Supporting Material:*

c

d

*AppliesTo:* CP, AP

–

*Status:* DRAFT

*Dependencies:* –

*Use Case:*

*Supporting Material:*

c

*AppliesTo:* CP, AP

others.

–

<span id="page-20-0"></span>**6.1.5 Supported error handling mechanisms**

d

<span id="page-21-1"></span>**[RS\_HM\_09226] Health Monitoring shall be able to wrongly trigger the serviced**

*Upstream requirements:* [RS\\_Main\\_00001,](#page-10-1) [RS\\_Main\\_00010,](#page-10-2) [RS\\_Main\\_00011,](#page-10-3) [RS\\_Main\\_00340,](#page-10-4)

*Description:* As a possible error reaction, Health Monitoring shall be able to wrongly trigger

Typical error reaction provided by hardware watchdogs is a quick reset of the

• Immediate generation of a wrong trigger/notification to the watchdog (timeout

microprocessor. A typical wrong triggering of watchdogs includes: • Immediate generation of a answer to a question (in case of a

• Generation of no answer (timeout watchdog and window watchdog)

As a possible error reaction, Health Monitoring shall trigger microcontroller

Health Monitoring can perform to recover from the faulty system state.

• Clean microcontroller reset (e.g. with closing all services, closing sockets)

<span id="page-21-0"></span>**[RS\_HM\_09169] Health Monitoring shall be able to trigger microcontroller reset.**

*Upstream requirements:* [RS\\_Main\\_00001,](#page-10-1) [RS\\_Main\\_00010,](#page-10-2) [RS\\_Main\\_00011,](#page-10-3) [RS\\_Main\\_00340,](#page-10-4)

*Rationale:* Apart from wrong triggering of watchdog, this is the second main reaction that

*Use Case:* Health manager requesting machine state manager to perform the reset.

22 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

[RS\\_Main\\_00435](#page-10-8)

the serviced watchdogs.

*Rationale:* In order to provide a quick reset of the microprocessor.

question-answer watchdog)

[RS\\_Main\\_00435](#page-10-8)

reset, including, but not limited to:

• Quick microcontroller reset.

watchdog and window watchdog)

**watchdogs.**

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Dependencies:* –

*AppliesTo:* CP, AP

–

c

d

*AppliesTo:* CP, AP

–

*Status:* DRAFT

d

*Status:* DRAFT

<span id="page-22-0"></span>**6.1.6 Features related to System Health Monitoring**

standardized service event.

**dardized service events** *Status:* DRAFT

d

*Rationale:*

*Use Case:*

*Supporting Material:*

**monitors**

c

d

*Dependencies:* –

*AppliesTo:* FO, CP, AP

*Status:* DRAFT

*Dependencies:* –

*Use Case:*

*Supporting Material:*

c

*AppliesTo:* FO, CP, AP

*Upstream requirements:* [RS\\_Main\\_00280](#page-10-9)

*Upstream requirements:* [RS\\_Main\\_00280](#page-10-9)

<span id="page-22-1"></span>**[RS\_HM\_09300] System Health Monitor shall transmit Health Indicators as stan-**

*Description:* Health Indicator transmission shall be done in a standardized way as part of a

E.g. feature HAD is spread over multiple platforms (AP, CP and

<span id="page-22-2"></span>**[RS\_HM\_09301] SHM shall receive relevant health information from local health**

*Description:* SHM shall provide an interface to receive Health Indicators and Health Information through various communication mechanisms. *Rationale:* Received information is used to determine Health Indicators on System Level,

SHM needs to support information reception.

determined by Platform Health Management.

Non-AUTOSAR). SHM determines Health Indicator and transmits it over standardized Health Indicator event to components using feature HAD.

Feature HAD is spread over multiple platforms (AP, CP and Non-AUTOSAR).

SHM needs health information of those platforms for Health Indicator determination. Health Information can e.g. include Supervision States

23 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

used on platform level for error recovery/degradation

Health Indicators shall be provided as kind of Health of Service/Subsystem in a platform agnostic standardized way to other modules/platforms so they can be

<span id="page-23-0"></span>**[RS\_HM\_09302] Communication between SHM and local health monitors shall**

*Description:* Communication between SHM and Local Health Monitors shall be E2E

*Use Case:* Unreliable transmission of health information could trigger unnecessary

*Rationale:* Exchanged data will be used for safety critical decisions and shall be protected

<span id="page-23-1"></span>**[RS\_HM\_09308] Communication between SHM instances shall be E2E protected**

*Description:* Communication between SHM instances shall be E2E protected so that it is

*Use Case:* Unreliable transmission of health information could trigger unnecessary

*Rationale:* Exchanged data will be used for safety critical decisions and shall be protected

24 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

protected so that it is reliable.

against communication errors.

against communication errors.

degradation strategies.

degradation strategies.

**be E2E protected**

*Dependencies:* –

*Supporting Material:*

*AppliesTo:* FO, CP, AP

*Status:* DRAFT

*Dependencies:* –

*Supporting Material:*

*AppliesTo:* FO, CP, AP

*Upstream requirements:* [RS\\_Main\\_00011](#page-10-3)

reliable.

d

c

d

c

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00011](#page-10-3)

<span id="page-24-0"></span>**[RS\_HM\_09309] Cyclic communication between SHM and local health monitors**

*Description:* Cyclic exchange between local health monitors and SHM is necessary for

<span id="page-24-1"></span>**[RS\_HM\_09310] Cyclic communication between SHM instances shall be used for**

25 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

*Description:* Cyclic exchange between SHM instances is necessary for aliveness

It is important to detect a failed platform or SHM instance. If communication is configured with fixed cycle times, a failed sender can be detected on the receiver side by using the regularly exchanged health information as a

It is important to detect a failed platform or SHM instance. If communication is configured with fixed cycle times, a failed sender can be detected on the receiver side by using the regularly exchanged health information as a

**shall be used for aliveness checks**

*Upstream requirements:* [RS\\_Main\\_00011](#page-10-3)

aliveness determination

heartbeat signal.

*Status:* DRAFT

d

c

d

c

*Rationale:*

*Use Case: Supporting Material:*

*Dependencies:* –

*AppliesTo:* FO, CP, AP

*Rationale:*

*Use Case: Supporting Material:*

*Dependencies:* –

**aliveness checks**

*AppliesTo:* FO, CP, AP

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00011](#page-10-3)

determination

heartbeat signal.

<span id="page-25-1"></span>**[RS\_HM\_09303] SHM shall be platform agnostic**

influence this decision.

<span id="page-25-0"></span>**[RS\_HM\_09304] SHM shall determine Health Indicators.**

*Description:* SHM shall determine Health Indicators as indicators describing whether

*Rationale:* Health Indicators on System Level are needed for fail-degraded systems.

26 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

*Upstream requirements:* [RS\\_Main\\_00010,](#page-10-2) [RS\\_Main\\_00460](#page-10-11)

*Description:* SHM shall be realizable on AP, CP and Non-AUTOSAR platforms.

Integration of SHM is project specific and shall provide maximum flexibility where to deploy SHM as different safety considerations like ASIL levels may

Multiple SHM instances are deployed in E/E system. Depending on safety needs (ASIL level) they may be deployed on CP,AP and Non-AUTOSAR

nominal system performance is met and if system degradations are possible.

Automated Driving System has redundant channels. Health Indicator can be used by platforms to react on failure of one channel by activating the redundant

*Status:* DRAFT

d

*Rationale:*

*Use Case:*

*Supporting Material:*

c

d

c

*Dependencies:* –

*AppliesTo:* FO, CP, AP

*Status:* DRAFT

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*AppliesTo:* FO, CP, AP

channel.

*Upstream requirements:* [RS\\_Main\\_00653](#page-10-10)

platform.

<span id="page-26-0"></span>**[RS\_HM\_09305] SHM should support redundancy concepts**

*Description:* SHM should be implemented with redundancy mechanisms

*Use Case:* Multiple SHM instances for fail-operational behavior

*Rationale:* SHM is a single point of failure for highly safety critical functionality and therefore should be implemented in a redundant way.

<span id="page-26-1"></span>**[RS\_HM\_09306] SHM shall be able to interact with Non-AUTOSAR software plat-**

*Description:* Information exchange with Non-AUTOSAR platforms in order to receive and

relevant and needed for System Health Analysis.

27 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

When looking at System Health there is no rationale for restricting it to only AUTOSAR platforms and inclusion of e.g. health information from GENIVI

Automated Driving system uses Non-AUTOSAR platform to implement

User-feedback for switching from L3 to L2 functionality. User feedback is safety

provide Health Indicators is required.

platforms could be safety relevant

*Status:* DRAFT

*Dependencies:* –

*Supporting Material:*

*AppliesTo:* FO, CP, AP

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00190](#page-10-12)

d

c

d

**forms**

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

*AppliesTo:* FO, CP, AP

*Upstream requirements:* [RS\\_Main\\_00010](#page-10-2)

<span id="page-27-2"></span>**[RS\_HM\_09307] SHM shall be configurable within Abstract Platform Description**

*Description:* SHM can use abstract interface description provided by Abstract Platform

*Rationale:* Using abstract description of SHM is good way of modeling platform agnostic

<span id="page-27-1"></span>**[RS\_HM\_09249] Health Monitoring shall support building safety-related systems.**

*Upstream requirements:* [RS\\_Main\\_00001,](#page-10-1) [RS\\_Main\\_00010,](#page-10-2) [RS\\_Main\\_00011,](#page-10-3) [RS\\_Main\\_00340](#page-10-4)

*Description:* Health Monitoring shall support building safety-related systems compliant to

*Rationale:* Health Monitoring shall not prevent but facilitate the implementation of safe

28 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

systems compliant with ISO 26262.

**information**

*Dependencies:* –

*Supporting Material:*

*AppliesTo:* FO, CP, AP

d

c

d

c

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00190](#page-10-12)

Description.

*Use Case:* E/E system using different platforms.

<span id="page-27-0"></span>**6.2 Non functional requirements**

ISO 26262.

*Use Case:* Building driving assistance systems.

[\[1,](#page-28-1) ISO 26262]

*Status:* DRAFT

*Dependencies:* –

*Supporting Material:*

*AppliesTo:* CP, AP

behavior with AP and CP.

<span id="page-28-0"></span>**7 References**

<https://www.iso.org>

<span id="page-28-4"></span>[4] Standardization Template

<span id="page-28-6"></span>[6] Main Requirements

<span id="page-28-5"></span>[5] Glossary

<span id="page-28-2"></span>[2] Specification of Health Monitoring

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_RS\_Main

AUTOSAR\_FO\_ASWS\_HealthMonitoring

AUTOSAR\_FO\_EXP\_SystemHealthMonitoring

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-28-3"></span>[3] Explanation of System Health Monitoring

<span id="page-28-1"></span>[1] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

29 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

<span id="page-29-0"></span>**A History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

[\[RS\\_HM\\_09125\]](#page-12-3) Health Monitoring shall provide an Alive Supervision

[\[RS\\_HM\\_09222\]](#page-12-4) Health Monitoring shall provide a Logical Supervision

[\[RS\\_HM\\_09235\]](#page-13-1) Health Monitoring shall provide a Deadline Supervision

service events

[\[RS\\_HM\\_09303\]](#page-25-1) SHM shall be platform agnostic

<span id="page-29-4"></span>**A.1.3 Deleted Requirements in R22-11**

<span id="page-29-5"></span>**A.1.4 Added Constraints in R22-11**

[\[RS\\_HM\\_09169\]](#page-21-0) Health Monitoring shall be able to trigger microcontroller reset.

[\[RS\\_HM\\_09249\]](#page-27-1) Health Monitoring shall support building safety-related systems.

[\[RS\\_HM\\_09226\]](#page-21-1) Health Monitoring shall be able to wrongly trigger the serviced watchdogs.

**Table A.1: Changed Requirements in R22-11**

30 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

System Health Monitor shall transmit Health Indicators as standardized

**lease R22-11**

**Number Heading**

[\[RS\\_HM\\_09300\]](#page-22-1)

none

none

none

<span id="page-29-2"></span>**A.1.1 Added Requirements in R22-11**

<span id="page-29-3"></span>**A.1.2 Changed Requirements in R22-11**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-29-1"></span>**A.1 Change History of this document according to AUTOSAR Re-**

<span id="page-30-0"></span>**A.1.5 Changed Constraints in R22-11**

<span id="page-30-1"></span>**A.1.6 Deleted Constraints in R22-11**

<span id="page-30-3"></span>**A.2.1 Added Requirements in R23-11**

<span id="page-30-4"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-30-5"></span>**A.2.3 Deleted Requirements in R23-11**

<span id="page-30-6"></span>**A.2.4 Added Constraints in R23-11**

<span id="page-30-7"></span>**A.2.5 Changed Constraints in R23-11**

<span id="page-30-8"></span>**A.2.6 Deleted Constraints in R23-11**

**lease R23-11**

<span id="page-30-2"></span>**A.2 Change History of this document according to AUTOSAR Re-**

31 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

none

none

none

none

none

none

none

none

<span id="page-31-0"></span>**A.3 Change History of this document according to AUTOSAR Re-**

32 of 32 Document ID 878: AUTOSAR\_FO\_RS\_HealthMonitoring

**lease R24-11**

none

none

none

<span id="page-31-1"></span>**A.3.1 Added Requirements in R24-11**

<span id="page-31-2"></span>**A.3.2 Changed Requirements in R24-11**

<span id="page-31-3"></span>**A.3.3 Deleted Requirements in R24-11**