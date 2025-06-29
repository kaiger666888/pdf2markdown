• Change document type from SWS to

• Remove arbitration rules and actions • Remove HealthChannel supervision

• Add SystemHealthMonitoring • Remove spec item numbers from

• Clarifications in specification of

• Deleted parameter "'number of

• Removed SWS\_HM\_00071 • Changed Document Status from

instances"' from HealthChannel and

**Document Title** Specification of Health

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 1.5.1

**Document Identification No** 850

Monitoring

**Document Change History**

ASWS

API chapter

supervisions

SupervisedEntity

Final to published

SWS\_HM\_00461

requirements

trace items

1 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

• Updated acronyms table

• Added chapter with not applicable

• Updated traceability to requirements

• Moved figures out of requirement

• Added SWS\_HM\_00460 and

of RS Health Monitoring

• Added API for retrieving supervision

• Clarified error recovery actions • Modified parameter configuration

• Several editorial changes

• Initial release as "draft"

status

2 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

2018-10-29 1.5.0

2018-03-29 1.4.0

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and abbreviations](#page-5-2) 6

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-8-0) 9

[5 Requirements Tracing](#page-8-3) 9

[6 Functional specification](#page-13-0) 14

[6.1 Functional Overview](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [6.1.1 Functional Interfaces](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . 14

[6.1.2 Basic concepts -](#page-15-0) Supervised Entitys, Checkpoints,

[6.1.3 Execution of Supervision Functions](#page-16-0) . . . . . . . . . . . . . . 17 6.1.3.1 [Alive Supervision](#page-16-1) . . . . . . . . . . . . . . . . . 17 6.1.3.2 [Deadline Supervision](#page-16-2) . . . . . . . . . . . . . . 17 6.1.3.3 [Logical Supervision](#page-16-3) . . . . . . . . . . . . . . . 17

[6.1.4 Determination of Supervision Status](#page-17-0) . . . . . . . . . . . . . . 18 [6.1.4.1 Rule Pocessing](#page-17-1) . . . . . . . . . . . . . . . . . . . . . 18 [6.1.4.2 Watchdog Control](#page-17-2) . . . . . . . . . . . . . . . . . . . 18 [6.1.4.3 Error Handling](#page-17-3) . . . . . . . . . . . . . . . . . . . . . 18 [6.1.5 Functional Decomposition](#page-17-4) . . . . . . . . . . . . . . . . . . . . 18

[Results](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 6.2.1 [Alive Supervision](#page-19-1) . . . . . . . . . . . . . . . . . . . . . 20 6.2.1.1 [Alive Supervision](#page-20-0) Configuration . . . . . . . . . 21 6.2.1.2 [Alive Supervision](#page-22-0) Algorithm . . . . . . . . . . . 23 6.2.2 [Deadline Supervision](#page-23-0) . . . . . . . . . . . . . . . . . . . 24 6.2.2.1 [Deadline Supervision](#page-23-1) Configuration . . . . . . 24 6.2.2.2 [Deadline Supervision](#page-26-0) Algorithm . . . . . . . . 27 6.2.3 [Logical Supervision](#page-26-1) . . . . . . . . . . . . . . . . . . . . 27 6.2.3.1 [Logical Supervision](#page-27-0) Configuration . . . . . . . 28 6.2.3.2 [Logical Supervision](#page-30-0) Algorithm . . . . . . . . . 31

[6.3 Determination of Supervision Status](#page-31-0) . . . . . . . . . . . . . . . . . . . 32 6.3.1 Determination of [Local Supervision Status](#page-31-1) . . . . . . 32 6.3.2 Determination of [Global Supervision Status](#page-36-0) . . . . . 37 [6.3.3 Effect of changing Mode](#page-40-0) . . . . . . . . . . . . . . . . . . . . 41 [6.4 System Health Monitoring](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . 42 [6.4.1 System Health Monitoring Architecture](#page-42-0) . . . . . . . . . . . . 43

4 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

[6.2 Execution of Supervision Functions and Determination of Supervision](#page-19-0)

Graphs, [Supervision Mode](#page-15-0) . . . . . . . . . . . . . . . . . 16

[4.1 Limitations and conditions of use](#page-8-1) . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . 9

[1.1 Input documents and related standards and norms](#page-5-1) . . . . . . . . . . . 6

**Table of Contents**

[6.4.2 Concept of Health Indicator](#page-43-0) . . . . . . . . . . . . . . . . . . . 44 [6.4.3 HealthIndicator format](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . 45 [6.4.4 Abstract interfaces](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . 46 [6.4.5 Usage of HealthIndicators](#page-46-0) . . . . . . . . . . . . . . . . . . . . 47 [6.4.5.1 HealthIndicator for Degradation](#page-46-1) . . . . . . . . . . . . 47 [6.4.5.2 Health of Service](#page-46-2) . . . . . . . . . . . . . . . . . . . . 47

[7 Health Monitoring API specification](#page-47-0) 48

[8 Configuration Parameters](#page-48-4) 49

[8.1 Overall configuration](#page-48-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [8.2 Mode-independent settings](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . 52 8.2.1 [Supervised Entity](#page-51-1) . . . . . . . . . . . . . . . . . . . . . 52

[8.3 Mode-dependent settings](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . 53 8.3.1 [Alive Supervision](#page-52-1) . . . . . . . . . . . . . . . . . . . . . 53 8.3.2 [Deadline Supervision](#page-53-0) . . . . . . . . . . . . . . . . . . . 54 8.3.3 [Logical Supervision](#page-53-1) . . . . . . . . . . . . . . . . . . . . 54 [8.3.4 Global Supervision](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . 55

5 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

[7.1 Provided API](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.1.1 Reporting](#page-47-2) Checkpoints . . . . . . . . . . . . . . . . . . . . 48 [7.1.2 Reporting health status](#page-47-3) . . . . . . . . . . . . . . . . . . . . . 48 [7.1.3 Forwarding information between health monitoring components](#page-47-4) 48 [7.1.4 Init / DeInit](#page-47-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.1.5 Retrieving Supervision Status from application](#page-48-0) . . . . . . . . 49 [7.2 Assumed API](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.2.1 Triggering error handling](#page-48-2) . . . . . . . . . . . . . . . . . . . . 49 [7.2.2 Controlling watchdog](#page-48-3) . . . . . . . . . . . . . . . . . . . . . . 49

<span id="page-5-0"></span>**1 Introduction and functional overview**

Health monitoring has the following error detection functions:

Health Monitoring.

quency

well.

[Checkpoints](#page-6-1)

relevant requirements from this standard.

several platforms are provided in this document.

<span id="page-5-2"></span>**2 Acronyms and abbreviations**

that are not included in the AUTOSAR Glossary [\[3\]](#page-8-5).

**Abbreviation / Acronym: Description:**

<span id="page-5-1"></span>**1.1 Input documents and related standards and norms**

This document specifies the functionality on the [Health Monitoring](#page-6-0) and System

[Health Monitoring](#page-6-0) is required by [\[1,](#page-7-1) ISO 26262] (under the terms control flow monitoring, external monitoring facility, watchdog, logical monitoring, temporal monitoring, program sequence monitoring) and this specification is supposed to address all

1. [Alive Supervision](#page-5-3) - checking if [Checkpoints](#page-6-1) happens with a correct fre-

2. [Deadline Supervision](#page-6-2) - checking the delta time between two [Checkpoints](#page-6-1)

3. [Logical Supervision](#page-6-3) - checking for correct sequence of execution of

The [Health Monitoring](#page-6-0) is supposed to be implemented by AUTOSAR classic platform and AUTOSAR adaptive platform. It may be implemented by other platforms as

The [Health Monitoring](#page-6-0) requirements are specified in [\[2,](#page-8-4) RS HealthMonitoring].

The System Health Monitoring introduces platform agnostic health monitoring. It aims to abstract the health monitoring on a system level by sharing of health information between different Adaptive, Classic or non-AUTOSAR platforms. The health information shall be shared between different platforms using a standardized format of [Health](#page-7-2) [Indicators](#page-7-2). The abstract interfaces for exchanging the health information across

The glossary below includes acronyms and abbreviations relevant to Health Monitoring

<span id="page-5-4"></span>Alive Indication An indication of a Supervised Entity to signal its aliveness

<span id="page-5-3"></span>Alive Supervision Kind of supervision that checks if a Supervised Entity executed in a correct frequency.

6 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

by calling a checkpoint used for Alive Supervision.

<span id="page-6-1"></span>Checkpoint A point in the control flow of a Supervised Entity where the activity

<span id="page-6-2"></span>Deadline Supervision Kind of supervision that checks if the execution time between two

<span id="page-6-7"></span>Final Checkpoint The ending Checkpoint of a Graph. There can be zero or more Final Checkpoints for each Graph.

<span id="page-6-10"></span>Global Supervision Status Status that summarizes the Local Supervision Status of all Su-

<span id="page-6-5"></span>Graph A set of Checkpoints connected through Transitions, where at

Health Channel Channel providing information about the health status of a

<span id="page-6-8"></span>Health Channel Supervision Kind of supervision that checks if the health indicators registered

<span id="page-6-0"></span>Health Monitoring Supervision of the software behaviour for correct timing and se-

<span id="page-6-4"></span>Health Status A set of states that are relevant to the supervised software (e.g.

Health Status Supervision Check if the health indicators registered by the supervised software are within the tolerances/limits.

<span id="page-6-6"></span>Initial Checkpoint The starting Checkpoint of a Graph. There can be one or more Initial Checkpoints for each Graph.

<span id="page-6-3"></span>Logical Supervision Kind of online supervision of software that checks if the soft-

<span id="page-6-9"></span>Local Supervision Status Status that represents the current result of Alive Supervision,

7 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

pervised Entities of a software subsystem.

Checkpoints is within minimum/maximum time limit.

least one of Checkpoints is an Initial Checkpoint. There is a path (through Transitions) between any two Checkpoints of the Graph.

(sub)system. This might be the Global Supervision Status of an application, the result any test routine or the status reported by a (sub)system (e.g. voltage monitoring, OS kernel, ECU status,

by the supervised software are within the tolerances/limits.

a Voltage State, an application state, the result of a RAM moni-

ware (Supervised Entity or set of Supervised Entities) is executed in the sequence defined by the programmer (by the developed

Deadline Supervision and Logical Supervision of a single Super-

is reported.

...).

quence.

code).

<span id="page-6-11"></span>Machine see [\[3\]](#page-8-5) AUTOSAR Glossary

vised Entity.

Platform Health Management [Health Monitoring](#page-6-0) for the Adaptive Platform

toring algorithm).

in the supervision. A Supervised Entity denotes a collection of Checkpoints within the corresponding software component type. A software component type can include zero, one or more Supervised Entities. A Supervised Entity may be instantiated multiple times, in which case each instance is independently supervised.

are mutually exclusive and all Supervised Entities are in the same Supervision Mode. A mode can be e.g. Startup, Shutdown, Low

a (Sub)-system. It provides Health Indicators that can be used for system wide error handling across several Classic, Adaptive

<span id="page-7-4"></span>Supervised Entity A whole or part of a software component type which is included

<span id="page-7-5"></span>Supervision Mode An overall state of a microcontroller or virtual machine. Modes

<span id="page-7-2"></span>Health Indicator Health Indicator provides an evaluation metric of current system

<span id="page-7-6"></span>System Health Monitor(SHM) System Health Monitor is responsible for monitoring the health of

and any third party platforms.

<span id="page-7-7"></span>Local Health Monitor Local Health Monitor gathers health information of the platform on which it is deployed.

<span id="page-7-10"></span>Health Indicator Interface Health Indicator Interface is an interface used for communication

<span id="page-7-3"></span>Health Service Health Service is a service blueprint containing Health Indicators

<span id="page-7-8"></span>Performance The Performance rates the performance with respect to malfunc-

<span id="page-7-9"></span>Reliability Reliability evaluates how much to trust the system due to uncer-

**Table 2.1: Acronyms**

8 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

tioning behavior.

performance with regard to safety requirements.

of Health Indicators using a standardized service field.

attached by the service provider in a standardized service field.

power.

<span id="page-7-11"></span>ServiceHI A field in [HealthService](#page-7-3).

SOTIF Safety Of The Intended Functionality [\[4\]](#page-8-6).

tainties.

<span id="page-7-1"></span>[1] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

SE Supervised Entity.

<span id="page-7-0"></span>**3 Related documentation**

**References**

<http://www.iso.org>

<span id="page-8-4"></span>[2] Requirements on Health Monitoring AUTOSAR\_RS\_HealthMonitoring

<span id="page-8-7"></span>[5] Explanation of System Health Monitoring AUTOSAR\_EXP\_SystemHealthMonitoring

AUTOSAR\_SWS\_WatchdogManager

AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-8-0"></span>**4 Constraints and assumptions**

<span id="page-8-1"></span>**4.1 Limitations and conditions of use**

faces are not provided in R20-11.

<span id="page-8-2"></span>**4.2 Applicability to car domains**

<span id="page-8-3"></span>**5 Requirements Tracing**

as a part of AUTOSAR.

No restrictions.

<span id="page-8-8"></span>[6] Specification of Watchdog Manager

<span id="page-8-6"></span>[4] ISO/PAS 21448:2019 – Road vehicles – Safety of the intended functionality

<span id="page-8-9"></span>[7] Specification of Platform Health Management for Adaptive Platform

• The logic for determination of [Health Indicator](#page-7-2) values is not standardized

• Concrete mappings for abstract interfaces to Classic or Adaptive Platform inter-

9 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

AUTOSAR\_TR\_Glossary

<http://www.iso.org>

<span id="page-8-5"></span>[3] Glossary

[\[ASWS\\_HM\\_00074\]](#page-22-1) [\[ASWS\\_HM\\_00076\]](#page-38-0) [\[ASWS\\_HM\\_00077\]](#page-39-0) [\[ASWS\\_HM\\_00078\]](#page-38-1) [\[ASWS\\_HM\\_00083\]](#page-23-2) [\[ASWS\\_HM\\_00098\]](#page-22-2) [\[ASWS\\_HM\\_00117\]](#page-39-1) [\[ASWS\\_HM\\_00200\]](#page-32-0) [\[ASWS\\_HM\\_00201\]](#page-33-0) [\[ASWS\\_HM\\_00202\]](#page-33-1) [\[ASWS\\_HM\\_00203\]](#page-33-2) [\[ASWS\\_HM\\_00204\]](#page-34-0) [\[ASWS\\_HM\\_00205\]](#page-34-1) [\[ASWS\\_HM\\_00206\]](#page-35-0) [\[ASWS\\_HM\\_00207\]](#page-35-1) [\[ASWS\\_HM\\_00208\]](#page-35-2) [\[ASWS\\_HM\\_00209\]](#page-35-3) [\[ASWS\\_HM\\_00213\]](#page-37-0) [\[ASWS\\_HM\\_00214\]](#page-38-2) [\[ASWS\\_HM\\_00215\]](#page-39-2) [\[ASWS\\_HM\\_00216\]](#page-39-3) [\[ASWS\\_HM\\_00217\]](#page-39-4) [\[ASWS\\_HM\\_00218\]](#page-39-5) [\[ASWS\\_HM\\_00221\]](#page-40-1) [\[ASWS\\_HM\\_00268\]](#page-33-3) [\[ASWS\\_HM\\_00269\]](#page-33-4) [\[ASWS\\_HM\\_00285\]](#page-38-3) [\[ASWS\\_HM\\_00286\]](#page-38-4) [\[ASWS\\_HM\\_00291\]](#page-35-4) [\[ASWS\\_HM\\_00300\]](#page-34-2) [\[ASWS\\_HM\\_00387\]](#page-37-1) [\[ASWS\\_HM\\_00440\]](#page-36-1) [\[ASWS\\_HM\\_00441\]](#page-32-1)

[\[ASWS\\_HM\\_00077\]](#page-39-0) [\[ASWS\\_HM\\_00117\]](#page-39-1) [\[ASWS\\_HM\\_00202\]](#page-33-1) [\[ASWS\\_HM\\_00203\]](#page-33-2) [\[ASWS\\_HM\\_00204\]](#page-34-0) [\[ASWS\\_HM\\_00205\]](#page-34-1) [\[ASWS\\_HM\\_00206\]](#page-35-0) [\[ASWS\\_HM\\_00215\]](#page-39-2) [\[ASWS\\_HM\\_00216\]](#page-39-3) [\[ASWS\\_HM\\_00219\]](#page-40-2) [\[ASWS\\_HM\\_00220\]](#page-40-3) [\[ASWS\\_HM\\_00300\]](#page-34-2)

**Requirement Description Satisfied by**

an Alive Supervision

<span id="page-9-0"></span>**[RS\_HM\_09125]** Health Monitoring shall provide

<span id="page-9-1"></span>**[RS\_HM\_09163]** Health Monitoring shall provide

configurable tolerances for detected errors and configurable

delays of error reactions.

10 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

[\[ASWS\\_HM\\_00076\]](#page-38-0) [\[ASWS\\_HM\\_00077\]](#page-39-0) [\[ASWS\\_HM\\_00078\]](#page-38-1) [\[ASWS\\_HM\\_00117\]](#page-39-1) [\[ASWS\\_HM\\_00200\]](#page-32-0) [\[ASWS\\_HM\\_00201\]](#page-33-0) [\[ASWS\\_HM\\_00202\]](#page-33-1) [\[ASWS\\_HM\\_00203\]](#page-33-2) [\[ASWS\\_HM\\_00204\]](#page-34-0) [\[ASWS\\_HM\\_00205\]](#page-34-1) [\[ASWS\\_HM\\_00206\]](#page-35-0) [\[ASWS\\_HM\\_00207\]](#page-35-1) [\[ASWS\\_HM\\_00208\]](#page-35-2) [\[ASWS\\_HM\\_00209\]](#page-35-3) [\[ASWS\\_HM\\_00213\]](#page-37-0) [\[ASWS\\_HM\\_00214\]](#page-38-2) [\[ASWS\\_HM\\_00215\]](#page-39-2) [\[ASWS\\_HM\\_00216\]](#page-39-3) [\[ASWS\\_HM\\_00217\]](#page-39-4) [\[ASWS\\_HM\\_00218\]](#page-39-5) [\[ASWS\\_HM\\_00221\]](#page-40-1) [\[ASWS\\_HM\\_00252\]](#page-30-1) [\[ASWS\\_HM\\_00268\]](#page-33-3) [\[ASWS\\_HM\\_00269\]](#page-33-4) [\[ASWS\\_HM\\_00271\]](#page-30-2) [\[ASWS\\_HM\\_00273\]](#page-31-2) [\[ASWS\\_HM\\_00285\]](#page-38-3) [\[ASWS\\_HM\\_00286\]](#page-38-4) [\[ASWS\\_HM\\_00291\]](#page-35-4) [\[ASWS\\_HM\\_00295\]](#page-30-3) [\[ASWS\\_HM\\_00296\]](#page-30-4) [\[ASWS\\_HM\\_00297\]](#page-31-3) [\[ASWS\\_HM\\_00300\]](#page-34-2) [\[ASWS\\_HM\\_00331\]](#page-31-4) [\[ASWS\\_HM\\_00387\]](#page-37-1) [\[ASWS\\_HM\\_00440\]](#page-36-1) [\[ASWS\\_HM\\_00441\]](#page-32-1)

**Requirement Description Satisfied by**

a Logical Supervision

11 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

<span id="page-10-0"></span>**[RS\_HM\_09222]** Health Monitoring shall provide

[\[ASWS\\_HM\\_00076\]](#page-38-0) [\[ASWS\\_HM\\_00077\]](#page-39-0) [\[ASWS\\_HM\\_00078\]](#page-38-1) [\[ASWS\\_HM\\_00117\]](#page-39-1) [\[ASWS\\_HM\\_00200\]](#page-32-0) [\[ASWS\\_HM\\_00201\]](#page-33-0) [\[ASWS\\_HM\\_00202\]](#page-33-1) [\[ASWS\\_HM\\_00203\]](#page-33-2) [\[ASWS\\_HM\\_00204\]](#page-34-0) [\[ASWS\\_HM\\_00205\]](#page-34-1) [\[ASWS\\_HM\\_00206\]](#page-35-0) [\[ASWS\\_HM\\_00207\]](#page-35-1) [\[ASWS\\_HM\\_00208\]](#page-35-2) [\[ASWS\\_HM\\_00209\]](#page-35-3) [\[ASWS\\_HM\\_00213\]](#page-37-0) [\[ASWS\\_HM\\_00214\]](#page-38-2) [\[ASWS\\_HM\\_00215\]](#page-39-2) [\[ASWS\\_HM\\_00216\]](#page-39-3) [\[ASWS\\_HM\\_00217\]](#page-39-4) [\[ASWS\\_HM\\_00218\]](#page-39-5) [\[ASWS\\_HM\\_00221\]](#page-40-1) [\[ASWS\\_HM\\_00228\]](#page-26-2) [\[ASWS\\_HM\\_00229\]](#page-26-3) [\[ASWS\\_HM\\_00268\]](#page-33-3) [\[ASWS\\_HM\\_00269\]](#page-33-4) [\[ASWS\\_HM\\_00285\]](#page-38-3) [\[ASWS\\_HM\\_00286\]](#page-38-4) [\[ASWS\\_HM\\_00291\]](#page-35-4) [\[ASWS\\_HM\\_00294\]](#page-26-4) [\[ASWS\\_HM\\_00299\]](#page-26-5) [\[ASWS\\_HM\\_00300\]](#page-34-2) [\[ASWS\\_HM\\_00354\]](#page-26-6) [\[ASWS\\_HM\\_00387\]](#page-37-1) [\[ASWS\\_HM\\_00440\]](#page-36-1) [\[ASWS\\_HM\\_00441\]](#page-32-1)

[\[ASWS\\_HM\\_00460\]](#page-15-1)

[\[ASWS\\_HM\\_00461\]](#page-15-2)

**Requirement Description Satisfied by**

a Deadline Supervision

<span id="page-11-2"></span>**[RS\_HM\_09235]** Health Monitoring shall provide

<span id="page-11-0"></span>**[RS\_HM\_09242]** Health Monitoring shall support

<span id="page-11-1"></span>**[RS\_HM\_09243]** Health Monitoring shall support

the supervision within and across Supervised Entities.

the supervision of concurrent and parallel Supervised Entities.

12 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

[\[ASWS\\_HM\\_00074\]](#page-22-1) [\[ASWS\\_HM\\_00076\]](#page-38-0) [\[ASWS\\_HM\\_00077\]](#page-39-0) [\[ASWS\\_HM\\_00078\]](#page-38-1) [\[ASWS\\_HM\\_00083\]](#page-23-2) [\[ASWS\\_HM\\_00098\]](#page-22-2) [\[ASWS\\_HM\\_00117\]](#page-39-1) [\[ASWS\\_HM\\_00139\]](#page-41-1) [\[ASWS\\_HM\\_00182\]](#page-40-4) [\[ASWS\\_HM\\_00200\]](#page-32-0) [\[ASWS\\_HM\\_00201\]](#page-33-0) [\[ASWS\\_HM\\_00202\]](#page-33-1) [\[ASWS\\_HM\\_00203\]](#page-33-2) [\[ASWS\\_HM\\_00204\]](#page-34-0) [\[ASWS\\_HM\\_00205\]](#page-34-1) [\[ASWS\\_HM\\_00206\]](#page-35-0) [\[ASWS\\_HM\\_00207\]](#page-35-1) [\[ASWS\\_HM\\_00208\]](#page-35-2) [\[ASWS\\_HM\\_00209\]](#page-35-3) [\[ASWS\\_HM\\_00213\]](#page-37-0) [\[ASWS\\_HM\\_00214\]](#page-38-2) [\[ASWS\\_HM\\_00215\]](#page-39-2) [\[ASWS\\_HM\\_00216\]](#page-39-3) [\[ASWS\\_HM\\_00217\]](#page-39-4) [\[ASWS\\_HM\\_00218\]](#page-39-5) [\[ASWS\\_HM\\_00219\]](#page-40-2) [\[ASWS\\_HM\\_00220\]](#page-40-3) [\[ASWS\\_HM\\_00221\]](#page-40-1) [\[ASWS\\_HM\\_00228\]](#page-26-2) [\[ASWS\\_HM\\_00229\]](#page-26-3) [\[ASWS\\_HM\\_00252\]](#page-30-1) [\[ASWS\\_HM\\_00268\]](#page-33-3) [\[ASWS\\_HM\\_00269\]](#page-33-4) [\[ASWS\\_HM\\_00271\]](#page-30-2) [\[ASWS\\_HM\\_00273\]](#page-31-2) [\[ASWS\\_HM\\_00285\]](#page-38-3) [\[ASWS\\_HM\\_00286\]](#page-38-4) [\[ASWS\\_HM\\_00291\]](#page-35-4) [\[ASWS\\_HM\\_00294\]](#page-26-4) [\[ASWS\\_HM\\_00295\]](#page-30-3) [\[ASWS\\_HM\\_00296\]](#page-30-4) [\[ASWS\\_HM\\_00297\]](#page-31-3) [\[ASWS\\_HM\\_00299\]](#page-26-5) [\[ASWS\\_HM\\_00300\]](#page-34-2) [\[ASWS\\_HM\\_00315\]](#page-41-2) [\[ASWS\\_HM\\_00316\]](#page-41-3) [\[ASWS\\_HM\\_00331\]](#page-31-4) [\[ASWS\\_HM\\_00354\]](#page-26-6) [\[ASWS\\_HM\\_00387\]](#page-37-1) [\[ASWS\\_HM\\_00440\]](#page-36-1) [\[ASWS\\_HM\\_00441\]](#page-32-1) [\[ASWS\\_HM\\_00460\]](#page-15-1) [\[ASWS\\_HM\\_00461\]](#page-15-2)

**Requirement Description Satisfied by**

building safety-related systems.

13 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

<span id="page-12-0"></span>**[RS\_HM\_09249]** Health Monitoring shall support

[\[ASWS\\_HM\\_00139\]](#page-41-1) [\[ASWS\\_HM\\_00182\]](#page-40-4) [\[ASWS\\_HM\\_00207\]](#page-35-1) [\[ASWS\\_HM\\_00208\]](#page-35-2) [\[ASWS\\_HM\\_00209\]](#page-35-3) [\[ASWS\\_HM\\_00291\]](#page-35-4) [\[ASWS\\_HM\\_00315\]](#page-41-2) [\[ASWS\\_HM\\_00316\]](#page-41-3)

[\[ASWS\\_HM\\_00501\]](#page-42-1) [\[ASWS\\_HM\\_00507\]](#page-46-3)

[\[ASWS\\_HM\\_00502\]](#page-43-1) [\[ASWS\\_HM\\_00503\]](#page-43-2)

[\[ASWS\\_HM\\_00501\]](#page-42-1) [\[ASWS\\_HM\\_00504\]](#page-43-3) [\[ASWS\\_HM\\_00508\]](#page-46-4)

[\[ASWS\\_HM\\_00504\]](#page-43-3) [\[ASWS\\_HM\\_00505\]](#page-43-4)

[\[ASWS\\_HM\\_00506\]](#page-45-1)

**Requirement Description Satisfied by**

mode-dependent behavior of Supervised Entities and it shall support the supervision on the transitions between Checkpoints belonging different Supervision

health information from local

and local health monitors shall

Abstract Platform Description

This section presents black-box functional overview of the [Health Monitoring](#page-6-0). It

The [Health Monitoring](#page-6-0) supervises the execution of a configurable number of [Su](#page-7-4)[pervised Entitys](#page-7-4) and it also supervises their [Health Status](#page-6-4). When it detects a violation of the configured temporal and/or logical constraints on program execution or a violation of the configured health constraints, it triggers the appropriate error handlers. [Health Monitoring](#page-6-0) controls also the Watchdogs correspondingly, see Figure

14 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

<span id="page-13-3"></span>**[RS\_HM\_09253]** Health Monitoring shall support

Modes.

health monitors

be E2E protected

redundancy concepts

does not define any requirements nor details on the functionality.

Indicators.

<span id="page-13-8"></span>**[RS\_HM\_09307]** SHM shall be configurable within

information

<span id="page-13-4"></span>**[RS\_HM\_09301]** SHM shall receive relevant

<span id="page-13-6"></span>**[RS\_HM\_09302]** Communication between SHM

<span id="page-13-5"></span>**[RS\_HM\_09304]** SHM shall determine Health

<span id="page-13-7"></span>**[RS\_HM\_09305]** SHM should support

<span id="page-13-0"></span>**6 Functional specification**

<span id="page-13-1"></span>**6.1 Functional Overview**

<span id="page-13-2"></span>**6.1.1 Functional Interfaces**

[6.1.](#page-14-0)

<span id="page-14-0"></span>**Figure 6.1: Scope of [Health Monitoring](#page-6-0)**

The [Health Monitoring](#page-6-0) function can be split as a daisy chain. Each [Health Mon](#page-6-0)[itoring](#page-6-0) instance has the same interface to [Supervised Entitys](#page-7-4), Error handling and Watchdog. In addition, the interface between the instances of [Health Moni](#page-6-0)[toring](#page-6-0) is standardized as well - it carries the results of [Health Monitoring](#page-6-0) as well as "raw data" (Checkpoint IDs, Health Status together with necessary context information). Each instance adds some context-specific data to [Checkpoints](#page-6-1) (e.g.

In the example below (Figure [6.2\)](#page-14-1), there are three instances of [Health Monitoring](#page-6-0),

<span id="page-14-1"></span>**Figure 6.2: Scope of [Health Monitoring](#page-6-0) Daisy Chain example**

• The first instance is typically the same process/executable/application as the

• Further instance(s) can be realized as services/daemons on the microcontroller

15 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

The data exchanged between [Health Monitoring](#page-6-0) instances is configurable.

These are known use cases for [Health Monitoring](#page-6-0) instances:

• Further or final instance can be realized on a remote machine.

process/task id).

each having different usage scenarios.

[Supervised Entity](#page-7-4).

A System Health Monitor is responsible for combining health information of different platforms and calculate [Health Indicator](#page-7-2)s on different abstraction levels. These [Health Indicator](#page-7-2)s can then be used within the platform for stabilizing the system or enhancing services with some kind of Quality of Service. The System Health Monitor is defined as a platform agnostic component which could be

<span id="page-15-0"></span>**6.1.2 Basic concepts - [Supervised Entitys](#page-7-4), [Checkpoints](#page-6-1), [Graphs](#page-6-5), [Super-](#page-7-5)**

The [Health Monitoring](#page-6-0) supervises the execution of software. The logical units of supervision are [Checkpoints](#page-6-1) that belong to [Supervised Entitys](#page-7-4). There is no fixed relationship between [Supervised Entitys](#page-7-4) and the architectural building blocks software, but typically a [Supervised Entity](#page-7-4) may represent one software

The [Checkpoints](#page-6-1) and Transitions between the [Checkpoints](#page-6-1) form a Graph. The [Checkpoints](#page-6-1) of a graph can belong to the same [Supervised Entity](#page-7-4) or to different

<span id="page-15-1"></span>**[ASWS\_HM\_00460]** dThe [Health Monitoring](#page-6-0) shall supervise graphs with checkpoints belonging to the same or different [Supervised Entitys](#page-7-4).c*[\(RS\\_HM\\_09242,](#page-11-0)*

<span id="page-15-2"></span>**[ASWS\_HM\_00461]** dThe [Health Monitoring](#page-6-0) shall simultaneously supervise graphs of [Supervised Entitys](#page-7-4) preempeted by other [Supervised Entitys](#page-7-4).c

A [Graph](#page-6-5) may have one or more initial [Checkpoints](#page-6-1) and one or more final [Check](#page-6-1)[points](#page-6-1). Any sequence of starting with any [Initial Checkpoint](#page-6-6) and finishing with any [Final Checkpoint](#page-6-7) is correct (assuming that the checkpoints belong to the same

At runtime, [Health Monitoring](#page-6-0) verifies if the configured Graphs are executed. This is called [Logical Supervision](#page-6-3). [Health Monitoring](#page-6-0) verifies also the timing of [Checkpoints](#page-6-1) and Transitions. The mechanism for periodic [Checkpoints](#page-6-1) is called [Alive Supervision](#page-5-3) and for aperiodic [Checkpoints](#page-6-1) it is called [Deadline Su-](#page-6-2)

The granularity of [Checkpoints](#page-6-1) is not fixed by the [Health Monitoring](#page-6-0). Few coarse-grained [Checkpoints](#page-6-1) limit the detection abilities of the [Health Monitor](#page-6-0)[ing](#page-6-0). For example, for an application with only one [Checkpoint](#page-6-1) the [Health Moni](#page-6-0)[toring](#page-6-0) is only capable of detecting that this application (or one part of this application) is cyclically running and check the timing constraints. In contrast, if that application has [Checkpoints](#page-6-1) at each block and branch, the [Health Monitoring](#page-6-0) may also detect failures in the control flow of that application. Fine granularity of [Checkpoints](#page-6-1) causes

16 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

a complex and large configuration of the [Health Monitoring](#page-6-0).

[Graph](#page-6-5)). After the final [Checkpoint](#page-6-1), any initial [Checkpoint](#page-6-1) can be reported.

deployed anywhere in the system.

**[vision Mode](#page-7-5)**

[Supervised Entitys](#page-7-4).

*[\(RS\\_HM\\_09243,](#page-11-1) [RS\\_HM\\_09249\)](#page-12-0)*

component.

*[RS\\_HM\\_09249\)](#page-12-0)*

[pervision](#page-6-2).

[Health Monitoring](#page-6-0) allows the definition of different [Supervision Mode](#page-7-5)s. Different behavior of supervision functions can be configured for each [Supervision Mode](#page-7-5).

[Health Monitoring](#page-6-0) offers [Alive Supervision](#page-5-3), [Deadline Supervision](#page-6-2), [Logical Supervision](#page-6-3) and [Health Channel Supervision](#page-6-8). All supervision

Periodic [Supervised Entitys](#page-7-4) have constraints on the number of times they are executed within a given time span. By means of [Alive Supervision](#page-5-3), The [Health](#page-6-0) [Monitoring](#page-6-0) checks periodically if the [Checkpoints](#page-6-1) of a [Supervised Entity](#page-7-4) have been reached within the given limits. This means that [Health Monitoring](#page-6-0)

Non-cyclic [Supervised Entitys](#page-7-4) have individual constraints on the timing between two [Checkpoints](#page-6-1). By means of [Deadline Supervision](#page-6-2), [Health Monitoring](#page-6-0) checks the time span of transitions between two Checkpoints (one Source Checkpoint and one Target Checkpoint) of a Supervised Entity (for detection of early arrivals and delays), and elapsed time after the Source Checkpoints (for detection of timeouts). This means that [Health Monitoring](#page-6-0) checks if some steps in a [Supervised Entity](#page-7-4)

[Logical Supervision](#page-6-3) is a fundamental technique for checking the correct execution of embedded system software. Please refer to the safety standards (IEC 61508 or ISO26262) when [Logical Supervision](#page-6-3) is required. [Logical Supervision](#page-6-3) focuses on control flow errors, which cause a divergence from the valid (i.e. coded/ compiled) program sequence during the error-free execution of the application. An incorrect control flow occurs if one or more program instructions are processed either in the incorrect sequence or are not even processed at all. Control flow errors can lead

For the control flow graph this implies that every time the [Supervised Entity](#page-7-4) reports a new [Checkpoint](#page-6-1), it must be verified that there is a Transition configured be-

17 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

checks if a [Supervised Entity](#page-7-4) is run not too frequently or not too rarely.

take a time that is within the configured minimum and maximum limits.

to data corruption, microcontroller resets, or fail-silence violations.

tween the previous [Checkpoint](#page-6-1) and the reported one.

<span id="page-16-0"></span>**6.1.3 Execution of Supervision Functions**

functions can be invoked independently.

<span id="page-16-1"></span>**6.1.3.1 [Alive Supervision](#page-5-3)**

<span id="page-16-2"></span>**6.1.3.2 [Deadline Supervision](#page-6-2)**

<span id="page-16-3"></span>**6.1.3.3 [Logical Supervision](#page-6-3)**

<span id="page-17-0"></span>**6.1.4 Determination of Supervision Status**

[vision Status](#page-6-9) of all [Supervised Entitys](#page-7-4).

<span id="page-17-1"></span>**6.1.4.1 Rule Pocessing**

corresponding reaction.

watchdog protocol.

<span id="page-17-3"></span>**6.1.4.3 Error Handling**

error handler to a global reset of the ECU.

The [Health Monitoring](#page-6-0) has the following logical steps:

1. Execution of all Supervision Functions - see [6.2](#page-19-0)

2. Determination of Supervision Status - see [6.3](#page-31-0)

<span id="page-17-4"></span>**6.1.5 Functional Decomposition**

vision mode in [6.1.2](#page-15-0) and [\[2\]](#page-8-4)).

<span id="page-17-2"></span>**6.1.4.2 Watchdog Control**

Based on the results of the Alive, Deadline and Logical supervision functions, the [Local Supervision Status](#page-6-9) of [Supervised Entitys](#page-7-4) and a [Global Super-](#page-6-10)

The [Local Supervision Status](#page-6-9) is calculated for each [Supervised Entity](#page-7-4) and a [Global Supervision Status](#page-6-10) is calculated based on the [Local Super-](#page-6-9)

Based on the results of supervision functions, [Health Monitoring](#page-6-0) determines the

[Health Monitoring](#page-6-0) controls the hardware watchdog. When the [Supervised En](#page-7-4)[titys](#page-7-4) are not correctly evaluated due to a programming error or memory failure in the watchdog protocol itself, it may still happen that the watchdog protocol erroneously sets the triggering condition and no watchdog reset will be caused. Therefore, it may be needed to use [Supervised Entitys](#page-7-4) and [Checkpoints](#page-6-1) (or some other internal supervision mechanism) within watchdog protocol itself, while avoiding recursion in

Depending on the [Local Supervision Status](#page-6-9) of each [Supervised Entity](#page-7-4) and on the [Global Supervision Status](#page-6-10), the [Health Monitoring](#page-6-0) initiates mechanisms to recover from supervision failures. These range from notifying a central

The behavior of [Health Monitoring](#page-6-0) is mode-dependent (see description of super-

18 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

[vision Status](#page-6-10) is calculated. Each status is determined by a state machine.

<span id="page-18-0"></span>**Figure 6.3: Main functions of [Health Monitoring](#page-6-0)**

The Alive, Deadline and Logical supervision mechanisms supervise each [Super](#page-7-4)[vised Entity](#page-7-4). A [Supervised Entity](#page-7-4) may have between one and three mechanisms enabled. Based on the results from each of enabled mechanisms, the status of

When the status of each [Supervised Entity](#page-7-4) is determined, then based on each [Local Supervision Status](#page-6-9), the status of all [Supervised Entitys](#page-7-4) is deter-

Based on the results of Supervisions Functions (correct/incorrect), the Local Status of each [Supervised Entity](#page-7-4) is determined by means of the [Local Supervision](#page-6-9)

Based on [Local Supervision Status](#page-6-9) of each [Supervised Entity](#page-7-4), the [Global Supervision Status](#page-6-10) is determined by means of [Global Supervision](#page-6-10)

Based on the [Global Supervision Status](#page-6-10), the error handling and watchdog han-

19 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

the [Supervised Entity](#page-7-4) (called Local Status) is computed.

mined (called [Global Supervision Status](#page-6-10)).

[Status](#page-6-9) state machine [\(6.11\)](#page-32-2).

[Status](#page-6-10) state machine [\(6.12\)](#page-37-2).

dling take place.

<span id="page-19-0"></span>**6.2 Execution of Supervision Functions and Determination of Su-**

[Supervised Entitys](#page-7-4) are the units of supervision for the [Health Monitoring](#page-6-0). Each [Supervised Entitys](#page-7-4) ([SupervisedEntity](#page-51-2)) can be supervised by a different

Each of three Supervision Functions results with a list of Results of Supervision Function for each [Supervised Entity](#page-7-4) ([SupervisedEntity](#page-51-2)) (highlighted in Blue on

At [Health Monitoring](#page-6-0) initialization, all the Results are set to correct. This means that for every [Supervised Entity](#page-7-4) ([SupervisedEntity](#page-51-2)) there are three partial results (one from [Alive Supervision](#page-5-3), one from [Deadline Supervision](#page-6-2) and one

In a given mode, each [Supervised Entity](#page-7-4) ([SupervisedEntity](#page-51-2)) may have zero, one or more [Alive Supervisions](#page-5-3) ([AliveSupervision](#page-52-2)), each having one correc-

In a given mode, each [Supervised Entity](#page-7-4) ([SupervisedEntity](#page-51-2)) may have zero, one or more [Deadline Supervision](#page-6-2)s ([DeadlineSupervision](#page-53-2)), each having

In a given mode, each [Supervised Entity](#page-7-4) ([SupervisedEntity](#page-51-2)) may have zero, one or more [Logical Supervision](#page-6-3)s ([LogicalSupervision](#page-53-3)) (i.e. graphs) con-

In case there are zero active supervisions in a given mode, then Health Monitoring

The [Alive Supervision](#page-5-3) ([AliveSupervision](#page-52-2)) offers a mechanism to periodically check the execution reliability of one or several [Supervised Entitys](#page-7-4). This mechanism supports a check of cyclic timing constraints of independent [Supervised En-](#page-7-4)

20 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

sees no EXPIRED local stati, so the watchdog trigger condition can be invoked.

The following three supervision functions are executed at this stage:

Figure [6.3\)](#page-18-0), where each Result is either correct or incorrect.

**pervision Results**

supervision function or a combination of them.

• [Alive Supervision](#page-5-3) (see [6.2.1\)](#page-19-1)

• [Deadline Supervision](#page-6-2) (see [6.2.2\)](#page-23-0)

• [Logical Supervision](#page-6-3) (see [6.2.3\)](#page-26-1)

figured, each having one correct/incorrect result.

from [Logical Supervision](#page-6-3)).

one correct/incorrect result.

<span id="page-19-1"></span>**6.2.1 [Alive Supervision](#page-5-3)**

[titys](#page-7-4).

t/incorrect result.

<span id="page-20-0"></span>**6.2.1.1 [Alive Supervision](#page-5-3) Configuration**

[6.4\)](#page-20-1)

**vision Mode**

[6.5\)](#page-21-0)

To provide [Alive Supervision](#page-5-3) ([AliveSupervision](#page-52-2)), the [Checkpoint](#page-52-3)s and their timing constraints need to be configured. The simplest configuration for [AliveSupervision](#page-52-2) is one [Checkpoint](#page-52-3) without any Transitions, as shown in Figure

<span id="page-20-1"></span>**Figure 6.4: Simplest [Alive Supervision](#page-5-3) [Checkpoint](#page-6-1) Configuration for a given Super-**

Moreover, it is also possible to have more than one [Checkpoint](#page-52-3) as shown in Figure

21 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

<span id="page-21-0"></span>**Figure 6.5: Multiple [Checkpoints](#page-6-1) for [Alive Supervision](#page-5-3) in one [SupervisedEntity](#page-51-2)**

22 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

**for a given Supervision Mode**

Each [Checkpoint](#page-52-3) can have its own set of [AliveSupervision](#page-52-2) Parameters. Transitions are not used by [AliveSupervision](#page-52-2). Although each [Checkpoint](#page-52-3) has its own parameters, it is the [SupervisedEntity](#page-51-2) for which status is determined based on the

The parameters of the [AliveSupervision](#page-52-2) depend on the [Supervision Mode](#page-7-5) and are defined per [Checkpoint](#page-52-3) (and not globally for the whole [SupervisedEntity](#page-51-2)).

None, some, or all of the[Checkpoint](#page-52-3)s of a [SupervisedEntity](#page-51-2) can be configured for [AliveSupervision](#page-52-2) in a given Mode. Moreover, in each Mode the [AliveSuper-](#page-52-2)

The [ExpectedAliveIndications](#page-52-4) (EAI) specifies the amount of expected alive indications from a given [Checkpoint](#page-52-3), within a fixed period of supervision cycles. The

An acceptable negative variation ([MinMargin](#page-52-6)) and acceptable positive variation ([Max-](#page-52-7)

The [Health Monitoring](#page-6-0) has to support a configurable amount of independent [Su-](#page-7-4)

To send an Alive Indication, a [Supervised Entity](#page-7-4) ([SupervisedEntity](#page-51-2)) invokes the function [ReportCheckpoint](#page-47-6), which results with incrementation of an Alive

The periodic examination of the Counter of each [Checkpoint](#page-52-3) of a [SupervisedEn-](#page-51-2)

The Alive Reference Cycle (see [AliveReferenceCycle](#page-52-5)) is the property of an

<span id="page-22-2"></span>**[ASWS\_HM\_00098]** dThe Health Monitoring shall perform for each [Alive Super](#page-5-3)[vision](#page-5-3) ([AliveSupervision](#page-52-2)) configured in the active Mode, the examination of the Alive Counter of each [Checkpoint](#page-52-3) of the [SupervisedEntity](#page-51-2). The examination shall be done at the period [AliveReferenceCycle](#page-52-5) of the corresponding [Alive Su-](#page-5-3)

<span id="page-22-1"></span>**[ASWS\_HM\_00074]** dThe Health Monitoring shall examine an Alive Counter by checking if it is within the allowed tolerance (Expected - Min Margin; Expected + Max Margin) (see [ExpectedAliveIndications](#page-52-4), [MinMargin](#page-52-6), [MaxMargin](#page-52-7)).c*[\(RS\\_HM\\_09125,](#page-9-0)*

If any [Checkpoint](#page-52-3) of a [SupervisedEntity](#page-51-2) fails the examination, then the result of [Alive Supervision](#page-5-3) at this [AliveReferenceCycle](#page-52-5) for the [SupervisedEntity](#page-51-2)

23 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

[tity](#page-51-2) by the Health Monitoring happens at every [AliveReferenceCycle](#page-52-5).

[AliveSupervision](#page-52-2) of a [Checkpoint](#page-52-3) in a given [Supervision Mode](#page-7-5).

[pervision](#page-5-3) ([AliveSupervision](#page-52-2)).c*[\(RS\\_HM\\_09125,](#page-9-0) [RS\\_HM\\_09249\)](#page-12-0)*

frequency of [Checkpoint](#page-52-3)s.

[Margin](#page-52-7)) can be configured.

Counter for the [Checkpoint](#page-52-3).

*[RS\\_HM\\_09249\)](#page-12-0)*

[pervised Entitys](#page-7-4).

[vision](#page-52-2) options of [Checkpoint](#page-52-3)s can be different.

period length is defined by [AliveReferenceCycle](#page-52-5).

<span id="page-22-0"></span>**6.2.1.2 [Alive Supervision](#page-5-3) Algorithm**

is set to incorrect. Otherwise, it is set to correct.

Health Monitoring only checks the Checkpoints that are configured for the current

<span id="page-23-2"></span>**[ASWS\_HM\_00083]** dThe Health Monitoring shall not perform the examination of the Alive Counter of a [Checkpoint](#page-52-3) if no corresponding [Alive Supervision](#page-5-3) ([AliveSupervision](#page-52-2)) is defined in the current [Supervision Mode](#page-7-5).c*[\(RS\\_HM\\_-](#page-9-0)*

[Deadline Supervision](#page-6-2) ([DeadlineSupervision](#page-53-2)) checks the timing constraints of non-cyclic [Supervised Entitys](#page-7-4). In these [Supervised Entitys](#page-7-4), a certain event happens and a following event happens within a given time span. This time

For every [DeadlineSupervision](#page-53-2), two [Checkpoint](#page-52-3)s connected by a Transition are configured. The Deadline is attached to the Transition from the Source [Checkpoint](#page-52-3) to the Target [Checkpoint](#page-52-3). The simplest [DeadlineSupervision](#page-53-2) configuration con-

24 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

span can have a maximum and minimum deadline (time window).

tains two [Checkpoint](#page-52-3)s and one Transition, as shown in Figure [6.6\)](#page-24-0)

<span id="page-23-1"></span>**6.2.2.1 [Deadline Supervision](#page-6-2) Configuration**

[Supervision Mode](#page-7-5).

*[09125,](#page-9-0) [RS\\_HM\\_09249\)](#page-12-0)*

<span id="page-23-0"></span>**6.2.2 [Deadline Supervision](#page-6-2)**

<span id="page-24-0"></span>**Figure 6.6: Simplest [Deadline Supervision](#page-6-2) Configuration for a given Supervision**

More than one Transition can be defined in a [SupervisedEntity](#page-51-2). The Transitions and the [Checkpoint](#page-52-3)s do not have to form a closed graph. Since only the Source and the Target [Checkpoint](#page-52-3)s are considered by this Supervision Function, there can be independent graphs, as shown in Figure [6.7\)](#page-25-0). Moreover, the [Checkpoint](#page-52-3)s can be

25 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

**Mode**

chained.

<span id="page-25-0"></span>**Figure 6.7: Multiple Transitions for [Deadline Supervision](#page-6-2) in one [Supervised En-](#page-7-4)**

The configuration of [DeadlineSupervision](#page-53-2) is similar to the one of [AliveSuper-](#page-52-2)

The parameters of the [Deadline Supervision](#page-6-2) (see [DeadlineSupervision](#page-53-2)) depend on the Supervision Mode ([ModeDependentSettings](#page-52-8)) and are defined for per a set of two [Checkpoint](#page-52-3)s. None, some, or all of the [Checkpoint](#page-52-3)s of a [Super-](#page-51-2)

A [DeadlineSupervision](#page-53-2) is defined as a set of Transitions with time constraints. A Transition is defined as two references to two [Checkpoint](#page-52-3)s, called Source [Check](#page-52-3)[point](#page-52-3) and Target [Checkpoint](#page-52-3) (see [DeadlineSupervision](#page-53-2)). A Transition has min-

26 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

[visedEntity](#page-51-2) can be configured for [DeadlineSupervision](#page-53-2) in a given Mode.

imum and maximum time [MinDeadline](#page-53-4), [MaxDeadline](#page-53-5).

**[tity](#page-7-4) for a given Supervision Mode**

[vision](#page-52-2).

<span id="page-26-0"></span>**6.2.2.2 [Deadline Supervision](#page-6-2) Algorithm**

incorrect.c*[\(RS\\_HM\\_09235,](#page-11-2) [RS\\_HM\\_09249\)](#page-12-0)*

correct.c*[\(RS\\_HM\\_09235,](#page-11-2) [RS\\_HM\\_09249\)](#page-12-0)*

Entity.c*[\(RS\\_HM\\_09235,](#page-11-2) [RS\\_HM\\_09249\)](#page-12-0)*

<span id="page-26-1"></span>**6.2.3 [Logical Supervision](#page-6-3)**

the correct sequence.

point.

*[09249\)](#page-12-0)*

[MaxDeadline](#page-53-5)).

When a Source [Checkpoint](#page-6-1) (i.e. the Source [Checkpoint](#page-52-3) referenced by the [CheckpointTransition](#page-53-6), see [DeadlineSupervision](#page-53-2)) or a Target [Checkpoint](#page-6-1) is reached, a [SupervisedEntity](#page-51-2) invokes the function [ReportCheckpoint](#page-47-6), which will calculate the time expired between the Source Checkpoint and the Target Check-

The calculation is performed either at the occurrence of the Target [Checkpoint](#page-52-3) or at the moment the elapsed time after Source [Checkpoint](#page-52-3) is above the maximum limit [\(](#page-53-5)

<span id="page-26-4"></span>**[ASWS\_HM\_00294]** dIf the time difference between the Target [Checkpoint](#page-52-3) and the Source [Checkpoint](#page-52-3) is not within the minimum and the maximum limits (that is, the time difference is either less than [MinDeadline](#page-53-4) or greater than [MaxDeadline](#page-53-5)), then the result of [DeadlineSupervision](#page-53-2) for this [SupervisedEntity](#page-51-2) shall be defined as incorrect. Otherwise, it shall be defined as correct.c*[\(RS\\_HM\\_09235,](#page-11-2) [RS\\_HM\\_-](#page-12-0)*

<span id="page-26-2"></span>**[ASWS\_HM\_00228]** dIf the Target [Checkpoint](#page-52-3) is not reached even though the time since reaching the Source Checkpoint has crossed the maximum limit (that is, the time elapsed since reaching Source Checkpoint is greater than [MaxDeadline](#page-53-5)), then the result of [DeadlineSupervision](#page-53-2) for this [SupervisedEntity](#page-51-2) shall be defined as

<span id="page-26-3"></span>**[ASWS\_HM\_00229]** dWhen a given Source [Checkpoint](#page-52-3) is reached two or more times on or before the expiration of the maximum limit without reaching the corresponding Target [Checkpoint](#page-52-3), this shall be considered as an error and the result of the [DeadlineSupervision](#page-53-2) for this [SupervisedEntity](#page-51-2) shall be considered as in-

<span id="page-26-6"></span>**[ASWS\_HM\_00354]** dWhen a given Target [Checkpoint](#page-52-3) is reached before the occurrence of the corresponding Source [Checkpoint](#page-52-3), the function ReportCheckpoint [SWS\_HM\_00447] shall ignore this [Checkpoint](#page-52-3) and not update the result of the Deadline Supervision for the Supervised Entity.c*[\(RS\\_HM\\_09235,](#page-11-2) [RS\\_HM\\_09249\)](#page-12-0)*

This means also that it is not considered as an error by [DeadlineSupervision](#page-53-2) if a

<span id="page-26-5"></span>**[ASWS\_HM\_00299]** dFor any reported [Checkpoint](#page-52-3) that is neither a Source [Check](#page-52-3)[point](#page-52-3) nor a Target [Checkpoint](#page-52-3) , the function [ReportCheckpoint](#page-47-6) shall ignore this [Checkpoint](#page-52-3) and not update the result of the Deadline Supervision for the Supervised

[Logical Supervision](#page-6-3) checks if the code of [Supervised Entitys](#page-7-4) is executed in

27 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

given Target [Checkpoint](#page-52-3) is reached several times in a sequence.

<span id="page-27-0"></span>**6.2.3.1 [Logical Supervision](#page-6-3) Configuration**

which contains the [Checkpoint](#page-52-3)s CP0-0 to CP0-6.

[LogicalSupervision](#page-53-3) container.

are not possible.

For every [Logical Supervision](#page-6-3) ([LogicalSupervision](#page-53-3)), there is a [Graph](#page-6-5) of [Checkpoint](#page-52-3)s connected by Transitions. The [Graph](#page-6-5) abstracts the behavior of the [SupervisedEntity](#page-51-2). There is a 1 to 1 correspondance between a [Graph](#page-6-5) and the

In addition, a [Checkpoint](#page-6-1) shall belong to maximum one [Graph](#page-6-5), overlapping [Graph](#page-6-5)

As an example for a [SupervisedEntity](#page-51-2), let us consider the following code fragment,

**Figure 6.8: Example of [Checkpoints](#page-6-1)**

28 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

This [SupervisedEntity](#page-51-2) can be represented by the [Graph](#page-6-5) shown in Figure [6.9.](#page-28-0)

SE0

CP0-0

CP0-1

CP0-2

CP0-3 CP0-4

CP0-5

CP0-6

<span id="page-28-0"></span>**Figure 6.9: Example Control Flow Graph**

A more abstract view of the [SupervisedEntity](#page-51-2) is given by the [Graph](#page-6-5) shown in Figure [6.10\)](#page-29-0), where the [Checkpoint](#page-52-3) CP0-1 represents the complete while loop.

29 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

SE0

CP0-0

CP0-1

CP0-6

<span id="page-29-0"></span>**Figure 6.10: Abstracted Example Control Flow Graph**

In a [Graph](#page-6-5)s, [Checkpoint](#page-52-3)s can belong to the same [SupervisedEntity](#page-51-2) or to different [Supervised Entitys](#page-7-4), no restriction is imposed. The transitions between

The parameters of the [Graph](#page-6-5)s (see [LogicalSupervision](#page-53-3)) are the Transitions that are contained in a Supervision Mode (see [ModeDependentSettings](#page-52-8)). Each Transition connects two [Checkpoint](#page-52-3)s. The [Checkpoint](#page-52-3)s exist irrespective if they are

30 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

[Checkpoint](#page-52-3)s in a [Graph](#page-6-5) are dependent on the Supervision Mode.

connected by any transitions.

<span id="page-30-0"></span>**6.2.3.2 [Logical Supervision](#page-6-3) Algorithm**

each [Graph](#page-6-5).c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09249\)](#page-12-0)*

[Checkpoint](#page-52-3)s with which a [Graph](#page-6-5) can start.

[Graph](#page-6-5) as inactive.c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09249\)](#page-12-0)*

is considered as inactive.

[Checkpoint](#page-52-3) is allowed.

[tity](#page-51-2)

rithm.

Immediately after initialization of the Health Monitoring, there has not yet been a [Checkpoint](#page-52-3) reported, i.e. all the [Supervised Entitys](#page-7-4) are passive. Each [Graph](#page-6-5)

Each [Graph](#page-6-5) represents one [LogicalSupervision](#page-53-3), but it may spans across possibly several [Supervised Entitys](#page-7-4). Assuming N [Graph](#page-6-5)s that cross a [Supervised En](#page-7-4)[tity](#page-7-4), this implies N results from the [LogicalSupervision](#page-53-3) for the [SupervisedEn-](#page-51-2)

<span id="page-30-2"></span>**[ASWS\_HM\_00271]** dThe [Health Monitoring](#page-6-0) shall mantain the activity status of

<span id="page-30-4"></span>**[ASWS\_HM\_00296]** dAt the initialization, the Health Monitoring shall consider each

Each [Graph](#page-6-5) may have one or more Initial [Checkpoint](#page-52-3)s. Initial [Checkpoint](#page-52-3)s are

To notify reaching a [Checkpoint](#page-52-3), a [SupervisedEntity](#page-51-2) invokes the function [Re](#page-47-6)[portCheckpoint](#page-47-6), which results with execution of [Logical Supervision](#page-6-3) algo-

Because a [Checkpoint](#page-52-3) can belong to only one [Graph](#page-6-5), the function [ReportCheck-](#page-47-6)

<span id="page-30-3"></span>**[ASWS\_HM\_00295]** dThe function [ReportCheckpoint](#page-47-6) shall identify to which one

If a [Graph](#page-6-5) is active, the function [ReportCheckpoint](#page-47-6) checks for each new [Check](#page-52-3)[point](#page-52-3) if the Transition between the stored [Checkpoint](#page-52-3) and the newly reported

<span id="page-30-1"></span>**[ASWS\_HM\_00252]** dThe function [ReportCheckpoint](#page-47-6) shall verify if the reported

a. If the [Checkpoint](#page-52-3) is an Initial [Checkpoint](#page-52-3) (see [LogicalSupervision](#page-53-3)), then the result of this [Logical Supervision](#page-6-3) within the [SupervisedEntity](#page-51-2)

2. Else if the [Graph](#page-6-5) is active and all previously called Checkpoints of this [Graph](#page-6-5)

31 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

a. If the reported [Checkpoint](#page-52-3) is a successor of the stored [Checkpoint](#page-52-3) within the [Graph](#page-6-5) of the reported [Checkpoint](#page-52-3) (this means there is a Transition with [Source](#page-53-7) and [Target](#page-53-8)), then the result of this [Logical Supervision](#page-6-3) for [Su](#page-51-2)[pervisedEntity](#page-51-2) of the reported [Checkpoint](#page-52-3) is correct, otherwise incorrect.

[Graph](#page-6-5) a reached [Checkpoint](#page-52-3) belongs.c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09249\)](#page-12-0)*

[Checkpoint](#page-52-3) belonging to a [Graph](#page-6-5) is a correct one by the following checks:

1. If the [Graph](#page-6-5) of the reported [Checkpoint](#page-52-3) is inactive, then:

of the reported [Checkpoint](#page-52-3) is correct, otherwise incorrect.

were called in the right sequence, then:

[point](#page-47-6) is able to identify to which [Graph](#page-6-5) a [Checkpoint](#page-52-3) belongs.

3. Else (i.e. the [Graph](#page-6-5) is active, but at least one Checkpoint in this [Graph](#page-6-5) was

a. The result of this Logical Supervision of the Supervised Entity keeps incorrect.

The above requirement means that in case of an incorrect transition, the [Su](#page-51-2)[pervisedEntity](#page-51-2) that is considered as erroneous is the one that reported the

If a [Checkpoint](#page-52-3) is one of the initial [Checkpoint](#page-52-3)s of a [Graph](#page-6-5), then the [Graph](#page-6-5) is set

Note that if a [Graph](#page-6-5) contains multiple initial [Checkpoint](#page-52-3)s, either of them are allowed to be entered when the [Graph](#page-6-5) is inactive: when an initial Checkpoint is reported, the corresponding [Graph](#page-6-5) becomes active, so another initial Checkpoint is allowed only if a Transition is configured from the first Checkpoint to the second one as a [Graph](#page-6-5) can

<span id="page-31-4"></span>**[ASWS\_HM\_00331]** dIf the result of the [Logical Supervision](#page-6-3) triggered by [Re](#page-47-6)[portCheckpoint](#page-47-6) is correct and the [Checkpoint](#page-52-3) is defined as a final one, then the function [ReportCheckpoint](#page-47-6) shall set [Graph](#page-6-5) as inactive. After a final checkpoint,

<span id="page-31-3"></span>**[ASWS\_HM\_00297]** dFor any reported [Checkpoint](#page-52-3) that does not belong to any [Graph](#page-6-5), the function [ReportCheckpoint](#page-47-6) shall ignore it and not update the result of the [Logical Supervision](#page-6-3) for the [SupervisedEntity](#page-51-2).c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_-](#page-12-0)*

This is because the checkpoint may be used by other Supervision Functions (Alive or

<span id="page-31-2"></span>**[ASWS\_HM\_00273]** dIf the function [ReportCheckpoint](#page-47-6) determines that the result of the [Logical Supervision](#page-6-3) for the given [Checkpoint](#page-52-3) is true, and the [Checkpoint](#page-52-3) is the initial one (see [LogicalSupervision](#page-53-3)), then the [Graph](#page-6-5) corresponding to the

Based on the Supervision Results determined in section [6.2,](#page-19-0) the [Local Supervi](#page-6-9)[sion Status](#page-6-9) and [Global Supervision Status](#page-6-10) (see [LocalSupervision](#page-54-1) and

The [Local Supervision Status](#page-6-9) state machine determines the status of the [Su-](#page-51-2)

32 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

[Checkpoint](#page-52-3) shall be considered as active.c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09249\)](#page-12-0)*

only initial checkpoints are possible.c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09249\)](#page-12-0)*

previously called in a wrong sequence):

have only one active checkpoint at a specific time.

<span id="page-31-0"></span>**6.3 Determination of Supervision Status**

<span id="page-31-1"></span>**6.3.1 Determination of [Local Supervision Status](#page-6-9)**

[pervisedEntity](#page-51-2). This is done based on the following:

[GlobalSupervision](#page-54-2)) is determined.

incorrect [Checkpoint](#page-52-3).

c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09249\)](#page-12-0)*

as active.

*[HM\\_09249\)](#page-12-0)*

Deadline).

1. Previous value of the [Local Supervision Status](#page-6-9),

[sion](#page-53-2), result of [LogicalSupervision](#page-53-3).

Monitoring.

*[HM\\_09235,](#page-11-2) [RS\\_HM\\_09249\)](#page-12-0)*

[pervisedEntity](#page-51-2) with all possible states.

*[RS\\_HM\\_09249\)](#page-12-0)* See also figure [6.11.](#page-32-2)

2. Current values of: result of [AliveSupervision](#page-52-2), result of [DeadlineSupervi-](#page-53-2)

The change in the Local Status state machine is done at the time defined in [6.2.1.2,](#page-22-0) [6.2.2.2](#page-26-0) and [6.2.3.2.](#page-30-0) The state machine is initialized at the initialization of the Health

<span id="page-32-0"></span>**[ASWS\_HM\_00200]** dThe [Health Monitoring](#page-6-0) shall track the [Local Supervi](#page-6-9)[sion Status](#page-6-9) of each [SupervisedEntity](#page-51-2).c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09125,](#page-9-0) [RS\\_-](#page-11-2)*

Figure [6.11.](#page-32-2) shows the state machine for [Local Supervision Status](#page-6-9) of a [Su-](#page-51-2)

<span id="page-32-1"></span>**[ASWS\_HM\_00441]** dThe [Health Monitoring](#page-6-0) shall have the local statuses LOCAL\_STATUS\_OK, LOCAL\_STATUS\_DEACTIVATED, LOCAL\_STATUS\_EXPIRED and LOCAL\_STATUS\_FAILED.c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09125,](#page-9-0) [RS\\_HM\\_09235,](#page-11-2)*

<span id="page-32-2"></span>**Figure 6.11: [Local Supervision Status](#page-6-9)**

33 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

For the transitions between the states of the [Local Supervision Status](#page-6-9) the fol-

<span id="page-33-3"></span>**[ASWS\_HM\_00268]** dIf Health Monitoring successfully initialized, then for each [Su](#page-51-2)[pervisedEntity](#page-51-2) that is referenced from the Initial Supervision Mode (InitialMode) (i.e. each [SupervisedEntity](#page-51-2) that is activated in the initial mode), the Health Monitoring shall set the [Local Supervision Status](#page-6-9) for this [SupervisedEntity](#page-51-2) to LOCAL\_STATUS\_OK and the counter for failed supervision reference cycles shall be set to zero (0).c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09125,](#page-9-0) [RS\\_HM\\_09235,](#page-11-2) [RS\\_HM\\_09249\)](#page-12-0)*

<span id="page-33-4"></span>**[ASWS\_HM\_00269]** dIf Health Monitoring successfully initialized, then for each [Su](#page-51-2)[pervisedEntity](#page-51-2) that is not referenced from the Initial Mode (InitialMode), the Health Monitoring shall set the [Local Supervision Status](#page-6-9) for this [SupervisedEn](#page-51-2)[tity](#page-51-2) to LOCAL\_STATUS\_DEACTIVATED.c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09125,](#page-9-0) [RS\\_-](#page-11-2)*

If Health Monitoring successfully initialized and the parameter InitialMode of this [Su](#page-51-2)[pervisedEntity](#page-51-2) in InitialMode is not configured to LOCAL\_STATUS\_OK then the [Health Monitoring](#page-6-0) shall set the [Local Supervision Status](#page-6-9) for this [Super](#page-51-2)[visedEntity](#page-51-2) to LOCAL\_STATUS\_DEACTIVATED. (see Transition 11 in Figure [6.11\)](#page-32-2).

<span id="page-33-0"></span>**[ASWS\_HM\_00201]** dIf all values in three sets of results of Supervision (results of [AliveSupervision](#page-52-2), results of [DeadlineSupervision](#page-53-2), results of [LogicalSu](#page-53-3)[pervision](#page-53-3)) for the [SupervisedEntity](#page-51-2) are correct and the [SupervisedEntity](#page-51-2) was in [Local Supervision Status](#page-6-9) LOCAL\_STATUS\_OK, then the Health Monitoring shall keep the [SupervisedEntity](#page-51-2) in the [Local Supervision Status](#page-6-9) LOCAL\_STATUS\_OK.c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09125,](#page-9-0) [RS\\_HM\\_09235,](#page-11-2) [RS\\_HM\\_-](#page-12-0)*

<span id="page-33-1"></span>**[ASWS\_HM\_00202]** dIf the [SupervisedEntity](#page-51-2) was in [Local Supervision](#page-6-9)

1. (At least one result of [AliveSupervision](#page-52-2) of the [SupervisedEntity](#page-51-2) is incorrect and a Failure Tolerance of zero is configured (see configuration parameter

2. If the result of at least one [DeadlineSupervision](#page-53-2) of the [SupervisedEntity](#page-51-2) or the result of at least one Logical Supervision of the [SupervisedEntity](#page-51-2) is

THEN the Health Monitoring shall change the [Local Supervision Status](#page-6-9) to LOCAL\_STATUS\_EXPIRED.c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09125,](#page-9-0) [RS\\_HM\\_09235,](#page-11-2) [RS\\_-](#page-9-1)*

The below requirements shows the important difference of [AliveSupervision](#page-52-2) versus [DeadlineSupervision](#page-53-2) and [LogicalSupervision](#page-53-3): the [AliveSupervision](#page-52-2)

<span id="page-33-2"></span>**[ASWS\_HM\_00203]** dIf the [Supervised Entity](#page-7-4) was in [Local Supervision](#page-6-9)

34 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

*[HM\\_09235,](#page-11-2) [RS\\_HM\\_09249\)](#page-12-0)* See Transition 11 in figure [6.11.](#page-32-2)

[FailedSupervisionCyclesTolerance](#page-54-3)) OR

*[HM\\_09163,](#page-9-1) [RS\\_HM\\_09249\)](#page-12-0)* See Transition (2) in Figure [6.11.](#page-32-2)

has an error tolerance for failed reference cycles.

[Status](#page-6-9) LOCAL\_STATUS\_OK AND:

lowing rules apply:

See Transition 10 in figure [6.11.](#page-32-2)

*[09249\)](#page-12-0)* See Transition 1 in Figure [6.11.](#page-32-2)

[Status](#page-6-9) LOCAL\_STATUS\_OK AND:

incorrect),

1. (If the result of at least one [AliveSupervision](#page-52-2) of the [SupervisedEntity](#page-51-2) is incorrect and a Failure Tolerance greater than zero is configured (see configura-

2. If all the results of [DeadlineSupervision](#page-53-2) of the [SupervisedEntity](#page-51-2) and all

THEN the Health Monitoring shall change the [Local Supervision Status](#page-6-9) to LO-CAL\_STATUS\_FAILED and increment the counter for failed supervision reference cycles.c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09125,](#page-9-0) [RS\\_HM\\_09235,](#page-11-2) [RS\\_HM\\_09163,](#page-9-1) [RS\\_HM\\_-](#page-12-0)*

<span id="page-34-0"></span>**[ASWS\_HM\_00204]** dIf the [SupervisedEntity](#page-51-2) was in [Local Supervision](#page-6-9)

1. (If the result of at least one [AliveSupervision](#page-52-2) is incorrect and the counter for failed supervision reference cycles is less than the configured Failure Tolerance

2. If all the results of [Deadline Supervision](#page-6-2)s of the [SupervisedEntity](#page-51-2) and all the result of [LogicalSupervision](#page-53-3) of the [SupervisedEntity](#page-51-2) are correct),

THEN the Health Monitoring shall keep the [Local Supervision Status](#page-6-9) in LO-CAL\_STATUS\_FAILED and increment the counter for failed supervision reference cycles.c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09125,](#page-9-0) [RS\\_HM\\_09235,](#page-11-2) [RS\\_HM\\_09163,](#page-9-1) [RS\\_HM\\_-](#page-12-0)*

<span id="page-34-2"></span>**[ASWS\_HM\_00300]** dIf the [SupervisedEntity](#page-51-2) was in [Local Supervision](#page-6-9)

1. (If all the results of [AliveSupervision](#page-52-2) of the [SupervisedEntity](#page-51-2) are correct

2. If all the result of [DeadlineSupervision](#page-53-2) of the [SupervisedEntity](#page-51-2) and all the result of Logical Supervision of the [SupervisedEntity](#page-51-2) are correct),

THEN the Health Monitoring shall keep the [Local Supervision Status](#page-6-9) in LO-CAL\_STATUS\_FAILED and decrement the counter for failed supervision reference cycles.c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09125,](#page-9-0) [RS\\_HM\\_09235,](#page-11-2) [RS\\_HM\\_09163,](#page-9-1) [RS\\_HM\\_-](#page-12-0)*

<span id="page-34-1"></span>**[ASWS\_HM\_00205]** dIf the [SupervisedEntity](#page-51-2) was in [Local Supervision](#page-6-9)

1. (If all the results of [AliveSupervision](#page-52-2) of the [SupervisedEntity](#page-51-2) are correct

2. If all the results of [Deadline Supervision](#page-6-2)s of the [SupervisedEntity](#page-51-2) and all the results of Logical Supervision of the [SupervisedEntity](#page-51-2) are correct),

THEN the Health Monitoring shall change the [Local Supervision Status](#page-6-9) to LO-CAL\_STATUS\_OK and decrement the counter for failed supervision reference cycles.c

35 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

and the counter for failed supervision reference cycles equals 1) AND

and the counter for failed supervision reference cycles is > 1) AND

(see parameter [FailedSupervisionCyclesTolerance](#page-54-3)) AND

results of Logical Supervision of the [SupervisedEntity](#page-51-2) are correct),

tion parameter [FailedSupervisionCyclesTolerance](#page-54-3)) AND

*[09249\)](#page-12-0)* See Transition (3) in Figure [6.11.](#page-32-2)

[Status](#page-6-9) LOCAL\_STATUS\_FAILED AND:

*[09249\)](#page-12-0)* See Transition (4) in Figure [6.11](#page-32-2)

[Status](#page-6-9) LOCAL\_STATUS\_FAILED AND:

*[09249\)](#page-12-0)* See Transition (4) in Figure [6.11.](#page-32-2)

[Status](#page-6-9) LOCAL\_STATUS\_FAILED AND:

*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09125,](#page-9-0) [RS\\_HM\\_09235,](#page-11-2) [RS\\_HM\\_09163,](#page-9-1) [RS\\_HM\\_09249\)](#page-12-0)*

<span id="page-35-0"></span>**[ASWS\_HM\_00206]** dIf the [SupervisedEntity](#page-51-2) was in [Local Supervision](#page-6-9)

1. (If at least one result of [AliveSupervision](#page-52-2) is incorrect and the counter for failed supervision reference cycles is equal to the configured Failure Tolerance (see configuration parameter [FailedSupervisionCyclesTolerance](#page-54-3)) OR

2. If at least one result of [DeadlineSupervision](#page-53-2) of the [SupervisedEntity](#page-51-2) or at least one the result of Logical Supervision of the [SupervisedEntity](#page-51-2) is

THEN the Health Monitoring shall change the [Local Supervision Status](#page-6-9) to LOCAL\_STATUS\_EXPIRED.c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09125,](#page-9-0) [RS\\_HM\\_09235,](#page-11-2) [RS\\_-](#page-9-1)*

<span id="page-35-1"></span>**[ASWS\_HM\_00207]** dIf the [SupervisedEntity](#page-51-2) was in [Local Supervision](#page-6-9) [Status](#page-6-9) LOCAL\_STATUS\_OK and there is a switch to a mode which deactivates the [SupervisedEntity](#page-51-2), then the [Health Monitoring](#page-6-0) shall change the [Local](#page-6-9) [Supervision Status](#page-6-9) to LOCAL\_STATUS\_DEACTIVATED.c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_-](#page-9-0) [HM\\_09125,](#page-9-0) [RS\\_HM\\_09235,](#page-11-2) [RS\\_HM\\_09253,](#page-13-3) [RS\\_HM\\_09249\)](#page-12-0)* See Transition (7) in

<span id="page-35-4"></span>**[ASWS\_HM\_00291]** dIf the [SupervisedEntity](#page-51-2) was in [Local Supervision](#page-6-9) [Status](#page-6-9) LOCAL\_STATUS\_FAILED and there is a switch to a mode in which the [SupervisedEntity](#page-51-2) is Deactivated, then the [Health Monitoring](#page-6-0) shall change the [Local Supervision Status](#page-6-9) to LOCAL\_STATUS\_DEACTIVATED.c*[\(RS\\_HM\\_-](#page-10-0) [09222,](#page-10-0) [RS\\_HM\\_09125,](#page-9-0) [RS\\_HM\\_09235,](#page-11-2) [RS\\_HM\\_09253,](#page-13-3) [RS\\_HM\\_09249\)](#page-12-0)* See Transi-

Note that the above requirement is only applicable for the LOCAL\_STATUS\_FAILED

<span id="page-35-2"></span>**[ASWS\_HM\_00208]** dIf the [SupervisedEntity](#page-51-2) was in the [Local Supervi](#page-6-9)[sion Status](#page-6-9) LOCAL\_STATUS\_DEACTIVATED, the functions ReportCheckpoint [SWS\_HM\_00447] and the Health Monitoring shall not perform any Supervision Functions for this [Supervised Entity](#page-7-4) and keep the [Local Supervision Status](#page-6-9) in the state LOCAL\_STATUS\_DEACTIVATED.c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09125,](#page-9-0) [RS\\_-](#page-11-2)*

<span id="page-35-3"></span>**[ASWS\_HM\_00209]** dIf the [SupervisedEntity](#page-51-2) was in [Local Supervision](#page-6-9) [Status](#page-6-9) LOCAL\_STATUS\_DEACTIVATED and there is a switch to a mode in which the [SupervisedEntity](#page-51-2) is active, then the [Health Monitoring](#page-6-0) shall change the [Local Supervision Status](#page-6-9) to LOCAL\_STATUS\_OK and the counter for failed supervision reference cycles shall be set to zero (0).c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09125,](#page-9-0) [RS\\_HM\\_09235,](#page-11-2) [RS\\_HM\\_09253,](#page-13-3) [RS\\_HM\\_09249\)](#page-12-0)* See Transition (9) in Figure [6.11.](#page-32-2)

36 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

*[HM\\_09235,](#page-11-2) [RS\\_HM\\_09253,](#page-13-3) [RS\\_HM\\_09249\)](#page-12-0)* See Transition (8) in Figure [6.11.](#page-32-2)

*[HM\\_09163,](#page-9-1) [RS\\_HM\\_09249\)](#page-12-0)* See Transition (6) in Figure [6.11.](#page-32-2)

See Transition (5) in Figure [6.11.](#page-32-2)

incorrect),

Figure [6.11.](#page-32-2)

tion (12) in Figure [6.11.](#page-32-2)

status, but not for LOCAL\_STATUS\_EXPIRED.

[Status](#page-6-9) LOCAL\_STATUS\_FAILED AND:

<span id="page-36-0"></span>**6.3.2 Determination of [Global Supervision Status](#page-6-10)**

[Global Supervision Status](#page-6-10) for a Classic Platform).

and Transitions between them.

*[RS\\_HM\\_09249\)](#page-12-0)* See also Figure [6.12.](#page-37-2)

Based on the [Local Supervision Status](#page-6-9) of all [Supervised Entitys](#page-7-4) of a software subsystem, the [Global Supervision Status](#page-6-10) is computed. There may be one or few [Global Supervision Status](#page-6-10) on the whole software (but only one

The [Global Supervision Status](#page-6-10) has similar values as the [Local](#page-6-9) [Supervision Status](#page-6-9). The main differences are the addition of the GLOBAL\_STATUS\_STOPPED value. Figure in Figure [6.12\)](#page-37-2) shows the values

<span id="page-36-1"></span>**[ASWS\_HM\_00440]** dThe [Health Monitoring](#page-6-0) shall have the global statuses GLOBAL\_STATUS\_OK, GLOBAL\_STATUS\_DEACTIVATED, GLOBAL\_STATUS\_FAILED, GLOBAL\_STATUS\_EXPIRED, GLOBAL\_STATUS\_STOPPED.c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09125,](#page-9-0) [RS\\_HM\\_09235,](#page-11-2)*

37 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

<span id="page-37-2"></span>**Figure 6.12: [Global Supervision Status](#page-6-10)**

<span id="page-37-0"></span>**[ASWS\_HM\_00213]** dThe [Health Monitoring](#page-6-0) shall have one [Global Supervi](#page-6-10)[sion Status](#page-6-10) for a software subsystem.c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09125,](#page-9-0) [RS\\_HM\\_-](#page-11-2)*

<span id="page-37-1"></span>**[ASWS\_HM\_00387]** dThe [Global Supervision Status](#page-6-10) shall be statically initialized with GLOBAL\_STATUS\_DEACTIVATED.c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09125,](#page-9-0) [RS\\_-](#page-11-2)*

The [Health Monitoring](#page-6-0) provides a feature to postpone the error reaction (the error reaction being not setting a correct trigger condition) for a configurable amount of time measured in multiples of the Supervision Cycle (Supervision cycle is the period at which the Health Monitoring is performed), named Expired Supervision Tolerance (see configuration parameter [ExpiredSupervisionCyclesTolerance](#page-54-4)).

38 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

*[HM\\_09235,](#page-11-2) [RS\\_HM\\_09249\)](#page-12-0)* See Transition (18) in Figure [6.12.](#page-37-2)

*[09235,](#page-11-2) [RS\\_HM\\_09249\)](#page-12-0)*

The Expired Supervision Tolerance is implemented within the state machine of the [Global Supervision Status](#page-6-10). The defined state machine is in the state

<span id="page-38-2"></span>**[ASWS\_HM\_00214]** dThe Health Monitoring shall calculate the [Global Supervi](#page-6-10)[sion Status](#page-6-10) in every Supervision cycle. The function shall compute the [Global](#page-6-10) [Supervision Status](#page-6-10) after it computed every [Local Supervision Status](#page-6-9) of

The cyclic update of [Global Supervision Status](#page-6-10) is necessary to trigger the timely transition from GLOBAL\_STATUS\_EXPIRED to GLOBAL\_STATUS\_STOPPED.c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09125,](#page-9-0) [RS\\_HM\\_09235,](#page-11-2)*

<span id="page-38-3"></span>**[ASWS\_HM\_00285]** dIf the Health Monitoring was successfully initialized, the [Global](#page-6-10) [Supervision Status](#page-6-10) shall be set to GLOBAL\_STATUS\_OK and the Expired Cycle Counter shall be set to zero (0)..c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09125,](#page-9-0) [RS\\_HM\\_09235,](#page-11-2)*

<span id="page-38-4"></span>**[ASWS\_HM\_00286]** dIf the [Global Supervision Status](#page-6-10) was GLOBAL\_STATUS\_OK and the Health Monitoring is deactivated, then the [Global](#page-6-10) [Supervision Status](#page-6-10) shall be set to GLOBAL\_STATUS\_DEACTIVATED.c*[\(RS\\_-](#page-10-0) [HM\\_09222,](#page-10-0) [RS\\_HM\\_09125,](#page-9-0) [RS\\_HM\\_09235,](#page-11-2) [RS\\_HM\\_09249\)](#page-12-0)* See Transition (14),

It has to be considered carefully that a deactivation of Health Monitoring when it is in states GLOBAL\_STATUS\_EXPIRED or GLOBAL\_STATUS\_STOPPED can hinder

<span id="page-38-1"></span>**[ASWS\_HM\_00078]** dIf the [Global Supervision Status](#page-6-10) was GLOBAL\_STATUS\_OK and the [Local Supervision Status](#page-6-9) of all [Supervised](#page-7-4) [Entitys](#page-7-4) are either LOCAL\_STATATUS\_OK or LOCAL\_STATUS\_DEACTIVATED then the Health Monitoring shall keep the [Global Supervision Status](#page-6-10) GLOBAL\_STATUS\_OK.c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09125,](#page-9-0) [RS\\_HM\\_09235,](#page-11-2) [RS\\_-](#page-12-0)*

<span id="page-38-0"></span>**[ASWS\_HM\_00076]** dIf the [Global Supervision Status](#page-6-10) was GLOBAL\_STATUS\_OK, the [Local Supervision Status](#page-6-9) of at least one [Super](#page-7-4)[vised Entity](#page-7-4) is LOCAL\_STATUS\_FAILED, and no [SupervisedEntity](#page-51-2) is in [Lo](#page-6-9)[cal Supervision Status](#page-6-9) LOCAL\_STATUS\_EXPIRED, then the Health Monitoring shall change the [Global Supervision Status](#page-6-10) to GLOBAL\_STATUS\_FAILED.c *[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09125,](#page-9-0) [RS\\_HM\\_09235,](#page-11-2) [RS\\_HM\\_09249\)](#page-12-0)* See Transition (2)

The [Health Monitoring](#page-6-0) supports a feature to delay the error reaction (switching to LOCAL\_STATUS\_EXPIRED) for a configurable amount of time. This could be used to allow clean-up activities before a watchdog reset, e.g. writing the error cause, writing

39 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

GLOBAL\_STATUS\_EXPIRED while the blocking is postponed.

the corresponding software subsystem.

(15), (16) and (17) in Figure [6.12.](#page-37-2)

error reporting or error reaction.

*[HM\\_09249\)](#page-12-0)* See Transitions(1) in Figure [6.12.](#page-37-2)

*[RS\\_HM\\_09249\)](#page-12-0)* See Transition (13) in Figure [6.12.](#page-37-2)

*[RS\\_HM\\_09249\)](#page-12-0)*

in Figure [6.12.](#page-37-2)

NVRAM data.

<span id="page-39-2"></span>**[ASWS\_HM\_00215]** dIf the [Global Supervision Status](#page-6-10) was GLOBAL\_STATUS\_OK, the [Local Supervision Status](#page-6-9) of at least one [Su](#page-51-2)[pervisedEntity](#page-51-2) is LOCAL\_STATUS\_EXPIRED, and the Expired Supervision Tolerance is configured to a value larger than zero (see configuration parameter [Ex](#page-54-4)[piredSupervisionCyclesTolerance](#page-54-4)), then the Health Monitoring shall change the [Global Supervision Status](#page-6-10) to GLOBAL\_STATUS\_EXPIRED and increment the Expired Cycle Counter..c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09125,](#page-9-0) [RS\\_HM\\_09235,](#page-11-2)*

<span id="page-39-3"></span>**[ASWS\_HM\_00216]** dIf the [Global Supervision Status](#page-6-10) was GLOBAL\_STATUS\_OK, the [Local Supervision Status](#page-6-9) of at least one [Su](#page-51-2)[pervisedEntity](#page-51-2) is LOCAL\_STATUS\_EXPIRED, and the Expired Supervision Tolerance is configured to zero (see configuration parameter [ExpiredSupervi](#page-54-4)[sionCyclesTolerance](#page-54-4)), then the Health Monitoring shall change the [Global](#page-6-10) [Supervision Status](#page-6-10) to GLOBAL\_STATUS\_STOPPED.c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_-](#page-9-0) [HM\\_09125,](#page-9-0) [RS\\_HM\\_09235,](#page-11-2) [RS\\_HM\\_09163,](#page-9-1) [RS\\_HM\\_09249\)](#page-12-0)* See Transition (4) in

<span id="page-39-4"></span>**[ASWS\_HM\_00217]** dIf the [Global Supervision Status](#page-6-10) was GLOBAL\_STATUS\_FAILED, the [Local Supervision Status](#page-6-9) of at least one [Su](#page-51-2)[pervisedEntity](#page-51-2) is LOCALCAL\_STATUS\_FAILED, and no [SupervisedEntity](#page-51-2) is in [Local Supervision Status](#page-6-9) LOCAL\_STATUS\_EXPIRED, then the Health Monitoring shall remain in [Global Supervision Status](#page-6-10) GLOBAL\_STATUS\_FAILED.c *[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09125,](#page-9-0) [RS\\_HM\\_09235,](#page-11-2) [RS\\_HM\\_09249\)](#page-12-0)* See Transition (5)

<span id="page-39-5"></span>**[ASWS\_HM\_00218]** dIf the [Global Supervision Status](#page-6-10) was GLOBAL\_STATUS\_FAILED and the [Local Supervision Status](#page-6-9) of all [Super](#page-7-4)[vised Entitys](#page-7-4) is either LOCAL\_STATUS\_OK or LOCAL\_STATUS\_DEACTIVATED then the Health Monitoring shall change the [Global Supervision Status](#page-6-10) to GLOBAL\_STATUS\_OK.c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09125,](#page-9-0) [RS\\_HM\\_09235,](#page-11-2) [RS\\_HM\\_-](#page-12-0)*

<span id="page-39-0"></span>**[ASWS\_HM\_00077]** dIf the [Global Supervision Status](#page-6-10) was GLOBAL\_STATUS\_FAILED, the [Local Supervision Status](#page-6-9) of at least one [SupervisedEntity](#page-51-2) is LOCAL\_STATUS\_EXPIRED, and the Expired Supervision Tolerance is configured to a value larger than zero (see configuration parameter [Ex](#page-54-4)[piredSupervisionCyclesTolerance](#page-54-4)), then the Health Monitoring shall change the [Global Supervision Status](#page-6-10) to GLOBAL\_STATUS\_EXPIRED and increment the Expired Cycle Counter..c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_09125,](#page-9-0) [RS\\_HM\\_09235,](#page-11-2)*

<span id="page-39-1"></span>**[ASWS\_HM\_00117]** dIf the [Global Supervision Status](#page-6-10) was GLOBAL\_STATUS\_FAILED, the [Local Supervision Status](#page-6-9) of at least one [SupervisedEntity](#page-51-2) is LOCAL\_STATUS\_EXPIRED, and the Expired Supervision Tolerance is configured to zero (see configuration parameter [ExpiredSupervi](#page-54-4)[sionCyclesTolerance](#page-54-4)), then the Health Monitoring shall change the [Global](#page-6-10)

40 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

*[RS\\_HM\\_09163,](#page-9-1) [RS\\_HM\\_09249\)](#page-12-0)* See Transition (7) in Figure [6.12.](#page-37-2)

*[RS\\_HM\\_09163,](#page-9-1) [RS\\_HM\\_09249\)](#page-12-0)* See Transition (3) in Figure [6.12.](#page-37-2)

Figure [6.12.](#page-37-2)

in Figure [6.12.](#page-37-2)

*[09249\)](#page-12-0)* See Transition (6) in Figure [6.12.](#page-37-2)

[Supervision Status](#page-6-10) to GLOBAL\_STATUS\_STOPPED.c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_-](#page-9-0) [HM\\_09125,](#page-9-0) [RS\\_HM\\_09235,](#page-11-2) [RS\\_HM\\_09163,](#page-9-1) [RS\\_HM\\_09249\)](#page-12-0)* See Transition (8) in

<span id="page-40-2"></span>**[ASWS\_HM\_00219]** dIf the [Global Supervision Status](#page-6-10) was GLOBAL\_STATUS\_EXPIRED, the [Local Supervision Status](#page-6-9) of at least one [SupervisedEntity](#page-51-2) is LOCAL\_STATUS\_EXPIRED, and the Expired Cycle Counter is less than the configured Expired Supervision Tolerance (see configuration parameter [ExpiredSupervisionCyclesTolerance](#page-54-4)), then the Health Monitoring shall keep [Global Supervision Status](#page-6-10) GLOBAL\_STATUS\_EXPIRED and increment the Expired Cycle Counter.c*[\(RS\\_HM\\_09163,](#page-9-1) [RS\\_HM\\_09249\)](#page-12-0)* See Transition (9)

<span id="page-40-3"></span>**[ASWS\_HM\_00220]** dIf the [Global Supervision Status](#page-6-10) was GLOBAL\_STATUS\_EXPIRED, the [Local Supervision Status](#page-6-9) of at least one [SupervisedEntity](#page-51-2) is LOCAL\_STATUS\_EXPIRED, and the Expired Cycle Counter is equal to the configured Expired Supervision Tolerance (see configuration parameter [ExpiredSupervisionCyclesTolerance](#page-54-4)), then the Health Monitoring shall change the [Global Supervision Status](#page-6-10) to GLOBAL\_STATUS\_STOPPED.c

<span id="page-40-1"></span>**[ASWS\_HM\_00221]** dIf the [Global Supervision Status](#page-6-10) was GLOBAL\_STATUS\_STOPPED, then the Health Monitoring shall remain in [Global](#page-6-10) [Supervision Status](#page-6-10) GLOBAL\_STATUS\_STOPPED.c*[\(RS\\_HM\\_09222,](#page-10-0) [RS\\_HM\\_-](#page-9-0)*

The modes are statically configured and contained in the [Health Monitoring](#page-6-0) configuration set. A mode switch changes the supervision parameters of the [Supervised](#page-7-4)

<span id="page-40-4"></span>**[ASWS\_HM\_00182]** dIf the current global status GLOBAL\_STATUS\_OK or GLOBAL\_STATUS\_FAILED then for each [SupervisedEntity](#page-51-2) that is activated in the new mode, the Health Monitoring shall retain the current state of the [SupervisedEn](#page-51-2)[tity](#page-51-2). Switching to the mode where a [SupervisedEntity](#page-51-2) is deactivated clears also errors that had resulted with the GLOBAL\_STATUS\_FAILED status.c*[\(RS\\_HM\\_09253,](#page-13-3)*

A [SupervisedEntity](#page-51-2) is considered as deactivated in a specific mode if in this mode no Alive nor Deadline Supervision nor Transition is set for this [SupervisedEntity](#page-51-2). On the contrary, if there is at least one Alive or Deadline or Transition supervision set for a [SupervisedEntity](#page-51-2) in a specific mode, this [SupervisedEntity](#page-51-2) is considered

When switching mode, the Graph that is considered active in the new mode is the one that corresponds to the last reported [Checkpoint](#page-52-3). If the last reported [Checkpoint](#page-52-3)

41 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

*[\(RS\\_HM\\_09163,](#page-9-1) [RS\\_HM\\_09249\)](#page-12-0)* See Transition (10) in Figure [6.12.](#page-37-2)

*[09125,](#page-9-0) [RS\\_HM\\_09235,](#page-11-2) [RS\\_HM\\_09249\)](#page-12-0)* See Transition (11) in Figure [6.12.](#page-37-2)

Figure [6.12.](#page-37-2)

in Figure [6.12.](#page-37-2)

[Entitys](#page-7-4).

*[RS\\_HM\\_09249\)](#page-12-0)*

activated in that mode.

<span id="page-40-0"></span>**6.3.3 Effect of changing Mode**

does not belong to any Graph, there is no active Graph and only Initial [Checkpoint](#page-52-3)s

<span id="page-41-2"></span>**[ASWS\_HM\_00315]** dIf the current global status is GLOBAL\_STATUS\_OK or GLOBAL\_STATUS\_FAILED then for each [SupervisedEntity](#page-51-2) that is deactivated in the new mode, the Health Monitoring shall change the state of the [SupervisedEn](#page-51-2)[tity](#page-51-2) to LOCAL\_STATUS\_DEACTIVATED; It shall set its Results of Active, Deadline and [Logical Supervision](#page-6-3) to correct; It shall also clear its failed reference cycle

Executing a mode switch is possible when the [Health Monitoring](#page-6-0) is in the state GLOBAL\_STATUS\_OK or GLOBAL\_STATUS\_FAILED. In other modes, changing the

<span id="page-41-3"></span>**[ASWS\_HM\_00316]** dIf the current global status is not GLOBAL\_STATUS\_OK nor GLOBAL\_STATUS\_FAILED then the Health Monitoring shall not perform any actions

<span id="page-41-1"></span>**[ASWS\_HM\_00139]** dIf changing the supervision mode fails, the Health Monitoring shall assume a global supervision failure and set the [Global Supervision Sta](#page-6-10)[tus](#page-6-10) to GLOBAL\_STATUS\_STOPPED.c*[\(RS\\_HM\\_09253,](#page-13-3) [RS\\_HM\\_09249\)](#page-12-0)* See Transi-

The previous chapters described Health Monitoring on platform level. In a distributed system using different platforms AP, CP, Non-AUTOSAR, a global monitor is necessary

A standardized format for [Health Indicator](#page-7-2) will be introduced for sharing health information of platforms, features, domains or even vehicles. These [Health Indi](#page-7-2)[cator](#page-7-2) can either be used for platform level recovery actions, or to enhance services with a Health of Service, similar to Quality of Service (QoS). For these health enhanced services a new blueprint is introduced, which contains standardized fields for [Health](#page-7-2)

Abstract interfaces for System Health Monitor to local health monitors shall be specified, allowing platform agnostic health management of several Adaptive, Classic and

42 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

at the Supervision Mode change.c*[\(RS\\_HM\\_09253,](#page-13-3) [RS\\_HM\\_09249\)](#page-12-0)*

for evaluating and sharing health information on a vehicle level.

are considered as correct for the Logical Supervision.

counter to 0.c*[\(RS\\_HM\\_09253,](#page-13-3) [RS\\_HM\\_09249\)](#page-12-0)*

Supervision Mode has no effect.

<span id="page-41-0"></span>**6.4 System Health Monitoring**

tion (12) in Figure [6.12.](#page-37-2)

[Indicators](#page-7-2).

third-party platforms.

<span id="page-42-0"></span>**6.4.1 System Health Monitoring Architecture**

The [SystemHealthMonitor](#page-7-6) is intended for platform agnostic safety monitoring. For this reason the [SystemHealthMonitor](#page-7-6) is introduced as an abstract component according to AUTOSAR\_TPS\_AbstractPlatformSpecification. A [SystemHealthMoni](#page-7-6)[tor](#page-7-6) gathers health information of abstract [LocalHealthMonitors](#page-7-7). These [Local-](#page-7-7)[HealthMonitors](#page-7-7) are deployed on platform level and collect the health information of the platform itself. The [LocalHealthMonitor](#page-7-7) on platform level might be implemented as a client [SystemHealthMonitor](#page-7-6) as seen in the [\[5,](#page-8-7) EXP-SHM], or some functional cluster. This will be further refined in the next release, which will contain the platform specific parts of SystemHealthMonitoring. The local information might include monitoring results of Platform Health Monitor(in AP)/Watchdog Manager(in CP), State Manager(in AP)/Basic Software Mode Manager(in CP) or hardware information e.g highTemp. Components like the State Manager are highly project specific and it can thus not be fully standardized which information the [LocalHealthMonitor](#page-7-7) reports.

**Figure 6.13: Overview of Health Information exchange between different platforms**

The collected information can be used to create a platform [Health Indicator](#page-7-2), giv-

<span id="page-42-1"></span>**[ASWS\_HM\_00501]**{DRAFT} dThe [LocalHealthMonitor](#page-7-7) shall create a platform [Health Indicator](#page-7-2), based on the locally reported health information.c*[\(RS\\_HM\\_-](#page-13-4)*

Information exchanged with SHM is considered safety relevant. Therefore, communication between SHM instance and local monitors and between multiple SHM instances shall be cyclic. Safety mechanisms like E2E protection shall be used to detect possible message loss, delay, alteration etc. The detectable errors depend on the chosen E2E profile and are project specific. Cycle exchange of Health Indicators can be used as periodical heart beat, giving an indication on the availability of the platforms and of

43 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

ing an overall estimation of the platform health.

*[09301,](#page-13-4) [RS\\_HM\\_09304\)](#page-13-5)*

SHM. A missed message means no confidence of correct behavior and should be considered in [Health Indicator](#page-7-2) determination on SHM side and for recovery action

<span id="page-43-1"></span>**[ASWS\_HM\_00502]**{DRAFT} dThe platform [Health Indicator](#page-7-2) and the local health information shall be cyclically reported to the [SystemHealthMonitor](#page-7-6).c*[\(RS\\_-](#page-13-6)*

<span id="page-43-2"></span>**[ASWS\_HM\_00503]**{DRAFT} dInformation exchange between [LocalHealthMoni-](#page-7-7)

As one [SystemHealthMonitor](#page-7-6) poses the threat of a single point of failure for its subsystem, multiple [SystemHealthMonitors](#page-7-6) might receive the local health information, but only one of them should be actively calculating and providing the [Health](#page-7-2)

<span id="page-43-3"></span>**[ASWS\_HM\_00504]**{DRAFT} dThe [SystemHealthMonitor](#page-7-6) shall gather and evaluate health information of all [LocalHealthMonitor](#page-7-7)s in its subsystem. Together with HealthIndicators of other [SystemHealthMonitors](#page-7-6) the subsystem information can be used to create HealthIndicators at a higher level of abstraction.c*[\(RS\\_-](#page-13-7)*

<span id="page-43-4"></span>**[ASWS\_HM\_00505]**{DRAFT} dA dedicated/particular HealthIndicator shall be provided by only one [SystemHealthMonitor](#page-7-6) at a given point of time.c*[\(RS\\_HM\\_-](#page-13-7)*

[Health Indicator](#page-7-2)s provide an evaluation metric of current system performance with regard to safety requirements. Health information of safety monitors is analyzed and used to determine [Health Indicator](#page-7-2)s on different abstraction levels. The [Health Indicator](#page-7-2) is defined as a tuple of ID, Performance, Reliability, Timestamp and SubsystemState. The Performance rates the performance with respect to malfunctioning behavior. Reliability evaluates how much to trust the system due to uncertainties. SubsystemState is a systemspecific Health status of the Subsystem Sub = {sub1,..., subn}. Different SubsystemStates are based on availability and availability requirements. Health Indicators can be results of supervisions on hardware, software, user, or the vehicle's environment. Combining monitoring results with well-defined safety properties, a corresponding health triple is determined. The three core parameters of the Health Indicator are supposed to capture different safety aspects required by different safety standards. The Degradation parameter is operating at the most abstract level. Only based on binary availability indications an overall degradation state is determined. ISO-26262 [\[1\]](#page-7-1) and ISO-21448 [\[4\]](#page-8-6) take further aspects into consideration than just the availability. ISO-26262 focuses on hazards arising from malfunctioning of E/E Systems whereas SOTIF refers to hazards caused by performance limitations. To this end, the scope of SOTIF demands including the vehicle's interaction with its

44 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

[tor](#page-7-7) and [SystemHealthMonitor](#page-7-6) shall be E2E protected.c*[\(RS\\_HM\\_09302\)](#page-13-6)*

on platform level.

*[HM\\_09302\)](#page-13-6)*

[Indicators](#page-7-2).

*[09305\)](#page-13-7)*

*[HM\\_09305,](#page-13-7) [RS\\_HM\\_09304\)](#page-13-5)*

<span id="page-43-0"></span>**6.4.2 Concept of Health Indicator**

environment, users, and other cars to capture uncertainties introduced by them. To include ISO-26262 and SOTIF into the Health Indicator, the Performance and Reliability

The timestamp can be used to store information when the HealthIndicator was created. Especially in cases of non-cyclically Health Indicator exchange e.g. When reading the field in a HealthService [6.4.5.2,](#page-46-2) the creation and request of the Health Indicator can take place at different times. A unique HealthIndicatorID shall be used to distinguish [Health Indicator](#page-7-2)s and assign them to a specific subsystem (e.g fea-

As not all of these parameters are always necessary to describe the health of a subsystem, different HealthIndicator profiles contain different subsets of the mentioned

In this release no standardized mappings are provided between the HI format on the abstract platform and CP/AP implementations. Therefore, interoperability between different implementations of the HI cannot be guaranteed at this time. The actual map-

For using different content in the HealthIndicator, profiles similar to E2E are introduced.

The layout of HealthIndicator shall consist of a subset from the following fields

parameters are used.

ture,platform,domain).

<span id="page-44-0"></span>**6.4.3 HealthIndicator format**

• HealthIndicatorID

• [Performance](#page-7-8)

• [Reliability](#page-7-9)

• SubsystemState

It is intended to support the following profiles:

• Type 0: <HealthIndicatorID, SubsystemState>

• Type 2: <HealthIndicatorID, Performance>

• Type 4: <HealthIndicatorID, Reliability>

• Type 1: <HealthIndicatorID, Timestamp, SubsystemState>

• Type 6: <HealthIndicatorID, Performance, Reliability, SubsystemState>

45 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

• Type 3: <HealthIndicatorID, Timestamp, Performance>

• Type 5: <HealthIndicatorID, Timestamp, Reliability>

• Timestamp

pings to the platforms will be provided in the next release.

parameters.

• Type 7: <HealthIndicatorID, Timestamp, Performance, Reliability, Subsystem-

In order to support a wide range of use-cases type 99 with custom format is available. In this case no fixed content or layout of the HI is provided, so e.g. a Type-Length-Value

[SystemHealthMonitor](#page-7-6)s can operate on different abstraction levels. Monitoring results on platform level can be grouped on the level of functional features. Functional features might then be grouped in domains and all of this might give an health indication for the vehicle. These abstraction levels are not standardized and just given as an example. Each SystemHealthMonitor can handle multiple subsystems at different

**Figure 6.14: Example abstraction levels for Health Indicators**

[Health Indicator](#page-7-2)s of subsystems can be used to build [Health Indicators](#page-7-2) on feature level. These can then be combined to build [Health Indicators](#page-7-2) on domain level and finally on vehicle level. Further explanation how these [Health Indicators](#page-7-2)

<span id="page-45-1"></span>**[ASWS\_HM\_00506]**{DRAFT} dReporting of [Health Indicators](#page-7-2) from SHM to sub-

For reporting the actual health information a standardized interface shall be used. The PlatformHealthIndicator and LocalHealthInfo are both optional, but at least one of them

46 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

could look like for their respective domain can be found in the EXP\_SHM.

scribers shall be E2E protected.c*[\(RS\\_HM\\_09307\)](#page-13-8)*

<span id="page-45-0"></span>**6.4.4 Abstract interfaces**

abstraction levels and thus provides multiple HealthIndicators.

State>

• Type 99: <Custom>

(TLV) representation could be used.

shall be provided. LocalHealthInfo can contain health information of functional clusters

Depending on the use-case different HI transport mechanisms can be used. For HI exchange between [SystemHealthMonitors](#page-7-6) on the same or different abstraction layers, cyclic event based communication might be preferable, while in other cases active method or field polling might be more efficient. For requesting a specifc HealthIndicator

[Health Indicator](#page-7-2)s can be used for directly exchanging health information of subsystems. Each consumer interested in a specific [Health Indicator](#page-7-2) can access it over the [HealthIndicatorInterface](#page-7-10). Local platform managers (State Manager/Basic Software Mode Manager) could use the HIs of other platforms to degrade their own platform or activate backup functions, for platforms with bad health. This would allow decentralized system degradation across multiple platforms. Similarly applications might want to know the HI of features providing them with input, in order to

Some platforms might not use AUTOSAR at all, or have no knowledge of which Health Indicator belong to which subsystem. For such cases it is possible to use the [Health-](#page-7-3)[Service](#page-7-3) blueprint. This blueprint contains a standardized service field for the Health Indicator of the service provider. By binding a specific HI to the service as some kind of quality parameter, the receiver can decide how to use the service, without knowing

The [HealthService](#page-7-3) blueprint shall contain the field [ServiceHI](#page-7-11) for transmitting a

47 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

the architecture behind it. This blueprint will be available in the next release.

e.g. supervision results of PHM/SM or external monitors (e.g voltage monitor).

• (optional) Name:PlatformHealthIndicator Type:HealthIndicator

• (optional) Name:LocalHealthInfo Type:STRUCT[VALUE]

<span id="page-46-3"></span>**[ASWS\_HM\_00507]**{DRAFT} **LocalHealthStatusReport** d

<span id="page-46-4"></span>**[ASWS\_HM\_00508]**{DRAFT} **HealthIndicatorInterface** d

the HealthIndicatorInterface shall be used.

• Name:HI Type:HealthIndicator

<span id="page-46-0"></span>**6.4.5 Usage of HealthIndicators**

<span id="page-46-1"></span>**6.4.5.1 HealthIndicator for Degradation**

decide whether to trust this information.

<span id="page-46-2"></span>**6.4.5.2 Health of Service**

[Health Indicator](#page-7-2).

c*[\(RS\\_HM\\_09301\)](#page-13-4)*

c*[\(RS\\_HM\\_09304\)](#page-13-5)*

<span id="page-47-0"></span>**7 Health Monitoring API specification**

platform).

<span id="page-47-1"></span>**7.1 Provided API**

sented by a Checkpoint

<span id="page-47-5"></span>**7.1.4 Init / DeInit**

<sup>1</sup> Init()

<sup>1</sup> DeInit()

<span id="page-47-2"></span>**7.1.1 Reporting [Checkpoints](#page-6-1)**

<span id="page-47-3"></span>**7.1.2 Reporting health status**

<sup>1</sup> ReportCheckpoint(CheckpointID id)

another [Health Monitoring](#page-6-0) component.

This chapter specifies the API of [Health Monitoring](#page-6-0) that is referred in other document parts. It is defined in generic/abstract way, so that it can be implemented on different platforms. For exact API name and semantics please refer to corresponding Platform specific documents ([\[6\]](#page-8-8) in case of Classic Platform and [\[7\]](#page-8-9) in case of Adaptive

<span id="page-47-6"></span>[Health Monitoring](#page-6-0) provides a method to report the current code location, repre-

[Health Monitoring](#page-6-0) provides a method to report the health status information

[Health Monitoring](#page-6-0) provides a method to report the information collected and determined by one [Health Monitoring](#page-6-0) component, so that they can be forwarded to

48 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

<sup>1</sup> ReportHealthStatus(HealthStatusID id, HealthStatus status)

<span id="page-47-4"></span>**7.1.3 Forwarding information between health monitoring components**

<sup>1</sup> ReportHealthMonitoring(HealthMonitoring montoringData)

[Health Monitoring](#page-6-0) provides a method to initialize the service.

[Health Monitoring](#page-6-0) provides a method to deinitialize the service.

<span id="page-48-0"></span>**7.1.5 Retrieving Supervision Status from application**

<sup>1</sup> GetLocalStatus(LocalStatusType\* LocalStatus)

specified [Supervised Entity](#page-7-4) belongs to the application. <sup>1</sup> GetGlobalStatus(GlobalStatusType\* GlobalStatus)

This section specified an API that is used by [Health Monitoring](#page-6-0).

[Health Monitoring](#page-6-0) provides a method to control the watchdog drivers.

plemented/instantiated by the specific platforms, e.g. by AUTOSAR AP.

[Entity](#page-7-4) to the application.

<span id="page-48-1"></span>**7.2 Assumed API**

the identifier of this error.

<span id="page-48-3"></span>**7.2.2 Controlling watchdog**

<span id="page-48-2"></span>**7.2.1 Triggering error handling**

<sup>1</sup> TriggerErrorHandler(ErrorID id)

<sup>1</sup> ControlWatchdog(ControlData control)

<span id="page-48-4"></span>**8 Configuration Parameters**

defined here are referenced/used in chapter [6.](#page-13-0)

<span id="page-48-5"></span>**8.1 Overall configuration**

into two categories:

[Health Monitoring](#page-6-0) provides a method to report the Local Status of a [Supervised](#page-7-4)

[Health Monitoring](#page-6-0) provides a method to report the Global Status to which the

[Health Monitoring](#page-6-0) provides a method to trigger a defined error handler, providing

This chapter specifies a configuration model of [Health Monitoring](#page-6-0). The options

This configuration, which is abstract and platform-independent is supposed to be im-

<span id="page-48-6"></span>The configuration of a [Machine](#page-48-6) (representing MCU, virtual machine, partition) is split

49 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

1. [ModeIndependentSettings](#page-51-3) - containing only static information: what are pos-

2. [ModeDependentSettings](#page-52-8) - containing all supervision function configurations.

A system is made of several [Machines](#page-6-11). Therefore, [Health Monitoring](#page-6-0) is allocated

It is possible that there are several independent suppliers of software for the same [Machine](#page-6-11). Therefore, each of suppliers can supply any part of the configuration, for

[ModeDependentSettings](#page-52-8) contains also the configuration of watchdogs - but this

The definitions of [Machines](#page-6-11) (machines/virtual machines/partitions) and [Supervi](#page-7-5)[sion Modes](#page-7-5) are assumed to be provided externally (by other specifications) therefore

50 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

sible [SupervisedEntity](#page-51-2)s and possible HealthChannels

It means all supervision configuration is fully mode-dependent.

to a specific [Machine](#page-6-11).

any configuration classes.

they are only referenced here.

part is not standardized (marked in blue).

**Figure 8.1: Overall configuration**

51 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

<span id="page-51-0"></span>**8.2 Mode-independent settings**

safe API to Applications.

runtime of a software.

<span id="page-51-1"></span>**8.2.1 [Supervised Entity](#page-7-4)**

[visedEntity](#page-51-2)s and possible HealthChannel.

A [SupervisedEntity](#page-51-2) has the following options:

<span id="page-51-5"></span>2. [ID](#page-51-5): Globally unique identifier (number)

namespace as a part of the identificaiton.

A [Checkpoint](#page-52-3) has the following options:

sponding to the checkpoints.

<span id="page-51-4"></span>1. [Name](#page-51-4): Globally unique name identifier, used by Applications

<span id="page-51-3"></span>[ModeIndependentSettings](#page-51-3) contain static information: what are possible [Super-](#page-51-2)

Implementation hint: This part of configuration is typically used to generate the type-

<span id="page-51-2"></span>A [SupervisedEntity](#page-51-2) is a collection of [Checkpoint](#page-52-3)s that can occur during the

Note that on AUTOSAR AP, the uniqueness of the name can be ensured by using a

1. [Name](#page-51-4): Name, used by Applications, unique within the [SupervisedEntity](#page-51-2).

2. [ID](#page-51-5): Identifier of the [Checkpoint](#page-52-3), unique within the [SupervisedEntity](#page-51-2).

**Figure 8.2: [Supervised Entity](#page-7-4)**

Note: On AUTOSAR AP, a [Supervised Entity](#page-7-4) results with an enum, named after the [Supervised Entitys](#page-7-4) namespace and name, with the enumerations corre-

52 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

<span id="page-52-0"></span>**8.3 Mode-dependent settings**

to perform the supervision at runtime.

<span id="page-52-1"></span>**8.3.1 [Alive Supervision](#page-5-3)**

[erenceCycle](#page-52-5)

[erenceCycle](#page-52-5)

<span id="page-52-8"></span>[ModeDependentSettings](#page-52-8) contain all supervision function configurations.

[MaxMargin](#page-52-7) and [ExpectedAliveIndications](#page-52-4) - [MaxMargin](#page-52-7).

[Checkpoint](#page-52-3) against the expected/configured amount.

[Checkpoint](#page-52-3) within [AliveReferenceCycle](#page-52-5)

several instances) share the same Checkpoint identification.

[AliveSupervision](#page-52-2) has the following options:

Implementation hint: This part of configuration is typically used by non-generated code

<span id="page-52-2"></span>[AliveSupervision](#page-52-2) checks the amount of reported alive indications within the [AliveReferenceCycle](#page-52-5), which is to be within [ExpectedAliveIndications](#page-52-4) -

<span id="page-52-5"></span>1. [AliveReferenceCycle](#page-52-5): time period at which the [Alive Supervision](#page-5-3) mechanism compares the amount of received [Alive Indications](#page-5-4) of the

<span id="page-52-4"></span>2. [ExpectedAliveIndications](#page-52-4): the amount of expected alive indications of the

<span id="page-52-7"></span>3. [MaxMargin](#page-52-7): amount of acceptable missing alive indications within [AliveRef-](#page-52-5)

<span id="page-52-6"></span>4. [MinMargin](#page-52-6): amount of acceptable additional alive indications within [AliveRef-](#page-52-5)

<span id="page-52-3"></span>A [Checkpoint](#page-52-3) uniquely identifies a specific location in source code. Different executions of the same code (e.g. due to multithreading or running the same application in

**Figure 8.3: [Alive Supervision](#page-5-3)**

53 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

<span id="page-53-0"></span>**8.3.2 [Deadline Supervision](#page-6-2)**

<span id="page-53-1"></span>**8.3.3 [Logical Supervision](#page-6-3)**

<span id="page-53-2"></span>[DeadlineSupervision](#page-53-2) has the following options:

<span id="page-53-5"></span>1. [MaxDeadline](#page-53-5): longest time span allowed.

<span id="page-53-4"></span>2. [MinDeadline](#page-53-4): shortest time span allowed.

**A [LogicalSupervision](#page-53-3) can be seen one graph**.

<span id="page-53-8"></span><span id="page-53-7"></span>**Figure 8.4: [Deadline Supervision](#page-6-2)**

As [LogicalSupervision](#page-53-3) represents a graph, so it is possible to configure the initial

<span id="page-53-6"></span>A [CheckpointTransition](#page-53-6) has its [Source](#page-53-7) and [Target](#page-53-8) [Checkpoint](#page-52-3). One [Checkpoint](#page-52-3) can have multiple Transitions - this way it is possible to configure merges

54 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

<span id="page-53-3"></span>[LogicalSupervision](#page-53-3) is a collection of [CheckpointTransition](#page-53-6)s.

and/or the final [Checkpoint](#page-52-3)s by referring to those [Checkpoint](#page-52-3)s.

and forks in the graph (e.g. from A you can go to B or to C).

**Figure 8.5: [Logical Supervision](#page-6-3)**

<span id="page-54-2"></span>A [GlobalSupervision](#page-54-2) is an overall state of a software subsystem. There can one

<span id="page-54-5"></span>1. [SupervisionCycle](#page-54-5): at which cycle the [GlobalSupervision](#page-54-2) and its contained [LocalSupervision](#page-54-1)s are executed (i.e. at which cycle the new state is

<span id="page-54-4"></span>2. [ExpiredSupervisionCyclesTolerance](#page-54-4): maximum acceptable amount [Su](#page-54-5)[pervisionCycle](#page-54-5)s in the global state GLOBAL\_STATUS\_EXPIRED before it is con-

<span id="page-54-1"></span>[LocalSupervision](#page-54-1) represents the state of a a group of [AliveSupervision](#page-52-2)s, which have the same [SupervisionCycle](#page-54-5) as their parent [GlobalSupervision](#page-54-2)s.

<span id="page-54-3"></span>1. [FailedSupervisionCyclesTolerance](#page-54-3): maximum acceptable amount [Su](#page-54-5)[pervisionCycle](#page-54-5)s in the local state LOCAL\_STATUS\_FAILED before it is consid-

Note that the option [FailedSupervisionCyclesTolerance](#page-54-3) is used only for

There is no fixed relation between [SupervisedEntity](#page-51-2) on one side and [LocalSu-](#page-54-1)

55 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

[pervision](#page-54-1) or [GlobalSupervision](#page-54-2) on another side - it is fully configurable.

or a few [GlobalSupervision](#page-54-2)s per [Machine](#page-48-6). It has the following options:

[GlobalSupervision](#page-54-2) is a "worst-of" of all contained [LocalSupervision](#page-54-1)s.

<span id="page-54-0"></span>**8.3.4 Global Supervision**

determined)

It has the following option:

[AliveSupervision](#page-52-2).

sidered GLOBAL\_STATUS\_STOPPED.

ered LOCAL\_STATUS\_EXPIRED.

**Figure 8.6: [Global Supervision Status](#page-6-10)**

56 of 56 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring