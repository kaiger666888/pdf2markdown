• Changed role of PHM to a monitor who notifies State Management, thus

rework of logic and interfaces. • Integration of Identity and Access

• Moving specification of Health Channel Supervision from

Foundation to Adaptive Platform • Reintroduced Enum for Checkpoints

• Added recovery action via application • Usage of ara::core types in PHM

• Set data types to uint32\_t by default • Editorial rework of chapters 7 and 8 • Changed Document Status from

• Modified the API for Supervised Entity and Health Channel • Modified the interface with the

• Described the interfaces with functional clusters execution

management and state management

Management for PHM

and Health Status

Final to published

Execution Manager

APIs

Specification of Platform Health

Management for Adaptive

Platform

**Document Change History**

**Document Title**

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

1 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

**Document Identification No** 851

• Initial release

2 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

2018-03-29 18-03

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other Functional Clusters](#page-11-0) 12

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-17-0) 18

[8 API specification](#page-27-0) 28

[8.1 API Header files](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 8.1.1 [Supervised Entity](#page-27-2) . . . . . . . . . . . . . . . . . . . . . 28 8.1.2 [Health Channel](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . 29

[8.2 API Common Data Types](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2.1 Generated Types](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2.1.1 Enumeration for](#page-30-0) Checkpoint . . . . . . . . . . . . . 31

4 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[7.1 General description](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2 Supervision of Supervised Entities](#page-17-2) . . . . . . . . . . . . . . . . . . . . 18 [7.3 Health Channel Supervision](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.3.1 Health Status after Initialization](#page-18-0) . . . . . . . . . . . . . . . . . 19 [7.3.2 Configuration of Health Channel](#page-18-1) . . . . . . . . . . . . . . . . 19 [7.4 Supervision Modes](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.5 Recovery actions](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.5.1 Notificaton to State Management](#page-20-0) . . . . . . . . . . . . . . . . 21 [7.5.2 Recovery Action via Watchdog](#page-22-0) . . . . . . . . . . . . . . . . . 23 [7.5.3 Configuration Parameters](#page-22-1) . . . . . . . . . . . . . . . . . . . . 23 [7.6 Multiple processes and multiple instances](#page-23-0) . . . . . . . . . . . . . . . . 24 [7.7 Functional cluster life-cycle](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.7.1 Startup](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.7.2 Shutdown](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . 10 [3.2 Further applicable specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Known limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 Platform dependencies](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.1 Dependencies on Execution Management](#page-11-2) . . . . . . . . . . 12 [5.1.2 Dependencies on State Management](#page-11-3) . . . . . . . . . . . . . 12 [5.1.3 Dependencies on Watchdog Interface](#page-11-4) . . . . . . . . . . . . . 12 [5.1.4 Dependencies on other Functional Clusters](#page-11-5) . . . . . . . . . . 12 [5.2 Protocol layer dependencies](#page-11-6) . . . . . . . . . . . . . . . . . . . . . . . . 12

**Table of Contents**

[8.2.1.2 Enumeration for](#page-31-0) Health Status . . . . . . . . . . 32

[8.2.2 Non-generated types](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . 33 [8.2.2.1 LocalSupervisionStatus](#page-32-1) . . . . . . . . . . . . . . . . 33 [8.2.2.2 GlobalSupervisionStatus](#page-32-2) . . . . . . . . . . . . . . . . 33 [8.2.2.3 SupervisedEntity](#page-33-0) . . . . . . . . . . . . . . . . . . . . 34 [8.2.2.4 HealthChannel](#page-33-1) . . . . . . . . . . . . . . . . . . . . . 34 [8.2.2.5 RecoveryAction](#page-34-0) . . . . . . . . . . . . . . . . . . . . . 35 [8.2.2.6 HealthChannelAction](#page-34-1) . . . . . . . . . . . . . . . . . . 35 [8.2.2.7 TypeOfSupervision](#page-34-2) . . . . . . . . . . . . . . . . . . . 35 [8.2.2.8 Daisy Chaining Related Types \(Non-generated\)](#page-35-0) . . . 36 [8.2.2.9 Error and Exception Types](#page-35-1) . . . . . . . . . . . . . . . 36 [8.2.2.10 E2E Related Data Types](#page-35-2) . . . . . . . . . . . . . . . . 36

[8.3 API Reference](#page-35-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.3.1 SupervisedEntity API](#page-35-4) . . . . . . . . . . . . . . . . . . . . . . 36 [8.3.1.1 SupervisedEntity::SupervisedEntity](#page-35-5) . . . . . . . . . . 36 [8.3.1.2 SupervisedEntity::ReportCheckpoint](#page-36-0) . . . . . . . . . 37 [8.3.1.3 SupervisedEntity::GetLocalSupervisionStatus](#page-37-0) . . . . 38 [8.3.1.4 SupervisedEntity::GetGlobalSupervisionStatus](#page-38-0) . . . 39 [8.3.1.5 SupervisedEntity::~SupervisedEntity](#page-39-0) . . . . . . . . . 40 [8.3.1.6 SupervisedEntity::Operator=](#page-39-1) . . . . . . . . . . . . . 40 [8.3.2 HealthChannel API](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . 41 [8.3.2.1 HealthChannel::HealthChannel](#page-40-1) . . . . . . . . . . . . 41 [8.3.2.2 HealthChannel::ReportHealthStatus](#page-41-0) . . . . . . . . . 42 [8.3.2.3 HealthChannel::~HealthChannel](#page-42-0) . . . . . . . . . . . 43 [8.3.2.4 HealthChannel::Operator=](#page-42-1) . . . . . . . . . . . . . . . 43 [8.3.3 RecoveryAction API](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . 44 [8.3.3.1 RecoveryAction::RecoveryAction](#page-43-1) . . . . . . . . . . . 44 [8.3.3.2 RecoveryAction::Operator=](#page-44-0) . . . . . . . . . . . . . . 45 [8.3.3.3 RecoveryAction::~RecoveryAction](#page-44-1) . . . . . . . . . . 45 [8.3.3.4 RecoveryAction::RecoveryHandler](#page-44-2) . . . . . . . . . . 45 [8.3.3.5 RecoveryAction::Offer](#page-45-0) . . . . . . . . . . . . . . . . . 46 [8.3.3.6 RecoveryAction::StopOffer](#page-45-1) . . . . . . . . . . . . . . 46 [8.3.3.7 RecoveryAction::GetGlobalSupervisionStatus](#page-46-0) . . . . 47 [8.3.4 HealthChannelAction API](#page-46-1) . . . . . . . . . . . . . . . . . . . . 47 [8.3.4.1 HealthChannelAction::HealthChannelAction](#page-46-2) . . . . . 47 [8.3.4.2 HealthChannelAction::Operator=](#page-47-0) . . . . . . . . . . . 48 [8.3.4.3 HealthChannelAction::~HealthChannelAction](#page-48-0) . . . . 49 [8.3.4.4 HealthChannelAction::RecoveryHandler](#page-48-1) . . . . . . . 49 [8.3.4.5 HealthChannelAction::Offer](#page-49-0) . . . . . . . . . . . . . . 50 [8.3.4.6 HealthChannelAction::StopOffer](#page-49-1) . . . . . . . . . . . 50 [8.3.5 Forward supervision state \(daisy-chain\)](#page-50-0) . . . . . . . . . . . . 51

[9 Service Interfaces](#page-51-0) 52

[A Mentioned Manifest Elements](#page-52-0) 53

[B Interfaces to other Functional Clusters \(informative\)](#page-61-0) 62

5 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[B.1 Overview](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62

[C Removed requirements](#page-61-2) 62

[D Not applicable requirements](#page-62-0) 63

6 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-6-0"></span>**1 Introduction and functional overview**

functional cluster within the Adaptive Platform [\[1\]](#page-9-3).

relevant requirements from this standard.

Management].

This document is the software specification of the [Platform Health Management](#page-8-0)

The specification implements the requirements specified in [\[2,](#page-9-4) RS Platform Health

It also implements the general functionality described in the Foundation documents [\[3,](#page-9-5) RS Health Monitoring] and [\[4,](#page-9-6) ASWS Health Monitoring]. In addition to the functionality

[Health Monitoring](#page-7-2) is required by [\[5,](#page-9-7) ISO 26262:2018] (under the terms control flow monitoring, external monitoring facility, watchdog, logical monitoring, temporal monitoring, program sequence monitoring) and this specification is supposed to address all

7 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

specified in [\[4\]](#page-9-6), this document also defines [Health Channel Supervision](#page-7-1).

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

PHM Platform Health Management

<span id="page-7-3"></span>AUTOSAR Adaptive Platform see [\[6\]](#page-9-8) AUTOSAR Glossary

**Abbreviation: Description:**

**Acronym: Description:**

SE Supervised Entity

glossary].

The glossary below includes acronyms and abbreviations relevant to the specification or implementation of [Health Monitoring](#page-7-2) that are not included in the [\[6,](#page-9-8) AUTOSAR

E2E AUTOSAR End to End communication protection mechanism

<span id="page-7-8"></span>Alive Supervision Mechanism to check the timing constraints of cyclic [Supervised](#page-8-1)

<span id="page-7-12"></span>ara::com Communication middleware for the [AUTOSAR Adaptive](#page-7-3)

<span id="page-7-4"></span>Checkpoint A point in the control flow of a [Supervised Entity](#page-8-1) where the

<span id="page-7-9"></span>Deadline Supervision Mechanism to check that the timing constraints for execution of

<span id="page-7-5"></span>Function Group A [Function Group](#page-7-5) is a set of coherent [Processs](#page-8-2), which need

<span id="page-7-7"></span>Global Supervision Status Status that summarizes the [Local Supervision Status](#page-8-3) of

<span id="page-7-11"></span>Health Channel Channel providing information about the [Health Status](#page-7-6) of a

<span id="page-7-1"></span>Health Channel Supervision Check if the health indicators registered by the supervised software are within the tolerances/limits.

<span id="page-7-2"></span>Health Monitoring Supervision of the software behaviour for correct timing and se-

<span id="page-7-6"></span>Health Status A set of states that are relevant to the supervised software (e.g.

8 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

ECU status, ...).

quence.

algorithm).

ured min and max limits.

[Platform](#page-7-3)

activity is reported.

<span id="page-7-10"></span>Daisy chaining Chaining multiple instances of [Health Monitoring](#page-7-2)

[Entitys](#page-8-1) to be within the configured min and max limits.

the transition from a Deadline Start [Checkpoint](#page-7-4) to a corresponding Deadline End [Checkpoint](#page-7-4) are within the config-

to be controlled consistently. Depending on the state of the [Function Group](#page-7-5), [Processes](#page-8-2) are started or terminated.

(sub)system. This might be the [Global Supervision Sta](#page-7-7)[tus](#page-7-7) of an application, the result any test routine or the status reported by a (sub)system (e.g. voltage monitoring, OS kernel,

the [Global Supervision Status](#page-7-7) of an application, a Voltage State, an application state, the result of a RAM monitoring

all [Supervised Entitys](#page-8-1) of a software subsystem.

[Supervised Entity](#page-8-1) or set of Supervised Entities) is executed in the sequence defined by the programmer (by the developed

[sion](#page-7-8), [Deadline Supervision](#page-7-9) and [Logical Supervision](#page-8-4)

supervision. A [Supervised Entity](#page-8-1) denotes a collection of [Checkpoints](#page-7-4) within the corresponding [SwComponentType](#page-60-0). A [SwComponentType](#page-60-0) can include zero, one or more Supervised Entities. A [Supervised Entity](#page-8-1) may be instantiated multiple times, in which case each instance is independently supervised.

<span id="page-8-4"></span>Logical Supervision Kind of online supervision of software that checks if the software [\(](#page-8-1)

<span id="page-8-3"></span>Local Supervision Status Status that represents the current result of [Alive Supervi-](#page-7-8)

<span id="page-8-2"></span>Process A [Process](#page-8-2) is a loaded instance of an executable to be executed

<span id="page-8-1"></span>Supervised Entity A whole or part of a [SwComponentType](#page-60-0) which is included in the

**Table 2.1: Acronyms**

9 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

of a single [Supervised Entity](#page-8-1).

code).

<span id="page-8-0"></span>Platform Health Management [Health Monitoring](#page-7-2) for the Adaptive Platform

on a machine.

<span id="page-9-0"></span>**3 Related documentation**

<span id="page-9-3"></span>[1] Explanation of Adaptive Platform Design AUTOSAR\_EXP\_PlatformDesign

<span id="page-9-5"></span>[3] Requirements on Health Monitoring AUTOSAR\_RS\_HealthMonitoring

<span id="page-9-6"></span>[4] Specification of Health Monitoring

<http://www.iso.org>

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_BSWGeneral

<span id="page-9-10"></span>[8] Specification of the Adaptive Core AUTOSAR\_SWS\_AdaptiveCore

<span id="page-9-12"></span>[10] Specification of State Management

<span id="page-9-11"></span>[9] Specification of Execution Management

AUTOSAR\_SWS\_StateManagement

<span id="page-9-2"></span>**3.2 Further applicable specification**

[Health Management](#page-8-0).

AUTOSAR\_SWS\_ExecutionManagement

<span id="page-9-13"></span>[11] Guidelines for using Adaptive Platform interfaces

implementation of [Platform Health Management](#page-8-0).

AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

AUTOSAR provides a general specification [\[7,](#page-9-9) SWS\_BSWGeneral] which is also applicable for [Platform Health Management](#page-8-0). The specification SWS General shall be considered as additional and required specification for implementation of [Platform](#page-8-0)

AUTOSAR provides a core specification [\[8\]](#page-9-10) which is also applicable for [Platform](#page-8-0) [Health Management](#page-8-0). The chapter "General requirements for all FunctionalClusters" of this specification shall be considered as an additional and required specification for

10 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-9-8"></span>[6] Glossary

AUTOSAR\_ASWS\_HealthMonitoring

AUTOSAR\_RS\_PlatformHealthManagement

<span id="page-9-9"></span>[7] General Specification of Basic Software Modules

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-9-7"></span>[5] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

<span id="page-9-4"></span>[2] Requirements on Platform Health Management for Adaptive Platform

<span id="page-10-0"></span>**4 Constraints and assumptions**

currently not supported in this document release.

is not fully supported in this document release.

<span id="page-10-2"></span>**4.2 Applicability to car domains**

No restriction

• [Daisy chaining](#page-7-10) (i.e. forwarding Supervision Status, [Checkpoint](#page-7-4) or [Health](#page-7-11) [Channel](#page-7-11) information to an entity external to PHM or another PHM instance) is

• [Platform Health Management](#page-8-0) configuration related to Supervision Modes

• An API to inform Supervised Entities about the Supervision states is available only in polling mode. No API using notification mode is available in this release.

11 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

• Interface with the Diagnostic Manager is not specified in this release.

<span id="page-10-1"></span>**4.1 Known limitations**

<span id="page-11-0"></span>**5 Dependencies to other Functional Clusters**

The interfaces within [AUTOSAR Adaptive Platform](#page-7-3) are not standardized.

The [Platform Health Management](#page-8-0) functional cluster is dependent on the Execu-

The Platform Health Management functional cluster might need some Process information from Execution Management Interface [\[9\]](#page-9-11). The exact form of the information is vendor specific and therefore not standardized by AUTOSAR. However it is expected

The [Platform Health Management](#page-8-0) functional cluster has an interface also with the State Management: If a failure is detected within a [Supervised Entity](#page-8-1) or via [Health Channel](#page-7-11), [Platform Health Management](#page-8-0) notifies State Management on

The [Platform Health Management](#page-8-0) functional cluster is dependent also on the

It is possible for all functional clusters to use the Supervision mechanisms provided by the [Platform Health Management](#page-8-0) by using [Checkpoints](#page-7-4) and the [Health](#page-7-11)

12 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-11-1"></span>**5.1 Platform dependencies**

tion Management Interface [\[9\]](#page-9-11).

this failure.

None.

Watchdog Interface.

<span id="page-11-2"></span>**5.1.1 Dependencies on Execution Management**

to include process states and function group states.

<span id="page-11-3"></span>**5.1.2 Dependencies on State Management**

<span id="page-11-4"></span>**5.1.3 Dependencies on Watchdog Interface**

<span id="page-11-5"></span>**5.1.4 Dependencies on other Functional Clusters**

[Channels](#page-7-11) as the other Applications.

<span id="page-11-6"></span>**5.2 Protocol layer dependencies**

[\[SWS\\_PHM\\_00101\]](#page-21-0) [\[SWS\\_PHM\\_00102\]](#page-21-1) [\[SWS\\_PHM\\_00103\]](#page-21-2) [\[SWS\\_PHM\\_00104\]](#page-21-3) [\[SWS\\_PHM\\_01147\]](#page-21-4) [\[SWS\\_PHM\\_01148\]](#page-22-2)

[\[SWS\\_PHM\\_00104\]](#page-21-3) [\[SWS\\_PHM\\_00105\]](#page-22-3)

[\[SWS\\_PHM\\_00100\]](#page-17-4) [\[SWS\\_PHM\\_01134\]](#page-37-1) [\[SWS\\_PHM\\_01135\]](#page-38-1) [\[SWS\\_PHM\\_01136\]](#page-32-3) [\[SWS\\_PHM\\_01137\]](#page-32-4) [\[SWS\\_PHM\\_01146\]](#page-46-3) [\[SWS\\_PHM\\_01160\]](#page-38-2) [\[SWS\\_PHM\\_01161\]](#page-38-3)

[\[SWS\\_PHM\\_00010\]](#page-18-2) [\[SWS\\_PHM\\_00100\]](#page-17-4) [\[SWS\\_PHM\\_00101\]](#page-21-0) [\[SWS\\_PHM\\_00102\]](#page-21-1) [\[SWS\\_PHM\\_00103\]](#page-21-2) [\[SWS\\_PHM\\_00104\]](#page-21-3) [\[SWS\\_PHM\\_00105\]](#page-22-3)

[\[SWS\\_PHM\\_00321\]](#page-61-3) [\[SWS\\_PHM\\_00424\]](#page-30-1) [\[SWS\\_PHM\\_00425\]](#page-30-2) [\[SWS\\_PHM\\_00426\]](#page-30-3) [\[SWS\\_PHM\\_00458\]](#page-62-1) [\[SWS\\_PHM\\_01010\]](#page-61-4) [\[SWS\\_PHM\\_01123\]](#page-35-6) [\[SWS\\_PHM\\_01124\]](#page-62-2) [\[SWS\\_PHM\\_01125\]](#page-62-3) [\[SWS\\_PHM\\_01126\]](#page-62-4) [\[SWS\\_PHM\\_01127\]](#page-36-1) [\[SWS\\_PHM\\_01131\]](#page-61-5) [\[SWS\\_PHM\\_01132\]](#page-33-2) [\[SWS\\_PHM\\_01211\]](#page-39-2) [\[SWS\\_PHM\\_01212\]](#page-36-2) [\[SWS\\_PHM\\_01213\]](#page-39-3) [\[SWS\\_PHM\\_01214\]](#page-36-3) [\[SWS\\_PHM\\_01215\]](#page-39-4) [\[SWS\\_PHM\\_01227\]](#page-37-2) [\[SWS\\_PHM\\_01228\]](#page-37-3) [\[SWS\\_PHM\\_01229\]](#page-37-4)

The following tables reference the requirements specified in [\[2\]](#page-9-4) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

to report supervision errors.

to wrongly trigger the serviced

building safety-related systems.

an interface to Supervised Entities to report the currently

13 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

reached Checkpoint.

an interface to Supervised Entities informing them about their Supervision State.

<span id="page-12-3"></span>**[RS\_HM\_09159]** Health Monitoring shall be able

<span id="page-12-4"></span>**[RS\_HM\_09226]** Health Monitoring shall be able

<span id="page-12-1"></span>**[RS\_HM\_09237]** Health Monitoring shall provide

<span id="page-12-2"></span>**[RS\_HM\_09249]** Health Monitoring shall support

<span id="page-12-5"></span>**[RS\_HM\_09254]** Health Monitoring shall provide

watchdogs.

<span id="page-12-0"></span>**6 Requirements Tracing**

[\[SWS\\_PHM\\_00457\]](#page-40-2) [\[SWS\\_PHM\\_01002\]](#page-28-1) [\[SWS\\_PHM\\_01013\]](#page-62-5) [\[SWS\\_PHM\\_01020\]](#page-28-2) [\[SWS\\_PHM\\_01101\]](#page-62-6) [\[SWS\\_PHM\\_01114\]](#page-29-2) [\[SWS\\_PHM\\_01115\]](#page-29-3) [\[SWS\\_PHM\\_01122\]](#page-33-3) [\[SWS\\_PHM\\_01123\]](#page-35-6) [\[SWS\\_PHM\\_01127\]](#page-36-1) [\[SWS\\_PHM\\_01128\]](#page-41-1) [\[SWS\\_PHM\\_01132\]](#page-33-2) [\[SWS\\_PHM\\_01134\]](#page-37-1) [\[SWS\\_PHM\\_01135\]](#page-38-1) [\[SWS\\_PHM\\_01146\]](#page-46-3) [\[SWS\\_PHM\\_01211\]](#page-39-2) [\[SWS\\_PHM\\_01212\]](#page-36-2) [\[SWS\\_PHM\\_01213\]](#page-39-3) [\[SWS\\_PHM\\_01214\]](#page-36-3) [\[SWS\\_PHM\\_01215\]](#page-39-4) [\[SWS\\_PHM\\_01221\]](#page-42-2) [\[SWS\\_PHM\\_01222\]](#page-40-3) [\[SWS\\_PHM\\_01223\]](#page-42-3) [\[SWS\\_PHM\\_01224\]](#page-40-4) [\[SWS\\_PHM\\_01225\]](#page-42-4)

[\[SWS\\_PHM\\_00457\]](#page-40-2) [\[SWS\\_PHM\\_01005\]](#page-27-3) [\[SWS\\_PHM\\_01018\]](#page-62-7) [\[SWS\\_PHM\\_01113\]](#page-28-3) [\[SWS\\_PHM\\_01122\]](#page-33-3) [\[SWS\\_PHM\\_01123\]](#page-35-6) [\[SWS\\_PHM\\_01127\]](#page-36-1) [\[SWS\\_PHM\\_01128\]](#page-41-1) [\[SWS\\_PHM\\_01132\]](#page-33-2) [\[SWS\\_PHM\\_01134\]](#page-37-1) [\[SWS\\_PHM\\_01135\]](#page-38-1) [\[SWS\\_PHM\\_01146\]](#page-46-3) [\[SWS\\_PHM\\_01211\]](#page-39-2) [\[SWS\\_PHM\\_01212\]](#page-36-2) [\[SWS\\_PHM\\_01213\]](#page-39-3) [\[SWS\\_PHM\\_01214\]](#page-36-3) [\[SWS\\_PHM\\_01215\]](#page-39-4) [\[SWS\\_PHM\\_01221\]](#page-42-2) [\[SWS\\_PHM\\_01222\]](#page-40-3) [\[SWS\\_PHM\\_01223\]](#page-42-3) [\[SWS\\_PHM\\_01224\]](#page-40-4) [\[SWS\\_PHM\\_01225\]](#page-42-4)

**Requirement Description Satisfied by**

[Management](#page-8-0) shall provide a standardized header file structure for each service.

<span id="page-13-1"></span>**[RS\_PHM\_00001]** The [Platform Health](#page-8-0)

<span id="page-13-0"></span>**[RS\_PHM\_00002]** The service header files shall

define the namespace for the

14 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

respective service.

[\[SWS\\_PHM\\_00424\]](#page-30-1) [\[SWS\\_PHM\\_00425\]](#page-30-2) [\[SWS\\_PHM\\_00426\]](#page-30-3) [\[SWS\\_PHM\\_01116\]](#page-61-6) [\[SWS\\_PHM\\_01118\]](#page-31-1) [\[SWS\\_PHM\\_01119\]](#page-31-2) [\[SWS\\_PHM\\_01120\]](#page-61-7) [\[SWS\\_PHM\\_01121\]](#page-61-8) [\[SWS\\_PHM\\_01122\]](#page-33-3) [\[SWS\\_PHM\\_01129\]](#page-31-3) [\[SWS\\_PHM\\_01132\]](#page-33-2) [\[SWS\\_PHM\\_01133\]](#page-61-9) [\[SWS\\_PHM\\_01138\]](#page-34-3) [\[SWS\\_PHM\\_01139\]](#page-34-4) [\[SWS\\_PHM\\_01140\]](#page-34-5) [\[SWS\\_PHM\\_01141\]](#page-43-2) [\[SWS\\_PHM\\_01142\]](#page-45-2) [\[SWS\\_PHM\\_01143\]](#page-45-3) [\[SWS\\_PHM\\_01144\]](#page-45-4) [\[SWS\\_PHM\\_01145\]](#page-44-3) [\[SWS\\_PHM\\_01149\]](#page-43-3) [\[SWS\\_PHM\\_01150\]](#page-43-4) [\[SWS\\_PHM\\_01151\]](#page-44-4) [\[SWS\\_PHM\\_01152\]](#page-44-5) [\[SWS\\_PHM\\_01231\]](#page-46-4) [\[SWS\\_PHM\\_01232\]](#page-48-2) [\[SWS\\_PHM\\_01233\]](#page-47-1) [\[SWS\\_PHM\\_01234\]](#page-47-2) [\[SWS\\_PHM\\_01235\]](#page-47-3) [\[SWS\\_PHM\\_01236\]](#page-48-3) [\[SWS\\_PHM\\_01237\]](#page-48-4) [\[SWS\\_PHM\\_01238\]](#page-49-2) [\[SWS\\_PHM\\_01239\]](#page-49-3)

**Requirement Description Satisfied by**

[Management](#page-8-0) shall define how language specific data types are derived from modeled data

15 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-14-0"></span>**[RS\_PHM\_00003]** The [Platform Health](#page-8-0)

types.

[\[SWS\\_PHM\\_00321\]](#page-61-3) [\[SWS\\_PHM\\_00424\]](#page-30-1) [\[SWS\\_PHM\\_00425\]](#page-30-2) [\[SWS\\_PHM\\_00426\]](#page-30-3) [\[SWS\\_PHM\\_00458\]](#page-62-1) [\[SWS\\_PHM\\_01010\]](#page-61-4) [\[SWS\\_PHM\\_01123\]](#page-35-6) [\[SWS\\_PHM\\_01124\]](#page-62-2) [\[SWS\\_PHM\\_01125\]](#page-62-3) [\[SWS\\_PHM\\_01127\]](#page-36-1) [\[SWS\\_PHM\\_01131\]](#page-61-5) [\[SWS\\_PHM\\_01132\]](#page-33-2) [\[SWS\\_PHM\\_01134\]](#page-37-1) [\[SWS\\_PHM\\_01135\]](#page-38-1) [\[SWS\\_PHM\\_01146\]](#page-46-3) [\[SWS\\_PHM\\_01211\]](#page-39-2) [\[SWS\\_PHM\\_01212\]](#page-36-2) [\[SWS\\_PHM\\_01213\]](#page-39-3) [\[SWS\\_PHM\\_01214\]](#page-36-3) [\[SWS\\_PHM\\_01215\]](#page-39-4) [\[SWS\\_PHM\\_01227\]](#page-37-2) [\[SWS\\_PHM\\_01228\]](#page-37-3) [\[SWS\\_PHM\\_01229\]](#page-37-4)

[\[SWS\\_PHM\\_00321\]](#page-61-3) [\[SWS\\_PHM\\_00457\]](#page-40-2) [\[SWS\\_PHM\\_00458\]](#page-62-1) [\[SWS\\_PHM\\_01010\]](#page-61-4) [\[SWS\\_PHM\\_01118\]](#page-31-1) [\[SWS\\_PHM\\_01119\]](#page-31-2) [\[SWS\\_PHM\\_01122\]](#page-33-3) [\[SWS\\_PHM\\_01124\]](#page-62-2) [\[SWS\\_PHM\\_01126\]](#page-62-4) [\[SWS\\_PHM\\_01128\]](#page-41-1) [\[SWS\\_PHM\\_01129\]](#page-31-3) [\[SWS\\_PHM\\_01131\]](#page-61-5) [\[SWS\\_PHM\\_01221\]](#page-42-2) [\[SWS\\_PHM\\_01222\]](#page-40-3) [\[SWS\\_PHM\\_01223\]](#page-42-3) [\[SWS\\_PHM\\_01224\]](#page-40-4) [\[SWS\\_PHM\\_01225\]](#page-42-4) [\[SWS\\_PHM\\_01328\]](#page-41-2) [\[SWS\\_PHM\\_01329\]](#page-41-3) [\[SWS\\_PHM\\_01330\]](#page-41-4)

[\[SWS\\_PHM\\_NA\]](#page-62-8)

[\[SWS\\_PHM\\_NA\]](#page-62-8)

**Requirement Description Satisfied by**

[Management](#page-8-0) shall provide a standardized C++ interface for the reporting of [Checkpoints](#page-7-4).

[Management](#page-8-0) shall provide a standardized C++ interface for the reporting of [Health](#page-7-11)

[Management](#page-8-0) shall provide a standardized interface between

[Management](#page-8-0) components used

[Management](#page-8-0) shall provide the [Daisy chaining](#page-7-10) interface

16 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[Platform Health](#page-8-0)

in a daisy chain.

over [ara::com](#page-7-12).

<span id="page-15-0"></span>**[RS\_PHM\_00101]** [Platform Health](#page-8-0)

<span id="page-15-1"></span>**[RS\_PHM\_00102]** [Platform Health](#page-8-0)

<span id="page-15-2"></span>**[RS\_PHM\_00108]** [Platform Health](#page-8-0)

<span id="page-15-3"></span>**[RS\_PHM\_00109]** [Platform Health](#page-8-0)

[Channel](#page-7-11).

[\[SWS\\_PHM\\_01116\]](#page-61-6) [\[SWS\\_PHM\\_01120\]](#page-61-7) [\[SWS\\_PHM\\_01121\]](#page-61-8) [\[SWS\\_PHM\\_01123\]](#page-35-6) [\[SWS\\_PHM\\_01133\]](#page-61-9) [\[SWS\\_PHM\\_01211\]](#page-39-2) [\[SWS\\_PHM\\_01212\]](#page-36-2) [\[SWS\\_PHM\\_01213\]](#page-39-3) [\[SWS\\_PHM\\_01214\]](#page-36-3) [\[SWS\\_PHM\\_01215\]](#page-39-4)

[\[SWS\\_PHM\\_00424\]](#page-30-1) [\[SWS\\_PHM\\_00425\]](#page-30-2) [\[SWS\\_PHM\\_00426\]](#page-30-3) [\[SWS\\_PHM\\_01116\]](#page-61-6) [\[SWS\\_PHM\\_01120\]](#page-61-7) [\[SWS\\_PHM\\_01121\]](#page-61-8) [\[SWS\\_PHM\\_01133\]](#page-61-9)

[\[SWS\\_PHM\\_00010\]](#page-18-2) [\[SWS\\_PHM\\_00102\]](#page-21-1)

[\[SWS\\_PHM\\_00321\]](#page-61-3) [\[SWS\\_PHM\\_00457\]](#page-40-2) [\[SWS\\_PHM\\_00458\]](#page-62-1) [\[SWS\\_PHM\\_01010\]](#page-61-4) [\[SWS\\_PHM\\_01118\]](#page-31-1) [\[SWS\\_PHM\\_01119\]](#page-31-2) [\[SWS\\_PHM\\_01122\]](#page-33-3) [\[SWS\\_PHM\\_01124\]](#page-62-2) [\[SWS\\_PHM\\_01128\]](#page-41-1) [\[SWS\\_PHM\\_01129\]](#page-31-3) [\[SWS\\_PHM\\_01131\]](#page-61-5) [\[SWS\\_PHM\\_01221\]](#page-42-2) [\[SWS\\_PHM\\_01222\]](#page-40-3) [\[SWS\\_PHM\\_01223\]](#page-42-3) [\[SWS\\_PHM\\_01224\]](#page-40-4) [\[SWS\\_PHM\\_01225\]](#page-42-4) [\[SWS\\_PHM\\_01328\]](#page-41-2) [\[SWS\\_PHM\\_01329\]](#page-41-3) [\[SWS\\_PHM\\_01330\]](#page-41-4)

**Requirement Description Satisfied by**

[Management](#page-8-0) shall support multiple occurrences of the same Supervised Entity.

<span id="page-16-3"></span>**[RS\_PHM\_09240]** [Platform Health](#page-8-0)

<span id="page-16-0"></span>**[RS\_PHM\_09255]** [Platform Health](#page-8-0)

<span id="page-16-2"></span>**[RS\_PHM\_09257]** [Platform Health](#page-8-0)

<span id="page-16-1"></span>**[RS\_PHM\_09241]** Health Monitoring shall support

multiple instances of

Entity occurrence.

Checkpoints in a Supervised

[Management](#page-8-0) shall provide an interface to receive Health Channel supervision status

[Management](#page-8-0) shall provide an interface to Supervised Entities to report their health status.

17 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

The [Platform Health Management](#page-8-0) monitors applications with respect to timing constraints ([Alive Supervision](#page-7-8) and [Deadline Supervision](#page-7-9)) and logical program sequence ([Logical Supervision](#page-8-4)) as well as platform health ([Health](#page-7-1) [Channel Supervision](#page-7-1)). In case of a detected failure, [Platform Health Man](#page-8-0)[agement](#page-8-0) notifies State Management. As coordinator of the platform, State Manage-

Platform Health Management has also an interface to the hardware watchdog and can trigger a watchdog reaction in case of a critical failure where a notification to State

All the algorithms and the procedures for the [Platform Health Management](#page-8-0) are described in the Autosar Foundation document [\[4\]](#page-9-6) and are not specified here: only the Autosar Adaptive specificities, including the interfaces with the other functional clusters,

The interfaces of Health Management to other Functional Clusters are only informative

State Management coordinates the platform through Function Groups [\[10\]](#page-9-12). Within a

[Platform Health Management](#page-8-0) monitors [Supervised Entitys](#page-8-1). Each [Super](#page-8-1)[vised Entity](#page-8-1) maps to whole or part of a [Process](#page-8-2). The monitoring is active as long

The details of the supervisions are described in [\[4\]](#page-9-6). The results of the supervisions of a [Supervised Entity](#page-8-1) Instance are reflected in the [Local Supervision Status](#page-8-3).

The status of local Supervisions within a [Function Group](#page-7-5) is conglomerated in the

<span id="page-17-4"></span>**[SWS\_PHM\_00100]**{DRAFT} **Scope of Global Supervision** dThe Platform Health Management shall support one or a few [GlobalSupervision](#page-53-0) for a [Function](#page-7-5)

Using [Health Channel Supervision](#page-7-1) the system integrator can hook external supervision results to the [Platform Health Management](#page-8-0). External supervision can

18 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

ment can decide how to handle the error and trigger a suitable recovery action.

<span id="page-17-0"></span>**7 Functional specification**

<span id="page-17-1"></span>**7.1 General description**

Management is not sufficient.

are shown here below.

and are not standardized.

<span id="page-17-2"></span>**7.2 Supervision of Supervised Entities**

as the corresponding [Process](#page-8-2) is active.

[Group](#page-7-5).c*[\(RS\\_HM\\_09237,](#page-12-1) [RS\\_HM\\_09249\)](#page-12-2)*

<span id="page-17-3"></span>**7.3 Health Channel Supervision**

corresponding [Global Supervision Status](#page-7-7).

Function Group, there may be multiple [Processes](#page-8-2) running.

be routines like RAM test, ROM test, kernel status, voltage monitoring etc. The external supervision performs the monitoring and debouncing. The determined result is classified according to the possible [Health Status](#page-7-6) values and sent to [Platform](#page-8-0)

• the result of an environment monitoring algorithm. e.g. Voltage Monitoring, Tem-

• the Global supervision status of the software under supervision.

• the result of a memory integrity test routine, e.g. RAM test, ROM test.

• the status of another platform instance or Virtual Machine or ECU.

[Management](#page-8-0) reports the status to State Management.

<span id="page-18-0"></span>**7.3.1 Health Status after Initialization**

[Health Channel](#page-7-11) in the configuration.

<span id="page-18-1"></span>**7.3.2 Configuration of Health Channel**

2. ID: Globally unique identifier (number)

A [Health Channel](#page-7-11) has the following configuration options:

1. Name: Globally unique name identifier, used by Applications.

• the status of the operating system or Kernel. e.g. OS Status, Kernel Status.

The various external monitoring routines shall report their result or status in the form of defined [Health Statuses](#page-7-6) to the [Platform Health Management](#page-8-0). The [Health](#page-7-6) [Status](#page-7-6) of a [Health Channel](#page-7-11) is the abstract format of the information that a [Health](#page-7-11) [Channel](#page-7-11) provides to the [Platform Health Management](#page-8-0). Two different [Health](#page-7-11) [Channels](#page-7-11) may have same [Health Status](#page-7-6) names to represent its result, e.g. high,

If a reaction on a determined [Health Status](#page-7-6) is necessary, [Platform Health](#page-8-0)

The [Health Status](#page-7-6) after initialization is controlled by the configuration container [HealthStatusInitValue](#page-18-3). This parameter may be configured once for each

<span id="page-18-2"></span>**[SWS\_PHM\_00010]**{DRAFT} **Not initialized Health Channel** dIf the container [HealthStatusInitValue](#page-18-3) does not exist or the [Health Channel](#page-7-11) does not already have an initial value, the [Platform Health Management](#page-8-0) shall treat the corresponding [Health Status](#page-7-6) as undefined and not use it until the corresponding [Health](#page-7-11) [Channel](#page-7-11) has been updated for the first time.c*[\(RS\\_PHM\\_09255,](#page-16-0) [RS\\_HM\\_09249\)](#page-12-2)*

<span id="page-18-3"></span>3. HealthStatusInitValue: Initial value of the corresponding Health Status.

19 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[Health Management](#page-8-0).

low, normal.

A [Health Channel](#page-7-11) can be

perature Monitoring.

A [Health Status](#page-7-6) represents a possible value of the [Health Channel](#page-7-11) and has the

2. ID: Identifier of the [Health Status](#page-7-6), unique within the [Health Channel](#page-7-11).

**Figure 7.1: [Health Channel](#page-7-11) configuration**

A Supervision Mode represents an overall state of a machine or a group of Applications. It is identified by a tuple <machine state, function group state>. The [Platform](#page-8-0) [Health Management](#page-8-0) uses the State Management interface field parameter Func-

The scope of [Platform Health Management](#page-8-0) is to monitor the safety relevant [Pro](#page-8-2)[cesss](#page-8-2) on the platform and report detect failures to State Management. If a failure in State Management is detected, [Platform Health Management](#page-8-0) can trigger a reac-

20 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

tionGroupState to be notified when one of the states has changed.

1. Name: used by Applications, unique within the [Health Channel](#page-7-11)

following options:

<span id="page-19-0"></span>**7.4 Supervision Modes**

<span id="page-19-1"></span>**7.5 Recovery actions**

tion via hardware watchdog.

**Figure 7.2: Platform Health Management and the environment**

The [Platform Health Management](#page-8-0) debounces the failures of [Supervised En](#page-8-1)[titys](#page-8-1), see the status "'failed"' in [\[4\]](#page-9-6). After the debouncing, a recovery action is necessary. Thus, [Platform Health Management](#page-8-0) notifies State Management. State Management as a coordinator of the platform can decide how a detected failure shall be handled and can trigger corresponding recovery actions. In most cases this might

According to ISO 26262, it has to be ensured that a reaction is triggered after a safetyrelevant failure occurred. Therefore, [Platform Health Management](#page-8-0) has to make sure that State Management receives the notification on a detected failure. The [Plat](#page-8-0)[form Health Management](#page-8-0) monitors the return of the [RecoveryHandler](#page-44-6) with a

21 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

include switching the faulty [Function Group](#page-7-5) to another state.

<span id="page-20-0"></span>**7.5.1 Notificaton to State Management**

configurable timeout. If after a configurable amount of retries the State Management will still not regularly return from the [RecoveryHandler](#page-44-6) the PHM will do its own coun-

<span id="page-21-0"></span>**[SWS\_PHM\_00101]**{DRAFT} **Notification to State Management due to Supervision failure** dIf the status of the mapped [GlobalSupervision](#page-53-0) via [RecoveryNotificationToPPortPrototypeMapping](#page-57-0) switches to state GLOBAL\_STATUS\_STOPPED, the Platform Health Management shall notify State Management via the method [RecoveryHandler](#page-44-6). The parameter [executionError](#page-45-5) shall contain the corresponding [Function Group](#page-7-5) and the current [ProcessExecu](#page-57-1)[tionError](#page-57-1). The parameter [supervision](#page-45-6) shall contain the [TypeOfSupervision](#page-34-6) which causes the transition to state GLOBAL\_STATUS\_STOPPED.c*[\(RS\\_HM\\_09159,](#page-12-3)*

Note: A [GlobalSupervision](#page-53-0) corresponds to whole or part of a [Function Group](#page-7-5), i.e. for each [GlobalSupervision](#page-53-0) always the same [Function Group](#page-7-5) is reported. The [ProcessExecutionError](#page-57-1) is defined within the [StartupConfig](#page-59-0), wherefore the

<span id="page-21-1"></span>**[SWS\_PHM\_00102]**{DRAFT} **Notification to State Management due to [Health](#page-7-6) [Status](#page-7-6)** dIf the [Health Status](#page-7-6) of a [Health Channel](#page-7-11) switches and a reaction of State Management is required, i.e. [PhmHealthChannelStatus](#page-56-0).[triggersRecov](#page-56-1)[eryNotification](#page-56-1) equals true for the corresponding [PhmHealthChannelStatus](#page-56-0)[.](#page-56-2) [statusId](#page-56-2), the Platform Health Management shall notify State Management via the method [RecoveryHandler](#page-48-5). The parameter [healthStatusId](#page-49-4) shall be passed from the method [ReportHealthStatus](#page-41-5).c*[\(RS\\_HM\\_09159,](#page-12-3) [RS\\_HM\\_09249,](#page-12-2) [RS\\_PHM\\_-](#page-16-0)*

This means that the information about whether a reaction is required has to be config-

<span id="page-21-2"></span>**[SWS\_PHM\_00103]**{DRAFT} **Timeout Monitoring for notification to State Management** dIf after sending a notification on a failure to State Management no acknowledgment by State Management is received before [RecoveryNotification](#page-57-2)[.](#page-57-3) [recoveryNotificationTimeout](#page-57-3), [Platform Health Management](#page-8-0) shall resend the notification. This shall be repeated a maximum of [RecoveryNotification](#page-57-2).[re-](#page-57-4)

<span id="page-21-3"></span>**[SWS\_PHM\_00104]**{DRAFT} **Reaction on timeout for notification to State Management** dIf after [RecoveryNotification](#page-57-2).[recoveryNotificationRetry](#page-57-4) consecutive notifications no acknowledgment by State Management is received before [RecoveryNotification](#page-57-2).[recoveryNotificationTimeout](#page-57-3), [Platform](#page-8-0) [Health Management](#page-8-0) shall wrongly trigger or stop triggering the serviced watchdog.c

<span id="page-21-4"></span>**[SWS\_PHM\_01147]**{DRAFT} **Enable handler** d[Platform Health Management](#page-8-0) shall enable potential invocations of [RecoveryHandler](#page-44-6) when [Offer](#page-45-7) is called.c*[\(RS\\_-](#page-12-3)*

22 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[coveryNotificationRetry](#page-57-4) times.c*[\(RS\\_HM\\_09159,](#page-12-3) [RS\\_HM\\_09249\)](#page-12-2)*

executionError.executionError depends on the current used [StartupConfig](#page-59-0).

termeasures by wrongly triggering or stop triggering the serviced watchdog.

*[RS\\_HM\\_09249\)](#page-12-2)*

*[09255\)](#page-16-0)*

*[HM\\_09159\)](#page-12-3)*

ured for [Platform Health Management](#page-8-0).

*[\(RS\\_HM\\_09159,](#page-12-3) [RS\\_HM\\_09249,](#page-12-2) [RS\\_HM\\_09226\)](#page-12-4)*

<span id="page-22-2"></span>**[SWS\_PHM\_01148]**{DRAFT} **Disable handler** d[Platform Health Management](#page-8-0) shall disable invocations of [RecoveryHandler](#page-44-6) when [StopOffer](#page-45-8) is called.c*[\(RS\\_-](#page-12-3)*

The [Platform Health Management](#page-8-0) has the only interface to the hardware watchdog. Therefore, the watchdog supervises [Platform Health Management](#page-8-0) and PHM can initiate a reaction of the watchdog by stop triggering or by sending a false trigger. Since this reaction means usually a reset of the machine, it has an impact on all functions and should be used only as a last resort in order to ensure freedom from interference. Failures that require a watchdog reaction are supervision failures in State Management and Execution Management since in these cases a recovery action via

<span id="page-22-3"></span>**[SWS\_PHM\_00105]**{DRAFT} **Recovery Action for Failures in Execution or State Management** dIf the [Global Supervision Status](#page-7-7) corresponding to State Management or Execution Management switches to GLOBAL\_STATUS\_STOPPED, Platform Health Management shall wrongly trigger or stop triggering the serviced watch-

Configuration of recovery actions within [Platform Health Management](#page-8-0) has two

1. [recoveryNotificationTimeout](#page-57-3): the maximum acceptable amount of time [Platform Health Management](#page-8-0) waits for an acknowledgment by State Man-

2. [recoveryNotificationRetry](#page-57-4): Number of times [Platform Health Man](#page-8-0)[agement](#page-8-0) tries sending a notification to State Management again before trigger-

23 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

State Management as described in section [7.5.1](#page-20-0) is not possible.

*[HM\\_09159\)](#page-12-3)*

<span id="page-22-0"></span>**7.5.2 Recovery Action via Watchdog**

dog.c*[\(RS\\_HM\\_09249,](#page-12-2) [RS\\_HM\\_09226\)](#page-12-4)*

agement after sending the notification.

<span id="page-22-1"></span>**7.5.3 Configuration Parameters**

ing a watchdog reaction.

parameters:

<span id="page-23-0"></span>**7.6 Multiple processes and multiple instances**

can be done by a call to the function

[Channel](#page-7-11) in the meta-model.

During the application deployment phase, a single [Supervised Entity](#page-8-1) or a single [Health Channel](#page-7-11) may be instanciated several times: this happens for example when the same C++ object class representing a [Supervised Entity](#page-8-1) or a [Health Chan](#page-7-11)[nel](#page-7-11) is explicitly instanciated inside the code or when the same executable containing the [Supervised Entity](#page-8-1) or the [Health Channel](#page-7-11) is started/run multiple times. In such a case, each instance of the [Supervised Entity](#page-8-1) is individually supervised,

In order to identify the relevant instance of the [Supervised Entity](#page-8-1) or [Health](#page-7-11) [Channel](#page-7-11), the reference to meta-model name of the specific instance is used. This

that is defined in the Autosar Adaptive Platform Core Types specification [\[8\]](#page-9-10).

The parameter metaModelIdentifier is actually a meta-model related string in the syntax <shortname context1>/<shortname context2>/.../<shortname contextN>/<shortname of PortPrototype>, where the shortname of the Port Prototype corresponds to the Port representing the [Supervised Entity](#page-8-1) or [Health](#page-7-11)

<span id="page-23-1"></span>**Figure 7.3: Example of multiple instance of the same Supervised Entity**

24 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

each of them generating an instance of the [Local Supervision Status](#page-8-3).

ara::core::InstanceSpecifier (StringView metaModelIdentifier);

Figure [7.3](#page-23-1) shows an example of a single [Supervised Entity](#page-8-1) (called SE\_A) belonging to a unique SW Component (SWCompontent\_X in the example). SWComponent\_X is instanciated explicitly twice in the same process (Process 1) and another time in a different process/application (process 2). In such a case, three instances of the Port

<span id="page-24-0"></span>**Figure 7.4: Example for Instance Specifier and context**

Figure [7.4](#page-24-0) shows a more complex example to demonstrate multiple levels of context. In the figure, all RPortPrototypes shown are referring to PHM [Supervised Entity](#page-8-1) interface. <shortname context1> is the short name of the executable. The other contexts, i.e. <shortname context2> to <shortname contextN>, represent the different levels of composition. See [\[8\]](#page-9-10) for details on the syntax of Instance Specifier.

25 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

Prototype representing the [Supervised Entity](#page-8-1) are created.

Using the naming and composition presented in figure [7.4,](#page-24-0) the following strings are

• exe0/RootSWCP\_0/Comp\_Lvl1/Comp\_Lvl2/SwComponentPrototype\_0/RPort\_0

• exe0/RootSWCP\_0/Comp\_Lvl1/Comp\_Lvl2/SwComponentPrototype\_0/RPort\_1

• exe0/RootSWCP\_0/Comp\_Lvl1/Comp\_Lvl2/SwComponentPrototype\_1/Rport\_y

• exe0/RootSWCP\_0/Comp\_Lvl1/Comp\_Lvl2/SwComponentPrototype\_2/RPort\_0

• exe0/RootSWCP\_0/Comp\_Lvl1/Comp\_Lvl2/SwComponentPrototype\_2/RPort\_1

26 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

• exe0/RootSWCP\_0/Comp\_Lvl1/SwComponentPrototype\_3/RPort\_0

• exe0/RootSWCP\_0/Comp\_Lvl1/SwComponentPrototype\_3/RPort\_1

possible instance specifiers:

The startup behavior of [Platform Health Management](#page-8-0) functional cluster will be

Using ara::core::Deinitialize, all functional clusters with direct ARA interfaces can be shut down. When [Platform Health Management](#page-8-0) functional cluster is shut down, all configured supervisions are terminated. It is the integrators responsibility to make correct use of the shutdown mechanism. Details for ensuring safe execution are

27 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-26-0"></span>**7.7 Functional cluster life-cycle**

<span id="page-26-1"></span>**7.7.1 Startup**

<span id="page-26-2"></span>**7.7.2 Shutdown**

given in [\[11\]](#page-9-13).

specified in a future release.

<span id="page-27-0"></span>**8 API specification**

This section describes the header files of the ara::phm API.

For each [Supervised Entity](#page-8-1), a separate namespace is generated.

define the namespace unique, e.g. by using the company domain name.

The generated header files provide the generated types for [Supervised Entitys](#page-8-1)

Namespaces are used to separate the definition of services from each other to prevent name conflicts and they allow to use reasonably short names. It is recommended to

<span id="page-27-3"></span>**[SWS\_PHM\_01005]**{DRAFT} **Namespace of generated header files for a [Super](#page-8-1)[vised Entity](#page-8-1)** dBased on the [symbol](#page-54-0) attributes of the ordered [SymbolProps](#page-60-1) aggregated by [PhmSupervisedEntityInterface](#page-56-3), the C++ namespace of a [Super-](#page-8-1)

<sup>6</sup> namespace <PhmSupervisedEntityInterface.namespace[0].symbol> { <sup>7</sup> namespace <PhmSupervisedEntityInterface.namespace[1].symbol> {

<sup>9</sup> namespace <PhmSupervisedEntityInterface.namespace[n].symbol> {

<sup>15</sup> } // namespace <PhmSupervisedEntityInterface.namespace[n].symbol>

<sup>17</sup> } // namespace <PhmSupervisedEntityInterface.namespace[1].symbol> <sup>18</sup> } // namespace <PhmSupervisedEntityInterface.namespace[0].symbol>

with all namespace names converted to lower-case letters.c*[\(RS\\_PHM\\_00002\)](#page-13-0)*

ara::phm::supervised\_entities::oem:body::headlights::low\_beam

28 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<sup>11</sup> namespace <PhmSupervisedEntityInterface.shortName> {

<sup>13</sup> } // namespace <PhmSupervisedEntityInterface.shortName>

<span id="page-27-1"></span>**8.1 API Header files**

and [Health Channels](#page-7-11).

[vised Entity](#page-8-1) shall be: <sup>1</sup> namespace ara { <sup>2</sup> namespace phm {

<sup>8</sup> namespace <...> {

<sup>16</sup> } // namespace <...>

<sup>22</sup> } // namespace phm <sup>23</sup> } // namespace ara

<sup>4</sup> namespace supervised\_entities {

<sup>20</sup> } // namespace supervised\_entities

So an example namespace could be e.g.

3

5

10

14

19

21

<sup>12</sup> ...

<span id="page-27-2"></span>**8.1.1 [Supervised Entity](#page-8-1)**

with low\_beam being the name of the [Supervised Entity](#page-8-1) and body, headlights and low\_beam are namespaces used to organize and uniquely identify the [Supervised](#page-8-1)

<span id="page-28-2"></span>**[SWS\_PHM\_01020]**{DRAFT} **Folder structure for [Supervised Entity](#page-8-1) files** dThe generated header files defined by [\[SWS\\_PHM\\_01002\]](#page-28-1) shall be located within the

<folder>/ara/phm/supervised\_entities/<namespace[0]>/.../<namespace[n]>/

<folder> is the start folder for the ara::phm header files specific for a project or

<namespace[0]> ... <namespace[n]> are the namespace names as defined in

<span id="page-28-1"></span>**[SWS\_PHM\_01002]**{DRAFT} **Generated header files for [Supervised Entitys](#page-8-1)** dThe [Platform Health Management](#page-8-0) shall provide one [Supervised Entity](#page-8-1) *header file* for each [PhmSupervisedEntityInterface](#page-56-3) defined in the input by using the file name <name>.h, where <name> is the [PhmSupervisedEntityInterface](#page-56-3)[.](#page-58-0)

So effectively, for each [Supervised Entity](#page-8-1), there is a separate generated file. There can be several [Supervised Entitys](#page-8-1) in the same namespace, which results

The generation of files/namespaces for [Health Channels](#page-7-11) is similar to the one of

<span id="page-28-3"></span>**[SWS\_PHM\_01113]**{DRAFT} **Namespace of generated header files for a [Health](#page-7-11) [Channel](#page-7-11)** dBased on the [symbol](#page-54-0) attributes of the ordered [SymbolProps](#page-60-1) aggregated by [PhmHealthChannelInterface](#page-55-0), the C++ namespace of the [Health Channel](#page-7-11)

<sup>5</sup> namespace <PhmHealthChannelInterface.namespace[0].symbol> { <sup>6</sup> namespace <PhmHealthChannelInterface.namespace[1].symbol> {

<sup>8</sup> namespace <PhmHealthChannelInterface.namespace[n].symbol> {

<sup>14</sup> } // namespace <PhmHealthChannelInterface.namespace[n].symbol>

29 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<sup>10</sup> namespace <PhmHealthChannelInterface.shortName> {

<sup>12</sup> } // namespace <PhmHealthChannelInterface.shortName>

[Entity](#page-8-1).

folder:

where:

platform vendor,

[\[SWS\\_PHM\\_01005\]](#page-27-3).c*[\(RS\\_PHM\\_00001\)](#page-13-1)*

[shortName](#page-58-0)c*[\(RS\\_PHM\\_00001\)](#page-13-1)*

with several files in the same folder.

<span id="page-28-0"></span>**8.1.2 [Health Channel](#page-7-11)**

[Supervised Entitys](#page-8-1).

<sup>1</sup> namespace ara { <sup>2</sup> namespace phm {

<sup>7</sup> namespace <...> {

<sup>15</sup> } // namespace <...>

<sup>3</sup> namespace health\_channels {

shall be:

4

9

13

<sup>11</sup> ...

<sup>16</sup> } // namespace <PhmHealthChannelInterface.namespace[1].symbol> <sup>17</sup> } // namespace <PhmHealthChannelInterface.namespace[0].symbol>

with all namespace names converted to lower-case letters.c*[\(RS\\_PHM\\_00002\)](#page-13-0)*

ara::phm::health\_channels::oem::drivetrain::wheels:pressure

with pressure being the name of the [Health Channel](#page-7-11) and oem, drivetrain and wheels are namespaces used to organize and uniquely identify the [Health Channel](#page-7-11).

<span id="page-29-2"></span>**[SWS\_PHM\_01114]**{DRAFT} **Folder structure for [Health Channel](#page-7-11) files** dThe generated header files defined by [\[SWS\\_PHM\\_01002\]](#page-28-1) shall be located within the

<folder>/ara/phm/health\_channels/<namespace[0]>/.../<namespace[n]>/

<folder> is the start folder for the ara::phm header files specific for a project or

<namespace[0]> ... <namespace[n]> are the namespace names as defined in

<span id="page-29-3"></span>**[SWS\_PHM\_01115]**{DRAFT} **Generated header files for [Health Channels](#page-7-11)** dThe [Platform Health Management](#page-8-0) shall provide one [Health Channel](#page-7-11) *header file* for each [HealthChannel](#page-53-1) defined in the input by using the file name <name>.h, where

So effectively, for each [Health Channel](#page-7-11), there is a separate generated file. There can be several [Health Channels](#page-7-11) in the same namespace, which results with several

This chapter describes the standardized types provided by the ara::phm API. The

This chapter describes the types used by [Platform Health Management](#page-8-0) which

30 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<name> is the [HealthChannel](#page-53-1).[shortName](#page-58-0)c*[\(RS\\_PHM\\_00001\)](#page-13-1)*

ara::phm API is based on the ara::core types defined in [\[8\]](#page-9-10).

are generated dependent on the input configuration.

18

20

folder:

where:

platform vendor,

files in the same folder.

<span id="page-29-1"></span>**8.2.1 Generated Types**

<sup>19</sup> } // namespace health\_channels

So an example namespace could be e.g.

[\[SWS\\_PHM\\_01113\]](#page-28-3).c*[\(RS\\_PHM\\_00001\)](#page-13-1)*

<span id="page-29-0"></span>**8.2 API Common Data Types**

<sup>21</sup> } // namespace phm <sup>22</sup> } // namespace ara

An Enumeration is not a plain primitive data type, but a structural description defined with a set of custom identifiers known as *enumerators* representing the possible values. In C++, an enumeration is a first-class object and can take any of these enumerators

For each [Supervised Entity](#page-8-1), an enumeration is generated containing the corre-

<span id="page-30-1"></span>**[SWS\_PHM\_00424]**{DRAFT} **Enumeration for [Supervised Entity](#page-8-1)** dFor each [PhmSupervisedEntityInterface](#page-56-3), there shall exist the corresponding type dec-

where <enumerator-list> are the enumerators as defined by [\[SWS\\_PHM\\_00425\]](#page-30-2).c*[\(RS\\_PHM\\_00003,](#page-14-0) [RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09254,](#page-12-5) [RS\\_-](#page-16-1)*

<span id="page-30-2"></span>**[SWS\_PHM\_00425]**{DRAFT} **Definition of enumerators of [Supervised Entitys](#page-8-1)** dFor each [PhmCheckpoint](#page-55-1) contained in the [PhmSupervisedEntityInterface](#page-56-3), there shall exist the corresponding enumeration nested in the declaration defined by

as a value.

laration as:

*[PHM\\_09241\)](#page-16-1)*

where:

{

};

};

<span id="page-30-0"></span>**8.2.1.1 Enumeration for [Checkpoint](#page-7-4)**

enum class Checkpoints : uint32\_t {

<enumeratorLiteral> = <initializer><suffix>,

**<enumeratorLiteral>** is [PhmCheckpoint](#page-55-1).[shortName](#page-58-0)

**<initializer>** is the [PhmCheckpoint](#page-55-1).[checkpointId](#page-55-2)

c*[\(RS\\_PHM\\_00003,](#page-14-0) [RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09254,](#page-12-5) [RS\\_PHM\\_09241\)](#page-16-1)*

<span id="page-30-3"></span>**[SWS\_PHM\_00426]**{DRAFT} **Namespace for [Checkpoints](#page-7-4)** dThe enumeration containing [Checkpoints](#page-7-4) specified in [\[SWS\\_PHM\\_00424\]](#page-30-1) shall be generated in the namespace of the corresponding [PhmSupervisedEntityInterface](#page-56-3) described

31 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

sponding [Checkpoints](#page-7-4).

<enumerator-list>

[\[SWS\\_PHM\\_00424\]](#page-30-1) as:

**<suffix>** shall be "U".

For example, this can generate:

enum class Checkpoints : uint32\_t

Initializing = 0U, StartupTest = 1U,

InitializingFinished = 2U

in [\[SWS\\_PHM\\_01005\]](#page-27-3).c*[\(RS\\_PHM\\_00003,](#page-14-0) [RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09254,](#page-12-5) [RS\\_-](#page-16-1)*

The generation for [Health Channels](#page-7-11) is similar to the one of [Supervised Enti-](#page-8-1)

For each [Health Channel](#page-7-11), an enumeration is generated containing the correspond-

<span id="page-31-1"></span>**[SWS\_PHM\_01118]**{DRAFT} **Enumeration for [Health Channel](#page-7-11)** dFor each [PhmHealthChannelInterface](#page-55-0), there shall exist the corresponding type declaration

where <enumerator-list> are the enumerators as defined by [\[SWS\\_PHM\\_01119\]](#page-31-2)c

<span id="page-31-2"></span>**[SWS\_PHM\_01119]**{DRAFT} **Definition of enumerators of [Health Channels](#page-7-11)** dFor each [PhmHealthChannelStatus](#page-56-0) contained in the [PhmHealthChannelIn](#page-55-0)[terface](#page-55-0), there shall exist the corresponding enumeration nested in the declaration

<span id="page-31-3"></span>**[SWS\_PHM\_01129]**{DRAFT} **Enumeration for [Health Channel](#page-7-11)** dThe enumeration containing HealthStatuses specified in [\[SWS\\_PHM\\_01118\]](#page-31-1) shall be generated

32 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*[PHM\\_09241\)](#page-16-1)*

ing [Health Statuses](#page-7-6).

[tys](#page-8-1).

as:

};

where:

{

};

<span id="page-31-0"></span>**8.2.1.2 Enumeration for [Health Status](#page-7-6)**

enum class HealthStatuses : uint32\_t {

*[\(RS\\_PHM\\_00003,](#page-14-0) [RS\\_PHM\\_00102,](#page-15-1) [RS\\_PHM\\_09257\)](#page-16-2)*

<enumeratorLiteral> = <initializer><suffix>,

c*[\(RS\\_PHM\\_00003,](#page-14-0) [RS\\_PHM\\_00102,](#page-15-1) [RS\\_PHM\\_09257\)](#page-16-2)*

**<enumeratorLiteral>** is [PhmHealthChannelStatus](#page-56-0).[shortName](#page-58-0)

**<initializer>** is the [PhmHealthChannelStatus](#page-56-0).[statusId](#page-56-2)

<enumerator-list>

defined by [\[SWS\\_PHM\\_01118\]](#page-31-1) as:

**<suffix>** shall be "U".

For example, this can generate:

Low = 0U, High = 1U, Ok = 2U,

VeryLow = 3U, VeryHigh = 4U

enum class HealthStatuses : uint32\_t

in the namespace of the corresponding [PhmHealthChannelInterface](#page-55-0) described in

[\[SWS\\_PHM\\_01113\]](#page-28-3)c*[\(RS\\_PHM\\_00003,](#page-14-0) [RS\\_PHM\\_00102,](#page-15-1) [RS\\_PHM\\_09257\)](#page-16-2)*

*Syntax:* enum class LocalSupervisionStatus : uint32\_t {...};

*Description:* Enumeration of local supervision status. Scoped Enumeration of uint32\_t.

*Syntax:* enum class GlobalSupervisionStatus : uint32\_t {...};

kDeactivated Supervision is not active.

5

33 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

kOK All local supervisions are in status kOK or k

Deactivated. kFailed At least one local supervision is in status kFailed but

none in status kExpired.

kDeactivated Supervision is not active.

kOK Supervision is active and no failure is present. kFailed A failure was detected but still within tolerance/ debouncing.

kExpired A failure was detected and qualified.

<span id="page-32-0"></span>**8.2.2 Non-generated types**

<span id="page-32-1"></span>**8.2.2.1 LocalSupervisionStatus**

*Symbol:* LocalSupervisionStatus *Scope:* namespace ara::phm

<span id="page-32-2"></span>**8.2.2.2 GlobalSupervisionStatus**

*Symbol:* GlobalSupervisionStatus *Scope:* namespace ara::phm

<span id="page-32-4"></span>**[SWS\_PHM\_01137]**{DRAFT} d

*Kind:* enumeration

*Underlying type:* uint32\_t

*Header file:* #include "ara/phm/supervised\_entity.h"

<span id="page-32-3"></span>**[SWS\_PHM\_01136]**{DRAFT} d

*Kind:* enumeration

*Underlying type:* uint32\_t

*Values:*

c*[\(RS\\_HM\\_09237\)](#page-12-1)*

This section defines the types that are non-generated.

but the number of Supervision Cycle since reaching

and the number of Supervision Cycle since reaching

kExpired has not exceeded the tolerance.

kExpired has exceeded the tolerance.

4

*Description:* Enumeration of global supervision status. Scoped Enumeration of uint32\_t.

class SupervisedEntity {...};

class HealthChannel {...};

*Template param:* typename EnumT An enum type that contains health status identifier

c*[\(RS\\_PHM\\_00003,](#page-14-0) [RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09254,](#page-12-5) [RS\\_PHM\\_00001,](#page-13-1) [RS\\_PHM\\_-](#page-13-0)*

*Template param:* typename EnumT An enum type that contains health status Identifier

c*[\(RS\\_PHM\\_00003,](#page-14-0) [RS\\_PHM\\_00102,](#page-15-1) [RS\\_PHM\\_09257,](#page-16-2) [RS\\_PHM\\_00001,](#page-13-1) [RS\\_PHM\\_-](#page-13-0)*

34 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Header file:* #include "ara/phm/supervised\_entity.h"

c*[\(RS\\_HM\\_09237\)](#page-12-1)*

*[00002\)](#page-13-0)*

*[00002\)](#page-13-0)*

<span id="page-33-4"></span><span id="page-33-0"></span>**8.2.2.3 SupervisedEntity**

*Kind:* class

<span id="page-33-1"></span>**8.2.2.4 HealthChannel**

*Kind:* class

<span id="page-33-3"></span>**[SWS\_PHM\_01122]**{DRAFT} d

*Symbol:* HealthChannel *Scope:* namespace ara::phm

*Description:* HealthChannel Class.

*Syntax:* template <typename EnumT>

*Header file:* #include "ara/phm/health\_channel.h"

<span id="page-33-2"></span>**[SWS\_PHM\_01132]**{DRAFT} d

*Symbol:* SupervisedEntity *Scope:* namespace ara::phm

*Syntax:* template <typename EnumT>

*Description:* SupervisedEntity Class.

*Header file:* #include "ara/phm/supervised\_entity.h"

kExpired At least one local supervision is in status kExpired

kStopped At least one local supervision is in status kExpired

<span id="page-34-0"></span>**8.2.2.5 RecoveryAction**

*Kind:* class

c*[\(RS\\_PHM\\_00003\)](#page-14-0)*

<span id="page-34-5"></span>**[SWS\_PHM\_01140]**{DRAFT} d

*Symbol:* RecoveryAction *Scope:* namespace ara::phm

<span id="page-34-1"></span>**8.2.2.6 HealthChannelAction**

<span id="page-34-4"></span>**[SWS\_PHM\_01139]**{DRAFT} d

*Symbol:* HealthChannelAction *Scope:* namespace ara::phm

*Syntax:* template <typename EnumT>

*Header file:* #include "ara/phm/health\_channel\_action.h" *Description:* HealthChannelAction abstract class.

class HealthChannelAction {...};

*Syntax:* enum class TypeOfSupervision : uint32\_t {...};

*Header file:* #include "ara/phm/recovery\_action.h"

*Template param:* typename EnumT An enum type that contains checkpoint identifier

AliveSupervision= 0 Supervision is of type AliveSupervision. DeadlineSupervision= 1 Supervision is of type DeadlineSupervision.

LogicalSupervision= 2 Supervision is of type LogicalSupervision.

5

35 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Kind:* class

c*[\(RS\\_PHM\\_00003\)](#page-14-0)*

<span id="page-34-6"></span><span id="page-34-2"></span>**8.2.2.7 TypeOfSupervision**

<span id="page-34-3"></span>**[SWS\_PHM\_01138]**{DRAFT} d

*Kind:* enumeration *Symbol:* TypeOfSupervision *Scope:* namespace ara::phm

*Underlying type:* uint32\_t

*Values:*

*Syntax:* class RecoveryAction {...}; *Header file:* #include "ara/phm/recovery\_action.h" *Description:* RecoveryAction abstract class.

4

The ara::phm API does not explicitly make use of C++ exceptions. The AUTOSAR implementer is free to provide an exception-free implementation or an implementation that uses Unchecked Exceptions. The implementer is however not allowed to define

ara::phm API builds upon a clean separation of exception types into Unchecked Ex-

The former ones (i.e., Unchecked Exceptions) can basically occur in *any* ara::phm API call, are not formally modeled in the Manifest, and are fully implementation specific.

The latter ones (i.e., Checked Exceptions) are not used by Health Management API.

The usage of E2E communication protection for Health Management is not standard-

[SupervisedEntity](#page-33-4) API can be used to report [Checkpoint](#page-7-4)s or to query the status

36 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Description:* Enumeration of type of supervision. Scoped Enumeration of uint32\_t.

<span id="page-35-0"></span>**8.2.2.8 Daisy Chaining Related Types (Non-generated)**

<span id="page-35-1"></span>**8.2.2.9 Error and Exception Types**

ceptions and Checked Exceptions.

<span id="page-35-2"></span>**8.2.2.10 E2E Related Data Types**

<span id="page-35-3"></span>**8.3 API Reference**

<span id="page-35-4"></span>**8.3.1 SupervisedEntity API**

<span id="page-35-6"></span>**[SWS\_PHM\_01123]**{DRAFT} d

<span id="page-35-5"></span>**8.3.1.1 SupervisedEntity::SupervisedEntity**

of a [SupervisedEntity](#page-33-4).

[Daisy chaining](#page-7-10) is not supported in this AUTOSAR release.

c*[\(RS\\_PHM\\_00003\)](#page-14-0)*

Checked Exceptions.

ized.

*Kind:* function

obtained by the constructor.

*Kind:* function

<span id="page-36-2"></span>**[SWS\_PHM\_01212]**{DRAFT} d

<span id="page-36-3"></span>**[SWS\_PHM\_01214]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-36-1"></span>**[SWS\_PHM\_01127]**{DRAFT} d

*[00002\)](#page-13-0)*

*[00002\)](#page-13-0)*

*[00002\)](#page-13-0)*

*Scope:* class ara::phm::SupervisedEntity

&instance);

*Symbol:* SupervisedEntity(const SupervisedEntity &se)

*Syntax:* SupervisedEntity (const SupervisedEntity &se)=delete;

*Syntax:* SupervisedEntity (SupervisedEntity &&se) noexcept;

*Parameters (in):* se The SupervisedEntity object to be moved.

c*[\(RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09254,](#page-12-5) [RS\\_PHM\\_09240,](#page-16-3) [RS\\_PHM\\_00001,](#page-13-1) [RS\\_PHM\\_-](#page-13-0)*

37 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Description:* The copy constructor for SupervisedEntity shall not be used.

*Scope:* class ara::phm::SupervisedEntity

*Header file:* #include "ara/phm/supervised\_entity.h"

*Symbol:* SupervisedEntity(SupervisedEntity &&se)

*Header file:* #include "ara/phm/supervised\_entity.h" *Description:* Move constructor for SupervisedEntity.

<span id="page-36-4"></span><span id="page-36-0"></span>**8.3.1.2 SupervisedEntity::ReportCheckpoint**

*Scope:* class ara::phm::SupervisedEntity

*Header file:* #include "ara/phm/supervised\_entity.h" *Description:* Creation of a SupervisedEntity.

*Symbol:* SupervisedEntity(const ara::core::InstanceSpecifier &instance)

*Syntax:* explicit SupervisedEntity (const ara::core::InstanceSpecifier

*Parameters (in):* instance instance specifier of the supervised entity.

c*[\(RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09254,](#page-12-5) [RS\\_PHM\\_09240,](#page-16-3) [RS\\_PHM\\_00001,](#page-13-1) [RS\\_PHM\\_-](#page-13-0)*

Note that additionally process Identification information is necessary. This has to be

c*[\(RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09254,](#page-12-5) [RS\\_PHM\\_09240,](#page-16-3) [RS\\_PHM\\_00001,](#page-13-1) [RS\\_PHM\\_-](#page-13-0)*

implementation specific error code.

*Kind:* function

*[HM\\_09254\)](#page-12-5)*

*[RS\\_HM\\_09254\)](#page-12-5)*

[visedEntity](#page-33-4).

<span id="page-37-1"></span>**[SWS\_PHM\_01134]**{DRAFT} d

*Symbol:* GetLocalSupervisionStatus() *Scope:* class ara::phm::SupervisedEntity

const;

*Kind:* function

*Symbol:* ReportCheckpoint(EnumT checkpointId) *Scope:* class ara::phm::SupervisedEntity

*Header file:* #include "ara/phm/supervised\_entity.h" *Description:* Reports an occurrence of a Checkpoint.

*Syntax:* ara::core::Result<void> ReportCheckpoint (EnumT checkpointId);

c*[\(RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09254,](#page-12-5) [RS\\_PHM\\_00001,](#page-13-1) [RS\\_PHM\\_00002\)](#page-13-0)*

[visedEntityInterface](#page-56-3).[checkpoint](#page-57-5).c*[\(RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09254\)](#page-12-5)*

*Return value:* ara::core::Result< void > A Result, being either empty or containing an

<span id="page-37-2"></span>**[SWS\_PHM\_01227]**{DRAFT} **Consistency of Checkpoint Identifier** dThe value of checkpointId shall match the declared [checkpointId](#page-55-2) of the respective [PhmSuper-](#page-56-3)

<span id="page-37-3"></span>**[SWS\_PHM\_01228]**{DRAFT} **Reporting of undefined Checkpoint Identifier** dIf a [checkpointId](#page-55-2) is reported to [Platform Health Management](#page-8-0) which is not configured in the context of the reporting [PhmSupervisedEntityInterface](#page-56-3), PHM shall ignore the checkpoint for evaluation of supervisions.c*[\(RS\\_PHM\\_00101,](#page-15-0) [RS\\_-](#page-12-5)*

<span id="page-37-4"></span>**[SWS\_PHM\_01229]**{DRAFT} **Restricted access on reporting of Checkpoints** dThe execution of [ReportCheckpoint](#page-36-4) shall be prevented (i.e, shall not be considered for evaluation of Alive/Deadline/Logical Supervision) unless the calling Adaptive Application is associated with the reported [Checkpoint](#page-7-4) instance by modelling, i.e., there exists a [SupervisionCheckpoint](#page-59-1) with [SupervisionCheckpoint](#page-59-1).[process](#page-59-2) referencing the requesting reporting application process and [SupervisionCheck](#page-59-1)[point](#page-59-1).[phmCheckpoint](#page-59-3) referencing the reported [Checkpoint](#page-7-4).c*[\(RS\\_PHM\\_00101,](#page-15-0)*

<span id="page-37-5"></span>This method returns the current [Local Supervision Status](#page-8-3) of this [Super-](#page-33-4)

*Syntax:* ara::core::Result<LocalSupervisionStatus> GetLocalSupervisionStatus ()

5

38 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Parameters (in):* checkpointId checkpoint identifier.

<span id="page-37-0"></span>**8.3.1.3 SupervisedEntity::GetLocalSupervisionStatus**

the local supervision status.

the global supervision status.

4

<span id="page-38-2"></span>**[SWS\_PHM\_01160]**{DRAFT} **Restricted access on GetLocalSupervisionsStatus** dThe execution of [GetLocalSupervisionStatus](#page-37-5) for a particular [Supervised](#page-8-1) [Entity](#page-8-1) instance shall be prevented (i.e. shall not return the [Local Supervi](#page-8-3)[sion Status](#page-8-3)) unless the calling Adaptive Application is associated with the [Su](#page-8-1)[pervised Entity](#page-8-1) instance by modelling. i.e, there exists a [LocalSupervi](#page-54-1)[sion](#page-54-1) with [AliveSupervision](#page-52-1)/[DeadlineSupervision](#page-52-2)/[LogicalSupervision](#page-55-3) referencing [SupervisionCheckpoint](#page-59-1) wherein [SupervisionCheckpoint](#page-59-1).[pro](#page-59-2)[cess](#page-59-2) references the requesting application process and [SupervisionCheckpoint](#page-59-1)[.](#page-59-3) [phmCheckpoint](#page-59-3) refers the [PhmCheckpoint](#page-55-1) of the requested [Supervised Entity](#page-8-1)

<span id="page-38-4"></span>This method returns the current [Global Supervision Status](#page-7-7) corresponding to

*Syntax:* ara::core::Result<GlobalSupervisionStatus> GetGlobalSupervisionStatus

<span id="page-38-3"></span>**[SWS\_PHM\_01161]**{DRAFT} **Restricted access on GetGlobalSupervisionStatus** dThe execution of [GetGlobalSupervisionStatus](#page-38-4) shall be prevented (i.e. shall not return the GlobalSuperVisionStatus) unless the calling Adaptive Application is associated with the [GlobalSupervision](#page-53-0) by modelling. i.e, there exists a [GlobalSuper](#page-53-0)[vision](#page-53-0) with [GlobalSupervision](#page-53-0).[localSupervision](#page-53-2) that contains [AliveSu](#page-52-1)[pervision](#page-52-1)/[DeadlineSupervision](#page-52-2)/[LogicalSupervision](#page-55-3) referencing [Super](#page-59-1)[visionCheckpoint](#page-59-1) wherein [SupervisionCheckpoint](#page-59-1).[process](#page-59-2) references the requesting application process and [SupervisionCheckpoint](#page-59-1).[phmCheckpoint](#page-59-3)

39 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Description:* Returns the status of global supervision that the supervised entity belongs to.

c*[\(RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09237,](#page-12-1) [RS\\_PHM\\_00001,](#page-13-1) [RS\\_PHM\\_00002\)](#page-13-0)*

*Description:* Returns the local supervision status that the supervised entity belongs to.

c*[\(RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09237,](#page-12-1) [RS\\_PHM\\_00001,](#page-13-1) [RS\\_PHM\\_00002\)](#page-13-0)*

<span id="page-38-0"></span>**8.3.1.4 SupervisedEntity::GetGlobalSupervisionStatus**

*Return value:* ara::core::Result< LocalSupervision Status >

instance.c*[\(RS\\_HM\\_09237\)](#page-12-1)*

this [SupervisedEntity](#page-33-4).

*Kind:* function

<span id="page-38-1"></span>**[SWS\_PHM\_01135]**{DRAFT} d

*Symbol:* GetGlobalSupervisionStatus() *Scope:* class ara::phm::SupervisedEntity

() const; *Return value:* ara::core::Result< GlobalSupervision Status >

*Header file:* #include "ara/phm/supervised\_entity.h"

*Header file:* #include "ara/phm/supervised\_entity.h"

refers the [PhmCheckpoint](#page-55-1) of the requested [Supervised Entity](#page-8-1) instance.c*[\(RS\\_-](#page-12-1)*

c*[\(RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09254,](#page-12-5) [RS\\_PHM\\_09240,](#page-16-3) [RS\\_PHM\\_00001,](#page-13-1) [RS\\_PHM\\_-](#page-13-0)*

*Syntax:* SupervisedEntity& operator= (const SupervisedEntity &se)=delete;

*Syntax:* SupervisedEntity& operator= (SupervisedEntity &&se) noexcept; *Parameters (in):* se The SupervisedEntity object to be moved. *Return value:* SupervisedEntity & The moved SupervisedEntity object.

c*[\(RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09254,](#page-12-5) [RS\\_PHM\\_09240,](#page-16-3) [RS\\_PHM\\_00001,](#page-13-1) [RS\\_PHM\\_-](#page-13-0)*

5

40 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Description:* The copy assignment operator for SupervisedEntity shall not be used.

*[HM\\_09237\)](#page-12-1)*

*[00002\)](#page-13-0)*

*[00002\)](#page-13-0)*

<span id="page-39-0"></span>**8.3.1.5 SupervisedEntity::~SupervisedEntity**

<span id="page-39-2"></span>**[SWS\_PHM\_01211]**{DRAFT} d

*Symbol:* ~SupervisedEntity()

*Scope:* class ara::phm::SupervisedEntity *Syntax:* ~SupervisedEntity () noexcept;

<span id="page-39-1"></span>**8.3.1.6 SupervisedEntity::Operator=**

*Symbol:* operator=(const SupervisedEntity &se) *Scope:* class ara::phm::SupervisedEntity

*Header file:* #include "ara/phm/supervised\_entity.h"

*Symbol:* operator=(SupervisedEntity &&se) *Scope:* class ara::phm::SupervisedEntity

<span id="page-39-3"></span>**[SWS\_PHM\_01213]**{DRAFT} d

<span id="page-39-4"></span>**[SWS\_PHM\_01215]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Header file:* #include "ara/phm/supervised\_entity.h" *Description:* Destructor of a SupervisedEntity.

*Kind:* function

*Exception Safety:* noexcept

4

c*[\(RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09254,](#page-12-5) [RS\\_PHM\\_09240,](#page-16-3) [RS\\_PHM\\_00001,](#page-13-1) [RS\\_PHM\\_-](#page-13-0)*

*Syntax:* explicit HealthChannel (const ara::core::InstanceSpecifier &instance);

Note that additionally process Identification information is necessary. This has to be

*Parameters (in):* instance instance specifier of the health channel

c*[\(RS\\_PHM\\_00102,](#page-15-1) [RS\\_PHM\\_09257,](#page-16-2) [RS\\_PHM\\_00001,](#page-13-1) [RS\\_PHM\\_00002\)](#page-13-0)*

*Syntax:* HealthChannel (const HealthChannel &channel)=delete;

c*[\(RS\\_PHM\\_00102,](#page-15-1) [RS\\_PHM\\_09257,](#page-16-2) [RS\\_PHM\\_00001,](#page-13-1) [RS\\_PHM\\_00002\)](#page-13-0)*

5

41 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Description:* The copy constructor for HealthChannel shall not be used.

*Header file:* #include "ara/phm/supervised\_entity.h"

<span id="page-40-1"></span>**8.3.2.1 HealthChannel::HealthChannel**

*Scope:* class ara::phm::HealthChannel

*Header file:* #include "ara/phm/health\_channel.h" *Description:* Creation of a HealthChannel.

*Symbol:* HealthChannel(const HealthChannel &channel)

*Scope:* class ara::phm::HealthChannel

*Header file:* #include "ara/phm/health\_channel.h"

*Symbol:* HealthChannel(HealthChannel &&channel)

*Scope:* class ara::phm::HealthChannel

*[00002\)](#page-13-0)*

<span id="page-40-0"></span>**8.3.2 HealthChannel API**

*Kind:* function

obtained by the constructor.

*Kind:* function

<span id="page-40-3"></span>**[SWS\_PHM\_01222]**{DRAFT} d

<span id="page-40-4"></span>**[SWS\_PHM\_01224]**{DRAFT} d

*Kind:* function

<span id="page-40-2"></span>**[SWS\_PHM\_00457]**{DRAFT} d

*Description:* Move assignment operator for SupervisedEntity.

*Symbol:* HealthChannel(const ara::core::InstanceSpecifier &instance)

mapping is implementation specific.

implementation specific error code.

4

*Parameters (in):* channel The HealthChannel object to be moved.

c*[\(RS\\_PHM\\_00102,](#page-15-1) [RS\\_PHM\\_09257,](#page-16-2) [RS\\_PHM\\_00001,](#page-13-1) [RS\\_PHM\\_00002\)](#page-13-0)*

*Syntax:* ara::core::Result<void> ReportHealthStatus (EnumT healthStatusId); *Parameters (in):* healthStatusId The identifier representing the Health Status. The

*Return value:* ara::core::Result< void > A Result, being either empty or containing an

<span id="page-41-2"></span>**[SWS\_PHM\_01328]**{DRAFT} **Consistency of Health Status Identifier** dThe value of healthStatusId shall match the declared [statusId](#page-56-2) of the respective [PhmHealthChannelInterface](#page-55-0).[status](#page-56-4).c*[\(RS\\_PHM\\_00102,](#page-15-1) [RS\\_PHM\\_09257\)](#page-16-2)*

<span id="page-41-3"></span>**[SWS\_PHM\_01329]**{DRAFT} **Reporting of undefined Health Status Identifier** dIf a healthStatusId is reported to [Platform Health Management](#page-8-0) and no corresponding [PhmHealthChannelStatus](#page-56-0) is configured in the context of the reporting [PhmHealthChannelInterface](#page-55-0), PHM shall ignore the reporting of healthStatus.c

<span id="page-41-4"></span>**[SWS\_PHM\_01330]**{DRAFT} **Restricted access on reporting of Health Status** dThe execution of [ReportHealthStatus](#page-41-5) shall be prevented (i.e, shall not be considered for evaluation) unless the calling Adaptive Application is associated with the reported [Health Status](#page-7-6) instance by modelling, i.e., there exists a [HealthChan](#page-53-3)[nelExternalStatus](#page-53-3) with [HealthChannelExternalStatus](#page-53-3).[process](#page-54-2) referencing the requesting reporting application process and [HealthChannelExternalSta](#page-53-3)[tus](#page-53-3).HealthChannelExternalReportedStatus referencing the reported [Health](#page-7-6)

42 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

c*[\(RS\\_PHM\\_00102,](#page-15-1) [RS\\_PHM\\_09257,](#page-16-2) [RS\\_PHM\\_00001,](#page-13-1) [RS\\_PHM\\_00002\)](#page-13-0)*

*Syntax:* HealthChannel (HealthChannel &&channel) noexcept;

*Exception Safety:* noexcept

<span id="page-41-1"></span>**[SWS\_PHM\_01128]**{DRAFT} d

*Kind:* function

*Header file:* #include "ara/phm/health\_channel.h" *Description:* Move constructor for HealthChannel.

<span id="page-41-5"></span><span id="page-41-0"></span>**8.3.2.2 HealthChannel::ReportHealthStatus**

*Symbol:* ReportHealthStatus(EnumT healthStatusId)

*Scope:* class ara::phm::HealthChannel

*Header file:* #include "ara/phm/health\_channel.h"

*Description:* Reports a Health Status.

*[\(RS\\_PHM\\_00102,](#page-15-1) [RS\\_PHM\\_09257\)](#page-16-2)*

[Status](#page-7-6) instance.c*[\(RS\\_PHM\\_00102,](#page-15-1) [RS\\_PHM\\_09257\)](#page-16-2)*

<span id="page-42-0"></span>**8.3.2.3 HealthChannel::~HealthChannel**

*Scope:* class ara::phm::HealthChannel *Syntax:* ~HealthChannel () noexcept;

*Header file:* #include "ara/phm/health\_channel.h" *Description:* Destructor of a HealthChannel.

*Symbol:* operator=(const HealthChannel &channel)

*Scope:* class ara::phm::HealthChannel

*Header file:* #include "ara/phm/health\_channel.h"

*Symbol:* operator=(HealthChannel &&channel) *Scope:* class ara::phm::HealthChannel

*Header file:* #include "ara/phm/health\_channel.h"

*Description:* Move assignment operator for HealthChannel.

c*[\(RS\\_PHM\\_00102,](#page-15-1) [RS\\_PHM\\_09257,](#page-16-2) [RS\\_PHM\\_00001,](#page-13-1) [RS\\_PHM\\_00002\)](#page-13-0)*

*Syntax:* HealthChannel& operator= (const HealthChannel &channel)=delete;

*Description:* The copy assignment operator for HealthChannel shall not be used.

c*[\(RS\\_PHM\\_00102,](#page-15-1) [RS\\_PHM\\_09257,](#page-16-2) [RS\\_PHM\\_00001,](#page-13-1) [RS\\_PHM\\_00002\)](#page-13-0)*

*Syntax:* HealthChannel& operator= (HealthChannel &&channel) noexcept; *Parameters (in):* channel The HealthChannel object to be moved. *Return value:* HealthChannel & The moved HealthChannel object.

c*[\(RS\\_PHM\\_00102,](#page-15-1) [RS\\_PHM\\_09257,](#page-16-2) [RS\\_PHM\\_00001,](#page-13-1) [RS\\_PHM\\_00002\)](#page-13-0)*

43 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-42-2"></span>**[SWS\_PHM\_01221]**{DRAFT} d

*Symbol:* ~HealthChannel()

<span id="page-42-1"></span>**8.3.2.4 HealthChannel::Operator=**

<span id="page-42-3"></span>**[SWS\_PHM\_01223]**{DRAFT} d

<span id="page-42-4"></span>**[SWS\_PHM\_01225]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Kind:* function

*Exception Safety:* noexcept

RecoveryActionInterface

<span id="page-43-0"></span>**8.3.3 RecoveryAction API**

<span id="page-43-2"></span>**[SWS\_PHM\_01141]**{DRAFT} d

*Kind:* function

c*[\(RS\\_PHM\\_00003\)](#page-14-0)*

obtained by the constructor.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-43-4"></span>**[SWS\_PHM\_01150]**{DRAFT} d

*Kind:* function

c*[\(RS\\_PHM\\_00003\)](#page-14-0)*

c*[\(RS\\_PHM\\_00003\)](#page-14-0)*

<span id="page-43-3"></span>**[SWS\_PHM\_01149]**{DRAFT} d

<span id="page-43-1"></span>**8.3.3.1 RecoveryAction::RecoveryAction**

*Scope:* class ara::phm::RecoveryAction

&instance);

*Header file:* #include "ara/phm/recovery\_action.h" *Description:* Creation of an RecoveryAction.

*Symbol:* RecoveryAction(RecoveryAction &&ra) *Scope:* class ara::phm::RecoveryAction

*Header file:* #include "ara/phm/recovery\_action.h" *Description:* Move constructor for RecoveryAction.

*Symbol:* RecoveryAction(const RecoveryAction &)

*Header file:* #include "ara/phm/recovery\_action.h"

*Scope:* class ara::phm::RecoveryAction

*Syntax:* RecoveryAction (RecoveryAction &&ra) noexcept;

*Syntax:* RecoveryAction (const RecoveryAction &)=delete;

*Description:* The copy constructor for RecoveryAction shall not be used.

*Parameters (in):* ra The RecoveryAction object to be moved.

44 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Symbol:* RecoveryAction(const ara::core::InstanceSpecifier &instance)

*Syntax:* explicit RecoveryAction (const ara::core::InstanceSpecifier

*Parameters (in):* instance instance specifier to the PPortPrototype of a Phm

Note that additionally process Identification information is necessary. This has to be

<span id="page-44-0"></span>**8.3.3.2 RecoveryAction::Operator=**

*Symbol:* operator=(RecoveryAction &&ra) *Scope:* class ara::phm::RecoveryAction

*Header file:* #include "ara/phm/recovery\_action.h"

*Symbol:* operator=(const RecoveryAction &) *Scope:* class ara::phm::RecoveryAction

*Header file:* #include "ara/phm/recovery\_action.h"

<span id="page-44-1"></span>**8.3.3.3 RecoveryAction::~RecoveryAction**

*Scope:* class ara::phm::RecoveryAction

*Header file:* #include "ara/phm/recovery\_action.h" *Description:* Destructor for RecoveryAction.

<span id="page-44-6"></span><span id="page-44-2"></span>**8.3.3.4 RecoveryAction::RecoveryHandler**

*Syntax:* virtual ~RecoveryAction () noexcept;

*Description:* Move assignment operator for RecoveryAction.

*Syntax:* RecoveryAction& operator= (RecoveryAction &&ra) &noexcept; *Parameters (in):* ra The RecoveryAction object to be moved. *Return value:* RecoveryAction & The moved RecoveryAction object.

*Syntax:* RecoveryAction& operator= (const RecoveryAction &)=delete;

45 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Description:* The copy assignment operator for RecoveryAction shall not be used.

<span id="page-44-4"></span>**[SWS\_PHM\_01151]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-44-5"></span>**[SWS\_PHM\_01152]**{DRAFT} d

<span id="page-44-3"></span>**[SWS\_PHM\_01145]**{DRAFT} d

*Symbol:* ~RecoveryAction()

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_PHM\\_00003\)](#page-14-0)*

*Kind:* function

c*[\(RS\\_PHM\\_00003\)](#page-14-0)*

c*[\(RS\\_PHM\\_00003\)](#page-14-0)*

information for error recovery.

implementation specific error code.

*Symbol:* RecoveryHandler(const ara::exec::ExecutionErrorEvent &executionError, TypeOfSupervision

*Syntax:* virtual void RecoveryHandler (const ara::exec::ExecutionErrorEvent &executionError, TypeOfSupervision supervision)=0;

*Return value:* ara::core::Result< void > A Result, being either empty or containing an

46 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-45-5"></span>executionError Information on detected error, shall give further

<span id="page-45-6"></span>supervision The type of local supervision which failed.

The handler invocation needs to be enabled before by a call of RecoveryAction::Offer.

<span id="page-45-2"></span>**[SWS\_PHM\_01142]**{DRAFT} d

supervision)

*Scope:* class ara::phm::RecoveryAction

*Header file:* #include "ara/phm/recovery\_action.h" *Description:* RecoveryHandler to be invoked by PHM.

*Kind:* function

*Return value:* None

<span id="page-45-7"></span><span id="page-45-0"></span>**8.3.3.5 RecoveryAction::Offer**

<span id="page-45-3"></span>**[SWS\_PHM\_01143]**{DRAFT} d

*Scope:* class ara::phm::RecoveryAction

*Header file:* #include "ara/phm/recovery\_action.h"

<span id="page-45-8"></span><span id="page-45-1"></span>**8.3.3.6 RecoveryAction::StopOffer**

<span id="page-45-4"></span>**[SWS\_PHM\_01144]**{DRAFT} d

*Syntax:* ara::core::Result<void> Offer ();

*Description:* Enables potential invocations of RecoveryHandler.

*Kind:* function *Symbol:* Offer()

c*[\(RS\\_PHM\\_00003\)](#page-14-0)*

c*[\(RS\\_PHM\\_00003\)](#page-14-0)*

*Parameters (in):*

the global supervision status.

HealthChannelActionInterface

*Kind:* function *Symbol:* StopOffer()

*Return value:* None

<span id="page-46-3"></span>**[SWS\_PHM\_01146]**{DRAFT} d

<span id="page-46-1"></span>**8.3.4 HealthChannelAction API**

<span id="page-46-4"></span>**[SWS\_PHM\_01231]**{DRAFT} d

*Kind:* function

*Symbol:* GetGlobalSupervisionStatus() *Scope:* class ara::phm::RecoveryAction

() const; *Return value:* ara::core::Result< GlobalSupervision Status >

<span id="page-46-2"></span>**8.3.4.1 HealthChannelAction::HealthChannelAction**

*Scope:* class ara::phm::HealthChannelAction

&instance);

*Header file:* #include "ara/phm/health\_channel\_action.h"

*Symbol:* HealthChannelAction(const ara::core::InstanceSpecifier &instance)

*Syntax:* explicit HealthChannelAction (const ara::core::InstanceSpecifier

*Parameters (in):* instance instance specifier to the PPortPrototype of a Phm

5

47 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Header file:* #include "ara/phm/recovery\_action.h"

*Kind:* function

c*[\(RS\\_PHM\\_00003\)](#page-14-0)*

*Scope:* class ara::phm::RecoveryAction *Syntax:* void StopOffer ();

*Header file:* #include "ara/phm/recovery\_action.h" *Description:* Disables invocations of RecoveryHandler.

<span id="page-46-0"></span>**8.3.3.7 RecoveryAction::GetGlobalSupervisionStatus**

*Syntax:* ara::core::Result<GlobalSupervisionStatus> GetGlobalSupervisionStatus

*Description:* Returns the status of global supervision that the supervised entity belongs to.

c*[\(RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09237,](#page-12-1) [RS\\_PHM\\_00001,](#page-13-1) [RS\\_PHM\\_00002\)](#page-13-0)*

4

Note that additionally process Identification information is necessary. This has to be

*Description:* Creation of an HealthChannelAction.

*Symbol:* HealthChannelAction(HealthChannelAction &&hca)

*Syntax:* HealthChannelAction (HealthChannelAction &&hca) noexcept;

*Syntax:* HealthChannelAction (const HealthChannelAction &)=delete;

*Syntax:* HealthChannelAction& operator= (HealthChannelAction &&hca) &noexcept; *Parameters (in):* hca The HealthChannelAction object to be moved. *Return value:* HealthChannelAction & The moved HealthChannelAction object.

5

48 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Description:* The copy constructor for HealthChannelAction shall not be used.

*Parameters (in):* hca The HealthChannelAction object to be moved.

*Scope:* class ara::phm::HealthChannelAction

*Header file:* #include "ara/phm/health\_channel\_action.h" *Description:* Move constructor for HealthChannelAction.

*Symbol:* HealthChannelAction(const HealthChannelAction &)

*Scope:* class ara::phm::HealthChannelAction

<span id="page-47-0"></span>**8.3.4.2 HealthChannelAction::Operator=**

*Symbol:* operator=(HealthChannelAction &&hca) *Scope:* class ara::phm::HealthChannelAction

<span id="page-47-3"></span>**[SWS\_PHM\_01235]**{DRAFT} d

*Kind:* function

*Header file:* #include "ara/phm/health\_channel\_action.h"

c*[\(RS\\_PHM\\_00003\)](#page-14-0)*

obtained by the constructor.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-47-2"></span>**[SWS\_PHM\_01234]**{DRAFT} d

*Kind:* function

c*[\(RS\\_PHM\\_00003\)](#page-14-0)*

c*[\(RS\\_PHM\\_00003\)](#page-14-0)*

<span id="page-47-1"></span>**[SWS\_PHM\_01233]**{DRAFT} d

4

*Syntax:* HealthChannelAction& operator= (const HealthChannelAction &)=delete;

49 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Description:* The copy assignment operator for HealthChannelAction shall not be used.

*Exception Safety:* noexcept

<span id="page-48-3"></span>**[SWS\_PHM\_01236]**{DRAFT} d

<span id="page-48-2"></span>**[SWS\_PHM\_01232]**{DRAFT} d

*Symbol:* ~HealthChannelAction()

*Scope:* class ara::phm::HealthChannelAction

*Header file:* #include "ara/phm/health\_channel\_action.h" *Description:* Destructor for HealthChannelAction.

<span id="page-48-5"></span><span id="page-48-1"></span>**8.3.4.4 HealthChannelAction::RecoveryHandler**

*Kind:* function

*Exception Safety:* noexcept

<span id="page-48-4"></span>**[SWS\_PHM\_01237]**{DRAFT} d

c*[\(RS\\_PHM\\_00003\)](#page-14-0)*

*Kind:* function

c*[\(RS\\_PHM\\_00003\)](#page-14-0)*

c*[\(RS\\_PHM\\_00003\)](#page-14-0)*

*Header file:* #include "ara/phm/health\_channel\_action.h"

*Symbol:* operator=(const HealthChannelAction &) *Scope:* class ara::phm::HealthChannelAction

*Header file:* #include "ara/phm/health\_channel\_action.h"

<span id="page-48-0"></span>**8.3.4.3 HealthChannelAction::~HealthChannelAction**

*Syntax:* virtual ~HealthChannelAction () noexcept;

*Description:* Move assignment operator for HealthChannelAction.

mapping is implementation specific.

implementation specific error code.

*Kind:* function

*Return value:* None

c*[\(RS\\_PHM\\_00003\)](#page-14-0)*

*Symbol:* RecoveryHandler(EnumT healthStatusId) *Scope:* class ara::phm::HealthChannelAction

*Header file:* #include "ara/phm/health\_channel\_action.h" *Description:* RecoveryHandler to be invoked by PHM.

<span id="page-49-0"></span>**8.3.4.5 HealthChannelAction::Offer**

*Scope:* class ara::phm::HealthChannelAction *Syntax:* ara::core::Result<void> Offer ();

<span id="page-49-1"></span>**8.3.4.6 HealthChannelAction::StopOffer**

*Scope:* class ara::phm::HealthChannelAction

*Header file:* #include "ara/phm/health\_channel\_action.h"

*Syntax:* void StopOffer ();

<span id="page-49-3"></span>**[SWS\_PHM\_01239]**{DRAFT} d

*Kind:* function *Symbol:* StopOffer()

*Return value:* None

*Header file:* #include "ara/phm/health\_channel\_action.h" *Description:* Enables potential invocations of RecoveryHandler.

<span id="page-49-2"></span>**[SWS\_PHM\_01238]**{DRAFT} d

*Kind:* function *Symbol:* Offer()

c*[\(RS\\_PHM\\_00003\)](#page-14-0)*

*Syntax:* virtual void RecoveryHandler (EnumT healthStatusId)=0;

*Parameters (in):* healthStatusId The identifier representing the Health Status. The

*Return value:* ara::core::Result< void > A Result, being either empty or containing an

5

50 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-49-4"></span>The handler invocation needs to be enabled before by a call of HealthChannelAction::Offer.

4

51 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Description:* Disables invocations of RecoveryHandler.

<span id="page-50-0"></span>**8.3.5 Forward supervision state (daisy-chain)**

This feature is not supported by this AUTOSAR release.

c*[\(RS\\_PHM\\_00003\)](#page-14-0)*

[Platform Health Management](#page-8-0) does not specify any [AUTOSAR Adaptive](#page-7-3)

52 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-51-0"></span>**9 Service Interfaces**

[Platform](#page-7-3) Service Interface.

compares the amount of received Alive Indications for the SupervisionCheckpoint against the expectedAlive

SupervisionCheckpoint within the aliveReferenceCycle.

Checkpoint that are acceptable to be additional to the expectedAliveIndications within the aliveReferenceCycle.

Checkpoint that are acceptable to be missing to the expectedAliveIndications within the aliveReferenceCycle.

<span id="page-52-0"></span>**A Mentioned Manifest Elements**

*Note* Defines an AliveSupervision for one checkpoint. **Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

Chapter is generated.

aliveReference Cycle

expectedAlive Indications

checkpoint Transition

*Class* **AliveSupervision**

*Class* **DeadlineSupervision**

*Note* Defines an DeadlineSupervision for one transition.

*Attribute Type Mult. Kind Note*

**Tags:**atp.Status=draft

directly in the scope of describing specific meta-model semantics.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *PhmSupervision*, *[Referrable](#page-58-1)*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement

checkpoint [SupervisionCheckpoint](#page-59-1) 1 ref Reference to a checkpoint in the context of Alive

maxMargin PositiveInteger 1 attr Defines the amount of Alive Indications of the Supervision

minMargin PositiveInteger 1 attr Defines the amount of Alive Indications of the Supervision

<span id="page-52-2"></span>**Table A.1: AliveSupervision**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement

maxDeadline TimeValue 1 attr Defines the longest time span before which the deadline

5

53 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

CheckpointTransition 1 ref Reference to the transition in the context of a Deadline Supervision.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

is considered to be met for transition.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *PhmSupervision*, *[Referrable](#page-58-1)*

<span id="page-52-1"></span>TimeValue 1 attr Time period at which the Alive Supervision mechanism

Indications.

Supervision.

PositiveInteger 1 attr Defines the amount of expected Alive Indications of the

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

considered to be met for transition.

supervision status of this GlobalSupervision before it is

derive the status of this GlobalSupervision.

**Tags:**atp.Status=draft

4

minDeadline TimeValue 1 attr Defines the shortest time span after which the deadline is

<span id="page-53-0"></span>**Table A.2: DeadlineSupervision**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement *Note* This element defines a collection of LocalSupervisions in order to provide a aggregated supervision state.

PositiveInteger 0..1 attr Defines the acceptable amount of cycles with EXPIRED

<span id="page-53-2"></span>[LocalSupervision](#page-54-1) \* ref Reference to the LocalSupervisions which are used to

TimeValue 1 attr Defines at which cycle the GlobalSupervision shall be executed.

<span id="page-53-1"></span>**Table A.3: GlobalSupervision**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement

[RecoveryNotification](#page-57-2) 0..1 aggr Defines the RecoveryNotification.

<span id="page-53-3"></span>**Table A.4: HealthChannel**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement

5

54 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Note* This element defines a health channel representing the status of an external health channel.

*Base ARObject*, *[HealthChannel](#page-53-1)*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-58-1)*

considered STOPPED. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

*Class* **DeadlineSupervision**

*Class* **GlobalSupervision**

*Class HealthChannel* (abstract)

*Note* This element defines the source of a health channel.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-58-1) Subclasses* [HealthChannelExternalStatus,](#page-53-3) HealthChannelSupervision *Attribute Type Mult. Kind Note*

**Tags:**atp.Status=draft

*Class* **HealthChannelExternalStatus**

**Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

expired Supervision Cycles Tolerance

local Supervision

supervision Cycle

recovery Notification **Tags:**atp.Status=draft

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-58-1) Attribute Type Mult. Kind Note*

**InstanceRef implemented by:**PhmHealthChannelIn

case) either a complete replacement or a prefix.

supervision status of this LocalSupervision before it is

\* aggr This is a list of statuses which shall trigger the Recovery Notification of this HealthChannelExternalStatus.

4

<span id="page-54-2"></span>process Process 0..1 ref Defines the Process this Health Channel shall be

<span id="page-54-3"></span>**Table A.5: HealthChannelExternalStatus**

*Note* Defines a symbol to be used as (depending on the concrete case) either a complete replacement or a

*Subclasses* BswSchedulerNamePrefix, ExecutableEntityActivationReason, SectionNamePrefix, [SymbolProps,](#page-60-1)

<span id="page-54-0"></span>symbol CIdentifier 0..1 attr The symbol to be used as (depending on the concrete

<span id="page-54-1"></span>**Table A.6: ImplementationProps**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement *Note* This element defines a LocalSupervision in the context of platform health management contribution.

> [AliveSupervision](#page-52-1) \* aggr Collection of AliveSupervisions in the context of this Local Supervision.

[DeadlineSupervision](#page-52-2) \* aggr Collection of DeadlineSupervisions in the context of this LocalSupervision. **Tags:**atp.Status=draft

PositiveInteger 0..1 attr Defines the acceptable amount of cycles with FAILED

[LogicalSupervision](#page-55-3) \* aggr Collection of LogicalSupervisions in the context of this

5

55 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

**Tags:**atp.Status=draft

considered EXPIRED. **Tags:**atp.Status=draft

LocalSupervision. **Tags:**atp.Status=draft

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *PhmSupervision*, *[Referrable](#page-58-1)*

0..1 iref Refers to the HealthChannel.

monitored.

**Tags:**atp.Status=draft

ExecutableInstanceRef

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

*Class* **HealthChannelExternalStatus**

ReportedStatus

*Class ImplementationProps* (abstract)

SymbolicNameProps

**Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Referrable](#page-58-1)*

*Class* **LocalSupervision**

alive Supervision

deadline Supervision

failed Supervision Cycles Tolerance

logical Supervision

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

prefix when generating code artifacts.

*Attribute Type Mult. Kind Note*

healthChannel [PhmHealthChannel](#page-55-0) [Interface](#page-55-0)

notifiedStatus HealthChannelExternal

4

transition CheckpointTransition \* aggr Collection of CheckpointTransitions in the context of this

<span id="page-55-3"></span>**Table A.7: LocalSupervision**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement

finalCheckpoint [SupervisionCheckpoint](#page-59-1) \* ref Reference to the final Checkpoint(s) for this Logical

initialCheckpoint [SupervisionCheckpoint](#page-59-1) \* ref Reference to the initial Checkpoint(s) for this Logical

transition CheckpointTransition \* ref Reference to the transitions for this LogicalSupervision.

<span id="page-55-1"></span>**Table A.8: LogicalSupervision**

*Note* This meta-class provides the ability to implement a checkpoint for interaction with the Platform Health

<span id="page-55-2"></span>checkpointId PositiveInteger 1 attr Defines the numeric value which is used to indicate the

<span id="page-55-0"></span>**Table A.9: PhmCheckpoint**

5

56 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Note* Defines a LogicalSupervision graph consisting of transitions, initial- and final checkpoints.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *PhmSupervision*, *[Referrable](#page-58-1)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Base ARObject*, *AtpFeature*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-58-1)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

Management Supervised Entity.

*Attribute Type Mult. Kind Note*

**Tags:**atp.Status=draft

*Class* **PhmHealthChannelInterface**

LocalSupervision. **Tags:**atp.Status=draft

Supervision. **Tags:**

Supervision. **Tags:**

**Tags:**

atp.Status=draft xml.sequenceOffset=10

atp.Status=draft xml.sequenceOffset=30

reporting of this Checkpoint to the Phm.

**Tags:**atp.Status=draft

atp.Status=draft xml.sequenceOffset=20

*Class* **LocalSupervision**

*Class* **LogicalSupervision**

*Class* **PhmCheckpoint**

**Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

\* aggr Defines the possible set of status information available to

indication of this status the Phm.

status changes to this state.

**Tags:**atp.Status=draft

channel status changes to this state.

cause the Phm to trigger the Health Channel recovery

False: Indicates healthy state. Phm not to trigger the Health Channel recovery notification when the Health

True: Indicates unhealthy state. Phm to trigger the Health Channel recovery notification when the Health channel

**Tags:**atp.Status=draft

<span id="page-56-1"></span>Boolean 0..1 attr Defines whether this PhmHealthChannelStatus shall

notification.

4

*Note* This meta-class provides the ability to implement a PortInterface for interaction with the Platform Health

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

<span id="page-56-0"></span>**Table A.10: PhmHealthChannelInterface**

<span id="page-56-2"></span>statusId PositiveInteger 0..1 attr Defines the numeric value which is used to indicate the

<span id="page-56-3"></span>**Table A.11: PhmHealthChannelStatus**

*Note* This meta-class provides the ability to implement a PortInterface for interaction with the Platform Health

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

5

57 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PlatformHealthManagementInterface*, *Port*

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PlatformHealthManagementInterface*, *Port*

the health channel. **Tags:**atp.Status=draft

atp.recommendedPackage=PlatformHealthManagementInterfaces

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* The PhmHealthChannelStatus specifies one possible status of the health channel.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=PlatformHealthManagementInterfaces

*Base ARObject*, *AtpFeature*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-58-1)*

*Class* **PhmHealthChannelInterface**

atp.Status=draft

*Interface*, *[Referrable](#page-58-1)*

**Tags:**atp.Status=draft

*Class* **PhmSupervisedEntityInterface**

atp.Status=draft

*Interface*, *[Referrable](#page-58-1)*

**Tags:**

Management Supervised Entity.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

**Tags:**

<span id="page-56-4"></span>status [PhmHealthChannel](#page-56-0) [Status](#page-56-0)

*Class* **PhmHealthChannelStatus**

triggers Recovery Notification Management Health Channel.

*Attribute Type Mult. Kind Note*

Management and Platform Health Management reports to State Management if the Process terminates unexpectedly or violates its supervision. It shall give further error information for error recovery.

sends a notification to State Management again before

acknowledgment by State Management after sending the

triggering a watchdog reaction.

Platform Health Management waits for an

**Tags:**atp.Status=draft

<span id="page-57-0"></span>**Tags:**atp.Status=draft

4

<span id="page-57-5"></span>checkpoint [PhmCheckpoint](#page-55-1) \* aggr Defines the set of checkpoints which can be reported on

<span id="page-57-1"></span>**Table A.12: PhmSupervisedEntityInterface**

*Note* This meta-class has the ability to describe the value of a execution error along with a documentation of its

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

executionError PositiveInteger 0..1 attr This attribute defines the numeric value which Execution

<span id="page-57-2"></span>**Table A.13: ProcessExecutionError**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement *Note* This meta-class represents a PHM action that can trigger a recovery operation inside a piece of State

PositiveInteger 0..1 attr Number of times Platform Health management tries

TimeValue 0..1 attr The maximum acceptable amount of time (in seconds),

**Table A.14: RecoveryNotification**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement 5

58 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

notification.

this supervised entity. **Tags:**atp.Status=draft

*Class* **PhmSupervisedEntityInterface**

*Class* **ProcessExecutionError**

*Class* **RecoveryNotification**

<span id="page-57-4"></span>recovery Notification Retry

<span id="page-57-3"></span>recovery Notification Timeout

Management software. **Tags:**atp.Status=draft

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-58-1) Attribute Type Mult. Kind Note*

*Class* **RecoveryNotificationToPPortPrototypeMapping**

semantics. **Tags:**

atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

atp.recommendedPackage=ProcessExecutionErrors

*Element*, *[Referrable](#page-58-1)*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

Management instance that the revovery notification shall

4

*Note* This meta-class represents the ability to associate a RecoveryNotification to a PPortPrototype while also being able to identify the respective Process in which the actual recovery executes.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

process Process 0..1 ref Reference to the process which represents the State

recoveryAction PPortPrototype 0..1 iref This reference identifies the PortPrototype to be

be applied to.

[RecoveryNotification](#page-57-2) 0..1 ref This reference identifies the applicable Recovery

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, DiagnosticDebounceAlgorithmProps, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, Event Handler, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *[ImplementationProps](#page-54-3)*, LinSlaveConfigIdent, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, PduActivationRoutingGroup, PncMapping Ident, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, SomeipRequired

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

**Table A.16: Referrable**

59 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-58-1"></span>**Table A.15: RecoveryNotificationToPPortPrototypeMapping**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-58-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

EventGroup, TimeSyncServerConfiguration, TpConnectionIdent

*Attribute Type Mult. Kind Note*

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

ExecutableInstanceRef

Notification to be mapped. **Tags:**atp.Status=draft

addressed as part of a PHM recovery.

**InstanceRef implemented by:**PPortPrototypeIn

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

atp.recommendedPackage=RecoveryNotificationMappings

*Element*, *[Referrable](#page-58-1)*, *UploadablePackageElement*

*Class* **RecoveryNotificationToPPortPrototypeMapping**

*Attribute Type Mult. Kind Note*

**Tags:**

*Class Referrable* (abstract)

*Base ARObject*

recovery Notification

shortName Fragment

atp.Status=draft

variables that shall be added to the respective Process's

command-line arguments applicable to the enclosing

scheduling policy for the initial thread of the application.

launching and terminating the process depending on the

reporting of this SupervisionCheckpoint to the Phm.

**InstanceRef implemented by:**PhmCheckpointIn

context of a PortInterface. **Tags:**atp.Status=draft

ExecutableInstanceRef

**Tags:**atp.Status=draft

monitored.

TagWithOptionalValue \* aggr This aggregation represents the collection of environment

error

ProcessArgument \* aggr This aggregation represents the collection of

String 0..1 attr This attribute represents the ability to define the

Integer 0..1 attr This is the scheduling priority requested by the

timeout EnterExitTimeout 0..1 aggr This aggregation can be used to specify the timeouts for

<span id="page-59-1"></span>**Table A.17: StartupConfig**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement *Note* This element contains an instance reference to a RPortPrototype representing a checkpoint for Platform

checkpointId PositiveInteger 0..1 attr Defines the numeric value which is used to identify the

<span id="page-59-3"></span>phmCheckpoint [PhmCheckpoint](#page-55-1) 0..1 iref Instance reference to the PhmCheckpoint defined in the

**Table A.18: SupervisionCheckpoint**

60 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-59-2"></span>process Process 0..1 ref Reference to the Process this checkoint shall be

executionError [ProcessExecutionError](#page-57-1) 0..1 ref this reference is used to identify the applicable execution

environment prior to launch. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

StartupConfig. **Tags:**atp.Status=draft

application itself.

StartupConfig. **Tags:**atp.Status=draft

Process.

0..1 attr This attribute defines the termination behavior of the

*Class* **StartupConfig**

environment Variable

process Argument

scheduling Policy

scheduling Priority

termination Behavior

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-58-1) Attribute Type Mult. Kind Note*

<span id="page-59-0"></span>**Tags:**atp.Status=draft

TerminationBehavior

Health Management. **Tags:**atp.Status=draft

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-58-1) Attribute Type Mult. Kind Note*

Enum

*Class* **SupervisionCheckpoint**

*Note* This meta-class represents a reusable startup configuration for processes..

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of

atp.Splitkey=port.shortName, port.variationPoint.short

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

0..1 aggr This adds a documentation to the SwComponentType. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:**vh.latestBindingTime=preCompileTime

atp.Splitkey=swComponentDocumentation, sw ComponentDocumentation.variationPoint.shortLabel

<span id="page-60-0"></span>*Class SwComponentType* (abstract)

SwComponent Documentation

swComponent Documentation

*Class* **SymbolProps**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base ARObject*, *[ImplementationProps](#page-54-3)*, *[Referrable](#page-58-1) Attribute Type Mult. Kind Note* – – – – –

*Note* This meta-class represents the ability to contribute a part of a namespace.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-58-1)*

*Subclasses* AdaptiveApplicationSwComponentType, *AtomicSwComponentType*, CompositionSwComponentType,

port PortPrototype \* aggr The PortPrototypes through which this SwComponent

portGroup PortGroup \* aggr A port group being part of this component.

Type can communicate.

**Stereotypes:** atpVariation

xml.sequenceOffset=-10

PortPrototypes.

**Tags:**

Label

**Tags:**

<span id="page-60-1"></span>**Table A.19: SwComponentType**

**Table A.20: SymbolProps**

61 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Note* Base class for AUTOSAR software components.

ParameterSwComponentType *Attribute Type Mult. Kind Note*

<span id="page-61-0"></span>**B Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document to describe Inter-Functional Cluster (IFC) interfaces. In addition, the standardized public interfaces which are accessible by user space applications (see chapters [8](#page-27-0) and [9\)](#page-51-0) can also be

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

<span id="page-61-6"></span>**[SWS\_PHM\_01116]**{DRAFT} **Definition of an identifier for a [Supervised Enti](#page-8-1)[tys](#page-8-1)** dThis requirement has been removed.c*[\(RS\\_PHM\\_00003,](#page-14-0) [RS\\_PHM\\_09240,](#page-16-3) [RS\\_-](#page-16-1)*

<span id="page-61-9"></span>**[SWS\_PHM\_01133]**{DRAFT} **Definition of an identifier for a Supervised Entity Prototype** dThis requirement has been removed.c*[\(RS\\_PHM\\_00003,](#page-14-0) [RS\\_PHM\\_09240,](#page-16-3)*

<span id="page-61-7"></span>**[SWS\_PHM\_01120]**{DRAFT} **Definition of an identifier for a [Health Channel](#page-7-11)** dThis requirement has been removed.c*[\(RS\\_PHM\\_00003,](#page-14-0) [RS\\_PHM\\_09240,](#page-16-3) [RS\\_-](#page-16-1)*

<span id="page-61-8"></span>**[SWS\_PHM\_01121]**{DRAFT} **Definition of an identifier for a Health Channel Prototype** dThis requirement has been removed.c*[\(RS\\_PHM\\_00003,](#page-14-0) [RS\\_PHM\\_09240,](#page-16-3)*

<span id="page-61-3"></span>**[SWS\_PHM\_00321]**{DRAFT} **Underlying data types** dThis requirement has been re-

<span id="page-61-5"></span>**[SWS\_PHM\_01131]**{DRAFT} **Identifier Class Template** dThis requirement has been removed.c*[\(RS\\_PHM\\_00101,](#page-15-0) [RS\\_PHM\\_00102,](#page-15-1) [RS\\_HM\\_09254,](#page-12-5) [RS\\_PHM\\_09257\)](#page-16-2)*

<span id="page-61-4"></span>**[SWS\_PHM\_01010]**{DRAFT} **PHM Class** dThis requirement has been removed.c

62 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

moved.c*[\(RS\\_PHM\\_00101,](#page-15-0) [RS\\_PHM\\_00102,](#page-15-1) [RS\\_HM\\_09254,](#page-12-5) [RS\\_PHM\\_09257\)](#page-16-2)*

*[\(RS\\_PHM\\_00101,](#page-15-0) [RS\\_PHM\\_00102,](#page-15-1) [RS\\_HM\\_09254,](#page-12-5) [RS\\_PHM\\_09257\)](#page-16-2)*

provider. Additional interfaces, parameters and return values can be added.

<span id="page-61-1"></span>**B.1 Overview**

*[PHM\\_09241\)](#page-16-1)*

*[PHM\\_09241\)](#page-16-1)*

*[RS\\_PHM\\_09241\)](#page-16-1)*

*[RS\\_PHM\\_09241\)](#page-16-1)*

might depend e.g. on the used Operating System.

used for interaction between Functional Clusters.

<span id="page-61-2"></span>**C Removed requirements**

<span id="page-62-1"></span>**[SWS\_PHM\_00458]**{DRAFT} **Creation of PHM service interface** dThis requirement has been removed.c*[\(RS\\_PHM\\_00101,](#page-15-0) [RS\\_PHM\\_00102,](#page-15-1) [RS\\_HM\\_09254,](#page-12-5) [RS\\_PHM\\_-](#page-16-2)*

<span id="page-62-2"></span>**[SWS\_PHM\_01124]**{DRAFT} **Copy constructor for the use by SupervisedEntity and by HealthChannel** dThis requirement has been removed.c*[\(RS\\_PHM\\_00101,](#page-15-0)*

<span id="page-62-3"></span>**[SWS\_PHM\_01125]**{DRAFT} **The Platform Health Management shall provide a protected method ReportCheckpoint, provided by PHM** dThis requirement has

<span id="page-62-4"></span>**[SWS\_PHM\_01126]**{DRAFT} **The Platform Health Management shall provide a protected method ReportHealthStatus, provided by PHM** dThis requirement has

<span id="page-62-6"></span>**[SWS\_PHM\_01101]**{DRAFT} **Folder structure for header files** dThis requirement

<span id="page-62-7"></span>**[SWS\_PHM\_01018]**{DRAFT} **Header file namespace** dThis requirement has been

<span id="page-62-5"></span>**[SWS\_PHM\_01013]**{DRAFT} **Header file existence** dThis requirement has been re-

<span id="page-62-8"></span>**[SWS\_PHM\_NA]**{DRAFT} dThese requirements are not applicable as they are not

63 of 63 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

within the scope of this release.c*[\(RS\\_PHM\\_00108,](#page-15-2) [RS\\_PHM\\_00109\)](#page-15-3)*

*[RS\\_PHM\\_00102,](#page-15-1) [RS\\_HM\\_09254,](#page-12-5) [RS\\_PHM\\_09257\)](#page-16-2)*

been removed.c*[\(RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09254\)](#page-12-5)*

been removed.c*[\(RS\\_PHM\\_00102,](#page-15-1) [RS\\_HM\\_09254\)](#page-12-5)*

<span id="page-62-0"></span>**D Not applicable requirements**

has been removed.c*[\(RS\\_PHM\\_00001\)](#page-13-1)*

removed.c*[\(RS\\_PHM\\_00002\)](#page-13-0)*

moved.c*[\(RS\\_PHM\\_00001\)](#page-13-1)*

*[09257\)](#page-16-2)*