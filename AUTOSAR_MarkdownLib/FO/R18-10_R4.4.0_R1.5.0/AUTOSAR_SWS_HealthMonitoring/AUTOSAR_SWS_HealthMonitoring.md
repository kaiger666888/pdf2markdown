**Document Title** Specification of Health

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 850

**Document Status** Final

**Part of Standard Release** 1.4.0

2018-03-29 1.4.0

1 of 54

Monitoring

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

• Initial release as "draft"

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

2 of 54

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and abbreviations](#page-4-2) 5

[3 Related documentation](#page-5-0) 6

[4 Constraints and assumptions](#page-6-0) 7

[5 Requirements Tracing](#page-6-3) 7

[6 Functional specification](#page-10-0) 11

[6.1 Functional Overview](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [6.1.1 Functional Interfaces](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . 11

[6.1.2 Basic concepts -](#page-11-0) Supervised Entitys, Checkpoints,

[6.1.3 Execution of Supervision Functions](#page-12-0) . . . . . . . . . . . . . . 13 6.1.3.1 [Alive Supervision](#page-12-1) . . . . . . . . . . . . . . . . . 13 6.1.3.2 [Deadline Supervision](#page-12-2) . . . . . . . . . . . . . . 13 6.1.3.3 [Logical Supervision](#page-12-3) . . . . . . . . . . . . . . . 13 6.1.3.4 [Health Channel Supervision](#page-13-0) . . . . . . . . . . 14

[6.1.4 Determination of Supervision Status](#page-13-1) . . . . . . . . . . . . . . 14 [6.1.5 Determination of Actions](#page-13-2) . . . . . . . . . . . . . . . . . . . . 14 [6.1.5.1 Rule Pocessing](#page-13-3) . . . . . . . . . . . . . . . . . . . . . 14 [6.1.5.2 Watchdog Control](#page-13-4) . . . . . . . . . . . . . . . . . . . 14 [6.1.5.3 Error Handling](#page-14-0) . . . . . . . . . . . . . . . . . . . . . 15 [6.1.6 Functional Decomposition](#page-14-1) . . . . . . . . . . . . . . . . . . . . 15

[Results](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 6.2.1 [Alive Supervision](#page-16-1) . . . . . . . . . . . . . . . . . . . . . 17 6.2.1.1 [Alive Supervision](#page-17-0) Configuration . . . . . . . . . 18 6.2.1.2 [Alive Supervision](#page-19-0) Algorithm . . . . . . . . . . . 20 6.2.2 [Deadline Supervision](#page-20-0) . . . . . . . . . . . . . . . . . . . 21 6.2.2.1 [Deadline Supervision](#page-20-1) Configuration . . . . . . 21 6.2.2.2 [Deadline Supervision](#page-23-0) Algorithm . . . . . . . . 24 6.2.3 [Logical Supervision](#page-23-1) . . . . . . . . . . . . . . . . . . . . 24 6.2.3.1 [Logical Supervision](#page-24-0) Configuration . . . . . . . 25 6.2.3.2 [Logical Supervision](#page-27-0) Algorithm . . . . . . . . . 28

[6.3 Determination of Supervision Status](#page-28-0) . . . . . . . . . . . . . . . . . . . 29 6.3.1 Determination of [Local Supervision Status](#page-28-1) . . . . . . 29 6.3.2 Determination of [Global Supervision Status](#page-32-0) . . . . . 33 [6.3.3 Effect of changing Mode](#page-36-0) . . . . . . . . . . . . . . . . . . . . 37

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

[6.2 Execution of Supervision Functions and Determination of Supervision](#page-16-0)

Graphs, [Supervision Mode](#page-11-0) . . . . . . . . . . . . . . . . . 12

[4.1 Limitations and conditions of use](#page-6-1) . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Applicability to car domains](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . 7

[1.1 Input documents and related standards and norms](#page-4-1) . . . . . . . . . . . 5

**Table of Contents**

[6.4 Determination of Actions based on Supervision Status](#page-37-0) . . . . . . . . . 38 [6.4.1 Concept of](#page-37-1) HealthChannel and HealthStatus . . . . . . 38 6.4.2 Arbitration of [HealthChannel](#page-38-0)s . . . . . . . . . . . . . 39 6.4.2.1 [Arbitration Rule](#page-38-1)s . . . . . . . . . . . . . . . . . 39 6.4.2.2 Conditions and [LogicalExpression](#page-39-0)s. . . . . . 40 [6.4.2.3 Requirements of](#page-39-1) Arbitration . . . . . . . . . . . 40 6.4.2.4 Arbitration [Behavior after Initialization](#page-40-0) . . . . . . 41 [6.4.3 Determination of](#page-40-1) ActionList . . . . . . . . . . . . . . . . . 41

[7 Watchdog API specification](#page-43-0) 44

[8 Configuration Parameters](#page-44-4) 45

[8.1 Overall configuration](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.2 Mode-independent settings](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . 48 8.2.1 [Supervised Entity](#page-47-1) . . . . . . . . . . . . . . . . . . . . . 48 8.2.2 [Health Channel](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . 49

[8.3 Mode-dependent settings](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . 49 8.3.1 [Alive Supervision](#page-48-2) . . . . . . . . . . . . . . . . . . . . . 49 8.3.2 [Deadline Supervision](#page-49-0) . . . . . . . . . . . . . . . . . . . 50 8.3.3 [Logical Supervision](#page-50-0) . . . . . . . . . . . . . . . . . . . . 51 8.3.4 [Global Supervision](#page-50-1) . . . . . . . . . . . . . . . . . . . . 51 8.3.5 [Arbitration](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 52 8.3.6 [Determination of Action](#page-53-0) . . . . . . . . . . . . . . . . . 54

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

4 of 54

[7.1 Provided API](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.1.1 Reporting](#page-43-2) Checkpoints and Health Status . . . . . . . 44 [7.1.2 Reporting health status](#page-43-3) . . . . . . . . . . . . . . . . . . . . . 44 [7.1.3 Forwarding information between health monitoring components](#page-43-4) 44 [7.1.4 Init / DeInit](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.2 Assumed API](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.3 Triggering error handling](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.4 Controlling watchdog](#page-44-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45

[6.4.3.1 Triggered and Conditional Execution](#page-41-0) . . . . . . . . . 42 [6.4.3.2 Available](#page-41-1) ActionItems . . . . . . . . . . . . . . . . 42 6.4.3.3 Behavior of ActionList [execution after Initialization](#page-42-0) 43

<span id="page-4-0"></span>**1 Introduction and functional overview**

Health monitoring has the following error detection functions:

sic Platform will be done in a subsequent release.

<span id="page-4-2"></span>**2 Acronyms and abbreviations**

that are not included in the AUTOSAR Glossary [\[3\]](#page-5-6).

**Abbreviation / Acronym: Description:**

relevant requirements from this standard.

quency

well.

5 of 54

[Checkpoints](#page-4-4)

<span id="page-4-1"></span>**1.1 Input documents and related standards and norms**

This document specifies the functionality on the Health Monitoring.

For this release, this document applies to Adaptive Platform only: alignment with Clas-

Health Monitoring is required by [\[1,](#page-5-1) ISO 26262] (under the terms control flow monitoring, external monitoring facility, watchdog, logical monitoring, temporal monitoring, program sequence monitoring) and this specification is supposed to address all

1. [Alive Supervision](#page-4-3) - checking if [Checkpoints](#page-4-4) happens with a correct fre-

2. [Deadline Supervision](#page-4-5) - checking the delta time between two [Checkpoints](#page-4-4)

3. [Logical Supervision](#page-5-2) - checking for correct sequence of execution of

The Health Monitoring is supposed to be implemented by AUTOSAR classic platform and AUTOSAR adaptive platform. It may be implemented by other platforms as

The Health Monitoring requirements are specified in [\[2,](#page-5-5) RS HealthMonitoring].

The glossary below includes acronyms and abbreviations relevant to Health Monitoring

<span id="page-4-3"></span>Alive Supervision Kind of supervision that checks if a Supervised Entity executed in a correct frequency.

<span id="page-4-4"></span>Checkpoint A point in the control flow of a Supervised Entity where the activity

<span id="page-4-5"></span>Deadline Supervision Kind of supervision that checks if the execution time between two

— AUTOSAR CONFIDENTIAL —

Checkpoints is within minimum/maximum time limit.

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

is reported.

4. [Health Status Supervision](#page-5-3) - checking if [Health Status](#page-5-4) is valid

<span id="page-5-10"></span>Global Supervision Status Status that summarizes the Local Supervision Status of all Su-

<span id="page-5-4"></span>Health Status A set of states that are relevant to the supervised software (e.g.

<span id="page-5-3"></span>Health Status Supervision Kind of supervision that checks if the health indicators registered

<span id="page-5-2"></span>Logical Supervision Kind of online supervision of software that checks if the soft-

<span id="page-5-9"></span>Local Supervision Status Status that represents the current result of Alive Supervision,

<span id="page-5-7"></span>Supervised Entity A software entity which is included in the supervision. A Super-

<span id="page-5-8"></span>Supervision Mode An overall state of a microcontroller or virtual machine. Modes

**Table 2.1: Acronyms**

<span id="page-5-1"></span>[1] ISO 26262 (Part 1-10) – Road vehicles – Functional Safety, First edition

— AUTOSAR CONFIDENTIAL —

a Voltage State, an application state, the result of a RAM moni-

ware (Supervised Entity or set of Supervised Entities) is executed in the sequence defined by the programmer (by the developed

Deadline Supervision and Logical Supervision of a single Super-

vised Entity denotes a collection of Checkpoints within a software component. There may be zero, one or more Supervised Entities in a Software Component. A Supervised Entity may be instantiated multiple times, in which case each instance is independently

are mutually exclusive and all Supervised Entities are in the same Supervision Mode. A mode can be e.g. Startup, Shutdown, Low

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

by the supervised software are within the tolerances/limits.

pervised Entities.

toring algorithm).

code).

vised Entity.

supervised.

power.

SE Supervised Entity.

<span id="page-5-0"></span>**3 Related documentation**

<span id="page-5-5"></span>[2] Requirements on Health Monitoring AUTOSAR\_RS\_HealthMonitoring

AUTOSAR\_TR\_Glossary

**References**

<span id="page-5-6"></span>[3] Glossary

6 of 54

<http://www.iso.org>

[\[SWS\\_HM\\_00451\]](#page-44-5)

[\[SWS\\_HM\\_00074\]](#page-19-1) [\[SWS\\_HM\\_00076\]](#page-34-0) [\[SWS\\_HM\\_00077\]](#page-35-0) [\[SWS\\_HM\\_00078\]](#page-34-1) [\[SWS\\_HM\\_00083\]](#page-20-2) [\[SWS\\_HM\\_00098\]](#page-19-2) [\[SWS\\_HM\\_00115\]](#page-19-3) [\[SWS\\_HM\\_00117\]](#page-35-1) [\[SWS\\_HM\\_00200\]](#page-29-0) [\[SWS\\_HM\\_00201\]](#page-30-0) [\[SWS\\_HM\\_00202\]](#page-30-1) [\[SWS\\_HM\\_00203\]](#page-30-2) [\[SWS\\_HM\\_00204\]](#page-31-0) [\[SWS\\_HM\\_00205\]](#page-31-1) [\[SWS\\_HM\\_00206\]](#page-31-2) [\[SWS\\_HM\\_00207\]](#page-32-1) [\[SWS\\_HM\\_00208\]](#page-32-2) [\[SWS\\_HM\\_00209\]](#page-32-3) [\[SWS\\_HM\\_00213\]](#page-33-0) [\[SWS\\_HM\\_00214\]](#page-34-2) [\[SWS\\_HM\\_00215\]](#page-35-2) [\[SWS\\_HM\\_00216\]](#page-35-3) [\[SWS\\_HM\\_00217\]](#page-35-4) [\[SWS\\_HM\\_00218\]](#page-35-5)

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

<span id="page-6-0"></span>**4 Constraints and assumptions**

<span id="page-6-1"></span>**4.1 Limitations and conditions of use**

<span id="page-6-2"></span>**4.2 Applicability to car domains**

<span id="page-6-3"></span>**5 Requirements Tracing**

No restrictions.

7 of 54

The specification status is set to "draft" in release 1.4.0.

**Requirement Description Satisfied by**

multiple watchdogs

an Alive Supervision

— AUTOSAR CONFIDENTIAL —

<span id="page-6-5"></span>**[RS\_HM\_09028]** Health Monitoring shall support

<span id="page-6-4"></span>**[RS\_HM\_09125]** Health Monitoring shall provide

[\[SWS\\_HM\\_00221\]](#page-36-1) [\[SWS\\_HM\\_00268\]](#page-29-1) [\[SWS\\_HM\\_00269\]](#page-30-3) [\[SWS\\_HM\\_00285\]](#page-34-3) [\[SWS\\_HM\\_00286\]](#page-34-4) [\[SWS\\_HM\\_00291\]](#page-32-4) [\[SWS\\_HM\\_00300\]](#page-31-3) [\[SWS\\_HM\\_00387\]](#page-33-1) [\[SWS\\_HM\\_00440\]](#page-33-2) [\[SWS\\_HM\\_00441\]](#page-29-2) [\[SWS\\_HM\\_00455\]](#page-44-6) [\[SWS\\_HM\\_00456\]](#page-44-7)

[\[SWS\\_HM\\_00068\]](#page-41-2) [\[SWS\\_HM\\_00069\]](#page-41-3) [\[SWS\\_HM\\_00079\]](#page-42-1) [\[SWS\\_HM\\_00449\]](#page-43-5) [\[SWS\\_HM\\_00450\]](#page-44-8)

[\[SWS\\_HM\\_00077\]](#page-35-0) [\[SWS\\_HM\\_00117\]](#page-35-1) [\[SWS\\_HM\\_00202\]](#page-30-1) [\[SWS\\_HM\\_00203\]](#page-30-2) [\[SWS\\_HM\\_00204\]](#page-31-0) [\[SWS\\_HM\\_00205\]](#page-31-1) [\[SWS\\_HM\\_00206\]](#page-31-2) [\[SWS\\_HM\\_00215\]](#page-35-2) [\[SWS\\_HM\\_00216\]](#page-35-3) [\[SWS\\_HM\\_00219\]](#page-36-2) [\[SWS\\_HM\\_00220\]](#page-36-3) [\[SWS\\_HM\\_00300\]](#page-31-3)

[\[SWS\\_HM\\_00072\]](#page-42-2)

[\[SWS\\_HM\\_00076\]](#page-34-0) [\[SWS\\_HM\\_00077\]](#page-35-0) [\[SWS\\_HM\\_00078\]](#page-34-1) [\[SWS\\_HM\\_00117\]](#page-35-1) [\[SWS\\_HM\\_00200\]](#page-29-0) [\[SWS\\_HM\\_00201\]](#page-30-0) [\[SWS\\_HM\\_00202\]](#page-30-1) [\[SWS\\_HM\\_00203\]](#page-30-2) [\[SWS\\_HM\\_00204\]](#page-31-0) [\[SWS\\_HM\\_00205\]](#page-31-1) [\[SWS\\_HM\\_00206\]](#page-31-2) [\[SWS\\_HM\\_00207\]](#page-32-1) [\[SWS\\_HM\\_00208\]](#page-32-2) [\[SWS\\_HM\\_00209\]](#page-32-3) [\[SWS\\_HM\\_00213\]](#page-33-0) [\[SWS\\_HM\\_00214\]](#page-34-2) [\[SWS\\_HM\\_00215\]](#page-35-2) [\[SWS\\_HM\\_00216\]](#page-35-3) [\[SWS\\_HM\\_00217\]](#page-35-4) [\[SWS\\_HM\\_00218\]](#page-35-5) [\[SWS\\_HM\\_00221\]](#page-36-1) [\[SWS\\_HM\\_00252\]](#page-27-1) [\[SWS\\_HM\\_00268\]](#page-29-1) [\[SWS\\_HM\\_00269\]](#page-30-3)

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

**Requirement Description Satisfied by**

to report supervision errors.

configurable tolerances for detected errors and configurable

delays of error reactions.

to trigger microcontroller reset.

— AUTOSAR CONFIDENTIAL —

a Logical Supervision

<span id="page-7-2"></span>**[RS\_HM\_09159]** Health Monitoring shall be able

<span id="page-7-1"></span>**[RS\_HM\_09163]** Health Monitoring shall provide

<span id="page-7-3"></span>**[RS\_HM\_09169]** Health Monitoring shall be able

<span id="page-7-0"></span>**[RS\_HM\_09222]** Health Monitoring shall provide

[\[SWS\\_HM\\_00271\]](#page-27-2) [\[SWS\\_HM\\_00273\]](#page-28-2) [\[SWS\\_HM\\_00285\]](#page-34-3) [\[SWS\\_HM\\_00286\]](#page-34-4) [\[SWS\\_HM\\_00291\]](#page-32-4) [\[SWS\\_HM\\_00295\]](#page-27-3) [\[SWS\\_HM\\_00296\]](#page-27-4) [\[SWS\\_HM\\_00297\]](#page-28-3) [\[SWS\\_HM\\_00300\]](#page-31-3) [\[SWS\\_HM\\_00331\]](#page-28-4) [\[SWS\\_HM\\_00387\]](#page-33-1) [\[SWS\\_HM\\_00440\]](#page-33-2) [\[SWS\\_HM\\_00441\]](#page-29-2) [\[SWS\\_HM\\_00455\]](#page-44-6) [\[SWS\\_HM\\_00456\]](#page-44-7)

[\[SWS\\_HM\\_00451\]](#page-44-5)

[\[SWS\\_HM\\_00076\]](#page-34-0) [\[SWS\\_HM\\_00077\]](#page-35-0) [\[SWS\\_HM\\_00078\]](#page-34-1) [\[SWS\\_HM\\_00117\]](#page-35-1) [\[SWS\\_HM\\_00200\]](#page-29-0) [\[SWS\\_HM\\_00201\]](#page-30-0) [\[SWS\\_HM\\_00202\]](#page-30-1) [\[SWS\\_HM\\_00203\]](#page-30-2) [\[SWS\\_HM\\_00204\]](#page-31-0) [\[SWS\\_HM\\_00205\]](#page-31-1) [\[SWS\\_HM\\_00206\]](#page-31-2) [\[SWS\\_HM\\_00207\]](#page-32-1) [\[SWS\\_HM\\_00208\]](#page-32-2) [\[SWS\\_HM\\_00209\]](#page-32-3) [\[SWS\\_HM\\_00213\]](#page-33-0) [\[SWS\\_HM\\_00214\]](#page-34-2) [\[SWS\\_HM\\_00215\]](#page-35-2) [\[SWS\\_HM\\_00216\]](#page-35-3) [\[SWS\\_HM\\_00217\]](#page-35-4) [\[SWS\\_HM\\_00218\]](#page-35-5) [\[SWS\\_HM\\_00221\]](#page-36-1) [\[SWS\\_HM\\_00228\]](#page-23-2) [\[SWS\\_HM\\_00229\]](#page-23-3) [\[SWS\\_HM\\_00268\]](#page-29-1) [\[SWS\\_HM\\_00269\]](#page-30-3) [\[SWS\\_HM\\_00285\]](#page-34-3) [\[SWS\\_HM\\_00286\]](#page-34-4) [\[SWS\\_HM\\_00291\]](#page-32-4) [\[SWS\\_HM\\_00294\]](#page-23-4) [\[SWS\\_HM\\_00299\]](#page-23-5) [\[SWS\\_HM\\_00300\]](#page-31-3) [\[SWS\\_HM\\_00354\]](#page-23-6) [\[SWS\\_HM\\_00387\]](#page-33-1) [\[SWS\\_HM\\_00440\]](#page-33-2) [\[SWS\\_HM\\_00441\]](#page-29-2) [\[SWS\\_HM\\_00455\]](#page-44-6) [\[SWS\\_HM\\_00456\]](#page-44-7)

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

**Requirement Description Satisfied by**

<span id="page-8-1"></span>**[RS\_HM\_09226]** Health Monitoring shall be able

<span id="page-8-0"></span>**[RS\_HM\_09235]** Health Monitoring shall provide

9 of 54

watchdogs.

to wrongly trigger the serviced

— AUTOSAR CONFIDENTIAL —

a Deadline Supervision

[\[SWS\\_HM\\_00073\]](#page-42-3) [\[SWS\\_HM\\_00075\]](#page-42-4) [\[SWS\\_HM\\_00451\]](#page-44-5)

[\[SWS\\_HM\\_00451\]](#page-44-5)

[\[SWS\\_HM\\_00451\]](#page-44-5)

[\[SWS\\_HM\\_00451\]](#page-44-5)

[\[SWS\\_HM\\_00451\]](#page-44-5)

[\[SWS\\_HM\\_00071\]](#page-42-5)

[\[SWS\\_HM\\_00139\]](#page-37-2) [\[SWS\\_HM\\_00182\]](#page-36-4) [\[SWS\\_HM\\_00207\]](#page-32-1) [\[SWS\\_HM\\_00208\]](#page-32-2) [\[SWS\\_HM\\_00209\]](#page-32-3) [\[SWS\\_HM\\_00291\]](#page-32-4) [\[SWS\\_HM\\_00315\]](#page-36-5) [\[SWS\\_HM\\_00316\]](#page-36-6)

[\[SWS\\_HM\\_00447\]](#page-43-6)

[\[SWS\\_HM\\_00051\]](#page-39-2) [\[SWS\\_HM\\_00052\]](#page-39-3) [\[SWS\\_HM\\_00053\]](#page-40-2) [\[SWS\\_HM\\_00054\]](#page-40-3) [\[SWS\\_HM\\_00055\]](#page-40-4) [\[SWS\\_HM\\_00056\]](#page-40-5) [\[SWS\\_HM\\_00057\]](#page-40-6) [\[SWS\\_HM\\_00058\]](#page-40-7) [\[SWS\\_HM\\_00059\]](#page-40-8) [\[SWS\\_HM\\_00060\]](#page-40-9) [\[SWS\\_HM\\_00062\]](#page-40-10) [\[SWS\\_HM\\_00063\]](#page-41-4) [\[SWS\\_HM\\_00064\]](#page-41-5) [\[SWS\\_HM\\_00065\]](#page-41-6) [\[SWS\\_HM\\_00066\]](#page-41-7) [\[SWS\\_HM\\_00067\]](#page-41-8) [\[SWS\\_HM\\_00080\]](#page-42-6) [\[SWS\\_HM\\_00455\]](#page-44-6) [\[SWS\\_HM\\_00456\]](#page-44-7)

[\[SWS\\_HM\\_00050\]](#page-39-4) [\[SWS\\_HM\\_00448\]](#page-43-7)

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

**Requirement Description Satisfied by**

timeout watchdogs.

window watchdogs.

question-answer watchdogs.

different watchdog realizations.

mode-dependent behavior of Supervised Entities and it shall support the supervision on the transitions between Checkpoints belonging different Supervision

an interface to Supervised Entities to report the currently

a Health Channel Supervision

reached Checkpoint.

modes of the hardware

to request a restart a Supervised entity.

<span id="page-9-4"></span>**[RS\_HM\_09244]** Health Monitoring shall support

<span id="page-9-6"></span>**[RS\_HM\_09245]** Health Monitoring shall support

<span id="page-9-7"></span>**[RS\_HM\_09246]** Health Monitoring shall support

<span id="page-9-8"></span>**[RS\_HM\_09247]** Health Monitoring shall support

<span id="page-9-9"></span>**[RS\_HM\_09248]** Health Monitoring shall support

<span id="page-9-3"></span>**[RS\_HM\_09251]** Health Monitoring shall be able

<span id="page-9-0"></span>**[RS\_HM\_09253]** Health Monitoring shall support

Modes.

<span id="page-9-5"></span>**[RS\_HM\_09254]** Health Monitoring shall provide

<span id="page-9-2"></span>**[RS\_HM\_09255]** Health Monitoring shall provide

<span id="page-9-1"></span>**[RS\_HM\_09257]** Health Monitoring shall provide

status.

10 of 54

an interface to Supervised Entities for report their health

— AUTOSAR CONFIDENTIAL —

watchdogs.

<span id="page-10-0"></span>**6 Functional specification**

not define any requirements nor details on the functionality.

This section presents black-box functional overview the Health Monitoring. It does

The Health Monitoring supervises the execution of a configurable number of [Su](#page-5-7)[pervised Entitys](#page-5-7) and it also supervises their [Health Status](#page-5-4). When it detects a violation of the configured temporal and/or logical constraints on program execution or a violation of the configured health constraints, it triggers the appropriate error handlers. Health Monitoring controls also the Watchdogs correspondingly, see

<span id="page-10-3"></span>**Figure 6.1: Scope of Health Monitoring**

The Health Monitoring function can be split as a daisy chain. Each Health Monitoring instance has the same interface to [Supervised Entitys](#page-5-7), Error handling and Watchdog. In addition, the interface between the instances of Health Monitoring is standardized as well - it carries the results of Health Monitoring as well as "raw data" (Checkpoint IDs, Health Status together with necessary context information). Each instance adds some context-specific data to [Checkpoints](#page-4-4) (e.g.

In the example below (Figure [6.2\)](#page-11-1), there are three instances of Health Monitoring,

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

<span id="page-10-1"></span>**6.1 Functional Overview**

<span id="page-10-2"></span>**6.1.1 Functional Interfaces**

Figure [6.1.](#page-10-3)

process/task id).

11 of 54

each having different usage scenarios.

<span id="page-11-1"></span>**Figure 6.2: Scope of Health Monitoring Daisy Chain example**

• The first instance is typically the same process/executable/application as the [Su-](#page-5-7)

• Further instance(s) can be realized as services/daemons on the microcontroller

<span id="page-11-0"></span>**6.1.2 Basic concepts - [Supervised Entitys](#page-5-7), [Checkpoints](#page-4-4), Graphs, [Super-](#page-5-8)**

The Health Monitoring supervises the execution of software. The logical units of supervision are [Checkpoints](#page-4-4) that belong to [Supervised Entitys](#page-5-7). There is no fixed relationship between [Supervised Entitys](#page-5-7) and the architectural building blocks software, but typically a [Supervised Entity](#page-5-7) may represent one software

The [Checkpoints](#page-4-4) and Transitions between the [Checkpoints](#page-4-4) form a Graph. The [Checkpoints](#page-4-4) of a graph can belong to the same [Supervised Entity](#page-5-7) or to different

A Graph may have one or more initial [Checkpoints](#page-4-4) and one or more final [Check](#page-4-4)[points](#page-4-4). Any sequence of starting with any Initial Checkpoint and finishing with any Final Checkpoint is correct (assuming that the checkpoints belong to the same

At runtime, Health Monitoring verifies if the configured Graphs are executed. This is called [Logical Supervision](#page-5-2). Health Monitoring verifies also the timing of [Checkpoints](#page-4-4) and Transitions. The mechanism for periodic [Checkpoints](#page-4-4) is called

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

Graph). After the final [Checkpoint](#page-4-4), any initial [Checkpoint](#page-4-4) can be reported.

The data exchanged between Health Monitoring instances is configurable.

These are known use cases for Health Monitoring instances:

• Further or final instance can be realized on a remote machine.

[pervised Entity](#page-5-7).

**[vision Mode](#page-5-8)**

[Supervised Entitys](#page-5-7).

component.

[Alive Supervision](#page-4-3) and for aperiodic [Checkpoints](#page-4-4) it is called [Deadline Su-](#page-4-5)

The granularity of [Checkpoints](#page-4-4) is not fixed by the Health Monitoring. Few coarse-grained [Checkpoints](#page-4-4) limit the detection abilities of the Health Monitoring. For example, for an application with only one [Checkpoint](#page-4-4) the Health Monitoring is only capable of detecting that this application (or one part of this application) is cyclically running and check the timing constraints. In contrast, if that application has [Checkpoints](#page-4-4) at each block and branch, the Health Monitoring may also detect failures in the control flow of that application. Fine granularity of [Checkpoints](#page-4-4) causes

Health Monitoring allows the definition of different Supervision Modes. Different behavior of supervision functions can be configured for each [Supervision](#page-5-8)

Health Monitoring offers [Alive Supervision](#page-4-3), [Deadline Supervision](#page-4-5), [Logical Supervision](#page-5-2) and Health Channel Supervision. All supervision

Periodic [Supervised Entitys](#page-5-7) have constraints on the number of times they are executed within a given time span. By means of [Alive Supervision](#page-4-3), The Health Monitoring checks periodically if the [Checkpoints](#page-4-4) of a [Supervised Entity](#page-5-7) have been reached within the given limits. This means that Health Monitoring

Non-cyclic [Supervised Entitys](#page-5-7) have individual constraints on the timing between two [Checkpoints](#page-4-4). By means of [Deadline Supervision](#page-4-5), Health Monitoring checks the time span of transitions between two [Checkpoints](#page-4-4) of a [Supervised](#page-5-7) [Entity](#page-5-7). This means that Health Monitoring checks if some steps in a [Super](#page-5-7)[vised Entity](#page-5-7) take a time that is within the configured minimum and maximum limits.

[Logical Supervision](#page-5-2) is a fundamental technique for checking the correct execution of embedded system software. Please refer to the safety standards (IEC 61508

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

checks if a [Supervised Entity](#page-5-7) is run not too frequently or not too rarely.

a complex and large configuration of the Health Monitoring.

<span id="page-12-0"></span>**6.1.3 Execution of Supervision Functions**

functions can be invoked independently.

<span id="page-12-1"></span>**6.1.3.1 [Alive Supervision](#page-4-3)**

<span id="page-12-2"></span>**6.1.3.2 [Deadline Supervision](#page-4-5)**

<span id="page-12-3"></span>**6.1.3.3 [Logical Supervision](#page-5-2)**

13 of 54

[pervision](#page-4-5).

[Mode](#page-5-8).

or ISO26262) when [Logical Supervision](#page-5-2) is required. [Logical Supervision](#page-5-2) focuses on control flow errors, which cause a divergence from the valid (i.e. coded/ compiled) program sequence during the error-free execution of the application. An incorrect control flow occurs if one or more program instructions are processed either in the incorrect sequence or are not even processed at all. Control flow errors can lead

For the control flow graph this implies that every time the [Supervised Entity](#page-5-7) reports a new [Checkpoint](#page-4-4), it must be verified that there is a Transition configured be-

Using Health Channel Supervision the system integrator can hook external and debounced supervision results to the Health Monitoring. The platform integrator can create rules to resolve the dependencies between these supervision results and derive at actions when these rules evaluate to true or false. External supervision can

Based on the results of the Alive, Deadline and Logical supervision functions, the [Lo](#page-5-9)[cal Supervision Status](#page-5-9) of [Supervised Entitys](#page-5-7) and a [Global Supervi-](#page-5-10)

The [Local Supervision Status](#page-5-9) is calculated for each [Supervised Entity](#page-5-7) and a [Global Supervision Status](#page-5-10) is calculated based on the [Local Super-](#page-5-9)

Based on the results of supervision functions, Health Monitoring determines the

Health Monitoring controls the hardware watchdog. When the [Supervised En](#page-5-7)[titys](#page-5-7) are not correctly evaluated due to a programming error or memory failure in the watchdog protocol itself, it may still happen that the watchdog protocol erroneously sets the triggering condition and no watchdog reset will be caused. Therefore, it may

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

be routines like RAM test, ROM test, kernel status, Voltage monitoring etc.

[sion Status](#page-5-10) is calculated. Each status is determined by a state machine.

to data corruption, microcontroller resets, or fail-silence violations.

tween the previous [Checkpoint](#page-4-4) and the reported one.

<span id="page-13-0"></span>**6.1.3.4 Health Channel Supervision**

<span id="page-13-1"></span>**6.1.4 Determination of Supervision Status**

[vision Status](#page-5-9) of all [Supervised Entitys](#page-5-7).

<span id="page-13-2"></span>**6.1.5 Determination of Actions**

<span id="page-13-3"></span>**6.1.5.1 Rule Pocessing**

corresponding reaction.

14 of 54

<span id="page-13-4"></span>**6.1.5.2 Watchdog Control**

be needed to use [Supervised Entitys](#page-5-7) and [Checkpoints](#page-4-4) (or some other internal supervision mechanism) within watchdog protocol itself, while avoiding recursion in

Depending on the [Local Supervision Status](#page-5-9) of each [Supervised Entity](#page-5-7) and on the [Global Supervision Status](#page-5-10), the Health Monitoring initiates a number of mechanisms to recover from supervision failures. These range from local

The behavior of Health Monitoring is mode-dependent (see description of super-

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

error recovery within the [Supervised Entity](#page-5-7) to a global reset of the ECU.

The Health Monitoring has the following logical steps:

1. Execution of all Supervision Functions - see [6.2](#page-16-0)

2. Determination of Supervision Status - see [6.3](#page-28-0)

3. Determiniation of Actions - see [6.4](#page-37-0)

vision mode in [6.1.2](#page-11-0) and [\[2\]](#page-5-5)).

15 of 54

watchdog protocol.

<span id="page-14-0"></span>**6.1.5.3 Error Handling**

<span id="page-14-1"></span>**6.1.6 Functional Decomposition**

<span id="page-15-0"></span>**Figure 6.3: Main functions of Health Monitoring**

The Alive, Deadline and Logical supervision mechanisms supervise each [Super](#page-5-7)[vised Entity](#page-5-7). A [Supervised Entity](#page-5-7) may have between one and three mechanisms enabled. Based on the results from each of enabled mechanisms, the status of

When the status of each [Supervised Entity](#page-5-7) is determined, then based on each [Local Supervision Status](#page-5-9), the status of all [Supervised Entitys](#page-5-7) is deter-

Based on the results of Supervisions Functions (correct/incorrect), the Local Status of each [Supervised Entity](#page-5-7) is determined by means of the [Local Supervision](#page-5-9)

Based on [Local Supervision Status](#page-5-9) of each [Supervised Entity](#page-5-7), the [Global Supervision Status](#page-5-10) is determined by means of [Global Supervision](#page-5-10)

Based on the [Global Supervision Status](#page-5-10), the error handling and watchdog han-

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

the [Supervised Entity](#page-5-7) (called Local Status) is computed.

mined (called [Global Supervision Status](#page-5-10)).

[Status](#page-5-9) state machine [\(6.11\)](#page-29-3).

[Status](#page-5-10) state machine [\(6.12\)](#page-33-3).

16 of 54

dling take place (see Chapter [6.4\)](#page-37-0).

<span id="page-16-0"></span>**6.2 Execution of Supervision Functions and Determination of Su-**

[Supervised Entitys](#page-5-7) are the units of supervision for the Health Monitoring. Each [Supervised Entitys](#page-5-7) ([SupervisedEntity](#page-47-2)) can be supervised by a different

Each of three Supervision Functions results with a list of Results of Supervision Function for each [Supervised Entity](#page-5-7) ([SupervisedEntity](#page-47-2)) (highlighted in Blue on

At Health Monitoring initialization, all the Results are set to correct. This means that for every [Supervised Entity](#page-5-7) ([SupervisedEntity](#page-47-2)) there are three partial results (one from [Alive Supervision](#page-4-3), one from [Deadline Supervision](#page-4-5) and one

In a given mode, each [Supervised Entity](#page-5-7) ([SupervisedEntity](#page-47-2)) may have zero, one or more [Alive Supervisions](#page-4-3) ([AliveSupervision](#page-48-3)), each having one correc-

In a given mode, each [Supervised Entity](#page-5-7) ([SupervisedEntity](#page-47-2)) may have zero, one or more [Deadline Supervision](#page-4-5)s ([DeadlineSupervision](#page-49-1)), each having

In a given mode, each [Supervised Entity](#page-5-7) ([SupervisedEntity](#page-47-2)) may have zero, one or more [Logical Supervision](#page-5-2)s ([LogicalSupervision](#page-50-2)) (i.e. graphs) con-

In case there are zero active supervisions in a given mode, then Health Monitoring

The [Alive Supervision](#page-4-3) ([AliveSupervision](#page-48-3)) offers a mechanism to periodically check the execution reliability of one or several [Supervised Entitys](#page-5-7). This mechanism supports a check of cyclic timing constraints of independent [Supervised En-](#page-5-7)

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

sees no EXPIRED local stati, so the watchdog trigger condition can be invoked.

The following three supervision functions are executed at this stage:

Figure [6.3\)](#page-15-0), where each Result is either correct or incorrect.

**pervision Results**

supervision function or a combination of them.

• [Alive Supervision](#page-4-3) (see [6.2.1\)](#page-16-1)

• [Deadline Supervision](#page-4-5) (see [6.2.2\)](#page-20-0)

• [Logical Supervision](#page-5-2) (see [6.2.3\)](#page-23-1)

figured, each having one correct/incorrect result.

from [Logical Supervision](#page-5-2)).

one correct/incorrect result.

<span id="page-16-1"></span>**6.2.1 [Alive Supervision](#page-4-3)**

[titys](#page-5-7).

17 of 54

t/incorrect result.

<span id="page-17-0"></span>**6.2.1.1 [Alive Supervision](#page-4-3) Configuration**

**vision Mode**

Figure [6.5\)](#page-18-0)

18 of 54

To provide [Alive Supervision](#page-4-3) ([AliveSupervision](#page-48-3)), the[Checkpoint](#page-49-2)s and their timing constraints need to be configured. The simplest configuration for [AliveSuper-](#page-48-3)

<span id="page-17-1"></span>**Figure 6.4: Simplest [Alive Supervision](#page-4-3) [Checkpoint](#page-4-4) Configuration for a given Super-**

Moreover, it is also possible to have more than one [Checkpoint](#page-49-2) as shown in

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

[vision](#page-48-3) is one [Checkpoint](#page-49-2) without any Transitions, as shown in Figure [6.4\)](#page-17-1)

<span id="page-18-0"></span>**Figure 6.5: Multiple [Checkpoints](#page-4-4) for [Alive Supervision](#page-4-3) in one [SupervisedEntity](#page-47-2)**

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

**for a given Supervision Mode**

Each [Checkpoint](#page-49-2) can have its own set of [AliveSupervision](#page-48-3) Parameters. Transitions are not used by [AliveSupervision](#page-48-3). Although each [Checkpoint](#page-49-2) has its own parameters, it is the [SupervisedEntity](#page-47-2) for which status is determined based on the

The parameters of the [AliveSupervision](#page-48-3) depend on the Supervision Mode and are

None, some, or all of the[Checkpoint](#page-49-2)s of a [SupervisedEntity](#page-47-2) can be configured for [AliveSupervision](#page-48-3) in a given Mode. Moreover, in each Mode the [AliveSuper-](#page-48-3)

The [ExpectedAliveIndications](#page-49-3) (EAI) specifies the amount of expected alive indications from a given [Checkpoint](#page-49-2), within a fixed period of supervision cycles. The

An acceptable negative variation ([MinMargin](#page-49-5)) and acceptable positive variation ([Max-](#page-49-6)

The Health Monitoring has to support a configurable amount of independent [Su-](#page-5-7)

To send an Alive Indication, a [Supervised Entity](#page-5-7) ([SupervisedEntity](#page-47-2)) invokes the function ReportCheckpoint, which results with incrementation of an Alive

The periodic examination of the Counter of each [Checkpoint](#page-49-2) of a [SupervisedEn-](#page-47-2)

The Alive Reference Cycle (see [AliveReferenceCycle](#page-49-4)) is the property of an

**[SWS\_HM\_00098]** d The Health Monitoring shall perform for each [Alive Supervi](#page-4-3)[sion](#page-4-3) ([AliveSupervision](#page-48-3)) configured in the active Mode, the examination of the Alive Counter of each [Checkpoint](#page-49-2) of the [SupervisedEntity](#page-47-2). The examination shall be done at the period [AliveReferenceCycle](#page-49-4) of the corresponding [Alive Su-](#page-4-3)

<span id="page-19-1"></span>**[SWS\_HM\_00074]** dThe Health Monitoring shall examine an Alive Counter by checking if it is within the allowed tolerance (Expected - Min Margin; Expected + Max Margin) (see [ExpectedAliveIndications](#page-49-3), [MinMargin](#page-49-5), [MaxMargin](#page-49-6)). c*[\(RS\\_HM\\_09125\)](#page-6-4)*

If any [Checkpoint](#page-49-2) of a [SupervisedEntity](#page-47-2) fails the examination, then the result of

**[SWS\_HM\_00115]** d If the Health Monitoring detects a deviation between the counted Alive Indications and the expected amount of alive indications (including tolerance margins), for any [Checkpoint](#page-49-2) of a [SupervisedEntity](#page-47-2), then [Alive Supervision](#page-4-3) at

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

[tity](#page-47-2) by the Health Monitoring happens at every [AliveReferenceCycle](#page-49-4).

<span id="page-19-2"></span>[AliveSupervision](#page-48-3) of a [Checkpoint](#page-49-2) in a given [Supervision Mode](#page-5-8).

<span id="page-19-3"></span>[Alive Supervision](#page-4-3) for the [SupervisedEntity](#page-47-2) is set to incorrect.

[pervision](#page-4-3) ([AliveSupervision](#page-48-3)). c*[\(RS\\_HM\\_09125\)](#page-6-4)*

defined per [Checkpoint](#page-49-2) (and not globally for the whole [SupervisedEntity](#page-47-2)).

frequency of[Checkpoint](#page-49-2)s.

[Margin](#page-49-6)) can be configured.

Counter for the [Checkpoint](#page-49-2).

20 of 54

[pervised Entitys](#page-5-7).

[vision](#page-48-3) options of[Checkpoint](#page-49-2)s can be different.

period length is defined by [AliveReferenceCycle](#page-49-4).

<span id="page-19-0"></span>**6.2.1.2 [Alive Supervision](#page-4-3) Algorithm**

this [AliveReferenceCycle](#page-49-4) for this [SupervisedEntity](#page-47-2) shall be defined as incor-

Health Monitoring only checks the Checkpoints that are configured for the current Su-

<span id="page-20-2"></span>**[SWS\_HM\_00083]** dThe Health Monitoring shall not perform the examination of the Alive Counter of a [Checkpoint](#page-49-2) if no corresponding [Alive Supervision](#page-4-3) ([AliveSupervision](#page-48-3)) is defined in the current Supervision Mode. c*[\(RS\\_HM\\_09125\)](#page-6-4)*

[Deadline Supervision](#page-4-5) ([DeadlineSupervision](#page-49-1)) checks the timing constraints of non-cyclic [Supervised Entitys](#page-5-7). In these [Supervised Entitys](#page-5-7), a certain event happens and a following event happens within a given time span. This time

For every [DeadlineSupervision](#page-49-1), two[Checkpoint](#page-49-2)s connected by a Transition are configured. The Deadline is attached to the Transition from the start [Checkpoint](#page-49-2) to the end [Checkpoint](#page-49-2). The simplest [DeadlineSupervision](#page-49-1) configuration contains

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

rect. Otherwise, it shall be defined as correct. c*[\(RS\\_HM\\_09125\)](#page-6-4)*

span can have a maximum and minimum deadline (time window).

two [Checkpoint](#page-49-2)s and one Transition, as shown in Figure [6.6\)](#page-21-0)

<span id="page-20-1"></span>**6.2.2.1 [Deadline Supervision](#page-4-5) Configuration**

pervision Mode.

21 of 54

<span id="page-20-0"></span>**6.2.2 [Deadline Supervision](#page-4-5)**

<span id="page-21-0"></span>**Figure 6.6: Simplest [Deadline Supervision](#page-4-5) Configuration for a given Supervision**

More than one Transition can be defined in a [SupervisedEntity](#page-47-2). The Transitions and[Checkpoint](#page-49-2)s do not have to form a closed graph. Since only the start and end[Checkpoint](#page-49-2)s are considered by this Supervision Function, there can be independent graphs, as shown in Figure [6.7\)](#page-22-0). Moreover, the[Checkpoint](#page-49-2)s can be chained.

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

**Mode**

<span id="page-22-0"></span>**Figure 6.7: Multiple Transitions for [Deadline Supervision](#page-4-5) in one [Supervised En-](#page-5-7)**

The configuration of [DeadlineSupervision](#page-49-1) is similar to the one of [AliveSuper-](#page-48-3)

The parameters of the [Deadline Supervision](#page-4-5) (see [DeadlineSupervision](#page-49-1)) depend on the Supervision Mode ([ModeDependentSettings](#page-48-4)) and are defined for per a set of two[Checkpoint](#page-49-2)s. None, some, or all of the[Checkpoint](#page-49-2)s of a [Super-](#page-47-2)

A [DeadlineSupervision](#page-49-1) is defined as a set of Transitions with time constraints. A Transition is defined as two references to two[Checkpoint](#page-49-2)s, called Deadline Start [Checkpoint](#page-49-2) and Deadline End [Checkpoint](#page-49-2) (DeadlineStart and DeadlineEnd, see [DeadlineSupervision](#page-49-1)). A Transition has minimum and maximum time [MinDead-](#page-49-7)

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

[visedEntity](#page-47-2) can be configured for [DeadlineSupervision](#page-49-1) in a given Mode.

**[tity](#page-5-7) for a given Supervision Mode**

[vision](#page-48-3).

23 of 54

[line](#page-49-7), [MaxDeadline](#page-49-8).

<span id="page-23-0"></span>**6.2.2.2 [Deadline Supervision](#page-4-5) Algorithm**

tion of [DeadlineSupervision](#page-49-1).

<span id="page-23-4"></span>maximum limit ([MaxDeadline](#page-49-8)).

as correct. c*[\(RS\\_HM\\_09235\)](#page-8-0)*

<span id="page-23-6"></span>correct. c*[\(RS\\_HM\\_09235\)](#page-8-0)*

<span id="page-23-1"></span>**6.2.3 [Logical Supervision](#page-5-2)**

the correct sequence.

24 of 54

When a Deadline Start [Checkpoint](#page-4-4) (i.e. the [Checkpoint](#page-49-2) referenced by DeadlineStart, see [DeadlineSupervision](#page-49-1)) is reached, a [SupervisedEntity](#page-47-2) invokes the function ReportCheckpoint (see [SWS\_HM\_00447]), which results with the execu-

The [Deadline Supervision](#page-4-5) algorithm will calculate the time expired between the

The calculation is performed either at the occurrence of the Deadline End [Checkpoint](#page-49-2) or at the moment the elapsed time after Deadline Start [Checkpoint](#page-49-2) is above the

**[SWS\_HM\_00294]** d If the time difference between the Deadline End [Checkpoint](#page-49-2) and the Deadline Start [Checkpoint](#page-49-2) is not within the minimum and the maximum limits ([MinDeadline](#page-49-7) and [MaxDeadline](#page-49-8)), then the result of [DeadlineSupervision](#page-49-1) for this [SupervisedEntity](#page-47-2) shall be defined as incorrect. Otherwise, it shall be defined

<span id="page-23-2"></span>**[SWS\_HM\_00228]** d If the Deadline End [Checkpoint](#page-49-2) is not reached before the maximum limit ([MaxDeadline](#page-49-8)), then the result of [DeadlineSupervision](#page-49-1) for this [Su-](#page-47-2)

<span id="page-23-3"></span>**[SWS\_HM\_00229]** d When a given Deadline Start [Checkpoint](#page-49-2) is reached two or more times before the expiration of the maximum limit without reaching the corresponding Deadline End [Checkpoint](#page-49-2), this shall be considered as an error and the result of the [DeadlineSupervision](#page-49-1) for this [SupervisedEntity](#page-47-2) shall be considered as in-

**[SWS\_HM\_00354]** d When a given Deadline End [Checkpoint](#page-49-2) is reached before the occurrence of the corresponding Deadline Start [Checkpoint](#page-49-2), the function ReportCheckpoint [SWS\_HM\_00447] shall ignore this [Checkpoint](#page-49-2) and not update the result of the Deadline Supervision for the Supervised Entity. c*[\(RS\\_HM\\_09235\)](#page-8-0)*

This means also that it is not considered as an error by [DeadlineSupervision](#page-49-1) if a

<span id="page-23-5"></span>**[SWS\_HM\_00299]** d For any reported [Checkpoint](#page-49-2) that is neither a Deadline Start [Checkpoint](#page-49-2) nor a Deadline End [Checkpoint](#page-49-2) , the function ReportCheckpoint (see [SWS\_HM\_00447]) shall ignore this [Checkpoint](#page-49-2) and not update the result of

[Logical Supervision](#page-5-2) checks if the code of [Supervised Entitys](#page-5-7) is executed in

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

given Deadline End [Checkpoint](#page-49-2) is reached several times in a sequence.

the Deadline Supervision for the Supervised Entity. c*[\(RS\\_HM\\_09235\)](#page-8-0)*

Deadline Start [Checkpoint](#page-49-2) and the Deadline End [Checkpoint](#page-49-2).

[pervisedEntity](#page-47-2) shall be defined as incorrect. c*[\(RS\\_HM\\_09235\)](#page-8-0)*

<span id="page-24-0"></span>**6.2.3.1 [Logical Supervision](#page-5-2) Configuration**

which contains the [Checkpoint](#page-49-2)s CP0-0 to CP0-6.

[LogicalSupervision](#page-50-2) container.

are not possible.

25 of 54

For every [Logical Supervision](#page-5-2) ([LogicalSupervision](#page-50-2)), there is a graph of [Checkpoint](#page-49-2)s connected by Transitions. The graph abstracts the behavior of the [SupervisedEntity](#page-47-2). There is a 1 to 1 correspondance between a Graph and the

In addition, a [Checkpoint](#page-4-4) shall belong to maximum one Graph, overlapping Graphs

As an example for a [SupervisedEntity](#page-47-2), let us consider the following code fragment,

**Figure 6.8: Example of [Checkpoints](#page-4-4)**

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

This [SupervisedEntity](#page-47-2) can be represented by the Graph shown in Figure [6.9.](#page-25-0)

SE0

CP0-0

CP0-1

CP0-2

CP0-3 CP0-4

CP0-5

CP0-6

<span id="page-25-0"></span>**Figure 6.9: Example Control Flow Graph**

A more abstract view of the [SupervisedEntity](#page-47-2) is given by the Graph shown in Figure [6.10\)](#page-26-0), where the [Checkpoint](#page-49-2) CP0-1 represents the complete while loop.

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

SE0

CP0-0

CP0-1

CP0-6

<span id="page-26-0"></span>**Figure 6.10: Abstracted Example Control Flow Graph**

In a Graphs, [Checkpoint](#page-49-2)s can belong to the same [SupervisedEntity](#page-47-2) or to different [Supervised Entitys](#page-5-7), no restriction is imposed. The transitions between

The parameters of the Graphs (see [LogicalSupervision](#page-50-2)) are the Transitions that are contained in a Supervision Mode (see [ModeDependentSettings](#page-48-4)). Each Transition connects two [Checkpoint](#page-49-2)s. The [Checkpoint](#page-49-2)s exist irrespective if they are

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

[Checkpoint](#page-49-2)s in a Graph are dependent on the Supervision Mode.

connected by any transitions.

<span id="page-27-0"></span>**6.2.3.2 [Logical Supervision](#page-5-2) Algorithm**

is considered as inactive.

each Graph. c*[\(RS\\_HM\\_09222\)](#page-7-0)*

[Supervision](#page-5-2) algorithm.

Graph as inactive. c*[\(RS\\_HM\\_09222\)](#page-7-0)*

[Checkpoint](#page-49-2)s with which a Graph can start.

<span id="page-27-1"></span>newly reported [Checkpoint](#page-49-2) is allowed.

2. Else (i.e. the Graph is active), then:

<span id="page-27-2"></span>[tity](#page-47-2)

checks:

28 of 54

Immediately after initialization of the Health Monitoring, there has not yet been a [Checkpoint](#page-49-2) reported, i.e. all the [Supervised Entitys](#page-5-7) are passive. Each Graph

Each Graph represents one [LogicalSupervision](#page-50-2), but it may spans across possibly several [Supervised Entitys](#page-5-7). Assuming N Graphs that cross a [Supervised En](#page-5-7)[tity](#page-5-7), this implies N results from the [LogicalSupervision](#page-50-2) for the [SupervisedEn-](#page-47-2)

**[SWS\_HM\_00271]** dThe Health Monitoring shall mantain the activity status of

<span id="page-27-4"></span>**[SWS\_HM\_00296]** dAt the initialization, the Health Monitoring shall consider each

Each Graph may have one or more Initial [Checkpoint](#page-49-2)s. Initial [Checkpoint](#page-49-2)s are

To notify reaching a [Checkpoint](#page-49-2), a [SupervisedEntity](#page-47-2) invokes the function ReportCheckpoint (see [SWS\_HM\_00447]), which results with execution of [Logical](#page-5-2)

Because a [Checkpoint](#page-49-2) can belong to only one Graph, the function ReportCheckpoint [SWS\_HM\_00447] is able to identify to which Graph a [Checkpoint](#page-49-2) belongs.

<span id="page-27-3"></span>**[SWS\_HM\_00295]** d The function ReportCheckpoint [SWS\_HM\_00447] shall iden-

If a Graph is active, the function ReportCheckpoint [SWS\_HM\_00447] checks for each new [Checkpoint](#page-49-2) if the Transition between the stored [Checkpoint](#page-49-2) and the

**[SWS\_HM\_00252]** d The function ReportCheckpoint [SWS\_HM\_00447] shall verify if the reported [Checkpoint](#page-49-2) belonging to a Graph is a correct one by the following

a. If the [Checkpoint](#page-49-2) is an Initial [Checkpoint](#page-49-2) (see LogicalSuperision), then the result of this [Logical Supervision](#page-5-2) within the [SupervisedEntity](#page-47-2)

a. If the reported [Checkpoint](#page-49-2) is a successor of the stored [Checkpoint](#page-49-2) within the Graph of the reported [Checkpoint](#page-49-2) (this means there is a Transition with [Source](#page-50-3) and [Destination](#page-50-4)), then the result of this [Logical Supervision](#page-5-2) for [SupervisedEntity](#page-47-2) of the reported [Checkpoint](#page-49-2) is correct, otherwise incorrect. The above requirement means that in case of an incorrect transition, the

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

tify to which one Graph a reached [Checkpoint](#page-49-2) belongs. c*[\(RS\\_HM\\_09222\)](#page-7-0)*

1. If the Graph of the reported [Checkpoint](#page-49-2) is inactive, then:

of the reported [Checkpoint](#page-49-2) is correct, otherwise incorrect.

[SupervisedEntity](#page-47-2) that is considered as erroneous is the one that reported

If a [Checkpoint](#page-49-2) is one of the initial [Checkpoint](#page-49-2)s of a Graph, then the Graph is set

Note that if a Graph contains multiple initial [Checkpoint](#page-49-2)s, either of them are allowed to be entered when the Graph is inactive: when an initial Checkpoint is reported, the corresponding Graph becomes active, so another initial Checkpoint is allowed only if a Transition is configured from the first Checkpoint to the second one as a Graph can

**[SWS\_HM\_00331]** d If the result of the [Logical Supervision](#page-5-2) triggered by ReportCheckpoint [SWS\_HM\_00447] is correct and the [Checkpoint](#page-49-2) is defined as a final one, then the function ReportCheckpoint [SWS\_HM\_00447] shall set Graph as inactive. After a final checkpoint, only initial checkpoints are possible. c

**[SWS\_HM\_00297]** d For any reported [Checkpoint](#page-49-2) that does not belong to any Graph, the function ReportCheckpoint shall ignore it and not update the result of the [Log-](#page-5-2)

This is because the checkpoint may be used by other Supervision Functions (Alive or

<span id="page-28-2"></span>**[SWS\_HM\_00273]** d If the function ReportCheckpoint [SWS\_HM\_00447] determines that the result of the [Logical Supervision](#page-5-2) for the given [Checkpoint](#page-49-2) is true, and the [Checkpoint](#page-49-2) is the initial one (see [LogicalSupervision](#page-50-2)), then the Graph corresponding to the [Checkpoint](#page-49-2) shall be considered as active. c

Based on the Supervision Results determined in section [6.2,](#page-16-0) the [Local Supervi](#page-5-9)[sion Status](#page-5-9) and [Global Supervision Status](#page-5-10) (see [LocalSupervision](#page-50-5) and

The [Local Supervision Status](#page-5-9) state machine determines the status of the [Su-](#page-47-2)

2. Current values of: result of [AliveSupervision](#page-48-3), result of [DeadlineSupervi-](#page-49-1)

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

— AUTOSAR CONFIDENTIAL —

[ical Supervision](#page-5-2) for the [SupervisedEntity](#page-47-2). c*[\(RS\\_HM\\_09222\)](#page-7-0)*

the incorrect [Checkpoint](#page-49-2).

<span id="page-28-4"></span>have only one active checkpoint at a specific time.

<span id="page-28-0"></span>**6.3 Determination of Supervision Status**

<span id="page-28-1"></span>**6.3.1 Determination of [Local Supervision Status](#page-5-9)**

[pervisedEntity](#page-47-2). This is done based on the following:

[sion](#page-49-1), result of [LogicalSupervision](#page-50-2).

1. Previous value of the [Local Supervision Status](#page-5-9),

[GlobalSupervision](#page-50-6)) is determined.

c*[\(RS\\_HM\\_09222\)](#page-7-0)*

<span id="page-28-3"></span>*[\(RS\\_HM\\_09222\)](#page-7-0)*

Deadline).

29 of 54

*[\(RS\\_HM\\_09222\)](#page-7-0)*

as active.

The change in the Local Status state machine is done at the time defined in [6.2.1.2,](#page-19-0) [6.2.2.2](#page-23-0) and [6.2.3.2.](#page-27-0) The state machine is initialized at the initialization of the Health

**[SWS\_HM\_00200]** dThe Health Monitoring shall track the [Local Supervi](#page-5-9)[sion Status](#page-5-9) of each [SupervisedEntity](#page-47-2). c*[\(RS\\_HM\\_09222,](#page-7-0) [RS\\_HM\\_09125,](#page-6-4)*

Figure [6.11.](#page-29-3) shows the state machine for [Local Supervision Status](#page-5-9) of a [Su-](#page-47-2)

**[SWS\_HM\_00441]** d The Health Monitoring shall have the local statuses defined

<span id="page-29-3"></span>**Figure 6.11: [Local Supervision Status](#page-5-9)**

For the transitions between the states of the [Local Supervision Status](#page-5-9) the fol-

<span id="page-29-1"></span>**[SWS\_HM\_00268]** d If Health Monitoring successfully initialized, then for each [Su](#page-47-2)[pervisedEntity](#page-47-2) that is referenced from the Initial Supervision Mode (InitialMode) (i.e. each [SupervisedEntity](#page-47-2) that is activated in the initial mode), the Health [M](#page-47-2)onitoring shall set the [Local Supervision Status](#page-5-9) for this [SupervisedEn-](#page-47-2)

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

in Figure [6.11.](#page-29-3) c*[\(RS\\_HM\\_09222,](#page-7-0) [RS\\_HM\\_09125,](#page-6-4) [RS\\_HM\\_09235\)](#page-8-0)*

<span id="page-29-0"></span>Monitoring.

*[RS\\_HM\\_09235\)](#page-8-0)*

lowing rules apply:

30 of 54

<span id="page-29-2"></span>[pervisedEntity](#page-47-2) with all possible states.

[tity](#page-47-2) to LOCAL\_STATUS\_OK. (see Transition 10 in Figure [6.11\)](#page-29-3). c*[\(RS\\_HM\\_09222,](#page-7-0)*

<span id="page-30-3"></span>**[SWS\_HM\_00269]** dIf Health Monitoring successfully initialized, then for each [Su](#page-47-2)[pervisedEntity](#page-47-2) that is not referenced from the Initial Mode (InitialMode), the Health Monitoring shall set the [Local Supervision Status](#page-5-9) for this [Super](#page-47-2)[visedEntity](#page-47-2) to LOCAL\_STATUS\_DEACTIVATED (see Transition 11 in Figure [6.11\)](#page-29-3)

If Health Monitoring successfully initialized and the parameter InitialMode of this [Su](#page-47-2)[pervisedEntity](#page-47-2) in InitialMode is not configured to LOCAL\_STATUS\_OK then the Health Monitoring shall set the [Local Supervision Status](#page-5-9) for this [Super](#page-47-2)[visedEntity](#page-47-2) to LOCAL\_STATUS\_DEACTIVATED. (see Transition 11 in Figure [6.11\)](#page-29-3).

<span id="page-30-0"></span>**[SWS\_HM\_00201]** dIf all values in three sets of results of Supervision (results of [AliveSupervision](#page-48-3), results of [DeadlineSupervision](#page-49-1), results of [LogicalSu](#page-50-2)[pervision](#page-50-2)) for the [SupervisedEntity](#page-47-2) are correct and the [SupervisedEn](#page-47-2)[tity](#page-47-2) was in [Local Supervision Status](#page-5-9) LOCAL\_STATUS\_OK, then the Health Monitoring shall leave the [SupervisedEntity](#page-47-2) in the [Local Supervision Sta](#page-5-9)[tus](#page-5-9) LOCAL\_STATUS\_OK (see Transition 1 in Figure [6.11\)](#page-29-3). c*[\(RS\\_HM\\_09222,](#page-7-0)*

<span id="page-30-1"></span>**[SWS\_HM\_00202]** dIf the [SupervisedEntity](#page-47-2) was in [Local Supervision Sta-](#page-5-9)

1. (At least one result of [AliveSupervision](#page-48-3) of the [SupervisedEntity](#page-47-2) is incorrect and a Failure Tolerance of zero is configured (see configuration parameter

2. If the result of at least one [DeadlineSupervision](#page-49-1) of the [SupervisedEntity](#page-47-2) or the result of at least one Logical Supervision of the [SupervisedEntity](#page-47-2) is

THEN the Health Monitoring shall change the [Local Supervision Status](#page-5-9) to LOCAL\_STATUS\_EXPIRED (see Transition (2) in Figure [6.11\)](#page-29-3). c*[\(RS\\_HM\\_09222,](#page-7-0)*

The below requirements shows the important difference of [AliveSupervision](#page-48-3) versus [DeadlineSupervision](#page-49-1) and [LogicalSupervision](#page-50-2): the [AliveSupervision](#page-48-3)

<span id="page-30-2"></span>**[SWS\_HM\_00203]** dIf the Supervised Entity was in [Local Supervision](#page-5-9)

1. (If the result of at least one [AliveSupervision](#page-48-3) of the [SupervisedEntity](#page-47-2) is incorrect and a Failure Tolerance greater than zero is configured (see configura-

2. If all the results of [DeadlineSupervision](#page-49-1) of the [SupervisedEntity](#page-47-2) and all

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

results of Logical Supervision of the [SupervisedEntity](#page-47-2) are correct),

tion parameter [FailedSupervisionCyclesTolerance](#page-51-1)) AND

*[RS\\_HM\\_09125,](#page-6-4) [RS\\_HM\\_09235\)](#page-8-0)*

*[RS\\_HM\\_09125,](#page-6-4) [RS\\_HM\\_09235\)](#page-8-0)*

[tus](#page-5-9) LOCAL\_STATUS\_OK AND:

incorrect),

31 of 54

c*[\(RS\\_HM\\_09222,](#page-7-0) [RS\\_HM\\_09125,](#page-6-4) [RS\\_HM\\_09235\)](#page-8-0)*

[FailedSupervisionCyclesTolerance](#page-51-1)) OR

*[RS\\_HM\\_09125,](#page-6-4) [RS\\_HM\\_09235,](#page-8-0) [RS\\_HM\\_09163\)](#page-7-1)*

has an error tolerance for failed reference cycles.

[Status](#page-5-9) LOCAL\_STATUS\_OK AND:

THEN the Health Monitoring shall change the [Local Supervision Status](#page-5-9) to LOCAL\_STATUS\_FAILED and increment the counter for failed supervision reference cycles (see Transition (3) in Figure [6.11\)](#page-29-3). c*[\(RS\\_HM\\_09222,](#page-7-0) [RS\\_HM\\_09125,](#page-6-4)*

<span id="page-31-0"></span>**[SWS\_HM\_00204]** d If the [SupervisedEntity](#page-47-2) was in [Local Supervision Sta-](#page-5-9)

1. (If the result of at least one [AliveSupervision](#page-48-3) is incorrect and the counter for failed supervision reference cycles does not exceed the configured Failure Tolerance (see parameter [FailedSupervisionCyclesTolerance](#page-51-1)) AND

2. If all the results of [Deadline Supervision](#page-4-5)s of the [SupervisedEntity](#page-47-2) and all the result of [LogicalSupervision](#page-50-2) of the [SupervisedEntity](#page-47-2) are correct),

THEN the Health Monitoring shall keep the [Local Supervision Status](#page-5-9) in LOCAL\_STATUS\_FAILED and increment the counter for failed supervision reference cycles (see Transition (4) in Figure [6.11\)](#page-29-3). c*[\(RS\\_HM\\_09222,](#page-7-0) [RS\\_HM\\_09125,](#page-6-4)*

**[SWS\_HM\_00300]** dIf the [SupervisedEntity](#page-47-2) was in [Local Supervision Sta-](#page-5-9)

1. (If all the results of [AliveSupervision](#page-48-3) of the [SupervisedEntity](#page-47-2) are correct

2. If all the result of [DeadlineSupervision](#page-49-1) of the [SupervisedEntity](#page-47-2) and all the result of Logical Supervision of the [SupervisedEntity](#page-47-2) are correct),

THEN the Health Monitoring shall keep the [Local Supervision Status](#page-5-9) in LOCAL\_STATUS\_FAILED and decrement the counter for failed supervision reference cycles (see Transition (4) in Figure [6.11\)](#page-29-3). c*[\(RS\\_HM\\_09222,](#page-7-0) [RS\\_HM\\_09125,](#page-6-4)*

**[SWS\_HM\_00205]** d If the [SupervisedEntity](#page-47-2) was in [Local Supervision Sta-](#page-5-9)

1. (If all the results of [AliveSupervision](#page-48-3) of the [SupervisedEntity](#page-47-2) are correct

2. If all the results of [Deadline Supervision](#page-4-5)s of the [SupervisedEntity](#page-47-2) and all the results of Logical Supervision of the [SupervisedEntity](#page-47-2) are correct),

THEN the Health Monitoring shall change the [Local Supervision Status](#page-5-9) to LO-CAL\_STATUS\_OK and decrement the counter for failed supervision reference cycles (see Transition (5) in Figure [6.11\)](#page-29-3). c*[\(RS\\_HM\\_09222,](#page-7-0) [RS\\_HM\\_09125,](#page-6-4) [RS\\_HM\\_09235,](#page-8-0)*

**[SWS\_HM\_00206]** d If the [SupervisedEntity](#page-47-2) was in [Local Supervision Sta-](#page-5-9)

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

and the counter for failed supervision reference cycles equals 1) AND

and the counter for failed supervision reference cycles is > 1) AND

*[RS\\_HM\\_09235,](#page-8-0) [RS\\_HM\\_09163\)](#page-7-1)*

<span id="page-31-3"></span>*[RS\\_HM\\_09235,](#page-8-0) [RS\\_HM\\_09163\)](#page-7-1)*

<span id="page-31-1"></span>*[RS\\_HM\\_09235,](#page-8-0) [RS\\_HM\\_09163\)](#page-7-1)*

<span id="page-31-2"></span>*[RS\\_HM\\_09163\)](#page-7-1)*

32 of 54

[tus](#page-5-9) LOCAL\_STATUS\_FAILED AND:

[tus](#page-5-9) LOCAL\_STATUS\_FAILED AND:

[tus](#page-5-9) LOCAL\_STATUS\_FAILED AND:

[tus](#page-5-9) LOCAL\_STATUS\_FAILED AND:

1. (If at least one result of [AliveSupervision](#page-48-3) is incorrect and the counter for failed supervision reference cycles exceeds the configured Failure Tolerance (see

2. If at least one result of [DeadlineSupervision](#page-49-1) of the [SupervisedEntity](#page-47-2) or at least one the result of Logical Supervision of the [SupervisedEntity](#page-47-2) is

THEN the Health Monitoring shall change the [Local Supervision Status](#page-5-9) to LOCAL\_STATUS\_EXPIRED (see Transition (6) in Figure [6.11\)](#page-29-3). c*[\(RS\\_HM\\_09222,](#page-7-0)*

**[SWS\_HM\_00207]** d If the [SupervisedEntity](#page-47-2) was in [Local Supervision Sta](#page-5-9)[tus](#page-5-9) LOCAL\_STATUS\_OK and there is a switch to a mode which deactivates the [SupervisedEntity](#page-47-2), then the Health Monitoring shall change the [Local](#page-5-9) [Supervision Status](#page-5-9) to LOCAL\_STATUS\_DEACTIVATED (see Transition (7) in Figure [6.11\)](#page-29-3). c*[\(RS\\_HM\\_09222,](#page-7-0) [RS\\_HM\\_09125,](#page-6-4) [RS\\_HM\\_09235,](#page-8-0) [RS\\_HM\\_09253\)](#page-9-0)*

<span id="page-32-4"></span>**[SWS\_HM\_00291]** dIf the [SupervisedEntity](#page-47-2) was in [Local Supervision Sta](#page-5-9)[tus](#page-5-9) LOCAL\_STATUS\_FAILED and there is a switch to a mode in which the [Su](#page-47-2)[pervisedEntity](#page-47-2) is Deactivated, then the Health Monitoring shall change the [Local Supervision Status](#page-5-9) to LOCAL\_STATUS\_DEACTIVATED (see Transition (12) in Figure [6.11\)](#page-29-3). c*[\(RS\\_HM\\_09222,](#page-7-0) [RS\\_HM\\_09125,](#page-6-4) [RS\\_HM\\_09235,](#page-8-0)*

Note that the above requirement is only applicable for the LOCAL\_STATUS\_FAILED

**[SWS\_HM\_00208]** d If the [SupervisedEntity](#page-47-2) was in the [Local Supervi](#page-5-9)[sion Status](#page-5-9) LOCAL\_STATUS\_DEACTIVATED, the functions ReportCheckpoint [SWS\_HM\_00447] and the Health Monitoring shall not perform any Supervision Functions for this [Supervised Entity](#page-5-7) and leave the [Local Supervision Status](#page-5-9) in the state LOCAL\_STATUS\_DEACTIVATED. (see Transition (8) in Figure [6.11\)](#page-29-3) c

**[SWS\_HM\_00209]** d If the [SupervisedEntity](#page-47-2) was in [Local Supervision Sta](#page-5-9)[tus](#page-5-9) LOCAL\_STATUS\_DEACTIVATED and there is a switch to a mode in which the [Su](#page-47-2)[pervisedEntity](#page-47-2) is active, then the Health Monitoring shall change the [Local](#page-5-9) [Supervision Status](#page-5-9) to LOCAL\_STATUS\_OK. (see Transition (9) in Figure [6.11\)](#page-29-3) c

Based on the [Local Supervision Status](#page-5-9) of all [Supervised Entitys](#page-5-7) of a software subsystem, the [Global Supervision Status](#page-5-10) is computed. There may be one or few [Global Supervision Status](#page-5-10) on the whole software (but only one

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

<span id="page-32-3"></span>*[\(RS\\_HM\\_09222,](#page-7-0) [RS\\_HM\\_09125,](#page-6-4) [RS\\_HM\\_09235,](#page-8-0) [RS\\_HM\\_09253\)](#page-9-0)*

*[\(RS\\_HM\\_09222,](#page-7-0) [RS\\_HM\\_09125,](#page-6-4) [RS\\_HM\\_09235,](#page-8-0) [RS\\_HM\\_09253\)](#page-9-0)*

<span id="page-32-0"></span>**6.3.2 Determination of [Global Supervision Status](#page-5-10)**

[Global Supervision Status](#page-5-10) for a Classic Platform).

configuration parameter [FailedSupervisionCyclesTolerance](#page-51-1)) OR

incorrect),

*[RS\\_HM\\_09253\)](#page-9-0)*

33 of 54

<span id="page-32-1"></span>*[RS\\_HM\\_09125,](#page-6-4) [RS\\_HM\\_09235,](#page-8-0) [RS\\_HM\\_09163\)](#page-7-1)*

<span id="page-32-2"></span>status, but not for LOCAL\_STATUS\_EXPIRED.

The [Global Supervision Status](#page-5-10) has similar values as the [Local](#page-5-9) [Supervision Status](#page-5-9). The main differences are the addition of the GLOBAL\_STATUS\_STOPPED value. Figure in Figure [6.12\)](#page-33-3) shows the values

**[SWS\_HM\_00440]** d The Health Monitoring shall have the global statuses speci-

<span id="page-33-3"></span>**Figure 6.12: [Global Supervision Status](#page-5-10)**

<span id="page-33-0"></span>**[SWS\_HM\_00213]** dThe Health Monitoring shall have one [Global Super](#page-5-10)[vision Status](#page-5-10) for a software subsystem. c*[\(RS\\_HM\\_09222,](#page-7-0) [RS\\_HM\\_09125,](#page-6-4)*

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

fied in Figure [6.12.](#page-33-3) c*[\(RS\\_HM\\_09222,](#page-7-0) [RS\\_HM\\_09125,](#page-6-4) [RS\\_HM\\_09235\)](#page-8-0)*

<span id="page-33-2"></span>and Transitions between them.

<span id="page-33-1"></span>*[RS\\_HM\\_09235\)](#page-8-0)*

**[SWS\_HM\_00387]** d The [Global Supervision Status](#page-5-10) shall be statically initialized with GLOBAL\_STATUS\_DEACTIVATED (see Transition (18) in Figure [6.12\)](#page-33-3). c

The Health Monitoring provides a feature to postpone the error reaction (the error reaction being not setting a correct trigger condition) for a configurable amount of time measured in multiples of the Supervision Cycle (Supervision cycle is the period at which the Health Monitoring is performed), named Expired Supervision Tolerance (see configuration parameter [ExpiredSupervisionCyclesTolerance](#page-50-7)). The Expired Supervision Tolerance is implemented within the state machine of the [Global Supervision Status](#page-5-10). The defined state machine is in the state

<span id="page-34-2"></span>**[SWS\_HM\_00214]** dThe Health Monitoring shall calculate the [Global Supervision](#page-5-10) [Status](#page-5-10) in every Supervision cycle. The function shall compute the Global Supervision

The cyclic update of [Global Supervision Status](#page-5-10) is necessary to trigger the timely transition from GLOBAL\_STATUS\_EXPIRED to GLOBAL\_STATUS\_STOPPED.

<span id="page-34-3"></span>**[SWS\_HM\_00285]** d If the Health Monitoring was successfully initialized, the [Global](#page-5-10) [Supervision Status](#page-5-10) shall be set to GLOBAL\_STATUS\_OK (see Transition (13) in

<span id="page-34-4"></span>**[SWS\_HM\_00286]** d If the [Global Supervision Status](#page-5-10) was GLOBAL\_STATUS\_OK and the Health Monitoring is deactivated, then the [Global](#page-5-10) [Supervision Status](#page-5-10) shall be set to GLOBAL\_STATUS\_DEACTIVATED (see Transition (14), (15), (16) and (17) in Figure [6.12\)](#page-33-3) c*[\(RS\\_HM\\_09222,](#page-7-0) [RS\\_HM\\_09125,](#page-6-4)*

It has to be considered carefully that a deactivation of Health Monitoring when it is in states GLOBAL\_STATUS\_EXPIRED or GLOBAL\_STATUS\_STOPPED can hinder

**[SWS\_HM\_00078]** d If the [Global Supervision Status](#page-5-10) was GLOBAL\_STATUS\_OK and the [Local Supervision Status](#page-5-9) of all [Supervised](#page-5-7) [Entitys](#page-5-7) are either LOCAL\_STATATUS\_OK or LOCAL\_STATUS\_DEACTIVATED then the Health Monitoring shall keep the [Global Supervision Status](#page-5-10) GLOBAL\_STATUS\_OK (see Transitions(1) in Figure [6.12\)](#page-33-3) c*[\(RS\\_HM\\_09222,](#page-7-0)*

**[SWS\_HM\_00076]** dIf the [Global Supervision Status](#page-5-10) was GLOBAL\_STATUS\_OK, the [Local Supervision Status](#page-5-9) of at least one [Super](#page-5-7)[vised Entity](#page-5-7) is LOCAL\_STATUS\_FAILED, and no [SupervisedEntity](#page-47-2) is in [Lo](#page-5-9)[cal Supervision Status](#page-5-9) LOCAL\_STATUS\_EXPIRED, then the Health Monitoring shall change the [Global Supervision Status](#page-5-10) to GLOBAL\_STATUS\_FAILED (see Transition (2) in Figure [6.12\)](#page-33-3) c*[\(RS\\_HM\\_09222,](#page-7-0) [RS\\_HM\\_09125,](#page-6-4) [RS\\_HM\\_09235\)](#page-8-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

*[\(RS\\_HM\\_09222,](#page-7-0) [RS\\_HM\\_09125,](#page-6-4) [RS\\_HM\\_09235\)](#page-8-0)*

GLOBAL\_STATUS\_EXPIRED while the blocking is postponed.

Cycle after it computed every [Local Supervision Status](#page-5-9).

Figure [6.12\)](#page-33-3). c*[\(RS\\_HM\\_09222,](#page-7-0) [RS\\_HM\\_09125,](#page-6-4) [RS\\_HM\\_09235\)](#page-8-0)*

c*[\(RS\\_HM\\_09222,](#page-7-0) [RS\\_HM\\_09125,](#page-6-4) [RS\\_HM\\_09235\)](#page-8-0)*

*[RS\\_HM\\_09235\)](#page-8-0)*

35 of 54

<span id="page-34-1"></span>error reporting or error reaction.

<span id="page-34-0"></span>*[RS\\_HM\\_09125,](#page-6-4) [RS\\_HM\\_09235\)](#page-8-0)*

The Health Monitoring supports a feature to delay the error reaction (switching to LOCAL\_STATUS\_EXPIRED) for a configurable amount of time. This could be used to allow clean-up activities before a watchdog reset, e.g. writing the error cause, writing

**[SWS\_HM\_00215]** d If the [Global Supervision Status](#page-5-10) was GLOBAL\_STATUS\_OK, the [Local Supervision Status](#page-5-9) of at least one [Su](#page-47-2)[pervisedEntity](#page-47-2) is LOCAL\_STATUS\_EXPIRED, and the Expired Supervision Tolerance is configured to a value larger than zero (see configuration parameter [ExpiredSupervisionCyclesTolerance](#page-50-7)), then the Health Monitoring shall change the [Global Supervision Status](#page-5-10) to GLOBAL\_STATUS\_EXPIRED (see Transition (3) in Figure [6.12\)](#page-33-3) c*[\(RS\\_HM\\_09222,](#page-7-0) [RS\\_HM\\_09125,](#page-6-4) [RS\\_HM\\_09235,](#page-8-0)*

**[SWS\_HM\_00216]** d If the [Global Supervision Status](#page-5-10) was GLOBAL\_STATUS\_OK, the [Local Supervision Status](#page-5-9) of at least one [Su](#page-47-2)[pervisedEntity](#page-47-2) is LOCAL\_STATUS\_EXPIRED, and the Expired Supervision Tolerance is configured to zero (see configuration parameter [ExpiredSupervi](#page-50-7)[sionCyclesTolerance](#page-50-7)), then the Health Monitoring shall change the [Global](#page-5-10) [Supervision Status](#page-5-10) to GLOBAL\_STATUS\_STOPPED (see Transition (4) in Figure [6.12\)](#page-33-3) c*[\(RS\\_HM\\_09222,](#page-7-0) [RS\\_HM\\_09125,](#page-6-4) [RS\\_HM\\_09235,](#page-8-0) [RS\\_HM\\_09163\)](#page-7-1)*

<span id="page-35-4"></span>**[SWS\_HM\_00217]** d If the [Global Supervision Status](#page-5-10) was GLOBAL\_STATUS\_FAILED, the [Local Supervision Status](#page-5-9) of at least one [Su](#page-47-2)[pervisedEntity](#page-47-2) is LOCALCAL\_STATUS\_FAILED, and no [SupervisedEntity](#page-47-2) is in [Local Supervision Status](#page-5-9) LOCAL\_STATUS\_EXPIRED, then the Health Monitoring shall remain in [Global Supervision Status](#page-5-10) GLOBAL\_STATUS\_FAILED. (see Transition (5) in Figure [6.12\)](#page-33-3) c*[\(RS\\_HM\\_09222,](#page-7-0) [RS\\_HM\\_09125,](#page-6-4) [RS\\_HM\\_09235\)](#page-8-0)*

<span id="page-35-5"></span>**[SWS\_HM\_00218]** dIf the [Global Supervision Status](#page-5-10) was GLOBAL\_STATUS\_FAILED and the [Local Supervision Status](#page-5-9) of all [Super](#page-5-7)[vised Entitys](#page-5-7) is either LOCAL\_STATUS\_OK or LOCAL\_STATUS\_DEACTIVATED then the Health Monitoring shall change the [Global Supervision Status](#page-5-10) to GLOBAL\_STATUS\_OK (see Transition (6) in Figure [6.12\)](#page-33-3) c*[\(RS\\_HM\\_09222,](#page-7-0)*

<span id="page-35-0"></span>**[SWS\_HM\_00077]** d If the [Global Supervision Status](#page-5-10) was GLOBAL\_STATUS\_FAILED, the [Local Supervision Status](#page-5-9) of at least one [SupervisedEntity](#page-47-2) is LOCAL\_STATUS\_EXPIRED, and the Expired Supervision Tolerance is configured to a value larger than zero (see configuration parameter [ExpiredSupervisionCyclesTolerance](#page-50-7)), then the Health Monitoring shall change the [Global Supervision Status](#page-5-10) to GLOBAL\_STATUS\_EXPIRED (see Transition (7) in Figure [6.12\)](#page-33-3) c*[\(RS\\_HM\\_09222,](#page-7-0) [RS\\_HM\\_09125,](#page-6-4) [RS\\_HM\\_09235,](#page-8-0)*

**[SWS\_HM\_00117]** d If the [Global Supervision Status](#page-5-10) was GLOBAL\_STATUS\_FAILED, the [Local Supervision Status](#page-5-9) of at least one [SupervisedEntity](#page-47-2) is LOCAL\_STATUS\_EXPIRED, and the Expired Supervision [T](#page-50-7)olerance is configured to zero (see configuration parameter [ExpiredSupervi-](#page-50-7)

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

<span id="page-35-2"></span>NVRAM data.

<span id="page-35-3"></span>*[RS\\_HM\\_09163\)](#page-7-1)*

*[RS\\_HM\\_09125,](#page-6-4) [RS\\_HM\\_09235\)](#page-8-0)*

<span id="page-35-1"></span>*[RS\\_HM\\_09163\)](#page-7-1)*

[sionCyclesTolerance](#page-50-7)), then the Health Monitoring shall change the [Global](#page-5-10) [Supervision Status](#page-5-10) to GLOBAL\_STATUS\_STOPPED (see Transition (8) in Figure [6.12\)](#page-33-3) c*[\(RS\\_HM\\_09222,](#page-7-0) [RS\\_HM\\_09125,](#page-6-4) [RS\\_HM\\_09235,](#page-8-0) [RS\\_HM\\_09163\)](#page-7-1)*

<span id="page-36-2"></span>**[SWS\_HM\_00219]** d If the [Global Supervision Status](#page-5-10) was GLOBAL\_STATUS\_EXPIRED, the [Local Supervision Status](#page-5-9) of at least one [SupervisedEntity](#page-47-2) is LOCAL\_STATUS\_EXPIRED, and the Expired Cycle Counter is less or equal to the configured Expired Supervision Tolerance (see configuration parameter [ExpiredSupervisionCyclesTolerance](#page-50-7)), then the Health Monitoring shall keep [Global Supervision Status](#page-5-10) GLOBAL\_STATUS\_EXPIRED and increment the Expired Cycle Counter (see Transition (9) in Figure [6.12\)](#page-33-3) c*[\(RS\\_HM\\_09163\)](#page-7-1)*

<span id="page-36-3"></span>**[SWS\_HM\_00220]** d If the [Global Supervision Status](#page-5-10) was GLOBAL\_STATUS\_EXPIRED, the [Local Supervision Status](#page-5-9) of at least one [SupervisedEntity](#page-47-2) is LOCAL\_STATUS\_EXPIRED, and the Expired Cycle Counter is larger than the configured Expired Supervision Tolerance (see configuration parameter [ExpiredSupervisionCyclesTolerance](#page-50-7)), then the Health Monitoring shall change the [Global Supervision Status](#page-5-10) to GLOBAL\_STATUS\_STOPPED

<span id="page-36-1"></span>**[SWS\_HM\_00221]** d If the [Global Supervision Status](#page-5-10) was GLOBAL\_STATUS\_STOPPED, then the Health Monitoring shall remain in [Global](#page-5-10) [Supervision Status](#page-5-10) GLOBAL\_STATUS\_STOPPED (see Transition (11) in

The modes are statically configured and contained in the Health Monitoring configuration set. A mode switch changes the supervision parameters of the [Supervised](#page-5-7)

**[SWS\_HM\_00182]** d If the current global status GLOBAL\_STATUS\_OK or GLOBAL\_STATUS\_FAILED then for each [SupervisedEntity](#page-47-2) that is activated in the new mode, the Health Monitoring shall retain the current state of the [SupervisedEn](#page-47-2)[tity](#page-47-2). Switching to the mode where a [SupervisedEntity](#page-47-2) is deactivated clears also errors that had resulted with the GLOBAL\_STATUS\_FAILED status. c*[\(RS\\_HM\\_09253\)](#page-9-0)*

<span id="page-36-5"></span>**[SWS\_HM\_00315]** d If the current global status is GLOBAL\_STATUS\_OK or GLOBAL\_STATUS\_FAILED then for each [SupervisedEntity](#page-47-2) that is deactivated in the new mode, the Health Monitoring shall change the state of the [SupervisedEn](#page-47-2)[tity](#page-47-2) to LOCAL\_STATUS\_DEACTIVATED; It shall set its Results of Active, Deadline and [Logical Supervision](#page-5-2) to correct; It shall also clear its failed reference cycle

Executing a mode switch is possible when the Health Monitoring is in the state GLOBAL\_STATUS\_OK or GLOBAL\_STATUS\_FAILED. In other modes, changing the

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

(see Transition (10) in Figure [6.12\)](#page-33-3) c*[\(RS\\_HM\\_09163\)](#page-7-1)*

<span id="page-36-0"></span>**6.3.3 Effect of changing Mode**

counter to 0. c*[\(RS\\_HM\\_09253\)](#page-9-0)*

<span id="page-36-6"></span>Supervision Mode has no effect.

<span id="page-36-4"></span>[Entitys](#page-5-7).

37 of 54

Figure [6.12\)](#page-33-3) c*[\(RS\\_HM\\_09222,](#page-7-0) [RS\\_HM\\_09125,](#page-6-4) [RS\\_HM\\_09235\)](#page-8-0)*

**[SWS\_HM\_00316]** d If the current global status is not GLOBAL\_STATUS\_OK nor GLOBAL\_STATUS\_FAILED then the Health Monitoring shall not perform any actions

<span id="page-37-2"></span>**[SWS\_HM\_00139]** d If changing the supervision mode fails, the Health Monitoring shall assume a global supervision failure and set the [Global Supervision Status](#page-5-10) to GLOBAL\_STATUS\_STOPPED. (see Transition (12) in Figure [6.12\)](#page-33-3) c*[\(RS\\_HM\\_09253\)](#page-9-0)*

A [HealthChannel](#page-48-5) can be the Global supervision status of the software under super-

A [HealthChannel](#page-48-5) can be the result of an environment monitoring algorithm. Eg:

A [HealthChannel](#page-48-5) can be the result of a memory integrity test routine. Eg: RAM test,

A [HealthChannel](#page-48-5) can be the status of the operating system or Kernel. Eg: Os Status,

A [HealthChannel](#page-48-5) can be the status of another platform instance or Virtual Machine

[HealthStatus](#page-48-6) of a [HealthChannel](#page-48-5) is the abstract format of the information that a [HealthChannel](#page-48-5) provides to the Health Monitoring. Two different [HealthChan](#page-48-5)[nel](#page-48-5)s may have same [HealthStatus](#page-48-6) names to represent its result. Eg: High, low,

The various external monitoring routines shall report their result or status in the form of defined [HealthStatus](#page-48-6) to the Health Monitoring. The Health Monitoring shall initiate the [Arbitration](#page-51-2) using the indicated [HealthStatus](#page-48-6) according to the configuration parameters defined in the configuration file. The [Arbitration](#page-51-2) is composed of [Condition](#page-51-3)s, [LogicalExpression](#page-52-0)s and [Rule](#page-52-1)s. The [Rule](#page-52-1)s shall lead to

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

<span id="page-37-0"></span>**6.4 Determination of Actions based on Supervision Status**

at the Supervision Mode change. c*[\(RS\\_HM\\_09253\)](#page-9-0)*

<span id="page-37-1"></span>**6.4.1 Concept of [HealthChannel](#page-48-5) and [HealthStatus](#page-48-6)**

Voltage Monitoring, Temperature Monitoring

vision.

ROM test

or ECU.

normal

38 of 54

execution of an [ActionList](#page-53-1).

Kernel Status

**Figure 6.13: Determination of action based on the received [HealthStatus](#page-48-6)**

As mentioned above, a [HealthChannel](#page-48-5) can be Internal (Example: Global Supervision Status) or External (Example: Voltage, RAM Test, Kernel Status). The [Action-](#page-53-1)[List](#page-53-1) is determined in two steps. First step is called [Arbitration](#page-51-2) - see [6.4.2,](#page-38-0) which consists of [Condition](#page-51-3)s, [LogicalExpression](#page-52-0)s and [Rule](#page-52-1)s. The second step is called [DeterminationOfActions](#page-53-2) - see [6.4.3,](#page-40-1) where an [ActionList](#page-53-1) is triggered

[Arbitration](#page-51-2) performed by the Health Monitoring is simple and rule-based. The [Rule](#page-52-1)s used for [Arbitration](#page-51-2) are specified in the configuration of the Health Mon-

The [Rule](#page-52-1)s are composed of trivial [LogicalExpression](#page-52-0)s and the [Arbitration](#page-51-2) is

In order to know what [ActionList](#page-53-1) to execute, the Health Monitoring is required to detect changes in [Arbitration](#page-51-2) results from previous [Rule](#page-52-1) evaluation. How this is done, and the memory needed to store results, is implementation specific and not

A [Rule](#page-52-1) is a [LogicalExpression](#page-52-0) that is composed of a set of [Condition](#page-51-3)s. The [Rule](#page-52-1)s are evaluated when the [HealthStatus](#page-48-6) of a [HealthChannel](#page-48-5) is changed, or during the execution of the Health Monitoring main function. The result of the evaluation (True or False) is used to decide about execution of the corresponding

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

based on if the [Rule](#page-52-1) evaluates to TRUE or FALSE.

<span id="page-38-0"></span>**6.4.2 [Arbitration](#page-51-2) of [HealthChannel](#page-48-5)s**

thus expected to have a low runtime impact.

itoring module.

[ActionList](#page-53-1).

39 of 54

described in this document.

<span id="page-38-1"></span>**6.4.2.1 [Arbitration](#page-51-2) [Rule](#page-52-1)s**

<span id="page-39-0"></span>**6.4.2.2 [Condition](#page-51-3)s and [LogicalExpression](#page-52-0)s.**

configuration.

40 of 54

[Status](#page-48-6) is EQUAL or NOT\_EQUAL to a certain [HealthStatus](#page-48-6).

The [LogicalExpression](#page-52-0) that comprises a [Rule](#page-52-1) can use different operators such as AND, OR, XOR, NOT and NAND. Each term in the [LogicalExpression](#page-52-0) corresponds to a [Condition](#page-51-3). Each defined [HealthChannel](#page-48-5) when informs the Health Monitoring about its [HealthStatus](#page-48-6), the [Condition](#page-51-3) will verify if a requested [Health-](#page-48-6)

An example [Rule](#page-52-1) with two [Condition](#page-51-3)s is shown in Figure [6.14.](#page-39-5) The [Rule](#page-52-1)s and the set of available logical operations are defined as a part of the Health Monitoring

<span id="page-39-5"></span>**Figure 6.14: Pseudocode representation of an example rule with two conditions.**

The Health Monitoring accepts [HealthStatus](#page-48-6) requests as input for the [Arbi](#page-51-2)[tration](#page-51-2). [HealthStatus](#page-48-6) requests normally originate from the application but may

<span id="page-39-4"></span>**[SWS\_HM\_00050]** d The Application shall request [HealthStatus](#page-48-6) using the Health

<span id="page-39-2"></span>**[SWS\_HM\_00051]** d The Health Monitoring shall perform [Arbitration](#page-51-2) based

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

also originate from other Platform services such as the DM, EM.

<span id="page-39-3"></span>on incoming [HealthStatus](#page-48-6) requests. c*[\(RS\\_HM\\_09255\)](#page-9-2)*

Monitoring interface [ReportHealthStatus](#page-43-8). c*[\(RS\\_HM\\_09257\)](#page-9-1)*

<span id="page-39-1"></span>**6.4.2.3 Requirements of [Arbitration](#page-51-2)**

**[SWS\_HM\_00052]** d All [HealthStatus](#page-48-6) requests are handled in the same way by the Health Monitoring. They are configured by selection of the corresponding

<span id="page-40-2"></span>**[SWS\_HM\_00053]** d The Health Monitoring shall perform [Arbitration](#page-51-2) using

<span id="page-40-3"></span>**[SWS\_HM\_00054]** d The [Arbitration](#page-51-2) [Rule](#page-52-1)s shall be configurable using the module

**[SWS\_HM\_00055]** d Health Monitoring is not allowed to use results of previous [Arbitration](#page-51-2) [Rule](#page-52-1) evaluations as input for the [LogicalExpression](#page-52-0). c

The behavior of the [Arbitration](#page-51-2) of Health Monitoring after initialization is controlled by the configuration container HealthStatusInitValue. This parameter

<span id="page-40-5"></span>**[SWS\_HM\_00056]** d If the container HealthStatusInitValue does not exist or the [HealthChannel](#page-48-5) does not already have an initial value, the Health Monitoring shall treat the corresponding [HealthStatus](#page-48-6) [Condition](#page-51-3) as undefined and not use it for [Arbitration](#page-51-2) until the corresponding [HealthChannel](#page-48-5) has been updated for the

The [DeterminationOfActions](#page-53-2) part of Health Monitoring performs the execution of the [ActionList](#page-53-1) based on the results of the [Arbitration](#page-51-2). An [ActionList](#page-53-1)

<span id="page-40-6"></span>**[SWS\_HM\_00057]** d The Health Monitoring is not required to store or react on any Platform module specific return values on its performed [ActionItem](#page-53-3)s. c

**[SWS\_HM\_00058]** d The Health Monitoring shall contain a single [ActionList](#page-53-1)

<span id="page-40-8"></span>**[SWS\_HM\_00059]** d The Health Monitoring shall contain a single [ActionList](#page-53-1)

<span id="page-40-9"></span>**[SWS\_HM\_00060]** d The Health Monitoring evaluates its [Rule](#page-52-1)s in the context of the Health Monitoring interface [ReportHealthStatus](#page-43-8). c*[\(RS\\_HM\\_09255\)](#page-9-2)*

The corresponding [ActionList](#page-53-1) is executed according to the selected execution

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

may be configured once for each [HealthChannel](#page-48-5) in the configuration.

is executed by the Health Monitoring when triggered by a [Rule](#page-52-1).

or no [ActionList](#page-53-1), if [Rule](#page-52-1) evaluates to True. c*[\(RS\\_HM\\_09255\)](#page-9-2)*

or no [ActionList](#page-53-1), if [Rule](#page-52-1) evaluates to False. c*[\(RS\\_HM\\_09255\)](#page-9-2)*

[HealthStatus](#page-48-6) condition type in the configuration. c*[\(RS\\_HM\\_09255\)](#page-9-2)*

configured [Rule](#page-52-1)s. c*[\(RS\\_HM\\_09255\)](#page-9-2)*

*[\(RS\\_HM\\_09255\)](#page-9-2)*

first time. c*[\(RS\\_HM\\_09255\)](#page-9-2)*

<span id="page-40-7"></span>*[\(RS\\_HM\\_09255\)](#page-9-2)*

<span id="page-40-10"></span>method (see [6.4.3.1\)](#page-41-0).

41 of 54

<span id="page-40-1"></span>**6.4.3 Determination of [ActionList](#page-53-1)**

<span id="page-40-4"></span>configuration parameters. c*[\(RS\\_HM\\_09255\)](#page-9-2)*

<span id="page-40-0"></span>**6.4.2.4 [Arbitration](#page-51-2) Behavior after Initialization**

**[SWS\_HM\_00062]** d For each [Rule](#page-52-1) of the [Arbitration](#page-51-2), Health Monitoring shall be able to execute different [ActionList](#page-53-1) based on if the [Rule](#page-52-1) evaluates to True

<span id="page-41-4"></span>**[SWS\_HM\_00063]** d The [ActionList](#page-53-1) associated with [Rule](#page-52-1)s evaluated in the context of the Health Monitoring interface [ReportHealthStatus](#page-43-8) shall be executed by Health Monitoring synchronously. Care must be taken that it is not blocking the

There are two ways that an [ActionList](#page-53-1) may be executed based on evaluation of [Rule](#page-52-1)s. Either it is executed every time the [Rule](#page-52-1) is evaluated with the corresponding result, or only when the evaluation result has changed from the previous evaluation. The execution method for an [ActionList](#page-53-1) is configured using the ActionExecution

**[SWS\_HM\_00064]** d If a True [ActionList](#page-53-1) is configured for triggered execution, the Health Monitoring shall only execute it when the evaluation of the corresponding

<span id="page-41-6"></span>**[SWS\_HM\_00065]** d If a False [ActionList](#page-53-1) is configured for triggered execution the Health Monitoring shall only execute it when the evaluation of the corresponding

<span id="page-41-7"></span>**[SWS\_HM\_00066]** d If a True [ActionList](#page-53-1) is configured for conditional execution, the Health Monitoring shall execute it every time the corresponding [Rule](#page-52-1) is evaluated

<span id="page-41-8"></span>**[SWS\_HM\_00067]** d If a False [ActionList](#page-53-1) is configured for conditional execution, the Health Monitoring shall execute it every time the corresponding [Rule](#page-52-1) is evaluated

The set of [ActionItem](#page-53-3)s that are available to use is predefined. The reason for this is

**[SWS\_HM\_00068]** d Health Monitoring shall be able to execute the predefined [ActionItem](#page-53-3) defined by configuration container [ActionItem](#page-53-3). c*[\(RS\\_HM\\_09159\)](#page-7-2)*

<span id="page-41-3"></span>**[SWS\_HM\_00069]** d The Health Monitoring shall execute a standard [Action-](#page-53-3)

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

[Item](#page-53-3) mentioned below to recover from the failure. c*[\(RS\\_HM\\_09159\)](#page-7-2)*

or False. c*[\(RS\\_HM\\_09255\)](#page-9-2)*

to True. c*[\(RS\\_HM\\_09255\)](#page-9-2)*

to False. c*[\(RS\\_HM\\_09255\)](#page-9-2)*

<span id="page-41-2"></span>to ease ECU configuration.

42 of 54

<span id="page-41-1"></span>**6.4.3.2 Available [ActionItem](#page-53-3)s**

Health Monitoring for too long. c*[\(RS\\_HM\\_09255\)](#page-9-2)*

<span id="page-41-0"></span>**6.4.3.1 Triggered and Conditional Execution**

<span id="page-41-5"></span>parameter (within the [ActionList](#page-53-1) container).

[Rule](#page-52-1) changes from False to True. c*[\(RS\\_HM\\_09255\)](#page-9-2)*

[Rule](#page-52-1) changes from True to False. c*[\(RS\\_HM\\_09255\)](#page-9-2)*

**6.4.3.2.1 Terminate or Restart Application**

**6.4.3.2.2 Reset Platform instance**

**6.4.3.2.3 Hardware Watchdog Reset**

hardware watchdog elapse). c*[\(RS\\_HM\\_09244\)](#page-9-4)*

**6.4.3.2.4 Callback Notification Function**

<span id="page-42-6"></span>the [ActionList](#page-53-1) execution after initialization.

<span id="page-42-7"></span>*[\(RS\\_HM\\_09255\)](#page-9-2)*

43 of 54

system. c*[\(RS\\_HM\\_09169\)](#page-7-3)*

*[RS\\_HM\\_09251\)](#page-9-3)*

<span id="page-42-5"></span>**[SWS\_HM\_00071]** d Health Monitoring shall invoke the standard interface defined in Execution Management module to Terminate or Restart an Application. c*[\(](#page-9-3)*

<span id="page-42-2"></span>**[SWS\_HM\_00072]** d Health Monitoring shall make use of a project specific driver interface or Hypervisor interface to reset the system, based on the complexity of the

<span id="page-42-3"></span>**[SWS\_HM\_00073]** d Health Monitoring shall use appropriate interface to periodi-

<span id="page-42-4"></span>**[SWS\_HM\_00075]** d When the Health Monitoring fails to refresh the watchdog, this automatically shall cause a watchdog reset (after the time needed to refresh the

<span id="page-42-1"></span>**[SWS\_HM\_00079]** d Health Monitoring shall invoke the configured callback function to notify the Safety application to take an appropriate action. c*[\(RS\\_HM\\_09159\)](#page-7-2)*

The behavior of the [ActionList](#page-53-1) execution after initialization of the Health Monitoring is configured by the RuleInitState parameter (within the [Rule](#page-52-1) container). It defines the "previous evaluation result" to be used when deciding on what [Action-](#page-53-1)[List](#page-53-1) to execute after the first evaluation of a [Rule](#page-52-1) after initialization. The configuration parameter ActionExecution (within the [ActionList](#page-53-1) container) also affects

**[SWS\_HM\_00080]** d The Health Monitoring shall act according to what is stated in Table [6.1](#page-42-7) when a [Rule](#page-52-1) is evaluated for the first time after initialization. c

*RuleInitState ActionExecution Rule evaluated to "true" Rule evaluated to "false"* UNDEFINED TRIGGER Execute "true" action Execute "false" action TRUE TRIGGER Do nothing Execute "false" action

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

FALSE TRIGGER Execute "true" action Do nothing

cally refresh the watchdog to prevent a watchdog reset. c*[\(RS\\_HM\\_09244\)](#page-9-4)*

<span id="page-42-0"></span>**6.4.3.3 Behavior of [ActionList](#page-53-1) execution after Initialization**

UNDEFINED CONDITION Execute "true" action Execute "false" action TRUE CONDITION Execute "true" action Execute "false" action FALSE CONDITION Execute "true" action Execute "false" action

Note: The "true" and "false" action are optional for each rule

<span id="page-43-2"></span>**7.1.1 Reporting [Checkpoints](#page-4-4) and [Health Status](#page-5-4)**

<sup>1</sup> ReportCheckpoint(CheckpointID id)

<span id="page-43-0"></span>**7 Watchdog API specification**

<span id="page-43-1"></span>**7.1 Provided API**

c*[\(RS\\_HM\\_09254\)](#page-9-5)*

<span id="page-43-3"></span>**7.1.2 Reporting health status**

health status information

c*[\(RS\\_HM\\_09257\)](#page-9-1)*

component.

44 of 54

c*[\(RS\\_HM\\_09159\)](#page-7-2)*

**Table 6.1: Usage of the RuleInitState configuration parameter**

This chapter specifies the API of Platform Health Management that is referred in other document parts. It is defined in generic/abstract way, so that it can be imple-

<span id="page-43-6"></span>**[SWS\_HM\_00447] ReportCheckpoint** d Health Monitoring shall provide a

<span id="page-43-7"></span>**[SWS\_HM\_00448]** d Health Monitoring shall provide a method to report the

<span id="page-43-5"></span>**[SWS\_HM\_00449] ReportHealthMonitoring** d Health Monitoring shall provide a method to report the information collected and determined by one Health Monitoring component, so that they can be forwarded to another Health Monitoring

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

mented on different platforms. In particular, the data types are not defined.

method to report the current code location, represented by a Checkpoint

<span id="page-43-8"></span><sup>1</sup> ReportHealthStatus(HealthStatusID id, HealthStatus status)

<span id="page-43-4"></span>**7.1.3 Forwarding information between health monitoring components**

<sup>1</sup> ReportHealthMonitoring(HealthMonitoring montoringData)

<span id="page-44-6"></span>**[SWS\_HM\_00455] Init** d Health Monitoring shall provide a method to initialize the

<span id="page-44-7"></span>**[SWS\_HM\_00456] DeInit** d Health Monitoring shall provide a method to deinitial-

<span id="page-44-8"></span>**[SWS\_HM\_00450] TriggerErrorHandler** d Health Monitoring shall provide a

<span id="page-44-5"></span>**[SWS\_HM\_00451] SetWatchdogCondition** d Health Monitoring shall provide a

c*[\(RS\\_HM\\_09244,](#page-9-4) [RS\\_HM\\_09245,](#page-9-6) [RS\\_HM\\_09246,](#page-9-7) [RS\\_HM\\_09247,](#page-9-8) [RS\\_HM\\_09248,](#page-9-9)*

This chapter specifies a configuration model of Health Monitoring. The options

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

method to trigger a defined error handler, providing the identifier of this error.

c*[\(RS\\_HM\\_09222,](#page-7-0) [RS\\_HM\\_09125,](#page-6-4) [RS\\_HM\\_09235,](#page-8-0) [RS\\_HM\\_09255\)](#page-9-2)*

c*[\(RS\\_HM\\_09222,](#page-7-0) [RS\\_HM\\_09125,](#page-6-4) [RS\\_HM\\_09235,](#page-8-0) [RS\\_HM\\_09255\)](#page-9-2)*

This section specified an API that is used by Health Monitoring.

<span id="page-44-0"></span>**7.1.4 Init / DeInit**

<sup>1</sup> Init()

ize the service. <sup>1</sup> DeInit()

<span id="page-44-1"></span>**7.2 Assumed API**

c*[\(RS\\_HM\\_09159\)](#page-7-2)*

45 of 54

<span id="page-44-2"></span>**7.3 Triggering error handling**

<sup>1</sup> TriggerErrorHandler(ErrorID id)

<span id="page-44-3"></span>**7.4 Controlling watchdog**

*[RS\\_HM\\_09028,](#page-6-5) [RS\\_HM\\_09226\)](#page-8-1)*

method to control the watchdog drivers.

<sup>1</sup> ControlWatchdog(ControlData control)

<span id="page-44-4"></span>**8 Configuration Parameters**

defined here are referenced/used in chapter [6.](#page-10-0)

service.

This configuration, which is abstract and platform-independent is supposed to be im-

The configuration of a (representing MCU, virtual machine, partition) is split into two

1. [ModeIndependentSettings](#page-47-3) - containing only static information: what are pos-

2. [ModeDependentSettings](#page-48-4) - containing all supervision function configurations.

A system is made of several Machines. Therefore, HealthMonitoring is allocated

It is possible that there are several independent suppliers of software for the same Machine. Therefore, each of suppliers can supply any part of the configuration, for

ModeDependentSettings contains also the configuration of watchdogs - but this

The definitions of Machines (machines/virtual machines/partitions) and SupervisionModes are assumed to be provided externally (by other specifications) therefore

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

plemented/instantiated by the specific platforms, e.g. by AUTOSAR AP.

<span id="page-45-1"></span>sible [SupervisedEntity](#page-47-2)s and possible [HealthChannel](#page-48-5)s

It means all supervision configuration is fully mode-dependent.

<span id="page-45-0"></span>**8.1 Overall configuration**

categories:

to a specific Machine.

any configuration classes.

they are only referenced here.

46 of 54

part is not standardized (marked in blue).

**Figure 8.1: Overall configuration**

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

<span id="page-47-0"></span>**8.2 Mode-independent settings**

2. : Globally unique identifier (number)

namespace as a part of the identificaiton.

A [Checkpoint](#page-49-2) has the following options:

[HealthChannel](#page-48-5).

safe API to Applications.

<span id="page-47-1"></span>**8.2.1 [Supervised Entity](#page-5-7)**

A has the following options:

sponding to the checkpoints.

48 of 54

<span id="page-47-3"></span>contain static information: what are possible [SupervisedEntity](#page-47-2)s and possible

Implementation hint: This part of configuration is typically used to generate the type-

<span id="page-47-2"></span>A is a collection of [Checkpoint](#page-49-2)s that can occur during the runtime of a software.

Note that on AUTOSAR AP, the uniqueness of the name can be ensured by using a

1. : Name, used by Applications, unique within the [SupervisedEntity](#page-47-2).

2. : Identifier of the [Checkpoint](#page-49-2), unique within the [SupervisedEntity](#page-47-2).

**Figure 8.2: [Supervised Entity](#page-5-7)**

Note: On AUTOSAR AP, a [Supervised Entity](#page-5-7) results with an enum, named after the Supervised Entity's namespace and name, with the enumerations corre-

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

1. : Globally unique name identifier, used by Applications

3. : number of instances of this [SupervisedEntity](#page-47-2).

<span id="page-48-5"></span>is an information that is being monitored that has already been determined by the

For example, a [HealthChannel](#page-48-5) can be a "Motor Temperature" its [HealthChannel](#page-48-5)s:

<span id="page-48-6"></span>supplier and classified according to the possible health status values.

1. : Globally unique name identifier, used by Applications.

1. : Name, used by Applications, unique within the [HealthChannel](#page-48-5)

2. : Identifier of the [HealthStatus](#page-48-6), unique within the [HealthChannel](#page-48-5).

**Figure 8.3: Health Channel**

Implementation hint: This part of configuration is typically used by non-generated code

<span id="page-48-3"></span>checks the amount of reported alive indications within the [AliveReferenceCy](#page-49-4)[cle](#page-49-4), which is to be within [ExpectedAliveIndications](#page-49-3) - [MaxMargin](#page-49-6) and [Ex-](#page-49-3)

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

3. : number of instances of this [HealthChannel](#page-48-5).

represents a possible value of the [HealthChannel](#page-48-5).

A [HealthChannel](#page-48-5) has the following options:

2. : Globally unique identifier (number)

A [HealthStatus](#page-48-6) has the following options:

<span id="page-48-1"></span>**8.3 Mode-dependent settings**

to perform the supervision at runtime.

<span id="page-48-2"></span>**8.3.1 [Alive Supervision](#page-4-3)**

49 of 54

<span id="page-48-4"></span>contain all supervision function configurations.

[pectedAliveIndications](#page-49-3) - [MaxMargin](#page-49-6).

<span id="page-48-0"></span>**8.2.2 Health Channel**

"HH", "'H", "OK".

<span id="page-49-4"></span>[AliveSupervision](#page-48-3) has the following options:

stances) share the same Checkpoint identification.

pected/configured amount.

<span id="page-49-0"></span>**8.3.2 [Deadline Supervision](#page-4-5)**

<span id="page-49-7"></span>1. : longest time span allowed.

2. : shortest time span allowed.

<span id="page-49-8"></span><span id="page-49-1"></span>has the following options:

50 of 54

[erenceCycle](#page-49-4)

[cle](#page-49-4)

1. : time period at which the [Alive Supervision](#page-4-3) mechanism compares the amount of received Alive Indications of the [Checkpoint](#page-49-2) against the ex-

<span id="page-49-3"></span>2. : the amount of expected alive indications of the [Checkpoint](#page-49-2) within [AliveRef-](#page-49-4)

<span id="page-49-6"></span>3. : amount of acceptable missing alive indications within [AliveReferenceCycle](#page-49-4)

<span id="page-49-5"></span>4. : amount of acceptable additional alive indications within [AliveReferenceCy-](#page-49-4)

<span id="page-49-2"></span>A uniquely identifies a specific location in source code. Different executions of the same code (e.g. due to multithreading or running the same application in several in-

**Figure 8.4: [Alive Supervision](#page-4-3)**

**Figure 8.5: [Deadline Supervision](#page-4-5)**

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

<span id="page-50-0"></span>**8.3.3 [Logical Supervision](#page-5-2)**

<span id="page-50-1"></span>**8.3.4 Global Supervision**

<span id="page-50-9"></span>pervisions per [Machine](#page-45-1). It has the following options:

Supervisions. It has the following option:

51 of 54

to B or to C).

<span id="page-50-2"></span>is a collection of [TransitionSupervision](#page-50-8)s.

**A [LogicalSupervision](#page-50-2) can be seen one graph**.

and/or the final [Checkpoint](#page-49-2)s by referring to those [Checkpoint](#page-49-2)s.

As [LogicalSupervision](#page-50-2) represents a graph, so it is possible to configure the initial

<span id="page-50-8"></span><span id="page-50-4"></span><span id="page-50-3"></span>A has its and [Checkpoint](#page-49-2). One [Checkpoint](#page-49-2) can have multiple Transitions - this way it is possible to configure merges and forks in the graph (e.g. from A you can go

**Figure 8.6: [Logical Supervision](#page-5-2)**

<span id="page-50-6"></span>A is an overall state of a software subsystem. There can one or a few Global Su-

1. : at which cycle the [GlobalSupervision](#page-50-6) and its contained [LocalSupervi-](#page-50-5)

<span id="page-50-7"></span>2. : maximum acceptable amount [SupervisionCycle](#page-50-9)s in the global state GLOBAL\_STATUS\_EXPIRED before it is considered LOCAL\_STATUS\_STOPPED.

represents the state of a a group of s, which have the same as their parent Global

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

[sion](#page-50-5)s are executed (i.e. at which cycle the new state is determined)

<span id="page-50-5"></span>Global Supervision is a "worst-of" of all contained [LocalSupervision](#page-50-5)s.

<span id="page-51-1"></span>1. : maximum acceptable amount [SupervisionCycle](#page-50-9)s in the local state LO-CAL\_STATUS\_FAILED before it is considered LOCAL\_STATUS\_EXPIRED.

Note that the option [FailedSupervisionCyclesTolerance](#page-51-1) is used only for

There is no fixed relation between [SupervisedEntity](#page-47-2) on one side and [LocalSu-](#page-50-5)

**Figure 8.7: [Global Supervision Status](#page-5-10)**

1. [Condition](#page-51-3): boolean conditions representing if a condition is fulfilled or not

2. [LogicalExpression](#page-52-0): logical expressions built on [Condition](#page-51-3)s or other Log-

3. [Rule](#page-52-1): it takes the result of one [LogicalExpression](#page-52-0) and it defines the reaction

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

1. : time period at which the Arbitration is performed.

One is a boolean and it is built by a reference to two elements:

2. [AliveSupervision](#page-48-3) + LocalSupervisionStatus value or

3. [DeadlineSupervision](#page-49-1) + LocalSupervisionStatus value or

1. [HealthChannel](#page-48-5) + [HealthStatus](#page-48-6) value or

[pervision](#page-50-5) or [GlobalSupervision](#page-50-6) on another side - it is fully configurable.

[AliveSupervision](#page-48-3).

<span id="page-51-0"></span>**8.3.5 Arbitration**

<span id="page-51-2"></span>has the following option:

The [Arbitration](#page-51-2) has three parts:

icalExpressions

<span id="page-51-3"></span>based on it.

4. [LogicalSupervision](#page-50-2) + LocalSupervisionStatus value or

<span id="page-52-0"></span>One is built on top of [Condition](#page-51-3)s or/and other [LogicalExpression](#page-52-0)s, connected with [LogicalOperator](#page-52-2)s. It is a boolean equation, e.g. c1 or c2. It has the follow-

1. that defines the value before the [Condition](#page-51-3)s are available. The [Rule](#page-52-1) is con-

**Figure 8.8: Arbitration**

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring

5. [GlobalSupervision](#page-50-6) + LocalSupervisionStatus value.

1. a boolean operator used to connect [Condition](#page-51-3)s and/or s

Example: condition c1 meaning that "MotorEngine == HH"

sidered true (active) if its [Condition](#page-51-3) is true.

<span id="page-52-2"></span>ing option:

53 of 54

<span id="page-52-1"></span>has the following option:

<span id="page-53-0"></span>**8.3.6 Determination of Action**

is executed.

54 of 54

<span id="page-53-2"></span>is a collection of [ActionList](#page-53-1)s to be performed.

the role will be indicated for execution

<span id="page-53-3"></span><span id="page-53-1"></span>the role will be indicated for execution

1. request to switch to another mode

3. request to do soft reboot

of a reaction based on the result of the [LogicalExpression](#page-52-0):

The definition of is not standardized (marked in blue). It could be e.g.:

5. wrong triggering of HW watchdogs, resulting with immediate reset.

4. immedate reset by direct invocation of low-level drivers

A [Rule](#page-52-1) takes the result of exactly one [LogicalExpression](#page-52-0) and defines the handling

1. if the [LogicalExpression](#page-52-0) evaluates to true the [ActionList](#page-53-1) referenced in

2. if the [LogicalExpression](#page-52-0) evaluates to false the [ActionList](#page-53-1) referenced in

The collects an ordered list of [ActionItem](#page-53-3)s to be executed when the [ActionList](#page-53-1)

2. request to re-establish (reenter) the current mode, possibly by doing the reset

**Figure 8.9: Determination of Action**

— AUTOSAR CONFIDENTIAL —

Document ID 850: AUTOSAR\_SWS\_HealthMonitoring