**Document Title** Specification of Health Monitoring

**Document Change History**

• No content changes

and Specification Items

• Several editorial changes

now platform specific

ASWS

chapter

5

1 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

• Add Application Interfaces for SystemHealthMonitoring

• Added Chapter History of Constraints

• Introduced Elementary Supervision Status for Adaptive platform

• Determination of Supervision Status is

• Add Mode Dependent Configuration

• Change document type from SWS to

• Remove arbitration rules and actions

• Remove HealthChannel supervision

• Remove spec item numbers from API

• Add SystemHealthMonitoring

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 850

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

• Clarifications in specification of

• Deleted parameter "'number of

• Removed SWS\_HM\_00071

• Updated acronyms table

instances"' from HealthChannel and

• Changed Document Status from Final to

• Added chapter with not applicable

• Updated traceability to requirements of

• Moved figures out of requirement trace

• Added API for retrieving supervision

• Clarified error recovery actions

• Several editorial changes

• Initial release as "draft"

• Modified parameter configuration

• Added SWS\_HM\_00460 and

supervisions

published

requirements

items

status

2 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

SWS\_HM\_00461

RS Health Monitoring

SupervisedEntity

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-29 1.5.0

2018-03-29 1.4.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and abbreviations](#page-7-0) 8

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-11-0) 12

[5 Requirements Tracing](#page-12-0) 13

[6 Functional specification](#page-14-0) 15

[6.1 Functional Overview](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [6.1.1 Functional Interfaces](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . 15

[6.1.2 Basic concepts -](#page-15-0) Supervised Entitys, Checkpoints,

[6.1.3 Execution of Supervision Functions](#page-16-0) . . . . . . . . . . . . . . . 17 6.1.3.1 [Alive Supervision](#page-16-1) . . . . . . . . . . . . . . . . . . 17 6.1.3.2 [Deadline Supervision](#page-17-0) . . . . . . . . . . . . . . . 18 6.1.3.3 [Logical Supervision](#page-17-1) . . . . . . . . . . . . . . . . 18

[6.1.4 Determination of Supervision Status](#page-17-2) . . . . . . . . . . . . . . . 18 [6.1.4.1 Rule Pocessing](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . 19 [6.1.4.2 Watchdog Control](#page-18-1) . . . . . . . . . . . . . . . . . . . . 19 [6.1.4.3 Error Handling](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . 19 [6.1.5 Functional Decomposition](#page-18-3) . . . . . . . . . . . . . . . . . . . . . 19

[Results](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 6.2.1 [Alive Supervision](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . 21 6.2.1.1 [Alive Supervision](#page-20-1) Configuration . . . . . . . . . . 21 6.2.1.2 [Alive Supervision](#page-22-0) Algorithm . . . . . . . . . . . . 23 6.2.2 [Deadline Supervision](#page-23-0) . . . . . . . . . . . . . . . . . . . . 24 6.2.2.1 [Deadline Supervision](#page-23-1) Configuration . . . . . . . 24 6.2.2.2 [Deadline Supervision](#page-25-0) Algorithm . . . . . . . . . 26 6.2.3 [Logical Supervision](#page-26-0) . . . . . . . . . . . . . . . . . . . . . 27 6.2.3.1 [Logical Supervision](#page-26-1) Configuration . . . . . . . . 27 6.2.3.2 [Logical Supervision](#page-28-0) Algorithm . . . . . . . . . . 29

[6.3 System Health Monitoring](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [6.3.1 System Health Monitoring Architecture](#page-31-1) . . . . . . . . . . . . . 32 [6.3.2 Concept of Health Indicator](#page-33-0) . . . . . . . . . . . . . . . . . . . . 34 [6.3.3 Application interfaces](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . 35 [6.3.4 Usage of HealthIndicators](#page-35-0) . . . . . . . . . . . . . . . . . . . . . 36

[7 Health Monitoring API specification](#page-36-0) 37

4 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

[6.2 Execution of Supervision Functions and Determination of Supervision](#page-19-0)

Graphs, [Supervision Mode](#page-15-0) . . . . . . . . . . . . . . . . . . 16

[4.1 Limitations and conditions of use](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . 12

[1.1 Input documents and related standards and norms](#page-6-1) . . . . . . . . . . . . 7

**Contents**

[7.1 Provided API](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.1.1 Reporting](#page-36-2) Checkpoints . . . . . . . . . . . . . . . . . . . . . 37 [7.1.2 Reporting health status](#page-36-3) . . . . . . . . . . . . . . . . . . . . . . 37 [7.1.3 Forwarding information between health monitoring components](#page-36-4) 37 [7.1.4 Init / DeInit](#page-36-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.1.5 Retrieving Supervision Status from application](#page-37-0) . . . . . . . . . 38 [7.2 Assumed API](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.2.1 Triggering error handling](#page-37-2) . . . . . . . . . . . . . . . . . . . . . 38 [7.2.2 Controlling watchdog](#page-37-3) . . . . . . . . . . . . . . . . . . . . . . . 38

[8 Configuration Parameters](#page-38-0) 39

[8.1 Overall configuration](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.2 Mode-independent settings](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . 41 8.2.1 [Supervised Entity](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . 41

[8.3 Mode-dependent settings](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 42 8.3.1 [Alive Supervision](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . 42 8.3.2 [Deadline Supervision](#page-42-0) . . . . . . . . . . . . . . . . . . . . 43 8.3.3 [Logical Supervision](#page-42-1) . . . . . . . . . . . . . . . . . . . . . 43 [8.3.4 Global Supervision](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . 44

[9 Service Interfaces](#page-44-0) 45

[A Interfunctional Cluster Interfaces](#page-50-0) 51

[B Not applicable requirements](#page-51-0) 52

[C Mentioned Manifest Elements](#page-52-0) 53

[D History of Constraints and Specification Items](#page-53-0) 54

[R24-11](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [D.1.1 Added Specification Items in R24-11](#page-53-2) . . . . . . . . . . . . . . . 54 [D.1.2 Changed Specification Items in R24-11](#page-53-3) . . . . . . . . . . . . . 54 [D.1.3 Deleted Specification Items in R24-11](#page-53-4) . . . . . . . . . . . . . . 54

[R23-11](#page-53-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [D.2.1 Added Specification Items in R23-11](#page-53-6) . . . . . . . . . . . . . . . 54 [D.2.2 Changed Specification Items in R23-11](#page-53-7) . . . . . . . . . . . . . 54 [D.2.3 Deleted Specification Items in R23-11](#page-53-8) . . . . . . . . . . . . . . 54

[R22-11](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [D.3.1 Added Specification Items in R22-11](#page-54-1) . . . . . . . . . . . . . . . 55 [D.3.2 Changed Specification Items in R22-11](#page-54-2) . . . . . . . . . . . . . 55

[D.1 Change History of this document according to AUTOSAR Release](#page-53-1)

[D.2 Change History of this document according to AUTOSAR Release](#page-53-5)

[D.3 Change History of this document according to AUTOSAR Release](#page-54-0)

5 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

[9.1 Type definitions](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [9.2 Provided Service Interfaces](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . 48 [9.2.1 HealthIndicator](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [9.2.2 HealthInfo](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49

[D.3.3 Deleted Specification Items in R22-11](#page-54-3) . . . . . . . . . . . . . . 55

6 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

<span id="page-6-0"></span>**1 Introduction and functional overview**

Health monitoring has the following error detection functions:

Health Monitoring.

quency

well.

[Checkpoints](#page-7-3)

relevant requirements from this standard.

several platforms are provided in this document.

<span id="page-6-1"></span>**1.1 Input documents and related standards and norms**

This document specifies the functionality on the [Health Monitoring](#page-7-1) and System

[Health Monitoring](#page-7-1) is required by [\[1,](#page-10-1) ISO 26262] (under the terms control flow monitoring, external monitoring facility, watchdog, logical monitoring, temporal monitoring, program sequence monitoring) and this specification is supposed to address all

1. [Alive Supervision](#page-7-2) - checking if [Checkpoints](#page-7-3) happens with a correct fre-

2. [Deadline Supervision](#page-7-4) - checking the delta time between two [Checkpoints](#page-7-3)

3. [Logical Supervision](#page-8-0) - checking for correct sequence of execution of

The [Health Monitoring](#page-7-1) is supposed to be implemented by AUTOSAR classic platform and AUTOSAR adaptive platform. It may be implemented by other platforms as

The [Health Monitoring](#page-7-1) requirements are specified in [\[2,](#page-10-2) RS HealthMonitoring].

The System Health Monitoring introduces platform agnostic health monitoring. It aims to abstract the health monitoring on a system level by sharing of health information between different Adaptive, Classic or non-AUTOSAR platforms. The health information shall be shared between different platforms using a standardized format of [Health](#page-8-1) [Indicators](#page-8-1). The abstract interfaces for exchanging the health information across

7 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

that are not included in the AUTOSAR Glossary [\[3\]](#page-10-3).

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to Health Monitoring

<span id="page-7-12"></span>Alive Indication An indication of a [Supervised Entity](#page-8-2) to signal its aliveness

<span id="page-7-2"></span>Alive Supervision Kind of supervision that checks if a Supervised Entity executed in a correct frequency.

<span id="page-7-3"></span>Checkpoint A point in the control flow of a Supervised Entity where the activity

<span id="page-7-4"></span>Deadline Supervision Kind of supervision that checks if the execution time between two

<span id="page-7-5"></span>Elementary Supervision Status Status that represents the current state of an [Alive Supervi-](#page-7-2)

<span id="page-7-8"></span>Final Checkpoint The ending Checkpoint of a Graph. There can be zero or more Final Checkpoints for each Graph.

<span id="page-7-10"></span>Global Supervision Status Cumulative Supervision Status. In Classic Platform, it summa-

<span id="page-7-7"></span>Graph A set of Checkpoints connected through Transitions, where at

<span id="page-7-11"></span>Health Channel Channel providing information about the health status of a

<span id="page-7-9"></span>Health Channel Supervision Kind of supervision that checks if the health indicators registered

<span id="page-7-1"></span>Health Monitoring Supervision of the software behaviour for correct timing and se-

<span id="page-7-6"></span>Health Status A set of states that are relevant to the supervised software (e.g.

8 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

is reported.

Group.

...).

quence.

toring algorithm).

by calling a checkpoint used for [Alive Supervision](#page-7-2).

Checkpoints is within minimum/maximum time limit.

[sion](#page-7-2), [Deadline Supervision](#page-7-4) or [Logical Supervision](#page-8-0), based on the evaluation (correct/incorrect) of the supervision.

rizes the [Local Supervision Status](#page-8-3) of all Supervised Entities. In Adaptive Platform, it is calculated based on a set of [Elementary Supervision Status](#page-7-5) within a single Function

least one of Checkpoints is an Initial Checkpoint. There is a path (through Transitions) between any two Checkpoints of the Graph.

(sub)system. This might be the Global Supervision Status of an application, the result any test routine or the status reported by a (sub)system (e.g. voltage monitoring, OS kernel, ECU status,

by the supervised software are within the tolerances/limits.

a Voltage State, an application state, the result of a RAM moni-

Health Status Supervision Check if the health indicators registered by the supervised software are within the tolerances/limits.

<span id="page-8-6"></span>Initial Checkpoint The starting Checkpoint of a Graph. There can be one or more Initial Checkpoints for each Graph.

<span id="page-8-0"></span>Logical Supervision Kind of online supervision of software that checks if the soft-

<span id="page-8-3"></span>Local Supervision Status Status that represents the current result of Alive Supervision,

<span id="page-8-2"></span>Supervised Entity A whole or part of a software component type which is included

<span id="page-8-5"></span>Supervision Mode An overall state of a microcontroller or virtual machine or state

<span id="page-8-1"></span>Health Indicator Health Indicator provides an evaluation metric of current system

<span id="page-8-4"></span>System Health Monitor(SHM) System Health Monitor is responsible for monitoring the health of

and any third party platforms.

<span id="page-8-7"></span>Local Health Monitor Local Health Monitor gathers health information of the platform on which it is deployed.

<span id="page-8-8"></span>Health Indicator Interface Health Indicator Interface is an interface used for communication

Performance The Performance rates the performance with respect to malfunc-

9 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

tioning behavior.

performance with regard to safety requirements.

of Health Indicators using a standardized service field.

code).

<span id="page-8-9"></span>Machine see [\[3\]](#page-10-3) AUTOSAR Glossary

vised Entity.

Platform Health Management [Health Monitoring](#page-7-1) for the Adaptive Platform

power.

SOTIF Safety Of The Intended Functionality [\[4\]](#page-10-4).

SE Supervised Entity.

ware (Supervised Entity or set of Supervised Entities) is executed in the sequence defined by the programmer (by the developed

Deadline Supervision and Logical Supervision of a single Super-

in the supervision. A Supervised Entity denotes a collection of Checkpoints within the corresponding software component type. A software component type can include zero, one or more Supervised Entities. A Supervised Entity may be instantiated multiple times, in which case each instance is independently supervised.

of a Function Group (in case of Adaptive Platform). Modes are mutually exclusive. A mode can be e.g. Startup, Shutdown, Low

a (Sub)-system. It provides Health Indicators that can be used for system wide error handling across several Classic, Adaptive

Reliability Reliability evaluates how much to trust the system due to uncer-

**Table 2.1: tab:Acronyms**

10 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

tainties.

<span id="page-10-0"></span>**3 Related documentation**

<span id="page-10-2"></span>[2] Requirements on Health Monitoring

AUTOSAR\_FO\_TR\_Glossary

<span id="page-10-5"></span>[5] Specification of Watchdog Manager

AUTOSAR\_CP\_SWS\_WatchdogManager

<span id="page-10-6"></span>[6] Specification of Platform Health Management

<span id="page-10-7"></span>[7] Explanation of System Health Monitoring

AUTOSAR\_AP\_SWS\_PlatformHealthManagement

AUTOSAR\_FO\_EXP\_SystemHealthMonitoring

AUTOSAR\_FO\_RS\_HealthMonitoring

<https://www.iso.org>

<https://www.iso.org>

<span id="page-10-3"></span>[3] Glossary

<span id="page-10-1"></span>[1] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

<span id="page-10-4"></span>[4] ISO/PAS 21448:2019 – Road vehicles – Safety of the intended functionality

11 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

<span id="page-11-0"></span>**4 Constraints and assumptions**

<span id="page-11-1"></span>**4.1 Limitations and conditions of use**

<span id="page-11-2"></span>**4.2 Applicability to car domains**

part of AUTOSAR.

No restrictions.

The logic for determination of [Health Indicator](#page-8-1) values is not standardized as a

12 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

[\[ASWS\\_HM\\_00074\]](#page-22-1) [\[ASWS\\_HM\\_00083\]](#page-23-2)

[\[ASWS\\_HM\\_00075\]](#page-23-3) [\[ASWS\\_HM\\_00079\]](#page-23-4)

[\[ASWS\\_HM\\_00252\]](#page-29-0) [\[ASWS\\_HM\\_00271\]](#page-28-1) [\[ASWS\\_HM\\_00273\]](#page-30-0) [\[ASWS\\_HM\\_00295\]](#page-29-1) [\[ASWS\\_HM\\_00296\]](#page-29-2) [\[ASWS\\_HM\\_00297\]](#page-30-1)

[\[ASWS\\_HM\\_00228\]](#page-25-1) [\[ASWS\\_HM\\_00229\]](#page-25-2) [\[ASWS\\_HM\\_00294\]](#page-25-3) [\[ASWS\\_HM\\_00299\]](#page-26-2)

[\[ASWS\\_HM\\_00074\]](#page-22-1) [\[ASWS\\_HM\\_00083\]](#page-23-2) [\[ASWS\\_HM\\_00098\]](#page-22-2) [\[ASWS\\_HM\\_00228\]](#page-25-1) [\[ASWS\\_HM\\_00229\]](#page-25-2) [\[ASWS\\_HM\\_00252\]](#page-29-0) [\[ASWS\\_HM\\_00271\]](#page-28-1) [\[ASWS\\_HM\\_00273\]](#page-30-0) [\[ASWS\\_HM\\_00294\]](#page-25-3) [\[ASWS\\_HM\\_00295\]](#page-29-1) [\[ASWS\\_HM\\_00296\]](#page-29-2) [\[ASWS\\_HM\\_00297\]](#page-30-1) [\[ASWS\\_HM\\_00299\]](#page-26-2) [\[ASWS\\_HM\\_00331\]](#page-30-2) [\[ASWS\\_HM\\_00354\]](#page-26-3) [\[ASWS\\_HM\\_00460\]](#page-16-2)

[\[ASWS\\_HM\\_00501\]](#page-32-0) [\[ASWS\\_HM\\_00513\]](#page-48-2)

[\[ASWS\\_HM\\_00503\]](#page-32-1) [\[ASWS\\_HM\\_00504\]](#page-32-3) [\[ASWS\\_HM\\_00505\]](#page-33-1) [\[ASWS\\_HM\\_00506\]](#page-34-1) [\[ASWS\\_HM\\_00509\]](#page-32-4) [\[ASWS\\_HM\\_00510\]](#page-48-1) [\[ASWS\\_HM\\_00511\]](#page-44-2) [\[ASWS\\_HM\\_00512\]](#page-48-3) [\[ASWS\\_HM\\_00513\]](#page-48-2) [\[ASWS\\_HM\\_00514\]](#page-49-0) [\[ASWS\\_HM\\_00515\]](#page-44-3) [\[ASWS\\_HM\\_00516\]](#page-45-0) [\[ASWS\\_HM\\_00517\]](#page-45-1) [\[ASWS\\_HM\\_00518\]](#page-45-2) [\[ASWS\\_HM\\_00519\]](#page-46-0) [\[ASWS\\_HM\\_00520\]](#page-46-1) [\[ASWS\\_HM\\_00521\]](#page-46-2) [\[ASWS\\_HM\\_00522\]](#page-47-2)

[\[ASWS\\_HM\\_00501\]](#page-32-0) [\[ASWS\\_HM\\_00504\]](#page-32-3)

[\[ASWS\\_HM\\_00504\]](#page-32-3) [\[ASWS\\_HM\\_00505\]](#page-33-1)

[\[ASWS\\_HM\\_00098\]](#page-22-2)

[\[ASWS\\_HM\\_00331\]](#page-30-2)

[\[ASWS\\_HM\\_00354\]](#page-26-3)

[\[ASWS\\_HM\\_00460\]](#page-16-2)

[\[ASWS\\_HM\\_00461\]](#page-16-3)

[\[ASWS\\_HM\\_00461\]](#page-16-3)

[\[ASWS\\_HM\\_00510\]](#page-48-1)

[\[ASWS\\_HM\\_00503\]](#page-32-1)

[\[ASWS\\_HM\\_00523\]](#page-47-3)

[\[ASWS\\_HM\\_00506\]](#page-34-1)

<span id="page-12-0"></span>**5 Requirements Tracing**

<span id="page-12-4"></span>**[RS\_HM\_09125]** Health Monitoring shall provide an

<span id="page-12-5"></span>**[RS\_HM\_09163]** Health Monitoring shall provide

<span id="page-12-7"></span>**[RS\_HM\_09222]** Health Monitoring shall provide a

<span id="page-12-6"></span>**[RS\_HM\_09235]** Health Monitoring shall provide a

<span id="page-12-1"></span>**[RS\_HM\_09242]** Health Monitoring shall support the

<span id="page-12-3"></span>**[RS\_HM\_09243]** Health Monitoring shall support the

<span id="page-12-14"></span>**[RS\_HM\_09300]** System Health Monitor shall transmit

<span id="page-12-8"></span>**[RS\_HM\_09301]** SHM shall receive relevant health

<span id="page-12-11"></span>**[RS\_HM\_09302]** Communication between SHM and

<span id="page-12-9"></span>**[RS\_HM\_09304]** SHM shall determine Health

Indicators.

<span id="page-12-12"></span>**[RS\_HM\_09305]** SHM should support redundancy concepts

<span id="page-12-13"></span>**[RS\_HM\_09308]** Communication between SHM

protected

service events

<span id="page-12-2"></span>**[RS\_HM\_09249]** Health Monitoring shall support

**Requirement Description Satisfied by**

configurable tolerances for detected errors and configurable delays of

Alive Supervision

error reactions.

Logical Supervision

Deadline Supervision

Supervised Entities.

supervision within and across Supervised Entities.

building safety-related systems.

Health Indicators as standardized

information from local health monitors

<span id="page-12-10"></span>**[RS\_HM\_09303]** SHM shall be platform agnostic [\[ASWS\\_HM\\_00501\]](#page-32-0) [\[ASWS\\_HM\\_00502\]](#page-32-2)

5

13 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

local health monitors shall be E2E

instances shall be E2E protected

supervision of concurrent and parallel

[\[ASWS\\_HM\\_00502\]](#page-32-2) [\[ASWS\\_HM\\_00509\]](#page-32-4)

[\[ASWS\\_HM\\_00509\]](#page-32-4)

4

**Table 5.1: Requirements Tracing**

14 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

**Requirement Description Satisfied by**

and local health monitors shall be used for aliveness checks

instances shall be used for aliveness

<span id="page-13-0"></span>**[RS\_HM\_09309]** Cyclic communication between SHM

<span id="page-13-1"></span>**[RS\_HM\_09310]** Cyclic communication between SHM

checks

<span id="page-14-0"></span>**6 Functional specification**

This section presents black-box functional overview of the [Health Monitoring](#page-7-1). It

The [Health Monitoring](#page-7-1) supervises the execution of a configurable number of [Su](#page-8-2)[pervised Entitys](#page-8-2) and it also supervises their [Health Status](#page-7-6). When it detects a violation of the configured temporal and/or logical constraints on program execution or a violation of the configured health constraints, it triggers the appropriate error handlers. [Health Monitoring](#page-7-1) controls also the Watchdogs correspondingly, see Figure

<span id="page-14-3"></span>**Figure 6.1: Scope of [Health Monitoring](#page-7-1)**

The [Health Monitoring](#page-7-1) function can be split as a daisy chain. Each [Health Mon](#page-7-1)[itoring](#page-7-1) instance has the same interface to [Supervised Entitys](#page-8-2), Error handling and Watchdog. In addition, the interface between the instances of [Health Moni](#page-7-1)[toring](#page-7-1) is standardized as well - it carries the results of [Health Monitoring](#page-7-1) as well as "raw data" (Checkpoint IDs, Health Status together with necessary context information). Each instance adds some context-specific data to [Checkpoints](#page-7-3) (e.g.

In the example below (Figure [6.2\)](#page-15-1), there are three instances of [Health Monitoring](#page-7-1),

15 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

does not define any requirements nor details on the functionality.

<span id="page-14-1"></span>**6.1 Functional Overview**

<span id="page-14-2"></span>**6.1.1 Functional Interfaces**

[6.1.](#page-14-3)

process/task id).

each having different usage scenarios.

<span id="page-15-1"></span>**Figure 6.2: Scope of [Health Monitoring](#page-7-1) Daisy Chain example**

• The first instance is typically the same process/executable/application as the

• Further instance(s) can be realized as services/daemons on the microcontroller

A [SystemHealthMonitor](#page-8-4) is responsible for combining health information of different platforms and calculate [Health Indicator](#page-8-1)s on different abstraction levels. These [Health Indicator](#page-8-1)s can then be used within the platform for stabilizing the system or enhancing services with some kind of Health of Service. The [SystemHealthMon](#page-8-4)[itor](#page-8-4) is defined as a platform agnostic component which could be deployed anywhere

<span id="page-15-0"></span>**6.1.2 Basic concepts - [Supervised Entitys](#page-8-2), [Checkpoints](#page-7-3), [Graphs](#page-7-7), [Super-](#page-8-5)**

The [Health Monitoring](#page-7-1) supervises the execution of software. The logical units of supervision are [Checkpoints](#page-7-3) that belong to [Supervised Entitys](#page-8-2). There is no fixed relationship between [Supervised Entitys](#page-8-2) and the architectural building blocks software, but typically a [Supervised Entity](#page-8-2) may represent one software

The [Checkpoints](#page-7-3) and Transitions between the [Checkpoints](#page-7-3) form a Graph. The [Checkpoints](#page-7-3) of a graph can belong to the same [Supervised Entity](#page-8-2) or to different

16 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

The data exchanged between [Health Monitoring](#page-7-1) instances is configurable.

These are known use cases for [Health Monitoring](#page-7-1) instances:

• Further or final instance can be realized on a remote machine.

[Supervised Entity](#page-8-2).

in the system.

component.

**[vision Mode](#page-8-5)**

[Supervised Entitys](#page-8-2).

<span id="page-16-2"></span>**[ASWS\_HM\_00460]**

<span id="page-16-3"></span>**[ASWS\_HM\_00461]**

[pervision](#page-7-4).

*Upstream requirements:* [RS\\_HM\\_09242,](#page-12-1) [RS\\_HM\\_09249](#page-12-2)

*Upstream requirements:* [RS\\_HM\\_09243,](#page-12-3) [RS\\_HM\\_09249](#page-12-2)

[Entitys](#page-8-2) preempeted by other [Supervised Entitys](#page-8-2).c

a complex and large configuration of the [Health Monitoring](#page-7-1).

<span id="page-16-0"></span>**6.1.3 Execution of Supervision Functions**

functions can be invoked independently.

<span id="page-16-1"></span>**6.1.3.1 [Alive Supervision](#page-7-2)**

same or different [Supervised Entitys](#page-8-2).c

dThe [Health Monitoring](#page-7-1) shall supervise graphs with checkpoints belonging to the

dThe [Health Monitoring](#page-7-1) shall simultaneously supervise graphs of [Supervised](#page-8-2)

A [Graph](#page-7-7) may have one or more initial [Checkpoints](#page-7-3) and one or more final [Check](#page-7-3)[points](#page-7-3). Any sequence of starting with any [Initial Checkpoint](#page-8-6) and finishing with any [Final Checkpoint](#page-7-8) is correct (assuming that the checkpoints belong to the same

At runtime, [Health Monitoring](#page-7-1) verifies if the configured Graphs are executed. This is called [Logical Supervision](#page-8-0). [Health Monitoring](#page-7-1) verifies also the timing of [Checkpoints](#page-7-3) and Transitions. The mechanism for periodic [Checkpoints](#page-7-3) is called [Alive Supervision](#page-7-2) and for aperiodic [Checkpoints](#page-7-3) it is called [Deadline Su-](#page-7-4)

The granularity of [Checkpoints](#page-7-3) is not fixed by the [Health Monitoring](#page-7-1). Few coarse-grained [Checkpoints](#page-7-3) limit the detection abilities of the [Health Monitor](#page-7-1)[ing](#page-7-1). For example, for an application with only one [Checkpoint](#page-7-3) the [Health Moni](#page-7-1)[toring](#page-7-1) is only capable of detecting that this application (or one part of this application) is cyclically running and check the timing constraints. In contrast, if that application has [Checkpoints](#page-7-3) at each block and branch, the [Health Monitoring](#page-7-1) may also detect failures in the control flow of that application. Fine granularity of [Checkpoints](#page-7-3) causes

[Health Monitoring](#page-7-1) allows the definition of different [Supervision Mode](#page-8-5)s. Different behavior of supervision functions can be configured for each [Supervision Mode](#page-8-5).

[Health Monitoring](#page-7-1) offers [Alive Supervision](#page-7-2), [Deadline Supervision](#page-7-4), [Logical Supervision](#page-8-0) and [Health Channel Supervision](#page-7-9). All supervision

Periodic [Supervised Entitys](#page-8-2) have constraints on the number of times they are ex[e](#page-7-1)cuted within a given time span. By means of [Alive Supervision](#page-7-2), The [Health](#page-7-1)

17 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

[Graph](#page-7-7)). After the final [Checkpoint](#page-7-3), any initial [Checkpoint](#page-7-3) can be reported.

[Monitoring](#page-7-1) checks periodically if the [Checkpoints](#page-7-3) of a [Supervised Entity](#page-8-2) have been reached within the given limits. This means that [Health Monitoring](#page-7-1)

Non-cyclic [Supervised Entitys](#page-8-2) have individual constraints on the timing between two [Checkpoints](#page-7-3). By means of [Deadline Supervision](#page-7-4), [Health Monitoring](#page-7-1) checks the time span of transitions between two Checkpoints (one Source Checkpoint and one Target Checkpoint) of a Supervised Entity (for detection of early arrivals and delays), and elapsed time after the Source Checkpoints (for detection of timeouts). This means that [Health Monitoring](#page-7-1) checks if some steps in a [Supervised Entity](#page-8-2)

[Logical Supervision](#page-8-0) is a fundamental technique for checking the correct execution of embedded system software. Please refer to the safety standards (IEC 61508 or ISO26262) when [Logical Supervision](#page-8-0) is required. [Logical Supervision](#page-8-0) focuses on control flow errors, which cause a divergence from the valid (i.e. coded/ compiled) program sequence during the error-free execution of the application. An incorrect control flow occurs if one or more program instructions are processed either in the incorrect sequence or are not even processed at all. Control flow errors can lead

For the control flow graph this implies that every time the [Supervised Entity](#page-8-2) reports a new [Checkpoint](#page-7-3), it must be verified that there is a Transition configured be-

Based on the results of the Alive, Deadline and Logical supervision Functions, the Cumulative Supervision Status is calculated. Each status is determined by a state machine. For details of the state machine, please refer the specification in the corre-

In case of Classic Platform, the [Local Supervision Status](#page-8-3) is calculated for each [Supervised Entity](#page-8-2) and a [Global Supervision Status](#page-7-10) is calculated based

In case of Adaptive Platform, the [Elementary Supervision Status](#page-7-5) is calculated for each Alive, Deadline and Logical supervision. The [Global Supervision Sta](#page-7-10)[tus](#page-7-10) is calculated based on the [Elementary Supervision Status](#page-7-5) of all Super-

18 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

checks if a [Supervised Entity](#page-8-2) is run not too frequently or not too rarely.

take a time that is within the configured minimum and maximum limits.

to data corruption, microcontroller resets, or fail-silence violations.

on the [Local Supervision Status](#page-8-3) of all Supervised Entities.

tween the previous [Checkpoint](#page-7-3) and the reported one.

<span id="page-17-2"></span>**6.1.4 Determination of Supervision Status**

sponding platform ([\[5\]](#page-10-5) and [\[6\]](#page-10-6)).

<span id="page-17-0"></span>**6.1.3.2 [Deadline Supervision](#page-7-4)**

<span id="page-17-1"></span>**6.1.3.3 [Logical Supervision](#page-8-0)**

visions (Alive, Deadline and Logical) mapped to a Global Supervision. There can be multiple Global Supervisions and therefore a [Global Supervision Status](#page-7-10) may

Based on the results of supervision functions, [Health Monitoring](#page-7-1) determines the

[Health Monitoring](#page-7-1) controls the hardware watchdog. When the [Supervised En](#page-8-2)[titys](#page-8-2) are not correctly evaluated due to a programming error or memory failure in the watchdog protocol itself, it may still happen that the watchdog protocol erroneously sets the triggering condition and no watchdog reset will be caused. Therefore, it may be needed to use [Supervised Entitys](#page-8-2) and [Checkpoints](#page-7-3) (or some other internal supervision mechanism) within watchdog protocol itself, while avoiding recursion in

Depending on the [Local Supervision Status](#page-8-3) of each [Supervised Entity](#page-8-2) and on the [Global Supervision Status](#page-7-10), the [Health Monitoring](#page-7-1) initiates mechanisms to recover from supervision failures. These range from notifying a central

The behavior of [Health Monitoring](#page-7-1) is mode-dependent (see description of super-

19 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

not aggregate all [Elementary Supervision Status](#page-7-5)es.

<span id="page-18-0"></span>**6.1.4.1 Rule Pocessing**

corresponding reaction.

watchdog protocol.

<span id="page-18-2"></span>**6.1.4.3 Error Handling**

error handler to a global reset of the ECU.

The [Health Monitoring](#page-7-1) has the following logical steps:

1. Execution of all Supervision Functions - see [6.2](#page-19-0)

2. Determination of Supervision Status - see [6.1.4](#page-17-2)

3. Determination of Actions - see [6.1.4.1,](#page-18-0) [6.1.4.2](#page-18-1) and [6.1.4.3](#page-18-2)

<span id="page-18-3"></span>**6.1.5 Functional Decomposition**

vision mode in [6.1.2](#page-15-0) and [\[2\]](#page-10-2)).

<span id="page-18-1"></span>**6.1.4.2 Watchdog Control**

<span id="page-19-1"></span>**Figure 6.3: Main functions of [Health Monitoring](#page-7-1)**

<span id="page-19-0"></span>**6.2 Execution of Supervision Functions and Determination of Su-**

[Supervised Entitys](#page-8-2) are the units of supervision for the [Health Monitoring](#page-7-1). Each [Supervised Entitys](#page-8-2) ([SupervisedEntity](#page-40-2)) can be supervised by a different

Each of three Supervision Functions results with a list of Results of Supervision Function for each [Supervised Entity](#page-8-2) ([SupervisedEntity](#page-40-2)) (highlighted in Blue on

20 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

The following three supervision functions are executed at this stage:

Figure [6.3\)](#page-19-1), where each Result is either correct or incorrect.

**pervision Results**

supervision function or a combination of them.

• [Alive Supervision](#page-7-2) (see [6.2.1\)](#page-20-0)

• [Deadline Supervision](#page-7-4) (see [6.2.2\)](#page-23-0)

• [Logical Supervision](#page-8-0) (see [6.2.3\)](#page-26-0)

At [Health Monitoring](#page-7-1) initialization, all the Results are set to correct. This means that for every [Supervised Entity](#page-8-2) ([SupervisedEntity](#page-40-2)) there are three partial results (one from [Alive Supervision](#page-7-2), one from [Deadline Supervision](#page-7-4) and one

In a given mode, each [Supervised Entity](#page-8-2) ([SupervisedEntity](#page-40-2)) may have zero, one or more [Alive Supervisions](#page-7-2) ([AliveSupervision](#page-41-2)), each having one correc-

In a given mode, each [Supervised Entity](#page-8-2) ([SupervisedEntity](#page-40-2)) may have zero, one or more [Deadline Supervision](#page-7-4)s ([DeadlineSupervision](#page-42-2)), each having

In a given mode, each [Supervised Entity](#page-8-2) ([SupervisedEntity](#page-40-2)) may have zero, one or more [Logical Supervision](#page-8-0)s ([LogicalSupervision](#page-42-3)) (i.e. graphs) con-

In case there are zero active supervisions in a given mode, then Health Monitoring

The [Alive Supervision](#page-7-2) ([AliveSupervision](#page-41-2)) offers a mechanism to periodically check the execution reliability of one or several [Supervised Entitys](#page-8-2). This mechanism supports a check of cyclic timing constraints of independent [Supervised En-](#page-8-2)

To provide [Alive Supervision](#page-7-2) ([AliveSupervision](#page-41-2)), the [Checkpoint](#page-7-3)s and their timing constraints need to be configured. The simplest configuration for [AliveSupervision](#page-41-2) is one [Checkpoint](#page-7-3) without any Transitions, as shown in Figure

21 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

sees no EXPIRED local stati, so the watchdog trigger condition can be invoked.

from [Logical Supervision](#page-8-0)).

one correct/incorrect result.

<span id="page-20-0"></span>**6.2.1 [Alive Supervision](#page-7-2)**

[titys](#page-8-2).

[6.4\)](#page-21-0)

figured, each having one correct/incorrect result.

<span id="page-20-1"></span>**6.2.1.1 [Alive Supervision](#page-7-2) Configuration**

t/incorrect result.

<span id="page-21-0"></span>**Figure 6.4: Simplest [Alive Supervision](#page-7-2) [Checkpoint](#page-7-3) Configuration for a given Super-**

Moreover, it is also possible to have more than one [Checkpoint](#page-7-3) as shown in Figure

<span id="page-21-1"></span>**Figure 6.5: Multiple [Checkpoints](#page-7-3) for [Alive Supervision](#page-7-2) in one [SupervisedEntity](#page-40-2)**

Each [Checkpoint](#page-7-3) can have its own set of [AliveSupervision](#page-41-2) Parameters. Transitions are not used by [AliveSupervision](#page-41-2). Although each [Checkpoint](#page-7-3) has its own parameters, it is the [SupervisedEntity](#page-40-2) for which status is determined based on the

The parameters of the [AliveSupervision](#page-41-2) depend on the [Supervision Mode](#page-8-5) and are defined per [Checkpoint](#page-7-3) (and not globally for the whole [SupervisedEntity](#page-40-2)).

22 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

**vision Mode**

**for a given Supervision Mode**

frequency of [Checkpoint](#page-7-3)s.

[6.5\)](#page-21-1)

None, some, or all of the[Checkpoint](#page-7-3)s of a [SupervisedEntity](#page-40-2) can be configured for [AliveSupervision](#page-41-2) in a given Mode. Moreover, in each Mode the [AliveSuper-](#page-41-2)

The [ExpectedAliveIndications](#page-41-3) (EAI) specifies the amount of expected alive indications from a given [Checkpoint](#page-7-3), within a fixed period of supervision cycles. The

An acceptable negative variation ([MinMargin](#page-41-5)) and acceptable positive variation ([Max-](#page-41-6)

The [Health Monitoring](#page-7-1) has to support a configurable amount of independent [Su-](#page-8-2)

To send an Alive Indication, a [Supervised Entity](#page-8-2) ([SupervisedEntity](#page-40-2)) invokes the function [ReportCheckpoint](#page-36-6), which results with incrementation of an Alive

The periodic examination of the Counter of each [Checkpoint](#page-7-3) of a [SupervisedEn-](#page-40-2)

The Alive Reference Cycle (see [AliveReferenceCycle](#page-41-4)) is the property of an

dThe Health Monitoring shall perform for each [Alive Supervision](#page-7-2) ([AliveSu](#page-41-2)[pervision](#page-41-2)) configured in the active Mode, the examination of the Alive Counter of each [Checkpoint](#page-7-3) of the [SupervisedEntity](#page-40-2). The examination shall be done at the period [AliveReferenceCycle](#page-41-4) of the corresponding [Alive Supervision](#page-7-2) [\(](#page-41-2)

dThe Health Monitoring shall examine an Alive Counter by checking if it is within the allowed tolerance (Expected - Min Margin; Expected + Max Margin) (see [Ex-](#page-41-3)

If any [Checkpoint](#page-7-3) of a [SupervisedEntity](#page-40-2) fails the examination, then the result of [Alive Supervision](#page-7-2) at this [AliveReferenceCycle](#page-41-4) for the [SupervisedEntity](#page-40-2)

23 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

[tity](#page-40-2) by the Health Monitoring happens at every [AliveReferenceCycle](#page-41-4).

[AliveSupervision](#page-41-2) of a [Checkpoint](#page-7-3) in a given [Supervision Mode](#page-8-5).

[vision](#page-41-2) options of [Checkpoint](#page-7-3)s can be different.

period length is defined by [AliveReferenceCycle](#page-41-4).

<span id="page-22-0"></span>**6.2.1.2 [Alive Supervision](#page-7-2) Algorithm**

*Upstream requirements:* [RS\\_HM\\_09125,](#page-12-4) [RS\\_HM\\_09249](#page-12-2)

*Upstream requirements:* [RS\\_HM\\_09125,](#page-12-4) [RS\\_HM\\_09249](#page-12-2)

is set to incorrect. Otherwise, it is set to correct.

[pectedAliveIndications](#page-41-3), [MinMargin](#page-41-5), [MaxMargin](#page-41-6)).c

[Margin](#page-41-6)) can be configured.

Counter for the [Checkpoint](#page-7-3).

<span id="page-22-2"></span>**[ASWS\_HM\_00098]**

[AliveSupervision](#page-41-2)).c

<span id="page-22-1"></span>**[ASWS\_HM\_00074]**

[pervised Entitys](#page-8-2).

<span id="page-23-3"></span>**[ASWS\_HM\_00075]**

<span id="page-23-4"></span>**[ASWS\_HM\_00079]**

mented unless it is zero.c

[Supervision Mode](#page-8-5).

<span id="page-23-2"></span>**[ASWS\_HM\_00083]**

*Upstream requirements:* [RS\\_HM\\_09163](#page-12-5)

*Upstream requirements:* [RS\\_HM\\_09163](#page-12-5)

*Upstream requirements:* [RS\\_HM\\_09125,](#page-12-4) [RS\\_HM\\_09249](#page-12-2)

<span id="page-23-1"></span>**6.2.2.1 [Deadline Supervision](#page-7-4) Configuration**

defined in the current [Supervision Mode](#page-8-5).c

<span id="page-23-0"></span>**6.2.2 [Deadline Supervision](#page-7-4)**

dOn examination of the Alive Counter, if the result of Alive Supervision is determined to be incorrect then, counter for failed alive supervision reference cycles shall be incremented unless it exceeds (is not greater than) configured Failure Tolerance (see

dOn examination of the Alive Counter, if the result of Alive Supervision is determined to be correct then, counter for failed alive supervision reference cycles shall be decre-

Health Monitoring only checks the Checkpoints that are configured for the current

dThe Health Monitoring shall not perform the examination of the Alive Counter of a [Checkpoint](#page-7-3) if no corresponding [Alive Supervision](#page-7-2) ([AliveSupervision](#page-41-2)) is

[Deadline Supervision](#page-7-4) ([DeadlineSupervision](#page-42-2)) checks the timing constraints of non-cyclic [Supervised Entitys](#page-8-2). In these [Supervised Entitys](#page-8-2), a certain event happens and a following event happens within a given time span. This time

For every [DeadlineSupervision](#page-42-2), two [Checkpoint](#page-7-3)s connected by a Transition are configured. The Deadline is attached to the Transition from the Source [Checkpoint](#page-7-3) to the Target [Checkpoint](#page-7-3). The simplest [DeadlineSupervision](#page-42-2) configuration con-

24 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

span can have a maximum and minimum deadline (time window).

tains two [Checkpoint](#page-7-3)s and one Transition, as shown in Figure [6.6\)](#page-24-0)

configuration parameter [FailedReferenceCyclesTolerance](#page-41-7)).c

<span id="page-24-0"></span>**Figure 6.6: Simplest [Deadline Supervision](#page-7-4) Configuration for a given Supervision**

More than one Transition can be defined in a [SupervisedEntity](#page-40-2). The Transitions and the [Checkpoint](#page-7-3)s do not have to form a closed graph. Since only the Source and the Target [Checkpoint](#page-7-3)s are considered by this Supervision Function, there can be independent graphs, as shown in Figure [6.7\)](#page-24-1). Moreover, the [Checkpoint](#page-7-3)s can be

<span id="page-24-1"></span>**Figure 6.7: Multiple Transitions for [Deadline Supervision](#page-7-4) in one [Supervised En-](#page-8-2)**

The configuration of [DeadlineSupervision](#page-42-2) is similar to the one of [AliveSuper-](#page-41-2)

25 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

**Mode**

chained.

[vision](#page-41-2).

**[tity](#page-8-2) for a given Supervision Mode**

The parameters of the [Deadline Supervision](#page-7-4) (see [DeadlineSupervision](#page-42-2)) depend on the Supervision Mode ([ModeDependentSettings](#page-41-8)) and are defined for per a set of two [Checkpoint](#page-7-3)s. None, some, or all of the [Checkpoint](#page-7-3)s of a [Super-](#page-40-2)

A [DeadlineSupervision](#page-42-2) is defined as a set of Transitions with time constraints. A Transition is defined as two references to two [Checkpoint](#page-7-3)s, called Source [Check](#page-7-3)[point](#page-7-3) and Target [Checkpoint](#page-7-3) (see [DeadlineSupervision](#page-42-2)). A Transition has min-

When a Source [Checkpoint](#page-7-3) (i.e. the Source [Checkpoint](#page-7-3) referenced by the [CheckpointTransition](#page-42-6), see [DeadlineSupervision](#page-42-2)) or a Target [Checkpoint](#page-7-3) is reached, a [SupervisedEntity](#page-40-2) invokes the function [ReportCheckpoint](#page-36-6), which will calculate the time expired between the Source Checkpoint and the Target Check-

The calculation is performed either at the occurrence of the Target [Checkpoint](#page-7-3) or at the moment the elapsed time after Source [Checkpoint](#page-7-3) is above the maximum limit [\(](#page-42-5)

dIf the time difference between the Target [Checkpoint](#page-7-3) and the Source [Checkpoint](#page-7-3) is not within the minimum and the maximum limits (that is, the time difference is either less than [MinDeadline](#page-42-4) or greater than [MaxDeadline](#page-42-5)), then the result of [Deadline-](#page-42-2)[Supervision](#page-42-2) for this [SupervisedEntity](#page-40-2) shall be defined as incorrect. Otherwise,

dIf the Target [Checkpoint](#page-7-3) is not reached even though the time since reaching the Source Checkpoint has crossed the maximum limit (that is, the time elapsed since reaching Source Checkpoint is greater than [MaxDeadline](#page-42-5)), then the result of [Dead](#page-42-2)[lineSupervision](#page-42-2) for this [SupervisedEntity](#page-40-2) shall be defined as incorrect.c

dWhen a given Source [Checkpoint](#page-7-3) is reached two or more times on or before the expiration of the maximum limit without reaching the corresponding Target [Checkpoint](#page-7-3), this shall be considered as an error and the result of the [DeadlineSupervision](#page-42-2) for

26 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

[visedEntity](#page-40-2) can be configured for [DeadlineSupervision](#page-42-2) in a given Mode.

imum and maximum time [MinDeadline](#page-42-4), [MaxDeadline](#page-42-5).

<span id="page-25-0"></span>**6.2.2.2 [Deadline Supervision](#page-7-4) Algorithm**

*Upstream requirements:* [RS\\_HM\\_09235,](#page-12-6) [RS\\_HM\\_09249](#page-12-2)

*Upstream requirements:* [RS\\_HM\\_09235,](#page-12-6) [RS\\_HM\\_09249](#page-12-2)

*Upstream requirements:* [RS\\_HM\\_09235,](#page-12-6) [RS\\_HM\\_09249](#page-12-2)

this [SupervisedEntity](#page-40-2) shall be considered as incorrect.c

point.

[MaxDeadline](#page-42-5)).

<span id="page-25-3"></span>**[ASWS\_HM\_00294]**

<span id="page-25-1"></span>**[ASWS\_HM\_00228]**

<span id="page-25-2"></span>**[ASWS\_HM\_00229]**

it shall be defined as correct.c

<span id="page-26-3"></span>**[ASWS\_HM\_00354]**

for the Supervised Entity.c

<span id="page-26-2"></span>**[ASWS\_HM\_00299]**

the correct sequence.

are not possible.

<span id="page-26-0"></span>**6.2.3 [Logical Supervision](#page-8-0)**

[LogicalSupervision](#page-42-3) container.

*Upstream requirements:* [RS\\_HM\\_09235,](#page-12-6) [RS\\_HM\\_09249](#page-12-2)

*Upstream requirements:* [RS\\_HM\\_09235,](#page-12-6) [RS\\_HM\\_09249](#page-12-2)

<span id="page-26-1"></span>**6.2.3.1 [Logical Supervision](#page-8-0) Configuration**

which contains the [Checkpoint](#page-7-3)s CP0-0 to CP0-6.

dWhen a given Target [Checkpoint](#page-7-3) is reached before the occurrence of the corresponding Source [Checkpoint](#page-7-3), the function ReportCheckpoint [SWS\_HM\_00447] shall ignore this [Checkpoint](#page-7-3) and not update the result of the Deadline Supervision

This means also that it is not considered as an error by [DeadlineSupervision](#page-42-2) if a

dFor any reported [Checkpoint](#page-7-3) that is neither a Source [Checkpoint](#page-7-3) nor a Target [Checkpoint](#page-7-3) , the function [ReportCheckpoint](#page-36-6) shall ignore this [Checkpoint](#page-7-3) and

[Logical Supervision](#page-8-0) checks if the code of [Supervised Entitys](#page-8-2) is executed in

For every [Logical Supervision](#page-8-0) ([LogicalSupervision](#page-42-3)), there is a [Graph](#page-7-7) of [Checkpoint](#page-7-3)s connected by Transitions. The [Graph](#page-7-7) abstracts the behavior of the [SupervisedEntity](#page-40-2). There is a 1 to 1 correspondance between a [Graph](#page-7-7) and the

In addition, a [Checkpoint](#page-7-3) shall belong to maximum one [Graph](#page-7-7), overlapping [Graph](#page-7-7)

As an example for a [SupervisedEntity](#page-40-2), let us consider the following code fragment,

27 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

not update the result of the Deadline Supervision for the Supervised Entity.c

given Target [Checkpoint](#page-7-3) is reached several times in a sequence.

**Figure 6.8: Example of [Checkpoints](#page-7-3)**

<span id="page-27-0"></span>**Figure 6.9: Example Control Flow Graph**

A more abstract view of the [SupervisedEntity](#page-40-2) is given by the [Graph](#page-7-7) shown in Figure [6.10\)](#page-28-2), where the [Checkpoint](#page-7-3) CP0-1 represents the complete while loop.

28 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

This [SupervisedEntity](#page-40-2) can be represented by the [Graph](#page-7-7) shown in Figure [6.9.](#page-27-0)

<span id="page-28-2"></span>**Figure 6.10: Abstracted Example Control Flow Graph**

In a [Graph](#page-7-7)s, [Checkpoint](#page-7-3)s can belong to the same [SupervisedEntity](#page-40-2) or to different [Supervised Entitys](#page-8-2), no restriction is imposed. The transitions between

The parameters of the [Graph](#page-7-7)s (see [LogicalSupervision](#page-42-3)) are the Transitions that are contained in a Supervision Mode (see [ModeDependentSettings](#page-41-8)). Each Transition connects two [Checkpoint](#page-7-3)s. The [Checkpoint](#page-7-3)s exist irrespective if they are

Immediately after initialization of the Health Monitoring, there has not yet been a [Checkpoint](#page-7-3) reported, i.e. all the [Supervised Entitys](#page-8-2) are passive. Each [Graph](#page-7-7)

Each [Graph](#page-7-7) represents one [LogicalSupervision](#page-42-3), but it may spans across possibly several [Supervised Entitys](#page-8-2). Assuming N [Graph](#page-7-7)s that cross a [Supervised En](#page-8-2)[tity](#page-8-2), this implies N results from the [LogicalSupervision](#page-42-3) for the [SupervisedEn-](#page-40-2)

dThe [Health Monitoring](#page-7-1) shall mantain the activity status of each [Graph](#page-7-7).c

29 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

[Checkpoint](#page-7-3)s in a [Graph](#page-7-7) are dependent on the Supervision Mode.

connected by any transitions.

is considered as inactive.

<span id="page-28-1"></span>**[ASWS\_HM\_00271]**

[tity](#page-40-2)

<span id="page-28-0"></span>**6.2.3.2 [Logical Supervision](#page-8-0) Algorithm**

*Upstream requirements:* [RS\\_HM\\_09222,](#page-12-7) [RS\\_HM\\_09249](#page-12-2)

<span id="page-29-2"></span>**[ASWS\_HM\_00296]**

<span id="page-29-1"></span>**[ASWS\_HM\_00295]**

[Checkpoint](#page-7-3) belongs.c

[Checkpoint](#page-7-3) is allowed.

<span id="page-29-0"></span>**[ASWS\_HM\_00252]**

rithm.

*Upstream requirements:* [RS\\_HM\\_09222,](#page-12-7) [RS\\_HM\\_09249](#page-12-2)

*Upstream requirements:* [RS\\_HM\\_09222,](#page-12-7) [RS\\_HM\\_09249](#page-12-2)

*Upstream requirements:* [RS\\_HM\\_09222,](#page-12-7) [RS\\_HM\\_09249](#page-12-2)

to a [Graph](#page-7-7) is a correct one by the following checks:

were called in the right sequence, then:

previously called in a wrong sequence):

1. If the [Graph](#page-7-7) of the reported [Checkpoint](#page-7-3) is inactive, then:

of the reported [Checkpoint](#page-7-3) is correct, otherwise incorrect.

[Checkpoint](#page-7-3)s with which a [Graph](#page-7-7) can start.

dAt the initialization, the Health Monitoring shall consider each [Graph](#page-7-7) as inactive.c

Each [Graph](#page-7-7) may have one or more Initial [Checkpoint](#page-7-3)s. Initial [Checkpoint](#page-7-3)s are

To notify reaching a [Checkpoint](#page-7-3), a [SupervisedEntity](#page-40-2) invokes the function [Re](#page-36-6)[portCheckpoint](#page-36-6), which results with execution of [Logical Supervision](#page-8-0) algo-

Because a [Checkpoint](#page-7-3) can belong to only one [Graph](#page-7-7), the function [ReportCheck-](#page-36-6)

dThe function [ReportCheckpoint](#page-36-6) shall identify to which one [Graph](#page-7-7) a reached

If a [Graph](#page-7-7) is active, the function [ReportCheckpoint](#page-36-6) checks for each new [Check](#page-7-3)[point](#page-7-3) if the Transition between the stored [Checkpoint](#page-7-3) and the newly reported

dThe function [ReportCheckpoint](#page-36-6) shall verify if the reported [Checkpoint](#page-7-3) belonging

a. If the [Checkpoint](#page-7-3) is an Initial [Checkpoint](#page-7-3) (see [LogicalSupervision](#page-42-3)), then the result of this [Logical Supervision](#page-8-0) within the [SupervisedEntity](#page-40-2)

2. Else if the [Graph](#page-7-7) is active and all previously called Checkpoints of this [Graph](#page-7-7)

3. Else (i.e. the [Graph](#page-7-7) is active, but at least one Checkpoint in this [Graph](#page-7-7) was

30 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

a. The result of this Logical Supervision of the Supervised Entity keeps incorrect.

a. If the reported [Checkpoint](#page-7-3) is a successor of the stored [Checkpoint](#page-7-3) within the [Graph](#page-7-7) of the reported [Checkpoint](#page-7-3) (this means there is a Transition with [Source](#page-42-7) and [Target](#page-42-8)), then the result of this [Logical Supervision](#page-8-0) for [Su](#page-40-2)[pervisedEntity](#page-40-2) of the reported [Checkpoint](#page-7-3) is correct, otherwise incorrect.

[point](#page-36-6) is able to identify to which [Graph](#page-7-7) a [Checkpoint](#page-7-3) belongs.

The above requirement means that in case of an incorrect transition, the [Su](#page-40-2)[pervisedEntity](#page-40-2) that is considered as erroneous is the one that reported the

If a [Checkpoint](#page-7-3) is one of the initial [Checkpoint](#page-7-3)s of a [Graph](#page-7-7), then the [Graph](#page-7-7) is set

Note that if a [Graph](#page-7-7) contains multiple initial [Checkpoint](#page-7-3)s, either of them are allowed to be entered when the [Graph](#page-7-7) is inactive: when an initial Checkpoint is reported, the corresponding [Graph](#page-7-7) becomes active, so another initial Checkpoint is allowed only if a Transition is configured from the first Checkpoint to the second one as a [Graph](#page-7-7) can

dIf the result of the [Logical Supervision](#page-8-0) triggered by [ReportCheckpoint](#page-36-6) is correct and the [Checkpoint](#page-7-3) is defined as a final one, then the function [ReportCheck](#page-36-6)[point](#page-36-6) shall set [Graph](#page-7-7) as inactive. After a final checkpoint, only initial checkpoints are

dFor any reported [Checkpoint](#page-7-3) that does not belong to any [Graph](#page-7-7), the function [ReportCheckpoint](#page-36-6) shall ignore it and not update the result of the [Logical Su-](#page-8-0)

This is because the checkpoint may be used by other Supervision Functions (Alive or

dIf the function [ReportCheckpoint](#page-36-6) determines that the result of the [Logical Su](#page-8-0)[pervision](#page-8-0) for the given [Checkpoint](#page-7-3) is true, and the [Checkpoint](#page-7-3) is the initial one (see [LogicalSupervision](#page-42-3)), then the [Graph](#page-7-7) corresponding to the [Checkpoint](#page-7-3)

31 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

incorrect [Checkpoint](#page-7-3).

have only one active checkpoint at a specific time.

*Upstream requirements:* [RS\\_HM\\_09222,](#page-12-7) [RS\\_HM\\_09249](#page-12-2)

*Upstream requirements:* [RS\\_HM\\_09222,](#page-12-7) [RS\\_HM\\_09249](#page-12-2)

*Upstream requirements:* [RS\\_HM\\_09222,](#page-12-7) [RS\\_HM\\_09249](#page-12-2)

[pervision](#page-8-0) for the [SupervisedEntity](#page-40-2).c

c

as active.

possible.c

Deadline).

<span id="page-30-2"></span>**[ASWS\_HM\_00331]**

<span id="page-30-1"></span>**[ASWS\_HM\_00297]**

<span id="page-30-0"></span>**[ASWS\_HM\_00273]**

shall be considered as active.c

<span id="page-31-0"></span>**6.3 System Health Monitoring**

third-party platforms.

The previous chapters described Health Monitoring on platform level. In a distributed system using different platforms AP, CP, Non-AUTOSAR, a global monitor is necessary

A standardized format for [Health Indicator](#page-8-1) will be introduced for sharing health information of platforms, features, domains or even vehicles. These [Health Indi](#page-8-1)[cator](#page-8-1) can either be used for platform level recovery actions, or to enhance services

Abstract interfaces for System Health Monitor to local health monitors shall be specified, allowing platform agnostic health management of several Adaptive, Classic and

The [SystemHealthMonitor](#page-8-4) is intended for platform agnostic safety monitoring. For this reason the [SystemHealthMonitor](#page-8-4) is introduced as an abstract component according to AUTOSAR\_TPS\_AbstractPlatformSpecification. A [SystemHealthMoni](#page-8-4)[tor](#page-8-4) gathers health information of abstract [LocalHealthMonitors](#page-8-7). These [Local-](#page-8-7)[HealthMonitors](#page-8-7) are deployed on platform level and collect the health information of the platform itself. The [LocalHealthMonitor](#page-8-7) on platform level might be implemented as a client [SystemHealthMonitor](#page-8-4) as seen in the [\[7,](#page-10-7) EXP-SHM], or some functional cluster. The local information might include monitoring results of Platform Health Monitor(in AP)/Watchdog Manager(in CP), State Manager(in AP)/Basic Software Mode Manager(in CP) or hardware information e.g highTemp. Components like the State Manager are highly project specific and it can thus not be fully standardized

**Figure 6.11: Overview of Health Information exchange between different platforms**

32 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

for evaluating and sharing health information on a vehicle level.

with a Health of Service, similar to Quality of Service (QoS).

<span id="page-31-1"></span>**6.3.1 System Health Monitoring Architecture**

which information the [LocalHealthMonitor](#page-8-7) reports.

The collected information can be used to create a platform [Health Indicator](#page-8-1), giv-

dThe [LocalHealthMonitor](#page-8-7) shall create a platform [Health Indicator](#page-8-1), based on

Information exchanged with SHM is considered safety relevant. Therefore, communication between SHM instance and local monitors and between multiple SHM instances shall be cyclic. Safety mechanisms like E2E protection shall be used to detect possible message loss, delay, alteration etc. The detectable errors depend on the chosen E2E profile and are project specific. Cycle exchange of Health Indicators can be used as periodical heart beat, giving an indication on the availability of the platforms and of SHM. A missed message means no confidence of correct behavior and should be considered in [Health Indicator](#page-8-1) determination on SHM side and for recovery action

dThe platform [Health Indicator](#page-8-1) and the local health information shall be cyclically

dThe [Health Indicator](#page-8-1) calculated by SHM shall be reported cyclically to sub-

dInformation exchange between [LocalHealthMonitor](#page-8-7) and [SystemHealthMoni-](#page-8-4)

dThe [SystemHealthMonitor](#page-8-4) shall gather and evaluate health information of all [Lo](#page-8-7)[calHealthMonitor](#page-8-7)s in its subsystem. Together with [Health Indicator](#page-8-1)s of other

33 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

ing an overall estimation of the platform health.

*Upstream requirements:* [RS\\_HM\\_09301,](#page-12-8) [RS\\_HM\\_09304,](#page-12-9) [RS\\_HM\\_09303](#page-12-10)

<span id="page-32-0"></span>**[ASWS\_HM\_00501]**

on platform level.

<span id="page-32-2"></span>**[ASWS\_HM\_00502]**

<span id="page-32-4"></span>**[ASWS\_HM\_00509]**

<span id="page-32-1"></span>**[ASWS\_HM\_00503]**

<span id="page-32-3"></span>**[ASWS\_HM\_00504]**

scribers.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

[tor](#page-8-4) shall be E2E protected.c

*Status:* DRAFT

*Upstream requirements:* [RS\\_HM\\_09309,](#page-13-0) [RS\\_HM\\_09303](#page-12-10)

*Upstream requirements:* [RS\\_HM\\_09302,](#page-12-11) [RS\\_HM\\_09303](#page-12-10)

*Upstream requirements:* [RS\\_HM\\_09309,](#page-13-0) [RS\\_HM\\_09310,](#page-13-1) [RS\\_HM\\_09303](#page-12-10)

*Upstream requirements:* [RS\\_HM\\_09305,](#page-12-12) [RS\\_HM\\_09304,](#page-12-9) [RS\\_HM\\_09303](#page-12-10)

reported to the [SystemHealthMonitor](#page-8-4).c

*Status:* DRAFT

the locally reported health information.c

[SystemHealthMonitors](#page-8-4) the subsystem information can be used to create [Health](#page-8-1)

As one [SystemHealthMonitor](#page-8-4) poses the threat of a single point of failure for its subsystem, multiple [SystemHealthMonitors](#page-8-4) might receive the local health information, but only one of them should be actively calculating and providing the [Health](#page-8-1)

dA dedicated/particular [Health Indicator](#page-8-1) shall be provided by only one [Sys-](#page-8-4)

[Health Indicator](#page-8-1)s provide an evaluation metric of current system performance with regard to safety requirements. Health information of safety monitors is analyzed and used to determine [Health Indicator](#page-8-1)s on different abstraction levels. The [Health Indicator](#page-8-1) is defined as a tuple of ID, Performance, Reliability, Timestamp and SubsystemState. The Performance rates the performance with respect to malfunctioning behavior. Reliability evaluates how much to trust the system due to uncertainties. SubsystemState is a systemspecific Health status of the Subsystem Sub = {sub1,..., subn}. Different SubsystemStates are based on availability and availability requirements. Health Indicators can be results of supervisions on hardware, software, user, or the vehicle's environment. Combining monitoring results with well-defined safety properties, a corresponding health triple is determined. The three core parameters of the Health Indicator are supposed to capture different safety aspects required by different safety standards. The Degradation parameter is operating at the most abstract level. Only based on binary availability indications an overall degradation state is determined. ISO-26262 [\[1\]](#page-10-1) and ISO-21448 [\[4\]](#page-10-4) take further aspects into consideration than just the availability. ISO-26262 focuses on hazards arising from malfunctioning of E/E Systems whereas SOTIF refers to hazards caused by performance limitations. To this end, the scope of SOTIF demands including the vehicle's interaction with its environment, users, and other cars to capture uncertainties introduced by them. To include ISO-26262 and SOTIF into the Health Indicator, the Performance and Reliability

The timestamp can be used to store information when the HealthIndicator was created. A unique HealthIndicatorID shall be used to distinguish [Health Indicator](#page-8-1)s and

[SystemHealthMonitor](#page-8-4)s can operate on different abstraction levels. Monitoring results on platform level can be grouped on the level of functional features. Functional

34 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

assign them to a specific subsystem (e.g feature,platform,domain).

[Indicators](#page-8-1) at a higher level of abstraction.c

*Upstream requirements:* [RS\\_HM\\_09305,](#page-12-12) [RS\\_HM\\_09303](#page-12-10)

[temHealthMonitor](#page-8-4) at a given point of time.c

[Indicators](#page-8-1).

<span id="page-33-1"></span>**[ASWS\_HM\_00505]**

parameters are used.

*Status:* DRAFT

<span id="page-33-0"></span>**6.3.2 Concept of Health Indicator**

features might then be grouped in domains and all of this might give an health indication for the vehicle. These abstraction levels are not standardized and just given as an example. Each SystemHealthMonitor can handle multiple subsystems at different

**Figure 6.12: Example abstraction levels for Health Indicators**

[Health Indicator](#page-8-1)s of subsystems can be used to build [Health Indicators](#page-8-1) on feature level. These can then be combined to build [Health Indicators](#page-8-1) on domain level and finally on vehicle level. Further explanation how these [Health Indicators](#page-8-1)

dReporting of [Health Indicators](#page-8-1) from SHM to subscribers shall be E2E pro-

For reporting the actual health information a standardized interface shall be used. The platform HealthIndicator can be provided over the [HealthIndicatorInter](#page-48-4)[face](#page-48-4) and local health information over the [HealthInfoInterface](#page-49-1). Local health information can contain health information from functional clusters e.g. supervision results from PHM/SM or external monitors (e.g voltage monitor). These interfaces are

35 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

could look like for their respective domain can be found in the EXP\_SHM.

<span id="page-34-1"></span>**[ASWS\_HM\_00506]**

tected.c

*Status:* DRAFT

<span id="page-34-0"></span>**6.3.3 Application interfaces**

described as service interfaces in [Chapter](#page-44-0) [9](#page-44-0)

*Upstream requirements:* [RS\\_HM\\_09308,](#page-12-13) [RS\\_HM\\_09303](#page-12-10)

abstraction levels and thus provides multiple HealthIndicators.

<span id="page-35-0"></span>**6.3.4 Usage of HealthIndicators**

decide whether to trust this information.

[Health Indicator](#page-8-1)s can be used for directly exchanging health information of subsystems. Each consumer interested in a specific [Health Indicator](#page-8-1) can access it over the [HealthIndicatorInterface](#page-8-8). Local platform managers (State Manager/Basic Software Mode Manager) could use the HIs of other platforms to degrade their own platform or activate backup functions, for platforms with bad health. This would allow decentralized system degradation across multiple platforms. Similarly applications might want to know the HI of features providing them with input, in order to

36 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

<span id="page-36-0"></span>**7 Health Monitoring API specification**

platform).

<span id="page-36-1"></span>**7.1 Provided API**

sented by a Checkpoint

<span id="page-36-5"></span>**7.1.4 Init / DeInit**

<sup>1</sup> Init()

<sup>1</sup> DeInit()

<span id="page-36-2"></span>**7.1.1 Reporting [Checkpoints](#page-7-3)**

<span id="page-36-3"></span>**7.1.2 Reporting health status**

<sup>1</sup> ReportCheckpoint(CheckpointID id)

another [Health Monitoring](#page-7-1) component.

This chapter specifies the API of [Health Monitoring](#page-7-1) that is referred in other document parts. It is defined in generic/abstract way, so that it can be implemented on different platforms. For exact API name and semantics please refer to corresponding Platform specific documents ([\[5\]](#page-10-5) in case of Classic Platform and [\[6\]](#page-10-6) in case of Adaptive

<span id="page-36-6"></span>[Health Monitoring](#page-7-1) provides a method to report the current code location, repre-

[Health Monitoring](#page-7-1) provides a method to report the health status information

[Health Monitoring](#page-7-1) provides a method to report the information collected and determined by one [Health Monitoring](#page-7-1) component, so that they can be forwarded to

37 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

<sup>1</sup> ReportHealthStatus(HealthStatusID id, HealthStatus status)

<span id="page-36-4"></span>**7.1.3 Forwarding information between health monitoring components**

<sup>1</sup> ReportHealthMonitoring(HealthMonitoring montoringData)

[Health Monitoring](#page-7-1) provides a method to initialize the service.

[Health Monitoring](#page-7-1) provides a method to deinitialize the service.

<span id="page-37-0"></span>**7.1.5 Retrieving Supervision Status from application**

<sup>1</sup> GetLocalStatus(LocalStatusType\* LocalStatus)

specified [Supervised Entity](#page-8-2) belongs to the application. <sup>1</sup> GetGlobalStatus(GlobalStatusType\* GlobalStatus)

This section specified an API that is used by [Health Monitoring](#page-7-1).

[Health Monitoring](#page-7-1) provides a method to control the watchdog drivers.

[Entity](#page-8-2) to the application.

<span id="page-37-1"></span>**7.2 Assumed API**

the identifier of this error.

<span id="page-37-3"></span>**7.2.2 Controlling watchdog**

<span id="page-37-2"></span>**7.2.1 Triggering error handling**

<sup>1</sup> TriggerErrorHandler(ErrorID id)

<sup>1</sup> ControlWatchdog(ControlData control)

[Health Monitoring](#page-7-1) provides a method to report the Local Status of a [Supervised](#page-8-2)

[Health Monitoring](#page-7-1) provides a method to report the Global Status to which the

[Health Monitoring](#page-7-1) provides a method to trigger a defined error handler, providing

38 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

<span id="page-38-0"></span>**8 Configuration Parameters**

defined here are referenced/used in chapter [6.](#page-14-0)

<span id="page-38-1"></span>**8.1 Overall configuration**

into two categories:

to a specific [Machine](#page-8-9).

any configuration classes.

part is not standardized (marked in blue).

This chapter specifies a configuration model of [Health Monitoring](#page-7-1). The options

This configuration, which is abstract and platform-independent is supposed to be im-

The configuration of a [Machine](#page-8-9) (representing MCU, virtual machine, partition) is split

1. [ModeIndependentSettings](#page-40-3) - containing only static information: what are pos-

2. [ModeDependentSettings](#page-41-8) - containing all supervision function configurations.

A system is made of several [Machines](#page-8-9). Therefore, [Health Monitoring](#page-7-1) is allocated

It is possible that there are several independent suppliers of software for the same [Machine](#page-8-9). Therefore, each of suppliers can supply any part of the configuration, for

[ModeDependentSettings](#page-41-8) contains also the configuration of watchdogs - but this

The definitions of [Machines](#page-8-9) (machines/virtual machines/partitions) are assumed to be provided externally (by other specifications) therefore they are only referenced here.

39 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

plemented/instantiated by the specific platforms, e.g. by AUTOSAR AP.

sible [SupervisedEntity](#page-40-2)s and possible [Health Channels](#page-7-11)

It means all supervision configuration is fully mode-dependent.

**Figure 8.1: Overall configuration**

40 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

<span id="page-40-0"></span>**8.2 Mode-independent settings**

safe API to Applications.

runtime of a software.

<span id="page-40-1"></span>**8.2.1 [Supervised Entity](#page-8-2)**

[visedEntity](#page-40-2)s and possible [Health Channel](#page-7-11).

A [SupervisedEntity](#page-40-2) has the following options:

<span id="page-40-5"></span>2. [ID](#page-40-5): Globally unique identifier (number)

namespace as a part of the identificaiton.

A [Checkpoint](#page-7-3) has the following options:

sponding to the checkpoints.

<span id="page-40-4"></span>1. [Name](#page-40-4): Globally unique name identifier, used by Applications

<span id="page-40-3"></span>[ModeIndependentSettings](#page-40-3) contain static information: what are possible [Super-](#page-40-2)

Implementation hint: This part of configuration is typically used to generate the type-

<span id="page-40-2"></span>A [SupervisedEntity](#page-40-2) is a collection of [Checkpoint](#page-7-3)s that can occur during the

Note that on AUTOSAR AP, the uniqueness of the name can be ensured by using a

1. [Name](#page-40-4): Name, used by Applications, unique within the [SupervisedEntity](#page-40-2).

2. [ID](#page-40-5): Identifier of the [Checkpoint](#page-7-3), unique within the [SupervisedEntity](#page-40-2).

**Figure 8.2: [Supervised Entity](#page-8-2)**

Note: On AUTOSAR AP, a [Supervised Entity](#page-8-2) results with an enum, named after the [Supervised Entitys](#page-8-2) namespace and name, with the enumerations corre-

41 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

<span id="page-41-0"></span>**8.3 Mode-dependent settings**

to perform the supervision at runtime.

<span id="page-41-1"></span>**8.3.1 [Alive Supervision](#page-7-2)**

[erenceCycle](#page-41-4)

[erenceCycle](#page-41-4)

<span id="page-41-8"></span>[ModeDependentSettings](#page-41-8) contain all supervision function configurations.

[MinMargin](#page-41-5) and [ExpectedAliveIndications](#page-41-3) + [MaxMargin](#page-41-6).

[Checkpoint](#page-7-3) against the expected/configured amount.

[Checkpoint](#page-7-3) within [AliveReferenceCycle](#page-41-4)

[enceCycle](#page-41-4)s with incorrect/failed alive supervision

several instances) share the same Checkpoint identification.

[AliveSupervision](#page-41-2) has the following options:

Implementation hint: This part of configuration is typically used by non-generated code

<span id="page-41-2"></span>[AliveSupervision](#page-41-2) checks the amount of reported alive indications within the [AliveReferenceCycle](#page-41-4), which is to be within [ExpectedAliveIndications](#page-41-3) -

<span id="page-41-4"></span>1. [AliveReferenceCycle](#page-41-4): time period at which the [Alive Supervision](#page-7-2) mechanism compares the amount of received [Alive Indications](#page-7-12) of the

<span id="page-41-3"></span>2. [ExpectedAliveIndications](#page-41-3): the amount of expected alive indications of the

<span id="page-41-6"></span>3. [MaxMargin](#page-41-6): amount of acceptable missing alive indications within [AliveRef-](#page-41-4)

<span id="page-41-5"></span>4. [MinMargin](#page-41-5): amount of acceptable additional alive indications within [AliveRef-](#page-41-4)

<span id="page-41-7"></span>5. [FailedReferenceCyclesTolerance](#page-41-7): acceptable amount of [AliveRefer-](#page-41-4)

A [Checkpoint](#page-7-3) uniquely identifies a specific location in source code. Different executions of the same code (e.g. due to multithreading or running the same application in

**Figure 8.3: [Alive Supervision](#page-7-2)**

42 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

<span id="page-42-0"></span>**8.3.2 [Deadline Supervision](#page-7-4)**

<span id="page-42-1"></span>**8.3.3 [Logical Supervision](#page-8-0)**

<span id="page-42-2"></span>[DeadlineSupervision](#page-42-2) has the following options:

<span id="page-42-5"></span>1. [MaxDeadline](#page-42-5): longest time span allowed.

<span id="page-42-4"></span>2. [MinDeadline](#page-42-4): shortest time span allowed.

**A [LogicalSupervision](#page-42-3) can be seen one graph**.

<span id="page-42-8"></span><span id="page-42-7"></span>**Figure 8.4: [Deadline Supervision](#page-7-4)**

As [LogicalSupervision](#page-42-3) represents a graph, so it is possible to configure the initial

<span id="page-42-6"></span>A [CheckpointTransition](#page-42-6) has its [Source](#page-42-7) and [Target](#page-42-8) [Checkpoint](#page-7-3). One [Checkpoint](#page-7-3) can have multiple Transitions - this way it is possible to configure merges

43 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

<span id="page-42-3"></span>[LogicalSupervision](#page-42-3) is a collection of [CheckpointTransition](#page-42-6)s.

and/or the final [Checkpoint](#page-7-3)s by referring to those [Checkpoint](#page-7-3)s.

and forks in the graph (e.g. from A you can go to B or to C).

**Figure 8.5: [Logical Supervision](#page-8-0)**

<span id="page-43-2"></span>[LocalSupervision](#page-43-2) represents the state of a [SupervisedEntity](#page-40-2). It comprises of all AliveSupervisions, DeadlineSupervisions and LogicalSupervisions pertaining to a

44 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

<span id="page-43-1"></span>There can be one or a few [GlobalSupervision](#page-43-1)s per [Machine](#page-8-9).

[GlobalSupervision](#page-43-1) is a "worst-of" of all contained [LocalSupervision](#page-43-2)s.

<span id="page-43-0"></span>**8.3.4 Global Supervision**

SupervisedEntity.

<span id="page-44-0"></span>**9 Service Interfaces**

<span id="page-44-1"></span>**9.1 Type definitions**

*Status:* DRAFT

*Derived from* -

<span id="page-44-3"></span>**[ASWS\_HM\_00515]**

*Status:* DRAFT

*Name* HealthInfo *Kind* STRUCTURE

*Derived from* -

*Upstream requirements:* [RS\\_HM\\_09303](#page-12-10)

*Sub-elements* GlobalSupervisionInfoVector (optional)

*Upstream requirements:* [RS\\_HM\\_09303](#page-12-10)

*Name* HealthIndicator *Kind* STRUCTURE

*Sub-elements* HealthIndicatorID uint8\_t

Timestamp uint32\_t (optional) Performance int16\_t (optional) Reliability int16\_t (optional)

to safety requirements

SubsystemState enum [uint8\_t] (optional)

HealthChannelInfoVector (optional) FunctionGroupInfoVector (optional) LocalSupervisionInfoVector (optional) BswMModeName string (optional)

*Description* Structure containing different Health Information pairs [Shortname+Value].

45 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

*Description* Health Indicator provides an evaluation metric of current system performance with regard

<span id="page-44-2"></span>**[ASWS\_HM\_00511]**

d

c

d

c

<span id="page-45-0"></span>**[ASWS\_HM\_00516]**

d

c

d

c

d

c

*Status:* DRAFT

*Upstream requirements:* [RS\\_HM\\_09303](#page-12-10)

*Name* GlobalSupervisionInfo

Status enum[uint8\_t]

*Description* Structure containing Global Supervision Status information.

*Kind* STRUCTURE *Sub-elements* Name string

*Derived from* -

*Status:* DRAFT

*Derived from* -

*Status:* DRAFT

*Derived from* -

*Upstream requirements:* [RS\\_HM\\_09303](#page-12-10)

*Name* FunctionGroupInfo *Kind* STRUCTURE *Sub-elements* Name string

<span id="page-45-2"></span>**[ASWS\_HM\_00518]**

*Upstream requirements:* [RS\\_HM\\_09303](#page-12-10)

*Name* GlobalSupervisionInfoVector *Kind* VECTOR <GlobalSupervisionInfo>

*Description* A list of Global Supervision Status Information

State string

*Description* Structure containing a Function Group State.

46 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

*Sub-elements* GlobalSupervisionInfo

<span id="page-45-1"></span>**[ASWS\_HM\_00517]**

<span id="page-46-0"></span>**[ASWS\_HM\_00519]**

d

c

d

c

d

c

*Status:* DRAFT

*Derived from* -

*Status:* DRAFT

*Derived from* -

*Status:* DRAFT

*Derived from* -

*Upstream requirements:* [RS\\_HM\\_09303](#page-12-10)

*Sub-elements* HealthChannelInfo

*Name* HealthChannelInfoVector *Kind* VECTOR <HealthChannelInfo>

*Description* A list of Health Channel Status information.

47 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

<span id="page-46-2"></span>**[ASWS\_HM\_00521]**

*Upstream requirements:* [RS\\_HM\\_09303](#page-12-10)

*Name* HealthChannelInfo *Kind* STRUCTURE *Sub-elements* Name string

<span id="page-46-1"></span>**[ASWS\_HM\_00520]**

*Upstream requirements:* [RS\\_HM\\_09303](#page-12-10)

*Sub-elements* FunctionGroupInfo

*Name* FunctionGroupInfoVector *Kind* VECTOR <FunctionGroupInfo>

*Description* A list of Function Group State Information

Status string

*Description* A structure containing a Health Channel Status information.

<span id="page-47-2"></span>**[ASWS\_HM\_00522]**

d

c

d

c

*Status:* DRAFT

*Derived from* -

*Status:* DRAFT

*Derived from* -

• GlobalSupervisionInfo

• GlobalSupervisionInfo

• LocalSupervisionInfo

<span id="page-47-0"></span>**9.2 Provided Service Interfaces**

• BswMModeName

<span id="page-47-1"></span>**9.2.1 HealthIndicator**

Port

• HealthChannelInfo

• FunctionGroupInfo

*Upstream requirements:* [RS\\_HM\\_09303](#page-12-10)

*Name* LocalSupervisionInfoVector *Kind* VECTOR <LocalSupervisionInfo>

*Description* A list of Local Supervision Status Information

Note: Following Health Information are supported in Adaptive Platform:

48 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

Following Health Information are supported in Classic Platform:

*Sub-elements* LocalSupervisionInfo

<span id="page-47-3"></span>**[ASWS\_HM\_00523]**

*Upstream requirements:* [RS\\_HM\\_09303](#page-12-10)

*Name* LocalSupervisionInfo *Kind* STRUCTURE *Sub-elements* Name string

Status enum[uint8\_t]

*Description* Structure containing a Local Supervision Status

<span id="page-48-1"></span>**[ASWS\_HM\_00510]**

d

c

d

c

Port

d

c

*Variation*

Service Interface

*Variation*

Service Interface

<span id="page-48-3"></span>**[ASWS\_HM\_00512]**

*Status:* DRAFT

*Name* HealthIndicatorInterface

*Description* Report HealthIndicator

*Status:* DRAFT

<span id="page-48-4"></span>*Name* HealthIndicator *Event* HealthIndicatorEvent

*Type* HealthIndicator

<span id="page-48-0"></span>**9.2.2 HealthInfo**

<span id="page-48-2"></span>**[ASWS\_HM\_00513]**

*Status:* DRAFT

*Name* HealthInfoInterface

*Description* Report HealthInfo

*Upstream requirements:* [RS\\_HM\\_09301,](#page-12-8) [RS\\_HM\\_09303](#page-12-10)

*Kind* ProvidedPort Interface HealthInfoInterface

49 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

*Upstream requirements:* [RS\\_HM\\_09303](#page-12-10)

*Description* The reported Health Indicator.

*Upstream requirements:* [RS\\_HM\\_09300,](#page-12-14) [RS\\_HM\\_09303](#page-12-10)

*Kind* ProvidedPort Interface HealthIndicatorInterface

<span id="page-49-0"></span>**[ASWS\_HM\_00514]**

<span id="page-49-1"></span>*Name* HealthInfo *Event* HealthInfoEvent

*Type* HealthInfo

d

c

*Status:* DRAFT

*Upstream requirements:* [RS\\_HM\\_09303](#page-12-10)

*Description* The reported Health Information

50 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

<span id="page-50-0"></span>**A Interfunctional Cluster Interfaces**

51 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

None

<span id="page-51-0"></span>**B Not applicable requirements**

52 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

None

<span id="page-52-0"></span>**C Mentioned Manifest Elements**

53 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

None

<span id="page-53-0"></span>**D History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**lease R24-11**

**lease R23-11**

none

none

none

none

none

none

<span id="page-53-2"></span>**D.1.1 Added Specification Items in R24-11**

<span id="page-53-3"></span>**D.1.2 Changed Specification Items in R24-11**

<span id="page-53-4"></span>**D.1.3 Deleted Specification Items in R24-11**

<span id="page-53-6"></span>**D.2.1 Added Specification Items in R23-11**

<span id="page-53-7"></span>**D.2.2 Changed Specification Items in R23-11**

<span id="page-53-8"></span>**D.2.3 Deleted Specification Items in R23-11**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-53-1"></span>**D.1 Change History of this document according to AUTOSAR Re-**

<span id="page-53-5"></span>**D.2 Change History of this document according to AUTOSAR Re-**

54 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

<span id="page-54-0"></span>**D.3 Change History of this document according to AUTOSAR Re-**

55 of 55 Document ID 850: AUTOSAR\_FO\_ASWS\_HealthMonitoring

**lease R22-11**

none

none

none

<span id="page-54-1"></span>**D.3.1 Added Specification Items in R22-11**

<span id="page-54-2"></span>**D.3.2 Changed Specification Items in R22-11**

<span id="page-54-3"></span>**D.3.3 Deleted Specification Items in R22-11**