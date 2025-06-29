**Document Title** Specification of Health

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

**Document Identification No** 850

Monitoring

**Document Change History**

1 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

ASWS

API chapter

supervisions

SupervisedEntity

Final to published

• Add Application Interfaces for SystemHealthMonitoring

• Add SystemHealthMonitoring • Remove spec item numbers from

• Clarifications in specification of

• Deleted parameter "'number of

• Removed SWS\_HM\_00071 • Changed Document Status from

instances"' from HealthChannel and

• Add Mode Dependent Configuration

• Change document type from SWS to

• Remove arbitration rules and actions • Remove HealthChannel supervision

• Updated acronyms table

requirements

trace items

status

2 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

SWS\_HM\_00461

• Added chapter with not applicable

• Updated traceability to requirements

• Added API for retrieving supervision

• Moved figures out of requirement

• Clarified error recovery actions • Modified parameter configuration

• Several editorial changes

• Initial release as "draft"

• Added SWS\_HM\_00460 and

of RS Health Monitoring

2019-03-29 1.5.1

2018-10-29 1.5.0

2018-03-29 1.4.0

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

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

[6 Functional specification](#page-10-0) 11

[6.1 Functional Overview](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [6.1.1 Functional Interfaces](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . 11

[6.1.2 Basic concepts -](#page-12-0) Supervised Entitys, Checkpoints,

[6.1.3 Execution of Supervision Functions](#page-13-0) . . . . . . . . . . . . . . 14 6.1.3.1 [Alive Supervision](#page-13-1) . . . . . . . . . . . . . . . . . 14 6.1.3.2 [Deadline Supervision](#page-13-2) . . . . . . . . . . . . . . 14 6.1.3.3 [Logical Supervision](#page-13-3) . . . . . . . . . . . . . . . 14

[6.1.4 Determination of Supervision Status](#page-14-0) . . . . . . . . . . . . . . 15 [6.1.4.1 Rule Pocessing](#page-14-1) . . . . . . . . . . . . . . . . . . . . . 15 [6.1.4.2 Watchdog Control](#page-14-2) . . . . . . . . . . . . . . . . . . . 15 [6.1.4.3 Error Handling](#page-14-3) . . . . . . . . . . . . . . . . . . . . . 15 [6.1.5 Functional Decomposition](#page-14-4) . . . . . . . . . . . . . . . . . . . . 15

[Results](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 6.2.1 [Alive Supervision](#page-16-1) . . . . . . . . . . . . . . . . . . . . . 17 6.2.1.1 [Alive Supervision](#page-17-0) Configuration . . . . . . . . . 18 6.2.1.2 [Alive Supervision](#page-19-0) Algorithm . . . . . . . . . . . 20 6.2.2 [Deadline Supervision](#page-20-0) . . . . . . . . . . . . . . . . . . . 21 6.2.2.1 [Deadline Supervision](#page-20-1) Configuration . . . . . . 21 6.2.2.2 [Deadline Supervision](#page-23-0) Algorithm . . . . . . . . 24 6.2.3 [Logical Supervision](#page-23-1) . . . . . . . . . . . . . . . . . . . . 24 6.2.3.1 [Logical Supervision](#page-24-0) Configuration . . . . . . . 25 6.2.3.2 [Logical Supervision](#page-27-0) Algorithm . . . . . . . . . 28

[6.3 Determination of Supervision Status](#page-28-0) . . . . . . . . . . . . . . . . . . . 29 6.3.1 Determination of [Local Supervision Status](#page-28-1) . . . . . . 29 6.3.2 Determination of [Global Supervision Status](#page-29-0) . . . . . 30

[6.4 System Health Monitoring](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [6.4.1 System Health Monitoring Architecture](#page-29-2) . . . . . . . . . . . . 30 [6.4.2 Concept of Health Indicator](#page-31-0) . . . . . . . . . . . . . . . . . . . 32

4 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

[6.2 Execution of Supervision Functions and Determination of Supervision](#page-16-0)

Graphs, [Supervision Mode](#page-12-0) . . . . . . . . . . . . . . . . . 13

[4.1 Limitations and conditions of use](#page-8-1) . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . 9

[1.1 Input documents and related standards and norms](#page-5-1) . . . . . . . . . . . 6

**Table of Contents**

[6.4.3 Application interfaces](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . 33 [6.4.4 Usage of HealthIndicators](#page-32-1) . . . . . . . . . . . . . . . . . . . . 33

[7 Health Monitoring API specification](#page-33-0) 34

[8 Configuration Parameters](#page-34-4) 35

[8.1 Overall configuration](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.2 Mode-independent settings](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . 38 8.2.1 [Supervised Entity](#page-37-1) . . . . . . . . . . . . . . . . . . . . . 38

[8.3 Mode-dependent settings](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . 39 8.3.1 [Alive Supervision](#page-38-1) . . . . . . . . . . . . . . . . . . . . . 39 8.3.2 [Deadline Supervision](#page-39-0) . . . . . . . . . . . . . . . . . . . 40 8.3.3 [Logical Supervision](#page-39-1) . . . . . . . . . . . . . . . . . . . . 40 [8.3.4 Global Supervision](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . 41

[9 Service Interfaces](#page-41-0) 42

5 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

[9.1 Type definitions](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [9.2 Provided Service Interfaces](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . 44 [9.2.1 HealthIndicator](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [9.2.2 HealthInfo](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45

[7.1 Provided API](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.1.1 Reporting](#page-33-2) Checkpoints . . . . . . . . . . . . . . . . . . . . 34 [7.1.2 Reporting health status](#page-33-3) . . . . . . . . . . . . . . . . . . . . . 34 [7.1.3 Forwarding information between health monitoring components](#page-33-4) 34 [7.1.4 Init / DeInit](#page-33-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.1.5 Retrieving Supervision Status from application](#page-34-0) . . . . . . . . 35 [7.2 Assumed API](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.2.1 Triggering error handling](#page-34-2) . . . . . . . . . . . . . . . . . . . . 35 [7.2.2 Controlling watchdog](#page-34-3) . . . . . . . . . . . . . . . . . . . . . . 35

<span id="page-5-0"></span>**1 Introduction and functional overview**

Health monitoring has the following error detection functions:

Health Monitoring.

quency

well.

[Checkpoints](#page-6-1)

relevant requirements from this standard.

several platforms are provided in this document.

<span id="page-5-2"></span>**2 Acronyms and abbreviations**

that are not included in the AUTOSAR Glossary [\[3\]](#page-7-4).

**Abbreviation / Acronym: Description:**

<span id="page-5-1"></span>**1.1 Input documents and related standards and norms**

This document specifies the functionality on the [Health Monitoring](#page-6-0) and System

[Health Monitoring](#page-6-0) is required by [\[1,](#page-7-1) ISO 26262] (under the terms control flow monitoring, external monitoring facility, watchdog, logical monitoring, temporal monitoring, program sequence monitoring) and this specification is supposed to address all

1. [Alive Supervision](#page-5-3) - checking if [Checkpoints](#page-6-1) happens with a correct fre-

2. [Deadline Supervision](#page-6-2) - checking the delta time between two [Checkpoints](#page-6-1)

3. [Logical Supervision](#page-6-3) - checking for correct sequence of execution of

The [Health Monitoring](#page-6-0) is supposed to be implemented by AUTOSAR classic platform and AUTOSAR adaptive platform. It may be implemented by other platforms as

The [Health Monitoring](#page-6-0) requirements are specified in [\[2,](#page-7-2) RS HealthMonitoring].

The System Health Monitoring introduces platform agnostic health monitoring. It aims to abstract the health monitoring on a system level by sharing of health information between different Adaptive, Classic or non-AUTOSAR platforms. The health information shall be shared between different platforms using a standardized format of [Health](#page-7-3) [Indicators](#page-7-3). The abstract interfaces for exchanging the health information across

The glossary below includes acronyms and abbreviations relevant to Health Monitoring

<span id="page-5-4"></span>Alive Indication An indication of a Supervised Entity to signal its aliveness

<span id="page-5-3"></span>Alive Supervision Kind of supervision that checks if a Supervised Entity executed in a correct frequency.

6 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

by calling a checkpoint used for Alive Supervision.

<span id="page-6-1"></span>Checkpoint A point in the control flow of a Supervised Entity where the activity

<span id="page-6-2"></span>Deadline Supervision Kind of supervision that checks if the execution time between two

<span id="page-6-8"></span>Final Checkpoint The ending Checkpoint of a Graph. There can be zero or more Final Checkpoints for each Graph.

<span id="page-6-10"></span>Global Supervision Status Status that summarizes the Local Supervision Status of all Su-

<span id="page-6-6"></span>Graph A set of Checkpoints connected through Transitions, where at

<span id="page-6-12"></span>Health Channel Channel providing information about the health status of a

<span id="page-6-9"></span>Health Channel Supervision Kind of supervision that checks if the health indicators registered

<span id="page-6-0"></span>Health Monitoring Supervision of the software behaviour for correct timing and se-

<span id="page-6-5"></span>Health Status A set of states that are relevant to the supervised software (e.g.

Health Status Supervision Check if the health indicators registered by the supervised software are within the tolerances/limits.

<span id="page-6-7"></span>Initial Checkpoint The starting Checkpoint of a Graph. There can be one or more Initial Checkpoints for each Graph.

<span id="page-6-3"></span>Logical Supervision Kind of online supervision of software that checks if the soft-

<span id="page-6-4"></span>Local Supervision Status Status that represents the current result of Alive Supervision,

7 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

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

<span id="page-6-11"></span>Machine see [\[3\]](#page-7-4) AUTOSAR Glossary

vised Entity.

Platform Health Management [Health Monitoring](#page-6-0) for the Adaptive Platform

toring algorithm).

in the supervision. A Supervised Entity denotes a collection of Checkpoints within the corresponding software component type. A software component type can include zero, one or more Supervised Entities. A Supervised Entity may be instantiated multiple times, in which case each instance is independently supervised.

of a Function Group (in case of Adaptive Platform). Modes are mutually exclusive. A mode can be e.g. Startup, Shutdown, Low

a (Sub)-system. It provides Health Indicators that can be used for system wide error handling across several Classic, Adaptive

<span id="page-7-5"></span>Supervised Entity A whole or part of a software component type which is included

<span id="page-7-7"></span>Supervision Mode An overall state of a microcontroller or virtual machine or state

<span id="page-7-3"></span>Health Indicator Health Indicator provides an evaluation metric of current system

<span id="page-7-6"></span>System Health Monitor(SHM) System Health Monitor is responsible for monitoring the health of

and any third party platforms.

<span id="page-7-8"></span>Local Health Monitor Local Health Monitor gathers health information of the platform on which it is deployed.

<span id="page-7-9"></span>Health Indicator Interface Health Indicator Interface is an interface used for communication

Performance The Performance rates the performance with respect to malfunc-

Reliability Reliability evaluates how much to trust the system due to uncer-

**Table 2.1: Acronyms**

8 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

tioning behavior.

performance with regard to safety requirements.

of Health Indicators using a standardized service field.

power.

SOTIF Safety Of The Intended Functionality [\[4\]](#page-8-4).

tainties.

<span id="page-7-1"></span>[1] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

SE Supervised Entity.

<span id="page-7-0"></span>**3 Related documentation**

<span id="page-7-2"></span>[2] Requirements on Health Monitoring AUTOSAR\_RS\_HealthMonitoring

**References**

<span id="page-7-4"></span>[3] Glossary

<http://www.iso.org>

AUTOSAR\_TR\_Glossary

<span id="page-8-7"></span>[5] Explanation of System Health Monitoring AUTOSAR\_EXP\_SystemHealthMonitoring

AUTOSAR\_SWS\_WatchdogManager

<span id="page-8-9"></span>[7] Specification of Platform Health Management AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-8-0"></span>**4 Constraints and assumptions**

<span id="page-8-1"></span>**4.1 Limitations and conditions of use**

as a part of AUTOSAR.

<span id="page-8-2"></span>**4.2 Applicability to car domains**

<span id="page-8-3"></span>**5 Requirements Tracing**

**Requirement Description Satisfied by**

an Alive Supervision

configurable tolerances for detected errors and configurable

delays of error reactions.

9 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

<span id="page-8-5"></span>**[RS\_HM\_09125]** Health Monitoring shall provide

<span id="page-8-6"></span>**[RS\_HM\_09163]** Health Monitoring shall provide

point/ both).

No restrictions.

<span id="page-8-8"></span>[6] Specification of Watchdog Manager

<http://www.iso.org>

<span id="page-8-4"></span>[4] ISO/PAS 21448:2019 – Road vehicles – Safety of the intended functionality

• The logic for determination of [Health Indicator](#page-7-3) values is not standardized

• [Deadline Supervision](#page-6-2) across [Supervised Entitys](#page-7-5) is not completely specified. It is not specified to which [Local Supervision Status](#page-6-4) ([Local](#page-6-4) [Supervision Status](#page-6-4) corresponds to a [Supervised Entity](#page-7-5)) shall its result contribute to (either to one corresponding to Source Checkpoint/Target Check-

> [\[ASWS\\_HM\\_00074\]](#page-19-1) [\[ASWS\\_HM\\_00083\]](#page-20-2) [\[ASWS\\_HM\\_00098\]](#page-19-2)

> [\[ASWS\\_HM\\_00075\]](#page-19-3) [\[ASWS\\_HM\\_00079\]](#page-20-3)

[\[ASWS\\_HM\\_00252\]](#page-27-1) [\[ASWS\\_HM\\_00271\]](#page-27-2) [\[ASWS\\_HM\\_00273\]](#page-28-2) [\[ASWS\\_HM\\_00295\]](#page-27-3) [\[ASWS\\_HM\\_00296\]](#page-27-4) [\[ASWS\\_HM\\_00297\]](#page-28-3) [\[ASWS\\_HM\\_00331\]](#page-28-4)

[\[ASWS\\_HM\\_00228\]](#page-23-2) [\[ASWS\\_HM\\_00229\]](#page-23-3) [\[ASWS\\_HM\\_00294\]](#page-23-4) [\[ASWS\\_HM\\_00299\]](#page-23-5) [\[ASWS\\_HM\\_00354\]](#page-23-6)

[\[ASWS\\_HM\\_00460\]](#page-12-1)

[\[ASWS\\_HM\\_00461\]](#page-12-2)

[\[ASWS\\_HM\\_00074\]](#page-19-1) [\[ASWS\\_HM\\_00083\]](#page-20-2) [\[ASWS\\_HM\\_00098\]](#page-19-2) [\[ASWS\\_HM\\_00228\]](#page-23-2) [\[ASWS\\_HM\\_00229\]](#page-23-3) [\[ASWS\\_HM\\_00252\]](#page-27-1) [\[ASWS\\_HM\\_00271\]](#page-27-2) [\[ASWS\\_HM\\_00273\]](#page-28-2) [\[ASWS\\_HM\\_00294\]](#page-23-4) [\[ASWS\\_HM\\_00295\]](#page-27-3) [\[ASWS\\_HM\\_00296\]](#page-27-4) [\[ASWS\\_HM\\_00297\]](#page-28-3) [\[ASWS\\_HM\\_00299\]](#page-23-5) [\[ASWS\\_HM\\_00331\]](#page-28-4) [\[ASWS\\_HM\\_00354\]](#page-23-6) [\[ASWS\\_HM\\_00460\]](#page-12-1) [\[ASWS\\_HM\\_00461\]](#page-12-2)

[\[ASWS\\_HM\\_00510\]](#page-43-2)

[\[ASWS\\_HM\\_00501\]](#page-30-0) [\[ASWS\\_HM\\_00513\]](#page-44-1)

[\[ASWS\\_HM\\_00503\]](#page-30-1)

**Requirement Description Satisfied by**

a Logical Supervision

a Deadline Supervision

the supervision within and across Supervised Entities.

the supervision of concurrent and parallel Supervised Entities.

building safety-related systems.

transmit Health Indicators as standardized service events

health information from local

and local health monitors shall

10 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

health monitors

be E2E protected

<span id="page-9-4"></span>**[RS\_HM\_09222]** Health Monitoring shall provide

<span id="page-9-3"></span>**[RS\_HM\_09235]** Health Monitoring shall provide

<span id="page-9-0"></span>**[RS\_HM\_09242]** Health Monitoring shall support

<span id="page-9-2"></span>**[RS\_HM\_09243]** Health Monitoring shall support

<span id="page-9-1"></span>**[RS\_HM\_09249]** Health Monitoring shall support

<span id="page-9-7"></span>**[RS\_HM\_09300]** System Health Monitor shall

<span id="page-9-5"></span>**[RS\_HM\_09301]** SHM shall receive relevant

<span id="page-9-6"></span>**[RS\_HM\_09302]** Communication between SHM

[\[ASWS\\_HM\\_00502\]](#page-30-2) [\[ASWS\\_HM\\_00503\]](#page-30-1) [\[ASWS\\_HM\\_00504\]](#page-31-1) [\[ASWS\\_HM\\_00505\]](#page-31-2) [\[ASWS\\_HM\\_00506\]](#page-32-2) [\[ASWS\\_HM\\_00509\]](#page-30-3) [\[ASWS\\_HM\\_00510\]](#page-43-2) [\[ASWS\\_HM\\_00511\]](#page-41-2) [\[ASWS\\_HM\\_00512\]](#page-44-2) [\[ASWS\\_HM\\_00513\]](#page-44-1) [\[ASWS\\_HM\\_00514\]](#page-44-3) [\[ASWS\\_HM\\_00515\]](#page-41-3) [\[ASWS\\_HM\\_00516\]](#page-41-4) [\[ASWS\\_HM\\_00517\]](#page-41-5) [\[ASWS\\_HM\\_00518\]](#page-42-0) [\[ASWS\\_HM\\_00519\]](#page-42-1) [\[ASWS\\_HM\\_00520\]](#page-42-2) [\[ASWS\\_HM\\_00521\]](#page-42-3) [\[ASWS\\_HM\\_00522\]](#page-43-3) [\[ASWS\\_HM\\_00523\]](#page-43-4)

[\[ASWS\\_HM\\_00501\]](#page-30-0) [\[ASWS\\_HM\\_00504\]](#page-31-1)

[\[ASWS\\_HM\\_00504\]](#page-31-1) [\[ASWS\\_HM\\_00505\]](#page-31-2)

[\[ASWS\\_HM\\_00506\]](#page-32-2)

[\[ASWS\\_HM\\_00502\]](#page-30-2) [\[ASWS\\_HM\\_00509\]](#page-30-3)

[\[ASWS\\_HM\\_00509\]](#page-30-3)

**Requirement Description Satisfied by**

<span id="page-10-3"></span>**[RS\_HM\_09304]** SHM shall determine Health

<span id="page-10-8"></span>**[RS\_HM\_09308]** Communication between SHM

<span id="page-10-5"></span>**[RS\_HM\_09309]** Cyclic communication between

checks

aliveness checks

does not define any requirements nor details on the functionality.

<span id="page-10-6"></span>**[RS\_HM\_09310]** Cyclic communication between

<span id="page-10-7"></span>**[RS\_HM\_09305]** SHM should support

<span id="page-10-0"></span>**6 Functional specification**

<span id="page-10-1"></span>**6.1 Functional Overview**

<span id="page-10-2"></span>**6.1.1 Functional Interfaces**

Indicators.

redundancy concepts

instances shall be E2E protected

SHM and local health monitors shall be used for aliveness

SHM instances shall be used for

This section presents black-box functional overview of the [Health Monitoring](#page-6-0). It

The [Health Monitoring](#page-6-0) supervises the execution of a configurable number of [Su](#page-7-5)[pervised Entitys](#page-7-5) and it also supervises their [Health Status](#page-6-5). When it detects a violation of the configured temporal and/or logical constraints on program execution or a violation of the configured health constraints, it triggers the appropriate error han-

11 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

<span id="page-10-4"></span>**[RS\_HM\_09303]** SHM shall be platform agnostic [\[ASWS\\_HM\\_00501\]](#page-30-0)

dlers. [Health Monitoring](#page-6-0) controls also the Watchdogs correspondingly, see Figure

<span id="page-11-0"></span>**Figure 6.1: Scope of [Health Monitoring](#page-6-0)**

The [Health Monitoring](#page-6-0) function can be split as a daisy chain. Each [Health Mon](#page-6-0)[itoring](#page-6-0) instance has the same interface to [Supervised Entitys](#page-7-5), Error handling and Watchdog. In addition, the interface between the instances of [Health Moni](#page-6-0)[toring](#page-6-0) is standardized as well - it carries the results of [Health Monitoring](#page-6-0) as well as "raw data" (Checkpoint IDs, Health Status together with necessary context information). Each instance adds some context-specific data to [Checkpoints](#page-6-1) (e.g.

In the example below (Figure [6.2\)](#page-11-1), there are three instances of [Health Monitoring](#page-6-0),

<span id="page-11-1"></span>**Figure 6.2: Scope of [Health Monitoring](#page-6-0) Daisy Chain example**

• The first instance is typically the same process/executable/application as the

12 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

The data exchanged between [Health Monitoring](#page-6-0) instances is configurable.

These are known use cases for [Health Monitoring](#page-6-0) instances:

[6.1.](#page-11-0)

process/task id).

each having different usage scenarios.

[Supervised Entity](#page-7-5).

• Further instance(s) can be realized as services/daemons on the microcontroller

A [SystemHealthMonitor](#page-7-6) is responsible for combining health information of different platforms and calculate [Health Indicator](#page-7-3)s on different abstraction levels. These [Health Indicator](#page-7-3)s can then be used within the platform for stabilizing the system or enhancing services with some kind of Health of Service. The [SystemHealthMon](#page-7-6)[itor](#page-7-6) is defined as a platform agnostic component which could be deployed anywhere

<span id="page-12-0"></span>**6.1.2 Basic concepts - [Supervised Entitys](#page-7-5), [Checkpoints](#page-6-1), [Graphs](#page-6-6), [Super-](#page-7-7)**

The [Health Monitoring](#page-6-0) supervises the execution of software. The logical units of supervision are [Checkpoints](#page-6-1) that belong to [Supervised Entitys](#page-7-5). There is no fixed relationship between [Supervised Entitys](#page-7-5) and the architectural building blocks software, but typically a [Supervised Entity](#page-7-5) may represent one software

The [Checkpoints](#page-6-1) and Transitions between the [Checkpoints](#page-6-1) form a Graph. The [Checkpoints](#page-6-1) of a graph can belong to the same [Supervised Entity](#page-7-5) or to different

<span id="page-12-1"></span>**[ASWS\_HM\_00460]** dThe [Health Monitoring](#page-6-0) shall supervise graphs with checkpoints belonging to the same or different [Supervised Entitys](#page-7-5).c*[\(RS\\_HM\\_09242,](#page-9-0)*

<span id="page-12-2"></span>**[ASWS\_HM\_00461]** dThe [Health Monitoring](#page-6-0) shall simultaneously supervise graphs of [Supervised Entitys](#page-7-5) preempeted by other [Supervised Entitys](#page-7-5).c

A [Graph](#page-6-6) may have one or more initial [Checkpoints](#page-6-1) and one or more final [Check](#page-6-1)[points](#page-6-1). Any sequence of starting with any [Initial Checkpoint](#page-6-7) and finishing with any [Final Checkpoint](#page-6-8) is correct (assuming that the checkpoints belong to the same

At runtime, [Health Monitoring](#page-6-0) verifies if the configured Graphs are executed. This is called [Logical Supervision](#page-6-3). [Health Monitoring](#page-6-0) verifies also the timing of [Checkpoints](#page-6-1) and Transitions. The mechanism for periodic [Checkpoints](#page-6-1) is called [Alive Supervision](#page-5-3) and for aperiodic [Checkpoints](#page-6-1) it is called [Deadline Su-](#page-6-2)

The granularity of [Checkpoints](#page-6-1) is not fixed by the [Health Monitoring](#page-6-0). Few coarse-grained [Checkpoints](#page-6-1) limit the detection abilities of the [Health Monitor](#page-6-0)[ing](#page-6-0). For example, for an application with only one [Checkpoint](#page-6-1) the [Health Moni](#page-6-0)[toring](#page-6-0) is only capable of detecting that this application (or one part of this application) is cyclically running and check the timing constraints. In contrast, if that application has [Checkpoints](#page-6-1) at each block and branch, the [Health Monitoring](#page-6-0) may also detect

13 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

[Graph](#page-6-6)). After the final [Checkpoint](#page-6-1), any initial [Checkpoint](#page-6-1) can be reported.

• Further or final instance can be realized on a remote machine.

in the system.

component.

*[RS\\_HM\\_09249\)](#page-9-1)*

[pervision](#page-6-2).

**[vision Mode](#page-7-7)**

[Supervised Entitys](#page-7-5).

*[\(RS\\_HM\\_09243,](#page-9-2) [RS\\_HM\\_09249\)](#page-9-1)*

failures in the control flow of that application. Fine granularity of [Checkpoints](#page-6-1) causes

[Health Monitoring](#page-6-0) allows the definition of different [Supervision Mode](#page-7-7)s. Different behavior of supervision functions can be configured for each [Supervision Mode](#page-7-7).

[Health Monitoring](#page-6-0) offers [Alive Supervision](#page-5-3), [Deadline Supervision](#page-6-2), [Logical Supervision](#page-6-3) and [Health Channel Supervision](#page-6-9). All supervision

Periodic [Supervised Entitys](#page-7-5) have constraints on the number of times they are executed within a given time span. By means of [Alive Supervision](#page-5-3), The [Health](#page-6-0) [Monitoring](#page-6-0) checks periodically if the [Checkpoints](#page-6-1) of a [Supervised Entity](#page-7-5) have been reached within the given limits. This means that [Health Monitoring](#page-6-0)

Non-cyclic [Supervised Entitys](#page-7-5) have individual constraints on the timing between two [Checkpoints](#page-6-1). By means of [Deadline Supervision](#page-6-2), [Health Monitoring](#page-6-0) checks the time span of transitions between two Checkpoints (one Source Checkpoint and one Target Checkpoint) of a Supervised Entity (for detection of early arrivals and delays), and elapsed time after the Source Checkpoints (for detection of timeouts). This means that [Health Monitoring](#page-6-0) checks if some steps in a [Supervised Entity](#page-7-5)

[Logical Supervision](#page-6-3) is a fundamental technique for checking the correct execution of embedded system software. Please refer to the safety standards (IEC 61508 or ISO26262) when [Logical Supervision](#page-6-3) is required. [Logical Supervision](#page-6-3) focuses on control flow errors, which cause a divergence from the valid (i.e. coded/ compiled) program sequence during the error-free execution of the application. An incorrect control flow occurs if one or more program instructions are processed either in the incorrect sequence or are not even processed at all. Control flow errors can lead

14 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

checks if a [Supervised Entity](#page-7-5) is run not too frequently or not too rarely.

take a time that is within the configured minimum and maximum limits.

to data corruption, microcontroller resets, or fail-silence violations.

a complex and large configuration of the [Health Monitoring](#page-6-0).

<span id="page-13-0"></span>**6.1.3 Execution of Supervision Functions**

functions can be invoked independently.

<span id="page-13-1"></span>**6.1.3.1 [Alive Supervision](#page-5-3)**

<span id="page-13-2"></span>**6.1.3.2 [Deadline Supervision](#page-6-2)**

<span id="page-13-3"></span>**6.1.3.3 [Logical Supervision](#page-6-3)**

For the control flow graph this implies that every time the [Supervised Entity](#page-7-5) reports a new [Checkpoint](#page-6-1), it must be verified that there is a Transition configured be-

Based on the results of the Alive, Deadline and Logical supervision functions, the [Local Supervision Status](#page-6-4) of [Supervised Entitys](#page-7-5) and a [Global Super-](#page-6-10)

The [Local Supervision Status](#page-6-4) is calculated for each [Supervised Entity](#page-7-5) and a [Global Supervision Status](#page-6-10) is calculated based on the [Local Super-](#page-6-4)

Based on the results of supervision functions, [Health Monitoring](#page-6-0) determines the

[Health Monitoring](#page-6-0) controls the hardware watchdog. When the [Supervised En](#page-7-5)[titys](#page-7-5) are not correctly evaluated due to a programming error or memory failure in the watchdog protocol itself, it may still happen that the watchdog protocol erroneously sets the triggering condition and no watchdog reset will be caused. Therefore, it may be needed to use [Supervised Entitys](#page-7-5) and [Checkpoints](#page-6-1) (or some other internal supervision mechanism) within watchdog protocol itself, while avoiding recursion in

Depending on the [Local Supervision Status](#page-6-4) of each [Supervised Entity](#page-7-5) and on the [Global Supervision Status](#page-6-10), the [Health Monitoring](#page-6-0) initiates mechanisms to recover from supervision failures. These range from notifying a central

15 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

[vision Status](#page-6-10) is calculated. Each status is determined by a state machine.

tween the previous [Checkpoint](#page-6-1) and the reported one.

<span id="page-14-0"></span>**6.1.4 Determination of Supervision Status**

[vision Status](#page-6-4) of all [Supervised Entitys](#page-7-5).

<span id="page-14-1"></span>**6.1.4.1 Rule Pocessing**

corresponding reaction.

watchdog protocol.

<span id="page-14-3"></span>**6.1.4.3 Error Handling**

error handler to a global reset of the ECU.

The [Health Monitoring](#page-6-0) has the following logical steps:

1. Execution of all Supervision Functions - see [6.2](#page-16-0)

<span id="page-14-4"></span>**6.1.5 Functional Decomposition**

<span id="page-14-2"></span>**6.1.4.2 Watchdog Control**

2. Determination of Supervision Status - see [6.3](#page-28-0)

vision mode in [6.1.2](#page-12-0) and [\[2\]](#page-7-2)).

The behavior of [Health Monitoring](#page-6-0) is mode-dependent (see description of super-

<span id="page-15-0"></span>**Figure 6.3: Main functions of [Health Monitoring](#page-6-0)**

The Alive, Deadline and Logical supervision mechanisms supervise each [Super](#page-7-5)[vised Entity](#page-7-5). A [Supervised Entity](#page-7-5) may have between one and three mechanisms enabled. Based on the results from each of enabled mechanisms, the status of

When the status of each [Supervised Entity](#page-7-5) is determined, then based on each [Local Supervision Status](#page-6-4), the status of all [Supervised Entitys](#page-7-5) is deter-

Based on the results of Supervisions Functions (correct/incorrect), the Local Status of each [Supervised Entity](#page-7-5) is determined by means of the [Local Supervision](#page-6-4)

Based on [Local Supervision Status](#page-6-4) of each [Supervised Entity](#page-7-5), the [Global Supervision Status](#page-6-10) is determined by means of [Global Supervision](#page-6-10)

16 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

the [Supervised Entity](#page-7-5) (called Local Status) is computed.

mined (called [Global Supervision Status](#page-6-10)).

[Status](#page-6-4) state machine.

[Status](#page-6-10) state machine.

Based on the [Global Supervision Status](#page-6-10), the error handling and watchdog han-

<span id="page-16-0"></span>**6.2 Execution of Supervision Functions and Determination of Su-**

[Supervised Entitys](#page-7-5) are the units of supervision for the [Health Monitoring](#page-6-0). Each [Supervised Entitys](#page-7-5) ([SupervisedEntity](#page-37-2)) can be supervised by a different

Each of three Supervision Functions results with a list of Results of Supervision Function for each [Supervised Entity](#page-7-5) ([SupervisedEntity](#page-37-2)) (highlighted in Blue on

At [Health Monitoring](#page-6-0) initialization, all the Results are set to correct. This means that for every [Supervised Entity](#page-7-5) ([SupervisedEntity](#page-37-2)) there are three partial results (one from [Alive Supervision](#page-5-3), one from [Deadline Supervision](#page-6-2) and one

In a given mode, each [Supervised Entity](#page-7-5) ([SupervisedEntity](#page-37-2)) may have zero, one or more [Alive Supervisions](#page-5-3) ([AliveSupervision](#page-38-2)), each having one correc-

In a given mode, each [Supervised Entity](#page-7-5) ([SupervisedEntity](#page-37-2)) may have zero, one or more [Deadline Supervision](#page-6-2)s ([DeadlineSupervision](#page-39-2)), each having

In a given mode, each [Supervised Entity](#page-7-5) ([SupervisedEntity](#page-37-2)) may have zero, one or more [Logical Supervision](#page-6-3)s ([LogicalSupervision](#page-39-3)) (i.e. graphs) con-

In case there are zero active supervisions in a given mode, then Health Monitoring

The [Alive Supervision](#page-5-3) ([AliveSupervision](#page-38-2)) offers a mechanism to periodically check the execution reliability of one or several [Supervised Entitys](#page-7-5). This mechanism supports a check of cyclic timing constraints of independent [Supervised En-](#page-7-5)

17 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

sees no EXPIRED local stati, so the watchdog trigger condition can be invoked.

The following three supervision functions are executed at this stage:

Figure [6.3\)](#page-15-0), where each Result is either correct or incorrect.

dling take place.

**pervision Results**

supervision function or a combination of them.

• [Alive Supervision](#page-5-3) (see [6.2.1\)](#page-16-1)

• [Deadline Supervision](#page-6-2) (see [6.2.2\)](#page-20-0)

• [Logical Supervision](#page-6-3) (see [6.2.3\)](#page-23-1)

figured, each having one correct/incorrect result.

from [Logical Supervision](#page-6-3)).

one correct/incorrect result.

<span id="page-16-1"></span>**6.2.1 [Alive Supervision](#page-5-3)**

[titys](#page-7-5).

t/incorrect result.

<span id="page-17-0"></span>**6.2.1.1 [Alive Supervision](#page-5-3) Configuration**

[6.4\)](#page-17-1)

**vision Mode**

[6.5\)](#page-18-0)

To provide [Alive Supervision](#page-5-3) ([AliveSupervision](#page-38-2)), the [Checkpoint](#page-6-1)s and their timing constraints need to be configured. The simplest configuration for [AliveSupervision](#page-38-2) is one [Checkpoint](#page-6-1) without any Transitions, as shown in Figure

<span id="page-17-1"></span>**Figure 6.4: Simplest [Alive Supervision](#page-5-3) [Checkpoint](#page-6-1) Configuration for a given Super-**

Moreover, it is also possible to have more than one [Checkpoint](#page-6-1) as shown in Figure

18 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

<span id="page-18-0"></span>**Figure 6.5: Multiple [Checkpoints](#page-6-1) for [Alive Supervision](#page-5-3) in one [SupervisedEntity](#page-37-2)**

Each [Checkpoint](#page-6-1) can have its own set of [AliveSupervision](#page-38-2) Parameters. Transitions are not used by [AliveSupervision](#page-38-2). Although each [Checkpoint](#page-6-1) has its own

19 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

**for a given Supervision Mode**

parameters, it is the [SupervisedEntity](#page-37-2) for which status is determined based on the

The parameters of the [AliveSupervision](#page-38-2) depend on the [Supervision Mode](#page-7-7) and are defined per [Checkpoint](#page-6-1) (and not globally for the whole [SupervisedEntity](#page-37-2)).

None, some, or all of the[Checkpoint](#page-6-1)s of a [SupervisedEntity](#page-37-2) can be configured for [AliveSupervision](#page-38-2) in a given Mode. Moreover, in each Mode the [AliveSuper-](#page-38-2)

The [ExpectedAliveIndications](#page-38-3) (EAI) specifies the amount of expected alive indications from a given [Checkpoint](#page-6-1), within a fixed period of supervision cycles. The

An acceptable negative variation ([MinMargin](#page-38-5)) and acceptable positive variation ([Max-](#page-38-6)

The [Health Monitoring](#page-6-0) has to support a configurable amount of independent [Su-](#page-7-5)

To send an Alive Indication, a [Supervised Entity](#page-7-5) ([SupervisedEntity](#page-37-2)) invokes the function [ReportCheckpoint](#page-33-6), which results with incrementation of an Alive

The periodic examination of the Counter of each [Checkpoint](#page-6-1) of a [SupervisedEn-](#page-37-2)

The Alive Reference Cycle (see [AliveReferenceCycle](#page-38-4)) is the property of an

<span id="page-19-2"></span>**[ASWS\_HM\_00098]** dThe Health Monitoring shall perform for each [Alive Super](#page-5-3)[vision](#page-5-3) ([AliveSupervision](#page-38-2)) configured in the active Mode, the examination of the Alive Counter of each [Checkpoint](#page-6-1) of the [SupervisedEntity](#page-37-2). The examination shall be done at the period [AliveReferenceCycle](#page-38-4) of the corresponding [Alive Su-](#page-5-3)

<span id="page-19-1"></span>**[ASWS\_HM\_00074]** dThe Health Monitoring shall examine an Alive Counter by checking if it is within the allowed tolerance (Expected - Min Margin; Expected + Max Margin) (see [ExpectedAliveIndications](#page-38-3), [MinMargin](#page-38-5), [MaxMargin](#page-38-6)).c*[\(RS\\_HM\\_09125,](#page-8-5)*

If any [Checkpoint](#page-6-1) of a [SupervisedEntity](#page-37-2) fails the examination, then the result of [Alive Supervision](#page-5-3) at this [AliveReferenceCycle](#page-38-4) for the [SupervisedEntity](#page-37-2)

<span id="page-19-3"></span>**[ASWS\_HM\_00075]** dOn examination of the Alive Counter, if the result of Alive Supervision is determined to be incorrect then, counter for failed alive supervision reference cycles shall be incremented unless it exceeds (is not greater than) configured

20 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

[tity](#page-37-2) by the Health Monitoring happens at every [AliveReferenceCycle](#page-38-4).

[AliveSupervision](#page-38-2) of a [Checkpoint](#page-6-1) in a given [Supervision Mode](#page-7-7).

[pervision](#page-5-3) ([AliveSupervision](#page-38-2)).c*[\(RS\\_HM\\_09125,](#page-8-5) [RS\\_HM\\_09249\)](#page-9-1)*

frequency of [Checkpoint](#page-6-1)s.

[Margin](#page-38-6)) can be configured.

Counter for the [Checkpoint](#page-6-1).

*[RS\\_HM\\_09249\)](#page-9-1)*

[pervised Entitys](#page-7-5).

[vision](#page-38-2) options of [Checkpoint](#page-6-1)s can be different.

period length is defined by [AliveReferenceCycle](#page-38-4).

<span id="page-19-0"></span>**6.2.1.2 [Alive Supervision](#page-5-3) Algorithm**

is set to incorrect. Otherwise, it is set to correct.

Failure Tolerance (see configuration parameter [FailedReferenceCyclesToler-](#page-38-7)

<span id="page-20-3"></span>**[ASWS\_HM\_00079]** dOn examination of the Alive Counter, if the result of Alive Supervision is determined to be correct then, counter for failed alive supervision reference

Health Monitoring only checks the Checkpoints that are configured for the current

<span id="page-20-2"></span>**[ASWS\_HM\_00083]** dThe Health Monitoring shall not perform the examination of the Alive Counter of a [Checkpoint](#page-6-1) if no corresponding [Alive Supervision](#page-5-3) ([AliveSupervision](#page-38-2)) is defined in the current [Supervision Mode](#page-7-7).c*[\(RS\\_HM\\_-](#page-8-5)*

[Deadline Supervision](#page-6-2) ([DeadlineSupervision](#page-39-2)) checks the timing constraints of non-cyclic [Supervised Entitys](#page-7-5). In these [Supervised Entitys](#page-7-5), a certain event happens and a following event happens within a given time span. This time

For every [DeadlineSupervision](#page-39-2), two [Checkpoint](#page-6-1)s connected by a Transition are configured. The Deadline is attached to the Transition from the Source [Checkpoint](#page-6-1) to the Target [Checkpoint](#page-6-1). The simplest [DeadlineSupervision](#page-39-2) configuration con-

21 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

cycles shall be decremented unless it is zero.c*[\(RS\\_HM\\_09163\)](#page-8-6)*

span can have a maximum and minimum deadline (time window).

tains two [Checkpoint](#page-6-1)s and one Transition, as shown in Figure [6.6\)](#page-21-0)

<span id="page-20-1"></span>**6.2.2.1 [Deadline Supervision](#page-6-2) Configuration**

[ance](#page-38-7)).c*[\(RS\\_HM\\_09163\)](#page-8-6)*

[Supervision Mode](#page-7-7).

*[09125,](#page-8-5) [RS\\_HM\\_09249\)](#page-9-1)*

<span id="page-20-0"></span>**6.2.2 [Deadline Supervision](#page-6-2)**

<span id="page-21-0"></span>**Figure 6.6: Simplest [Deadline Supervision](#page-6-2) Configuration for a given Supervision**

More than one Transition can be defined in a [SupervisedEntity](#page-37-2). The Transitions and the [Checkpoint](#page-6-1)s do not have to form a closed graph. Since only the Source and the Target [Checkpoint](#page-6-1)s are considered by this Supervision Function, there can be independent graphs, as shown in Figure [6.7\)](#page-22-0). Moreover, the [Checkpoint](#page-6-1)s can be

22 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

**Mode**

chained.

<span id="page-22-0"></span>**Figure 6.7: Multiple Transitions for [Deadline Supervision](#page-6-2) in one [Supervised En-](#page-7-5)**

The configuration of [DeadlineSupervision](#page-39-2) is similar to the one of [AliveSuper-](#page-38-2)

The parameters of the [Deadline Supervision](#page-6-2) (see [DeadlineSupervision](#page-39-2)) depend on the Supervision Mode ([ModeDependentSettings](#page-38-8)) and are defined for per a set of two [Checkpoint](#page-6-1)s. None, some, or all of the [Checkpoint](#page-6-1)s of a [Super-](#page-37-2)

A [DeadlineSupervision](#page-39-2) is defined as a set of Transitions with time constraints. A Transition is defined as two references to two [Checkpoint](#page-6-1)s, called Source [Check](#page-6-1)[point](#page-6-1) and Target [Checkpoint](#page-6-1) (see [DeadlineSupervision](#page-39-2)). A Transition has min-

23 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

[visedEntity](#page-37-2) can be configured for [DeadlineSupervision](#page-39-2) in a given Mode.

imum and maximum time [MinDeadline](#page-39-4), [MaxDeadline](#page-39-5).

**[tity](#page-7-5) for a given Supervision Mode**

[vision](#page-38-2).

<span id="page-23-0"></span>**6.2.2.2 [Deadline Supervision](#page-6-2) Algorithm**

incorrect.c*[\(RS\\_HM\\_09235,](#page-9-3) [RS\\_HM\\_09249\)](#page-9-1)*

correct.c*[\(RS\\_HM\\_09235,](#page-9-3) [RS\\_HM\\_09249\)](#page-9-1)*

Entity.c*[\(RS\\_HM\\_09235,](#page-9-3) [RS\\_HM\\_09249\)](#page-9-1)*

<span id="page-23-1"></span>**6.2.3 [Logical Supervision](#page-6-3)**

the correct sequence.

point.

*[09249\)](#page-9-1)*

[MaxDeadline](#page-39-5)).

When a Source [Checkpoint](#page-6-1) (i.e. the Source [Checkpoint](#page-6-1) referenced by the [CheckpointTransition](#page-39-6), see [DeadlineSupervision](#page-39-2)) or a Target [Checkpoint](#page-6-1) is reached, a [SupervisedEntity](#page-37-2) invokes the function [ReportCheckpoint](#page-33-6), which will calculate the time expired between the Source Checkpoint and the Target Check-

The calculation is performed either at the occurrence of the Target [Checkpoint](#page-6-1) or at the moment the elapsed time after Source [Checkpoint](#page-6-1) is above the maximum limit [\(](#page-39-5)

<span id="page-23-4"></span>**[ASWS\_HM\_00294]** dIf the time difference between the Target [Checkpoint](#page-6-1) and the Source [Checkpoint](#page-6-1) is not within the minimum and the maximum limits (that is, the time difference is either less than [MinDeadline](#page-39-4) or greater than [MaxDeadline](#page-39-5)), then the result of [DeadlineSupervision](#page-39-2) for this [SupervisedEntity](#page-37-2) shall be defined as incorrect. Otherwise, it shall be defined as correct.c*[\(RS\\_HM\\_09235,](#page-9-3) [RS\\_HM\\_-](#page-9-1)*

<span id="page-23-2"></span>**[ASWS\_HM\_00228]** dIf the Target [Checkpoint](#page-6-1) is not reached even though the time since reaching the Source Checkpoint has crossed the maximum limit (that is, the time elapsed since reaching Source Checkpoint is greater than [MaxDeadline](#page-39-5)), then the result of [DeadlineSupervision](#page-39-2) for this [SupervisedEntity](#page-37-2) shall be defined as

<span id="page-23-3"></span>**[ASWS\_HM\_00229]** dWhen a given Source [Checkpoint](#page-6-1) is reached two or more times on or before the expiration of the maximum limit without reaching the corresponding Target [Checkpoint](#page-6-1), this shall be considered as an error and the result of the [DeadlineSupervision](#page-39-2) for this [SupervisedEntity](#page-37-2) shall be considered as in-

<span id="page-23-6"></span>**[ASWS\_HM\_00354]** dWhen a given Target [Checkpoint](#page-6-1) is reached before the occurrence of the corresponding Source [Checkpoint](#page-6-1), the function ReportCheckpoint [SWS\_HM\_00447] shall ignore this [Checkpoint](#page-6-1) and not update the result of the Deadline Supervision for the Supervised Entity.c*[\(RS\\_HM\\_09235,](#page-9-3) [RS\\_HM\\_09249\)](#page-9-1)*

This means also that it is not considered as an error by [DeadlineSupervision](#page-39-2) if a

<span id="page-23-5"></span>**[ASWS\_HM\_00299]** dFor any reported [Checkpoint](#page-6-1) that is neither a Source [Check](#page-6-1)[point](#page-6-1) nor a Target [Checkpoint](#page-6-1) , the function [ReportCheckpoint](#page-33-6) shall ignore this [Checkpoint](#page-6-1) and not update the result of the Deadline Supervision for the Supervised

[Logical Supervision](#page-6-3) checks if the code of [Supervised Entitys](#page-7-5) is executed in

24 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

given Target [Checkpoint](#page-6-1) is reached several times in a sequence.

<span id="page-24-0"></span>**6.2.3.1 [Logical Supervision](#page-6-3) Configuration**

which contains the [Checkpoint](#page-6-1)s CP0-0 to CP0-6.

[LogicalSupervision](#page-39-3) container.

are not possible.

For every [Logical Supervision](#page-6-3) ([LogicalSupervision](#page-39-3)), there is a [Graph](#page-6-6) of [Checkpoint](#page-6-1)s connected by Transitions. The [Graph](#page-6-6) abstracts the behavior of the [SupervisedEntity](#page-37-2). There is a 1 to 1 correspondance between a [Graph](#page-6-6) and the

In addition, a [Checkpoint](#page-6-1) shall belong to maximum one [Graph](#page-6-6), overlapping [Graph](#page-6-6)

As an example for a [SupervisedEntity](#page-37-2), let us consider the following code fragment,

**Figure 6.8: Example of [Checkpoints](#page-6-1)**

25 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

This [SupervisedEntity](#page-37-2) can be represented by the [Graph](#page-6-6) shown in Figure [6.9.](#page-25-0)

SE0

CP0-0

CP0-1

CP0-2

CP0-3 CP0-4

CP0-5

CP0-6

<span id="page-25-0"></span>**Figure 6.9: Example Control Flow Graph**

A more abstract view of the [SupervisedEntity](#page-37-2) is given by the [Graph](#page-6-6) shown in Figure [6.10\)](#page-26-0), where the [Checkpoint](#page-6-1) CP0-1 represents the complete while loop.

26 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

SE0

CP0-0

CP0-1

CP0-6

<span id="page-26-0"></span>**Figure 6.10: Abstracted Example Control Flow Graph**

In a [Graph](#page-6-6)s, [Checkpoint](#page-6-1)s can belong to the same [SupervisedEntity](#page-37-2) or to different [Supervised Entitys](#page-7-5), no restriction is imposed. The transitions between

The parameters of the [Graph](#page-6-6)s (see [LogicalSupervision](#page-39-3)) are the Transitions that are contained in a Supervision Mode (see [ModeDependentSettings](#page-38-8)). Each Transition connects two [Checkpoint](#page-6-1)s. The [Checkpoint](#page-6-1)s exist irrespective if they are

27 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

[Checkpoint](#page-6-1)s in a [Graph](#page-6-6) are dependent on the Supervision Mode.

connected by any transitions.

<span id="page-27-0"></span>**6.2.3.2 [Logical Supervision](#page-6-3) Algorithm**

each [Graph](#page-6-6).c*[\(RS\\_HM\\_09222,](#page-9-4) [RS\\_HM\\_09249\)](#page-9-1)*

[Checkpoint](#page-6-1)s with which a [Graph](#page-6-6) can start.

[Graph](#page-6-6) as inactive.c*[\(RS\\_HM\\_09222,](#page-9-4) [RS\\_HM\\_09249\)](#page-9-1)*

is considered as inactive.

[Checkpoint](#page-6-1) is allowed.

[tity](#page-37-2)

rithm.

Immediately after initialization of the Health Monitoring, there has not yet been a [Checkpoint](#page-6-1) reported, i.e. all the [Supervised Entitys](#page-7-5) are passive. Each [Graph](#page-6-6)

Each [Graph](#page-6-6) represents one [LogicalSupervision](#page-39-3), but it may spans across possibly several [Supervised Entitys](#page-7-5). Assuming N [Graph](#page-6-6)s that cross a [Supervised En](#page-7-5)[tity](#page-7-5), this implies N results from the [LogicalSupervision](#page-39-3) for the [SupervisedEn-](#page-37-2)

<span id="page-27-2"></span>**[ASWS\_HM\_00271]** dThe [Health Monitoring](#page-6-0) shall mantain the activity status of

<span id="page-27-4"></span>**[ASWS\_HM\_00296]** dAt the initialization, the Health Monitoring shall consider each

Each [Graph](#page-6-6) may have one or more Initial [Checkpoint](#page-6-1)s. Initial [Checkpoint](#page-6-1)s are

To notify reaching a [Checkpoint](#page-6-1), a [SupervisedEntity](#page-37-2) invokes the function [Re](#page-33-6)[portCheckpoint](#page-33-6), which results with execution of [Logical Supervision](#page-6-3) algo-

Because a [Checkpoint](#page-6-1) can belong to only one [Graph](#page-6-6), the function [ReportCheck-](#page-33-6)

<span id="page-27-3"></span>**[ASWS\_HM\_00295]** dThe function [ReportCheckpoint](#page-33-6) shall identify to which one

If a [Graph](#page-6-6) is active, the function [ReportCheckpoint](#page-33-6) checks for each new [Check](#page-6-1)[point](#page-6-1) if the Transition between the stored [Checkpoint](#page-6-1) and the newly reported

<span id="page-27-1"></span>**[ASWS\_HM\_00252]** dThe function [ReportCheckpoint](#page-33-6) shall verify if the reported

a. If the [Checkpoint](#page-6-1) is an Initial [Checkpoint](#page-6-1) (see [LogicalSupervision](#page-39-3)), then the result of this [Logical Supervision](#page-6-3) within the [SupervisedEntity](#page-37-2)

2. Else if the [Graph](#page-6-6) is active and all previously called Checkpoints of this [Graph](#page-6-6)

28 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

a. If the reported [Checkpoint](#page-6-1) is a successor of the stored [Checkpoint](#page-6-1) within the [Graph](#page-6-6) of the reported [Checkpoint](#page-6-1) (this means there is a Transition with [Source](#page-39-7) and [Target](#page-39-8)), then the result of this [Logical Supervision](#page-6-3) for [Su](#page-37-2)[pervisedEntity](#page-37-2) of the reported [Checkpoint](#page-6-1) is correct, otherwise incorrect.

[Graph](#page-6-6) a reached [Checkpoint](#page-6-1) belongs.c*[\(RS\\_HM\\_09222,](#page-9-4) [RS\\_HM\\_09249\)](#page-9-1)*

[Checkpoint](#page-6-1) belonging to a [Graph](#page-6-6) is a correct one by the following checks:

1. If the [Graph](#page-6-6) of the reported [Checkpoint](#page-6-1) is inactive, then:

of the reported [Checkpoint](#page-6-1) is correct, otherwise incorrect.

were called in the right sequence, then:

[point](#page-33-6) is able to identify to which [Graph](#page-6-6) a [Checkpoint](#page-6-1) belongs.

3. Else (i.e. the [Graph](#page-6-6) is active, but at least one Checkpoint in this [Graph](#page-6-6) was

a. The result of this Logical Supervision of the Supervised Entity keeps incorrect.

The above requirement means that in case of an incorrect transition, the [Su](#page-37-2)[pervisedEntity](#page-37-2) that is considered as erroneous is the one that reported the

If a [Checkpoint](#page-6-1) is one of the initial [Checkpoint](#page-6-1)s of a [Graph](#page-6-6), then the [Graph](#page-6-6) is set

Note that if a [Graph](#page-6-6) contains multiple initial [Checkpoint](#page-6-1)s, either of them are allowed to be entered when the [Graph](#page-6-6) is inactive: when an initial Checkpoint is reported, the corresponding [Graph](#page-6-6) becomes active, so another initial Checkpoint is allowed only if a Transition is configured from the first Checkpoint to the second one as a [Graph](#page-6-6) can

<span id="page-28-4"></span>**[ASWS\_HM\_00331]** dIf the result of the [Logical Supervision](#page-6-3) triggered by [Re](#page-33-6)[portCheckpoint](#page-33-6) is correct and the [Checkpoint](#page-6-1) is defined as a final one, then the function [ReportCheckpoint](#page-33-6) shall set [Graph](#page-6-6) as inactive. After a final checkpoint,

<span id="page-28-3"></span>**[ASWS\_HM\_00297]** dFor any reported [Checkpoint](#page-6-1) that does not belong to any [Graph](#page-6-6), the function [ReportCheckpoint](#page-33-6) shall ignore it and not update the result of the [Logical Supervision](#page-6-3) for the [SupervisedEntity](#page-37-2).c*[\(RS\\_HM\\_09222,](#page-9-4) [RS\\_-](#page-9-1)*

This is because the checkpoint may be used by other Supervision Functions (Alive or

<span id="page-28-2"></span>**[ASWS\_HM\_00273]** dIf the function [ReportCheckpoint](#page-33-6) determines that the result of the [Logical Supervision](#page-6-3) for the given [Checkpoint](#page-6-1) is true, and the [Checkpoint](#page-6-1) is the initial one (see [LogicalSupervision](#page-39-3)), then the [Graph](#page-6-6) corresponding to the

Based on the Supervision Results determined in section [6.2,](#page-16-0) the [Local Supervi](#page-6-4)[sion Status](#page-6-4) and [Global Supervision Status](#page-6-10) (see [LocalSupervision](#page-40-1) and

The [Local Supervision Status](#page-6-4) state machine determines the status of the [Su-](#page-37-2)

29 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

[Checkpoint](#page-6-1) shall be considered as active.c*[\(RS\\_HM\\_09222,](#page-9-4) [RS\\_HM\\_09249\)](#page-9-1)*

only initial checkpoints are possible.c*[\(RS\\_HM\\_09222,](#page-9-4) [RS\\_HM\\_09249\)](#page-9-1)*

previously called in a wrong sequence):

have only one active checkpoint at a specific time.

<span id="page-28-0"></span>**6.3 Determination of Supervision Status**

<span id="page-28-1"></span>**6.3.1 Determination of [Local Supervision Status](#page-6-4)**

[pervisedEntity](#page-37-2). This is done based on the following:

[GlobalSupervision](#page-40-2)) is determined.

incorrect [Checkpoint](#page-6-1).

c*[\(RS\\_HM\\_09222,](#page-9-4) [RS\\_HM\\_09249\)](#page-9-1)*

as active.

*[HM\\_09249\)](#page-9-1)*

Deadline).

1. Previous value of the [Local Supervision Status](#page-6-4),

responding to the [Supervised Entity](#page-7-5).

<span id="page-29-0"></span>**6.3.2 Determination of [Global Supervision Status](#page-6-10)**

ware subsystem, the [Global Supervision Status](#page-6-10) is computed.

for evaluating and sharing health information on a vehicle level.

with a Health of Service, similar to Quality of Service (QoS).

<span id="page-29-2"></span>**6.4.1 System Health Monitoring Architecture**

not described in this document.

not described in this document.

third-party platforms.

<span id="page-29-1"></span>**6.4 System Health Monitoring**

2. Current values of: result of [AliveSupervision](#page-38-2)s, result of [DeadlineSu](#page-39-2)[pervision](#page-39-2)s, result of [LogicalSupervision](#page-39-3)s involving [Checkpoints](#page-6-1) cor-

Details of determination of Local Supervision status is Platform Specific. Hence, it is

Based on the [Local Supervision Status](#page-6-4) of all [Supervised Entitys](#page-7-5) of a soft-

Details of determination of Global Supervision status is Platform Specific. Hence, it is

The previous chapters described Health Monitoring on platform level. In a distributed system using different platforms AP, CP, Non-AUTOSAR, a global monitor is necessary

A standardized format for [Health Indicator](#page-7-3) will be introduced for sharing health information of platforms, features, domains or even vehicles. These [Health Indi](#page-7-3)[cator](#page-7-3) can either be used for platform level recovery actions, or to enhance services

Abstract interfaces for System Health Monitor to local health monitors shall be specified, allowing platform agnostic health management of several Adaptive, Classic and

The [SystemHealthMonitor](#page-7-6) is intended for platform agnostic safety monitoring. For this reason the [SystemHealthMonitor](#page-7-6) is introduced as an abstract component according to AUTOSAR\_TPS\_AbstractPlatformSpecification. A [SystemHealthMoni](#page-7-6)[tor](#page-7-6) gathers health information of abstract [LocalHealthMonitors](#page-7-8). These [Local-](#page-7-8)[HealthMonitors](#page-7-8) are deployed on platform level and collect the health information of the platform itself. The [LocalHealthMonitor](#page-7-8) on platform level might be implemented as a client [SystemHealthMonitor](#page-7-6) as seen in the [\[5,](#page-8-7) EXP-SHM], or some functional cluster. The local information might include monitoring results of Platform Health Monitor(in AP)/Watchdog Manager(in CP), State Manager(in AP)/Basic Software Mode Manager(in CP) or hardware information e.g highTemp. Components like

30 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

the State Manager are highly project specific and it can thus not be fully standardized

**Figure 6.11: Overview of Health Information exchange between different platforms**

The collected information can be used to create a platform [Health Indicator](#page-7-3), giv-

<span id="page-30-0"></span>**[ASWS\_HM\_00501]**{DRAFT} dThe [LocalHealthMonitor](#page-7-8) shall create a platform [Health Indicator](#page-7-3), based on the locally reported health information.c*[\(RS\\_HM\\_-](#page-9-5)*

Information exchanged with SHM is considered safety relevant. Therefore, communication between SHM instance and local monitors and between multiple SHM instances shall be cyclic. Safety mechanisms like E2E protection shall be used to detect possible message loss, delay, alteration etc. The detectable errors depend on the chosen E2E profile and are project specific. Cycle exchange of Health Indicators can be used as periodical heart beat, giving an indication on the availability of the platforms and of SHM. A missed message means no confidence of correct behavior and should be considered in [Health Indicator](#page-7-3) determination on SHM side and for recovery action

<span id="page-30-2"></span>**[ASWS\_HM\_00502]**{DRAFT} dThe platform [Health Indicator](#page-7-3) and the local health information shall be cyclically reported to the [SystemHealthMonitor](#page-7-6).c*[\(RS\\_-](#page-10-5)*

<span id="page-30-3"></span>**[ASWS\_HM\_00509]**{DRAFT} dThe [Health Indicator](#page-7-3) calculated by SHM shall be reported cyclically to subscribers.c*[\(RS\\_HM\\_09309,](#page-10-5) [RS\\_HM\\_09310,](#page-10-6) [RS\\_HM\\_09303\)](#page-10-4)*

<span id="page-30-1"></span>**[ASWS\_HM\_00503]**{DRAFT} dInformation exchange between [LocalHealthMoni](#page-7-8)[tor](#page-7-8) and [SystemHealthMonitor](#page-7-6) shall be E2E protected.c*[\(RS\\_HM\\_09302,](#page-9-6) [RS\\_-](#page-10-4)*

31 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

which information the [LocalHealthMonitor](#page-7-8) reports.

ing an overall estimation of the platform health.

*[09301,](#page-9-5) [RS\\_HM\\_09304,](#page-10-3) [RS\\_HM\\_09303\)](#page-10-4)*

on platform level.

*[HM\\_09303\)](#page-10-4)*

*[HM\\_09309,](#page-10-5) [RS\\_HM\\_09303\)](#page-10-4)*

<span id="page-31-1"></span>**[ASWS\_HM\_00504]**{DRAFT} dThe [SystemHealthMonitor](#page-7-6) shall gather and evaluate health information of all [LocalHealthMonitor](#page-7-8)s in its subsystem. Together with [Health Indicator](#page-7-3)s of other [SystemHealthMonitors](#page-7-6) the subsystem information can be used to create [Health Indicators](#page-7-3) at a higher level of abstraction.c*[\(RS\\_-](#page-10-7)*

As one [SystemHealthMonitor](#page-7-6) poses the threat of a single point of failure for its subsystem, multiple [SystemHealthMonitors](#page-7-6) might receive the local health information, but only one of them should be actively calculating and providing the [Health](#page-7-3)

<span id="page-31-2"></span>**[ASWS\_HM\_00505]**{DRAFT} dA dedicated/particular [Health Indicator](#page-7-3) shall be provided by only one [SystemHealthMonitor](#page-7-6) at a given point of time.c*[\(RS\\_HM\\_-](#page-10-7)*

[Health Indicator](#page-7-3)s provide an evaluation metric of current system performance with regard to safety requirements. Health information of safety monitors is analyzed and used to determine [Health Indicator](#page-7-3)s on different abstraction levels. The [Health Indicator](#page-7-3) is defined as a tuple of ID, Performance, Reliability, Timestamp and SubsystemState. The Performance rates the performance with respect to malfunctioning behavior. Reliability evaluates how much to trust the system due to uncertainties. SubsystemState is a systemspecific Health status of the Subsystem Sub = {sub1,..., subn}. Different SubsystemStates are based on availability and availability requirements. Health Indicators can be results of supervisions on hardware, software, user, or the vehicle's environment. Combining monitoring results with well-defined safety properties, a corresponding health triple is determined. The three core parameters of the Health Indicator are supposed to capture different safety aspects required by different safety standards. The Degradation parameter is operating at the most abstract level. Only based on binary availability indications an overall degradation state is determined. ISO-26262 [\[1\]](#page-7-1) and ISO-21448 [\[4\]](#page-8-4) take further aspects into consideration than just the availability. ISO-26262 focuses on hazards arising from malfunctioning of E/E Systems whereas SOTIF refers to hazards caused by performance limitations. To this end, the scope of SOTIF demands including the vehicle's interaction with its environment, users, and other cars to capture uncertainties introduced by them. To include ISO-26262 and SOTIF into the Health Indicator, the Performance and Reliability

The timestamp can be used to store information when the HealthIndicator was created. A unique HealthIndicatorID shall be used to distinguish [Health Indicator](#page-7-3)s and

[SystemHealthMonitor](#page-7-6)s can operate on different abstraction levels. Monitoring results on platform level can be grouped on the level of functional features. Functional features might then be grouped in domains and all of this might give an health indication for the vehicle. These abstraction levels are not standardized and just given as

32 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

assign them to a specific subsystem (e.g feature,platform,domain).

*[HM\\_09305,](#page-10-7) [RS\\_HM\\_09304,](#page-10-3) [RS\\_HM\\_09303\)](#page-10-4)*

[Indicators](#page-7-3).

*[09305,](#page-10-7) [RS\\_HM\\_09303\)](#page-10-4)*

parameters are used.

<span id="page-31-0"></span>**6.4.2 Concept of Health Indicator**

an example. Each SystemHealthMonitor can handle multiple subsystems at different

**Figure 6.12: Example abstraction levels for Health Indicators**

[Health Indicator](#page-7-3)s of subsystems can be used to build [Health Indicators](#page-7-3) on feature level. These can then be combined to build [Health Indicators](#page-7-3) on domain level and finally on vehicle level. Further explanation how these [Health Indicators](#page-7-3)

<span id="page-32-2"></span>**[ASWS\_HM\_00506]**{DRAFT} dReporting of [Health Indicators](#page-7-3) from SHM to sub-

For reporting the actual health information a standardized interface shall be used. The platform HealthIndicator can be provided over the [HealthIndicatorInter](#page-43-5)[face](#page-43-5) and local health information over the [HealthInfoInterface](#page-44-4). Local health information can contain health information from functional clusters e.g. supervision results from PHM/SM or external monitors (e.g voltage monitor). These interfaces are

[Health Indicator](#page-7-3)s can be used for directly exchanging health information of subsystems. Each consumer interested in a specific [Health Indicator](#page-7-3) can access

33 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

could look like for their respective domain can be found in the EXP\_SHM.

scribers shall be E2E protected.c*[\(RS\\_HM\\_09308,](#page-10-8) [RS\\_HM\\_09303\)](#page-10-4)*

<span id="page-32-0"></span>**6.4.3 Application interfaces**

described as service interfaces in [chapter](#page-41-0) [9](#page-41-0)

<span id="page-32-1"></span>**6.4.4 Usage of HealthIndicators**

abstraction levels and thus provides multiple HealthIndicators.

it over the [HealthIndicatorInterface](#page-7-9). Local platform managers (State Manager/Basic Software Mode Manager) could use the HIs of other platforms to degrade their own platform or activate backup functions, for platforms with bad health. This would allow decentralized system degradation across multiple platforms. Similarly applications might want to know the HI of features providing them with input, in order to

This chapter specifies the API of [Health Monitoring](#page-6-0) that is referred in other document parts. It is defined in generic/abstract way, so that it can be implemented on different platforms. For exact API name and semantics please refer to corresponding Platform specific documents ([\[6\]](#page-8-8) in case of Classic Platform and [\[7\]](#page-8-9) in case of Adaptive

<span id="page-33-6"></span>[Health Monitoring](#page-6-0) provides a method to report the current code location, repre-

[Health Monitoring](#page-6-0) provides a method to report the health status information

[Health Monitoring](#page-6-0) provides a method to report the information collected and determined by one [Health Monitoring](#page-6-0) component, so that they can be forwarded to

34 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

<sup>1</sup> ReportHealthStatus(HealthStatusID id, HealthStatus status)

<span id="page-33-4"></span>**7.1.3 Forwarding information between health monitoring components**

<sup>1</sup> ReportHealthMonitoring(HealthMonitoring montoringData)

[Health Monitoring](#page-6-0) provides a method to initialize the service.

decide whether to trust this information.

platform).

<span id="page-33-1"></span>**7.1 Provided API**

sented by a Checkpoint

<span id="page-33-5"></span>**7.1.4 Init / DeInit**

<span id="page-33-2"></span>**7.1.1 Reporting [Checkpoints](#page-6-1)**

<span id="page-33-3"></span>**7.1.2 Reporting health status**

<sup>1</sup> ReportCheckpoint(CheckpointID id)

another [Health Monitoring](#page-6-0) component.

<span id="page-33-0"></span>**7 Health Monitoring API specification**

<sup>1</sup> Init()

<sup>1</sup> DeInit()

[Entity](#page-7-5) to the application.

<span id="page-34-1"></span>**7.2 Assumed API**

the identifier of this error.

<span id="page-34-3"></span>**7.2.2 Controlling watchdog**

<span id="page-34-2"></span>**7.2.1 Triggering error handling**

<sup>1</sup> TriggerErrorHandler(ErrorID id)

<sup>1</sup> ControlWatchdog(ControlData control)

<span id="page-34-4"></span>**8 Configuration Parameters**

defined here are referenced/used in chapter [6.](#page-10-0)

[Health Monitoring](#page-6-0) provides a method to deinitialize the service.

[Health Monitoring](#page-6-0) provides a method to report the Local Status of a [Supervised](#page-7-5)

[Health Monitoring](#page-6-0) provides a method to report the Global Status to which the

[Health Monitoring](#page-6-0) provides a method to trigger a defined error handler, providing

This chapter specifies a configuration model of [Health Monitoring](#page-6-0). The options

This configuration, which is abstract and platform-independent is supposed to be im-

35 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

<span id="page-34-0"></span>**7.1.5 Retrieving Supervision Status from application**

<sup>1</sup> GetLocalStatus(LocalStatusType\* LocalStatus)

specified [Supervised Entity](#page-7-5) belongs to the application. <sup>1</sup> GetGlobalStatus(GlobalStatusType\* GlobalStatus)

This section specified an API that is used by [Health Monitoring](#page-6-0).

[Health Monitoring](#page-6-0) provides a method to control the watchdog drivers.

plemented/instantiated by the specific platforms, e.g. by AUTOSAR AP.

<span id="page-35-0"></span>**8.1 Overall configuration**

into two categories:

to a specific [Machine](#page-6-11).

any configuration classes.

part is not standardized (marked in blue).

The configuration of a [Machine](#page-6-11) (representing MCU, virtual machine, partition) is split

1. [ModeIndependentSettings](#page-37-3) - containing only static information: what are pos-

2. [ModeDependentSettings](#page-38-8) - containing all supervision function configurations.

A system is made of several [Machines](#page-6-11). Therefore, [Health Monitoring](#page-6-0) is allocated

It is possible that there are several independent suppliers of software for the same [Machine](#page-6-11). Therefore, each of suppliers can supply any part of the configuration, for

[ModeDependentSettings](#page-38-8) contains also the configuration of watchdogs - but this

The definitions of [Machines](#page-6-11) (machines/virtual machines/partitions) are assumed to be provided externally (by other specifications) therefore they are only referenced here.

36 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

sible [SupervisedEntity](#page-37-2)s and possible [Health Channels](#page-6-12)

It means all supervision configuration is fully mode-dependent.

**Figure 8.1: Overall configuration**

37 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

<span id="page-37-0"></span>**8.2 Mode-independent settings**

safe API to Applications.

runtime of a software.

<span id="page-37-1"></span>**8.2.1 [Supervised Entity](#page-7-5)**

[visedEntity](#page-37-2)s and possible [Health Channel](#page-6-12).

A [SupervisedEntity](#page-37-2) has the following options:

<span id="page-37-5"></span>2. [ID](#page-37-5): Globally unique identifier (number)

namespace as a part of the identificaiton.

A has the following options:

sponding to the checkpoints.

<span id="page-37-4"></span>1. [Name](#page-37-4): Globally unique name identifier, used by Applications

<span id="page-37-3"></span>[ModeIndependentSettings](#page-37-3) contain static information: what are possible [Super-](#page-37-2)

Implementation hint: This part of configuration is typically used to generate the type-

<span id="page-37-2"></span>A [SupervisedEntity](#page-37-2) is a collection of [Checkpoint](#page-6-1)s that can occur during the

Note that on AUTOSAR AP, the uniqueness of the name can be ensured by using a

1. [Name](#page-37-4): Name, used by Applications, unique within the [SupervisedEntity](#page-37-2).

2. [ID](#page-37-5): Identifier of the [Checkpoint](#page-6-1), unique within the [SupervisedEntity](#page-37-2).

**Figure 8.2: [Supervised Entity](#page-7-5)**

Note: On AUTOSAR AP, a [Supervised Entity](#page-7-5) results with an enum, named after the [Supervised Entitys](#page-7-5) namespace and name, with the enumerations corre-

38 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

<span id="page-38-0"></span>**8.3 Mode-dependent settings**

to perform the supervision at runtime.

<span id="page-38-1"></span>**8.3.1 [Alive Supervision](#page-5-3)**

[erenceCycle](#page-38-4)

[erenceCycle](#page-38-4)

<span id="page-38-8"></span>[ModeDependentSettings](#page-38-8) contain all supervision function configurations.

[MinMargin](#page-38-5) and [ExpectedAliveIndications](#page-38-3) + [MaxMargin](#page-38-6).

[Checkpoint](#page-6-1) against the expected/configured amount.

[Checkpoint](#page-6-1) within [AliveReferenceCycle](#page-38-4)

[enceCycle](#page-38-4)s with incorrect/failed alive supervision

several instances) share the same Checkpoint identification.

[AliveSupervision](#page-38-2) has the following options:

Implementation hint: This part of configuration is typically used by non-generated code

<span id="page-38-2"></span>[AliveSupervision](#page-38-2) checks the amount of reported alive indications within the [AliveReferenceCycle](#page-38-4), which is to be within [ExpectedAliveIndications](#page-38-3) -

<span id="page-38-4"></span>1. [AliveReferenceCycle](#page-38-4): time period at which the [Alive Supervision](#page-5-3) mechanism compares the amount of received [Alive Indications](#page-5-4) of the

<span id="page-38-3"></span>2. [ExpectedAliveIndications](#page-38-3): the amount of expected alive indications of the

<span id="page-38-6"></span>3. [MaxMargin](#page-38-6): amount of acceptable missing alive indications within [AliveRef-](#page-38-4)

<span id="page-38-5"></span>4. [MinMargin](#page-38-5): amount of acceptable additional alive indications within [AliveRef-](#page-38-4)

<span id="page-38-7"></span>5. [FailedReferenceCyclesTolerance](#page-38-7): acceptable amount of [AliveRefer-](#page-38-4)

A [Checkpoint](#page-6-1) uniquely identifies a specific location in source code. Different executions of the same code (e.g. due to multithreading or running the same application in

**Figure 8.3: [Alive Supervision](#page-5-3)**

39 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

<span id="page-39-0"></span>**8.3.2 [Deadline Supervision](#page-6-2)**

<span id="page-39-1"></span>**8.3.3 [Logical Supervision](#page-6-3)**

<span id="page-39-2"></span>[DeadlineSupervision](#page-39-2) has the following options:

<span id="page-39-5"></span>1. [MaxDeadline](#page-39-5): longest time span allowed.

<span id="page-39-4"></span>2. [MinDeadline](#page-39-4): shortest time span allowed.

**A [LogicalSupervision](#page-39-3) can be seen one graph**.

<span id="page-39-8"></span><span id="page-39-7"></span>**Figure 8.4: [Deadline Supervision](#page-6-2)**

As [LogicalSupervision](#page-39-3) represents a graph, so it is possible to configure the initial

<span id="page-39-6"></span>A [CheckpointTransition](#page-39-6) has its [Source](#page-39-7) and [Target](#page-39-8) [Checkpoint](#page-6-1). One [Checkpoint](#page-6-1) can have multiple Transitions - this way it is possible to configure merges

40 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

<span id="page-39-3"></span>[LogicalSupervision](#page-39-3) is a collection of [CheckpointTransition](#page-39-6)s.

and/or the final [Checkpoint](#page-6-1)s by referring to those [Checkpoint](#page-6-1)s.

and forks in the graph (e.g. from A you can go to B or to C).

**Figure 8.5: [Logical Supervision](#page-6-3)**

<span id="page-40-2"></span>A [GlobalSupervision](#page-40-2) is an overall state of a software subsystem. There can be

<span id="page-40-1"></span>[LocalSupervision](#page-40-1) represents the state of a [SupervisedEntity](#page-37-2). It comprises of all AliveSupervisions, DeadlineSupervisions and LogicalSupervisions pertaining to a

41 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

[GlobalSupervision](#page-40-2) is a "worst-of" of all contained [LocalSupervision](#page-40-1)s.

<span id="page-40-0"></span>**8.3.4 Global Supervision**

SupervisedEntity.

one or a few [GlobalSupervision](#page-40-2)s per [Machine](#page-6-11).

<span id="page-41-0"></span>**9 Service Interfaces**

<span id="page-41-2"></span>**[ASWS\_HM\_00511]**{DRAFT} d

*Name* HealthIndicator *Kind* STRUCTURE

*Subelements* HealthIndicatorID uint8\_t

Timestamp uint32\_t (optional) Performance int16\_t (optional) Reliability int16\_t (optional)

to safety requirements

SubsystemState enum [uint8\_t] (optional)

HealthChannelInfoVector (optional) FunctionGroupInfoVector (optional) LocalSupervisionInfoVector (optional) BswMModeName string (optional)

*Description* Structure containing different Health Information pairs [Shortname+Value].

Status enum[uint8\_t]

*Description* Structure containing Global Supervision Status information.

42 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

*Description* Health Indicator provides an evaluation metric of current system performance with regard

<span id="page-41-1"></span>**9.1 Type definitions**

*Derived from* -

<span id="page-41-3"></span>**[ASWS\_HM\_00515]**{DRAFT} d

*Name* HealthInfo *Kind* STRUCTURE

*Derived from* -

<span id="page-41-4"></span>**[ASWS\_HM\_00516]**{DRAFT} d

*Derived from* -

<span id="page-41-5"></span>**[ASWS\_HM\_00517]**{DRAFT} d

*Kind* STRUCTURE *Subelements* Name string

*Name* GlobalSupervisionInfo

c*[\(RS\\_HM\\_09303\)](#page-10-4)*

c*[\(RS\\_HM\\_09303\)](#page-10-4)*

*Subelements* GlobalSupervisionInfoVector (optional)

c*[\(RS\\_HM\\_09303\)](#page-10-4)*

*Name* GlobalSupervisionInfoVector

*Description* A list of Global Supervision Status Information

State string

*Description* Structure containing a Function Group State.

*Description* A list of Function Group State Information

Status string

*Description* A structure containing a Health Channel Status information.

5

43 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

*Subelements* GlobalSupervisionInfo

*Kind* VECTOR

<span id="page-42-0"></span>**[ASWS\_HM\_00518]**{DRAFT} d

*Derived from* -

<span id="page-42-1"></span>**[ASWS\_HM\_00519]**{DRAFT} d

*Kind* VECTOR

<span id="page-42-2"></span>**[ASWS\_HM\_00520]**{DRAFT} d

*Derived from* -

<span id="page-42-3"></span>**[ASWS\_HM\_00521]**{DRAFT} d

*Kind* VECTOR

*Name* HealthChannelInfoVector

*Subelements* HealthChannelInfo

*Name* HealthChannelInfo *Kind* STRUCTURE *Subelements* Name string

*Derived from* -

*Name* FunctionGroupInfoVector

*Subelements* FunctionGroupInfo

*Name* FunctionGroupInfo *Kind* STRUCTURE *Subelements* Name string

*Derived from* -

c*[\(RS\\_HM\\_09303\)](#page-10-4)*

c*[\(RS\\_HM\\_09303\)](#page-10-4)*

c*[\(RS\\_HM\\_09303\)](#page-10-4)*

c*[\(RS\\_HM\\_09303\)](#page-10-4)*

4

*Derived from* -

<span id="page-43-3"></span>**[ASWS\_HM\_00522]**{DRAFT} d

*Derived from* -

<span id="page-43-4"></span>**[ASWS\_HM\_00523]**{DRAFT} d

*Kind* VECTOR

• GlobalSupervisionInfo

• GlobalSupervisionInfo

• LocalSupervisionInfo

<span id="page-43-0"></span>**9.2 Provided Service Interfaces**

<span id="page-43-5"></span><span id="page-43-2"></span>Port **[ASWS\_HM\_00510]**{DRAFT} d

• BswMModeName

<span id="page-43-1"></span>**9.2.1 HealthIndicator**

• HealthChannelInfo

• FunctionGroupInfo

*Derived from* -

*Name* LocalSupervisionInfoVector

*Subelements* LocalSupervisionInfo

*Name* LocalSupervisionInfo *Kind* STRUCTURE *Subelements* Name string

c*[\(RS\\_HM\\_09303\)](#page-10-4)*

c*[\(RS\\_HM\\_09303\)](#page-10-4)*

c*[\(RS\\_HM\\_09303\)](#page-10-4)*

*Description* A list of Health Channel Status information.

Status enum[uint8\_t]

*Description* Structure containing a Local Supervision Status

*Description* A list of Local Supervision Status Information

Note: Following Health Information are supported in Adaptive Platform:

44 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring

Following Health Information are supported in Classic Platform:

*Name* HealthIndicatorInterface

*Description* Report HealthIndicator

c*[\(RS\\_HM\\_09300,](#page-9-7) [RS\\_HM\\_09303\)](#page-10-4)*

*Description* The reported Health Indicator.

<span id="page-44-4"></span><span id="page-44-1"></span>Port **[ASWS\_HM\_00513]**{DRAFT} d

*Name* HealthInfoInterface

*Description* Report HealthInfo

<span id="page-44-3"></span>*Name* HealthInfo *Events* HealthInfoEvent

*Type* HealthInfo

c*[\(RS\\_HM\\_09303\)](#page-10-4)*

c*[\(RS\\_HM\\_09301,](#page-9-5) [RS\\_HM\\_09303\)](#page-10-4)*

*Description* The reported Health Information

Service Interface **[ASWS\_HM\_00514]**{DRAFT} d

<span id="page-44-2"></span>*Name* HealthIndicator *Events* HealthIndicatorEvent

*Type* HealthIndicator

c*[\(RS\\_HM\\_09303\)](#page-10-4)*

<span id="page-44-0"></span>**9.2.2 HealthInfo**

*Variation*

Service Interface **[ASWS\_HM\_00512]**{DRAFT} d

*Variation*

*Kind* ProvidedPort Interface HealthIndicatorInterface

*Kind* ProvidedPort Interface HealthInfoInterface

45 of 45 Document ID 850: AUTOSAR\_ASWS\_HealthMonitoring