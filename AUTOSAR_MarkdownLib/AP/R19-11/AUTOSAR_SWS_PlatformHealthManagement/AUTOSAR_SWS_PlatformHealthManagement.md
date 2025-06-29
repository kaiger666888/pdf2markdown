• Added recovery action via application • Usage of ara::core types in PHM

• Set data types to uint32\_t by default • Editorial rework of chapters 7 and 8 • Changed Document Status from

• Modified the API for Supervised Entity and Health Channel • Modified the interface with the

• Described the interfaces with functional clusters execution

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

management and state management

Specification of Platform Health

Management for Adaptive

Platform

**Document Change History**

APIs

Final to published

Execution Manager

• Initial release

— AUTOSAR CONFIDENTIAL —

**Document Title**

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

1 of 33

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 851

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 33

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and abbreviations](#page-5-0) 6

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-8-0) 9

[5 Dependencies to other modules](#page-9-0) 10

[6 Requirements Tracing](#page-10-0) 11

[7 Functional specification](#page-13-0) 14

[8 Platform Health Management API specification](#page-20-0) 21

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[8.1 API Types](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.1.1 Checkpoint](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.1.2 LocalSupervisionStatus](#page-20-3) . . . . . . . . . . . . . . . . . . . . . 21 [8.1.3 GlobalSupervisionStatus](#page-21-0) . . . . . . . . . . . . . . . . . . . . 22 [8.1.4 SupervisedEntity](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.1.5 HealthChannel](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.1.6 HealthStatus](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.1.7 ApplicationRecoveryAction](#page-23-0) . . . . . . . . . . . . . . . . . . . 24 [8.1.8 Daisy Chaining Related Types \(Non-generated\)](#page-23-1) . . . . . . . 24 [8.1.9 Error and Exception Types](#page-23-2) . . . . . . . . . . . . . . . . . . . 24 [8.1.10 E2E Related Data Types](#page-23-3) . . . . . . . . . . . . . . . . . . . . 24 [8.2 API Reference](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 8.2.1 [SupervisedEntity](#page-24-1) API . . . . . . . . . . . . . . . . . . . . 25

[7.1 General description](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2 Supervision of Supervised Entities](#page-13-2) . . . . . . . . . . . . . . . . . . . . 14 [7.3 Supervision Modes](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.4 Recovery actions](#page-13-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.4.1 Recovery Action via Application](#page-16-0) . . . . . . . . . . . . . . . . 17 [7.5 Multiple processes and multiple instances](#page-16-1) . . . . . . . . . . . . . . . . 17 [7.6 Functional cluster lifecycle](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.6.1 Shutdown](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . 8 [3.2 Related specification](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 Platform dependencies](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.1.1 Dependencies on Execution Management](#page-9-2) . . . . . . . . . . 10 [5.1.2 Dependencies on State Management](#page-9-3) . . . . . . . . . . . . . 10 [5.1.3 Dependencies on Watchdog Interface](#page-9-4) . . . . . . . . . . . . . 10 [5.1.4 Dependencies on other Functional Clusters](#page-9-5) . . . . . . . . . . 10

**Table of Contents**

3 of 33

[8.2.1.1 SupervisedEntity::SupervisedEntity](#page-24-2) . . . . . . . . . . 25 [8.2.1.2 SupervisedEntity::ReportCheckpoint](#page-24-3) . . . . . . . . . 25 [8.2.1.3 SupervisedEntity::GetLocalSupervisionStatus](#page-25-0) . . . . 26 [8.2.1.4 SupervisedEntity::GetGlobalSupervisionStatus](#page-25-1) . . . 26 8.2.2 [HealthChannel](#page-26-0) API . . . . . . . . . . . . . . . . . . . . . . 27

[8.2.2.1 HealthChannel::HealthChannel](#page-26-1) . . . . . . . . . . . . 27 [8.2.2.2 HealthChannel::ReportHealthStatus](#page-26-2) . . . . . . . . . 27 8.2.3 [ApplicationRecoveryAction](#page-27-0) API . . . . . . . . . . . . . 28

[8.2.3.1 ApplicationRecoveryAction::ApplicationRecoveryAction](#page-27-1) 28 [8.2.3.2 ApplicationRecoveryAction::RecoveryHandler](#page-27-2) . . . . 28 [8.2.3.3 ApplicationRecoveryAction::Offer](#page-28-0) . . . . . . . . . . . 29 [8.2.3.4 ApplicationRecoveryAction::StopOffer](#page-28-1) . . . . . . . . 29 [8.2.4 Forward supervision state \(daisy-chain\)](#page-28-2) . . . . . . . . . . . . 29

[A Not applicable requirements](#page-29-0) 30

[B Removed requirements](#page-29-1) 30

[C Interfaces to other Functional Clusters \(informative\)](#page-30-0) 31

[D Mentioned Class Tables](#page-32-0) 33

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

4 of 33

[C.1 Interface Tables](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [C.1.1 Process State Transition Event](#page-31-1) . . . . . . . . . . . . . . . . . 32 [C.1.2 Get Process States](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . 32

<span id="page-4-0"></span>**1 Introduction and functional overview**

tional cluster within the Adaptive Platform [\[1\]](#page-7-3).

relevant requirements from this standard.

RS Health Monitoring] and [\[4,](#page-7-6) SWS Health Monitoring].

Management].

5 of 33

This document is the software specification of the Platform Health Management func-

The specification implements the requirements specified in [\[2,](#page-7-4) RS Platform Health

It also implements the general functionality described in the Foundation documents [\[3,](#page-7-5)

[Health Monitoring](#page-5-1) is required by [\[5,](#page-7-7) ISO 26262] (under the terms control flow monitoring, external monitoring facility, watchdog, logical monitoring, temporal monitoring, program sequence monitoring) and this specification is supposed to address all

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-5-0"></span>**2 Acronyms and abbreviations**

**Abbreviation: Description:**

SE Supervised Entity

**Acronym: Description:**

PHM Platform Health Management

<span id="page-5-2"></span>AUTOSAR Adaptive Platform see [\[6\]](#page-7-8) AUTOSAR Glossary

glossary].

6 of 33

The glossary below includes acronyms and abbreviations relevant to the specification or implementation of [Health Monitoring](#page-5-1) that are not included in the [\[6,](#page-7-8) AUTOSAR

E2E AUTOSAR End to End communication protection mechanism

<span id="page-5-5"></span>Alive Supervision Mechanism to check the timing constraints of cyclic [Supervised](#page-6-0)

<span id="page-5-9"></span>ara::com Communication middleware for the [AUTOSAR Adaptive](#page-5-2)

<span id="page-5-3"></span>Checkpoint A point in the control flow of a [Supervised Entity](#page-6-0) where the

<span id="page-5-6"></span>Deadline Supervision Mechanism to check that the timing constraints for execution of

<span id="page-5-4"></span>Global Supervision Status Status that summarizes the [Local Supervision Status](#page-6-1) of

Graph A set of [Checkpoint](#page-5-3)s connected through Transitions, where at

<span id="page-5-7"></span>Health Channel Channel providing information about the health status of a

<span id="page-5-1"></span>Health Monitoring Supervision of the software behaviour for correct timing and se-

— AUTOSAR CONFIDENTIAL —

ured min and max limits.

<span id="page-5-10"></span>Application Recovery Action Callback for notifying applications of detected failures.

activity is reported.

<span id="page-5-8"></span>Daisy chaining Chaining multiple instances of [Health Monitoring](#page-5-1)

[Platform](#page-5-2)

the Graph.

ECU status, ...).

quence.

[Entity](#page-6-0)s to be within the configured min and max limits.

the transition from a Deadline Start [Checkpoint](#page-5-3) to a corresponding Deadline End [Checkpoint](#page-5-3) are within the config-

least one of [Checkpoint](#page-5-3)s is an Initial [Checkpoint](#page-5-3) and there is a path (through Transitions) between any two [Checkpoint](#page-5-3)s of

(sub)system. This might be the [Global Supervision Sta](#page-5-4)[tus](#page-5-4) of an application, the result any test routine or the status reported by a (sub)system (e.g. voltage monitoring, OS kernel,

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

all [Supervised Entity](#page-6-0)s of a software subsystem.

CM AUTOSAR Adaptive Communication Management DM AUTOSAR Adaptive Diagnostic Management

the [Global Supervision Status](#page-5-4) of an application, a Voltage State, an application state, the result of a RAM monitoring

[Supervised Entity](#page-6-0) or set of Supervised Entities) is executed in the sequence defined by the programmer (by the developed

[sion](#page-5-5), [Deadline Supervision](#page-5-6) and [Logical Supervision](#page-6-2)

vised Entity denotes a collection of [Checkpoint](#page-5-3)s within a software component. There may be zero, one or more Supervised Entities in a Software Component. A [Supervised Entity](#page-6-0) may be instantiated multiple times, in which case each instance is in-

<span id="page-6-4"></span>Health Status A set of states that are relevant to the supervised software (e.g.

<span id="page-6-2"></span>Logical Supervision Kind of online supervision of software that checks if the software [\(](#page-6-0)

<span id="page-6-1"></span>Local Supervision Status Status that represents the current result of [Alive Supervi-](#page-5-5)

<span id="page-6-0"></span>Supervised Entity A software entity which is included in the supervision. A Super-

dependently supervised.

**Table 2.1: Acronyms**

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

of a single [Supervised Entity](#page-6-0).

algorithm).

code).

7 of 33

<span id="page-6-3"></span>Platform Health Management [Health Monitoring](#page-5-1) for the Adaptive Platform

<span id="page-7-0"></span>**3 Related documentation**

<span id="page-7-3"></span>[1] Explanation of Adaptive Platform Design AUTOSAR\_EXP\_PlatformDesign

<span id="page-7-5"></span>[3] Requirements on Health Monitoring AUTOSAR\_RS\_HealthMonitoring

<span id="page-7-6"></span>[4] Specification of Health Monitoring

<http://www.iso.org>

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SWS\_CoreTypes

AUTOSAR\_RS\_CPP14Guidelines

<span id="page-7-2"></span>**3.2 Related specification**

<span id="page-7-10"></span>[8] Specification of Execution Management

AUTOSAR\_SWS\_ExecutionManagement

<span id="page-7-11"></span>[9] Specification of Core Types for Adaptive Platform

<span id="page-7-12"></span>[10] Guidelines for using Adaptive Platform interfaces

quired specification for SWS\_PlatformHealthManagement.

AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

<span id="page-7-13"></span>[11] Guidelines for the use of the C++14 language in critical and safety-related sys-

AUTOSAR provides a General Specification on Basic Software modules [\[7,](#page-7-9)

Thus, the specification SWS\_BSWGeneral shall be considered as additional and re-

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

SWS\_BSWGeneral], which is also valid for SWS\_PlatformHealthManagement.

<span id="page-7-8"></span>[6] Glossary

tems

8 of 33

AUTOSAR\_SWS\_HealthMonitoring

AUTOSAR\_RS\_PlatformHealthManagement

<span id="page-7-9"></span>[7] General Specification of Basic Software Modules

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-7-4"></span>[2] Requirements on Platform Health Management for Adaptive Platform

<span id="page-7-7"></span>[5] ISO 26262 (Part 1-10) – Road vehicles – Functional Safety, First edition

<span id="page-8-0"></span>**4 Constraints and assumptions**

not supported in this document release.

fully supported in this document release.

<span id="page-8-2"></span>**4.2 Applicability to car domains**

• Daisy chaining (i.e. forwarding Supervision Status, Checkpoint or Health channel information to an entity external to PHM or another PHM instance) is currently

• Platform Health Management configuration related to Supervision Modes is not

• An API to inform Supervised Entities about the Supervision states is available only in polling mode. No API using notification mode is available in this release.

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

• Interface with the Diagnostic Manager is not specified in this release.

<span id="page-8-1"></span>**4.1 Limitations**

No restriction

9 of 33

<span id="page-9-0"></span>**5 Dependencies to other modules**

<span id="page-9-2"></span>**5.1.1 Dependencies on Execution Management**

processes are stopped, see [\[8\]](#page-7-10) for details.

for notifying a state change of a process.

<span id="page-9-3"></span>**5.1.2 Dependencies on State Management**

<span id="page-9-4"></span>**5.1.3 Dependencies on Watchdog Interface**

<span id="page-9-5"></span>**5.1.4 Dependencies on other Functional Clusters**

dog Interface.

10 of 33

as the other Applications.

The interfaces within AUTOSAR Platform are not standardized.

The Platform Health Management functional cluster is dependent on the Execution Management Interface [\[8\]](#page-7-10). The Execution Management Interfaces are used by Platform Health Manager for error recovery to request restarting a Process associated to an Application or to force entering a predefined Unrecoverable State where all running

The Platform Health Manager can also request the Execution Manager to provide the state of all processes currently running on the Machine. The inter functional cluster interface between Platform Health Manager and the Execution Manager is also used

The Platform Health Management functional cluster has an interface also with the State Management: the Platform Health Manager can request the State Manager to switch to a specific Machine or Function Group State and the State Manager can signal the Platform Health Manager about a Machine or Function Group State change. This

The Platform Health Management functional cluster is dependent also on the Watch-

It is possible for all functional clusters to use the Supervision mechanisms provided by the Platform Health Management by using [Checkpoint](#page-5-3)s and the [Health Channel](#page-5-7)s

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

interface is provided by the public API of the State Manager, using ara::com.

<span id="page-9-1"></span>**5.1 Platform dependencies**

[\[SWS\\_PHM\\_01140\]](#page-23-4) [\[SWS\\_PHM\\_01141\]](#page-27-3) [\[SWS\\_PHM\\_01142\]](#page-27-4) [\[SWS\\_PHM\\_01143\]](#page-28-3) [\[SWS\\_PHM\\_01144\]](#page-28-4) [\[SWS\\_PHM\\_01146\]](#page-16-2) [\[SWS\\_PHM\\_01147\]](#page-16-3) [\[SWS\\_PHM\\_01148\]](#page-16-4)

[\[SWS\\_PHM\\_01134\]](#page-25-2) [\[SWS\\_PHM\\_01135\]](#page-25-3) [\[SWS\\_PHM\\_01136\]](#page-20-4) [\[SWS\\_PHM\\_01137\]](#page-21-2)

[\[SWS\\_PHM\\_00457\]](#page-26-3) [\[SWS\\_PHM\\_01116\]](#page-29-2) [\[SWS\\_PHM\\_01120\]](#page-29-3) [\[SWS\\_PHM\\_01121\]](#page-30-1) [\[SWS\\_PHM\\_01123\]](#page-24-4) [\[SWS\\_PHM\\_01133\]](#page-29-4)

[\[SWS\\_PHM\\_01116\]](#page-29-2) [\[SWS\\_PHM\\_01120\]](#page-29-3) [\[SWS\\_PHM\\_01121\]](#page-30-1) [\[SWS\\_PHM\\_01133\]](#page-29-4)

[\[SWS\\_PHM\\_00321\]](#page-30-2) [\[SWS\\_PHM\\_00424\]](#page-29-5) [\[SWS\\_PHM\\_00425\]](#page-29-6) [\[SWS\\_PHM\\_00458\]](#page-30-3) [\[SWS\\_PHM\\_01010\]](#page-30-4) [\[SWS\\_PHM\\_01123\]](#page-24-4) [\[SWS\\_PHM\\_01124\]](#page-30-5) [\[SWS\\_PHM\\_01125\]](#page-30-6) [\[SWS\\_PHM\\_01126\]](#page-30-7) [\[SWS\\_PHM\\_01127\]](#page-24-5) [\[SWS\\_PHM\\_01131\]](#page-30-8) [\[SWS\\_PHM\\_01132\]](#page-21-3) [\[SWS\\_PHM\\_01138\]](#page-20-5)

[\[SWS\\_PHM\\_00321\]](#page-30-2) [\[SWS\\_PHM\\_00457\]](#page-26-3) [\[SWS\\_PHM\\_00458\]](#page-30-3) [\[SWS\\_PHM\\_01010\]](#page-30-4) [\[SWS\\_PHM\\_01118\]](#page-29-7) [\[SWS\\_PHM\\_01119\]](#page-29-8) [\[SWS\\_PHM\\_01122\]](#page-22-2) [\[SWS\\_PHM\\_01124\]](#page-30-5) [\[SWS\\_PHM\\_01128\]](#page-26-4) [\[SWS\\_PHM\\_01131\]](#page-30-8) [\[SWS\\_PHM\\_01139\]](#page-22-3)

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

The following tables reference the requirements specified in [\[2\]](#page-7-4) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

to report supervision errors.

an interface to Supervised Entities informing them about their Supervision State.

multiple occurrences of the same Supervised Entity.

multiple instances of

reached Checkpoint.

Entity occurrence.

Checkpoints in a Supervised

an interface to Supervised Entities to report the currently

an interface to Supervised Entities to report their health

— AUTOSAR CONFIDENTIAL —

<span id="page-10-1"></span>**[RS\_HM\_09159]** Health Monitoring shall be able

<span id="page-10-3"></span>**[RS\_HM\_09237]** Health Monitoring shall provide

<span id="page-10-5"></span>**[RS\_HM\_09240]** Health Monitoring shall support

<span id="page-10-6"></span>**[RS\_HM\_09241]** Health Monitoring shall support

<span id="page-10-2"></span>**[RS\_HM\_09254]** Health Monitoring shall provide

<span id="page-10-4"></span>**[RS\_HM\_09257]** Health Monitoring shall provide

status.

11 of 33

<span id="page-10-0"></span>**6 Requirements Tracing**

[\[SWS\\_PHM\\_00457\]](#page-26-3) [\[SWS\\_PHM\\_01002\]](#page-29-9) [\[SWS\\_PHM\\_01013\]](#page-30-9) [\[SWS\\_PHM\\_01020\]](#page-29-10) [\[SWS\\_PHM\\_01101\]](#page-30-10) [\[SWS\\_PHM\\_01114\]](#page-29-11) [\[SWS\\_PHM\\_01115\]](#page-29-12) [\[SWS\\_PHM\\_01122\]](#page-22-2) [\[SWS\\_PHM\\_01123\]](#page-24-4) [\[SWS\\_PHM\\_01127\]](#page-24-5) [\[SWS\\_PHM\\_01128\]](#page-26-4) [\[SWS\\_PHM\\_01132\]](#page-21-3) [\[SWS\\_PHM\\_01134\]](#page-25-2) [\[SWS\\_PHM\\_01135\]](#page-25-3) [\[SWS\\_PHM\\_01138\]](#page-20-5) [\[SWS\\_PHM\\_01139\]](#page-22-3)

[\[SWS\\_PHM\\_00457\]](#page-26-3) [\[SWS\\_PHM\\_01005\]](#page-29-13) [\[SWS\\_PHM\\_01018\]](#page-30-11) [\[SWS\\_PHM\\_01113\]](#page-29-14) [\[SWS\\_PHM\\_01122\]](#page-22-2) [\[SWS\\_PHM\\_01123\]](#page-24-4) [\[SWS\\_PHM\\_01127\]](#page-24-5) [\[SWS\\_PHM\\_01128\]](#page-26-4) [\[SWS\\_PHM\\_01132\]](#page-21-3) [\[SWS\\_PHM\\_01134\]](#page-25-2) [\[SWS\\_PHM\\_01135\]](#page-25-3) [\[SWS\\_PHM\\_01138\]](#page-20-5) [\[SWS\\_PHM\\_01139\]](#page-22-3)

[\[SWS\\_PHM\\_00424\]](#page-29-5) [\[SWS\\_PHM\\_00425\]](#page-29-6) [\[SWS\\_PHM\\_01116\]](#page-29-2) [\[SWS\\_PHM\\_01118\]](#page-29-7) [\[SWS\\_PHM\\_01119\]](#page-29-8) [\[SWS\\_PHM\\_01120\]](#page-29-3) [\[SWS\\_PHM\\_01121\]](#page-30-1) [\[SWS\\_PHM\\_01122\]](#page-22-2) [\[SWS\\_PHM\\_01132\]](#page-21-3) [\[SWS\\_PHM\\_01133\]](#page-29-4) [\[SWS\\_PHM\\_01140\]](#page-23-4) [\[SWS\\_PHM\\_01141\]](#page-27-3) [\[SWS\\_PHM\\_01142\]](#page-27-4) [\[SWS\\_PHM\\_01143\]](#page-28-3) [\[SWS\\_PHM\\_01144\]](#page-28-4) [\[SWS\\_PHM\\_01146\]](#page-16-2) [\[SWS\\_PHM\\_01147\]](#page-16-3) [\[SWS\\_PHM\\_01148\]](#page-16-4)

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

**Requirement Description Satisfied by**

[Management](#page-6-3) shall provide a standardized header file structure for each service.

define the namespace for the

[Management](#page-6-3) shall define how language specific data types are derived from modeled data

— AUTOSAR CONFIDENTIAL —

respective service.

<span id="page-11-1"></span>**[RS\_PHM\_00001]** The [Platform Health](#page-6-3)

<span id="page-11-2"></span>**[RS\_PHM\_00002]** The service header files shall

<span id="page-11-0"></span>**[RS\_PHM\_00003]** The [Platform Health](#page-6-3)

12 of 33

types.

[\[SWS\\_PHM\\_00321\]](#page-30-2) [\[SWS\\_PHM\\_00424\]](#page-29-5) [\[SWS\\_PHM\\_00425\]](#page-29-6) [\[SWS\\_PHM\\_00458\]](#page-30-3) [\[SWS\\_PHM\\_01010\]](#page-30-4) [\[SWS\\_PHM\\_01123\]](#page-24-4) [\[SWS\\_PHM\\_01124\]](#page-30-5) [\[SWS\\_PHM\\_01125\]](#page-30-6) [\[SWS\\_PHM\\_01127\]](#page-24-5) [\[SWS\\_PHM\\_01131\]](#page-30-8) [\[SWS\\_PHM\\_01132\]](#page-21-3) [\[SWS\\_PHM\\_01134\]](#page-25-2) [\[SWS\\_PHM\\_01135\]](#page-25-3) [\[SWS\\_PHM\\_01138\]](#page-20-5)

[\[SWS\\_PHM\\_00321\]](#page-30-2) [\[SWS\\_PHM\\_00457\]](#page-26-3) [\[SWS\\_PHM\\_00458\]](#page-30-3) [\[SWS\\_PHM\\_01010\]](#page-30-4) [\[SWS\\_PHM\\_01118\]](#page-29-7) [\[SWS\\_PHM\\_01119\]](#page-29-8) [\[SWS\\_PHM\\_01122\]](#page-22-2) [\[SWS\\_PHM\\_01124\]](#page-30-5) [\[SWS\\_PHM\\_01126\]](#page-30-7) [\[SWS\\_PHM\\_01128\]](#page-26-4) [\[SWS\\_PHM\\_01131\]](#page-30-8) [\[SWS\\_PHM\\_01139\]](#page-22-3)

[\[SWS\\_PHM\\_NA\]](#page-29-15)

[\[SWS\\_PHM\\_NA\]](#page-29-15)

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

**Requirement Description Satisfied by**

[Management](#page-6-3) shall provide a standardized C++ interface for the reporting of [Checkpoints](#page-5-3).

[Management](#page-6-3) shall provide a standardized C++ interface for the reporting of [Health](#page-5-7)

[Management](#page-6-3) shall provide a standardized interface between

[Management](#page-6-3) components used

[Management](#page-6-3) shall provide the [Daisy chaining](#page-5-8) interface

— AUTOSAR CONFIDENTIAL —

[Platform Health](#page-6-3)

in a daisy chain.

over [ara::com](#page-5-9).

<span id="page-12-0"></span>**[RS\_PHM\_00101]** [Platform Health](#page-6-3)

<span id="page-12-1"></span>**[RS\_PHM\_00102]** [Platform Health](#page-6-3)

<span id="page-12-2"></span>**[RS\_PHM\_00108]** [Platform Health](#page-6-3)

<span id="page-12-3"></span>**[RS\_PHM\_00109]** [Platform Health](#page-6-3)

13 of 33

[Channel](#page-5-7).

The Platform Health Management supervises the Applications and could trigger a Recovery Action in case any [Supervised Entity](#page-6-0) fails. The Recovery Actions are defined by the integrator based on the software architecture requirements for the Platform Health Management and configured in the Manifests. The Execution Management is responsible for the state dependent management of Application start/stop. All the algorithms and the procedures for the Platform Health Management are described in the Autosar Foundation document [\[4\]](#page-7-6) and are not specified here: only the Autosar Adaptive specificities, including the interfaces with the other functional clusters, are shown

The interfaces of Health Management to other Functional Clusters are only informative

In order to determine if a [Supervised Entity](#page-6-0) is activated or deactivated at the specific time, the Platform Health Management uses the interface with the Execution Manager: the Platform Health Management requests the state of all processes by invoking GetAllProcessState() and it is notified by the Execution Manager by a change in a process state by ProcessChanged() internal interface (for example when a process

A Supervision Mode represents an overall state of a machine or a group of Applications. It is identified by a tuple <machine state, function group state>. The Platform Health Management uses the State Management interface field parameter Function-

The following recovery actions are available for an Autosar Adaptive Platform:

• Request the State Manager to switch to a specified FunctionGroup state (Re-

• Request the Execution Manager to force switching to a specified Unrecoverable

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-13-0"></span>**7 Functional specification**

<span id="page-13-2"></span>**7.2 Supervision of Supervised Entities**

state has changed from running to terminating).

GroupState to be notified when one of the states has changed.

State (Name proposal: \*EnterUnrecoverableState\*).

<span id="page-13-3"></span>**7.3 Supervision Modes**

<span id="page-13-4"></span>**7.4 Recovery actions**

14 of 33

questState ara::com API).

<span id="page-13-1"></span>**7.1 General description**

here below.

and are not standardized.

• Request the Execution Manager to restart a specified process (Name proposal:

• Request the Watchdog driver to perform a watchdog reset (implementor specific

• Report error information to the Diagnostic Manager: not specified in this release.

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

• Forward error information to an Application, see section [7.4.1.](#page-16-0)

\*ProcessRestart\*).

API).

15 of 33

**Figure 7.1: [Platform Health Management](#page-6-3) and the environment**

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

16 of 33

Platform Health Management can forward information on detected failures to safety applications to allow complex error reactions on application level. This can be done by registering a handler in the corresponding action list which is called within the application context. The mapping of handlers to PHM actions is supported at configuration

**[SWS\_PHM\_01146]**{DRAFT} **[ApplicationRecoveryAction](#page-5-10) Handler invocation** d[Platform Health Management](#page-6-3) shall invoke ApplicationRecoveryAction::RecoveryHandler if the [ApplicationRecoveryAction](#page-5-10) is mapped to a PHM action and this action is triggered. The handler invocation must be enabled before by a call of ApplicationRecoveryAction::Offer (see [\[SWS\\_PHM\\_01143\]](#page-28-3)).c

Remark: Recognition of the notification and calling of the handler will be taken care by

**[SWS\_PHM\_01147]**{DRAFT} **Enable handler** d[Platform Health Man](#page-6-3)[agement](#page-6-3) shall enable potential invocations of ApplicationRecoveryAction::RecoveryHandler when ApplicationRecoveryAction::Offer is

<span id="page-16-4"></span>**[SWS\_PHM\_01148]**{DRAFT} **Disable handler** d[Platform Health Management](#page-6-3) shall disable invocations of ApplicationRecoveryAction::RecoveryHandler when ApplicationRecoveryAction::StopOffer is called.c*[\(RS\\_PHM\\_00003,](#page-11-0)*

During the application deployment phase, a single [Supervised Entity](#page-6-0) or a single [Health Channel](#page-5-7) may be instanciated several times: this happens for example when the same C++ object class representing a [Supervised Entity](#page-6-0) or a [Health Chan](#page-5-7)[nel](#page-5-7) is explicitly instanciated inside the code or when the same executable containing the [Supervised Entity](#page-6-0) or the [Health Channel](#page-5-7) is started/run multiple times. In such a case, each instance of the [Supervised Entity](#page-6-0) is individually supervised,

In order to identify the relevant instance of the [Supervised Entity](#page-6-0) or [Health](#page-5-7) [Channel](#page-5-7), the reference to meta-model name of the specific instance is used. This

The parameter metaModelIdentifier is actually a meta-model related string in the syntax <shortname context1>/<shortname context2>/.../<shortname

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

each of them generating an instance of the [Local Supervision Status](#page-6-1).

ara::core::InstanceSpecifier (StringView metaModelIdentifier);

that is defined in the Autosar Adaptive Platform Core Types specification [\[9\]](#page-7-11).

<span id="page-16-0"></span>**7.4.1 Recovery Action via Application**

*[\(RS\\_PHM\\_00003,](#page-11-0) [RS\\_HM\\_09159\)](#page-10-1)*

<span id="page-16-3"></span>class ApplicationRecoveryAction.

called.c*[\(RS\\_PHM\\_00003,](#page-11-0) [RS\\_HM\\_09159\)](#page-10-1)*

can be done by a call to the function

<span id="page-16-1"></span>**7.5 Multiple processes and multiple instances**

<span id="page-16-2"></span>time only.

*[RS\\_HM\\_09159\)](#page-10-1)*

17 of 33

contextN>/<shortname of PortPrototype>, where the shortname of the Port Prototype corresponds to the Port representing the [Supervised Entity](#page-6-0) or [Health](#page-5-7)

<span id="page-17-0"></span>**Figure 7.2: Example of multiple instance of the same [Supervised Entity](#page-6-0)**

Figure [7.2](#page-17-0) shows an example of a single [Supervised Entity](#page-6-0) (called SE\_A) belonging to a unique SW Component (SWCompontent\_X in the example). SWComponent\_X is instanciated explicitly twice in the same process (Process 1) and another time in a different process/application (process 2). In such a case, three instances of the Port

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

Prototype representing the [Supervised Entity](#page-6-0) are created.

[Channel](#page-5-7) in the meta-model.

18 of 33

<span id="page-18-0"></span>**Figure 7.3: Example for Instance Specifier and context**

Figure [7.3](#page-18-0) shows a more complex example to demonstrate multiple levels of context. In the figure, all RPortPrototypes shown are referring to PHM [Supervised Entity](#page-6-0) interface. <shortname context1> is the short name of the executable. The other contexts, i.e. <shortname context2> to <shortname contextN>, represent the different levels of composition. See [\[9\]](#page-7-11) for details on the syntax of Instance Specifier.

Using the naming and composition presented in figure [7.3,](#page-18-0) the following strings are

• exe0/RootSWCP\_0/Comp\_Lvl1/Comp\_Lvl2/SwComponentPrototype\_0/RPort\_0

• exe0/RootSWCP\_0/Comp\_Lvl1/Comp\_Lvl2/SwComponentPrototype\_0/RPort\_1

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

— AUTOSAR CONFIDENTIAL —

possible instance specifiers:

19 of 33

• exe0/RootSWCP\_0/Comp\_Lvl1/Comp\_Lvl2/SwComponentPrototype\_1/Rport\_y

• exe0/RootSWCP\_0/Comp\_Lvl1/Comp\_Lvl2/SwComponentPrototype\_2/RPort\_0

• exe0/RootSWCP\_0/Comp\_Lvl1/Comp\_Lvl2/SwComponentPrototype\_2/RPort\_1

Using ara::core::Deinitialize, all functional clusters with direct ARA interfaces can be shut down. When Platform Health Management functional cluster is shut down, all configured supervisions are terminated. It is the integrators responsibility to make correct use of the shutdown mechanism. Details for ensuring safe execution are given

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

• exe0/RootSWCP\_0/Comp\_Lvl1/SwComponentPrototype\_3/RPort\_0

• exe0/RootSWCP\_0/Comp\_Lvl1/SwComponentPrototype\_3/RPort\_1

<span id="page-19-0"></span>**7.6 Functional cluster lifecycle**

<span id="page-19-1"></span>**7.6.1 Shutdown**

in [\[10\]](#page-7-12).

20 of 33

<span id="page-20-0"></span>**8 Platform Health Management API specification**

ara::phm API is based on the ara::core types defined in [\[9\]](#page-7-11).

*Syntax:* using ara::phm::Checkpoint = std::uint32\_t;

c*[\(RS\\_HM\\_09254,](#page-10-2) [RS\\_PHM\\_00101,](#page-12-0) [RS\\_PHM\\_00001,](#page-11-1) [RS\\_PHM\\_00002\)](#page-11-2)*

*Syntax:* enum class LocalSupervisionStatus : uint32\_t {...};

[Platform Health Management](#page-6-3) provides a [LocalSupervisionStatus](#page-20-6) enum

kDeactivated Supervision is not active.

5

— AUTOSAR CONFIDENTIAL —

kOK Supervision is active and no failure is present. kFailed A failure was detected but still within tolerance/ debouncing.

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

kExpired A failure was detected and qualified.

*Header file:* #include "ara/phm/supervised\_entity.h"

This chapter describes the standardized types provided by the ara::phm API. The

<span id="page-20-1"></span>**8.1 API Types**

<span id="page-20-2"></span>**8.1.1 Checkpoint**

Definition for [Checkpoint](#page-5-3) data type

*Symbol:* ara::phm::Checkpoint *Scope:* namespace ara::phm *Derived from:* typedef std::uint32\_t

*Description:* Represents a Checkpoint.

<span id="page-20-6"></span><span id="page-20-3"></span>**8.1.2 LocalSupervisionStatus**

**[SWS\_PHM\_01136]**{DRAFT} d

*Kind:* enumeration

*Underlying type:* uint32\_t

*Scope:* namespace ara::phm

*Symbol:* ara::phm::LocalSupervisionStatus

*Header file:* #include "ara/phm/supervised\_entity.h"

<span id="page-20-4"></span>class:

*Values:*

21 of 33

<span id="page-20-5"></span>**[SWS\_PHM\_01138]**{DRAFT} d

*Kind:* type alias

4

[Platform Health Management](#page-6-3) provides a [GlobalSupervisionStatus](#page-21-4) enum

kDeactivated Supervision is not active.

[Platform Health Management](#page-6-3) provides a [SupervisedEntity](#page-21-5) class which provides methods to report [Checkpoints](#page-5-3) and to retrieve the local and global supervision

— AUTOSAR CONFIDENTIAL —

kOK All local supervisions are in status kOK or k

Deactivated. kFailed At least one local supervision is in status kFailed but

kExpired At least one local supervision is in status kExpired

kStopped At least one local supervision is in status kExpired

none in status kExpired.

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

but the number of Supervision Cycle since reaching

and the number of Supervision Cycle since reaching

kExpired has not exceeded the tolerance.

kExpired has exceeded the tolerance.

*Description:* Enumeration of local supervision status. Scoped Enumeration of uint32\_t.

*Syntax:* enum class GlobalSupervisionStatus : uint32\_t {...};

*Description:* Enumeration of global supervision status. Scoped Enumeration of uint32\_t.

c*[\(RS\\_HM\\_09237\)](#page-10-3)*

<span id="page-21-2"></span>class:

*Values:*

c*[\(RS\\_HM\\_09237\)](#page-10-3)*

22 of 33

<span id="page-21-5"></span><span id="page-21-1"></span>**8.1.4 SupervisedEntity**

<span id="page-21-3"></span>**[SWS\_PHM\_01132]**{DRAFT} d

<span id="page-21-4"></span><span id="page-21-0"></span>**8.1.3 GlobalSupervisionStatus**

**[SWS\_PHM\_01137]**{DRAFT} d

*Kind:* enumeration

*Underlying type:* uint32\_t

*Scope:* namespace ara::phm

*Symbol:* ara::phm::GlobalSupervisionStatus

*Header file:* #include "ara/phm/supervised\_entity.h"

status corresponding to the related [SupervisedEntity](#page-21-5).

*Kind:* class

<span id="page-22-4"></span><span id="page-22-0"></span>**8.1.5 HealthChannel**

*[00002\)](#page-11-2)*

*[00002\)](#page-11-2)*

23 of 33

*Symbol:* ara::phm::SupervisedEntity *Scope:* namespace ara::phm

*Description:* SupervisedEntity Class.

a method to report the [Health Status](#page-6-4).

*Symbol:* ara::phm::HealthChannel *Scope:* namespace ara::phm

*Description:* HealthChannel Class.

Definition for [Health Status](#page-6-4) data type

*Symbol:* ara::phm::HealthStatus *Scope:* namespace ara::phm *Derived from:* typedef std::uint32\_t

*Header file:* #include "ara/phm/health\_channel.h"

*Description:* Represents a Health Status.

*Syntax:* using ara::phm::HealthStatus = std::uint32\_t;

c*[\(RS\\_HM\\_09257,](#page-10-4) [RS\\_PHM\\_00102,](#page-12-1) [RS\\_PHM\\_00001,](#page-11-1) [RS\\_PHM\\_00002\)](#page-11-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-22-3"></span>**[SWS\_PHM\_01139]**{DRAFT} d

*Kind:* type alias

*Syntax:* class HealthChannel {...}; *Header file:* #include "ara/phm/health\_channel.h"

<span id="page-22-2"></span>**[SWS\_PHM\_01122]**{DRAFT} d

*Kind:* class

<span id="page-22-1"></span>**8.1.6 HealthStatus**

*Syntax:* class SupervisedEntity {...}; *Header file:* #include "ara/phm/supervised\_entity.h"

c*[\(RS\\_PHM\\_00003,](#page-11-0) [RS\\_PHM\\_00101,](#page-12-0) [RS\\_HM\\_09254,](#page-10-2) [RS\\_PHM\\_00001,](#page-11-1) [RS\\_PHM\\_-](#page-11-2)*

[Platform Health Management](#page-6-3) provides a [HealthChannel](#page-22-4) class which provides

c*[\(RS\\_PHM\\_00003,](#page-11-0) [RS\\_PHM\\_00102,](#page-12-1) [RS\\_HM\\_09257,](#page-10-4) [RS\\_PHM\\_00001,](#page-11-1) [RS\\_PHM\\_-](#page-11-2)*

[Platform Health Management](#page-6-3) provides an [ApplicationRecoveryAction](#page-5-10) ab-

The ara::phm API does not explicitly make use of C++ exceptions. The AUTOSAR implementer is free to provide an exception-free implementation or an implementation that uses Unchecked Exceptions. The implementer is however not allowed to define

ara::phm API does hereby strictly follow [\[11,](#page-7-13) AUTOSAR CPP14 guidelines] regarding exception usage. I.e. there is a clean separation of exception types into Unchecked

The former ones (i.e., Unchecked Exceptions) can basically occur in *any* ara::phm API call, are not formally modeled in the Manifest, and are fully implementation specific.

The latter ones (i.e., Checked Exceptions) are not used by Health Management API.

The usage of E2E communication protection for Health Management is not standard-

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

Exceptions and Checked Exceptions, which ara::phm API builds upon.

<span id="page-23-4"></span>stract class which provides a virtual method to implement the recovery handler.

<span id="page-23-0"></span>**8.1.7 ApplicationRecoveryAction**

**[SWS\_PHM\_01140]**{DRAFT} d

*Scope:* namespace ara::phm

c*[\(RS\\_PHM\\_00003,](#page-11-0) [RS\\_HM\\_09159\)](#page-10-1)*

<span id="page-23-2"></span>**8.1.9 Error and Exception Types**

<span id="page-23-3"></span>**8.1.10 E2E Related Data Types**

Checked Exceptions.

ized.

24 of 33

*Symbol:* ara::phm::ApplicationRecoveryAction

*Syntax:* class ApplicationRecoveryAction {...}; *Header file:* #include "ara/phm/application\_recovery\_action.h" *Description:* ApplicationRecoveryAction abstract class.

<span id="page-23-1"></span>**8.1.8 Daisy Chaining Related Types (Non-generated)**

Daisy chaining is not supported in this AUTOSAR release.

*Kind:* class

[SupervisedEntity](#page-21-5) API can be used to report checkpoints or to query the status of

The [Platform Health Management](#page-6-3) provides constructor for class [Super-](#page-21-5)

*Symbol:* ara::phm::SupervisedEntity::SupervisedEntity(ara::core::InstanceSpecifier const &instance)

c*[\(RS\\_PHM\\_00101,](#page-12-0) [RS\\_HM\\_09254,](#page-10-2) [RS\\_HM\\_09240,](#page-10-5) [RS\\_PHM\\_00001,](#page-11-1) [RS\\_PHM\\_-](#page-11-2)*

Note that additionally process Identification information is necessary. This has to be

The [Platform Health Management](#page-6-3) provides a method ReportCheckpoint, pro-

*Syntax:* ara::core::Result<void> ReportCheckpoint (Checkpoint checkpointId);

*Return value:* ara::core::Result< void > A Result, being either empty or containing an

5

— AUTOSAR CONFIDENTIAL —

implementation specific error code.

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Symbol:* ara::phm::SupervisedEntity::ReportCheckpoint(Checkpoint checkpointId)

*Parameters (in):* checkpointId checkpoint identifier.

*Syntax:* explicit SupervisedEntity (ara::core::InstanceSpecifier const

*Parameters (in):* instance instance specifier of the supervised entity.

<span id="page-24-4"></span>[visedEntity](#page-21-5) indicating the instance specifier of the [SupervisedEntity](#page-21-5).

<span id="page-24-0"></span>**8.2 API Reference**

a [SupervisedEntity](#page-21-5).

<span id="page-24-1"></span>**8.2.1 [SupervisedEntity](#page-21-5) API**

**[SWS\_PHM\_01123]**{DRAFT} d

*Kind:* function

obtained by the constructor.

vided by [SupervisedEntity](#page-21-5).

<span id="page-24-5"></span>**[SWS\_PHM\_01127]**{DRAFT} d

*Kind:* function

*[00002\)](#page-11-2)*

25 of 33

<span id="page-24-2"></span>**8.2.1.1 SupervisedEntity::SupervisedEntity**

*Scope:* class ara::phm::SupervisedEntity

&instance);

*Header file:* #include "ara/phm/supervised\_entity.h" *Description:* Creation of a SupervisedEntity.

<span id="page-24-3"></span>**8.2.1.2 SupervisedEntity::ReportCheckpoint**

*Scope:* class ara::phm::SupervisedEntity

the local supervision status.

the global supervision status.

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

4

The [Platform Health Management](#page-6-3) provides a method GetLocalSupervisionStatus, provided by [SupervisedEntity](#page-21-5). This method returns the current [Local Su-](#page-6-1)

*Syntax:* ara::core::Result<LocalSupervisionStatus> GetLocalSupervisionStatus ()

The [Platform Health Management](#page-6-3) provides a method GetGlobalSupervisionStatus, provided by [SupervisedEntity](#page-21-5). This method returns the current [Global Su-](#page-5-4)

*Syntax:* ara::core::Result<GlobalSupervisionStatus> GetGlobalSupervisionStatus

5

— AUTOSAR CONFIDENTIAL —

c*[\(RS\\_PHM\\_00101,](#page-12-0) [RS\\_HM\\_09254,](#page-10-2) [RS\\_PHM\\_00001,](#page-11-1) [RS\\_PHM\\_00002\)](#page-11-2)*

<span id="page-25-0"></span>**8.2.1.3 SupervisedEntity::GetLocalSupervisionStatus**

*Symbol:* ara::phm::SupervisedEntity::GetLocalSupervisionStatus()

<span id="page-25-1"></span>**8.2.1.4 SupervisedEntity::GetGlobalSupervisionStatus**

<span id="page-25-3"></span>[pervision Status](#page-5-4) corresponding to this [SupervisedEntity](#page-21-5).

*Symbol:* ara::phm::SupervisedEntity::GetGlobalSupervisionStatus()

*Description:* Returns the local supervision status that the supervised entity belongs to.

c*[\(RS\\_PHM\\_00101,](#page-12-0) [RS\\_HM\\_09237,](#page-10-3) [RS\\_PHM\\_00001,](#page-11-1) [RS\\_PHM\\_00002\)](#page-11-2)*

<span id="page-25-2"></span>[pervision Status](#page-6-1) of this [SupervisedEntity](#page-21-5).

*Scope:* class ara::phm::SupervisedEntity

const; *Return value:* ara::core::Result< LocalSupervision Status >

*Header file:* #include "ara/phm/supervised\_entity.h"

**[SWS\_PHM\_01134]**{DRAFT} d

**[SWS\_PHM\_01135]**{DRAFT} d

*Scope:* class ara::phm::SupervisedEntity

() const; *Return value:* ara::core::Result< GlobalSupervision Status >

*Header file:* #include "ara/phm/supervised\_entity.h"

*Kind:* function

26 of 33

*Kind:* function

*Header file:* #include "ara/phm/supervised\_entity.h" *Description:* Reports an occurrence of a Checkpoint.

4

The [Platform Health Management](#page-6-3) provides constructor for class [HealthChan-](#page-22-4)

*Symbol:* ara::phm::HealthChannel::HealthChannel(ara::core::InstanceSpecifier const &instance)

*Parameters (in):* instance instance specifier of the health channel

*Syntax:* explicit HealthChannel (ara::core::InstanceSpecifier const &instance);

c*[\(RS\\_PHM\\_00102,](#page-12-1) [RS\\_HM\\_09257,](#page-10-4) [RS\\_HM\\_09240,](#page-10-5) [RS\\_PHM\\_00001,](#page-11-1) [RS\\_PHM\\_-](#page-11-2)*

Note that additionally process Identification information is necessary. This has to be

The [Platform Health Management](#page-6-3) provides a method ReportHealthStatus, pro-

*Syntax:* ara::core::Result<void> ReportHealthStatus (HealthStatus healthStatus

*Parameters (in):* healthStatusId The identifier representing the Health Status. The

5

— AUTOSAR CONFIDENTIAL —

mapping is implementation specific.

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Symbol:* ara::phm::HealthChannel::ReportHealthStatus(HealthStatus healthStatusId)

*Description:* Returns the status of global supervision that the supervised entity belongs to.

c*[\(RS\\_PHM\\_00101,](#page-12-0) [RS\\_HM\\_09237,](#page-10-3) [RS\\_PHM\\_00001,](#page-11-1) [RS\\_PHM\\_00002\)](#page-11-2)*

[nel](#page-22-4) indicating the instance specifier of the [HealthChannel](#page-22-4).

<span id="page-26-0"></span>**8.2.2 [HealthChannel](#page-22-4) API**

<span id="page-26-3"></span>**[SWS\_PHM\_00457]**{DRAFT} d

*Kind:* function

obtained by the constructor.

<span id="page-26-4"></span>vided by [HealthChannel](#page-22-4).

*Kind:* function

**[SWS\_PHM\_01128]**{DRAFT} d

*[00002\)](#page-11-2)*

27 of 33

<span id="page-26-1"></span>**8.2.2.1 HealthChannel::HealthChannel**

*Scope:* class ara::phm::HealthChannel

*Header file:* #include "ara/phm/health\_channel.h" *Description:* Creation of a HealthChannel.

<span id="page-26-2"></span>**8.2.2.2 HealthChannel::ReportHealthStatus**

*Scope:* class ara::phm::HealthChannel

Id);

implementation specific error code.

4

The [Platform Health Management](#page-6-3) provides constructor for class ApplicationRecoveryAction indicating the instance specifier of the [ApplicationRecoveryAction](#page-5-10).

*Symbol:* ara::phm::ApplicationRecoveryAction::ApplicationRecoveryAction(ara::core::InstanceSpecifier

*Syntax:* explicit ApplicationRecoveryAction (ara::core::InstanceSpecifier const

*Parameters (in):* instance instance specifier of the application recovery action.

Note that additionally process Identification information is necessary. This has to be

5

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Return value:* ara::core::Result< void > A Result, being either empty or containing an

c*[\(RS\\_PHM\\_00102,](#page-12-1) [RS\\_HM\\_09257,](#page-10-4) [RS\\_PHM\\_00001,](#page-11-1) [RS\\_PHM\\_00002\)](#page-11-2)*

<span id="page-27-1"></span>**8.2.3.1 ApplicationRecoveryAction::ApplicationRecoveryAction**

*Header file:* #include "ara/phm/health\_channel.h"

<span id="page-27-0"></span>**8.2.3 [ApplicationRecoveryAction](#page-5-10) API**

const &instance) *Scope:* class ara::phm::ApplicationRecoveryAction

&instance);

*Header file:* #include "ara/phm/application\_recovery\_action.h" *Description:* Creation of an ApplicationRecoveryAction.

<span id="page-27-2"></span>**8.2.3.2 ApplicationRecoveryAction::RecoveryHandler**

*Symbol:* ara::phm::ApplicationRecoveryAction::RecoveryHandler()

*Scope:* class ara::phm::ApplicationRecoveryAction *Syntax:* virtual void RecoveryHandler ()=0;

*Header file:* #include "ara/phm/application\_recovery\_action.h"

*Description:* Reports a Health Status.

<span id="page-27-3"></span>**[SWS\_PHM\_01141]**{DRAFT} d

c*[\(RS\\_PHM\\_00003,](#page-11-0) [RS\\_HM\\_09159\)](#page-10-1)*

obtained by the constructor.

<span id="page-27-4"></span>**[SWS\_PHM\_01142]**{DRAFT} d

*Kind:* function

*Return value:* None

28 of 33

*Kind:* function

implementation specific error code.

4 *Description:* RecoveryHandler to be invoked by PHM. The handler invocation must be enabled before by a

*Return value:* ara::core::Result< void > A Result, being either empty or containing an

call of ApplicationRecoveryAction::Offer.

c*[\(RS\\_PHM\\_00003,](#page-11-0) [RS\\_HM\\_09159\)](#page-10-1)*

<span id="page-28-3"></span>**[SWS\_PHM\_01143]**{DRAFT} d

c*[\(RS\\_PHM\\_00003,](#page-11-0) [RS\\_HM\\_09159\)](#page-10-1)*

<span id="page-28-4"></span>**[SWS\_PHM\_01144]**{DRAFT} d

*Syntax:* void StopOffer ();

c*[\(RS\\_PHM\\_00003,](#page-11-0) [RS\\_HM\\_09159\)](#page-10-1)*

*Kind:* function

*Return value:* None

29 of 33

*Kind:* function

<span id="page-28-0"></span>**8.2.3.3 ApplicationRecoveryAction::Offer**

*Symbol:* ara::phm::ApplicationRecoveryAction::Offer() *Scope:* class ara::phm::ApplicationRecoveryAction *Syntax:* ara::core::Result<void> Offer ();

*Header file:* #include "ara/phm/application\_recovery\_action.h" *Description:* Enables potential invocations of RecoveryHandler.

<span id="page-28-1"></span>**8.2.3.4 ApplicationRecoveryAction::StopOffer**

*Symbol:* ara::phm::ApplicationRecoveryAction::StopOffer() *Scope:* class ara::phm::ApplicationRecoveryAction

*Header file:* #include "ara/phm/application\_recovery\_action.h" *Description:* Disables invocations of RecoveryHandler.

<span id="page-28-2"></span>**8.2.4 Forward supervision state (daisy-chain)**

This feature is not supported by this AUTOSAR release.

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-29-0"></span>**A Not applicable requirements**

requirement has been removed.c*[\(RS\\_PHM\\_00001\)](#page-11-1)*

requirement has been removed.c*[\(RS\\_PHM\\_00001\)](#page-11-1)*

requirement has been removed.c*[\(RS\\_PHM\\_00001\)](#page-11-1)*

requirement has been removed.c*[\(RS\\_PHM\\_00001\)](#page-11-1)*

<span id="page-29-2"></span>*[09254\)](#page-10-2)*

<span id="page-29-3"></span>*[09257\)](#page-10-4)*

30 of 33

<span id="page-29-4"></span>*[HM\\_09241\)](#page-10-6)*

*[RS\\_HM\\_09241\)](#page-10-6)*

<span id="page-29-1"></span>**B Removed requirements**

<span id="page-29-15"></span>**[SWS\_PHM\_NA]**{DRAFT} dThese requirements are not applicable as they are not

<span id="page-29-13"></span>**[SWS\_PHM\_01005]**{DRAFT} **Namespace of generated header files for a [Super-](#page-6-0)**

<span id="page-29-10"></span>**[SWS\_PHM\_01020]**{DRAFT} **Folder structure for [Supervised Entity](#page-6-0) files** dThis

<span id="page-29-9"></span>**[SWS\_PHM\_01002]**{DRAFT} **Generated header files for Supervised Entities** dThis

<span id="page-29-14"></span>**[SWS\_PHM\_01113]**{DRAFT} **Namespace of generated header files for a [Health](#page-5-7)**

<span id="page-29-11"></span>**[SWS\_PHM\_01114]**{DRAFT} **Folder structure for [Supervised Entity](#page-6-0) files** dThis

<span id="page-29-12"></span>**[SWS\_PHM\_01115]**{DRAFT} **Generated header files for [Health Channels](#page-5-7)** dThis

<span id="page-29-5"></span>**[SWS\_PHM\_00424]**{DRAFT} **Enumeration for [Supervised Entity](#page-6-0)** dThis require-

<span id="page-29-6"></span>**[SWS\_PHM\_00425]**{DRAFT} **Definition of enumerators of [Supervised Entitys](#page-6-0)** dThis requirement has been removed.c*[\(RS\\_PHM\\_00003,](#page-11-0) [RS\\_PHM\\_00101,](#page-12-0) [RS\\_HM\\_-](#page-10-2)*

**[SWS\_PHM\_01116]**{DRAFT} **Definition of an identifier for a [Supervised Enti](#page-6-0)[tys](#page-6-0)** dThis requirement has been removed.c*[\(RS\\_PHM\\_00003,](#page-11-0) [RS\\_HM\\_09240,](#page-10-5) [RS\\_-](#page-10-6)*

**[SWS\_PHM\_01133]**{DRAFT} **Definition of an identifier for a Supervised Entity Prototype** dThis requirement has been removed.c*[\(RS\\_PHM\\_00003,](#page-11-0) [RS\\_HM\\_09240,](#page-10-5)*

<span id="page-29-7"></span>**[SWS\_PHM\_01118]**{DRAFT} **Enumeration for [Health Channel](#page-5-7)** dThis require-

<span id="page-29-8"></span>**[SWS\_PHM\_01119]**{DRAFT} **Definition of enumerators of [Health Channels](#page-5-7)** dThis requirement has been removed.c*[\(RS\\_PHM\\_00003,](#page-11-0) [RS\\_PHM\\_00102,](#page-12-1) [RS\\_HM\\_-](#page-10-4)*

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

ment has been removed.c*[\(RS\\_PHM\\_00003,](#page-11-0) [RS\\_PHM\\_00102,](#page-12-1) [RS\\_HM\\_09257\)](#page-10-4)*

ment has been removed.c*[\(RS\\_PHM\\_00003,](#page-11-0) [RS\\_PHM\\_00101,](#page-12-0) [RS\\_HM\\_09254\)](#page-10-2)*

within the scope of this release.c*[\(RS\\_PHM\\_00108,](#page-12-2) [RS\\_PHM\\_00109\)](#page-12-3)*

**[vised Entity](#page-6-0)** dThis requirement has been removed.c*[\(RS\\_PHM\\_00002\)](#page-11-2)*

**[Channel](#page-5-7)** dThis requirement has been removed.c*[\(RS\\_PHM\\_00002\)](#page-11-2)*

**[SWS\_PHM\_01120]**{DRAFT} **Definition of an identifier for a [Health Channel](#page-5-7)** dThis requirement has been removed.c*[\(RS\\_PHM\\_00003,](#page-11-0) [RS\\_HM\\_09240,](#page-10-5) [RS\\_HM\\_-](#page-10-6)*

**[SWS\_PHM\_01121]**{DRAFT} **Definition of an identifier for a Health Channel Prototype** dThis requirement has been removed.c*[\(RS\\_PHM\\_00003,](#page-11-0) [RS\\_HM\\_09240,](#page-10-5)*

<span id="page-30-2"></span>**[SWS\_PHM\_00321]**{DRAFT} **Underlying data types** dThis requirement has been re-

<span id="page-30-8"></span>**[SWS\_PHM\_01131]**{DRAFT} **Identifier Class Template** dThis requirement has been

<span id="page-30-4"></span>**[SWS\_PHM\_01010]**{DRAFT} **PHM Class** dThis requirement has been removed.c

**[SWS\_PHM\_00458]**{DRAFT} **Creation of PHM service interface** dThis requirement has been removed.c*[\(RS\\_PHM\\_00101,](#page-12-0) [RS\\_PHM\\_00102,](#page-12-1) [RS\\_HM\\_09254,](#page-10-2) [RS\\_HM\\_-](#page-10-4)*

**[SWS\_PHM\_01124]**{DRAFT} **Copy constructor for the use by SupervisedEntity and by HealthChannel** dThis requirement has been removed.c*[\(RS\\_PHM\\_00101,](#page-12-0)*

**[SWS\_PHM\_01125]**{DRAFT} **The Platform Health Management shall provide a protected method ReportCheckpoint, provided by PHM** dThis requirement has

**[SWS\_PHM\_01126]**{DRAFT} **The Platform Health Management shall provide a protected method ReportHealthStatus, provided by PHM** dThis requirement has

<span id="page-30-10"></span>**[SWS\_PHM\_01101]**{DRAFT} **Folder structure for header files** dThis requirement

<span id="page-30-11"></span>**[SWS\_PHM\_01018]**{DRAFT} **Header file namespace** dThis requirement has been

<span id="page-30-9"></span>**[SWS\_PHM\_01013]**{DRAFT} **Header file existence** dThis requirement has been re-

<span id="page-30-0"></span>**C Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

moved.c*[\(RS\\_PHM\\_00101,](#page-12-0) [RS\\_PHM\\_00102,](#page-12-1) [RS\\_HM\\_09254,](#page-10-2) [RS\\_HM\\_09257\)](#page-10-4)*

removed.c*[\(RS\\_PHM\\_00101,](#page-12-0) [RS\\_PHM\\_00102,](#page-12-1) [RS\\_HM\\_09254,](#page-10-2) [RS\\_HM\\_09257\)](#page-10-4)*

<span id="page-30-3"></span>*[\(RS\\_PHM\\_00101,](#page-12-0) [RS\\_PHM\\_00102,](#page-12-1) [RS\\_HM\\_09254,](#page-10-2) [RS\\_HM\\_09257\)](#page-10-4)*

<span id="page-30-6"></span>*[RS\\_PHM\\_00102,](#page-12-1) [RS\\_HM\\_09254,](#page-10-2) [RS\\_HM\\_09257\)](#page-10-4)*

<span id="page-30-7"></span>been removed.c*[\(RS\\_PHM\\_00101,](#page-12-0) [RS\\_HM\\_09254\)](#page-10-2)*

been removed.c*[\(RS\\_PHM\\_00102,](#page-12-1) [RS\\_HM\\_09254\)](#page-10-2)*

might depend e.g. on the used Operating System.

has been removed.c*[\(RS\\_PHM\\_00001\)](#page-11-1)*

removed.c*[\(RS\\_PHM\\_00002\)](#page-11-2)*

moved.c*[\(RS\\_PHM\\_00001\)](#page-11-1)*

31 of 33

<span id="page-30-1"></span>*[09241\)](#page-10-6)*

<span id="page-30-5"></span>*[09257\)](#page-10-4)*

*[RS\\_HM\\_09241\)](#page-10-6)*

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document to describe Inter-Functional Cluster (IFC) interfaces. In addition, the standardized public interfaces which are accessible by user space applications can also be used for inter-

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

Name Description Requirements

cess that changed state.

deactivated

State New state of the specified process.

**Table C.1: Process State Transition Event**

Execution Management provides an Interfunctional Cluster Interface to poll state information about currently running processes. If called, Execution Management provides a list of the currently running processes. With this information the Platform Health Management can identify, based on Manifest information, if and how each process should

This polling API could be called e.g. once after startup to get the status of processes started before PHM. The process status can be maintained by the information received

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

The process state change notification can be used by the Platform Health Manager to detemine which Supervision Entity is activated or

provider. Additional interfaces, parameters and return values can be added.

**Parameters (in)** Process identifier Unique named identifier of the Pro-

be monitored. Details on the API and the IFC table are given in [\[8\]](#page-7-10).

action between Functional Clusters.

<span id="page-31-0"></span>**C.1 Interface Tables**

**Parameters (inout)** None **Parameters (out)** None **Return value** None

<span id="page-31-2"></span>**C.1.2 Get Process States**

32 of 33

via the reporting API specified in [C.1.1.](#page-31-1)

<span id="page-31-1"></span>**C.1.1 Process State Transition Event**

*Intended users* Execution Management

Process State

*Name proposal* \*ProcessChanged\* **Functionality** Notify a change of a

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

directly in the scope of describing specific meta-model semantics.

<span id="page-32-0"></span>**D Mentioned Class Tables**

33 of 33