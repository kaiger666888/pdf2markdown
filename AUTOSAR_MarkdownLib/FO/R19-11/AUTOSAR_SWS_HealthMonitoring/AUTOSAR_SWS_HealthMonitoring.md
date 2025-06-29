• Clarifications in specification of

• Deleted parameter "'number of

• Removed SWS\_HM\_00071 • Changed Document Status from

instances"' from HealthChannel and

supervisions

SupervisedEntity

Final to published

SWS\_HM\_00461

requirements

trace items

status

— AUTOSAR CONFIDENTIAL —

• Updated acronyms table

• Added chapter with not applicable

• Updated traceability to requirements

• Added API for retrieving supervision

• Moved figures out of requirement

• Clarified error recovery actions • Modified parameter configuration

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

• Several editorial changes

• Initial release as "draft"

• Added SWS\_HM\_00460 and

of RS Health Monitoring

**Document Title** Specification of Health

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Part of Standard Release** R19-11

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-29 1.5.0

2018-03-29 1.4.0

1 of 60

**Document Identification No** 850

Monitoring

**Document Change History**

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 60

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and abbreviations](#page-4-2) 5

[3 Related documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-6-1) 7

[5 Requirements Tracing](#page-7-1) 8

[6 Functional specification](#page-13-1) 14

[4.1 Limitations and conditions of use](#page-6-2) . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Applicability to car domains](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . 8

[5.1 Not applicable requirements](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . 14

[6.1 Functional Overview](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [6.1.1 Functional Interfaces](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . 14

[6.1.2 Basic concepts -](#page-14-0) Supervised Entitys, Checkpoints,

[6.1.3 Execution of Supervision Functions](#page-15-0) . . . . . . . . . . . . . . 16 6.1.3.1 [Alive Supervision](#page-15-1) . . . . . . . . . . . . . . . . . 16 6.1.3.2 [Deadline Supervision](#page-16-0) . . . . . . . . . . . . . . 17 6.1.3.3 [Logical Supervision](#page-16-1) . . . . . . . . . . . . . . . 17 6.1.3.4 [Health Channel Supervision](#page-16-2) . . . . . . . . . . 17

[6.1.4 Determination of Supervision Status](#page-16-3) . . . . . . . . . . . . . . 17 [6.1.5 Determination of Actions](#page-17-0) . . . . . . . . . . . . . . . . . . . . 18 [6.1.5.1 Rule Pocessing](#page-17-1) . . . . . . . . . . . . . . . . . . . . . 18 [6.1.5.2 Watchdog Control](#page-17-2) . . . . . . . . . . . . . . . . . . . 18 [6.1.5.3 Error Handling](#page-17-3) . . . . . . . . . . . . . . . . . . . . . 18 [6.1.6 Functional Decomposition](#page-17-4) . . . . . . . . . . . . . . . . . . . . 18

[Results](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 6.2.1 [Alive Supervision](#page-19-1) . . . . . . . . . . . . . . . . . . . . . 20 6.2.1.1 [Alive Supervision](#page-20-0) Configuration . . . . . . . . . 21 6.2.1.2 [Alive Supervision](#page-22-0) Algorithm . . . . . . . . . . . 23 6.2.2 [Deadline Supervision](#page-23-0) . . . . . . . . . . . . . . . . . . . 24 6.2.2.1 [Deadline Supervision](#page-23-1) Configuration . . . . . . 24 6.2.2.2 [Deadline Supervision](#page-26-0) Algorithm . . . . . . . . 27 6.2.3 [Logical Supervision](#page-26-1) . . . . . . . . . . . . . . . . . . . . 27 6.2.3.1 [Logical Supervision](#page-27-0) Configuration . . . . . . . 28 6.2.3.2 [Logical Supervision](#page-30-0) Algorithm . . . . . . . . . 31

[6.3 Determination of Supervision Status](#page-31-0) . . . . . . . . . . . . . . . . . . . 32 6.3.1 Determination of [Local Supervision Status](#page-31-1) . . . . . . 32 6.3.2 Determination of [Global Supervision Status](#page-36-0) . . . . . 37

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

[6.2 Execution of Supervision Functions and Determination of Supervision](#page-19-0)

Graphs, [Supervision Mode](#page-14-0) . . . . . . . . . . . . . . . . . 15

[1.1 Input documents and related standards and norms](#page-4-1) . . . . . . . . . . . 5

**Table of Contents**

3 of 60

[6.3.3 Effect of changing Mode](#page-40-0) . . . . . . . . . . . . . . . . . . . . 41 [6.4 Determination of Actions based on Supervision Status](#page-41-0) . . . . . . . . . 42 [6.4.1 Concept of](#page-41-1) HealthChannel and HealthStatus . . . . . . 42 6.4.2 Arbitration of [HealthChannel](#page-42-0)s . . . . . . . . . . . . . 43 6.4.2.1 [Arbitration Rule](#page-43-0)s . . . . . . . . . . . . . . . . . 44 6.4.2.2 Conditions and [LogicalExpression](#page-43-1)s. . . . . . 44 [6.4.2.3 Requirements of](#page-44-0) Arbitration . . . . . . . . . . . 45 6.4.2.4 Arbitration [Behavior after Initialization](#page-44-1) . . . . . . 45 [6.4.3 Determination of](#page-44-2) ActionList . . . . . . . . . . . . . . . . . 45

> [6.4.3.1 Triggered and Conditional Execution](#page-45-0) . . . . . . . . . 46 [6.4.3.2 Available](#page-46-0) ActionItems . . . . . . . . . . . . . . . . 47 6.4.3.3 Behavior of ActionList [execution after Initialization](#page-47-0) 48

[7 Health Monitoring API specification](#page-47-1) 48

[8 Configuration Parameters](#page-49-3) 50

[8.1 Overall configuration](#page-49-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.2 Mode-independent settings](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . 53 8.2.1 [Supervised Entity](#page-52-1) . . . . . . . . . . . . . . . . . . . . . 53 8.2.2 [Health Channel](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . 54

[8.3 Mode-dependent settings](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . 54 8.3.1 [Alive Supervision](#page-53-2) . . . . . . . . . . . . . . . . . . . . . 54 8.3.2 [Deadline Supervision](#page-54-0) . . . . . . . . . . . . . . . . . . . 55 8.3.3 [Logical Supervision](#page-55-0) . . . . . . . . . . . . . . . . . . . . 56 [8.3.4 Global Supervision](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . 56 8.3.5 [Arbitration](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [8.3.6 Determination of Action](#page-58-0) . . . . . . . . . . . . . . . . . . . . . 59

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

4 of 60

[7.1 Provided API](#page-47-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.1.1 Reporting](#page-47-3) Checkpoints and Health Status . . . . . . . 48 [7.1.2 Reporting health status](#page-48-0) . . . . . . . . . . . . . . . . . . . . . 49 [7.1.3 Forwarding information between health monitoring components](#page-48-1) 49 [7.1.4 Init / DeInit](#page-48-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.1.5 Retrieving Supervision Status from application](#page-48-3) . . . . . . . . 49 [7.2 Assumed API](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.2.1 Triggering error handling](#page-49-1) . . . . . . . . . . . . . . . . . . . . 50 [7.2.2 Controlling watchdog](#page-49-2) . . . . . . . . . . . . . . . . . . . . . . 50

<span id="page-4-0"></span>**1 Introduction and functional overview**

Health monitoring has the following error detection functions:

sic Platform will be done in a subsequent release.

<span id="page-4-2"></span>**2 Acronyms and abbreviations**

that are not included in the AUTOSAR Glossary [\[3\]](#page-6-5).

**Abbreviation / Acronym: Description:**

relevant requirements from this standard.

quency

well.

5 of 60

[Checkpoints](#page-4-4)

<span id="page-4-1"></span>**1.1 Input documents and related standards and norms**

This document specifies the functionality on the [Health Monitoring](#page-5-0).

For this release, this document applies to Adaptive Platform only: alignment with Clas-

[Health Monitoring](#page-5-0) is required by [\[1,](#page-6-3) ISO 26262] (under the terms control flow monitoring, external monitoring facility, watchdog, logical monitoring, temporal monitoring, program sequence monitoring) and this specification is supposed to address all

1. [Alive Supervision](#page-4-3) - checking if [Checkpoints](#page-4-4) happens with a correct fre-

2. [Deadline Supervision](#page-5-1) - checking the delta time between two [Checkpoints](#page-4-4)

3. [Logical Supervision](#page-5-2) - checking for correct sequence of execution of

The [Health Monitoring](#page-5-0) is supposed to be implemented by AUTOSAR classic platform and AUTOSAR adaptive platform. It may be implemented by other platforms as

The [Health Monitoring](#page-5-0) requirements are specified in [\[2,](#page-6-4) RS HealthMonitoring].

The glossary below includes acronyms and abbreviations relevant to Health Monitoring

<span id="page-4-5"></span>Alive Indication An indication of a Supervised Entity to signal its aliveness

<span id="page-4-3"></span>Alive Supervision Kind of supervision that checks if a Supervised Entity executed in a correct frequency.

<span id="page-4-4"></span>Checkpoint A point in the control flow of a Supervised Entity where the activity

— AUTOSAR CONFIDENTIAL —

is reported.

by calling a checkpoint used for Alive Supervision.

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

4. [Health Status Supervision](#page-5-3) - checking if [Health Status](#page-5-4) is valid

<span id="page-5-1"></span>Deadline Supervision Kind of supervision that checks if the execution time between two

<span id="page-5-7"></span>Final Checkpoint The ending Checkpoint of a Graph. There can be zero or more Final Checkpoints for each Graph.

<span id="page-5-10"></span>Global Supervision Status Status that summarizes the Local Supervision Status of all Su-

<span id="page-5-5"></span>Graph A set of Checkpoints connected through Transitions, where at

<span id="page-5-12"></span>Health Channel Channel providing information about the health status of a

<span id="page-5-8"></span>Health Channel Supervision Kind of supervision that checks if the health indicators registered

<span id="page-5-0"></span>Health Monitoring Supervision of the software behaviour for correct timing and se-

<span id="page-5-4"></span>Health Status A set of states that are relevant to the supervised software (e.g.

<span id="page-5-3"></span>Health Status Supervision Check if the health indicators registered by the supervised software are within the tolerances/limits.

<span id="page-5-6"></span>Initial Checkpoint The starting Checkpoint of a Graph. There can be one or more Initial Checkpoints for each Graph.

<span id="page-5-2"></span>Logical Supervision Kind of online supervision of software that checks if the soft-

<span id="page-5-9"></span>Local Supervision Status Status that represents the current result of Alive Supervision,

— AUTOSAR CONFIDENTIAL —

pervised Entities.

...).

quence.

code).

<span id="page-5-11"></span>Machine see [\[3\]](#page-6-5) AUTOSAR Glossary

6 of 60

vised Entity.

Platform Health Management [Health Monitoring](#page-5-0) for the Adaptive Platform

toring algorithm).

Checkpoints is within minimum/maximum time limit.

least one of Checkpoints is an Initial Checkpoint. There is a path (through Transitions) between any two Checkpoints of the Graph.

(sub)system. This might be the Global Supervision Status of an application, the result any test routine or the status reported by a (sub)system (e.g. voltage monitoring, OS kernel, ECU status,

by the supervised software are within the tolerances/limits.

a Voltage State, an application state, the result of a RAM moni-

ware (Supervised Entity or set of Supervised Entities) is executed in the sequence defined by the programmer (by the developed

Deadline Supervision and Logical Supervision of a single Super-

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

vised Entity denotes a collection of Checkpoints within a software component. There may be zero, one or more Supervised Entities in a Software Component. A Supervised Entity may be instantiated multiple times, in which case each instance is independently

are mutually exclusive and all Supervised Entities are in the same Supervision Mode. A mode can be e.g. Startup, Shutdown, Low

<span id="page-6-6"></span>Supervised Entity A software entity which is included in the supervision. A Super-

<span id="page-6-7"></span>Supervision Mode An overall state of a microcontroller or virtual machine. Modes

**Table 2.1: Acronyms**

<span id="page-6-3"></span>[1] ISO 26262 (Part 1-10) – Road vehicles – Functional Safety, First edition

• Support of multiple instanciation of [Supervised Entitys](#page-6-6) is platform specific and should be described in the platform specifications. Currently this is not sup-

• Support of multiple instanciation of checkpoints in a [Supervised Entitys](#page-6-6) instance is platform specific and should be described in the platform specifications.

• Currently mode dependent supervision is not supported for Adaptive Platform.

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

Currently this is not supported for CP. ([\[RS\\_HM\\_09241\]](#page-9-1))

supervised.

power.

SE Supervised Entity.

<span id="page-6-0"></span>**3 Related documentation**

<span id="page-6-4"></span>[2] Requirements on Health Monitoring AUTOSAR\_RS\_HealthMonitoring

<span id="page-6-1"></span>**4 Constraints and assumptions**

<span id="page-6-2"></span>**4.1 Limitations and conditions of use**

ported for CP. ([\[RS\\_HM\\_09240\]](#page-9-0))

AUTOSAR\_TR\_Glossary

**References**

<span id="page-6-5"></span>[3] Glossary

7 of 60

<http://www.iso.org>

[\[SWS\\_HM\\_00451\]](#page-49-5)

[\[SWS\\_HM\\_00074\]](#page-22-1) [\[SWS\\_HM\\_00076\]](#page-38-0) [\[SWS\\_HM\\_00077\]](#page-39-0) [\[SWS\\_HM\\_00078\]](#page-38-1) [\[SWS\\_HM\\_00083\]](#page-23-2) [\[SWS\\_HM\\_00098\]](#page-22-2) [\[SWS\\_HM\\_00115\]](#page-22-3) [\[SWS\\_HM\\_00117\]](#page-39-1) [\[SWS\\_HM\\_00200\]](#page-32-0) [\[SWS\\_HM\\_00201\]](#page-33-0) [\[SWS\\_HM\\_00202\]](#page-33-1) [\[SWS\\_HM\\_00203\]](#page-33-2) [\[SWS\\_HM\\_00204\]](#page-34-0) [\[SWS\\_HM\\_00205\]](#page-34-1) [\[SWS\\_HM\\_00206\]](#page-35-0) [\[SWS\\_HM\\_00207\]](#page-35-1) [\[SWS\\_HM\\_00208\]](#page-35-2) [\[SWS\\_HM\\_00209\]](#page-35-3) [\[SWS\\_HM\\_00213\]](#page-37-0) [\[SWS\\_HM\\_00214\]](#page-38-2) [\[SWS\\_HM\\_00215\]](#page-38-3) [\[SWS\\_HM\\_00216\]](#page-39-2) [\[SWS\\_HM\\_00217\]](#page-39-3) [\[SWS\\_HM\\_00218\]](#page-39-4) [\[SWS\\_HM\\_00221\]](#page-40-1) [\[SWS\\_HM\\_00268\]](#page-33-3) [\[SWS\\_HM\\_00269\]](#page-33-4) [\[SWS\\_HM\\_00285\]](#page-38-4) [\[SWS\\_HM\\_00286\]](#page-38-5) [\[SWS\\_HM\\_00291\]](#page-35-4) [\[SWS\\_HM\\_00300\]](#page-34-2) [\[SWS\\_HM\\_00387\]](#page-37-1) [\[SWS\\_HM\\_00440\]](#page-36-1) [\[SWS\\_HM\\_00441\]](#page-32-1) [\[SWS\\_HM\\_00455\]](#page-48-4) [\[SWS\\_HM\\_00456\]](#page-48-5)

[\[SWS\\_HM\\_00068\]](#page-46-1) [\[SWS\\_HM\\_00069\]](#page-46-2) [\[SWS\\_HM\\_00079\]](#page-46-3) [\[SWS\\_HM\\_00449\]](#page-48-6) [\[SWS\\_HM\\_00450\]](#page-49-6)

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

<span id="page-7-0"></span>**4.2 Applicability to car domains**

<span id="page-7-1"></span>**5 Requirements Tracing**

**Requirement Description Satisfied by**

multiple watchdogs

an Alive Supervision

<span id="page-7-4"></span>**[RS\_HM\_09028]** Health Monitoring shall support

<span id="page-7-2"></span>**[RS\_HM\_09125]** Health Monitoring shall provide

<span id="page-7-3"></span>**[RS\_HM\_09159]** Health Monitoring shall be able

8 of 60

to report supervision errors.

— AUTOSAR CONFIDENTIAL —

No restrictions.

[\[SWS\\_HM\\_00077\]](#page-39-0) [\[SWS\\_HM\\_00117\]](#page-39-1) [\[SWS\\_HM\\_00202\]](#page-33-1) [\[SWS\\_HM\\_00203\]](#page-33-2) [\[SWS\\_HM\\_00204\]](#page-34-0) [\[SWS\\_HM\\_00205\]](#page-34-1) [\[SWS\\_HM\\_00206\]](#page-35-0) [\[SWS\\_HM\\_00215\]](#page-38-3) [\[SWS\\_HM\\_00216\]](#page-39-2) [\[SWS\\_HM\\_00219\]](#page-40-2) [\[SWS\\_HM\\_00220\]](#page-40-3) [\[SWS\\_HM\\_00300\]](#page-34-2)

[\[SWS\\_HM\\_00072\]](#page-46-4)

[\[SWS\\_HM\\_00076\]](#page-38-0) [\[SWS\\_HM\\_00077\]](#page-39-0) [\[SWS\\_HM\\_00078\]](#page-38-1) [\[SWS\\_HM\\_00117\]](#page-39-1) [\[SWS\\_HM\\_00200\]](#page-32-0) [\[SWS\\_HM\\_00201\]](#page-33-0) [\[SWS\\_HM\\_00202\]](#page-33-1) [\[SWS\\_HM\\_00203\]](#page-33-2) [\[SWS\\_HM\\_00204\]](#page-34-0) [\[SWS\\_HM\\_00205\]](#page-34-1) [\[SWS\\_HM\\_00206\]](#page-35-0) [\[SWS\\_HM\\_00207\]](#page-35-1) [\[SWS\\_HM\\_00208\]](#page-35-2) [\[SWS\\_HM\\_00209\]](#page-35-3) [\[SWS\\_HM\\_00213\]](#page-37-0) [\[SWS\\_HM\\_00214\]](#page-38-2) [\[SWS\\_HM\\_00215\]](#page-38-3) [\[SWS\\_HM\\_00216\]](#page-39-2) [\[SWS\\_HM\\_00217\]](#page-39-3) [\[SWS\\_HM\\_00218\]](#page-39-4) [\[SWS\\_HM\\_00221\]](#page-40-1) [\[SWS\\_HM\\_00252\]](#page-30-1) [\[SWS\\_HM\\_00268\]](#page-33-3) [\[SWS\\_HM\\_00269\]](#page-33-4) [\[SWS\\_HM\\_00271\]](#page-30-2) [\[SWS\\_HM\\_00273\]](#page-31-2) [\[SWS\\_HM\\_00285\]](#page-38-4) [\[SWS\\_HM\\_00286\]](#page-38-5) [\[SWS\\_HM\\_00291\]](#page-35-4) [\[SWS\\_HM\\_00295\]](#page-30-3) [\[SWS\\_HM\\_00296\]](#page-30-4) [\[SWS\\_HM\\_00297\]](#page-31-3) [\[SWS\\_HM\\_00300\]](#page-34-2) [\[SWS\\_HM\\_00331\]](#page-31-4) [\[SWS\\_HM\\_00387\]](#page-37-1) [\[SWS\\_HM\\_00440\]](#page-36-1) [\[SWS\\_HM\\_00441\]](#page-32-1) [\[SWS\\_HM\\_00455\]](#page-48-4) [\[SWS\\_HM\\_00456\]](#page-48-5)

**Requirement Description Satisfied by**

configurable tolerances for detected errors and configurable

delays of error reactions.

to trigger microcontroller reset.

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

a Logical Supervision

<span id="page-8-1"></span>**[RS\_HM\_09163]** Health Monitoring shall provide

<span id="page-8-2"></span>**[RS\_HM\_09169]** Health Monitoring shall be able

<span id="page-8-0"></span>**[RS\_HM\_09222]** Health Monitoring shall provide

9 of 60

[\[SWS\\_HM\\_00451\]](#page-49-5)

[\[SWS\\_HM\\_00076\]](#page-38-0) [\[SWS\\_HM\\_00077\]](#page-39-0) [\[SWS\\_HM\\_00078\]](#page-38-1) [\[SWS\\_HM\\_00117\]](#page-39-1) [\[SWS\\_HM\\_00200\]](#page-32-0) [\[SWS\\_HM\\_00201\]](#page-33-0) [\[SWS\\_HM\\_00202\]](#page-33-1) [\[SWS\\_HM\\_00203\]](#page-33-2) [\[SWS\\_HM\\_00204\]](#page-34-0) [\[SWS\\_HM\\_00205\]](#page-34-1) [\[SWS\\_HM\\_00206\]](#page-35-0) [\[SWS\\_HM\\_00207\]](#page-35-1) [\[SWS\\_HM\\_00208\]](#page-35-2) [\[SWS\\_HM\\_00209\]](#page-35-3) [\[SWS\\_HM\\_00213\]](#page-37-0) [\[SWS\\_HM\\_00214\]](#page-38-2) [\[SWS\\_HM\\_00215\]](#page-38-3) [\[SWS\\_HM\\_00216\]](#page-39-2) [\[SWS\\_HM\\_00217\]](#page-39-3) [\[SWS\\_HM\\_00218\]](#page-39-4) [\[SWS\\_HM\\_00221\]](#page-40-1) [\[SWS\\_HM\\_00228\]](#page-26-2) [\[SWS\\_HM\\_00229\]](#page-26-3) [\[SWS\\_HM\\_00268\]](#page-33-3) [\[SWS\\_HM\\_00269\]](#page-33-4) [\[SWS\\_HM\\_00285\]](#page-38-4) [\[SWS\\_HM\\_00286\]](#page-38-5) [\[SWS\\_HM\\_00291\]](#page-35-4) [\[SWS\\_HM\\_00294\]](#page-26-4) [\[SWS\\_HM\\_00299\]](#page-26-5) [\[SWS\\_HM\\_00300\]](#page-34-2) [\[SWS\\_HM\\_00354\]](#page-26-6) [\[SWS\\_HM\\_00387\]](#page-37-1) [\[SWS\\_HM\\_00440\]](#page-36-1) [\[SWS\\_HM\\_00441\]](#page-32-1) [\[SWS\\_HM\\_00455\]](#page-48-4) [\[SWS\\_HM\\_00456\]](#page-48-5)

[\[SWS\\_HM\\_00457\]](#page-48-7) [\[SWS\\_HM\\_00458\]](#page-48-8)

[\[SWS\\_HM\\_NA\]](#page-13-4)

[\[SWS\\_HM\\_NA\]](#page-13-4)

[\[SWS\\_HM\\_00460\]](#page-14-1)

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

**Requirement Description Satisfied by**

a Deadline Supervision

to wrongly trigger the serviced

<span id="page-9-5"></span>**[RS\_HM\_09226]** Health Monitoring shall be able

<span id="page-9-3"></span>**[RS\_HM\_09235]** Health Monitoring shall provide

<span id="page-9-4"></span>**[RS\_HM\_09237]** Health Monitoring shall provide

<span id="page-9-0"></span>**[RS\_HM\_09240]** Health Monitoring shall support

<span id="page-9-1"></span>**[RS\_HM\_09241]** Health Monitoring shall support

<span id="page-9-2"></span>**[RS\_HM\_09242]** Health Monitoring shall support

10 of 60

an interface to Supervised Entities informing them about their Supervision State.

multiple occurrences of the same Supervised Entity.

Checkpoints in a Supervised

the supervision within and across Supervised Entities.

— AUTOSAR CONFIDENTIAL —

multiple instances of

Entity occurrence.

watchdogs.

[\[SWS\\_HM\\_00461\]](#page-15-2)

[\[SWS\\_HM\\_00073\]](#page-46-5) [\[SWS\\_HM\\_00075\]](#page-46-6) [\[SWS\\_HM\\_00451\]](#page-49-5)

[\[SWS\\_HM\\_00451\]](#page-49-5)

[\[SWS\\_HM\\_00451\]](#page-49-5)

[\[SWS\\_HM\\_00451\]](#page-49-5)

[\[SWS\\_HM\\_00451\]](#page-49-5)

[\[SWS\\_HM\\_00050\]](#page-44-3) [\[SWS\\_HM\\_00051\]](#page-44-4) [\[SWS\\_HM\\_00052\]](#page-44-5) [\[SWS\\_HM\\_00053\]](#page-44-6) [\[SWS\\_HM\\_00054\]](#page-44-7) [\[SWS\\_HM\\_00055\]](#page-44-8) [\[SWS\\_HM\\_00056\]](#page-44-9) [\[SWS\\_HM\\_00057\]](#page-44-10) [\[SWS\\_HM\\_00058\]](#page-44-11) [\[SWS\\_HM\\_00059\]](#page-45-1) [\[SWS\\_HM\\_00060\]](#page-45-2) [\[SWS\\_HM\\_00062\]](#page-45-3) [\[SWS\\_HM\\_00063\]](#page-45-4) [\[SWS\\_HM\\_00064\]](#page-45-5) [\[SWS\\_HM\\_00065\]](#page-45-6) [\[SWS\\_HM\\_00066\]](#page-45-7) [\[SWS\\_HM\\_00067\]](#page-45-8) [\[SWS\\_HM\\_00068\]](#page-46-1) [\[SWS\\_HM\\_00069\]](#page-46-2) [\[SWS\\_HM\\_00070\]](#page-46-7) [\[SWS\\_HM\\_00072\]](#page-46-4) [\[SWS\\_HM\\_00073\]](#page-46-5) [\[SWS\\_HM\\_00074\]](#page-22-1) [\[SWS\\_HM\\_00075\]](#page-46-6)

**Requirement Description Satisfied by**

timeout watchdogs.

window watchdogs.

the supervision of concurrent and parallel Supervised Entities.

question-answer watchdogs.

different watchdog realizations.

building safety-related systems.

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

modes of the hardware

<span id="page-10-1"></span>**[RS\_HM\_09243]** Health Monitoring shall support

<span id="page-10-2"></span>**[RS\_HM\_09244]** Health Monitoring shall support

<span id="page-10-3"></span>**[RS\_HM\_09245]** Health Monitoring shall support

<span id="page-10-4"></span>**[RS\_HM\_09246]** Health Monitoring shall support

<span id="page-10-5"></span>**[RS\_HM\_09247]** Health Monitoring shall support

<span id="page-10-6"></span>**[RS\_HM\_09248]** Health Monitoring shall support

<span id="page-10-0"></span>**[RS\_HM\_09249]** Health Monitoring shall support

11 of 60

watchdogs.

[\[SWS\\_HM\\_00076\]](#page-38-0) [\[SWS\\_HM\\_00077\]](#page-39-0) [\[SWS\\_HM\\_00078\]](#page-38-1) [\[SWS\\_HM\\_00079\]](#page-46-3) [\[SWS\\_HM\\_00080\]](#page-47-4) [\[SWS\\_HM\\_00083\]](#page-23-2) [\[SWS\\_HM\\_00098\]](#page-22-2) [\[SWS\\_HM\\_00115\]](#page-22-3) [\[SWS\\_HM\\_00117\]](#page-39-1) [\[SWS\\_HM\\_00139\]](#page-41-2) [\[SWS\\_HM\\_00182\]](#page-40-4) [\[SWS\\_HM\\_00200\]](#page-32-0) [\[SWS\\_HM\\_00201\]](#page-33-0) [\[SWS\\_HM\\_00202\]](#page-33-1) [\[SWS\\_HM\\_00203\]](#page-33-2) [\[SWS\\_HM\\_00204\]](#page-34-0) [\[SWS\\_HM\\_00205\]](#page-34-1) [\[SWS\\_HM\\_00206\]](#page-35-0) [\[SWS\\_HM\\_00207\]](#page-35-1) [\[SWS\\_HM\\_00208\]](#page-35-2) [\[SWS\\_HM\\_00209\]](#page-35-3) [\[SWS\\_HM\\_00213\]](#page-37-0) [\[SWS\\_HM\\_00214\]](#page-38-2) [\[SWS\\_HM\\_00215\]](#page-38-3) [\[SWS\\_HM\\_00216\]](#page-39-2) [\[SWS\\_HM\\_00217\]](#page-39-3) [\[SWS\\_HM\\_00218\]](#page-39-4) [\[SWS\\_HM\\_00219\]](#page-40-2) [\[SWS\\_HM\\_00220\]](#page-40-3) [\[SWS\\_HM\\_00221\]](#page-40-1) [\[SWS\\_HM\\_00228\]](#page-26-2) [\[SWS\\_HM\\_00229\]](#page-26-3) [\[SWS\\_HM\\_00252\]](#page-30-1) [\[SWS\\_HM\\_00268\]](#page-33-3) [\[SWS\\_HM\\_00269\]](#page-33-4) [\[SWS\\_HM\\_00271\]](#page-30-2) [\[SWS\\_HM\\_00273\]](#page-31-2) [\[SWS\\_HM\\_00285\]](#page-38-4) [\[SWS\\_HM\\_00286\]](#page-38-5) [\[SWS\\_HM\\_00291\]](#page-35-4) [\[SWS\\_HM\\_00294\]](#page-26-4) [\[SWS\\_HM\\_00295\]](#page-30-3) [\[SWS\\_HM\\_00296\]](#page-30-4) [\[SWS\\_HM\\_00297\]](#page-31-3) [\[SWS\\_HM\\_00299\]](#page-26-5) [\[SWS\\_HM\\_00300\]](#page-34-2) [\[SWS\\_HM\\_00315\]](#page-41-3) [\[SWS\\_HM\\_00316\]](#page-41-4)

**Requirement Description Satisfied by**

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

12 of 60

[\[SWS\\_HM\\_00331\]](#page-31-4) [\[SWS\\_HM\\_00354\]](#page-26-6) [\[SWS\\_HM\\_00387\]](#page-37-1) [\[SWS\\_HM\\_00440\]](#page-36-1) [\[SWS\\_HM\\_00441\]](#page-32-1) [\[SWS\\_HM\\_00447\]](#page-47-5) [\[SWS\\_HM\\_00448\]](#page-48-9) [\[SWS\\_HM\\_00449\]](#page-48-6) [\[SWS\\_HM\\_00450\]](#page-49-6) [\[SWS\\_HM\\_00451\]](#page-49-5) [\[SWS\\_HM\\_00455\]](#page-48-4) [\[SWS\\_HM\\_00456\]](#page-48-5) [\[SWS\\_HM\\_00457\]](#page-48-7) [\[SWS\\_HM\\_00458\]](#page-48-8) [\[SWS\\_HM\\_00460\]](#page-14-1) [\[SWS\\_HM\\_00461\]](#page-15-2)

[\[SWS\\_HM\\_00070\]](#page-46-7)

[\[SWS\\_HM\\_00070\]](#page-46-7)

[\[SWS\\_HM\\_00139\]](#page-41-2) [\[SWS\\_HM\\_00182\]](#page-40-4) [\[SWS\\_HM\\_00207\]](#page-35-1) [\[SWS\\_HM\\_00208\]](#page-35-2) [\[SWS\\_HM\\_00209\]](#page-35-3) [\[SWS\\_HM\\_00291\]](#page-35-4) [\[SWS\\_HM\\_00315\]](#page-41-3) [\[SWS\\_HM\\_00316\]](#page-41-4)

[\[SWS\\_HM\\_00447\]](#page-47-5)

[\[SWS\\_HM\\_00051\]](#page-44-4) [\[SWS\\_HM\\_00052\]](#page-44-5) [\[SWS\\_HM\\_00053\]](#page-44-6) [\[SWS\\_HM\\_00054\]](#page-44-7) [\[SWS\\_HM\\_00055\]](#page-44-8) [\[SWS\\_HM\\_00056\]](#page-44-9) [\[SWS\\_HM\\_00057\]](#page-44-10) [\[SWS\\_HM\\_00058\]](#page-44-11) [\[SWS\\_HM\\_00059\]](#page-45-1) [\[SWS\\_HM\\_00060\]](#page-45-2) [\[SWS\\_HM\\_00062\]](#page-45-3) [\[SWS\\_HM\\_00063\]](#page-45-4) [\[SWS\\_HM\\_00064\]](#page-45-5) [\[SWS\\_HM\\_00065\]](#page-45-6) [\[SWS\\_HM\\_00066\]](#page-45-7) [\[SWS\\_HM\\_00067\]](#page-45-8) [\[SWS\\_HM\\_00080\]](#page-47-4) [\[SWS\\_HM\\_00455\]](#page-48-4) [\[SWS\\_HM\\_00456\]](#page-48-5)

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

**Requirement Description Satisfied by**

<span id="page-12-3"></span>**[RS\_HM\_09250]** Health Monitoring shall be able

<span id="page-12-2"></span>**[RS\_HM\_09251]** Health Monitoring shall be able

<span id="page-12-0"></span>**[RS\_HM\_09253]** Health Monitoring shall support

Modes.

<span id="page-12-4"></span>**[RS\_HM\_09254]** Health Monitoring shall provide

<span id="page-12-1"></span>**[RS\_HM\_09255]** Health Monitoring shall provide

13 of 60

to request a change of

to request a restart a Supervised entity.

Supervision Mode of the virtual machine or microcontroller.

mode-dependent behavior of Supervised Entities and it shall support the supervision on the transitions between Checkpoints belonging different Supervision

an interface to Supervised Entities to report the currently

a Health Channel Supervision

— AUTOSAR CONFIDENTIAL —

reached Checkpoint.

[\[SWS\\_HM\\_00050\]](#page-44-3) [\[SWS\\_HM\\_00448\]](#page-48-9)

**Requirement Description Satisfied by**

an interface to Supervised Entities to report their health

*[HM\\_09240,](#page-9-0) [RS\\_HM\\_09241\)](#page-9-1)* See [4.1](#page-6-2) for a description of the limitations.

does not define any requirements nor details on the functionality.

<span id="page-13-4"></span>**[SWS\_HM\_NA]** dThese requirements are not applicable because of limitations.c*[\(RS\\_-](#page-9-0)*

This section presents black-box functional overview of the [Health Monitoring](#page-5-0). It

The [Health Monitoring](#page-5-0) supervises the execution of a configurable number of [Su](#page-6-6)[pervised Entitys](#page-6-6) and it also supervises their [Health Status](#page-5-4). When it detects a violation of the configured temporal and/or logical constraints on program execution or a violation of the configured health constraints, it triggers the appropriate error handlers. [Health Monitoring](#page-5-0) controls also the Watchdogs correspondingly, see Figure

<span id="page-13-5"></span>**Figure 6.1: Scope of [Health Monitoring](#page-5-0)**

The [Health Monitoring](#page-5-0) function can be split as a daisy chain. Each [Health Mon](#page-5-0)[itoring](#page-5-0) instance has the same interface to [Supervised Entitys](#page-6-6), Error handling and Watchdog. In addition, the interface between the instances of [Health Moni](#page-5-0)[toring](#page-5-0) is standardized as well - it carries the results of [Health Monitoring](#page-5-0) as

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

<span id="page-13-6"></span>**[RS\_HM\_09257]** Health Monitoring shall provide

status.

<span id="page-13-0"></span>**5.1 Not applicable requirements**

<span id="page-13-1"></span>**6 Functional specification**

<span id="page-13-2"></span>**6.1 Functional Overview**

<span id="page-13-3"></span>**6.1.1 Functional Interfaces**

[6.1.](#page-13-5)

14 of 60

well as "raw data" (Checkpoint IDs, Health Status together with necessary context information). Each instance adds some context-specific data to [Checkpoints](#page-4-4) (e.g.

In the example below (Figure [6.2\)](#page-14-2), there are three instances of [Health Monitoring](#page-5-0),

<span id="page-14-2"></span>**Figure 6.2: Scope of [Health Monitoring](#page-5-0) Daisy Chain example**

• The first instance is typically the same process/executable/application as the

• Further instance(s) can be realized as services/daemons on the microcontroller

<span id="page-14-0"></span>**6.1.2 Basic concepts - [Supervised Entitys](#page-6-6), [Checkpoints](#page-4-4), [Graphs](#page-5-5), [Super-](#page-6-7)**

The [Health Monitoring](#page-5-0) supervises the execution of software. The logical units of supervision are [Checkpoints](#page-4-4) that belong to [Supervised Entitys](#page-6-6). There is no fixed relationship between [Supervised Entitys](#page-6-6) and the architectural building blocks software, but typically a [Supervised Entity](#page-6-6) may represent one software

The [Checkpoints](#page-4-4) and Transitions between the [Checkpoints](#page-4-4) form a Graph. The [Checkpoints](#page-4-4) of a graph can belong to the same [Supervised Entity](#page-6-6) or to different

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

The data exchanged between [Health Monitoring](#page-5-0) instances is configurable.

These are known use cases for [Health Monitoring](#page-5-0) instances:

• Further or final instance can be realized on a remote machine.

process/task id).

each having different usage scenarios.

[Supervised Entity](#page-6-6).

**[vision Mode](#page-6-7)**

<span id="page-14-1"></span>[Supervised Entitys](#page-6-6).

component.

15 of 60

**[SWS\_HM\_00460]** dThe [Health Monitoring](#page-5-0) shall supervise graphs with checkpoints belonging to the same or different [Supervised Entitys](#page-6-6).c*[\(RS\\_HM\\_09242,](#page-9-2)*

**[SWS\_HM\_00461]** dThe [Health Monitoring](#page-5-0) shall simultaneously supervise graphs of [Supervised Entitys](#page-6-6) preempeted by other [Supervised Entitys](#page-6-6).c

A [Graph](#page-5-5) may have one or more initial [Checkpoints](#page-4-4) and one or more final [Check](#page-4-4)[points](#page-4-4). Any sequence of starting with any [Initial Checkpoint](#page-5-6) and finishing with any [Final Checkpoint](#page-5-7) is correct (assuming that the checkpoints belong to the same

At runtime, [Health Monitoring](#page-5-0) verifies if the configured Graphs are executed. This is called [Logical Supervision](#page-5-2). [Health Monitoring](#page-5-0) verifies also the timing of [Checkpoints](#page-4-4) and Transitions. The mechanism for periodic [Checkpoints](#page-4-4) is called [Alive Supervision](#page-4-3) and for aperiodic [Checkpoints](#page-4-4) it is called [Deadline Su-](#page-5-1)

The granularity of [Checkpoints](#page-4-4) is not fixed by the [Health Monitoring](#page-5-0). Few coarse-grained [Checkpoints](#page-4-4) limit the detection abilities of the [Health Monitor](#page-5-0)[ing](#page-5-0). For example, for an application with only one [Checkpoint](#page-4-4) the [Health Moni](#page-5-0)[toring](#page-5-0) is only capable of detecting that this application (or one part of this application) is cyclically running and check the timing constraints. In contrast, if that application has [Checkpoints](#page-4-4) at each block and branch, the [Health Monitoring](#page-5-0) may also detect failures in the control flow of that application. Fine granularity of [Checkpoints](#page-4-4) causes

[Health Monitoring](#page-5-0) allows the definition of different [Supervision Mode](#page-6-7)s. Different behavior of supervision functions can be configured for each [Supervision Mode](#page-6-7).

[Health Monitoring](#page-5-0) offers [Alive Supervision](#page-4-3), [Deadline Supervision](#page-5-1), [Logical Supervision](#page-5-2) and [Health Channel Supervision](#page-5-8). All supervision

Periodic [Supervised Entitys](#page-6-6) have constraints on the number of times they are executed within a given time span. By means of [Alive Supervision](#page-4-3), The [Health](#page-5-0) [Monitoring](#page-5-0) checks periodically if the [Checkpoints](#page-4-4) of a [Supervised Entity](#page-6-6) have been reached within the given limits. This means that [Health Monitoring](#page-5-0)

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

checks if a [Supervised Entity](#page-6-6) is run not too frequently or not too rarely.

a complex and large configuration of the [Health Monitoring](#page-5-0).

<span id="page-15-0"></span>**6.1.3 Execution of Supervision Functions**

functions can be invoked independently.

<span id="page-15-1"></span>**6.1.3.1 [Alive Supervision](#page-4-3)**

16 of 60

[Graph](#page-5-5)). After the final [Checkpoint](#page-4-4), any initial [Checkpoint](#page-4-4) can be reported.

<span id="page-15-2"></span>*[RS\\_HM\\_09249\)](#page-10-0)*

[pervision](#page-5-1).

*[\(RS\\_HM\\_09243,](#page-10-1) [RS\\_HM\\_09249\)](#page-10-0)*

<span id="page-16-0"></span>**6.1.3.2 [Deadline Supervision](#page-5-1)**

<span id="page-16-1"></span>**6.1.3.3 [Logical Supervision](#page-5-2)**

Non-cyclic [Supervised Entitys](#page-6-6) have individual constraints on the timing between two [Checkpoints](#page-4-4). By means of [Deadline Supervision](#page-5-1), [Health Monitoring](#page-5-0) checks the time span of transitions between two Checkpoints of a Supervised Entity. This means that [Health Monitoring](#page-5-0) checks if some steps in a [Supervised En-](#page-6-6)

[Logical Supervision](#page-5-2) is a fundamental technique for checking the correct execution of embedded system software. Please refer to the safety standards (IEC 61508 or ISO26262) when [Logical Supervision](#page-5-2) is required. [Logical Supervision](#page-5-2) focuses on control flow errors, which cause a divergence from the valid (i.e. coded/ compiled) program sequence during the error-free execution of the application. An incorrect control flow occurs if one or more program instructions are processed either in the incorrect sequence or are not even processed at all. Control flow errors can lead

For the control flow graph this implies that every time the [Supervised Entity](#page-6-6) reports a new [Checkpoint](#page-4-4), it must be verified that there is a Transition configured be-

Using [Health Channel Supervision](#page-5-8) the system integrator can hook external and debounced supervision results to the [Health Monitoring](#page-5-0). The platform integrator can create rules to resolve the dependencies between these supervision results and derive at actions when these rules evaluate to true or false. External supervision can

Based on the results of the Alive, Deadline and Logical supervision functions, the [Local Supervision Status](#page-5-9) of [Supervised Entitys](#page-6-6) and a [Global Super-](#page-5-10)

The [Local Supervision Status](#page-5-9) is calculated for each [Supervised Entity](#page-6-6) and a [Global Supervision Status](#page-5-10) is calculated based on the [Local Super-](#page-5-9)

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

[vision Status](#page-5-10) is calculated. Each status is determined by a state machine.

be routines like RAM test, ROM test, kernel status, Voltage monitoring etc.

[tity](#page-6-6) take a time that is within the configured minimum and maximum limits.

to data corruption, microcontroller resets, or fail-silence violations.

tween the previous [Checkpoint](#page-4-4) and the reported one.

<span id="page-16-2"></span>**6.1.3.4 [Health Channel Supervision](#page-5-8)**

<span id="page-16-3"></span>**6.1.4 Determination of Supervision Status**

[vision Status](#page-5-9) of all [Supervised Entitys](#page-6-6).

17 of 60

<span id="page-17-0"></span>**6.1.5 Determination of Actions**

Based on the results of supervision functions, [Health Monitoring](#page-5-0) determines the

[Health Monitoring](#page-5-0) controls the hardware watchdog. When the [Supervised En](#page-6-6)[titys](#page-6-6) are not correctly evaluated due to a programming error or memory failure in the watchdog protocol itself, it may still happen that the watchdog protocol erroneously sets the triggering condition and no watchdog reset will be caused. Therefore, it may be needed to use [Supervised Entitys](#page-6-6) and [Checkpoints](#page-4-4) (or some other internal supervision mechanism) within watchdog protocol itself, while avoiding recursion in

Depending on the [Local Supervision Status](#page-5-9) of each [Supervised Entity](#page-6-6) and on the [Global Supervision Status](#page-5-10), the [Health Monitoring](#page-5-0) initiates a number of mechanisms to recover from supervision failures. These range from local

The behavior of [Health Monitoring](#page-5-0) is mode-dependent (see description of super-

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

error recovery within the [Supervised Entity](#page-6-6) to a global reset of the ECU.

The [Health Monitoring](#page-5-0) has the following logical steps:

1. Execution of all Supervision Functions - see [6.2](#page-19-0)

2. Determination of Supervision Status - see [6.3](#page-31-0)

3. Determiniation of Actions - see [6.4](#page-41-0)

vision mode in [6.1.2](#page-14-0) and [\[2\]](#page-6-4)).

18 of 60

<span id="page-17-1"></span>**6.1.5.1 Rule Pocessing**

corresponding reaction.

watchdog protocol.

<span id="page-17-3"></span>**6.1.5.3 Error Handling**

<span id="page-17-4"></span>**6.1.6 Functional Decomposition**

<span id="page-17-2"></span>**6.1.5.2 Watchdog Control**

<span id="page-18-0"></span>**Figure 6.3: Main functions of [Health Monitoring](#page-5-0)**

The Alive, Deadline and Logical supervision mechanisms supervise each [Super](#page-6-6)[vised Entity](#page-6-6). A [Supervised Entity](#page-6-6) may have between one and three mechanisms enabled. Based on the results from each of enabled mechanisms, the status of

When the status of each [Supervised Entity](#page-6-6) is determined, then based on each [Local Supervision Status](#page-5-9), the status of all [Supervised Entitys](#page-6-6) is deter-

Based on the results of Supervisions Functions (correct/incorrect), the Local Status of each [Supervised Entity](#page-6-6) is determined by means of the [Local Supervision](#page-5-9)

Based on [Local Supervision Status](#page-5-9) of each [Supervised Entity](#page-6-6), the [Global Supervision Status](#page-5-10) is determined by means of [Global Supervision](#page-5-10)

Based on the [Global Supervision Status](#page-5-10), the error handling and watchdog han-

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

the [Supervised Entity](#page-6-6) (called Local Status) is computed.

mined (called [Global Supervision Status](#page-5-10)).

[Status](#page-5-9) state machine [\(6.11\)](#page-32-2).

[Status](#page-5-10) state machine [\(6.12\)](#page-37-2).

19 of 60

dling take place (see Chapter [6.4\)](#page-41-0).

<span id="page-19-0"></span>**6.2 Execution of Supervision Functions and Determination of Su-**

[Supervised Entitys](#page-6-6) are the units of supervision for the [Health Monitoring](#page-5-0). Each [Supervised Entitys](#page-6-6) ([SupervisedEntity](#page-52-2)) can be supervised by a different

Each of three Supervision Functions results with a list of Results of Supervision Function for each [Supervised Entity](#page-6-6) ([SupervisedEntity](#page-52-2)) (highlighted in Blue on

At [Health Monitoring](#page-5-0) initialization, all the Results are set to correct. This means that for every [Supervised Entity](#page-6-6) ([SupervisedEntity](#page-52-2)) there are three partial results (one from [Alive Supervision](#page-4-3), one from [Deadline Supervision](#page-5-1) and one

In a given mode, each [Supervised Entity](#page-6-6) ([SupervisedEntity](#page-52-2)) may have zero, one or more [Alive Supervisions](#page-4-3) ([AliveSupervision](#page-53-3)), each having one correc-

In a given mode, each [Supervised Entity](#page-6-6) ([SupervisedEntity](#page-52-2)) may have zero, one or more [Deadline Supervision](#page-5-1)s ([DeadlineSupervision](#page-54-1)), each having

In a given mode, each [Supervised Entity](#page-6-6) ([SupervisedEntity](#page-52-2)) may have zero, one or more [Logical Supervision](#page-5-2)s ([LogicalSupervision](#page-55-2)) (i.e. graphs) con-

In case there are zero active supervisions in a given mode, then Health Monitoring

The [Alive Supervision](#page-4-3) ([AliveSupervision](#page-53-3)) offers a mechanism to periodically check the execution reliability of one or several [Supervised Entitys](#page-6-6). This mechanism supports a check of cyclic timing constraints of independent [Supervised En-](#page-6-6)

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

sees no EXPIRED local stati, so the watchdog trigger condition can be invoked.

The following three supervision functions are executed at this stage:

Figure [6.3\)](#page-18-0), where each Result is either correct or incorrect.

**pervision Results**

supervision function or a combination of them.

• [Alive Supervision](#page-4-3) (see [6.2.1\)](#page-19-1)

• [Deadline Supervision](#page-5-1) (see [6.2.2\)](#page-23-0)

• [Logical Supervision](#page-5-2) (see [6.2.3\)](#page-26-1)

figured, each having one correct/incorrect result.

from [Logical Supervision](#page-5-2)).

one correct/incorrect result.

<span id="page-19-1"></span>**6.2.1 [Alive Supervision](#page-4-3)**

[titys](#page-6-6).

20 of 60

t/incorrect result.

<span id="page-20-0"></span>**6.2.1.1 [Alive Supervision](#page-4-3) Configuration**

[6.4\)](#page-20-1)

**vision Mode**

[6.5\)](#page-21-0)

21 of 60

To provide [Alive Supervision](#page-4-3) ([AliveSupervision](#page-53-3)), the [Checkpoint](#page-54-2)s and their timing constraints need to be configured. The simplest configuration for [AliveSupervision](#page-53-3) is one [Checkpoint](#page-54-2) without any Transitions, as shown in Figure

<span id="page-20-1"></span>**Figure 6.4: Simplest [Alive Supervision](#page-4-3) [Checkpoint](#page-4-4) Configuration for a given Super-**

Moreover, it is also possible to have more than one [Checkpoint](#page-54-2) as shown in Figure

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

<span id="page-21-0"></span>**Figure 6.5: Multiple [Checkpoints](#page-4-4) for [Alive Supervision](#page-4-3) in one [SupervisedEntity](#page-52-2)**

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

**for a given Supervision Mode**

22 of 60

Each [Checkpoint](#page-54-2) can have its own set of [AliveSupervision](#page-53-3) Parameters. Transitions are not used by [AliveSupervision](#page-53-3). Although each [Checkpoint](#page-54-2) has its own parameters, it is the [SupervisedEntity](#page-52-2) for which status is determined based on the

The parameters of the [AliveSupervision](#page-53-3) depend on the [Supervision Mode](#page-6-7) and are defined per [Checkpoint](#page-54-2) (and not globally for the whole [SupervisedEntity](#page-52-2)).

None, some, or all of the[Checkpoint](#page-54-2)s of a [SupervisedEntity](#page-52-2) can be configured for [AliveSupervision](#page-53-3) in a given Mode. Moreover, in each Mode the [AliveSuper-](#page-53-3)

The [ExpectedAliveIndications](#page-54-3) (EAI) specifies the amount of expected alive indications from a given [Checkpoint](#page-54-2), within a fixed period of supervision cycles. The

An acceptable negative variation ([MinMargin](#page-54-5)) and acceptable positive variation ([Max-](#page-54-6)

The [Health Monitoring](#page-5-0) has to support a configurable amount of independent [Su-](#page-6-6)

To send an Alive Indication, a [Supervised Entity](#page-6-6) ([SupervisedEntity](#page-52-2)) invokes the function [ReportCheckpoint](#page-47-6), which results with incrementation of an Alive

The periodic examination of the Counter of each [Checkpoint](#page-54-2) of a [SupervisedEn-](#page-52-2)

The Alive Reference Cycle (see [AliveReferenceCycle](#page-54-4)) is the property of an

**[SWS\_HM\_00098]** dThe Health Monitoring shall perform for each [Alive Supervi](#page-4-3)[sion](#page-4-3) ([AliveSupervision](#page-53-3)) configured in the active Mode, the examination of the Alive Counter of each [Checkpoint](#page-54-2) of the [SupervisedEntity](#page-52-2). The examination shall be done at the period [AliveReferenceCycle](#page-54-4) of the corresponding [Alive Su-](#page-4-3)

<span id="page-22-1"></span>**[SWS\_HM\_00074]** dThe Health Monitoring shall examine an Alive Counter by checking if it is within the allowed tolerance (Expected - Min Margin; Expected + Max Margin) (see [ExpectedAliveIndications](#page-54-3), [MinMargin](#page-54-5), [MaxMargin](#page-54-6)).c*[\(RS\\_HM\\_09125,](#page-7-2)*

If any [Checkpoint](#page-54-2) of a [SupervisedEntity](#page-52-2) fails the examination, then the result of

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

[tity](#page-52-2) by the Health Monitoring happens at every [AliveReferenceCycle](#page-54-4).

<span id="page-22-2"></span>[AliveSupervision](#page-53-3) of a [Checkpoint](#page-54-2) in a given [Supervision Mode](#page-6-7).

[pervision](#page-4-3) ([AliveSupervision](#page-53-3)).c*[\(RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_09249\)](#page-10-0)*

<span id="page-22-3"></span>[Alive Supervision](#page-4-3) for the [SupervisedEntity](#page-52-2) is set to incorrect.

frequency of [Checkpoint](#page-54-2)s.

[Margin](#page-54-6)) can be configured.

Counter for the [Checkpoint](#page-54-2).

*[RS\\_HM\\_09249\)](#page-10-0)*

23 of 60

[pervised Entitys](#page-6-6).

[vision](#page-53-3) options of [Checkpoint](#page-54-2)s can be different.

period length is defined by [AliveReferenceCycle](#page-54-4).

<span id="page-22-0"></span>**6.2.1.2 [Alive Supervision](#page-4-3) Algorithm**

**[SWS\_HM\_00115]** dIf the Health Monitoring detects a deviation between the counted Alive Indications and the expected amount of alive indications (including tolerance margins), for any [Checkpoint](#page-54-2) of a [SupervisedEntity](#page-52-2), then [Alive Supervision](#page-4-3) at this [AliveReferenceCycle](#page-54-4) for this [SupervisedEntity](#page-52-2) shall be defined as incor-

rect. Otherwise, it shall be defined as correct.c*[\(RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_09249\)](#page-10-0)*

<span id="page-23-2"></span>[Supervision Mode](#page-6-7).

*[09125,](#page-7-2) [RS\\_HM\\_09249\)](#page-10-0)*

24 of 60

<span id="page-23-0"></span>**6.2.2 [Deadline Supervision](#page-5-1)**

Health Monitoring only checks the Checkpoints that are configured for the current

**[SWS\_HM\_00083]** dThe Health Monitoring shall not perform the examination of the Alive Counter of a [Checkpoint](#page-54-2) if no corresponding [Alive Supervision](#page-4-3) ([AliveSupervision](#page-53-3)) is defined in the current [Supervision Mode](#page-6-7).c*[\(RS\\_HM\\_-](#page-7-2)*

[Deadline Supervision](#page-5-1) ([DeadlineSupervision](#page-54-1)) checks the timing constraints of non-cyclic [Supervised Entitys](#page-6-6). In these [Supervised Entitys](#page-6-6), a certain event happens and a following event happens within a given time span. This time

For every [DeadlineSupervision](#page-54-1), two [Checkpoint](#page-54-2)s connected by a Transition are configured. The Deadline is attached to the Transition from the Source [Checkpoint](#page-54-2) to the Target [Checkpoint](#page-54-2). The simplest [DeadlineSupervision](#page-54-1) configuration con-

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

span can have a maximum and minimum deadline (time window).

tains two [Checkpoint](#page-54-2)s and one Transition, as shown in Figure [6.6\)](#page-24-0)

<span id="page-23-1"></span>**6.2.2.1 [Deadline Supervision](#page-5-1) Configuration**

<span id="page-24-0"></span>**Figure 6.6: Simplest [Deadline Supervision](#page-5-1) Configuration for a given Supervision**

More than one Transition can be defined in a [SupervisedEntity](#page-52-2). The Transitions and the [Checkpoint](#page-54-2)s do not have to form a closed graph. Since only the Source and the Target [Checkpoint](#page-54-2)s are considered by this Supervision Function, there can be independent graphs, as shown in Figure [6.7\)](#page-25-0). Moreover, the [Checkpoint](#page-54-2)s can be

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

**Mode**

chained.

25 of 60

<span id="page-25-0"></span>**Figure 6.7: Multiple Transitions for [Deadline Supervision](#page-5-1) in one [Supervised En-](#page-6-6)**

The configuration of [DeadlineSupervision](#page-54-1) is similar to the one of [AliveSuper-](#page-53-3)

The parameters of the [Deadline Supervision](#page-5-1) (see [DeadlineSupervision](#page-54-1)) depend on the Supervision Mode ([ModeDependentSettings](#page-53-4)) and are defined for per a set of two [Checkpoint](#page-54-2)s. None, some, or all of the [Checkpoint](#page-54-2)s of a [Super-](#page-52-2)

A [DeadlineSupervision](#page-54-1) is defined as a set of Transitions with time constraints. A Transition is defined as two references to two [Checkpoint](#page-54-2)s, called Source [Check](#page-54-2)[point](#page-54-2) and Target [Checkpoint](#page-54-2) (see [DeadlineSupervision](#page-54-1)). A Transition has min-

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

[visedEntity](#page-52-2) can be configured for [DeadlineSupervision](#page-54-1) in a given Mode.

imum and maximum time [MinDeadline](#page-54-7), [MaxDeadline](#page-54-8).

**[tity](#page-6-6) for a given Supervision Mode**

[vision](#page-53-3).

26 of 60

<span id="page-26-0"></span>**6.2.2.2 [Deadline Supervision](#page-5-1) Algorithm**

results with the execution of [DeadlineSupervision](#page-54-1).

Source [Checkpoint](#page-54-2) and the Target [Checkpoint](#page-54-2).

<span id="page-26-4"></span>[MaxDeadline](#page-54-8)).

<span id="page-26-2"></span>*[\(RS\\_HM\\_09235,](#page-9-3) [RS\\_HM\\_09249\)](#page-10-0)*

<span id="page-26-6"></span>*[HM\\_09235,](#page-9-3) [RS\\_HM\\_09249\)](#page-10-0)*

Entity.c*[\(RS\\_HM\\_09235,](#page-9-3) [RS\\_HM\\_09249\)](#page-10-0)*

<span id="page-26-1"></span>**6.2.3 [Logical Supervision](#page-5-2)**

the correct sequence.

27 of 60

When a Source [Checkpoint](#page-4-4) (i.e. the Source [Checkpoint](#page-54-2) referenced by the [CheckpointTransition](#page-55-3), see [DeadlineSupervision](#page-54-1)) or a Target [Checkpoint](#page-4-4) is reached, a [SupervisedEntity](#page-52-2) invokes the function [ReportCheckpoint](#page-47-6), which

The [DeadlineSupervision](#page-54-1) algorithm will calculate the time expired between the

The calculation is performed either at the occurrence of the Target [Checkpoint](#page-54-2) or at the moment the elapsed time after Source [Checkpoint](#page-54-2) is above the maximum limit [\(](#page-54-8)

**[SWS\_HM\_00294]** dIf the time difference between the Target [Checkpoint](#page-54-2) and the Source [Checkpoint](#page-54-2) is not within the minimum and the maximum limits ([MinDead](#page-54-7)[line](#page-54-7) and [MaxDeadline](#page-54-8)), then the result of [DeadlineSupervision](#page-54-1) for this [Super](#page-52-2)[visedEntity](#page-52-2) shall be defined as incorrect. Otherwise, it shall be defined as correct.c

**[SWS\_HM\_00228]** dIf the Target [Checkpoint](#page-54-2) is not reached before the maximum limit ([MaxDeadline](#page-54-8)), then the result of [DeadlineSupervision](#page-54-1) for this [SupervisedEn-](#page-52-2)

<span id="page-26-3"></span>**[SWS\_HM\_00229]** dWhen a given Source [Checkpoint](#page-54-2) is reached two or more times before the expiration of the maximum limit without reaching the corresponding Target [Checkpoint](#page-54-2), this shall be considered as an error and the result of the [Deadline-](#page-54-1)[Supervision](#page-54-1) for this [SupervisedEntity](#page-52-2) shall be considered as incorrect.c*[\(RS\\_-](#page-9-3)*

**[SWS\_HM\_00354]** dWhen a given Target [Checkpoint](#page-54-2) is reached before the occurrence of the corresponding Source [Checkpoint](#page-54-2), the function ReportCheckpoint [SWS\_HM\_00447] shall ignore this [Checkpoint](#page-54-2) and not update the result of the Deadline Supervision for the Supervised Entity.c*[\(RS\\_HM\\_09235,](#page-9-3) [RS\\_HM\\_09249\)](#page-10-0)*

This means also that it is not considered as an error by [DeadlineSupervision](#page-54-1) if a

<span id="page-26-5"></span>**[SWS\_HM\_00299]** dFor any reported [Checkpoint](#page-54-2) that is neither a Source [Check](#page-54-2)[point](#page-54-2) nor a Target [Checkpoint](#page-54-2) , the function [ReportCheckpoint](#page-47-6) shall ignore this [Checkpoint](#page-54-2) and not update the result of the Deadline Supervision for the Supervised

[Logical Supervision](#page-5-2) checks if the code of [Supervised Entitys](#page-6-6) is executed in

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

[tity](#page-52-2) shall be defined as incorrect.c*[\(RS\\_HM\\_09235,](#page-9-3) [RS\\_HM\\_09249\)](#page-10-0)*

given Target [Checkpoint](#page-54-2) is reached several times in a sequence.

<span id="page-27-0"></span>**6.2.3.1 [Logical Supervision](#page-5-2) Configuration**

which contains the [Checkpoint](#page-54-2)s CP0-0 to CP0-6.

[LogicalSupervision](#page-55-2) container.

are not possible.

28 of 60

For every [Logical Supervision](#page-5-2) ([LogicalSupervision](#page-55-2)), there is a [Graph](#page-5-5) of [Checkpoint](#page-54-2)s connected by Transitions. The [Graph](#page-5-5) abstracts the behavior of the [SupervisedEntity](#page-52-2). There is a 1 to 1 correspondance between a [Graph](#page-5-5) and the

In addition, a [Checkpoint](#page-4-4) shall belong to maximum one [Graph](#page-5-5), overlapping [Graph](#page-5-5)

As an example for a [SupervisedEntity](#page-52-2), let us consider the following code fragment,

**Figure 6.8: Example of [Checkpoints](#page-4-4)**

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

This [SupervisedEntity](#page-52-2) can be represented by the [Graph](#page-5-5) shown in Figure [6.9.](#page-28-0)

SE0

CP0-0

CP0-1

CP0-2

CP0-3 CP0-4

CP0-5

CP0-6

<span id="page-28-0"></span>**Figure 6.9: Example Control Flow Graph**

A more abstract view of the [SupervisedEntity](#page-52-2) is given by the [Graph](#page-5-5) shown in Figure [6.10\)](#page-29-0), where the [Checkpoint](#page-54-2) CP0-1 represents the complete while loop.

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

29 of 60

SE0

CP0-0

CP0-1

CP0-6

<span id="page-29-0"></span>**Figure 6.10: Abstracted Example Control Flow Graph**

In a [Graph](#page-5-5)s, [Checkpoint](#page-54-2)s can belong to the same [SupervisedEntity](#page-52-2) or to different [Supervised Entitys](#page-6-6), no restriction is imposed. The transitions between

The parameters of the [Graph](#page-5-5)s (see [LogicalSupervision](#page-55-2)) are the Transitions that are contained in a Supervision Mode (see [ModeDependentSettings](#page-53-4)). Each Transition connects two [Checkpoint](#page-54-2)s. The [Checkpoint](#page-54-2)s exist irrespective if they are

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

[Checkpoint](#page-54-2)s in a [Graph](#page-5-5) are dependent on the Supervision Mode.

connected by any transitions.

30 of 60

<span id="page-30-0"></span>**6.2.3.2 [Logical Supervision](#page-5-2) Algorithm**

each [Graph](#page-5-5).c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09249\)](#page-10-0)*

[Checkpoint](#page-54-2)s with which a [Graph](#page-5-5) can start.

[Graph](#page-5-5) as inactive.c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09249\)](#page-10-0)*

is considered as inactive.

<span id="page-30-1"></span>[Checkpoint](#page-54-2) is allowed.

<span id="page-30-2"></span>[tity](#page-52-2)

rithm.

31 of 60

Immediately after initialization of the Health Monitoring, there has not yet been a [Checkpoint](#page-54-2) reported, i.e. all the [Supervised Entitys](#page-6-6) are passive. Each [Graph](#page-5-5)

Each [Graph](#page-5-5) represents one [LogicalSupervision](#page-55-2), but it may spans across possibly several [Supervised Entitys](#page-6-6). Assuming N [Graph](#page-5-5)s that cross a [Supervised En](#page-6-6)[tity](#page-6-6), this implies N results from the [LogicalSupervision](#page-55-2) for the [SupervisedEn-](#page-52-2)

**[SWS\_HM\_00271]** dThe [Health Monitoring](#page-5-0) shall mantain the activity status of

<span id="page-30-4"></span>**[SWS\_HM\_00296]** dAt the initialization, the Health Monitoring shall consider each

Each [Graph](#page-5-5) may have one or more Initial [Checkpoint](#page-54-2)s. Initial [Checkpoint](#page-54-2)s are

To notify reaching a [Checkpoint](#page-54-2), a [SupervisedEntity](#page-52-2) invokes the function [Re](#page-47-6)[portCheckpoint](#page-47-6), which results with execution of [Logical Supervision](#page-5-2) algo-

Because a [Checkpoint](#page-54-2) can belong to only one [Graph](#page-5-5), the function [ReportCheck-](#page-47-6)

**[SWS\_HM\_00295]** dThe function [ReportCheckpoint](#page-47-6) shall identify to which one

If a [Graph](#page-5-5) is active, the function [ReportCheckpoint](#page-47-6) checks for each new [Check](#page-54-2)[point](#page-54-2) if the Transition between the stored [Checkpoint](#page-54-2) and the newly reported

**[SWS\_HM\_00252]** dThe function [ReportCheckpoint](#page-47-6) shall verify if the reported

a. If the [Checkpoint](#page-54-2) is an Initial [Checkpoint](#page-54-2) (see [LogicalSupervision](#page-55-2)), then the result of this [Logical Supervision](#page-5-2) within the [SupervisedEntity](#page-52-2)

2. Else if the [Graph](#page-5-5) is active and all previously called Checkpoints of this [Graph](#page-5-5)

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

a. If the reported [Checkpoint](#page-54-2) is a successor of the stored [Checkpoint](#page-54-2) within the [Graph](#page-5-5) of the reported [Checkpoint](#page-54-2) (this means there is a Transition with [Source](#page-55-4) and [Target](#page-55-5)), then the result of this [Logical Supervision](#page-5-2) for [Su](#page-52-2)[pervisedEntity](#page-52-2) of the reported [Checkpoint](#page-54-2) is correct, otherwise incorrect.

[Graph](#page-5-5) a reached [Checkpoint](#page-54-2) belongs.c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09249\)](#page-10-0)*

[Checkpoint](#page-54-2) belonging to a [Graph](#page-5-5) is a correct one by the following checks:

1. If the [Graph](#page-5-5) of the reported [Checkpoint](#page-54-2) is inactive, then:

of the reported [Checkpoint](#page-54-2) is correct, otherwise incorrect.

were called in the right sequence, then:

<span id="page-30-3"></span>[point](#page-47-6) is able to identify to which [Graph](#page-5-5) a [Checkpoint](#page-54-2) belongs.

3. Else (i.e. the [Graph](#page-5-5) is active, but at least one Checkpoint in this [Graph](#page-5-5) was

a. The result of this Logical Supervision of the Supervised Entity keeps incorrect.

The above requirement means that in case of an incorrect transition, the [Su](#page-52-2)[pervisedEntity](#page-52-2) that is considered as erroneous is the one that reported the

If a [Checkpoint](#page-54-2) is one of the initial [Checkpoint](#page-54-2)s of a [Graph](#page-5-5), then the [Graph](#page-5-5) is set

Note that if a [Graph](#page-5-5) contains multiple initial [Checkpoint](#page-54-2)s, either of them are allowed to be entered when the [Graph](#page-5-5) is inactive: when an initial Checkpoint is reported, the corresponding [Graph](#page-5-5) becomes active, so another initial Checkpoint is allowed only if a Transition is configured from the first Checkpoint to the second one as a [Graph](#page-5-5) can

**[SWS\_HM\_00331]** dIf the result of the [Logical Supervision](#page-5-2) triggered by [Re](#page-47-6)[portCheckpoint](#page-47-6) is correct and the [Checkpoint](#page-54-2) is defined as a final one, then the function [ReportCheckpoint](#page-47-6) shall set [Graph](#page-5-5) as inactive. After a final checkpoint,

<span id="page-31-3"></span>**[SWS\_HM\_00297]** dFor any reported [Checkpoint](#page-54-2) that does not belong to any [Graph](#page-5-5), the function [ReportCheckpoint](#page-47-6) shall ignore it and not update the result of the [Logi](#page-5-2)[cal Supervision](#page-5-2) for the [SupervisedEntity](#page-52-2).c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09249\)](#page-10-0)*

This is because the checkpoint may be used by other Supervision Functions (Alive or

**[SWS\_HM\_00273]** dIf the function [ReportCheckpoint](#page-47-6) determines that the result of the [Logical Supervision](#page-5-2) for the given [Checkpoint](#page-54-2) is true, and the [Checkpoint](#page-54-2) is the initial one (see [LogicalSupervision](#page-55-2)), then the [Graph](#page-5-5) corresponding to the

Based on the Supervision Results determined in section [6.2,](#page-19-0) the [Local Supervi](#page-5-9)[sion Status](#page-5-9) and [Global Supervision Status](#page-5-10) (see [LocalSupervision](#page-56-1) and

The [Local Supervision Status](#page-5-9) state machine determines the status of the [Su-](#page-52-2)

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

[Checkpoint](#page-54-2) shall be considered as active.c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09249\)](#page-10-0)*

only initial checkpoints are possible.c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09249\)](#page-10-0)*

previously called in a wrong sequence):

<span id="page-31-4"></span>have only one active checkpoint at a specific time.

<span id="page-31-0"></span>**6.3 Determination of Supervision Status**

<span id="page-31-1"></span>**6.3.1 Determination of [Local Supervision Status](#page-5-9)**

[pervisedEntity](#page-52-2). This is done based on the following:

[GlobalSupervision](#page-55-6)) is determined.

incorrect [Checkpoint](#page-54-2).

c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09249\)](#page-10-0)*

as active.

<span id="page-31-2"></span>Deadline).

32 of 60

1. Previous value of the [Local Supervision Status](#page-5-9),

[sion](#page-54-1), result of [LogicalSupervision](#page-55-2).

[pervisedEntity](#page-52-2) with all possible states.

*[RS\\_HM\\_09249\)](#page-10-0)* See also figure [6.11.](#page-32-2)

Monitoring.

33 of 60

*[09235,](#page-9-3) [RS\\_HM\\_09249\)](#page-10-0)*

2. Current values of: result of [AliveSupervision](#page-53-3), result of [DeadlineSupervi-](#page-54-1)

The change in the Local Status state machine is done at the time defined in [6.2.1.2,](#page-22-0) [6.2.2.2](#page-26-0) and [6.2.3.2.](#page-30-0) The state machine is initialized at the initialization of the Health

<span id="page-32-0"></span>**[SWS\_HM\_00200]** dThe [Health Monitoring](#page-5-0) shall track the [Local Supervision](#page-5-9) [Status](#page-5-9) of each [SupervisedEntity](#page-52-2).c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_-](#page-9-3)*

Figure [6.11.](#page-32-2) shows the state machine for [Local Supervision Status](#page-5-9) of a [Su-](#page-52-2)

<span id="page-32-1"></span>**[SWS\_HM\_00441]** dThe [Health Monitoring](#page-5-0) shall have the local statuses LOCAL\_STATUS\_OK, LOCAL\_STATUS\_DEACTIVATED, LOCAL\_STATUS\_EXPIRED and LOCAL\_STATUS\_FAILED.c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_09235,](#page-9-3)*

<span id="page-32-2"></span>**Figure 6.11: [Local Supervision Status](#page-5-9)**

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

For the transitions between the states of the [Local Supervision Status](#page-5-9) the fol-

**[SWS\_HM\_00268]** dIf Health Monitoring successfully initialized, then for each [Super](#page-52-2)[visedEntity](#page-52-2) that is referenced from the Initial Supervision Mode (InitialMode) (i.e. each [SupervisedEntity](#page-52-2) that is activated in the initial mode), the Health Monitoring shall set the [Local Supervision Status](#page-5-9) for this [SupervisedEntity](#page-52-2) to LO-CAL\_STATUS\_OK and the counter for failed supervision reference cycles shall be set to zero (0).c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_09235,](#page-9-3) [RS\\_HM\\_09249\)](#page-10-0)* See

**[SWS\_HM\_00269]** dIf Health Monitoring successfully initialized, then for each [Super](#page-52-2)[visedEntity](#page-52-2) that is not referenced from the Initial Mode (InitialMode), the Health Monitoring shall set the [Local Supervision Status](#page-5-9) for this [SupervisedEn](#page-52-2)[tity](#page-52-2) to LOCAL\_STATUS\_DEACTIVATED.c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_-](#page-9-3)*

If Health Monitoring successfully initialized and the parameter InitialMode of this [Su](#page-52-2)[pervisedEntity](#page-52-2) in InitialMode is not configured to LOCAL\_STATUS\_OK then the [Health Monitoring](#page-5-0) shall set the [Local Supervision Status](#page-5-9) for this [Super](#page-52-2)[visedEntity](#page-52-2) to LOCAL\_STATUS\_DEACTIVATED. (see Transition 11 in Figure [6.11\)](#page-32-2).

<span id="page-33-0"></span>**[SWS\_HM\_00201]** dIf all values in three sets of results of Supervision (results of [AliveSupervision](#page-53-3), results of [DeadlineSupervision](#page-54-1), results of [LogicalSu](#page-55-2)[pervision](#page-55-2)) for the [SupervisedEntity](#page-52-2) are correct and the [SupervisedEntity](#page-52-2) was in [Local Supervision Status](#page-5-9) LOCAL\_STATUS\_OK, then the Health Monitoring shall keep the [SupervisedEntity](#page-52-2) in the [Local Supervision Status](#page-5-9) LOCAL\_STATUS\_OK.c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_09235,](#page-9-3) [RS\\_HM\\_-](#page-10-0)*

**[SWS\_HM\_00202]** dIf the [SupervisedEntity](#page-52-2) was in [Local Supervision Sta-](#page-5-9)

1. (At least one result of [AliveSupervision](#page-53-3) of the [SupervisedEntity](#page-52-2) is incorrect and a Failure Tolerance of zero is configured (see configuration parameter

2. If the result of at least one [DeadlineSupervision](#page-54-1) of the [SupervisedEntity](#page-52-2) or the result of at least one Logical Supervision of the [SupervisedEntity](#page-52-2) is

THEN the Health Monitoring shall change the [Local Supervision Status](#page-5-9) to LOCAL\_STATUS\_EXPIRED.c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_09235,](#page-9-3) [RS\\_-](#page-8-1)*

The below requirements shows the important difference of [AliveSupervision](#page-53-3) versus [DeadlineSupervision](#page-54-1) and [LogicalSupervision](#page-55-2): the [AliveSupervision](#page-53-3)

**[SWS\_HM\_00203]** dIf the [Supervised Entity](#page-6-6) was in [Local Supervision](#page-5-9)

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

*[HM\\_09235,](#page-9-3) [RS\\_HM\\_09249\)](#page-10-0)* See Transition 11 in figure [6.11.](#page-32-2)

[FailedSupervisionCyclesTolerance](#page-56-2)) OR

*[HM\\_09163,](#page-8-1) [RS\\_HM\\_09249\)](#page-10-0)* See Transition (2) in Figure [6.11.](#page-32-2)

<span id="page-33-2"></span>has an error tolerance for failed reference cycles.

[Status](#page-5-9) LOCAL\_STATUS\_OK AND:

<span id="page-33-3"></span>lowing rules apply:

<span id="page-33-4"></span>Transition 10 in figure [6.11.](#page-32-2)

<span id="page-33-1"></span>*[09249\)](#page-10-0)* See Transition 1 in Figure [6.11.](#page-32-2)

[tus](#page-5-9) LOCAL\_STATUS\_OK AND:

incorrect),

34 of 60

1. (If the result of at least one [AliveSupervision](#page-53-3) of the [SupervisedEntity](#page-52-2) is incorrect and a Failure Tolerance greater than zero is configured (see configura-

2. If all the results of [DeadlineSupervision](#page-54-1) of the [SupervisedEntity](#page-52-2) and all

THEN the Health Monitoring shall change the [Local Supervision Status](#page-5-9) to LO-CAL\_STATUS\_FAILED and increment the counter for failed supervision reference cycles.c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_09235,](#page-9-3) [RS\\_HM\\_09163,](#page-8-1) [RS\\_HM\\_-](#page-10-0)*

**[SWS\_HM\_00204]** dIf the [SupervisedEntity](#page-52-2) was in [Local Supervision Sta-](#page-5-9)

1. (If the result of at least one [AliveSupervision](#page-53-3) is incorrect and the counter for failed supervision reference cycles is less than the configured Failure Tolerance

2. If all the results of [Deadline Supervision](#page-5-1)s of the [SupervisedEntity](#page-52-2) and all the result of [LogicalSupervision](#page-55-2) of the [SupervisedEntity](#page-52-2) are correct),

THEN the Health Monitoring shall keep the [Local Supervision Status](#page-5-9) in LO-CAL\_STATUS\_FAILED and increment the counter for failed supervision reference cycles.c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_09235,](#page-9-3) [RS\\_HM\\_09163,](#page-8-1) [RS\\_HM\\_-](#page-10-0)*

<span id="page-34-2"></span>**[SWS\_HM\_00300]** dIf the [SupervisedEntity](#page-52-2) was in [Local Supervision Sta-](#page-5-9)

1. (If all the results of [AliveSupervision](#page-53-3) of the [SupervisedEntity](#page-52-2) are correct

2. If all the result of [DeadlineSupervision](#page-54-1) of the [SupervisedEntity](#page-52-2) and all the result of Logical Supervision of the [SupervisedEntity](#page-52-2) are correct),

THEN the Health Monitoring shall keep the [Local Supervision Status](#page-5-9) in LO-CAL\_STATUS\_FAILED and decrement the counter for failed supervision reference cycles.c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_09235,](#page-9-3) [RS\\_HM\\_09163,](#page-8-1) [RS\\_HM\\_-](#page-10-0)*

**[SWS\_HM\_00205]** dIf the [SupervisedEntity](#page-52-2) was in [Local Supervision Sta-](#page-5-9)

1. (If all the results of [AliveSupervision](#page-53-3) of the [SupervisedEntity](#page-52-2) are correct

2. If all the results of [Deadline Supervision](#page-5-1)s of the [SupervisedEntity](#page-52-2) and all the results of Logical Supervision of the [SupervisedEntity](#page-52-2) are correct),

THEN the Health Monitoring shall change the [Local Supervision Status](#page-5-9) to LO-CAL\_STATUS\_OK and decrement the counter for failed supervision reference cycles.c

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

and the counter for failed supervision reference cycles equals 1) AND

and the counter for failed supervision reference cycles is > 1) AND

(see parameter [FailedSupervisionCyclesTolerance](#page-56-2)) AND

results of Logical Supervision of the [SupervisedEntity](#page-52-2) are correct),

tion parameter [FailedSupervisionCyclesTolerance](#page-56-2)) AND

<span id="page-34-0"></span>*[09249\)](#page-10-0)* See Transition (3) in Figure [6.11.](#page-32-2)

[tus](#page-5-9) LOCAL\_STATUS\_FAILED AND:

*[09249\)](#page-10-0)* See Transition (4) in Figure [6.11](#page-32-2)

<span id="page-34-1"></span>*[09249\)](#page-10-0)* See Transition (4) in Figure [6.11.](#page-32-2)

[tus](#page-5-9) LOCAL\_STATUS\_FAILED AND:

35 of 60

[tus](#page-5-9) LOCAL\_STATUS\_FAILED AND:

*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_09235,](#page-9-3) [RS\\_HM\\_09163,](#page-8-1) [RS\\_HM\\_09249\)](#page-10-0)*

**[SWS\_HM\_00206]** dIf the [SupervisedEntity](#page-52-2) was in [Local Supervision Sta-](#page-5-9)

1. (If at least one result of [AliveSupervision](#page-53-3) is incorrect and the counter for failed supervision reference cycles is equal to the configured Failure Tolerance (see configuration parameter [FailedSupervisionCyclesTolerance](#page-56-2)) OR

2. If at least one result of [DeadlineSupervision](#page-54-1) of the [SupervisedEntity](#page-52-2) or at least one the result of Logical Supervision of the [SupervisedEntity](#page-52-2) is

THEN the Health Monitoring shall change the [Local Supervision Status](#page-5-9) to LOCAL\_STATUS\_EXPIRED.c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_09235,](#page-9-3) [RS\\_-](#page-8-1)*

<span id="page-35-1"></span>**[SWS\_HM\_00207]** dIf the [SupervisedEntity](#page-52-2) was in [Local Supervision Sta](#page-5-9)[tus](#page-5-9) LOCAL\_STATUS\_OK and there is a switch to a mode which deactivates the [Su](#page-52-2)[pervisedEntity](#page-52-2), then the [Health Monitoring](#page-5-0) shall change the [Local Super](#page-5-9)[vision Status](#page-5-9) to LOCAL\_STATUS\_DEACTIVATED.c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_-](#page-7-2) [09125,](#page-7-2) [RS\\_HM\\_09235,](#page-9-3) [RS\\_HM\\_09253,](#page-12-0) [RS\\_HM\\_09249\)](#page-10-0)* See Transition (7) in Figure

**[SWS\_HM\_00291]** dIf the [SupervisedEntity](#page-52-2) was in [Local Supervision Sta](#page-5-9)[tus](#page-5-9) LOCAL\_STATUS\_FAILED and there is a switch to a mode in which the [Super](#page-52-2)[visedEntity](#page-52-2) is Deactivated, then the [Health Monitoring](#page-5-0) shall change the [Lo](#page-5-9)[cal Supervision Status](#page-5-9) to LOCAL\_STATUS\_DEACTIVATED.c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_09235,](#page-9-3) [RS\\_HM\\_09253,](#page-12-0) [RS\\_HM\\_09249\)](#page-10-0)* See Transition (12)

Note that the above requirement is only applicable for the LOCAL\_STATUS\_FAILED

**[SWS\_HM\_00208]** dIf the [SupervisedEntity](#page-52-2) was in the [Local Supervi](#page-5-9)[sion Status](#page-5-9) LOCAL\_STATUS\_DEACTIVATED, the functions ReportCheckpoint [SWS\_HM\_00447] and the Health Monitoring shall not perform any Supervision Functions for this [Supervised Entity](#page-6-6) and keep the [Local Supervision Status](#page-5-9) in the state LOCAL\_STATUS\_DEACTIVATED.c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_-](#page-9-3)*

**[SWS\_HM\_00209]** dIf the [SupervisedEntity](#page-52-2) was in [Local Supervision Sta](#page-5-9)[tus](#page-5-9) LOCAL\_STATUS\_DEACTIVATED and there is a switch to a mode in which the [SupervisedEntity](#page-52-2) is active, then the [Health Monitoring](#page-5-0) shall change the [Lo](#page-5-9)[cal Supervision Status](#page-5-9) to LOCAL\_STATUS\_OK and the counter for failed supervision reference cycles shall be set to zero (0).c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_09235,](#page-9-3) [RS\\_HM\\_09253,](#page-12-0) [RS\\_HM\\_09249\)](#page-10-0)* See Transition (9) in Figure [6.11.](#page-32-2)

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

<span id="page-35-3"></span>*[HM\\_09235,](#page-9-3) [RS\\_HM\\_09253,](#page-12-0) [RS\\_HM\\_09249\)](#page-10-0)* See Transition (8) in Figure [6.11.](#page-32-2)

*[HM\\_09163,](#page-8-1) [RS\\_HM\\_09249\)](#page-10-0)* See Transition (6) in Figure [6.11.](#page-32-2)

<span id="page-35-2"></span>status, but not for LOCAL\_STATUS\_EXPIRED.

<span id="page-35-0"></span>See Transition (5) in Figure [6.11.](#page-32-2)

incorrect),

<span id="page-35-4"></span>[6.11.](#page-32-2)

in Figure [6.11.](#page-32-2)

36 of 60

[tus](#page-5-9) LOCAL\_STATUS\_FAILED AND:

<span id="page-36-0"></span>**6.3.2 Determination of [Global Supervision Status](#page-5-10)**

[Global Supervision Status](#page-5-10) for a Classic Platform).

<span id="page-36-1"></span>and Transitions between them.

37 of 60

*[RS\\_HM\\_09249\)](#page-10-0)* See also Figure [6.12.](#page-37-2)

Based on the [Local Supervision Status](#page-5-9) of all [Supervised Entitys](#page-6-6) of a software subsystem, the [Global Supervision Status](#page-5-10) is computed. There may be one or few [Global Supervision Status](#page-5-10) on the whole software (but only one

The [Global Supervision Status](#page-5-10) has similar values as the [Local](#page-5-9) [Supervision Status](#page-5-9). The main differences are the addition of the GLOBAL\_STATUS\_STOPPED value. Figure in Figure [6.12\)](#page-37-2) shows the values

**[SWS\_HM\_00440]** dThe [Health Monitoring](#page-5-0) shall have the global statuses GLOBAL\_STATUS\_OK, GLOBAL\_STATUS\_DEACTIVATED, GLOBAL\_STATUS\_FAILED, GLOBAL\_STATUS\_EXPIRED, GLOBAL\_STATUS\_STOPPED.c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_09235,](#page-9-3)*

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

<span id="page-37-2"></span>**Figure 6.12: [Global Supervision Status](#page-5-10)**

<span id="page-37-0"></span>**[SWS\_HM\_00213]** dThe [Health Monitoring](#page-5-0) shall have one [Global Supervi](#page-5-10)[sion Status](#page-5-10) for a software subsystem.c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_-](#page-9-3)*

<span id="page-37-1"></span>**[SWS\_HM\_00387]** dThe [Global Supervision Status](#page-5-10) shall be statically initialized with GLOBAL\_STATUS\_DEACTIVATED.c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_-](#page-9-3)*

The [Health Monitoring](#page-5-0) provides a feature to postpone the error reaction (the error reaction being not setting a correct trigger condition) for a configurable amount of time measured in multiples of the Supervision Cycle (Supervision cycle is the period at which the Health Monitoring is performed), named Expired Supervision Tolerance (see configuration parameter [ExpiredSupervisionCyclesTolerance](#page-55-7)).

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

*[09235,](#page-9-3) [RS\\_HM\\_09249\)](#page-10-0)* See Transition (18) in Figure [6.12.](#page-37-2)

*[09235,](#page-9-3) [RS\\_HM\\_09249\)](#page-10-0)*

38 of 60

The Expired Supervision Tolerance is implemented within the state machine of the [Global Supervision Status](#page-5-10). The defined state machine is in the state

**[SWS\_HM\_00214]** dThe Health Monitoring shall calculate the [Global Supervision](#page-5-10) [Status](#page-5-10) in every Supervision cycle. The function shall compute the Global Supervision

The cyclic update of [Global Supervision Status](#page-5-10) is necessary to trigger the timely transition from GLOBAL\_STATUS\_EXPIRED to GLOBAL\_STATUS\_STOPPED.c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_09235,](#page-9-3)*

**[SWS\_HM\_00285]** dIf the Health Monitoring was successfully initialized, the [Global](#page-5-10) [Supervision Status](#page-5-10) shall be set to GLOBAL\_STATUS\_OK and the Expired Cycle Counter shall be set to zero (0)..c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_09235,](#page-9-3)*

**[SWS\_HM\_00286]** dIf the [Global Supervision Status](#page-5-10) was GLOBAL\_STATUS\_OK and the Health Monitoring is deactivated, then the [Global](#page-5-10) [Supervision Status](#page-5-10) shall be set to GLOBAL\_STATUS\_DEACTIVATED.c*[\(RS\\_-](#page-8-0) [HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_09235,](#page-9-3) [RS\\_HM\\_09249\)](#page-10-0)* See Transition (14),

It has to be considered carefully that a deactivation of Health Monitoring when it is in states GLOBAL\_STATUS\_EXPIRED or GLOBAL\_STATUS\_STOPPED can hinder

<span id="page-38-1"></span>**[SWS\_HM\_00078]** dIf the [Global Supervision Status](#page-5-10) was GLOBAL\_STATUS\_OK and the [Local Supervision Status](#page-5-9) of all [Supervised](#page-6-6) [Entitys](#page-6-6) are either LOCAL\_STATATUS\_OK or LOCAL\_STATUS\_DEACTIVATED then the Health Monitoring shall keep the [Global Supervision Status](#page-5-10) GLOBAL\_STATUS\_OK.c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_09235,](#page-9-3) [RS\\_-](#page-10-0)*

**[SWS\_HM\_00076]** dIf the [Global Supervision Status](#page-5-10) was GLOBAL\_STATUS\_OK, the [Local Supervision Status](#page-5-9) of at least one [Super](#page-6-6)[vised Entity](#page-6-6) is LOCAL\_STATUS\_FAILED, and no [SupervisedEntity](#page-52-2) is in [Lo](#page-5-9)[cal Supervision Status](#page-5-9) LOCAL\_STATUS\_EXPIRED, then the Health Monitoring shall change the [Global Supervision Status](#page-5-10) to GLOBAL\_STATUS\_FAILED.c *[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_09235,](#page-9-3) [RS\\_HM\\_09249\)](#page-10-0)* See Transition (2)

The [Health Monitoring](#page-5-0) supports a feature to delay the error reaction (switching to LOCAL\_STATUS\_EXPIRED) for a configurable amount of time. This could be used to allow clean-up activities before a watchdog reset, e.g. writing the error cause, writing

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

<span id="page-38-2"></span>GLOBAL\_STATUS\_EXPIRED while the blocking is postponed.

Cycle after it computed every [Local Supervision Status](#page-5-9).

<span id="page-38-5"></span>*[RS\\_HM\\_09249\)](#page-10-0)* See Transition (13) in Figure [6.12.](#page-37-2)

(15), (16) and (17) in Figure [6.12.](#page-37-2)

error reporting or error reaction.

<span id="page-38-0"></span>*[HM\\_09249\)](#page-10-0)* See Transitions(1) in Figure [6.12.](#page-37-2)

<span id="page-38-4"></span>*[RS\\_HM\\_09249\)](#page-10-0)*

in Figure [6.12.](#page-37-2)

<span id="page-38-3"></span>NVRAM data.

39 of 60

**[SWS\_HM\_00215]** dIf the [Global Supervision Status](#page-5-10) was GLOBAL\_STATUS\_OK, the [Local Supervision Status](#page-5-9) of at least one [Su](#page-52-2)[pervisedEntity](#page-52-2) is LOCAL\_STATUS\_EXPIRED, and the Expired Supervision Tolerance is configured to a value larger than zero (see configuration parameter [Ex](#page-55-7)[piredSupervisionCyclesTolerance](#page-55-7)), then the Health Monitoring shall change the [Global Supervision Status](#page-5-10) to GLOBAL\_STATUS\_EXPIRED and increment the Expired Cycle Counter..c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_09235,](#page-9-3)*

<span id="page-39-2"></span>**[SWS\_HM\_00216]** dIf the [Global Supervision Status](#page-5-10) was GLOBAL\_STATUS\_OK, the [Local Supervision Status](#page-5-9) of at least one [Su](#page-52-2)[pervisedEntity](#page-52-2) is LOCAL\_STATUS\_EXPIRED, and the Expired Supervision Tolerance is configured to zero (see configuration parameter [ExpiredSupervi](#page-55-7)[sionCyclesTolerance](#page-55-7)), then the Health Monitoring shall change the [Global](#page-5-10) [Supervision Status](#page-5-10) to GLOBAL\_STATUS\_STOPPED.c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_-](#page-7-2) [HM\\_09125,](#page-7-2) [RS\\_HM\\_09235,](#page-9-3) [RS\\_HM\\_09163,](#page-8-1) [RS\\_HM\\_09249\)](#page-10-0)* See Transition (4) in

**[SWS\_HM\_00217]** dIf the [Global Supervision Status](#page-5-10) was GLOBAL\_STATUS\_FAILED, the [Local Supervision Status](#page-5-9) of at least one [Su](#page-52-2)[pervisedEntity](#page-52-2) is LOCALCAL\_STATUS\_FAILED, and no [SupervisedEntity](#page-52-2) is in [Local Supervision Status](#page-5-9) LOCAL\_STATUS\_EXPIRED, then the Health Monitoring shall remain in [Global Supervision Status](#page-5-10) GLOBAL\_STATUS\_FAILED.c *[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_09235,](#page-9-3) [RS\\_HM\\_09249\)](#page-10-0)* See Transition (5)

**[SWS\_HM\_00218]** dIf the [Global Supervision Status](#page-5-10) was GLOBAL\_STATUS\_FAILED and the [Local Supervision Status](#page-5-9) of all [Super](#page-6-6)[vised Entitys](#page-6-6) is either LOCAL\_STATUS\_OK or LOCAL\_STATUS\_DEACTIVATED then the Health Monitoring shall change the [Global Supervision Status](#page-5-10) to GLOBAL\_STATUS\_OK.c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_09235,](#page-9-3) [RS\\_HM\\_-](#page-10-0)*

<span id="page-39-0"></span>**[SWS\_HM\_00077]** dIf the [Global Supervision Status](#page-5-10) was GLOBAL\_STATUS\_FAILED, the [Local Supervision Status](#page-5-9) of at least one [SupervisedEntity](#page-52-2) is LOCAL\_STATUS\_EXPIRED, and the Expired Supervision Tolerance is configured to a value larger than zero (see configuration parameter [Ex](#page-55-7)[piredSupervisionCyclesTolerance](#page-55-7)), then the Health Monitoring shall change the [Global Supervision Status](#page-5-10) to GLOBAL\_STATUS\_EXPIRED and increment the Expired Cycle Counter..c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_09235,](#page-9-3)*

**[SWS\_HM\_00117]** dIf the [Global Supervision Status](#page-5-10) was GLOBAL\_STATUS\_FAILED, the [Local Supervision Status](#page-5-9) of at least one [SupervisedEntity](#page-52-2) is LOCAL\_STATUS\_EXPIRED, and the Expired Supervision Tolerance is configured to zero (see configuration parameter [ExpiredSupervi](#page-55-7)[sionCyclesTolerance](#page-55-7)), then the Health Monitoring shall change the [Global](#page-5-10)

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

<span id="page-39-1"></span>*[RS\\_HM\\_09163,](#page-8-1) [RS\\_HM\\_09249\)](#page-10-0)* See Transition (7) in Figure [6.12.](#page-37-2)

*[RS\\_HM\\_09163,](#page-8-1) [RS\\_HM\\_09249\)](#page-10-0)* See Transition (3) in Figure [6.12.](#page-37-2)

<span id="page-39-3"></span>Figure [6.12.](#page-37-2)

<span id="page-39-4"></span>in Figure [6.12.](#page-37-2)

40 of 60

*[09249\)](#page-10-0)* See Transition (6) in Figure [6.12.](#page-37-2)

[Supervision Status](#page-5-10) to GLOBAL\_STATUS\_STOPPED.c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_-](#page-7-2) [HM\\_09125,](#page-7-2) [RS\\_HM\\_09235,](#page-9-3) [RS\\_HM\\_09163,](#page-8-1) [RS\\_HM\\_09249\)](#page-10-0)* See Transition (8) in

**[SWS\_HM\_00219]** dIf the [Global Supervision Status](#page-5-10) was GLOBAL\_STATUS\_EXPIRED, the [Local Supervision Status](#page-5-9) of at least one [SupervisedEntity](#page-52-2) is LOCAL\_STATUS\_EXPIRED, and the Expired Cycle Counter is less than the configured Expired Supervision Tolerance (see configuration parameter [ExpiredSupervisionCyclesTolerance](#page-55-7)), then the Health Monitoring shall keep [Global Supervision Status](#page-5-10) GLOBAL\_STATUS\_EXPIRED and increment the Expired Cycle Counter.c*[\(RS\\_HM\\_09163,](#page-8-1) [RS\\_HM\\_09249\)](#page-10-0)* See Transition (9)

<span id="page-40-3"></span>**[SWS\_HM\_00220]** dIf the [Global Supervision Status](#page-5-10) was GLOBAL\_STATUS\_EXPIRED, the [Local Supervision Status](#page-5-9) of at least one [SupervisedEntity](#page-52-2) is LOCAL\_STATUS\_EXPIRED, and the Expired Cycle Counter is equal to the configured Expired Supervision Tolerance (see configuration parameter [ExpiredSupervisionCyclesTolerance](#page-55-7)), then the Health Monitoring shall change the [Global Supervision Status](#page-5-10) to GLOBAL\_STATUS\_STOPPED.c

<span id="page-40-1"></span>**[SWS\_HM\_00221]** dIf the [Global Supervision Status](#page-5-10) was GLOBAL\_STATUS\_STOPPED, then the Health Monitoring shall remain in [Global](#page-5-10) [Supervision Status](#page-5-10) GLOBAL\_STATUS\_STOPPED.c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_-](#page-7-2)*

The modes are statically configured and contained in the [Health Monitoring](#page-5-0) configuration set. A mode switch changes the supervision parameters of the [Supervised](#page-6-6)

**[SWS\_HM\_00182]** dIf the current global status GLOBAL\_STATUS\_OK or GLOBAL\_STATUS\_FAILED then for each [SupervisedEntity](#page-52-2) that is activated in the new mode, the Health Monitoring shall retain the current state of the [Super](#page-52-2)[visedEntity](#page-52-2). Switching to the mode where a [SupervisedEntity](#page-52-2) is deactivated clears also errors that had resulted with the GLOBAL\_STATUS\_FAILED status.c

A [SupervisedEntity](#page-52-2) is considered as deactivated in a specific mode if in this mode no Alive nor Deadline Supervision nor Transition is set for this [SupervisedEntity](#page-52-2). On the contrary, if there is at least one Alive or Deadline or Transition supervision set for a [SupervisedEntity](#page-52-2) in a specific mode, this [SupervisedEntity](#page-52-2) is considered

When switching mode, the Graph that is considered active in the new mode is the one that corresponds to the last reported [Checkpoint](#page-54-2). If the last reported [Checkpoint](#page-54-2)

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

*[\(RS\\_HM\\_09163,](#page-8-1) [RS\\_HM\\_09249\)](#page-10-0)* See Transition (10) in Figure [6.12.](#page-37-2)

*[09125,](#page-7-2) [RS\\_HM\\_09235,](#page-9-3) [RS\\_HM\\_09249\)](#page-10-0)* See Transition (11) in Figure [6.12.](#page-37-2)

<span id="page-40-2"></span>Figure [6.12.](#page-37-2)

in Figure [6.12.](#page-37-2)

<span id="page-40-4"></span>[Entitys](#page-6-6).

<span id="page-40-0"></span>**6.3.3 Effect of changing Mode**

*[\(RS\\_HM\\_09253,](#page-12-0) [RS\\_HM\\_09249\)](#page-10-0)*

activated in that mode.

41 of 60

does not belong to any Graph, there is no active Graph and only Initial [Checkpoint](#page-54-2)s

**[SWS\_HM\_00315]** dIf the current global status is GLOBAL\_STATUS\_OK or GLOBAL\_STATUS\_FAILED then for each [SupervisedEntity](#page-52-2) that is deactivated in the new mode, the Health Monitoring shall change the state of the [SupervisedEn](#page-52-2)[tity](#page-52-2) to LOCAL\_STATUS\_DEACTIVATED; It shall set its Results of Active, Deadline and [Logical Supervision](#page-5-2) to correct; It shall also clear its failed reference cycle

Executing a mode switch is possible when the [Health Monitoring](#page-5-0) is in the state GLOBAL\_STATUS\_OK or GLOBAL\_STATUS\_FAILED. In other modes, changing the

**[SWS\_HM\_00316]** dIf the current global status is not GLOBAL\_STATUS\_OK nor GLOBAL\_STATUS\_FAILED then the Health Monitoring shall not perform any actions

**[SWS\_HM\_00139]** dIf changing the supervision mode fails, the Health Monitoring shall assume a global supervision failure and set the [Global Supervision Status](#page-5-10) to GLOBAL\_STATUS\_STOPPED.c*[\(RS\\_HM\\_09253,](#page-12-0) [RS\\_HM\\_09249\)](#page-10-0)* See Transition (12)

A [HealthChannel](#page-53-5) can be the Global supervision status of the software under super-

A [HealthChannel](#page-53-5) can be the result of an environment monitoring algorithm. Eg:

A [HealthChannel](#page-53-5) can be the result of a memory integrity test routine. Eg: RAM test,

A [HealthChannel](#page-53-5) can be the status of the operating system or Kernel. Eg: Os Status,

A [HealthChannel](#page-53-5) can be the status of another platform instance or Virtual Machine

[HealthStatus](#page-53-6) of a [HealthChannel](#page-53-5) is the abstract format of the information that a [HealthChannel](#page-53-5) provides to the [Health Monitoring](#page-5-0). Two different [HealthChan](#page-53-5)[nel](#page-53-5)s may have same [HealthStatus](#page-53-6) names to represent its result. Eg: High, low,

The various external monitoring routines shall report their result or status in the form of defined [HealthStatus](#page-53-6) to the [Health Monitoring](#page-5-0). The [Health Monitoring](#page-5-0)

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

<span id="page-41-0"></span>**6.4 Determination of Actions based on Supervision Status**

<span id="page-41-2"></span>at the Supervision Mode change.c*[\(RS\\_HM\\_09253,](#page-12-0) [RS\\_HM\\_09249\)](#page-10-0)*

<span id="page-41-1"></span>**6.4.1 Concept of [HealthChannel](#page-53-5) and [HealthStatus](#page-53-6)**

Voltage Monitoring, Temperature Monitoring

<span id="page-41-3"></span>are considered as correct for the Logical Supervision.

counter to 0.c*[\(RS\\_HM\\_09253,](#page-12-0) [RS\\_HM\\_09249\)](#page-10-0)*

<span id="page-41-4"></span>Supervision Mode has no effect.

in Figure [6.12.](#page-37-2)

vision.

ROM test

or ECU.

normal

42 of 60

Kernel Status

shall initiate the [Arbitration](#page-56-3) using the indicated [HealthStatus](#page-53-6) according to the configuration parameters defined in the configuration file. The [Arbitration](#page-56-3) is composed of [Condition](#page-57-0)s, [LogicalExpression](#page-57-1)s and [Rule](#page-57-2)s. The [Rule](#page-57-2)s shall lead to

**Figure 6.13: Determination of action based on the received [HealthStatus](#page-53-6)**

As mentioned above, a [HealthChannel](#page-53-5) can be Internal (Example: Global Supervision Status) or External (Example: Voltage, RAM Test, Kernel Status). The [Action-](#page-58-1)[List](#page-58-1) is determined in two steps. First step is called [Arbitration](#page-56-3) - see [6.4.2,](#page-42-0) which consists of [Condition](#page-57-0)s, [LogicalExpression](#page-57-1)s and [Rule](#page-57-2)s. The second step is called [DeterminationOfActions](#page-58-2) - see [6.4.3,](#page-44-2) where an [ActionList](#page-58-1) is triggered

[Arbitration](#page-56-3) performed by the [Health Monitoring](#page-5-0) is simple and rule-based. The [Rule](#page-57-2)s used for [Arbitration](#page-56-3) are specified in the configuration of the [Health Mon-](#page-5-0)

The [Rule](#page-57-2)s are composed of trivial [LogicalExpression](#page-57-1)s and the [Arbitration](#page-56-3) is

In order to know what [ActionList](#page-58-1) to execute, the [Health Monitoring](#page-5-0) is required to detect changes in [Arbitration](#page-56-3) results from previous [Rule](#page-57-2) evaluation. How this is done, and the memory needed to store results, is implementation specific and not

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

based on if the [Rule](#page-57-2) evaluates to TRUE or FALSE.

<span id="page-42-0"></span>**6.4.2 [Arbitration](#page-56-3) of [HealthChannel](#page-53-5)s**

thus expected to have a low runtime impact.

[itoring](#page-5-0) module.

43 of 60

described in this document.

execution of an [ActionList](#page-58-1).

<span id="page-43-0"></span>**6.4.2.1 [Arbitration](#page-56-3) [Rule](#page-57-2)s**

<span id="page-43-1"></span>**6.4.2.2 [Condition](#page-57-0)s and [LogicalExpression](#page-57-1)s.**

[ActionList](#page-58-1).

configuration.

44 of 60

A [Rule](#page-57-2) is a [LogicalExpression](#page-57-1) that is composed of a set of [Condition](#page-57-0)s. The [Rule](#page-57-2)s are evaluated when the [HealthStatus](#page-53-6) of a [HealthChannel](#page-53-5) is changed, or during the execution of the [Health Monitoring](#page-5-0) main function. The result of the evaluation (True or False) is used to decide about execution of the corresponding

The [LogicalExpression](#page-57-1) that comprises a [Rule](#page-57-2) can use different operators such as AND, OR, XOR, NOT and NAND. Each term in the [LogicalExpression](#page-57-1) corresponds to a [Condition](#page-57-0). Each defined [HealthChannel](#page-53-5) when informs the [Health](#page-5-0) [Monitoring](#page-5-0) about its [HealthStatus](#page-53-6), the [Condition](#page-57-0) will verify if a requested

An example [Rule](#page-57-2) with two [Condition](#page-57-0)s is shown in Figure [6.14.](#page-43-2) The [Rule](#page-57-2)s and the set of available logical operations are defined as a part of the [Health Monitoring](#page-5-0)

<span id="page-43-2"></span>**Figure 6.14: Pseudocode representation of an example rule with two conditions.**

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

[HealthStatus](#page-53-6) is EQUAL or NOT\_EQUAL to a certain [HealthStatus](#page-53-6).

<span id="page-44-0"></span>**6.4.2.3 Requirements of [Arbitration](#page-56-3)**

The [Health Monitoring](#page-5-0) accepts [HealthStatus](#page-53-6) requests as input for the [Arbi](#page-56-3)[tration](#page-56-3). [HealthStatus](#page-53-6) requests normally originate from the application but may

<span id="page-44-3"></span>**[SWS\_HM\_00050]** dThe Application shall request [HealthStatus](#page-53-6) using the [Health](#page-5-0) [Monitoring](#page-5-0) interface [ReportHealthStatus](#page-48-10).c*[\(RS\\_HM\\_09257,](#page-13-6) [RS\\_HM\\_09249\)](#page-10-0)*

<span id="page-44-4"></span>**[SWS\_HM\_00051]** dThe [Health Monitoring](#page-5-0) shall perform [Arbitration](#page-56-3) based

<span id="page-44-5"></span>**[SWS\_HM\_00052]** dAll [HealthStatus](#page-53-6) requests are handled in the same way by the [Health Monitoring](#page-5-0). They are configured by selection of the corresponding [HealthStatus](#page-53-6) condition type in the configuration.c*[\(RS\\_HM\\_09255,](#page-12-1) [RS\\_HM\\_09249\)](#page-10-0)*

<span id="page-44-6"></span>**[SWS\_HM\_00053]** dThe [Health Monitoring](#page-5-0) shall perform [Arbitration](#page-56-3) using

<span id="page-44-7"></span>**[SWS\_HM\_00054]** dThe [Arbitration](#page-56-3) [Rule](#page-57-2)s shall be configurable using the module

<span id="page-44-8"></span>**[SWS\_HM\_00055]** d[Health Monitoring](#page-5-0) is not allowed to use results of previous [Arbitration](#page-56-3) [Rule](#page-57-2) evaluations as input for the [LogicalExpression](#page-57-1).c*[\(RS\\_HM\\_-](#page-12-1)*

The behavior of the [Arbitration](#page-56-3) of [Health Monitoring](#page-5-0) after initialization is controlled by the configuration container [HealthStatusInitValue](#page-53-7). This parameter

**[SWS\_HM\_00056]** dIf the container [HealthStatusInitValue](#page-53-7) does not exist or the [HealthChannel](#page-53-5) does not already have an initial value, the [Health Monitoring](#page-5-0) shall treat the corresponding [HealthStatus](#page-53-6) [Condition](#page-57-0) as undefined and not use it for [Arbitration](#page-56-3) until the corresponding [HealthChannel](#page-53-5) has been updated for the

The [DeterminationOfActions](#page-58-2) part of [Health Monitoring](#page-5-0) performs the execution of the [ActionList](#page-58-1) based on the results of the [Arbitration](#page-56-3). An [ActionList](#page-58-1)

**[SWS\_HM\_00057]** dThe [Health Monitoring](#page-5-0) is not required to store or react on any Platform module specific return values on its performed [ActionItem](#page-59-0)s.c*[\(RS\\_-](#page-12-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

<span id="page-44-9"></span>may be configured once for each [HealthChannel](#page-53-5) in the configuration.

<span id="page-44-10"></span>is executed by the [Health Monitoring](#page-5-0) when triggered by a [Rule](#page-57-2).

on incoming [HealthStatus](#page-53-6) requests.c*[\(RS\\_HM\\_09255,](#page-12-1) [RS\\_HM\\_09249\)](#page-10-0)*

also originate from other Platform services such as the DM, EM.

configured [Rule](#page-57-2)s.c*[\(RS\\_HM\\_09255,](#page-12-1) [RS\\_HM\\_09249\)](#page-10-0)*

<span id="page-44-1"></span>**6.4.2.4 [Arbitration](#page-56-3) Behavior after Initialization**

first time.c*[\(RS\\_HM\\_09255,](#page-12-1) [RS\\_HM\\_09249\)](#page-10-0)*

<span id="page-44-2"></span>**6.4.3 Determination of [ActionList](#page-58-1)**

<span id="page-44-11"></span>*[HM\\_09255,](#page-12-1) [RS\\_HM\\_09249\)](#page-10-0)*

45 of 60

*[09255,](#page-12-1) [RS\\_HM\\_09249\)](#page-10-0)*

configuration parameters.c*[\(RS\\_HM\\_09255,](#page-12-1) [RS\\_HM\\_09249\)](#page-10-0)*

**[SWS\_HM\_00058]** dThe [Health Monitoring](#page-5-0) shall contain a single [ActionList](#page-58-1) or no [ActionList](#page-58-1), if [Rule](#page-57-2) evaluates to True.c*[\(RS\\_HM\\_09255,](#page-12-1) [RS\\_HM\\_09249\)](#page-10-0)*

<span id="page-45-1"></span>**[SWS\_HM\_00059]** dThe [Health Monitoring](#page-5-0) shall contain a single [ActionList](#page-58-1) or no [ActionList](#page-58-1), if [Rule](#page-57-2) evaluates to False.c*[\(RS\\_HM\\_09255,](#page-12-1) [RS\\_HM\\_09249\)](#page-10-0)*

<span id="page-45-2"></span>**[SWS\_HM\_00060]** dThe [Health Monitoring](#page-5-0) evaluates its [Rule](#page-57-2)s in the context of the [Health Monitoring](#page-5-0) interface [ReportHealthStatus](#page-48-10).c*[\(RS\\_HM\\_09255,](#page-12-1) [RS\\_-](#page-10-0)*

The corresponding [ActionList](#page-58-1) is executed according to the selected execution

**[SWS\_HM\_00062]** dFor each [Rule](#page-57-2) of the [Arbitration](#page-56-3), [Health Monitoring](#page-5-0) shall be able to execute different [ActionList](#page-58-1) based on if the [Rule](#page-57-2) evaluates to True

<span id="page-45-4"></span>**[SWS\_HM\_00063]** dThe [ActionList](#page-58-1) associated with [Rule](#page-57-2)s evaluated in the context of the [Health Monitoring](#page-5-0) interface [ReportHealthStatus](#page-48-10) shall be executed by [Health Monitoring](#page-5-0) synchronously. Care must be taken that it is not blocking the

There are two ways that an [ActionList](#page-58-1) may be executed based on evaluation of [Rule](#page-57-2)s. Either it is executed every time the [Rule](#page-57-2) is evaluated with the corresponding result, or only when the evaluation result has changed from the previous evaluation. The execution method for an [ActionList](#page-58-1) is configured using the [ActionListExe-](#page-58-3)

**[SWS\_HM\_00064]** dIf a True [ActionList](#page-58-1) is configured for triggered execution [\(](#page-59-1) [triggeredOnChange](#page-59-1)), the [Health Monitoring](#page-5-0) shall only execute it when the evaluation of the corresponding [Rule](#page-57-2) changes from False to True.c*[\(RS\\_HM\\_09255,](#page-12-1)*

**[SWS\_HM\_00065]** dIf a False [ActionList](#page-58-1) is configured for triggered execution [\(](#page-59-1) [triggeredOnChange](#page-59-1)), the [Health Monitoring](#page-5-0) shall only execute it when the evaluation of the corresponding [Rule](#page-57-2) changes from True to False.c*[\(RS\\_HM\\_09255,](#page-12-1)*

**[SWS\_HM\_00066]** dIf a True [ActionList](#page-58-1) is configured for conditional execution [\(](#page-59-2) [triggeredOnEvaluation](#page-59-2)), the [Health Monitoring](#page-5-0) shall execute it every time

<span id="page-45-8"></span>**[SWS\_HM\_00067]** dIf a False [ActionList](#page-58-1) is configured for conditional execution [\(](#page-59-2) [triggeredOnEvaluation](#page-59-2)), the [Health Monitoring](#page-5-0) shall execute it every time the corresponding [Rule](#page-57-2) is evaluated to False.c*[\(RS\\_HM\\_09255,](#page-12-1) [RS\\_HM\\_09249\)](#page-10-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

the corresponding [Rule](#page-57-2) is evaluated to True.c*[\(RS\\_HM\\_09255,](#page-12-1) [RS\\_HM\\_09249\)](#page-10-0)*

[Health Monitoring](#page-5-0) for too long.c*[\(RS\\_HM\\_09255,](#page-12-1) [RS\\_HM\\_09249\)](#page-10-0)*

*[HM\\_09249\)](#page-10-0)*

<span id="page-45-3"></span>method (see [6.4.3.1\)](#page-45-0).

<span id="page-45-6"></span>*[RS\\_HM\\_09249\)](#page-10-0)*

<span id="page-45-7"></span>*[RS\\_HM\\_09249\)](#page-10-0)*

46 of 60

or False.c*[\(RS\\_HM\\_09255,](#page-12-1) [RS\\_HM\\_09249\)](#page-10-0)*

<span id="page-45-0"></span>**6.4.3.1 Triggered and Conditional Execution**

<span id="page-45-5"></span>[cution](#page-58-3) parameter (within the [ActionList](#page-58-1) container).

<span id="page-46-0"></span>**6.4.3.2 Available [ActionItem](#page-59-0)s**

**6.4.3.2.1 Terminate or Restart Application**

**6.4.3.2.2 Reset Platform instance**

system.c*[\(RS\\_HM\\_09169,](#page-8-2) [RS\\_HM\\_09249\)](#page-10-0)*

**6.4.3.2.3 Hardware Watchdog Reset**

**6.4.3.2.4 Notification Function**

*[09159,](#page-7-3) [RS\\_HM\\_09249\)](#page-10-0)*

<span id="page-46-1"></span>to ease ECU configuration.

<span id="page-46-2"></span>*[HM\\_09249\)](#page-10-0)*

*[09249\)](#page-10-0)*

47 of 60

The set of [ActionItem](#page-59-0)s that are available to use is predefined. The reason for this is

**[SWS\_HM\_00068]** d[Health Monitoring](#page-5-0) shall be able to execute the predefined [ActionItem](#page-59-0) defined by configuration container [ActionItem](#page-59-0).c*[\(RS\\_HM\\_09159,](#page-7-3) [RS\\_-](#page-10-0)*

**[SWS\_HM\_00069]** dThe [Health Monitoring](#page-5-0) shall execute a standard [Action-](#page-59-0)[Item](#page-59-0) mentioned below to recover from the failure.c*[\(RS\\_HM\\_09159,](#page-7-3) [RS\\_HM\\_09249\)](#page-10-0)*

<span id="page-46-7"></span>**[SWS\_HM\_00070]** dIn Adaptive Platform the [Health Monitoring](#page-5-0) shall invoke the standard interface defined in State Management module to request changing machine state or function group state or the standard interface defined in the Execution Management module to Restart a process.c*[\(RS\\_HM\\_09251,](#page-12-2) [RS\\_HM\\_09250,](#page-12-3) [RS\\_HM\\_09249\)](#page-10-0)*

<span id="page-46-4"></span>**[SWS\_HM\_00072]** d[Health Monitoring](#page-5-0) shall make use of a project specific driver interface or Hypervisor interface to reset the system, based on the complexity of the

<span id="page-46-5"></span>**[SWS\_HM\_00073]** d[Health Monitoring](#page-5-0) shall use appropriate interface to periodically refresh the watchdog to prevent a watchdog reset.c*[\(RS\\_HM\\_09244,](#page-10-2) [RS\\_HM\\_-](#page-10-0)*

<span id="page-46-6"></span>**[SWS\_HM\_00075]** dWhen the [Health Monitoring](#page-5-0) fails to refresh the watchdog, this automatically shall cause a watchdog reset (after the time needed to refresh the

<span id="page-46-3"></span>**[SWS\_HM\_00079]** d[Health Monitoring](#page-5-0) shall invoke the configured notification mechanism to notify the Safety application to take an appropriate action.c*[\(RS\\_HM\\_-](#page-7-3)*

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

hardware watchdog elapse).c*[\(RS\\_HM\\_09244,](#page-10-2) [RS\\_HM\\_09249\)](#page-10-0)*

<span id="page-47-0"></span>**6.4.3.3 Behavior of [ActionList](#page-58-1) execution after Initialization**

<span id="page-47-4"></span>the [ActionList](#page-58-1) execution after initialization.

*[09255,](#page-12-1) [RS\\_HM\\_09249\)](#page-10-0)*

<span id="page-47-2"></span>**7.1 Provided API**

48 of 60

The behavior of the [ActionList](#page-58-1) execution after initialization of the [Health Moni](#page-5-0)[toring](#page-5-0) is configured by the [RuleInitState](#page-57-3) parameter (within the [Rule](#page-57-2) container). It defines the "previous evaluation result" to be used when deciding on what [Action-](#page-58-1)[List](#page-58-1) to execute after the first evaluation of a [Rule](#page-57-2) after initialization. The configuration parameter [ActionListExecution](#page-58-3) (within the [ActionList](#page-58-1) container) also affects

**[SWS\_HM\_00080]** dThe [Health Monitoring](#page-5-0) shall act according to what is stated in Table [6.1](#page-47-7) when a [Rule](#page-57-2) is evaluated for the first time after initialization.c*[\(RS\\_HM\\_-](#page-12-1)*

<span id="page-47-7"></span>*RuleInitState ActionListExecution Rule evaluated to "true" Rule evaluated to "false"* undefined triggeredOnChange Execute "true" action Execute "false" action true triggeredOnChange Do nothing Execute "false" action

**Table 6.1: Usage of the RuleInitState configuration parameter**

This chapter specifies the API of [Health Monitoring](#page-5-0) that is referred in other document parts. It is defined in generic/abstract way, so that it can be implemented on

<span id="page-47-5"></span>**[SWS\_HM\_00447] ReportCheckpoint** d[Health Monitoring](#page-5-0) shall provide a

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

method to report the current code location, represented by a Checkpoint

undefined triggeredOnCondition Execute "true" action Execute "false" action true triggeredOnCondition Execute "true" action Execute "false" action false triggeredOnCondition Execute "true" action Execute "false" action

false triggeredOnChange Execute "true" action Do nothing

Note: The "true" and "false" action are optional for each rule

<span id="page-47-1"></span>**7 Health Monitoring API specification**

different platforms. In particular, the data types are not defined.

<span id="page-47-6"></span><span id="page-47-3"></span>**7.1.1 Reporting [Checkpoints](#page-4-4) and [Health Status](#page-5-4)**

<sup>1</sup> ReportCheckpoint(CheckpointID id)

c*[\(RS\\_HM\\_09254,](#page-12-4) [RS\\_HM\\_09249\)](#page-10-0)*

<span id="page-48-10"></span><span id="page-48-0"></span>**7.1.2 Reporting health status**

c*[\(RS\\_HM\\_09257,](#page-13-6) [RS\\_HM\\_09249\)](#page-10-0)*

c*[\(RS\\_HM\\_09159,](#page-7-3) [RS\\_HM\\_09249\)](#page-10-0)*

component.

service.

49 of 60

<span id="page-48-2"></span>**7.1.4 Init / DeInit**

<sup>1</sup> Init()

ize the service. <sup>1</sup> DeInit()

method to report the health status information

<span id="page-48-9"></span>**[SWS\_HM\_00448] ReportHealthStatus** d[Health Monitoring](#page-5-0) shall provide a

<span id="page-48-6"></span>**[SWS\_HM\_00449] ReportHealthMonitoring** d[Health Monitoring](#page-5-0) shall provide a method to report the information collected and determined by one [Health Moni](#page-5-0)[toring](#page-5-0) component, so that they can be forwarded to another [Health Monitoring](#page-5-0)

<span id="page-48-4"></span>**[SWS\_HM\_00455] Init** d[Health Monitoring](#page-5-0) shall provide a method to initialize the

c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_09235,](#page-9-3) [RS\\_HM\\_09255,](#page-12-1) [RS\\_HM\\_09249\)](#page-10-0)*

<span id="page-48-5"></span>**[SWS\_HM\_00456] DeInit** d[Health Monitoring](#page-5-0) shall provide a method to deinitial-

c*[\(RS\\_HM\\_09222,](#page-8-0) [RS\\_HM\\_09125,](#page-7-2) [RS\\_HM\\_09235,](#page-9-3) [RS\\_HM\\_09255,](#page-12-1) [RS\\_HM\\_09249\)](#page-10-0)*

<span id="page-48-7"></span>**[SWS\_HM\_00457] GetLocalStatus** d[Health Monitoring](#page-5-0) shall provide a method

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

to report the Local Status of a [Supervised Entity](#page-6-6) to the application.

<span id="page-48-3"></span>**7.1.5 Retrieving Supervision Status from application**

<sup>1</sup> GetLocalStatus(LocalStatusType\* LocalStatus)

<span id="page-48-8"></span>c*[\(RS\\_HM\\_09237,](#page-9-4) [RS\\_HM\\_09249\)](#page-10-0)*

<sup>1</sup> ReportHealthStatus(HealthStatusID id, HealthStatus status)

<span id="page-48-1"></span>**7.1.3 Forwarding information between health monitoring components**

<sup>1</sup> ReportHealthMonitoring(HealthMonitoring montoringData)

**[SWS\_HM\_00458] GetGlobalStatus** d[Health Monitoring](#page-5-0) shall provide a method to report the Global Status to which the specified [Supervised Entity](#page-6-6) belongs to

<span id="page-49-6"></span>**[SWS\_HM\_00450] TriggerErrorHandler** d[Health Monitoring](#page-5-0) shall provide a

<span id="page-49-5"></span>**[SWS\_HM\_00451] SetWatchdogCondition** d[Health Monitoring](#page-5-0) shall provide a

c*[\(RS\\_HM\\_09244,](#page-10-2) [RS\\_HM\\_09245,](#page-10-3) [RS\\_HM\\_09246,](#page-10-4) [RS\\_HM\\_09247,](#page-10-5) [RS\\_HM\\_09248,](#page-10-6)*

This chapter specifies a configuration model of [Health Monitoring](#page-5-0). The options

This configuration, which is abstract and platform-independent is supposed to be im-

<span id="page-49-7"></span>The configuration of a [Machine](#page-49-7) (representing MCU, virtual machine, partition) is split

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

plemented/instantiated by the specific platforms, e.g. by AUTOSAR AP.

method to trigger a defined error handler, providing the identifier of this error.

<sup>1</sup> GetGlobalStatus(GlobalStatusType\* GlobalStatus)

This section specified an API that is used by [Health Monitoring](#page-5-0).

the application.

c*[\(RS\\_HM\\_09237,](#page-9-4) [RS\\_HM\\_09249\)](#page-10-0)*

<span id="page-49-1"></span>**7.2.1 Triggering error handling**

c*[\(RS\\_HM\\_09159,](#page-7-3) [RS\\_HM\\_09249\)](#page-10-0)*

method to control the watchdog drivers.

<sup>1</sup> ControlWatchdog(ControlData control)

*[RS\\_HM\\_09028,](#page-7-4) [RS\\_HM\\_09226,](#page-9-5) [RS\\_HM\\_09249\)](#page-10-0)*

<span id="page-49-3"></span>**8 Configuration Parameters**

defined here are referenced/used in chapter [6.](#page-13-1)

<span id="page-49-4"></span>**8.1 Overall configuration**

into two categories:

50 of 60

<span id="page-49-2"></span>**7.2.2 Controlling watchdog**

<sup>1</sup> TriggerErrorHandler(ErrorID id)

<span id="page-49-0"></span>**7.2 Assumed API**

1. [ModeIndependentSettings](#page-52-3) - containing only static information: what are pos-

2. [ModeDependentSettings](#page-53-4) - containing all supervision function configurations.

A system is made of several [Machines](#page-5-11). Therefore, [Health Monitoring](#page-5-0) is allocated

It is possible that there are several independent suppliers of software for the same [Machine](#page-5-11). Therefore, each of suppliers can supply any part of the configuration, for

[ModeDependentSettings](#page-53-4) contains also the configuration of watchdogs - but this

The definitions of [Machines](#page-5-11) (machines/virtual machines/partitions) and [Supervi](#page-6-7)[sion Modes](#page-6-7) are assumed to be provided externally (by other specifications) therefore

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

sible [SupervisedEntity](#page-52-2)s and possible [HealthChannel](#page-53-5)s

It means all supervision configuration is fully mode-dependent.

to a specific [Machine](#page-5-11).

any configuration classes.

they are only referenced here.

51 of 60

part is not standardized (marked in blue).

**Figure 8.1: Overall configuration**

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

52 of 60

<span id="page-52-0"></span>**8.2 Mode-independent settings**

safe API to Applications.

runtime of a software.

<span id="page-52-1"></span>**8.2.1 [Supervised Entity](#page-6-6)**

[visedEntity](#page-52-2)s and possible [HealthChannel](#page-53-5).

<span id="page-52-4"></span>A [SupervisedEntity](#page-52-2) has the following options:

<span id="page-52-5"></span>2. [ID](#page-52-5): Globally unique identifier (number)

namespace as a part of the identificaiton.

A [Checkpoint](#page-54-2) has the following options:

sponding to the checkpoints.

53 of 60

1. [Name](#page-52-4): Globally unique name identifier, used by Applications

<span id="page-52-3"></span>[ModeIndependentSettings](#page-52-3) contain static information: what are possible [Super-](#page-52-2)

Implementation hint: This part of configuration is typically used to generate the type-

<span id="page-52-2"></span>A [SupervisedEntity](#page-52-2) is a collection of [Checkpoint](#page-54-2)s that can occur during the

Note that on AUTOSAR AP, the uniqueness of the name can be ensured by using a

1. [Name](#page-52-4): Name, used by Applications, unique within the [SupervisedEntity](#page-52-2).

2. [ID](#page-52-5): Identifier of the [Checkpoint](#page-54-2), unique within the [SupervisedEntity](#page-52-2).

**Figure 8.2: [Supervised Entity](#page-6-6)**

Note: On AUTOSAR AP, a [Supervised Entity](#page-6-6) results with an enum, named after the [Supervised Entitys](#page-6-6) namespace and name, with the enumerations corre-

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

<span id="page-53-5"></span>[HealthChannel](#page-53-5)is an information that is being monitored that has already been determined by the supplier and classified according to the possible health status values.

For example, a [HealthChannel](#page-53-5) can be a "Motor Temperature" its [HealthChannel](#page-53-5)s:

<span id="page-53-7"></span>3. [HealthStatusInitValue](#page-53-7): Initial value of the corresponding Health Status.

1. [Name](#page-52-4): Name, used by Applications, unique within the [HealthChannel](#page-53-5)

2. [ID](#page-52-5): Identifier of the [HealthStatus](#page-53-6), unique within the [HealthChannel](#page-53-5).

**Figure 8.3: [Health Channel](#page-5-12)**

Implementation hint: This part of configuration is typically used by non-generated code

<span id="page-53-3"></span>[AliveSupervision](#page-53-3) checks the amount of reported alive indications within the [AliveReferenceCycle](#page-54-4), which is to be within [ExpectedAliveIndications](#page-54-3) -

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

<span id="page-53-4"></span>[ModeDependentSettings](#page-53-4) contain all supervision function configurations.

[MaxMargin](#page-54-6) and [ExpectedAliveIndications](#page-54-3) - [MaxMargin](#page-54-6).

<span id="page-53-6"></span>[HealthStatus](#page-53-6) represents a possible value of the [HealthChannel](#page-53-5).

1. [Name](#page-52-4): Globally unique name identifier, used by Applications.

<span id="page-53-0"></span>**8.2.2 [Health Channel](#page-5-12)**

A [HealthChannel](#page-53-5) has the following options:

2. [ID](#page-52-5): Globally unique identifier (number)

A [HealthStatus](#page-53-6) has the following options:

<span id="page-53-1"></span>**8.3 Mode-dependent settings**

to perform the supervision at runtime.

<span id="page-53-2"></span>**8.3.1 [Alive Supervision](#page-4-3)**

54 of 60

"HH", "'H", "OK".

<span id="page-54-4"></span>[AliveSupervision](#page-53-3) has the following options:

[erenceCycle](#page-54-4)

[erenceCycle](#page-54-4)

<span id="page-54-0"></span>**8.3.2 [Deadline Supervision](#page-5-1)**

55 of 60

<span id="page-54-8"></span><span id="page-54-1"></span>[DeadlineSupervision](#page-54-1) has the following options:

<span id="page-54-7"></span>1. [MaxDeadline](#page-54-8): longest time span allowed.

2. [MinDeadline](#page-54-7): shortest time span allowed.

[Checkpoint](#page-54-2) against the expected/configured amount.

[Checkpoint](#page-54-2) within [AliveReferenceCycle](#page-54-4)

several instances) share the same Checkpoint identification.

1. [AliveReferenceCycle](#page-54-4): time period at which the [Alive Supervision](#page-4-3) mechanism compares the amount of received [Alive Indications](#page-4-5) of the

<span id="page-54-3"></span>2. [ExpectedAliveIndications](#page-54-3): the amount of expected alive indications of the

<span id="page-54-6"></span>3. [MaxMargin](#page-54-6): amount of acceptable missing alive indications within [AliveRef-](#page-54-4)

<span id="page-54-5"></span>4. [MinMargin](#page-54-5): amount of acceptable additional alive indications within [AliveRef-](#page-54-4)

<span id="page-54-2"></span>A [Checkpoint](#page-54-2) uniquely identifies a specific location in source code. Different executions of the same code (e.g. due to multithreading or running the same application in

**Figure 8.4: [Alive Supervision](#page-4-3)**

**Figure 8.5: [Deadline Supervision](#page-5-1)**

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

<span id="page-55-0"></span>**8.3.3 [Logical Supervision](#page-5-2)**

<span id="page-55-1"></span>**8.3.4 Global Supervision**

determined)

56 of 60

sidered GLOBAL\_STATUS\_STOPPED.

<span id="page-55-2"></span>[LogicalSupervision](#page-55-2) is a collection of [CheckpointTransition](#page-55-3)s.

and/or the final [Checkpoint](#page-54-2)s by referring to those [Checkpoint](#page-54-2)s.

and forks in the graph (e.g. from A you can go to B or to C).

As [LogicalSupervision](#page-55-2) represents a graph, so it is possible to configure the initial

<span id="page-55-5"></span><span id="page-55-4"></span><span id="page-55-3"></span>A [CheckpointTransition](#page-55-3) has its [Source](#page-55-4) and [Target](#page-55-5) [Checkpoint](#page-54-2). One [Checkpoint](#page-54-2) can have multiple Transitions - this way it is possible to configure merges

**Figure 8.6: [Logical Supervision](#page-5-2)**

<span id="page-55-6"></span>A [GlobalSupervision](#page-55-6) is an overall state of a software subsystem. There can one

1. [SupervisionCycle](#page-55-8): at which cycle the [GlobalSupervision](#page-55-6) and its contained [LocalSupervision](#page-56-1)s are executed (i.e. at which cycle the new state is

<span id="page-55-7"></span>2. [ExpiredSupervisionCyclesTolerance](#page-55-7): maximum acceptable amount [Su](#page-55-8)[pervisionCycle](#page-55-8)s in the global state GLOBAL\_STATUS\_EXPIRED before it is con-

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

<span id="page-55-8"></span>or a few [GlobalSupervision](#page-55-6)s per [Machine](#page-49-7). It has the following options:

**A [LogicalSupervision](#page-55-2) can be seen one graph**.

<span id="page-56-1"></span>[GlobalSupervision](#page-55-6) is a "worst-of" of all contained [LocalSupervision](#page-56-1)s.

<span id="page-56-2"></span>It has the following option:

[AliveSupervision](#page-53-3).

<span id="page-56-0"></span>**8.3.5 [Arbitration](#page-56-3)**

<span id="page-56-4"></span><span id="page-56-3"></span>[Arbitration](#page-56-3) has the following option:

The [Arbitration](#page-56-3) has three parts:

[icalExpression](#page-57-1)s

based on it.

57 of 60

ered LOCAL\_STATUS\_EXPIRED.

[LocalSupervision](#page-56-1) represents the state of a a group of [AliveSupervision](#page-53-3)s, which have the same [SupervisionCycle](#page-55-8) as their parent [GlobalSupervision](#page-55-6)s.

1. [FailedSupervisionCyclesTolerance](#page-56-2): maximum acceptable amount [Su](#page-55-8)[pervisionCycle](#page-55-8)s in the local state LOCAL\_STATUS\_FAILED before it is consid-

Note that the option [FailedSupervisionCyclesTolerance](#page-56-2) is used only for

There is no fixed relation between [SupervisedEntity](#page-52-2) on one side and [LocalSu-](#page-56-1)

**Figure 8.7: [Global Supervision Status](#page-5-10)**

1. [ArbitrationCycle](#page-56-4): time period at which the [Arbitration](#page-56-3) is performed.

1. [Condition](#page-57-0): boolean conditions representing if a condition is fulfilled or not

2. [LogicalExpression](#page-57-1): logical expressions built on [Condition](#page-57-0)s or other [Log-](#page-57-1)

3. [Rule](#page-57-2): it takes the result of one [LogicalExpression](#page-57-1) and it defines the reaction

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

[pervision](#page-56-1) or [GlobalSupervision](#page-55-6) on another side - it is fully configurable.

<span id="page-57-0"></span>One [Condition](#page-57-0) is a boolean and it is built by a reference to two elements:

One [LogicalExpression](#page-57-1) is built on top of [Condition](#page-57-0)s or/and other [LogicalEx](#page-57-1)[pression](#page-57-1)s, connected with [LogicalOperator](#page-57-4)s. It is a boolean equation, e.g. c1

1. [LogicalOperator](#page-57-4) a boolean operator used to connect [Condition](#page-57-0)s and/or

1. [RuleInitState](#page-57-3) that defines the value before the [Condition](#page-57-0)s are available.

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

The [Rule](#page-57-2) is considered true (active) if its [Condition](#page-57-0) is true.

1. [HealthChannel](#page-53-5) + [HealthStatus](#page-53-6) value or

2. [AliveSupervision](#page-53-3) + [LocalSupervision](#page-56-1) value or

3. [DeadlineSupervision](#page-54-1) + [LocalSupervision](#page-56-1) value or

4. [LogicalSupervision](#page-55-2) + [LocalSupervision](#page-56-1) value or

5. [GlobalSupervision](#page-55-6) + [LocalSupervision](#page-56-1) value.

<span id="page-57-1"></span>Example: condition c1 meaning that "MotorEngine == HH"

<span id="page-57-4"></span>or c2. It has the following option:

[LogicalExpression](#page-57-1)s

<span id="page-57-3"></span><span id="page-57-2"></span>[Rule](#page-57-2) has the following option:

58 of 60

**Figure 8.8: Arbitration**

<span id="page-58-2"></span>[DeterminationOfActions](#page-58-2) is a collection of [ActionList](#page-58-1)s to be performed.

of a reaction based on the result of the [LogicalExpression](#page-57-1):

<span id="page-58-4"></span>the role [TrueActionList](#page-58-4) will be indicated for execution

<span id="page-58-5"></span>the role [FalseActionList](#page-58-5) will be indicated for execution

mantics of the indicated action list. It can contains the following values:

A [Rule](#page-57-2) takes the result of exactly one [LogicalExpression](#page-57-1) and defines the handling

1. if the [LogicalExpression](#page-57-1) evaluates to true the [ActionList](#page-58-1) referenced in

2. if the [LogicalExpression](#page-57-1) evaluates to false the [ActionList](#page-58-1) referenced in

<span id="page-58-1"></span>The [ActionList](#page-58-1) collects an ordered list of [ActionItem](#page-59-0)s to be executed when the

The parameter [ActionListExecution](#page-58-3) of [ActionList](#page-58-1) defines the execution se-

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

<span id="page-58-0"></span>**8.3.6 Determination of Action**

<span id="page-58-3"></span>[ActionList](#page-58-1) is executed.

59 of 60

<span id="page-59-1"></span>1. [triggeredOnChange](#page-59-1): Actions shall only be executed when the evaluation re-

<span id="page-59-2"></span>2. [triggeredOnEvaluation](#page-59-2): Actions shall be executed every time the evalua-

<span id="page-59-0"></span>The definition of [ActionItem](#page-59-0) is not standardized (marked in blue). It could be e.g.:

2. request to re-establish (reenter) the current mode, possibly by doing the reset

**Figure 8.9: Determination of Action**

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

sult of the corresponding rule changes

tion of the corresponding rule is done

4. immedate reset by direct invocation of low-level drivers

5. wrong triggering of HW watchdogs, resulting with immediate reset.

1. request to switch to another mode

3. request to do soft reboot

60 of 60