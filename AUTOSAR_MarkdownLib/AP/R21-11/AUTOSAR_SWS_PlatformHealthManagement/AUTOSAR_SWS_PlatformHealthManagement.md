• Health Channels are set to obsolete

notification to State Management

GetLocalSupervisionStatus() and GetGlobalSupervisionStatus() APIs

• Added Determination of Supervision

• Alignment of Enumeration Literal Indices of SupervisionStatus with Classic Platform WdgM types • Introduction of PhmErrorDomain • Introduction of WatchdogInterface

• Changed role of PHM to a monitor who notifies State Management, thus

rework of logic and interfaces. • Integration of Identity and Access

• Moving specification of Health Channel Supervision from

Foundation to Adaptive Platform • Reintroduced Enum for Checkpoints

Management for PHM

and Health Status

1 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

from SupervisedEntity class

Status from Foundation SWS\_HealthMonitoring • Added Mode Dependent Configuration Concept

• Removed retry after failed

• Removed

**Document Title** Specification of Platform Health

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 851

Management

• Added recovery action via application • Usage of ara::core types in PHM

• Set data types to uint32\_t by default • Editorial rework of chapters 7 and 8 • Changed Document Status from

• Modified the API for Supervised Entity and Health Channel • Modified the interface with the

• Described the interfaces with functional clusters execution

management and state management

APIs

Final to published

Execution Manager

• Initial release

2 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other Functional Clusters](#page-12-0) 13

[6 Requirements Tracing](#page-13-0) 14

[7 Functional specification](#page-19-0) 20

[7.1 General description](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2 Supervision of Supervised Entities](#page-19-2) . . . . . . . . . . . . . . . . . . . . 20 [7.2.1 Supervision of processes started before Platform Health](#page-20-0)

[7.3 Health Channel Supervision](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3.1 Health Status after Initialization](#page-21-0) . . . . . . . . . . . . . . . . . 22 [7.3.2 Configuration of Health Channel](#page-21-1) . . . . . . . . . . . . . . . . 22 [7.3.3 Reporting of Health Channel](#page-22-0) . . . . . . . . . . . . . . . . . . 23 [7.4 Supervision Modes](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.4.1 Effect of changing Mode](#page-23-0) . . . . . . . . . . . . . . . . . . . . 24 [7.5 Determination of Supervision Status](#page-25-0) . . . . . . . . . . . . . . . . . . . 26 [7.5.1 Determination of Local Supervision Status](#page-25-1) . . . . . . . . . . 26 [7.5.2 Determination of Global Supervision Status](#page-29-0) . . . . . . . . . . 30 [7.6 Recovery actions](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.6.1 Notificaton to State Management](#page-37-0) . . . . . . . . . . . . . . . . 38 [7.6.2 Handling of Hardware Watchdog](#page-38-0) . . . . . . . . . . . . . . . . 39 [7.6.3 Configuration Parameters](#page-39-0) . . . . . . . . . . . . . . . . . . . . 40 [7.7 Multiple processes and multiple instances](#page-40-0) . . . . . . . . . . . . . . . . 41 [7.8 Functional cluster life-cycle](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.8.1 Startup](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.8.2 Shutdown](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44

4 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[Management](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . 10 [3.2 Further applicable specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Known limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 Platform dependencies](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.1 Dependencies on Execution Management](#page-12-2) . . . . . . . . . . 13 [5.1.2 Dependencies on State Management](#page-12-3) . . . . . . . . . . . . . 13 [5.1.3 Dependencies on Watchdog Interface](#page-12-4) . . . . . . . . . . . . . 13 [5.1.4 Dependencies on other Functional Clusters](#page-12-5) . . . . . . . . . . 13 [5.2 Protocol layer dependencies](#page-12-6) . . . . . . . . . . . . . . . . . . . . . . . . 13

**Table of Contents**

[8 API specification](#page-44-0) 45

[8.1 API Header files](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 8.1.1 [Supervised Entity](#page-44-2) . . . . . . . . . . . . . . . . . . . . . 45 8.1.2 [Health Channel](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . 46

[8.2 API Common Data Types](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.2.1 Generated Types](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.2.1.1 Enumeration for](#page-47-1) Checkpoint . . . . . . . . . . . . . 48 [8.2.1.2 Enumeration for](#page-48-0) Health Status . . . . . . . . . . 49

[8.3 API Reference](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.3.1 SupervisedEntity API](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . 54 [8.3.1.1 SupervisedEntity::SupervisedEntity](#page-53-2) . . . . . . . . . . 54 [8.3.1.2 SupervisedEntity::ReportCheckpoint](#page-54-0) . . . . . . . . . 55 [8.3.1.3 SupervisedEntity::~SupervisedEntity](#page-54-1) . . . . . . . . . 55 [8.3.1.4 SupervisedEntity::Operator=](#page-55-0) . . . . . . . . . . . . . 56 [8.3.2 HealthChannel API](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . 56 [8.3.2.1 HealthChannel::HealthChannel](#page-55-2) . . . . . . . . . . . . 56 [8.3.2.2 HealthChannel::ReportHealthStatus](#page-56-0) . . . . . . . . . 57 [8.3.2.3 HealthChannel::~HealthChannel](#page-57-0) . . . . . . . . . . . 58 [8.3.2.4 HealthChannel::Operator=](#page-57-1) . . . . . . . . . . . . . . . 58 [8.3.3 RecoveryAction API](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . 59 [8.3.3.1 RecoveryAction::RecoveryAction](#page-58-1) . . . . . . . . . . . 59 [8.3.3.2 RecoveryAction::Operator=](#page-59-0) . . . . . . . . . . . . . . 60 [8.3.3.3 RecoveryAction::~RecoveryAction](#page-59-1) . . . . . . . . . . 60 [8.3.3.4 RecoveryAction::RecoveryHandler](#page-59-2) . . . . . . . . . . 60 [8.3.3.5 RecoveryAction::Offer](#page-60-0) . . . . . . . . . . . . . . . . . 61 [8.3.3.6 RecoveryAction::StopOffer](#page-60-1) . . . . . . . . . . . . . . 61 [8.3.3.7 RecoveryAction::GetGlobalSupervisionStatus](#page-61-0) . . . . 62 [8.3.4 HealthChannelAction API](#page-61-1) . . . . . . . . . . . . . . . . . . . . 62 [8.3.4.1 HealthChannelAction::HealthChannelAction](#page-61-2) . . . . . 62 [8.3.4.2 HealthChannelAction::Operator=](#page-62-0) . . . . . . . . . . . 63 [8.3.4.3 HealthChannelAction::~HealthChannelAction](#page-63-0) . . . . 64 [8.3.4.4 HealthChannelAction::RecoveryHandler](#page-63-1) . . . . . . . 64 [8.3.4.5 HealthChannelAction::Offer](#page-64-0) . . . . . . . . . . . . . . 65 [8.3.4.6 HealthChannelAction::StopOffer](#page-64-1) . . . . . . . . . . . 65 [8.3.5 Forward supervision state \(daisy-chain\)](#page-64-2) . . . . . . . . . . . . 65

5 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[8.2.2 Non-generated types](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . 50 [8.2.2.1 LocalSupervisionStatus](#page-49-1) . . . . . . . . . . . . . . . . 50 [8.2.2.2 GlobalSupervisionStatus](#page-49-2) . . . . . . . . . . . . . . . . 50 [8.2.2.3 SupervisedEntity](#page-50-0) . . . . . . . . . . . . . . . . . . . . 51 [8.2.2.4 HealthChannel](#page-50-1) . . . . . . . . . . . . . . . . . . . . . 51 [8.2.2.5 RecoveryAction](#page-51-0) . . . . . . . . . . . . . . . . . . . . . 52 [8.2.2.6 HealthChannelAction](#page-51-1) . . . . . . . . . . . . . . . . . . 52 [8.2.2.7 TypeOfSupervision](#page-51-2) . . . . . . . . . . . . . . . . . . . 52 [8.2.2.8 Daisy Chaining Related Types \(Non-generated\)](#page-52-0) . . . 53 [8.2.2.9 Error and Exception Types](#page-52-1) . . . . . . . . . . . . . . . 53 [8.2.2.10 E2E Related Data Types](#page-52-2) . . . . . . . . . . . . . . . . 53

[8.4 API Errors](#page-64-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [8.4.1 PhmErrc](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66

[9 Service Interfaces](#page-66-0) 67

[A Mentioned Manifest Elements](#page-67-0) 68

[B Interfaces to other Functional Clusters \(informative\)](#page-76-0) 77

[C Platform Extension API \(normative\)](#page-77-0) 78

[D Removed requirements](#page-78-0) 79

[E Not applicable requirements](#page-79-0) 80

6 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[B.1 Overview](#page-76-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77

[C.1 WatchdogInterface](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [C.1.1 WatchdogInterface::AliveNotification](#page-77-2) . . . . . . . . . . . . . . 78 [C.1.2 WatchdogInterface::FireWatchdogReaction](#page-77-3) . . . . . . . . . . 78

<span id="page-6-0"></span>**1 Introduction and functional overview**

functional cluster within the Adaptive Platform [\[1\]](#page-9-3).

relevant requirements from this standard.

Management].

This document is the software specification of the [Platform Health Management](#page-8-0)

The specification implements the requirements specified in [\[2,](#page-9-4) RS Platform Health

It also implements the general functionality described in the Foundation documents [\[3,](#page-9-5) RS Health Monitoring] and [\[4,](#page-9-6) ASWS Health Monitoring]. In addition to the functionality

[Health Monitoring](#page-7-2) is required by [\[5,](#page-9-7) ISO 26262:2018] (under the terms control flow monitoring, external monitoring facility, watchdog, logical monitoring, temporal monitoring, program sequence monitoring) and this specification is supposed to address all

7 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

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

8 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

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

supervision. A [Supervised Entity](#page-8-1) denotes a collection of [Checkpoints](#page-7-4) within the corresponding [SwComponentType](#page-74-0). A [SwComponentType](#page-74-0) can include zero, one or more Supervised Entities. A [Supervised Entity](#page-8-1) may be instantiated multiple times, in which case each instance is independently supervised.

[Entity](#page-8-1) Instances are to be monitored with a specific set of configuration parameters. Supervision parameters differ from one mode to other as the behavior (timing or sequence) of [Super](#page-8-1)[vised Entity](#page-8-1) changes from one mode to other. Modes are mutually exclusive. A mode can be "Normal", "Degradation".

<span id="page-8-4"></span>Logical Supervision Kind of online supervision of software that checks if the software [\(](#page-8-1)

<span id="page-8-3"></span>Local Supervision Status Status that represents the current result of [Alive Supervi-](#page-7-8)

<span id="page-8-2"></span>Process A [Process](#page-8-2) is a loaded instance of an executable to be executed

<span id="page-8-1"></span>Supervised Entity A whole or part of a [SwComponentType](#page-74-0) which is included in the

<span id="page-8-5"></span>Supervision Mode State of a machine or [Function Group](#page-7-5) in which [Supervised](#page-8-1)

**Table 2.1: Acronyms**

9 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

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

<span id="page-9-11"></span>[9] Specification of State Management

<span id="page-9-14"></span>[12] Specification of Manifest

[Health Management](#page-8-0).

<span id="page-9-10"></span>[8] Specification of Adaptive Platform Core AUTOSAR\_SWS\_AdaptivePlatformCore

AUTOSAR\_SWS\_StateManagement

AUTOSAR\_SWS\_ExecutionManagement

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-9-2"></span>**3.2 Further applicable specification**

<span id="page-9-13"></span>[11] Guidelines for using Adaptive Platform interfaces

AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

AUTOSAR provides a general specification [\[7,](#page-9-9) SWS\_BSWGeneral] which is also applicable for [Platform Health Management](#page-8-0). The specification SWS General shall be considered as additional and required specification for implementation of [Platform](#page-8-0)

AUTOSAR provides a core specification [\[8\]](#page-9-10) which is also applicable for [Platform](#page-8-0) [Health Management](#page-8-0). The chapter "General requirements for all FunctionalClusters"

10 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-9-12"></span>[10] Specification of Execution Management

<span id="page-9-8"></span>[6] Glossary

AUTOSAR\_ASWS\_HealthMonitoring

<span id="page-9-9"></span>[7] General Specification of Basic Software Modules

<span id="page-9-4"></span>[2] Requirements on Platform Health Management AUTOSAR\_RS\_PlatformHealthManagement

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-9-7"></span>[5] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

of this specification shall be considered as an additional and required specification for

11 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

implementation of [Platform Health Management](#page-8-0).

<span id="page-11-0"></span>**4 Constraints and assumptions**

currently not supported in this document release.

[Mode](#page-8-5) corresponding to old [Function Group](#page-7-5) state.

sive failures. Thereby the recovery might be hindered.

lease. See [\[9\]](#page-9-11) for information on "PowerMode".

is not yet specified.

No restriction

<span id="page-11-2"></span>**4.2 Applicability to car domains**

• [Daisy chaining](#page-7-10) (i.e. forwarding Supervision Status, [Checkpoint](#page-7-4) or [Health](#page-7-11) [Channel](#page-7-11) information to an entity external to PHM or another PHM instance) is

• [Health Channels](#page-7-11) (HealthChannelExternalStatus) are set to obsolete. They

• The configuration attribute for the alive notification cycle time (with respect to PHM sending AliveNotification to watchdog interface) is not specified for this re-

• A change in the value of Supervision (Alive/Deadline/Logical) configuration parameters between two [Function Group](#page-7-5) states wherein the process being supervised continues to execute on switching between these states is not considered. The Supervision continues as per configuration in the [Supervision](#page-8-5)

• Similar to above limitation, dynamic change between Supervision exclusion (disable) and Supervision inclusion (enable) on [Function Group](#page-7-5) state change wherein the process under consideration continues to execute on change in [Function Group](#page-7-5) state is not supported. Supervision exclusion or inclusion can be applied starting with the [Function Group](#page-7-5) state in which execution of the process begins and the same is applied until termination of the process.

• Currently specified mechanism of Notifying State Management on [Global Su](#page-7-7)[pervision Status](#page-7-7) reaching state [kStopped](#page-50-2) is insufficient in case of multiple failures. It could happen that the [Global Supervision Status](#page-7-7) remains in state [kStopped](#page-50-2) without further notification to State Management about succes-

• "PowerMode" dependent Supervision configuration is not supported in this re-

• Exact point in time at which [Alive Supervision](#page-7-8) is to be started and stopped

12 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

are expected to be introduced at State Management in the next release.

• Interface with the Diagnostic Manager is not specified in this release.

<span id="page-11-1"></span>**4.1 Known limitations**

lease.

<span id="page-12-0"></span>**5 Dependencies to other Functional Clusters**

The interfaces within [AUTOSAR Adaptive Platform](#page-7-3) are not standardized.

The [Platform Health Management](#page-8-0) functional cluster is dependent on the Execu-

The Platform Health Management functional cluster might need some Process information from Execution Management Interface [\[10\]](#page-9-12). The exact form of the information is vendor specific and therefore not standardized by AUTOSAR. However it is expected

The [Platform Health Management](#page-8-0) functional cluster has an interface also with the State Management: If a failure is detected within a [Supervised Entity](#page-8-1) or via [Health Channel](#page-7-11), [Platform Health Management](#page-8-0) notifies State Management on

The [Platform Health Management](#page-8-0) functional cluster is dependent also on the

It is possible for all functional clusters to use the Supervision mechanisms provided by the [Platform Health Management](#page-8-0) by using [Checkpoints](#page-7-4) and the [Health](#page-7-11)

13 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-12-1"></span>**5.1 Platform dependencies**

tion Management Interface [\[10\]](#page-9-12).

this failure.

None.

Watchdog Interface.

<span id="page-12-2"></span>**5.1.1 Dependencies on Execution Management**

to include process states and function group states.

<span id="page-12-3"></span>**5.1.2 Dependencies on State Management**

<span id="page-12-4"></span>**5.1.3 Dependencies on Watchdog Interface**

<span id="page-12-5"></span>**5.1.4 Dependencies on other Functional Clusters**

[Channels](#page-7-11) as the other Applications.

<span id="page-12-6"></span>**5.2 Protocol layer dependencies**

[\[SWS\\_PHM\\_01240\]](#page-65-1) [\[SWS\\_PHM\\_01241\]](#page-65-2)

[\[SWS\\_PHM\\_00101\]](#page-37-1) [\[SWS\\_PHM\\_00102\]](#page-37-2) [\[SWS\\_PHM\\_00104\]](#page-37-3) [\[SWS\\_PHM\\_01147\]](#page-38-1) [\[SWS\\_PHM\\_01148\]](#page-38-2)

[\[SWS\\_PHM\\_00104\]](#page-37-3) [\[SWS\\_PHM\\_00105\]](#page-38-3) [\[SWS\\_PHM\\_00106\]](#page-38-4)

[\[SWS\\_PHM\\_00100\]](#page-19-3) [\[SWS\\_PHM\\_01136\]](#page-49-3) [\[SWS\\_PHM\\_01137\]](#page-49-4) [\[SWS\\_PHM\\_01146\]](#page-61-3)

[\[SWS\\_PHM\\_00010\]](#page-21-2) [\[SWS\\_PHM\\_00100\]](#page-19-3) [\[SWS\\_PHM\\_00101\]](#page-37-1) [\[SWS\\_PHM\\_00102\]](#page-37-2) [\[SWS\\_PHM\\_00104\]](#page-37-3) [\[SWS\\_PHM\\_00105\]](#page-38-3) [\[SWS\\_PHM\\_00106\]](#page-38-4)

[\[SWS\\_PHM\\_00424\]](#page-47-2) [\[SWS\\_PHM\\_00425\]](#page-47-3) [\[SWS\\_PHM\\_00426\]](#page-48-1) [\[SWS\\_PHM\\_01123\]](#page-53-3) [\[SWS\\_PHM\\_01127\]](#page-54-2) [\[SWS\\_PHM\\_01132\]](#page-50-3) [\[SWS\\_PHM\\_01211\]](#page-54-3) [\[SWS\\_PHM\\_01212\]](#page-53-4) [\[SWS\\_PHM\\_01213\]](#page-55-3) [\[SWS\\_PHM\\_01214\]](#page-53-5) [\[SWS\\_PHM\\_01215\]](#page-55-4) [\[SWS\\_PHM\\_01227\]](#page-19-4) [\[SWS\\_PHM\\_01228\]](#page-20-2) [\[SWS\\_PHM\\_01229\]](#page-20-3)

[\[SWS\\_PHM\\_01330\]](#page-22-2)

[\[SWS\\_PHM\\_01229\]](#page-20-3) [\[SWS\\_PHM\\_01330\]](#page-22-2)

The following tables reference the requirements specified in [\[2\]](#page-9-4) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

to report supervision errors.

to wrongly trigger the serviced

building safety-related systems.

an interface to Supervised Entities informing them about their Supervision State.

an interface to Supervised Entities to report the currently

<span id="page-13-4"></span>**[RS\_IAM\_00002]** Position of Policy Enforcement [\[SWS\\_PHM\\_01229\]](#page-20-3)

14 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

be able to use AUTOSAR Resources when authorized

reached Checkpoint.

<span id="page-13-0"></span>**6 Requirements Tracing**

<span id="page-13-8"></span>**[RS\_AP\_00119]** Return values / application errors.

<span id="page-13-6"></span>**[RS\_HM\_09159]** Health Monitoring shall be able

<span id="page-13-7"></span>**[RS\_HM\_09226]** Health Monitoring shall be able

<span id="page-13-1"></span>**[RS\_HM\_09237]** Health Monitoring shall provide

<span id="page-13-2"></span>**[RS\_HM\_09249]** Health Monitoring shall support

<span id="page-13-3"></span>**[RS\_HM\_09254]** Health Monitoring shall provide

<span id="page-13-5"></span>**[RS\_IAM\_00010]** Adaptive applications shall only

watchdogs.

[\[SWS\\_PHM\\_00457\]](#page-55-5) [\[SWS\\_PHM\\_01002\]](#page-45-1) [\[SWS\\_PHM\\_01020\]](#page-45-2) [\[SWS\\_PHM\\_01114\]](#page-46-1) [\[SWS\\_PHM\\_01115\]](#page-46-2) [\[SWS\\_PHM\\_01122\]](#page-50-4) [\[SWS\\_PHM\\_01123\]](#page-53-3) [\[SWS\\_PHM\\_01127\]](#page-54-2) [\[SWS\\_PHM\\_01128\]](#page-56-1) [\[SWS\\_PHM\\_01132\]](#page-50-3) [\[SWS\\_PHM\\_01146\]](#page-61-3) [\[SWS\\_PHM\\_01211\]](#page-54-3) [\[SWS\\_PHM\\_01212\]](#page-53-4) [\[SWS\\_PHM\\_01213\]](#page-55-3) [\[SWS\\_PHM\\_01214\]](#page-53-5) [\[SWS\\_PHM\\_01215\]](#page-55-4) [\[SWS\\_PHM\\_01221\]](#page-57-2) [\[SWS\\_PHM\\_01222\]](#page-56-2) [\[SWS\\_PHM\\_01223\]](#page-57-3) [\[SWS\\_PHM\\_01224\]](#page-56-3) [\[SWS\\_PHM\\_01225\]](#page-57-4)

[\[SWS\\_PHM\\_00457\]](#page-55-5) [\[SWS\\_PHM\\_01005\]](#page-44-3) [\[SWS\\_PHM\\_01113\]](#page-45-3) [\[SWS\\_PHM\\_01122\]](#page-50-4) [\[SWS\\_PHM\\_01123\]](#page-53-3) [\[SWS\\_PHM\\_01127\]](#page-54-2) [\[SWS\\_PHM\\_01128\]](#page-56-1) [\[SWS\\_PHM\\_01132\]](#page-50-3) [\[SWS\\_PHM\\_01146\]](#page-61-3) [\[SWS\\_PHM\\_01211\]](#page-54-3) [\[SWS\\_PHM\\_01212\]](#page-53-4) [\[SWS\\_PHM\\_01213\]](#page-55-3) [\[SWS\\_PHM\\_01214\]](#page-53-5) [\[SWS\\_PHM\\_01215\]](#page-55-4) [\[SWS\\_PHM\\_01221\]](#page-57-2) [\[SWS\\_PHM\\_01222\]](#page-56-2) [\[SWS\\_PHM\\_01223\]](#page-57-3) [\[SWS\\_PHM\\_01224\]](#page-56-3) [\[SWS\\_PHM\\_01225\]](#page-57-4)

**Requirement Description Satisfied by**

[Management](#page-8-0) shall provide a standardized header file structure for each service.

define the namespace for the

15 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

respective service.

<span id="page-14-1"></span>**[RS\_PHM\_00001]** The [Platform Health](#page-8-0)

<span id="page-14-0"></span>**[RS\_PHM\_00002]** The service header files shall

[\[SWS\\_PHM\\_00424\]](#page-47-2) [\[SWS\\_PHM\\_00425\]](#page-47-3) [\[SWS\\_PHM\\_00426\]](#page-48-1) [\[SWS\\_PHM\\_01118\]](#page-48-2) [\[SWS\\_PHM\\_01119\]](#page-48-3) [\[SWS\\_PHM\\_01122\]](#page-50-4) [\[SWS\\_PHM\\_01129\]](#page-49-5) [\[SWS\\_PHM\\_01132\]](#page-50-3) [\[SWS\\_PHM\\_01138\]](#page-51-3) [\[SWS\\_PHM\\_01139\]](#page-51-4) [\[SWS\\_PHM\\_01140\]](#page-51-5) [\[SWS\\_PHM\\_01141\]](#page-58-2) [\[SWS\\_PHM\\_01142\]](#page-60-2) [\[SWS\\_PHM\\_01143\]](#page-60-3) [\[SWS\\_PHM\\_01144\]](#page-60-4) [\[SWS\\_PHM\\_01145\]](#page-59-3) [\[SWS\\_PHM\\_01149\]](#page-58-3) [\[SWS\\_PHM\\_01150\]](#page-58-4) [\[SWS\\_PHM\\_01151\]](#page-59-4) [\[SWS\\_PHM\\_01152\]](#page-59-5) [\[SWS\\_PHM\\_01231\]](#page-61-4) [\[SWS\\_PHM\\_01232\]](#page-63-2) [\[SWS\\_PHM\\_01233\]](#page-62-1) [\[SWS\\_PHM\\_01234\]](#page-62-2) [\[SWS\\_PHM\\_01235\]](#page-62-3) [\[SWS\\_PHM\\_01236\]](#page-62-4) [\[SWS\\_PHM\\_01237\]](#page-63-3) [\[SWS\\_PHM\\_01238\]](#page-64-4) [\[SWS\\_PHM\\_01239\]](#page-64-5)

[\[SWS\\_PHM\\_00424\]](#page-47-2) [\[SWS\\_PHM\\_00425\]](#page-47-3) [\[SWS\\_PHM\\_00426\]](#page-48-1) [\[SWS\\_PHM\\_01123\]](#page-53-3) [\[SWS\\_PHM\\_01127\]](#page-54-2) [\[SWS\\_PHM\\_01132\]](#page-50-3) [\[SWS\\_PHM\\_01146\]](#page-61-3) [\[SWS\\_PHM\\_01211\]](#page-54-3) [\[SWS\\_PHM\\_01212\]](#page-53-4) [\[SWS\\_PHM\\_01213\]](#page-55-3) [\[SWS\\_PHM\\_01214\]](#page-53-5) [\[SWS\\_PHM\\_01215\]](#page-55-4) [\[SWS\\_PHM\\_01227\]](#page-19-4) [\[SWS\\_PHM\\_01228\]](#page-20-2) [\[SWS\\_PHM\\_01229\]](#page-20-3)

**Requirement Description Satisfied by**

[Management](#page-8-0) shall define how language specific data types are derived from modeled data

<span id="page-15-1"></span>**[RS\_PHM\_00003]** The [Platform Health](#page-8-0)

<span id="page-15-0"></span>**[RS\_PHM\_00101]** [Platform Health](#page-8-0)

[Management](#page-8-0) shall provide a standardized C++ interface for the reporting of [Checkpoints](#page-7-4).

16 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

types.

[\[SWS\\_PHM\\_00457\]](#page-55-5) [\[SWS\\_PHM\\_01118\]](#page-48-2) [\[SWS\\_PHM\\_01119\]](#page-48-3) [\[SWS\\_PHM\\_01122\]](#page-50-4) [\[SWS\\_PHM\\_01128\]](#page-56-1) [\[SWS\\_PHM\\_01129\]](#page-49-5) [\[SWS\\_PHM\\_01221\]](#page-57-2) [\[SWS\\_PHM\\_01222\]](#page-56-2) [\[SWS\\_PHM\\_01223\]](#page-57-3) [\[SWS\\_PHM\\_01224\]](#page-56-3) [\[SWS\\_PHM\\_01225\]](#page-57-4) [\[SWS\\_PHM\\_01328\]](#page-22-3) [\[SWS\\_PHM\\_01329\]](#page-22-4) [\[SWS\\_PHM\\_01330\]](#page-22-2)

[\[SWS\\_PHM\\_00211\]](#page-28-0) [\[SWS\\_PHM\\_00212\]](#page-29-1) [\[SWS\\_PHM\\_00213\]](#page-29-2) [\[SWS\\_PHM\\_00214\]](#page-29-3) [\[SWS\\_PHM\\_00240\]](#page-23-1) [\[SWS\\_PHM\\_00241\]](#page-23-2) [\[SWS\\_PHM\\_00242\]](#page-24-0) [\[SWS\\_PHM\\_00243\]](#page-24-1) [\[SWS\\_PHM\\_00244\]](#page-23-3) [\[SWS\\_PHM\\_00245\]](#page-24-2)

[\[SWS\\_PHM\\_NA\]](#page-79-1)

[\[SWS\\_PHM\\_NA\]](#page-79-1)

**Requirement Description Satisfied by**

[Management](#page-8-0) shall provide a standardized C++ interface for the reporting of [Health](#page-7-11)

[Management](#page-8-0) shall derive the Supervision Mode from Function

[Management](#page-8-0) shall provide a standardized interface between

[Management](#page-8-0) components used

[Management](#page-8-0) shall provide the [Daisy chaining](#page-7-10) interface

17 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[Platform Health](#page-8-0)

in a daisy chain.

over [ara::com](#page-7-12).

Group State(s).

<span id="page-16-0"></span>**[RS\_PHM\_00102]** [Platform Health](#page-8-0)

<span id="page-16-1"></span>**[RS\_PHM\_00104]** [Platform Health](#page-8-0)

<span id="page-16-2"></span>**[RS\_PHM\_00108]** [Platform Health](#page-8-0)

<span id="page-16-3"></span>**[RS\_PHM\_00109]** [Platform Health](#page-8-0)

[Channel](#page-7-11).

[\[SWS\\_PHM\\_00201\]](#page-25-2) [\[SWS\\_PHM\\_00202\]](#page-25-3) [\[SWS\\_PHM\\_00203\]](#page-26-0) [\[SWS\\_PHM\\_00204\]](#page-26-1) [\[SWS\\_PHM\\_00205\]](#page-27-0) [\[SWS\\_PHM\\_00206\]](#page-27-1) [\[SWS\\_PHM\\_00207\]](#page-27-2) [\[SWS\\_PHM\\_00208\]](#page-27-3) [\[SWS\\_PHM\\_00209\]](#page-28-1) [\[SWS\\_PHM\\_00210\]](#page-28-2) [\[SWS\\_PHM\\_00211\]](#page-28-0) [\[SWS\\_PHM\\_00212\]](#page-29-1) [\[SWS\\_PHM\\_00213\]](#page-29-2) [\[SWS\\_PHM\\_00214\]](#page-29-3) [\[SWS\\_PHM\\_00215\]](#page-29-4) [\[SWS\\_PHM\\_00216\]](#page-30-0) [\[SWS\\_PHM\\_00217\]](#page-31-0) [\[SWS\\_PHM\\_00218\]](#page-31-1) [\[SWS\\_PHM\\_00219\]](#page-30-1) [\[SWS\\_PHM\\_00220\]](#page-32-0) [\[SWS\\_PHM\\_00221\]](#page-32-1) [\[SWS\\_PHM\\_00222\]](#page-32-2) [\[SWS\\_PHM\\_00223\]](#page-32-3) [\[SWS\\_PHM\\_00224\]](#page-32-4) [\[SWS\\_PHM\\_00225\]](#page-33-0) [\[SWS\\_PHM\\_00226\]](#page-33-1) [\[SWS\\_PHM\\_00227\]](#page-33-2) [\[SWS\\_PHM\\_00228\]](#page-33-3) [\[SWS\\_PHM\\_00229\]](#page-33-4) [\[SWS\\_PHM\\_00230\]](#page-33-5) [\[SWS\\_PHM\\_00231\]](#page-33-6) [\[SWS\\_PHM\\_00232\]](#page-34-0) [\[SWS\\_PHM\\_00233\]](#page-34-1) [\[SWS\\_PHM\\_00234\]](#page-34-2) [\[SWS\\_PHM\\_00235\]](#page-34-3) [\[SWS\\_PHM\\_00236\]](#page-34-4) [\[SWS\\_PHM\\_00237\]](#page-34-5) [\[SWS\\_PHM\\_00238\]](#page-35-1) [\[SWS\\_PHM\\_00239\]](#page-35-2)

[\[SWS\\_PHM\\_00224\]](#page-32-4) [\[SWS\\_PHM\\_00225\]](#page-33-0) [\[SWS\\_PHM\\_00228\]](#page-33-3) [\[SWS\\_PHM\\_00229\]](#page-33-4) [\[SWS\\_PHM\\_00230\]](#page-33-5) [\[SWS\\_PHM\\_00231\]](#page-33-6) [\[SWS\\_PHM\\_00238\]](#page-35-1) [\[SWS\\_PHM\\_00239\]](#page-35-2)

[\[SWS\\_PHM\\_01123\]](#page-53-3) [\[SWS\\_PHM\\_01211\]](#page-54-3) [\[SWS\\_PHM\\_01212\]](#page-53-4) [\[SWS\\_PHM\\_01213\]](#page-55-3) [\[SWS\\_PHM\\_01214\]](#page-53-5) [\[SWS\\_PHM\\_01215\]](#page-55-4)

**Requirement Description Satisfied by**

Supervision status

[Management](#page-8-0) shall determine

<span id="page-17-0"></span>**[RS\_PHM\_00111]** [Platform Health](#page-8-0)

<span id="page-17-1"></span>**[RS\_PHM\_00112]** [Platform Health](#page-8-0)

<span id="page-17-2"></span>**[RS\_PHM\_09240]** [Platform Health](#page-8-0)

reactions.

[Management](#page-8-0) shall provide configurable delays of error

[Management](#page-8-0) shall support multiple occurrences of the same Supervised Entity.

18 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[\[SWS\\_PHM\\_00424\]](#page-47-2) [\[SWS\\_PHM\\_00425\]](#page-47-3) [\[SWS\\_PHM\\_00426\]](#page-48-1)

[\[SWS\\_PHM\\_00010\]](#page-21-2) [\[SWS\\_PHM\\_00102\]](#page-37-2)

[\[SWS\\_PHM\\_00457\]](#page-55-5) [\[SWS\\_PHM\\_01118\]](#page-48-2) [\[SWS\\_PHM\\_01119\]](#page-48-3) [\[SWS\\_PHM\\_01122\]](#page-50-4) [\[SWS\\_PHM\\_01128\]](#page-56-1) [\[SWS\\_PHM\\_01129\]](#page-49-5) [\[SWS\\_PHM\\_01221\]](#page-57-2) [\[SWS\\_PHM\\_01222\]](#page-56-2) [\[SWS\\_PHM\\_01223\]](#page-57-3) [\[SWS\\_PHM\\_01224\]](#page-56-3) [\[SWS\\_PHM\\_01225\]](#page-57-4) [\[SWS\\_PHM\\_01328\]](#page-22-3) [\[SWS\\_PHM\\_01329\]](#page-22-4) [\[SWS\\_PHM\\_01330\]](#page-22-2)

**Requirement Description Satisfied by**

Checkpoints in a Supervised

[Management](#page-8-0) shall provide an interface to receive Health Channel supervision status

[Management](#page-8-0) shall provide an interface to Supervised Entities to report their health status.

19 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

multiple instances of

Entity occurrence.

<span id="page-18-2"></span>**[RS\_PHM\_09241]** Health Monitoring shall support

<span id="page-18-0"></span>**[RS\_PHM\_09255]** [Platform Health](#page-8-0)

<span id="page-18-1"></span>**[RS\_PHM\_09257]** [Platform Health](#page-8-0)

<span id="page-19-0"></span>**7 Functional specification**

The [Platform Health Management](#page-8-0) monitors applications with respect to timing constraints ([Alive Supervision](#page-7-8) and [Deadline Supervision](#page-7-9)) and logical program sequence ([Logical Supervision](#page-8-4)) as well as platform health ([Health](#page-7-1) [Channel Supervision](#page-7-1)). In case of a detected failure, [Platform Health Man](#page-8-0)[agement](#page-8-0) notifies State Management. As coordinator of the platform, State Manage-

Platform Health Management has also an interface to the hardware watchdog and can trigger a watchdog reaction in case of a critical failure where a notification to State

All the algorithms and the procedures for the [Platform Health Management](#page-8-0) are described in the Autosar Foundation document [\[4\]](#page-9-6) and are not specified here: only the Autosar Adaptive specificities, including the interfaces with the other functional clusters,

The interfaces of Health Management to other Functional Clusters are only informative

State Management coordinates the platform through Function Groups [\[9\]](#page-9-11). Within a

[Platform Health Management](#page-8-0) monitors [Supervised Entitys](#page-8-1). Each [Super](#page-8-1)[vised Entity](#page-8-1) maps to whole or part of a [Process](#page-8-2). The monitoring is active as long

The details of the supervisions are described in [\[4\]](#page-9-6). The results of the supervisions of a [Supervised Entity](#page-8-1) Instance are reflected in the [Local Supervision Status](#page-8-3).

The status of local Supervisions within a [Function Group](#page-7-5) is conglomerated in the

<span id="page-19-3"></span>**[SWS\_PHM\_00100]**{DRAFT} **Scope of Global Supervision** dThe Platform Health Management shall support one or a few [GlobalSupervision](#page-67-1) for a [Function](#page-7-5)

As described in [\[4\]](#page-9-6), the supervisions are based on checkpoints which are reported by

<span id="page-19-4"></span>**[SWS\_PHM\_01227]**{DRAFT} **Consistency of Checkpoint Identifier** dThe value of [checkpointId](#page-54-4) reported via [ReportCheckpoint](#page-54-5) shall match the declared [check-](#page-70-0)

20 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

ment can decide how to handle the error and trigger a suitable recovery action.

<span id="page-19-1"></span>**7.1 General description**

Management is not sufficient.

are shown here below.

and are not standardized.

<span id="page-19-2"></span>**7.2 Supervision of Supervised Entities**

as the corresponding [Process](#page-8-2) is active.

[Group](#page-7-5).c*[\(RS\\_HM\\_09237,](#page-13-1) [RS\\_HM\\_09249\)](#page-13-2)*

the [Supervised Entity](#page-8-1) Instance.

corresponding [Global Supervision Status](#page-7-7).

Function Group, there may be multiple [Processes](#page-8-2) running.

[pointId](#page-70-0) of the respective [PhmSupervisedEntityInterface](#page-70-1).[checkpoint](#page-71-0).c

<span id="page-20-2"></span>**[SWS\_PHM\_01228]**{DRAFT} **Reporting of undefined Checkpoint Identifier** dIf a [checkpointId](#page-70-0) is reported to [Platform Health Management](#page-8-0) via [ReportCheck](#page-54-5)[point](#page-54-5) which is not configured in the context of the reporting [SupervisedEntity,](#page-50-5) PHM shall ignore the checkpoint for evaluation of supervisions.c*[\(RS\\_PHM\\_00101,](#page-15-0) [RS\\_-](#page-13-3)*

<span id="page-20-3"></span>**[SWS\_PHM\_01229]**{DRAFT} **Restricted access on reporting of Checkpoints** dThe [Platform Health Management](#page-8-0) shall ignore the execution of [ReportCheckpoint](#page-54-5) for evaluation of Alive, Deadline and Logical Supervision unless the calling Adaptive Application is associated with the reported [Checkpoint](#page-7-4) instance by modelling, i.e., there exists a [SupervisionCheckpoint](#page-74-1) with [SupervisionCheckpoint](#page-74-1).[process](#page-74-2) referencing the requesting reporting application process and [SupervisionCheck](#page-74-1)[point](#page-74-1).[phmCheckpoint](#page-74-3) referencing the reported [Checkpoint](#page-7-4).c*[\(RS\\_PHM\\_00101,](#page-15-0)*

<span id="page-20-0"></span>**7.2.1 Supervision of processes started before Platform Health Management**

standardized. It is up to Adaptive Platform Vendor specific decision.

• the Global supervision status of the software under supervision.

• the result of a memory integrity test routine, e.g. RAM test, ROM test.

• the status of another platform instance or Virtual Machine or ECU.

• the status of the operating system or Kernel. e.g. OS Status, Kernel Status.

21 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

Start of Supervision ([Alive Supervision](#page-7-8)/[Deadline Supervision](#page-7-9)/[Logical](#page-8-4) [Supervision](#page-8-4)) in case of processes that are started before [Platform Health](#page-8-0) [Management](#page-8-0) process (e.g, process corresponding to Execution Management) is not

Using [Health Channel Supervision](#page-7-1) the system integrator can hook external supervision results to the [Platform Health Management](#page-8-0). External supervision can be routines like RAM test, ROM test, kernel status, voltage monitoring etc. The external supervision performs the monitoring and debouncing. The determined result is classified according to the possible [Health Status](#page-7-6) values and sent to [Platform](#page-8-0)

• the result of an environment monitoring algorithm. e.g. Voltage Monitoring, Tem-

*[\(RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09254\)](#page-13-3)*

*[RS\\_HM\\_09254,](#page-13-3) [RS\\_IAM\\_00002,](#page-13-4) [RS\\_IAM\\_00010\)](#page-13-5)*

<span id="page-20-1"></span>**7.3 Health Channel Supervision**

[Health Management](#page-8-0).

A [Health Channel](#page-7-11) can be

perature Monitoring.

*[HM\\_09254\)](#page-13-3)*

The various external monitoring routines shall report their result or status in the form of defined [Health Statuses](#page-7-6) to the [Platform Health Management](#page-8-0). The [Health](#page-7-6) [Status](#page-7-6) of a [Health Channel](#page-7-11) is the abstract format of the information that a [Health](#page-7-11) [Channel](#page-7-11) provides to the [Platform Health Management](#page-8-0). Two different [Health](#page-7-11) [Channels](#page-7-11) may have same [Health Status](#page-7-6) names to represent its result, e.g. high,

If a reaction on a determined [Health Status](#page-7-6) is necessary, [Platform Health](#page-8-0)

The [Health Status](#page-7-6) after initialization is controlled by the configuration container [HealthStatusInitValue](#page-21-3). This parameter may be configured once for each

<span id="page-21-2"></span>**[SWS\_PHM\_00010]**{OBSOLETE} **Not initialized Health Channel** dIf the container [HealthStatusInitValue](#page-21-3) does not exist or the [Health Channel](#page-7-11) does not already have an initial value, the [Platform Health Management](#page-8-0) shall treat the corresponding [Health Status](#page-7-6) as undefined and not use it until the corresponding [Health](#page-7-11) [Channel](#page-7-11) has been updated for the first time.c*[\(RS\\_PHM\\_09255,](#page-18-0) [RS\\_HM\\_09249\)](#page-13-2)*

<span id="page-21-3"></span>3. HealthStatusInitValue: Initial value of the corresponding Health Status.

A [Health Status](#page-7-6) represents a possible value of the [Health Channel](#page-7-11) and has the

2. ID: Identifier of the [Health Status](#page-7-6), unique within the [Health Channel](#page-7-11).

22 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[Management](#page-8-0) reports the status to State Management.

<span id="page-21-0"></span>**7.3.1 Health Status after Initialization**

[Health Channel](#page-7-11) in the configuration.

<span id="page-21-1"></span>**7.3.2 Configuration of Health Channel**

2. ID: Globally unique identifier (number)

following options:

A [Health Channel](#page-7-11) has the following configuration options:

1. Name: Globally unique name identifier, used by Applications.

1. Name: used by Applications, unique within the [Health Channel](#page-7-11)

low, normal.

**Figure 7.1: [Health Channel](#page-7-11) configuration**

The current [Health Status](#page-7-6) is reported to [Platform Health Management](#page-8-0) via the

<span id="page-22-3"></span>**[SWS\_PHM\_01328]**{OBSOLETE} **Consistency of Health Status Identifier** dThe value of [healthStatusId](#page-56-5) reported via [ReportHealthStatus](#page-56-4) shall match the declared [statusId](#page-70-2) of the respective [PhmHealthChannelInterface](#page-70-3).[status](#page-70-4).c*[\(RS\\_-](#page-16-0)*

<span id="page-22-4"></span>**[SWS\_PHM\_01329]**{OBSOLETE} **Reporting of undefined Health Status Identifier** dIf a [healthStatusId](#page-56-5) is reported to [Platform Health Management](#page-8-0) and no corresponding [PhmHealthChannelStatus](#page-70-5) is configured in the context of the reporting [PhmHealthChannelInterface](#page-70-3), PHM shall ignore the reporting of healthStatus.c

<span id="page-22-2"></span>**[SWS\_PHM\_01330]**{OBSOLETE} **Restricted access on reporting of Health Status** dThe execution of [ReportHealthStatus](#page-56-4) shall be prevented (i.e, shall not be considered for evaluation) unless the calling Adaptive Application is associated with the reported [Health Status](#page-7-6) instance by modelling, i.e., there exists a [HealthChan](#page-68-0)[nelExternalStatus](#page-68-0) with [HealthChannelExternalStatus](#page-68-0).[process](#page-69-0) referencing the requesting reporting application process and [HealthChannelExternalSta](#page-68-0)[tus](#page-68-0).[notifiedStatus](#page-69-1) referencing the reported [Health Status](#page-7-6) instance.c*[\(RS\\_-](#page-16-0)*

Expected execution (timing or sequence) of the Software can change based on certain conditions. Hence, the value of the Supervision (Alive/Deadline/Logical) parameters might have to be changed based on conditions. For each such condition a mode called a [Supervision Mode](#page-8-5) can be configured. Currently, this condition can be configured

23 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*[PHM\\_00102,](#page-16-0) [RS\\_PHM\\_09257,](#page-18-1) [RS\\_IAM\\_00002,](#page-13-4) [RS\\_IAM\\_00010\)](#page-13-5)*

<span id="page-22-0"></span>**7.3.3 Reporting of Health Channel**

method [ReportHealthStatus](#page-56-4).

*[PHM\\_00102,](#page-16-0) [RS\\_PHM\\_09257\)](#page-18-1)*

*[\(RS\\_PHM\\_00102,](#page-16-0) [RS\\_PHM\\_09257\)](#page-18-1)*

<span id="page-22-1"></span>**7.4 Supervision Modes**

based on [Function Group](#page-7-5) State.

Note: It is possible to exclude (disable) Supervision for a [Supervised Entity](#page-8-1) Instance in a [Supervision Mode](#page-8-5). This can be achieved by configuring [NoSupervi-](#page-69-2)

In [AUTOSAR Adaptive Platform](#page-7-3), [Supervision Mode](#page-8-5) changes on [Function](#page-7-5)

Supervisions (Alive, Deadline and Logical) of the [Supervised Entitys](#page-8-1) correspond-

<span id="page-23-1"></span>**[SWS\_PHM\_00240]**{DRAFT} **Supervisions on termination of process** d[Alive](#page-7-8) [Supervision](#page-7-8), [Deadline Supervision](#page-7-9) and [Logical Supervision](#page-8-4) shall be stopped on termination of the corresponding process. Results of Alive, Deadline and

The termination of the process could be due to various reasons. It could be due to change in [Function Group](#page-7-5) State (the process is not configured to be executed in the new [Function Group](#page-7-5) State), a self-terminating process is terminating on its own

1. On termination of process, [Local Supervision Status](#page-8-3) of the corresponding [Supervised Entity](#page-8-1) Instance will be set to LOCAL\_STATUS\_DEACTIVATED.

2. For a process, monitoring is active when the process is executing (that is, when the Execution state of the process is "Initializing" or "Running" or "Terminating").

<span id="page-23-2"></span>**[SWS\_PHM\_00241]**{DRAFT} **Supervisions on Start of Process** dOn start of the process for which a Supervision ([Alive Supervision](#page-7-8), [Deadline Supervision](#page-7-9) and/or [Logical Supervision](#page-8-4)) is configured in the new [Function Group](#page-7-5) State, the Supervision ([Alive Supervision](#page-7-8), [Deadline Supervision](#page-7-9) and/or [Logi](#page-8-4)[cal Supervision](#page-8-4)) shall be performed as per the configured Supervision parameter values in the [Supervision Mode](#page-8-5) corresponding to new [Function Group](#page-7-5) State.c

<span id="page-23-3"></span>**[SWS\_PHM\_00244]**{DRAFT} **NoSupervision on Start of Process** dOn start of the process in the new [Function Group](#page-7-5) State, if [NoSupervision](#page-69-2) is configured for

24 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

or abrupt termination of a process (e.g. due to out of bound memory access).

It is deactivated (stopped) when the process is terminated.

[sion](#page-69-2) for the [Supervised Entity](#page-8-1) Instance in the [Supervision Mode](#page-8-5).

Function Group State change has following impact on processes:

Logical Supervision shall be set to correct.c*[\(RS\\_PHM\\_00104\)](#page-16-1)*

<span id="page-23-0"></span>**7.4.1 Effect of changing Mode**

• Certain processes are terminated.

• Certain processes are restarted.

• Certain processes are newly started.

• Remaining processes continue to execute.

ing to the processes shall be handled as follows.

[Group](#page-7-5) State change.

Note:

*[\(RS\\_PHM\\_00104\)](#page-16-1)*

a [Supervised Entity](#page-8-1) Instance corresponding to the process in the [Supervi](#page-8-5)[sion Mode](#page-8-5) corresponding to the new [Function Group](#page-7-5) State, then no Supervision (no [Alive Supervision](#page-7-8), [Deadline Supervision](#page-7-9) or [Logical Supervi](#page-8-4)[sion](#page-8-4)) shall be performed for the [Supervised Entity](#page-8-1) Instance in the [Supervision](#page-8-5)

Note: Even though it is supported to exclude (disable) Supervision in a particular [Supervision Mode](#page-8-5), dynamic change between Supervision inclusion (enable) and exclusion (disable) during execution of Process is not supported. Supervision exclusion can be applied starting from the [Supervision Mode](#page-8-5) corresponding to the [Function](#page-7-5) [Group](#page-7-5) state in which the execution of the process is started. Supervision exclusion continues until the termination of the process. The same principle applies to a change

<span id="page-24-3"></span>**Figure 7.2: Supervision Exclusion and change of Function Group State**

Figure [7.2](#page-24-3) shows an example: If Supervision is excluded in [Function Group](#page-7-5) state-A, same will continue in [Function Group](#page-7-5) state-B. Supervision can be applied again in

<span id="page-24-0"></span>**[SWS\_PHM\_00242]**{DRAFT} **Supervisions on Restart of Process** dSupervisions on restart of a process due to [Function Group](#page-7-5) State change shall be handled as termination of process (see [\[SWS\\_PHM\\_00240\]](#page-23-1)) followed by start of process (see

<span id="page-24-1"></span>**[SWS\_PHM\_00243]**{DRAFT} **Continuation of Supervisions** dSupervisions (Alive, Deadline and Logical) shall be continued with same values of Supervision parameters if the corresponding process continues to execute on [Function Group](#page-7-5) State change.c

<span id="page-24-2"></span>**[SWS\_PHM\_00245]**{DRAFT} **Continuation of NoSupervision (Supervision Exclusion)** dIf [NoSupervision](#page-69-2) is configured for a [Supervised Entity](#page-8-1) Instance in the [Supervision Mode](#page-8-5) corresponding to the [Function Group](#page-7-5) State, in which the execution of the corresponding process starts, then no Supervision (no [Alive Supervi](#page-7-8)[sion](#page-7-8), [Deadline Supervision](#page-7-9) or [Logical Supervision](#page-8-4)) shall be continued on change in [Function Group](#page-7-5) State to a new state if the process continues to execute

25 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

state-C wherein the process is restarted (but not in state-B).

on [Function Group](#page-7-5) State change.c*[\(RS\\_PHM\\_00104\)](#page-16-1)*

[\[SWS\\_PHM\\_00241\]](#page-23-2)).c*[\(RS\\_PHM\\_00104\)](#page-16-1)*

*[\(RS\\_PHM\\_00104\)](#page-16-1)*

[Mode](#page-8-5) corresponding to new [Function Group](#page-7-5) State.c*[\(RS\\_PHM\\_00104\)](#page-16-1)*

in supervision parameters.

<span id="page-25-0"></span>**7.5 Determination of Supervision Status**

<span id="page-25-1"></span>**7.5.1 Determination of Local Supervision Status**

[agement](#page-8-0).

[pervised Entity](#page-8-1) Instance. This is done based on the following:

1. Previous value of the [Local Supervision Status](#page-8-3),

[:phm::LocalSupervisionStatus](#page-49-6).c*[\(RS\\_PHM\\_00111\)](#page-17-0)*

[pervisionStatus](#page-49-6).c*[\(RS\\_PHM\\_00111\)](#page-17-0)* See also figure [7.3.](#page-26-2)

[vised Entity](#page-8-1) Instance with all possible states.

Based on the results of [Alive Supervision](#page-7-8), [Deadline Supervision](#page-7-9) and [Log](#page-8-4)[ical Supervision](#page-8-4) the [Local Supervision Status](#page-8-3) and [Global Supervi](#page-7-7)[sion Status](#page-7-7) are determined. Please refer [\[4\]](#page-9-6) for details of these Supervisions.

The [Local Supervision Status](#page-8-3) state machine determines the status of the [Su-](#page-8-1)

2. Current values of: result of [Alive Supervisions](#page-7-8), result of [Deadline](#page-7-9) [Supervisions](#page-7-9), result of [Logical Supervisions](#page-8-4) involving [Supervi-](#page-74-1)

[sionCheckpoint](#page-74-1)s corresponding to the [Supervised Entity](#page-8-1) Instance.

The state machine is initialized at the initialization of the [Platform Health Man-](#page-8-0)

<span id="page-25-2"></span>**[SWS\_PHM\_00201]**{DRAFT} dThe [Platform Health Management](#page-8-0) shall track the [Local Supervision Status](#page-8-3) of each [Supervised Entity](#page-8-1) Instance, see [ara:-](#page-49-6)

Figure [7.3](#page-26-2) shows the state machine for [Local Supervision Status](#page-8-3) of a [Super-](#page-8-1)

<span id="page-25-3"></span>**[SWS\_PHM\_00202]**{DRAFT} dThe [Platform Health Management](#page-8-0) shall have the local statuses LOCAL\_STATUS\_OK, LOCAL\_STATUS\_DEACTIVATED, LO-CAL\_STATUS\_EXPIRED and LOCAL\_STATUS\_FAILED, see [ara::phm::LocalSu-](#page-49-6)

26 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-26-2"></span>**Figure 7.3: Local Supervision Status**

For the transitions between the states of the [Local Supervision Status](#page-8-3) the fol-

<span id="page-26-0"></span>**[SWS\_PHM\_00203]**{DRAFT} dIf the [Supervised Entity](#page-8-1) Instance is configured to be monitored in the current [Supervision Mode](#page-8-5) (that is, at least one [Alive](#page-7-8) [Supervision](#page-7-8) / [Deadline Supervision](#page-7-9) / [Logical Supervision](#page-8-4) referencing [SupervisionCheckpoint](#page-74-1) corresponding to the [Supervised Entity](#page-8-1) Instance is configured in the current [Supervision Mode](#page-8-5)), once the process corresponding to the [Supervised Entity](#page-8-1) Instance is started, the [Platform Health Management](#page-8-0) shall set the [Local Supervision Status](#page-8-3) for this [Supervised Entity](#page-8-1) Instance to LOCAL\_STATUS\_OK and the counter for failed Alive Supervision reference cycles

<span id="page-26-1"></span>**[SWS\_PHM\_00204]**{DRAFT} dIf the [Supervised Entity](#page-8-1) Instance is not configured to be monitored in the current [Supervision Mode](#page-8-5) (that is [NoSupervision](#page-69-2) is configured for the [Supervised Entity](#page-8-1) Instance in the current [Supervision](#page-8-5) [Mode](#page-8-5)) or if the [Supervised Entity](#page-8-1) Instance is configured to be monitored in the current [Supervision Mode](#page-8-5) but the process corresponding to the [Supervised En](#page-8-1)[tity](#page-8-1) Instance is not yet started, then the [Platform Health Management](#page-8-0) shall set the [Local Supervision Status](#page-8-3) for this [Supervised Entity](#page-8-1) Instance to LO-CAL\_STATUS\_DEACTIVATED and the counter for failed Alive Supervision reference

cycles shall be set to zero (0).c*[\(RS\\_PHM\\_00111\)](#page-17-0)* See transition (8) in figure [7.3.](#page-26-2)

27 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

shall be set to zero (0).c*[\(RS\\_PHM\\_00111\)](#page-17-0)* See transition (1) in figure [7.3.](#page-26-2)

lowing rules apply:

<span id="page-27-0"></span>**[SWS\_PHM\_00205]**{DRAFT} dIf all results of [Deadline Supervision](#page-7-9) and [Log](#page-8-4)[ical Supervision](#page-8-4) for the [Supervised Entity](#page-8-1) Instance are correct, there is no failure in any [Alive Supervision](#page-7-8) (counter for failed Alive Supervision reference cycles is zero) of the [Supervised Entity](#page-8-1) Instance and the [Supervised Entity](#page-8-1) Instance was in [Local Supervision Status](#page-8-3) LOCAL\_STATUS\_OK, then the [Plat](#page-8-0)[form Health Management](#page-8-0) shall keep the [Supervised Entity](#page-8-1) Instance in the

<span id="page-27-1"></span>**[SWS\_PHM\_00206]**{DRAFT} dIf the [Supervised Entity](#page-8-1) Instance was in [Local](#page-8-3)

1. At least one [Alive Supervision](#page-7-8) of the [Supervised Entity](#page-8-1) Instance has permanent failure (counter for failed Alive Supervision reference cycles exceeds

2. If the result of at least one [Deadline Supervision](#page-7-9) of the [Supervised En](#page-8-1)[tity](#page-8-1) Instance or the result of at least one [Logical Supervision](#page-8-4) of the [Su-](#page-8-1)

THEN the [Platform Health Management](#page-8-0) shall change the [Local Supervision](#page-8-3) [Status](#page-8-3) to LOCAL\_STATUS\_EXPIRED. Supervisions ([Alive Supervision](#page-7-8), [Dead](#page-7-9)[line Supervision](#page-7-9) and [Logical Supervision](#page-8-4)) shall be stopped on reaching state LOCAL\_STATUS\_EXPIRED. Supervisions shall be restarted only on reaching

The below requirements shows the important difference of [Alive Supervision](#page-7-8) versus [Deadline Supervision](#page-7-9) and [Logical Supervision](#page-8-4): the [Alive Supervi-](#page-7-8)

<span id="page-27-2"></span>**[SWS\_PHM\_00207]**{DRAFT} dIf the [Supervised Entity](#page-8-1) Instance was in [Local](#page-8-3)

1. At least one [Alive Supervision](#page-7-8) of the [Supervised Entity](#page-8-1) Instance has temporary failure (counter for failed Alive Supervision reference cycles is greater than zero but does not exceed failure tolerance [failedReferenceCy-](#page-67-2)

2. None of the [Alive Supervisions](#page-7-8) of the [Supervised Entity](#page-8-1) Instance has permanent failure (counter for failed Alive Supervision reference cycles exceeds

3. If all the results of [Deadline Supervision](#page-7-9) and [Logical Supervision](#page-8-4) of

THEN the [Platform Health Management](#page-8-0) shall change the [Local Supervision](#page-8-3) [Status](#page-8-3) to LOCAL\_STATUS\_FAILED.c*[\(RS\\_PHM\\_00111\)](#page-17-0)* See transition (3) in figure

<span id="page-27-3"></span>**[SWS\_PHM\_00208]**{DRAFT} dIf the [Supervised Entity](#page-8-1) Instance was in [Local](#page-8-3)

28 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

failure tolerance [failedReferenceCyclesTolerance](#page-67-2)) AND

state LOCAL\_STATUS\_OK.c*[\(RS\\_PHM\\_00111\)](#page-17-0)* See transition (2) in figure [7.3.](#page-26-2)

[Local Supervision Status](#page-8-3) LOCAL\_STATUS\_OK.c*[\(RS\\_PHM\\_00111\)](#page-17-0)*

failure folerance [failedReferenceCyclesTolerance](#page-67-2)) OR

[Supervision Status](#page-8-3) LOCAL\_STATUS\_OK AND:

[pervised Entity](#page-8-1) Instance is incorrect,

[sion](#page-7-8) has an error tolerance for failed reference cycles.

[Supervision Status](#page-8-3) LOCAL\_STATUS\_OK AND:

the [Supervised Entity](#page-8-1) Instance are correct,

[Supervision Status](#page-8-3) LOCAL\_STATUS\_FAILED AND:

[clesTolerance](#page-67-2)) AND

[7.3.](#page-26-2)

1. At least one [Alive Supervision](#page-7-8) of the [Supervised Entity](#page-8-1) Instance has temporary failure (counter for failed Alive Supervision reference cycles is greater than zero but does not exceed failure tolerance [failedReferenceCy-](#page-67-2)

2. None of the [Alive Supervisions](#page-7-8) of the [Supervised Entity](#page-8-1) Instance has permanent failure (counter for failed Alive Supervision reference cycles exceeds

3. If all the results of [Deadline Supervision](#page-7-9) and [Logical Supervision](#page-8-4) of

THEN the [Platform Health Management](#page-8-0) shall keep the [Local Supervision](#page-8-3)

<span id="page-28-1"></span>**[SWS\_PHM\_00209]**{DRAFT} dIf the [Supervised Entity](#page-8-1) Instance was in [Local](#page-8-3)

1. If there is no failure (counter for failed Alive Supervision reference cycles is zero) in any [Alive Supervisions](#page-7-8) of the [Supervised Entity](#page-8-1) Instance AND

2. If all the results of [Deadline Supervision](#page-7-9) and [Logical Supervision](#page-8-4) of

THEN the [Platform Health Management](#page-8-0) shall change the [Local Supervision](#page-8-3) [Status](#page-8-3) to LOCAL\_STATUS\_OK.c*[\(RS\\_PHM\\_00111\)](#page-17-0)* See transition (5) in figure [7.3.](#page-26-2)

<span id="page-28-2"></span>**[SWS\_PHM\_00210]**{DRAFT} dIf the [Supervised Entity](#page-8-1) Instance was in [Local](#page-8-3)

1. If at least one [Alive Supervisions](#page-7-8) of the [Supervised Entity](#page-8-1) Instance has permanent failure (counter for failed Alive Supervision reference cycles ex-

2. If at least one result of [Deadline Supervision](#page-7-9) or [Logical Supervision](#page-8-4)

THEN the [Platform Health Management](#page-8-0) shall change the [Local Supervision](#page-8-3) [Status](#page-8-3) to LOCAL\_STATUS\_EXPIRED. Supervisions ([Alive Supervision](#page-7-8), [Dead](#page-7-9)[line Supervision](#page-7-9) and [Logical Supervision](#page-8-4)) shall be stopped on reaching state LOCAL\_STATUS\_EXPIRED. Supervisions shall be restarted only on reaching

<span id="page-28-0"></span>**[SWS\_PHM\_00211]**{DRAFT} dIf the [Supervised Entity](#page-8-1) Instance was in [Lo](#page-8-3)[cal Supervision Status](#page-8-3) LOCAL\_STATUS\_OK and if the process corresponding to the [Supervised Entity](#page-8-1) Instance is terminated, then the [Platform](#page-8-0) [Health Management](#page-8-0) shall change the [Local Supervision Status](#page-8-3) to LO-CAL\_STATUS\_DEACTIVATED and the counter for failed Alive Supervision reference cycles shall be set to zero (0).c*[\(RS\\_PHM\\_00111,](#page-17-0) [RS\\_PHM\\_00104\)](#page-16-1)* See transition (7)

29 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

ceeds failure tolerance [failedReferenceCyclesTolerance](#page-67-2)) OR

state LOCAL\_STATUS\_OK.c*[\(RS\\_PHM\\_00111\)](#page-17-0)* See transition (6) in figure [7.3.](#page-26-2)

failure tolerance [failedReferenceCyclesTolerance](#page-67-2)) AND

the [Supervised Entity](#page-8-1) Instance are correct,

[Status](#page-8-3) in LOCAL\_STATUS\_FAILED.c*[\(RS\\_PHM\\_00111\)](#page-17-0)*

[Supervision Status](#page-8-3) LOCAL\_STATUS\_FAILED AND:

the [Supervised Entity](#page-8-1) Instance are correct,

[Supervision Status](#page-8-3) LOCAL\_STATUS\_FAILED AND:

of the [Supervised Entity](#page-8-1) Instance is incorrect,

in figure [7.3.](#page-26-2)

[clesTolerance](#page-67-2)) AND

<span id="page-29-1"></span>**[SWS\_PHM\_00212]**{DRAFT} dIf the [Supervised Entity](#page-8-1) Instance was in [Lo](#page-8-3)[cal Supervision Status](#page-8-3) LOCAL\_STATUS\_FAILED and if the process corresponding to the [Supervised Entity](#page-8-1) Instance is terminated, then the [Plat](#page-8-0)[form Health Management](#page-8-0) shall change the [Local Supervision Status](#page-8-3) to LOCAL\_STATUS\_DEACTIVATED and the counter for failed Alive Supervision reference cycles shall be set to zero (0).c*[\(RS\\_PHM\\_00111,](#page-17-0) [RS\\_PHM\\_00104\)](#page-16-1)* See transi-

<span id="page-29-2"></span>**[SWS\_PHM\_00213]**{DRAFT} dIf the [Supervised Entity](#page-8-1) Instance was in [Local](#page-8-3)

the [Platform Health Management](#page-8-0) shall not perform any Supervisions for this [Supervised Entity](#page-8-1) and keep the [Local Supervision Status](#page-8-3) in the state LO-

<span id="page-29-3"></span>**[SWS\_PHM\_00214]**{DRAFT} dIf the [Supervised Entity](#page-8-1) Instance was in [Local](#page-8-3) [Supervision Status](#page-8-3) LOCAL\_STATUS\_DEACTIVATED and there is a switch to a [Supervision Mode](#page-8-5) (due to change in corresponding [Function Group](#page-7-5) State) in which the [Supervised Entity](#page-8-1) Instance is configured to be monitored, once the execution of the process corresponding to the [Supervised Entity](#page-8-1) Instance starts in the new [Supervision Mode](#page-8-5), the [Platform Health Management](#page-8-0) shall change the [Local Supervision Status](#page-8-3) to LOCAL\_STATUS\_OK.c*[\(RS\\_PHM\\_-](#page-17-0)*

<span id="page-29-4"></span>**[SWS\_PHM\_00215]**{DRAFT} dIf the [Supervised Entity](#page-8-1) Instance was in [Lo](#page-8-3)[cal Supervision Status](#page-8-3) LOCAL\_STATUS\_EXPIRED and the corresponding process is terminated (this could be due to recovery action of change in [Func](#page-7-5)[tion Group](#page-7-5) State which terminates the faulty process), then the [Platform](#page-8-0) [Health Management](#page-8-0) shall change the [Local Supervision Status](#page-8-3) to LO-CAL\_STATUS\_DEACTIVATED and the counter for failed Alive Supervision reference

cycles shall be set to zero (0).c*[\(RS\\_PHM\\_00111\)](#page-17-0)* See transition (4) in figure [7.3.](#page-26-2)

Based on the [Local Supervision Status](#page-8-3) of all [Supervised Entity](#page-8-1) Instances of a software subsystem, the [Global Supervision Status](#page-7-7) is computed. Part/w-

The [Global Supervision Status](#page-7-7) has similar values as the [Local](#page-8-3) [Supervision Status](#page-8-3). The main differences are the addition of the GLOBAL\_STATUS\_STOPPED value. Figure [7.4](#page-31-2) shows the values and transitions

30 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

• there is a switch to a [Supervision Mode](#page-8-5) wherein the [Supervised Entity](#page-8-1)

[Supervision Status](#page-8-3) LOCAL\_STATUS\_DEACTIVATED then, unless

Instance is configured to be monitored AND

*[00111,](#page-17-0) [RS\\_PHM\\_00104\)](#page-16-1)* See transition (9) in figure [7.3.](#page-26-2)

<span id="page-29-0"></span>**7.5.2 Determination of Global Supervision Status**

hole of a [Function Group](#page-7-5) is considered as a subsystem.

• the execution of the corresponding process is started,

CAL\_STATUS\_DEACTIVATED.c*[\(RS\\_PHM\\_00111,](#page-17-0) [RS\\_PHM\\_00104\)](#page-16-1)*

tion (10) in figure [7.3.](#page-26-2)

between them.

A change in [Global Supervision Status](#page-7-7) can be logged by Platform Health Man-

[Global Supervision Status](#page-7-7) is "worst-of" all included [Local Supervision](#page-8-3)

<span id="page-30-1"></span>**[SWS\_PHM\_00219]**{DRAFT} dThe [Platform Health Management](#page-8-0) shall calculate the [Global Supervision Status](#page-7-7) of each configured [GlobalSupervision](#page-67-1).c

Whether the evaluation of [Global Supervision Status](#page-7-7) and the [Local Super](#page-8-3)[vision Status](#page-8-3) that it aggregates is time triggered (periodic evaluation) or event triggered (on availability of a new result for [Alive Supervision](#page-7-8) / [Deadline Su](#page-7-9)[pervision](#page-7-9) / [Logical Supervision](#page-8-4)) is up to Adaptive Platform Vendor's decision.

<span id="page-30-0"></span>**[SWS\_PHM\_00216]**{DRAFT} dThe [Platform Health Management](#page-8-0) shall have the [Global Supervision Statuses](#page-7-7) GLOBAL\_STATUS\_OK, GLOBAL\_STATUS\_DEACTIVATED, GLOBAL\_STATUS\_FAILED, GLOBAL\_STATUS\_EXPIRED and GLOBAL\_STATUS\_STOPPED, see [ara::-](#page-49-7)

31 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[phm::GlobalSupervisionStatus](#page-49-7).c*[\(RS\\_PHM\\_00111\)](#page-17-0)* See also figure [7.4.](#page-31-2)

agement for test/debugging purposes.

[Statuses](#page-8-3).

*[\(RS\\_PHM\\_00111\)](#page-17-0)*

<span id="page-31-2"></span>**Figure 7.4: Global Supervision Status**

<span id="page-31-0"></span>**[SWS\_PHM\_00217]**{DRAFT} dThe [Platform Health Management](#page-8-0) shall have one [Global Supervision Status](#page-7-7) for a software subsystem.c*[\(RS\\_PHM\\_00111\)](#page-17-0)* Note: In [AUTOSAR Adaptive Platform](#page-7-3) whole or part of a [Function Group](#page-7-5) is

<span id="page-31-1"></span>**[SWS\_PHM\_00218]**{DRAFT} dThe [Global Supervision Status](#page-7-7) shall be initialized with GLOBAL\_STATUS\_DEACTIVATED.c*[\(RS\\_PHM\\_00111\)](#page-17-0)* See transition (1) in

The [Platform Health Management](#page-8-0) provides a feature to postpone the error reaction (the error reaction being not setting a correct watchdog trigger condition) for a

32 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

configurable amount of time, named [expiredSupervisionTolerance](#page-74-4).

considered as software subsystem.

figure [7.4.](#page-31-2)

The Expired Supervision Tolerance is implemented within the state machine of the [Global Supervision Status](#page-7-7). The defined state machine is in the state

<span id="page-32-0"></span>**[SWS\_PHM\_00220]**{DRAFT} dIf the [Global Supervision Status](#page-7-7) was GLOBAL\_STATUS\_DEACTIVATED, the [Local Supervision Status](#page-8-3) of at least one [Supervised Entity](#page-8-1) Instance is LOCAL\_STATUS\_ OK and no [Supervised](#page-8-1) [Entity](#page-8-1) Instance is in [Local Supervision Status](#page-8-3) LOCAL\_STATUS\_FAILED or LOCAL\_STATUS\_EXPIRED, then the [Platform Health Management](#page-8-0) shall change the [Global Supervision Status](#page-7-7) to GLOBAL\_STATUS\_OK.c*[\(RS\\_PHM\\_-](#page-17-0)*

<span id="page-32-1"></span>**[SWS\_PHM\_00221]**{DRAFT} dIf the [Global Supervision Status](#page-7-7) was GLOBAL\_STATUS\_OK, the [Local Supervision Status](#page-8-3) of at least one [Su](#page-8-1)[pervised Entity](#page-8-1) Instance is LOCAL\_STATUS\_OK and no [Supervised Entity](#page-8-1) Instance is in [Local Supervision Status](#page-8-3) LOCAL\_STATUS\_FAILED or LO-CAL\_STATUS\_EXPIRED, then the [Platform Health Management](#page-8-0) shall keep the

<span id="page-32-2"></span>**[SWS\_PHM\_00222]**{DRAFT} dIf the [Global Supervision Sta](#page-7-7)[tus](#page-7-7) was GLOBAL\_STATUS\_OK or GLOBAL\_STATUS\_FAILED or GLOBAL\_STATUS\_EXPIRED or GLOBAL\_STATUS\_STOPPED AND the [Local Supervision Status](#page-8-3) of all [Supervised Entitys](#page-8-1) is LO-CAL\_STATUS\_DEACTIVATED, then the [Platform Health Management](#page-8-0) shall set the [Global Supervision Status](#page-7-7) to GLOBAL\_STATUS\_DEACTIVATED and stop measuring Expired Supervision Time.c*[\(RS\\_PHM\\_00111\)](#page-17-0)* See transitions (6),

<span id="page-32-3"></span>**[SWS\_PHM\_00223]**{DRAFT} dIf the [Global Supervision Status](#page-7-7) was GLOBAL\_STATUS\_OK, the [Local Supervision Status](#page-8-3) of at least one [Su](#page-8-1)[pervised Entity](#page-8-1) Instance is LOCAL\_STATUS\_FAILED and no [Supervised](#page-8-1) [Entity](#page-8-1) Instance is in [Local Supervision Status](#page-8-3) LOCAL\_STATUS\_EXPIRED, then the [Platform Health Management](#page-8-0) shall change the [Global Supervision](#page-7-7) [Status](#page-7-7) to GLOBAL\_STATUS\_FAILED.c*[\(RS\\_PHM\\_00111\)](#page-17-0)* See transition (7) in figure

The [Platform Health Management](#page-8-0) supports a feature to delay the error reaction (switching to GLOBAL\_STATUS\_STOPPED) for a configurable amount of time. This could be used to allow clean-up activities before a watchdog reset, e.g. writing the

<span id="page-32-4"></span>**[SWS\_PHM\_00224]**{DRAFT} dIf the [Global Supervision Status](#page-7-7) was GLOBAL\_STATUS\_OK, the [Local Supervision Status](#page-8-3) of at least one [Su](#page-8-1)[pervised Entity](#page-8-1) Instance is LOCAL\_STATUS\_EXPIRED and the [expired-](#page-74-4)[SupervisionTolerance](#page-74-4) is configured to a value larger than zero, then the [Platform Health Management](#page-8-0) shall change the [Global Supervision Sta](#page-7-7)[tus](#page-7-7) to GLOBAL\_STATUS\_EXPIRED and start measuring Expired Supervision Time.c

33 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*[\(RS\\_PHM\\_00111,](#page-17-0) [RS\\_PHM\\_00112\)](#page-17-1)* See transition (8) in figure [7.4.](#page-31-2)

[Global Supervision Status](#page-7-7) GLOBAL\_STATUS\_OK.c*[\(RS\\_PHM\\_00111\)](#page-17-0)*

GLOBAL\_STATUS\_EXPIRED while the error reaction is postponed.

*[00111\)](#page-17-0)* See transition (2) in figure [7.4.](#page-31-2)

(14), (15) and (16) in figure [7.4.](#page-31-2)

error cause, writing NVRAM data.

[7.4.](#page-31-2)

<span id="page-33-0"></span>**[SWS\_PHM\_00225]**{DRAFT} dIf the [Global Supervision Status](#page-7-7) was GLOBAL\_STATUS\_OK, the [Local Supervision Status](#page-8-3) of at least one [Super](#page-8-1)[vised Entity](#page-8-1) Instance is LOCAL\_STATUS\_EXPIRED and the [expiredSupervi](#page-74-4)[sionTolerance](#page-74-4) is configured to zero, then the [Platform Health Management](#page-8-0) shall change the [Global Supervision Status](#page-7-7) to GLOBAL\_STATUS\_STOPPED.c

<span id="page-33-1"></span>**[SWS\_PHM\_00226]**{DRAFT} dIf the [Global Supervision Status](#page-7-7) was GLOBAL\_STATUS\_ FAILED, the [Local Supervision Status](#page-8-3) of at least one [Supervised Entity](#page-8-1) Instance is LOCAL\_STATUS\_FAILED and no [Supervised](#page-8-1) [Entity](#page-8-1) Instance is in [Local Supervision Status](#page-8-3) LOCAL\_STATUS\_EXPIRED, then the [Platform Health Management](#page-8-0) shall keep the [Global Supervision](#page-7-7)

<span id="page-33-2"></span>**[SWS\_PHM\_00227]**{DRAFT} dIf the [Global Supervision Status](#page-7-7) was GLOBAL\_STATUS\_ FAILED, the [Local Supervision Status](#page-8-3) of at least one [Supervised Entity](#page-8-1) Instance is LOCAL\_STATUS\_OK and no [Supervised](#page-8-1) [Entity](#page-8-1) Instance is in [Local Supervision Status](#page-8-3) LOCAL\_STATUS\_FAILED or LOCAL\_STATUS\_EXPIRED, then the [Platform Health Management](#page-8-0) shall change the [Global Supervision Status](#page-7-7) to GLOBAL\_STATUS\_OK.c*[\(RS\\_PHM\\_-](#page-17-0)*

<span id="page-33-3"></span>**[SWS\_PHM\_00228]**{DRAFT} dIf the [Global Supervision Status](#page-7-7) was GLOBAL\_STATUS\_FAILED, the [Local Supervision Status](#page-8-3) of at least one [Supervised Entity](#page-8-1) Instance is LOCAL\_STATUS\_EXPIRED and the [expired-](#page-74-4)[SupervisionTolerance](#page-74-4) is configured to a value larger than zero, then the [Platform Health Management](#page-8-0) shall change the [Global Supervision Sta](#page-7-7)[tus](#page-7-7) to GLOBAL\_STATUS\_EXPIRED and start measuring Expired Supervision Time.c

<span id="page-33-4"></span>**[SWS\_PHM\_00229]**{DRAFT} dIf the [Global Supervision Status](#page-7-7) was GLOBAL\_STATUS\_FAILED, the [Local Supervision Status](#page-8-3) of at least one [Supervised Entity](#page-8-1) Instance is LOCAL\_STATUS\_EXPIRED and the [ex](#page-74-4)[piredSupervisionTolerance](#page-74-4) is configured to zero, then the [Platform](#page-8-0) [Health Management](#page-8-0) shall change the [Global Supervision Status](#page-7-7) to GLOBAL\_STATUS\_STOPPED.c*[\(RS\\_PHM\\_00111,](#page-17-0) [RS\\_PHM\\_00112\)](#page-17-1)* See transition

<span id="page-33-5"></span>**[SWS\_PHM\_00230]**{DRAFT} dIf the [Global Supervision Status](#page-7-7) was GLOBAL\_STATUS\_EXPIRED, the [Local Supervision Status](#page-8-3) of at least one [Supervised Entity](#page-8-1) Instance is LOCAL\_STATUS\_EXPIRED and the measured Expired Supervision Time is less than the configured [expiredSupervision-](#page-74-4)[Tolerance](#page-74-4), then the [Platform Health Management](#page-8-0) shall keep the [Global](#page-7-7) [Supervision Status](#page-7-7) GLOBAL\_STATUS\_EXPIRED.c*[\(RS\\_PHM\\_00111,](#page-17-0) [RS\\_-](#page-17-1)*

<span id="page-33-6"></span>**[SWS\_PHM\_00231]**{DRAFT} dIf the [Global Supervision Status](#page-7-7) was GLOBAL\_STATUS\_EXPIRED, the [Local Supervision Status](#page-8-3) of at least one [Supervised Entity](#page-8-1) Instance is LOCAL\_STATUS\_EXPIRED and the measured

34 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*[\(RS\\_PHM\\_00111,](#page-17-0) [RS\\_PHM\\_00112\)](#page-17-1)* See transition (11) in figure [7.4.](#page-31-2)

*[\(RS\\_PHM\\_00111,](#page-17-0) [RS\\_PHM\\_00112\)](#page-17-1)* See transition (9) in figure [7.4.](#page-31-2)

[Status](#page-7-7) GLOBAL\_STATUS\_FAILED.c*[\(RS\\_PHM\\_00111\)](#page-17-0)*

*[00111\)](#page-17-0)* See transition (10) in figure [7.4.](#page-31-2)

(12) in figure [7.4.](#page-31-2)

*[PHM\\_00112\)](#page-17-1)*

Expired Supervision Time is equal to or greater than the configured [expiredSu](#page-74-4)[pervisionTolerance](#page-74-4), then the [Platform Health Management](#page-8-0) shall change the [Global Supervision Status](#page-7-7) to GLOBAL\_STATUS\_STOPPED.c*[\(RS\\_PHM\\_-](#page-17-0)*

<span id="page-34-0"></span>**[SWS\_PHM\_00232]**{DRAFT} dIf the [Global Supervision Status](#page-7-7) was GLOBAL\_STATUS\_STOPPED and the [Local Supervision Status](#page-8-3) of at least one [Supervised Entity](#page-8-1) Instance is LOCAL\_STATUS\_EXPIRED, then the [Platform Health Management](#page-8-0) shall keep the [Global Supervision Status](#page-7-7)

<span id="page-34-1"></span>**[SWS\_PHM\_00233]**{DRAFT} dIf the [Global Supervision Status](#page-7-7) was GLOBAL\_STATUS\_EXPIRED, the [Local Supervision Status](#page-8-3) of at least one [Supervised Entity](#page-8-1) Instance is LOCAL\_STATUS\_OK and no [Su](#page-8-1)[pervised Entity](#page-8-1) Instance is in [Local Supervision Status](#page-8-3) LO-CAL\_STATUS\_DEACTIVATED, then the [Platform Health Management](#page-8-0) shall change the [Global Supervision Status](#page-7-7) to GLOBAL\_STATUS\_OK and stop measuring Expired Supervision Time.c*[\(RS\\_PHM\\_00111\)](#page-17-0)* See transition (18) in figure

<span id="page-34-2"></span>**[SWS\_PHM\_00234]**{DRAFT} dIf the [Global Supervision Status](#page-7-7) was GLOBAL\_STATUS\_EXPIRED, the [Local Supervision Status](#page-8-3) of at least one [Supervised Entity](#page-8-1) Instance is LOCAL\_STATUS\_FAILED and no [Supervised](#page-8-1) [Entity](#page-8-1) Instance is in [Local Supervision Status](#page-8-3) LOCAL\_STATUS\_EXPIRED, then the [Platform Health Management](#page-8-0) shall change the [Global Supervision](#page-7-7) [Status](#page-7-7) to GLOBAL\_STATUS\_FAILED and stop measuring Expired Supervision

<span id="page-34-3"></span>**[SWS\_PHM\_00235]**{DRAFT} dIf the [Global Supervision Status](#page-7-7) was GLOBAL\_STATUS\_STOPPED, the [Local Supervision Status](#page-8-3) of at least one [Supervised Entity](#page-8-1) Instance is LOCAL\_STATUS\_OK and no [Supervised](#page-8-1) [Entity](#page-8-1) Instance is in [Local Supervision Status](#page-8-3) LOCAL\_STATUS\_FAILED or LOCAL\_STATUS\_EXPIRED, then the [Platform Health Management](#page-8-0) shall change the [Global Supervision Status](#page-7-7) to GLOBAL\_STATUS\_OK and stop measuring Expired Supervision Time.c*[\(RS\\_PHM\\_00111\)](#page-17-0)* See transition (20) in figure

<span id="page-34-4"></span>**[SWS\_PHM\_00236]**{DRAFT} dIf the [Global Supervision Status](#page-7-7) was GLOBAL\_STATUS\_STOPPED, the [Local Supervision Status](#page-8-3) of at least one [Supervised Entity](#page-8-1) Instance is LOCAL\_STATUS\_FAILED and no [Supervised](#page-8-1) [Entity](#page-8-1) Instance is in [Local Supervision Status](#page-8-3) LOCAL\_STATUS\_EXPIRED, then the [Platform Health Management](#page-8-0) shall change the [Global Supervision](#page-7-7) [Status](#page-7-7) to GLOBAL\_STATUS\_FAILED and stop measuring Expired Supervision

<span id="page-34-5"></span>**[SWS\_PHM\_00237]**{DRAFT} dIf the [Global Supervision Status](#page-7-7) was GLOBAL\_STATUS\_DEACTIVATED, the [Local Supervision Status](#page-8-3) of at least one [Supervised Entity](#page-8-1) Instance is LOCAL\_STATUS\_FAILED and

35 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*[00111,](#page-17-0) [RS\\_PHM\\_00112\)](#page-17-1)* See transition (13) in figure [7.4.](#page-31-2)

Time.c*[\(RS\\_PHM\\_00111\)](#page-17-0)* See transition (17) in figure [7.4.](#page-31-2)

Time.c*[\(RS\\_PHM\\_00111\)](#page-17-0)* See transition (19) in figure [7.4.](#page-31-2)

GLOBAL\_STATUS\_STOPPED.c*[\(RS\\_PHM\\_00111\)](#page-17-0)*

[7.4.](#page-31-2)

[7.4.](#page-31-2)

no [Supervised Entity](#page-8-1) Instance is in [Local Supervision Status](#page-8-3) LO-CAL\_STATUS\_EXPIRED, then the [Platform Health Management](#page-8-0) shall change the [Global Supervision Status](#page-7-7) to GLOBAL\_STATUS\_FAILED.c*[\(RS\\_PHM\\_-](#page-17-0)*

<span id="page-35-1"></span>**[SWS\_PHM\_00238]**{DRAFT} dIf the [Global Supervision Status](#page-7-7) was GLOBAL\_STATUS\_DEACTIVATED, the [Local Supervision Status](#page-8-3) of at least one [Supervised Entity](#page-8-1) Instance is LOCAL\_STATUS\_EXPIRED and the [expiredSupervisionTolerance](#page-74-4) is configured to a value larger than zero, then the [Platform Health Management](#page-8-0) shall change the [Global Supervision](#page-7-7) [Status](#page-7-7) to GLOBAL\_STATUS\_EXPIRED and start measuring Expired Supervision

<span id="page-35-2"></span>**[SWS\_PHM\_00239]**{DRAFT} dIf the [Global Supervision Status](#page-7-7) was GLOBAL\_STATUS\_DEACTIVATED, the [Local Supervision Status](#page-8-3) of at least one [Supervised Entity](#page-8-1) Instance is LOCAL\_STATUS\_EXPIRED and the [expiredSupervisionTolerance](#page-74-4) is configured to zero, then the [Plat](#page-8-0)[form Health Management](#page-8-0) shall change the [Global Supervision Status](#page-7-7) to GLOBAL\_STATUS\_STOPPED.c*[\(RS\\_PHM\\_00111,](#page-17-0) [RS\\_PHM\\_00112\)](#page-17-1)* See transition

The scope of [Platform Health Management](#page-8-0) is to monitor the safety relevant [Pro](#page-8-2)[cesss](#page-8-2) on the platform and report detect failures to State Management. If a failure in State Management is detected, [Platform Health Management](#page-8-0) can trigger a reac-

36 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

Time.c*[\(RS\\_PHM\\_00111,](#page-17-0) [RS\\_PHM\\_00112\)](#page-17-1)* See transition (4) in figure [7.4.](#page-31-2)

*[00111\)](#page-17-0)* See transition (3) in figure [7.4.](#page-31-2)

(5) in figure [7.4.](#page-31-2)

<span id="page-35-0"></span>**7.6 Recovery actions**

tion via hardware watchdog.

**Figure 7.5: Platform Health Management and the environment**

37 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-37-0"></span>**7.6.1 Notificaton to State Management**

or stop triggering the serviced watchdog.

other state.

*[RS\\_HM\\_09249\)](#page-13-2)*

*[RS\\_PHM\\_09255\)](#page-18-0)*

ured for [Platform Health Management](#page-8-0).

The [Platform Health Management](#page-8-0) debounces the failures of [Supervised En](#page-8-1)[titys](#page-8-1), see the status LOCAL\_STATUS\_FAILED in chapter [7.5.](#page-25-0) After the debouncing, a recovery action is necessary. Thus, [Platform Health Management](#page-8-0) notifies State Management. State Management as a coordinator of the platform can decide how a detected failure shall be handled and can trigger corresponding recovery actions. In most cases this might include switching the faulty [Function Group](#page-7-5) to an-

According to ISO 26262, it has to be ensured that a reaction is triggered after a safetyrelevant failure occurred. Therefore, [Platform Health Management](#page-8-0) has to make sure that State Management receives the notification on a detected failure. The [Plat](#page-8-0)[form Health Management](#page-8-0) monitors the return of the [RecoveryHandler](#page-59-6) with a configurable timeout. If State Management will not regularly return from the [Recov](#page-59-6)[eryHandler](#page-59-6) in time, the PHM will do its own countermeasures by wrongly triggering

<span id="page-37-1"></span>**[SWS\_PHM\_00101]**{DRAFT} **Notification to State Management due to Supervision failure** dIf the status of the mapped [GlobalSupervision](#page-67-1) via [RecoveryNotificationToPPortPrototypeMapping](#page-72-0) switches to state GLOBAL\_STATUS\_STOPPED, the Platform Health Management shall notify State Management via the method [RecoveryHandler](#page-59-6). The parameter [executionError](#page-60-5) shall contain the corresponding [Function Group](#page-7-5) and the current [ProcessExe](#page-71-1)[cutionError](#page-71-1). The parameter [supervision](#page-60-6) shall contain the [TypeOfSupervision](#page-52-3) which causes the transition to state GLOBAL\_STATUS\_STOPPED.c*[\(RS\\_HM\\_09159,](#page-13-6)*

Note: A [GlobalSupervision](#page-67-1) corresponds to whole or part of a [Function Group](#page-7-5), i.e. for each [GlobalSupervision](#page-67-1) always the same [Function Group](#page-7-5) is reported. The [ProcessExecutionError](#page-71-1) is defined within the [StartupConfig](#page-73-0), wherefore the

<span id="page-37-2"></span>**[SWS\_PHM\_00102]**{OBSOLETE} **Notification to State Management due to [Health Status](#page-7-6)** dIf the [Health Status](#page-7-6) of a [Health Channel](#page-7-11) switches and a reaction of State Management is required, i.e. [PhmHealthChannelStatus](#page-70-5).[trig](#page-70-6)[gersRecoveryNotification](#page-70-6) equals true for the corresponding [PhmHealthChan](#page-70-5)[nelStatus](#page-70-5).[statusId](#page-70-2), the Platform Health Management shall notify State Management via the method [RecoveryHandler](#page-63-4). The parameter [healthStatusId](#page-63-5) shall be passed from the method [ReportHealthStatus](#page-56-4).c*[\(RS\\_HM\\_09159,](#page-13-6) [RS\\_HM\\_09249,](#page-13-2)*

This means that the information about whether a reaction is required has to be config-

<span id="page-37-3"></span>**[SWS\_PHM\_00104]**{DRAFT} **Reaction on timeout for notification to State Management** dIf after sending a notification on a failure to State Management via the method [RecoveryHandler](#page-59-6) no acknowledgment by State Management is received [b](#page-8-0)efore [RecoveryNotification](#page-72-1).[recoveryNotificationTimeout](#page-72-2), [Platform](#page-8-0)

38 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

executionError.executionError depends on the current used [StartupConfig](#page-73-0).

[Health Management](#page-8-0) shall stop calling [WatchdogInterface::AliveNotifica](#page-77-4)[tion](#page-77-4) and call [WatchdogInterface::FireWatchdogReaction](#page-77-5).c*[\(RS\\_HM\\_09159,](#page-13-6)*

<span id="page-38-1"></span>**[SWS\_PHM\_01147]**{DRAFT} **Enable handler** d[Platform Health Management](#page-8-0) shall enable potential invocations of [RecoveryHandler](#page-59-6) when [Offer](#page-60-7) is called.c*[\(RS\\_-](#page-13-6)*

<span id="page-38-2"></span>**[SWS\_PHM\_01148]**{DRAFT} **Disable handler** d[Platform Health Management](#page-8-0) shall disable invocations of [RecoveryHandler](#page-59-6) when [StopOffer](#page-60-8) is called.c*[\(RS\\_-](#page-13-6)*

The [Platform Health Management](#page-8-0) is the only Functional Cluster with an interface to the hardware watchdog. Therefore, the watchdog supervises [Platform Health](#page-8-0) [Management](#page-8-0) and PHM can initiate a reaction of the watchdog by stop triggering or by sending a false trigger. Since this reaction means usually a reset of the machine, it has an impact on all functions and should be used only as a last resort in order to ensure freedom from interference. Failures that require a watchdog reaction are supervision failures in State Management and Execution Management since in these cases a recovery action via State Management as described in section [7.6.1](#page-37-0) is not

[Platform Health Management](#page-8-0) handles the hardware watchdog via the WatchdogInterface. PHM indicates aliveness to WatchdogInterface cyclically. WatchdogInterface will trigger the hardware watchdog correctly as long as PHM indicates aliveness. If PHM does not report aliveness in configured time, WatchdogInterface shall

In case a critical failure is detected, PHM can trigger recovery action through Watch-

<span id="page-38-4"></span>**[SWS\_PHM\_00106]**{DRAFT} **Recovery Action for Failures in Execution or State Management** dAs long as no [Global Supervision Status](#page-7-7) corresponding to State Management or Execution Management has reached state GLOBAL\_STATUS\_STOPPED and Notification to State Management has not failed, [Platform Health Management](#page-8-0) shall call [WatchdogInterface::AliveNoti-](#page-77-4)

<span id="page-38-3"></span>**[SWS\_PHM\_00105]**{DRAFT} **Recovery Action for Failures in Execution Management or State Management** dIf the [Global Supervision Sta](#page-7-7)[tus](#page-7-7) corresponding to State Management or Execution Management switches to GLOBAL\_STATUS\_STOPPED, [Platform Health Management](#page-8-0) shall stop calling [WatchdogInterface::AliveNotification](#page-77-4) and call [WatchdogInterface::-](#page-77-5)

39 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[fication](#page-77-4) periodically.c*[\(RS\\_HM\\_09249,](#page-13-2) [RS\\_HM\\_09226\)](#page-13-7)*

[FireWatchdogReaction](#page-77-5).c*[\(RS\\_HM\\_09249,](#page-13-2) [RS\\_HM\\_09226\)](#page-13-7)*

*[RS\\_HM\\_09249,](#page-13-2) [RS\\_HM\\_09226\)](#page-13-7)*

<span id="page-38-0"></span>**7.6.2 Handling of Hardware Watchdog**

*[HM\\_09159\)](#page-13-6)*

*[HM\\_09159\)](#page-13-6)*

possible.

dogInterface.

initiate watchdog reaction.

Configuration of recovery actions within [Platform Health Management](#page-8-0) has one

1. [recoveryNotificationTimeout](#page-72-2): the maximum acceptable amount of time [Platform Health Management](#page-8-0) waits for an acknowledgment by State Man-

40 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-39-0"></span>**7.6.3 Configuration Parameters**

agement after sending the notification.

parameter:

<span id="page-40-0"></span>**7.7 Multiple processes and multiple instances**

can be done by a call to the function

[Channel](#page-7-11) in the meta-model.

During the application deployment phase, a single [Supervised Entity](#page-8-1) or a single [Health Channel](#page-7-11) may be instanciated several times: this happens for example when the same C++ object class representing a [Supervised Entity](#page-8-1) or a [Health Chan](#page-7-11)[nel](#page-7-11) is explicitly instanciated inside the code or when the same executable containing the [Supervised Entity](#page-8-1) or the [Health Channel](#page-7-11) is started/run multiple times. In such a case, each instance of the [Supervised Entity](#page-8-1) is individually supervised,

In order to identify the relevant instance of the [Supervised Entity](#page-8-1) or [Health](#page-7-11) [Channel](#page-7-11), the reference to meta-model name of the specific instance is used. This

The parameter metaModelIdentifier is actually a meta-model related string in the syntax <shortname context1>/<shortname context2>/.../<shortname contextN>/<shortname of PortPrototype>, where the shortname of the Port Prototype corresponds to the Port representing the [Supervised Entity](#page-8-1) or [Health](#page-7-11)

<span id="page-40-1"></span>**Figure 7.6: Example of multiple instance of the same Supervised Entity**

41 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

each of them generating an instance of the [Local Supervision Status](#page-8-3).

ara::core::InstanceSpecifier (StringView metaModelIdentifier);

that is defined in the Autosar Adaptive Platform Core specification [\[8\]](#page-9-10).

Figure [7.6](#page-40-1) shows an example of a single [Supervised Entity](#page-8-1) (called SE\_A) belonging to a unique SW Component (SWCompontent\_X in the example). SWComponent\_X is instanciated explicitly twice in the same process (Process 1) and another time in a different process/application (process 2). In such a case, three instances of the Port

<span id="page-41-0"></span>**Figure 7.7: Example for Instance Specifier and context**

Figure [7.7](#page-41-0) shows a more complex example to demonstrate multiple levels of context. In the figure, all RPortPrototypes shown are referring to PHM [Supervised Entity](#page-8-1) interface. <shortname context1> is the short name of the executable. The other contexts, i.e. <shortname context2> to <shortname contextN>, represent the different levels of composition. See [\[8\]](#page-9-10) for details on the syntax of Instance Specifier.

42 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

Prototype representing the [Supervised Entity](#page-8-1) are created.

Using the naming and composition presented in figure [7.7,](#page-41-0) the following strings are

• exe0/RootSWCP\_0/SwComponentPrototype\_10/SwComponentPrototype\_0/RPort\_0

• exe0/RootSWCP\_0/SwComponentPrototype\_10/SwComponentPrototype\_0/RPort\_1

• exe0/RootSWCP\_0/SwComponentPrototype\_10/SwComponentPrototype\_1/Rport\_y

• exe0/RootSWCP\_0/SwComponentPrototype\_10/SwComponentPrototype\_2/RPort\_0

• exe0/RootSWCP\_0/SwComponentPrototype\_10/SwComponentPrototype\_2/RPort\_1

43 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

• exe0/RootSWCP\_0/SwComponentPrototype\_3/RPort\_0

• exe0/RootSWCP\_0/SwComponentPrototype\_3/RPort\_1

possible instance specifiers:

<span id="page-43-0"></span>**7.8 Functional cluster life-cycle**

The startup behavior of [Platform Health Management](#page-8-0) functional cluster will be

Using ara::core::Deinitialize, all functional clusters with direct ARA interfaces can be shut down. When [Platform Health Management](#page-8-0) functional cluster is shut down, all configured supervisions are terminated. It is the integrators responsibility to make correct use of the shutdown mechanism. Details for ensuring safe execution are

44 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-43-1"></span>**7.8.1 Startup**

<span id="page-43-2"></span>**7.8.2 Shutdown**

given in [\[11\]](#page-9-13).

specified in a future release.

<span id="page-44-0"></span>**8 API specification**

This section describes the header files of the ara::phm API.

For each [Supervised Entity](#page-8-1), a separate namespace is generated.

define the namespace unique, e.g. by using the company domain name.

The generated header files provide the generated types for [Supervised Entitys](#page-8-1)

Namespaces are used to separate the definition of services from each other to prevent name conflicts and they allow to use reasonably short names. It is recommended to

<span id="page-44-3"></span>**[SWS\_PHM\_01005] Namespace of generated header files for a [Supervised En](#page-8-1)[tity](#page-8-1)** dBased on the [symbol](#page-69-3) attributes of the ordered [SymbolProps](#page-75-0) aggregated by [PhmSupervisedEntityInterface](#page-70-1), the C++ namespace of a [Supervised En-](#page-8-1)

<sup>6</sup> namespace <PhmSupervisedEntityInterface.namespace[0].symbol> { <sup>7</sup> namespace <PhmSupervisedEntityInterface.namespace[1].symbol> {

<sup>9</sup> namespace <PhmSupervisedEntityInterface.namespace[n].symbol> {

<sup>15</sup> } // namespace <PhmSupervisedEntityInterface.namespace[n].symbol>

<sup>17</sup> } // namespace <PhmSupervisedEntityInterface.namespace[1].symbol> <sup>18</sup> } // namespace <PhmSupervisedEntityInterface.namespace[0].symbol>

with all namespace names converted to lower-case letters. These namespaces are taken from [namespace](#page-71-2) attribute configured under [PhmSupervisedEntityInter](#page-70-1)[face](#page-70-1). Also, see "Namespace" under "Service Interface" chapter in [\[12\]](#page-9-14).c*[\(RS\\_PHM\\_-](#page-14-0)*

45 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<sup>11</sup> namespace <PhmSupervisedEntityInterface.shortName> {

<sup>13</sup> } // namespace <PhmSupervisedEntityInterface.shortName>

<span id="page-44-1"></span>**8.1 API Header files**

and [Health Channels](#page-7-11).

[tity](#page-8-1) shall be:

3

5

10

14

19

21

*[00002\)](#page-14-0)*

<sup>12</sup> ...

<sup>1</sup> namespace ara { <sup>2</sup> namespace phm {

<sup>8</sup> namespace <...> {

<sup>16</sup> } // namespace <...>

<sup>22</sup> } // namespace phm <sup>23</sup> } // namespace ara

<sup>4</sup> namespace supervised\_entities {

<sup>20</sup> } // namespace supervised\_entities

<span id="page-44-2"></span>**8.1.1 [Supervised Entity](#page-8-1)**

So an example namespace could be e.g.

[\[SWS\\_PHM\\_01005\]](#page-44-3).c*[\(RS\\_PHM\\_00001\)](#page-14-1)*

[shortName](#page-73-1)c*[\(RS\\_PHM\\_00001\)](#page-14-1)*

with several files in the same folder.

<span id="page-45-0"></span>**8.1.2 [Health Channel](#page-7-11)**

[Supervised Entitys](#page-8-1).

<sup>1</sup> namespace ara { <sup>2</sup> namespace phm {

<sup>7</sup> namespace <...> {

<sup>3</sup> namespace health\_channels {

[Channel](#page-7-11) shall be:

4

9

13

<sup>11</sup> ...

[Entity](#page-8-1).

where:

platform vendor,

ara::phm::supervised\_entities::oem:body::headlights::low\_beam

with low\_beam being the name of the [Supervised Entity](#page-8-1) and body, headlights and low\_beam are namespaces used to organize and uniquely identify the [Supervised](#page-8-1)

<span id="page-45-2"></span>**[SWS\_PHM\_01020] Folder structure for [Supervised Entity](#page-8-1) files** dThe generated header files defined by [\[SWS\\_PHM\\_01002\]](#page-45-1) shall be located within the folder:

<folder>/ara/phm/supervised\_entities/<namespace[0]>/.../<namespace[n]>/

<folder> is the start folder for the ara::phm header files specific for a project or

<namespace[0]> ... <namespace[n]> are the namespace names as defined in

<span id="page-45-1"></span>**[SWS\_PHM\_01002] Generated header files for [Supervised Entitys](#page-8-1)** dThe [Platform Health Management](#page-8-0) shall provide one [Supervised Entity](#page-8-1) *header file* for each [PhmSupervisedEntityInterface](#page-70-1) defined in the input by using the file name <name>.h, where <name> is the [PhmSupervisedEntityInterface](#page-70-1)[.](#page-73-1)

So effectively, for each [Supervised Entity](#page-8-1), there is a separate generated file. There can be several [Supervised Entitys](#page-8-1) in the same namespace, which results

The generation of files/namespaces for [Health Channels](#page-7-11) is similar to the one of

<span id="page-45-3"></span>**[SWS\_PHM\_01113]**{OBSOLETE} **Namespace of generated header files for a [Health Channel](#page-7-11)** dBased on the [symbol](#page-69-3) attributes of the ordered [SymbolProps](#page-75-0) aggregated by [PhmHealthChannelInterface](#page-70-3), the C++ namespace of the [Health](#page-7-11)

<sup>5</sup> namespace <PhmHealthChannelInterface.namespace[0].symbol> { <sup>6</sup> namespace <PhmHealthChannelInterface.namespace[1].symbol> {

<sup>8</sup> namespace <PhmHealthChannelInterface.namespace[n].symbol> {

46 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<sup>10</sup> namespace <PhmHealthChannelInterface.shortName> {

<sup>12</sup> } // namespace <PhmHealthChannelInterface.shortName>

<sup>14</sup> } // namespace <PhmHealthChannelInterface.namespace[n].symbol>

<sup>16</sup> } // namespace <PhmHealthChannelInterface.namespace[1].symbol> <sup>17</sup> } // namespace <PhmHealthChannelInterface.namespace[0].symbol>

with all namespace names converted to lower-case letters. These namespaces are taken from [namespace](#page-71-2) attribute configured under [PhmHealthChannelInterface](#page-70-3). Also, see "Namespace" under "Service Interface" chapter in [\[12\]](#page-9-14).c*[\(RS\\_PHM\\_00002\)](#page-14-0)*

with pressure being the name of the [Health Channel](#page-7-11) and oem, drivetrain and wheels are namespaces used to organize and uniquely identify the [Health Channel](#page-7-11).

<span id="page-46-1"></span>**[SWS\_PHM\_01114]**{OBSOLETE} **Folder structure for [Health Channel](#page-7-11) files** dThe generated header files defined by [\[SWS\\_PHM\\_01002\]](#page-45-1) shall be located within

<folder>/ara/phm/health\_channels/<namespace[0]>/.../<namespace[n]>/

<folder> is the start folder for the ara::phm header files specific for a project or

<namespace[0]> ... <namespace[n]> are the namespace names as defined in

<span id="page-46-2"></span>**[SWS\_PHM\_01115]**{OBSOLETE} **Generated header files for [Health Channels](#page-7-11)** dThe [Platform Health Management](#page-8-0) shall provide one [Health Channel](#page-7-11) *header file* for each [HealthChannel](#page-68-1) defined in the input by using the file name <name>.h,

So effectively, for each [Health Channel](#page-7-11), there is a separate generated file. There can be several [Health Channels](#page-7-11) in the same namespace, which results with several

This chapter describes the standardized types provided by the ara::phm API. The

47 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

where <name> is the [HealthChannel](#page-68-1).[shortName](#page-73-1)c*[\(RS\\_PHM\\_00001\)](#page-14-1)*

ara::phm API is based on the ara::core types defined in [\[8\]](#page-9-10).

ara::phm::health\_channels::oem::drivetrain::wheels:pressure

<sup>15</sup> } // namespace <...>

<sup>21</sup> } // namespace phm <sup>22</sup> } // namespace ara

<sup>19</sup> } // namespace health\_channels

So an example namespace could be e.g.

[\[SWS\\_PHM\\_01113\]](#page-45-3).c*[\(RS\\_PHM\\_00001\)](#page-14-1)*

<span id="page-46-0"></span>**8.2 API Common Data Types**

18

20

the folder:

platform vendor,

files in the same folder.

where:

This chapter describes the types used by [Platform Health Management](#page-8-0) which

An Enumeration is not a plain primitive data type, but a structural description defined with a set of custom identifiers known as *enumerators* representing the possible values. In C++, an enumeration is a first-class object and can take any of these enumerators

For each [Supervised Entity](#page-8-1), an enumeration is generated containing the corre-

<span id="page-47-2"></span>**[SWS\_PHM\_00424] Enumeration for [Supervised Entity](#page-8-1)** dFor each [PhmSuper](#page-70-1)[visedEntityInterface](#page-70-1), there shall exist the corresponding type declaration as:

where <enumerator-list> are the enumerators as defined by [\[SWS\\_PHM\\_00425\]](#page-47-3).c*[\(RS\\_PHM\\_00003,](#page-15-1) [RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09254,](#page-13-3) [RS\\_-](#page-18-2)*

<span id="page-47-3"></span>**[SWS\_PHM\_00425] Definition of enumerators of [Supervised Entitys](#page-8-1)** dFor each [PhmCheckpoint](#page-69-4) contained in the [PhmSupervisedEntityInterface](#page-70-1), there shall exist the corresponding enumeration nested in the declaration defined by

<span id="page-47-0"></span>**8.2.1 Generated Types**

sponding [Checkpoints](#page-7-4).

<enumerator-list>

[\[SWS\\_PHM\\_00424\]](#page-47-2) as:

**<suffix>** shall be "U".

For example, this can generate:

enum class Checkpoints : uint32\_t

Initializing = 0U, StartupTest = 1U,

InitializingFinished = 2U

as a value.

};

*[PHM\\_09241\)](#page-18-2)*

where:

{

};

are generated dependent on the input configuration.

<span id="page-47-1"></span>**8.2.1.1 Enumeration for [Checkpoint](#page-7-4)**

enum class Checkpoints : uint32\_t {

<enumeratorLiteral> = <initializer><suffix>,

**<enumeratorLiteral>** is [PhmCheckpoint](#page-69-4).[shortName](#page-73-1)

**<initializer>** is the [PhmCheckpoint](#page-69-4).[checkpointId](#page-70-0)

c*[\(RS\\_PHM\\_00003,](#page-15-1) [RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09254,](#page-13-3) [RS\\_PHM\\_09241\)](#page-18-2)*

48 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-48-1"></span>**[SWS\_PHM\_00426] Namespace for [Checkpoints](#page-7-4)** dThe enumeration containing [Checkpoints](#page-7-4) specified in [\[SWS\\_PHM\\_00424\]](#page-47-2) shall be generated in the namespace of the corresponding [PhmSupervisedEntityInterface](#page-70-1) described in [\[SWS\\_PHM\\_01005\]](#page-44-3).c*[\(RS\\_PHM\\_00003,](#page-15-1) [RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09254,](#page-13-3) [RS\\_-](#page-18-2)*

The generation for [Health Channels](#page-7-11) is similar to the one of [Supervised Enti-](#page-8-1)

For each [Health Channel](#page-7-11), an enumeration is generated containing the correspond-

<span id="page-48-2"></span>**[SWS\_PHM\_01118]**{OBSOLETE} **Enumeration for [Health Channel](#page-7-11)** dFor each [PhmHealthChannelInterface](#page-70-3), there shall exist the corresponding type declaration

where <enumerator-list> are the enumerators as defined by [\[SWS\\_PHM\\_01119\]](#page-48-3)c

<span id="page-48-3"></span>**[SWS\_PHM\_01119]**{OBSOLETE} **Definition of enumerators of [Health Chan](#page-7-11)[nels](#page-7-11)** dFor each [PhmHealthChannelStatus](#page-70-5) contained in the [PhmHealthChan](#page-70-3)[nelInterface](#page-70-3), there shall exist the corresponding enumeration nested in the dec-

49 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*[PHM\\_09241\)](#page-18-2)*

ing [Health Statuses](#page-7-6).

[tys](#page-8-1).

as:

};

where:

{

};

**<suffix>** shall be "U".

For example, this can generate:

Low = 0U, High = 1U, Ok = 2U,

VeryLow = 3U, VeryHigh = 4U

enum class HealthStatuses : uint32\_t

<span id="page-48-0"></span>**8.2.1.2 Enumeration for [Health Status](#page-7-6)**

enum class HealthStatuses : uint32\_t {

*[\(RS\\_PHM\\_00003,](#page-15-1) [RS\\_PHM\\_00102,](#page-16-0) [RS\\_PHM\\_09257\)](#page-18-1)*

<enumeratorLiteral> = <initializer><suffix>,

c*[\(RS\\_PHM\\_00003,](#page-15-1) [RS\\_PHM\\_00102,](#page-16-0) [RS\\_PHM\\_09257\)](#page-18-1)*

**<enumeratorLiteral>** is [PhmHealthChannelStatus](#page-70-5).[shortName](#page-73-1)

**<initializer>** is the [PhmHealthChannelStatus](#page-70-5).[statusId](#page-70-2)

<enumerator-list>

laration defined by [\[SWS\\_PHM\\_01118\]](#page-48-2) as:

<span id="page-49-5"></span>**[SWS\_PHM\_01129]**{OBSOLETE} **Enumeration for [Health Channel](#page-7-11)** dThe enumeration containing HealthStatuses specified in [\[SWS\\_PHM\\_01118\]](#page-48-2) shall be generated in the namespace of the corresponding [PhmHealthChannelInterface](#page-70-3) described in [\[SWS\\_PHM\\_01113\]](#page-45-3)c*[\(RS\\_PHM\\_00003,](#page-15-1) [RS\\_PHM\\_00102,](#page-16-0) [RS\\_PHM\\_-](#page-18-1)*

*[09257\)](#page-18-1)*

*Values:*

c*[\(RS\\_HM\\_09237\)](#page-13-1)*

<span id="page-49-0"></span>**8.2.2 Non-generated types**

<span id="page-49-1"></span>**8.2.2.1 LocalSupervisionStatus**

*Symbol:* LocalSupervisionStatus *Scope:* namespace ara::phm

<span id="page-49-2"></span>**8.2.2.2 GlobalSupervisionStatus**

*Symbol:* GlobalSupervisionStatus *Scope:* namespace ara::phm

<span id="page-49-4"></span>**[SWS\_PHM\_01137]**{DRAFT} d

*Kind:* enumeration

*Underlying type:* uint32\_t

*Header file:* #include "ara/phm/supervised\_entity.h"

<span id="page-49-3"></span>**[SWS\_PHM\_01136]**{DRAFT} d

*Kind:* enumeration

*Underlying type:* uint32\_t

This section defines the types that are non-generated.

*Syntax:* enum class LocalSupervisionStatus : uint32\_t {...};

*Description:* Enumeration of local supervision status. Scoped Enumeration of uint32\_t.

*Syntax:* enum class GlobalSupervisionStatus : uint32\_t {...};

*Values:* kOK= 0 At least one Local Supervision corresponding to the

<span id="page-49-7"></span>5

50 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

Global Supervision is in status kOK and none in

status kFailed or kExpired.

<span id="page-49-6"></span>kOK= 0 Supervision is active and no failure is present. kFailed= 1 A failure was detected but still within tolerance/ debouncing.

kExpired= 2 A failure was detected and qualified.

kDeactivated= 4 Supervision is not active.

Global Supervision is in status kFailed but none in

Global Supervision is in status kExpired but the time elapsed since reaching kExpired has not exceeded

Global Supervision is in status kExpired and the time elapsed since reaching kExpired has exceeded

Supervision are in status kDeactivated.

4

*Header file:* #include "ara/phm/supervised\_entity.h"

c*[\(RS\\_HM\\_09237\)](#page-13-1)*

<span id="page-50-6"></span><span id="page-50-0"></span>**8.2.2.3 SupervisedEntity**

<span id="page-50-3"></span>**[SWS\_PHM\_01132]** d

*[00002\)](#page-14-0)*

*Kind:* class

<span id="page-50-1"></span>**8.2.2.4 HealthChannel**

*Kind:* class

*Symbol:* SupervisedEntity *Scope:* namespace ara::phm

*Syntax:* template <typename EnumT>

*Header file:* #include "ara/phm/supervised\_entity.h"

*Description:* SupervisedEntity Class.

<span id="page-50-4"></span>**[SWS\_PHM\_01122]**{OBSOLETE} d

*Syntax:* template <typename EnumT>

<span id="page-50-7"></span>class HealthChannel {...};

*Symbol:* HealthChannel *Scope:* namespace ara::phm

*Description:* Enumeration of global supervision status. Scoped Enumeration of uint32\_t.

<span id="page-50-5"></span>class SupervisedEntity {...};

*Template param:* typename EnumT An enum type that contains a list of checkpoint

c*[\(RS\\_PHM\\_00003,](#page-15-1) [RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09254,](#page-13-3) [RS\\_PHM\\_00001,](#page-14-1) [RS\\_PHM\\_-](#page-14-0)*

*Template param:* typename EnumT An enum type that contains health status Identifier 5

51 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

kFailed= 1 At least one Local supervision corresponding to the

kExpired= 2 At least one local supervision corresponding to the

status kExpired.

<span id="page-50-2"></span>the tolerance. kStopped= 3 At least one local supervision corresponding to the

the tolerance. kDeactivated= 4 All Local Supervisions corresponding to the Global

identifier

4

c*[\(RS\\_PHM\\_00003,](#page-15-1) [RS\\_PHM\\_00102,](#page-16-0) [RS\\_PHM\\_09257,](#page-18-1) [RS\\_PHM\\_00001,](#page-14-1) [RS\\_PHM\\_-](#page-14-0)*

*Header file:* #include "ara/phm/health\_channel.h"

*Syntax:* class RecoveryAction {...}; *Header file:* #include "ara/phm/recovery\_action.h" *Description:* RecoveryAction abstract class.

*Description:* HealthChannel Class.

<span id="page-51-0"></span>**8.2.2.5 RecoveryAction**

*Kind:* class

c*[\(RS\\_PHM\\_00003\)](#page-15-1)*

<span id="page-51-5"></span>**[SWS\_PHM\_01140]**{DRAFT} d

<span id="page-51-6"></span>*Symbol:* RecoveryAction *Scope:* namespace ara::phm

<span id="page-51-1"></span>**8.2.2.6 HealthChannelAction**

*Kind:* class

c*[\(RS\\_PHM\\_00003\)](#page-15-1)*

<span id="page-51-2"></span>**8.2.2.7 TypeOfSupervision**

<span id="page-51-3"></span>**[SWS\_PHM\_01138]**{DRAFT} d

<span id="page-51-4"></span>**[SWS\_PHM\_01139]**{OBSOLETE} d

*Symbol:* HealthChannelAction *Scope:* namespace ara::phm

*Syntax:* template <typename EnumT>

*Header file:* #include "ara/phm/health\_channel\_action.h" *Description:* HealthChannelAction abstract class.

<span id="page-51-7"></span>class HealthChannelAction {...};

*Template param:* typename EnumT An enum type that contains checkpoint identifier

52 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*[00002\)](#page-14-0)*

*Kind:* enumeration *Symbol:* TypeOfSupervision *Scope:* namespace ara::phm

*Underlying type:* uint32\_t

c*[\(RS\\_PHM\\_00003\)](#page-15-1)*

Checked Exceptions.

ized.

*Values:*

*Syntax:* enum class TypeOfSupervision : uint32\_t {...};

*Description:* Enumeration of type of supervision. Scoped Enumeration of uint32\_t.

<span id="page-52-0"></span>**8.2.2.8 Daisy Chaining Related Types (Non-generated)**

[Daisy chaining](#page-7-10) is not supported in this AUTOSAR release.

The ara::phm API does not explicitly make use of C++ exceptions. The AUTOSAR implementer is free to provide an exception-free implementation or an implementation that uses Unchecked Exceptions. The implementer is however not allowed to define

ara::phm API builds upon a clean separation of exception types into Unchecked Ex-

The former ones (i.e., Unchecked Exceptions) can basically occur in *any* ara::phm API call, are not formally modeled in the Manifest, and are fully implementation specific.

The latter ones (i.e., Checked Exceptions) are not used by Health Management API.

The usage of E2E communication protection for Health Management is not standard-

53 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Header file:* #include "ara/phm/recovery\_action.h"

<span id="page-52-1"></span>**8.2.2.9 Error and Exception Types**

ceptions and Checked Exceptions.

<span id="page-52-2"></span>**8.2.2.10 E2E Related Data Types**

<span id="page-52-3"></span>AliveSupervision= 0 Supervision is of type AliveSupervision. DeadlineSupervision= 1 Supervision is of type DeadlineSupervision.

LogicalSupervision= 2 Supervision is of type LogicalSupervision.

[SupervisedEntity](#page-50-6) API can be used to report [Checkpoint](#page-7-4)s or to query the status

<span id="page-53-0"></span>**8.3 API Reference**

<span id="page-53-1"></span>**8.3.1 SupervisedEntity API**

<span id="page-53-2"></span>**8.3.1.1 SupervisedEntity::SupervisedEntity**

*Scope:* class ara::phm::SupervisedEntity

&instance);

*Symbol:* SupervisedEntity(const SupervisedEntity &se)

*Syntax:* [SupervisedEntity](#page-50-5) (const [SupervisedEntity](#page-50-5) &se)=delete;

*Syntax:* [SupervisedEntity](#page-50-5) [\(SupervisedEntity](#page-50-5) &&se) noexcept;

*Parameters (in):* se The SupervisedEntity object to be moved.

5

54 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Description:* The copy constructor for SupervisedEntity shall not be used.

*Scope:* class ara::phm::SupervisedEntity

*Header file:* #include "ara/phm/supervised\_entity.h"

*Symbol:* SupervisedEntity(SupervisedEntity &&se)

*Scope:* class ara::phm::SupervisedEntity

*Header file:* #include "ara/phm/supervised\_entity.h" *Description:* Creation of a SupervisedEntity.

*Symbol:* SupervisedEntity(const ara::core::InstanceSpecifier &instance)

*Syntax:* explicit SupervisedEntity (const ara::core::InstanceSpecifier

*Parameters (in):* instance instance specifier of the supervised entity.

c*[\(RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09254,](#page-13-3) [RS\\_PHM\\_09240,](#page-17-2) [RS\\_PHM\\_00001,](#page-14-1) [RS\\_PHM\\_-](#page-14-0)*

Note that additionally process Identification information is necessary. This has to be

c*[\(RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09254,](#page-13-3) [RS\\_PHM\\_09240,](#page-17-2) [RS\\_PHM\\_00001,](#page-14-1) [RS\\_PHM\\_-](#page-14-0)*

of a [SupervisedEntity](#page-50-6).

<span id="page-53-3"></span>**[SWS\_PHM\_01123]** d

*[00002\)](#page-14-0)*

*[00002\)](#page-14-0)*

*Kind:* function

obtained by the constructor.

*Kind:* function

<span id="page-53-4"></span>**[SWS\_PHM\_01212]** d

<span id="page-53-5"></span>**[SWS\_PHM\_01214]** d

*Kind:* function

4

c*[\(RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09254,](#page-13-3) [RS\\_PHM\\_09240,](#page-17-2) [RS\\_PHM\\_00001,](#page-14-1) [RS\\_PHM\\_-](#page-14-0)*

*Exception Safety:* noexcept

<span id="page-54-2"></span>**[SWS\_PHM\_01127]** d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

<span id="page-54-3"></span>**[SWS\_PHM\_01211]** d

*[00002\)](#page-14-0)*

*Kind:* function

*Exception Safety:* noexcept

*Symbol:* ~SupervisedEntity()

*Scope:* class ara::phm::SupervisedEntity *Syntax:* ~SupervisedEntity () noexcept;

*Header file:* #include "ara/phm/supervised\_entity.h" *Description:* Destructor of a SupervisedEntity.

*[00002\)](#page-14-0)*

*Header file:* #include "ara/phm/supervised\_entity.h" *Description:* Move constructor for SupervisedEntity.

<span id="page-54-5"></span><span id="page-54-0"></span>**8.3.1.2 SupervisedEntity::ReportCheckpoint**

*Symbol:* ReportCheckpoint(EnumT checkpointId) *Scope:* class ara::phm::SupervisedEntity

*Header file:* #include "ara/phm/supervised\_entity.h" *Description:* Reports an occurrence of a Checkpoint.

<span id="page-54-1"></span>**8.3.1.3 SupervisedEntity::~SupervisedEntity**

<span id="page-54-4"></span>*Syntax:* void ReportCheckpoint (EnumT checkpointId) noexcept; *Parameters (in):* checkpointId checkpoint identifier.

c*[\(RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09254,](#page-13-3) [RS\\_PHM\\_00001,](#page-14-1) [RS\\_PHM\\_00002\)](#page-14-0)*

c*[\(RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09254,](#page-13-3) [RS\\_PHM\\_09240,](#page-17-2) [RS\\_PHM\\_00001,](#page-14-1) [RS\\_PHM\\_-](#page-14-0)*

55 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-55-0"></span>**8.3.1.4 SupervisedEntity::Operator=**

*Symbol:* operator=(const SupervisedEntity &se) *Scope:* class ara::phm::SupervisedEntity

*Header file:* #include "ara/phm/supervised\_entity.h"

*Symbol:* operator=(SupervisedEntity &&se) *Scope:* class ara::phm::SupervisedEntity

*Header file:* #include "ara/phm/supervised\_entity.h"

<span id="page-55-2"></span>**8.3.2.1 HealthChannel::HealthChannel**

*Scope:* class ara::phm::HealthChannel

*Header file:* #include "ara/phm/health\_channel.h" *Description:* Creation of a HealthChannel.

<span id="page-55-5"></span>**[SWS\_PHM\_00457]**{OBSOLETE} d

*Description:* Move assignment operator for SupervisedEntity.

*Symbol:* HealthChannel(const ara::core::InstanceSpecifier &instance)

*Syntax:* [SupervisedEntity&](#page-50-5) operator= (const [SupervisedEntity](#page-50-5) &se)=delete;

*Syntax:* [SupervisedEntity&](#page-50-5) operator= [\(SupervisedEntity](#page-50-5) &&se) noexcept; *Parameters (in):* se The SupervisedEntity object to be moved. *Return value:* SupervisedEntity & The moved SupervisedEntity object.

c*[\(RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09254,](#page-13-3) [RS\\_PHM\\_09240,](#page-17-2) [RS\\_PHM\\_00001,](#page-14-1) [RS\\_PHM\\_-](#page-14-0)*

c*[\(RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09254,](#page-13-3) [RS\\_PHM\\_09240,](#page-17-2) [RS\\_PHM\\_00001,](#page-14-1) [RS\\_PHM\\_-](#page-14-0)*

*Syntax:* explicit HealthChannel (const ara::core::InstanceSpecifier &instance);

56 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Parameters (in):* instance instance specifier of the health channel

c*[\(RS\\_PHM\\_00102,](#page-16-0) [RS\\_PHM\\_09257,](#page-18-1) [RS\\_PHM\\_00001,](#page-14-1) [RS\\_PHM\\_00002\)](#page-14-0)*

*Description:* The copy assignment operator for SupervisedEntity shall not be used.

<span id="page-55-3"></span>**[SWS\_PHM\_01213]** d

<span id="page-55-4"></span>**[SWS\_PHM\_01215]** d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-55-1"></span>**8.3.2 HealthChannel API**

*Kind:* function

*[00002\)](#page-14-0)*

*[00002\)](#page-14-0)*

*Kind:* function

Note that additionally process Identification information is necessary. This has to be

obtained by the constructor.

*Kind:* function

<span id="page-56-2"></span>**[SWS\_PHM\_01222]**{OBSOLETE} d

<span id="page-56-3"></span>**[SWS\_PHM\_01224]**{OBSOLETE} d

*Kind:* function

*Exception Safety:* noexcept

*Scope:* class ara::phm::HealthChannel

*Header file:* #include "ara/phm/health\_channel.h"

*Symbol:* HealthChannel(HealthChannel &&channel)

*Scope:* class ara::phm::HealthChannel

*Header file:* #include "ara/phm/health\_channel.h" *Description:* Move constructor for HealthChannel.

<span id="page-56-4"></span><span id="page-56-0"></span>**8.3.2.2 HealthChannel::ReportHealthStatus**

*Symbol:* ReportHealthStatus(EnumT healthStatusId)

*Scope:* class ara::phm::HealthChannel

*Header file:* #include "ara/phm/health\_channel.h"

*Description:* Reports a Health Status.

<span id="page-56-1"></span>**[SWS\_PHM\_01128]**{OBSOLETE} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

*Symbol:* HealthChannel(const HealthChannel &channel)

*Syntax:* [HealthChannel](#page-50-7) (const [HealthChannel](#page-50-7) &channel)=delete;

c*[\(RS\\_PHM\\_00102,](#page-16-0) [RS\\_PHM\\_09257,](#page-18-1) [RS\\_PHM\\_00001,](#page-14-1) [RS\\_PHM\\_00002\)](#page-14-0)*

*Parameters (in):* channel The HealthChannel object to be moved.

c*[\(RS\\_PHM\\_00102,](#page-16-0) [RS\\_PHM\\_09257,](#page-18-1) [RS\\_PHM\\_00001,](#page-14-1) [RS\\_PHM\\_00002\)](#page-14-0)*

*Syntax:* void ReportHealthStatus (EnumT healthStatusId) noexcept;

c*[\(RS\\_PHM\\_00102,](#page-16-0) [RS\\_PHM\\_09257,](#page-18-1) [RS\\_PHM\\_00001,](#page-14-1) [RS\\_PHM\\_00002\)](#page-14-0)*

*Parameters (in):* healthStatusId The identifier representing the Health Status. The

57 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-56-5"></span>mapping is implementation specific.

*Syntax:* [HealthChannel](#page-50-7) [\(HealthChannel](#page-50-7) &&channel) noexcept;

*Description:* The copy constructor for HealthChannel shall not be used.

<span id="page-57-0"></span>**8.3.2.3 HealthChannel::~HealthChannel**

*Scope:* class ara::phm::HealthChannel *Syntax:* ~HealthChannel () noexcept;

*Header file:* #include "ara/phm/health\_channel.h" *Description:* Destructor of a HealthChannel.

*Symbol:* operator=(const HealthChannel &channel)

*Scope:* class ara::phm::HealthChannel

*Header file:* #include "ara/phm/health\_channel.h"

*Symbol:* operator=(HealthChannel &&channel) *Scope:* class ara::phm::HealthChannel

*Header file:* #include "ara/phm/health\_channel.h"

*Description:* Move assignment operator for HealthChannel.

c*[\(RS\\_PHM\\_00102,](#page-16-0) [RS\\_PHM\\_09257,](#page-18-1) [RS\\_PHM\\_00001,](#page-14-1) [RS\\_PHM\\_00002\)](#page-14-0)*

*Syntax:* [HealthChannel&](#page-50-7) operator= (const [HealthChannel](#page-50-7) &channel)=delete;

*Description:* The copy assignment operator for HealthChannel shall not be used.

c*[\(RS\\_PHM\\_00102,](#page-16-0) [RS\\_PHM\\_09257,](#page-18-1) [RS\\_PHM\\_00001,](#page-14-1) [RS\\_PHM\\_00002\)](#page-14-0)*

*Syntax:* [HealthChannel&](#page-50-7) operator= [\(HealthChannel](#page-50-7) &&channel) noexcept; *Parameters (in):* channel The HealthChannel object to be moved. *Return value:* HealthChannel & The moved HealthChannel object.

c*[\(RS\\_PHM\\_00102,](#page-16-0) [RS\\_PHM\\_09257,](#page-18-1) [RS\\_PHM\\_00001,](#page-14-1) [RS\\_PHM\\_00002\)](#page-14-0)*

58 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-57-2"></span>**[SWS\_PHM\_01221]**{OBSOLETE} d

*Symbol:* ~HealthChannel()

<span id="page-57-1"></span>**8.3.2.4 HealthChannel::Operator=**

<span id="page-57-3"></span>**[SWS\_PHM\_01223]**{OBSOLETE} d

<span id="page-57-4"></span>**[SWS\_PHM\_01225]**{OBSOLETE} d

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Kind:* function

*Exception Safety:* noexcept

RecoveryActionInterface

<span id="page-58-0"></span>**8.3.3 RecoveryAction API**

<span id="page-58-2"></span>**[SWS\_PHM\_01141]**{DRAFT} d

*Kind:* function

c*[\(RS\\_PHM\\_00003\)](#page-15-1)*

obtained by the constructor.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-58-4"></span>**[SWS\_PHM\_01150]**{DRAFT} d

*Kind:* function

c*[\(RS\\_PHM\\_00003\)](#page-15-1)*

c*[\(RS\\_PHM\\_00003\)](#page-15-1)*

<span id="page-58-3"></span>**[SWS\_PHM\_01149]**{DRAFT} d

<span id="page-58-1"></span>**8.3.3.1 RecoveryAction::RecoveryAction**

*Scope:* class ara::phm::RecoveryAction

&instance);

*Header file:* #include "ara/phm/recovery\_action.h" *Description:* Creation of an RecoveryAction.

*Symbol:* RecoveryAction(RecoveryAction &&ra) *Scope:* class ara::phm::RecoveryAction

*Header file:* #include "ara/phm/recovery\_action.h" *Description:* Move constructor for RecoveryAction.

*Symbol:* RecoveryAction(const RecoveryAction &)

*Header file:* #include "ara/phm/recovery\_action.h"

*Scope:* class ara::phm::RecoveryAction

*Syntax:* [RecoveryAction](#page-51-6) [\(RecoveryAction](#page-51-6) &&ra) noexcept;

*Syntax:* [RecoveryAction](#page-51-6) (const [RecoveryAction](#page-51-6) &)=delete;

*Description:* The copy constructor for RecoveryAction shall not be used.

*Parameters (in):* ra The RecoveryAction object to be moved.

59 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Symbol:* RecoveryAction(const ara::core::InstanceSpecifier &instance)

*Syntax:* explicit RecoveryAction (const ara::core::InstanceSpecifier

*Parameters (in):* instance instance specifier to the PPortPrototype of a Phm

Note that additionally process Identification information is necessary. This has to be

<span id="page-59-0"></span>**8.3.3.2 RecoveryAction::Operator=**

*Symbol:* operator=(RecoveryAction &&ra) *Scope:* class ara::phm::RecoveryAction

*Header file:* #include "ara/phm/recovery\_action.h"

*Symbol:* operator=(const RecoveryAction &) *Scope:* class ara::phm::RecoveryAction

*Header file:* #include "ara/phm/recovery\_action.h"

<span id="page-59-1"></span>**8.3.3.3 RecoveryAction::~RecoveryAction**

*Scope:* class ara::phm::RecoveryAction

*Header file:* #include "ara/phm/recovery\_action.h" *Description:* Destructor for RecoveryAction.

<span id="page-59-6"></span><span id="page-59-2"></span>**8.3.3.4 RecoveryAction::RecoveryHandler**

*Syntax:* virtual ~RecoveryAction () noexcept;

*Description:* Move assignment operator for RecoveryAction.

*Syntax:* [RecoveryAction&](#page-51-6) operator= [\(RecoveryAction](#page-51-6) &&ra) &noexcept; *Parameters (in):* ra The RecoveryAction object to be moved. *Return value:* RecoveryAction & The moved RecoveryAction object.

*Syntax:* [RecoveryAction&](#page-51-6) operator= (const [RecoveryAction](#page-51-6) &)=delete;

60 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Description:* The copy assignment operator for RecoveryAction shall not be used.

<span id="page-59-4"></span>**[SWS\_PHM\_01151]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-59-5"></span>**[SWS\_PHM\_01152]**{DRAFT} d

<span id="page-59-3"></span>**[SWS\_PHM\_01145]**{DRAFT} d

*Symbol:* ~RecoveryAction()

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_PHM\\_00003\)](#page-15-1)*

*Kind:* function

c*[\(RS\\_PHM\\_00003\)](#page-15-1)*

c*[\(RS\\_PHM\\_00003\)](#page-15-1)*

*Symbol:* RecoveryHandler(const ara::exec::ExecutionErrorEvent &executionError, TypeOfSupervision

*Syntax:* virtual void RecoveryHandler (const ara::exec::ExecutionErrorEvent &executionError, [TypeOfSupervision](#page-52-3) supervision)=0;

*Return value:* ara::core::Result< void > A Result, being either empty or containing any of the

5

61 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Errors:* ara::phm::phmErrc::kOfferFailed Returned if service could not be offered due to

<span id="page-60-5"></span>executionError Information on detected error, shall give further

<span id="page-60-6"></span>supervision The type of local supervision which failed.

The handler invocation needs to be enabled before by a call of RecoveryAction::Offer.

information for error recovery.

errors defined below.

failure of communication with PHM daemon

<span id="page-60-2"></span>**[SWS\_PHM\_01142]**{DRAFT} d

supervision)

*Scope:* class ara::phm::RecoveryAction

*Header file:* #include "ara/phm/recovery\_action.h" *Description:* RecoveryHandler to be invoked by PHM.

*Kind:* function

*Return value:* None

<span id="page-60-7"></span><span id="page-60-0"></span>**8.3.3.5 RecoveryAction::Offer**

<span id="page-60-3"></span>**[SWS\_PHM\_01143]**{DRAFT} d

*Scope:* class ara::phm::RecoveryAction

*Header file:* #include "ara/phm/recovery\_action.h"

<span id="page-60-8"></span><span id="page-60-1"></span>**8.3.3.6 RecoveryAction::StopOffer**

<span id="page-60-4"></span>**[SWS\_PHM\_01144]**{DRAFT} d

*Kind:* function *Symbol:* StopOffer()

*Syntax:* ara::core::Result<void> Offer ();

*Description:* Enables potential invocations of RecoveryHandler.

*Kind:* function *Symbol:* Offer()

c*[\(RS\\_PHM\\_00003\)](#page-15-1)*

c*[\(RS\\_PHM\\_00003\)](#page-15-1)*

*Parameters (in):*

A Result containing the current Global Supervision Status. In case of an error, it contains any of the

Returned if the service is not availabe, e.g. due to broken communication with PHM daemon.

errors defined below.

HealthChannelActionInterface

4

*Syntax:* ara::core::Result[<GlobalSupervisionStatus>](#page-49-7) GetGlobalSupervisionStatus

*Description:* Returns the status of global supervision that the supervised entity belongs to.

c*[\(RS\\_PHM\\_00101,](#page-15-0) [RS\\_HM\\_09237,](#page-13-1) [RS\\_PHM\\_00001,](#page-14-1) [RS\\_PHM\\_00002\)](#page-14-0)*

*Scope:* class ara::phm::RecoveryAction *Syntax:* void StopOffer ();

*Header file:* #include "ara/phm/recovery\_action.h" *Description:* Disables invocations of RecoveryHandler.

<span id="page-61-0"></span>**8.3.3.7 RecoveryAction::GetGlobalSupervisionStatus**

*Return value:* None

<span id="page-61-3"></span>**[SWS\_PHM\_01146]**{DRAFT} d

*Symbol:* GetGlobalSupervisionStatus() *Scope:* class ara::phm::RecoveryAction

*Errors:* ara::phm::phmErrc::kServiceNot Available

<span id="page-61-1"></span>**8.3.4 HealthChannelAction API**

<span id="page-61-4"></span>**[SWS\_PHM\_01231]**{OBSOLETE} d

*Scope:* class ara::phm::HealthChannelAction

&instance);

*Header file:* #include "ara/phm/health\_channel\_action.h" *Description:* Creation of an HealthChannelAction.

*Kind:* function

*Header file:* #include "ara/phm/recovery\_action.h"

<span id="page-61-2"></span>**8.3.4.1 HealthChannelAction::HealthChannelAction**

*Symbol:* HealthChannelAction(const ara::core::InstanceSpecifier &instance)

*Syntax:* explicit HealthChannelAction (const ara::core::InstanceSpecifier

*Parameters (in):* instance instance specifier to the PPortPrototype of a Phm

62 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

() const; *Return value:* ara::core::Result< GlobalSupervision Status >

*Kind:* function

c*[\(RS\\_PHM\\_00003\)](#page-15-1)*

Note that additionally process Identification information is necessary. This has to be

c*[\(RS\\_PHM\\_00003\)](#page-15-1)*

obtained by the constructor.

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

c*[\(RS\\_PHM\\_00003\)](#page-15-1)*

c*[\(RS\\_PHM\\_00003\)](#page-15-1)*

<span id="page-62-1"></span>**[SWS\_PHM\_01233]**{OBSOLETE} d

<span id="page-62-2"></span>**[SWS\_PHM\_01234]**{OBSOLETE} d

*Symbol:* HealthChannelAction(HealthChannelAction &&hca)

*Syntax:* [HealthChannelAction](#page-51-7) [\(HealthChannelAction](#page-51-7) &&hca) noexcept;

*Syntax:* [HealthChannelAction](#page-51-7) (const [HealthChannelAction](#page-51-7) &)=delete;

*Syntax:* [HealthChannelAction&](#page-51-7) operator= [\(HealthChannelAction](#page-51-7) &&hca) &noexcept; *Parameters (in):* hca The HealthChannelAction object to be moved. *Return value:* HealthChannelAction & The moved HealthChannelAction object.

63 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Description:* The copy constructor for HealthChannelAction shall not be used.

*Parameters (in):* hca The HealthChannelAction object to be moved.

*Scope:* class ara::phm::HealthChannelAction

*Header file:* #include "ara/phm/health\_channel\_action.h" *Description:* Move constructor for HealthChannelAction.

*Symbol:* HealthChannelAction(const HealthChannelAction &)

*Scope:* class ara::phm::HealthChannelAction

<span id="page-62-0"></span>**8.3.4.2 HealthChannelAction::Operator=**

*Symbol:* operator=(HealthChannelAction &&hca) *Scope:* class ara::phm::HealthChannelAction

*Header file:* #include "ara/phm/health\_channel\_action.h"

*Description:* Move assignment operator for HealthChannelAction.

<span id="page-62-3"></span>**[SWS\_PHM\_01235]**{OBSOLETE} d

<span id="page-62-4"></span>**[SWS\_PHM\_01236]**{OBSOLETE} d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_PHM\\_00003\)](#page-15-1)*

*Header file:* #include "ara/phm/health\_channel\_action.h"

*Kind:* function

c*[\(RS\\_PHM\\_00003\)](#page-15-1)*

<span id="page-63-2"></span>**[SWS\_PHM\_01232]**{OBSOLETE} d

*Symbol:* ~HealthChannelAction()

<span id="page-63-3"></span>**[SWS\_PHM\_01237]**{OBSOLETE} d

*Kind:* function

*Return value:* None

c*[\(RS\\_PHM\\_00003\)](#page-15-1)*

*Scope:* class ara::phm::HealthChannelAction

*Header file:* #include "ara/phm/health\_channel\_action.h" *Description:* Destructor for HealthChannelAction.

<span id="page-63-4"></span><span id="page-63-1"></span>**8.3.4.4 HealthChannelAction::RecoveryHandler**

*Symbol:* RecoveryHandler(EnumT healthStatusId) *Scope:* class ara::phm::HealthChannelAction

*Header file:* #include "ara/phm/health\_channel\_action.h" *Description:* RecoveryHandler to be invoked by PHM.

*Syntax:* virtual void RecoveryHandler (EnumT healthStatusId)=0;

*Parameters (in):* healthStatusId The identifier representing the Health Status. The

64 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-63-5"></span>The handler invocation needs to be enabled before by a call of HealthChannelAction::Offer.

mapping is implementation specific.

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_PHM\\_00003\)](#page-15-1)*

*Symbol:* operator=(const HealthChannelAction &) *Scope:* class ara::phm::HealthChannelAction

*Header file:* #include "ara/phm/health\_channel\_action.h"

<span id="page-63-0"></span>**8.3.4.3 HealthChannelAction::~HealthChannelAction**

*Syntax:* virtual ~HealthChannelAction () noexcept;

*Syntax:* [HealthChannelAction&](#page-51-7) operator= (const [HealthChannelAction](#page-51-7) &)=delete;

*Description:* The copy assignment operator for HealthChannelAction shall not be used.

errors defined below.

failure of communication with PHM daemon

<span id="page-64-0"></span>**8.3.4.5 HealthChannelAction::Offer**

<span id="page-64-4"></span>**[SWS\_PHM\_01238]**{OBSOLETE} d

*Scope:* class ara::phm::HealthChannelAction *Syntax:* ara::core::Result<void> Offer ();

*Header file:* #include "ara/phm/health\_channel\_action.h" *Description:* Enables potential invocations of RecoveryHandler.

<span id="page-64-1"></span>**8.3.4.6 HealthChannelAction::StopOffer**

*Scope:* class ara::phm::HealthChannelAction

*Header file:* #include "ara/phm/health\_channel\_action.h" *Description:* Disables invocations of RecoveryHandler.

<span id="page-64-2"></span>**8.3.5 Forward supervision state (daisy-chain)**

[agement](#page-8-0) cluster are listed in section [8.4.1.](#page-65-0)

This feature is not supported by this AUTOSAR release.

The [Platform Health Management](#page-8-0) cluster implements an error handling based on ara::core::Result. The errors supported by the [Platform Health Man-](#page-8-0)

65 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-64-5"></span>**[SWS\_PHM\_01239]**{OBSOLETE} d

*Syntax:* void StopOffer ();

*Kind:* function *Symbol:* StopOffer()

*Return value:* None

c*[\(RS\\_PHM\\_00003\)](#page-15-1)*

<span id="page-64-3"></span>**8.4 API Errors**

*Return value:* ara::core::Result< void > A Result, being either empty or containing any of the

*Errors:* ara::phm::phmErrc::kOfferFailed Returned if service could not be offered due to

*Kind:* function *Symbol:* Offer()

c*[\(RS\\_PHM\\_00003\)](#page-15-1)*

communication error (e.g, communication with Phm

<span id="page-65-0"></span>**8.4.1 PhmErrc**

*Values:*

c*[\(RS\\_AP\\_00119\)](#page-13-8)*

<span id="page-65-1"></span>**[SWS\_PHM\_01240]**{DRAFT} d

*Kind:* enumeration *Symbol:* PhmErrc

*Scope:* namespace ara::phm

*Underlying type:* ara::core::ErrorDomain::CodeType

*Header file:* #include "ara/phm/phm\_error\_domain.h"

0x8000'0000'0000'0602.c*[\(RS\\_AP\\_00119\)](#page-13-8)*

*Syntax:* enum class PhmErrc : ara::core::ErrorDomain::CodeType {...};

*Description:* Defines an enumeration class for the Platform Health Management error codes.

<span id="page-65-2"></span>**[SWS\_PHM\_01241]**{DRAFT} dThe numerical ID of the PhmErrorDomain shall be

66 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

kServiceNotAvailable= 1 Service not available. This could be due to

kOfferFailed= 2 Service could not be offered due to failure of

daemon is broken)

communication with Phm daemon.

[Platform Health Management](#page-8-0) does not specify any [AUTOSAR Adaptive](#page-7-3)

67 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-66-0"></span>**9 Service Interfaces**

[Platform](#page-7-3) Service Interface.

compares the amount of received Alive Indications for the SupervisionCheckpoint against the expectedAlive

SupervisionCheckpoint within the aliveReferenceCycle.

ReferenceCycles with incorrect/failed AliveSupervision.

Checkpoint that are acceptable to be additional to the expectedAliveIndications within the aliveReferenceCycle.

Checkpoint that are acceptable to be missing to the expectedAliveIndications within the aliveReferenceCycle.

<span id="page-67-0"></span>**A Mentioned Manifest Elements**

*Note* Defines an AliveSupervision for one checkpoint. **Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

Chapter is generated.

aliveReference Cycle

expectedAlive Indications

<span id="page-67-2"></span>failedReference Cycles Tolerance

*Class* **GlobalSupervision**

**Tags:**atp.Status=draft

*Class* **AliveSupervision**

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained directly in the scope of describing specific meta-model semantics. For further details,

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement

checkpoint [SupervisionCheckpoint](#page-74-1) 0..1 ref Reference to a checkpoint in the context of Alive

<span id="page-67-3"></span>TimeValue 0..1 attr Time period at which the Alive Supervision mechanism

Indications.

Supervision.

PositiveInteger 0..1 attr Defines the amount of expected Alive Indications of the

PositiveInteger 0..1 attr This attribute defines the acceptable amount of alive

maxMargin PositiveInteger 0..1 attr Defines the amount of Alive Indications of the Supervision

minMargin PositiveInteger 0..1 attr Defines the amount of Alive Indications of the Supervision

<span id="page-67-1"></span>**Table A.1: AliveSupervision**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement *Note* This element defines a collection of AliveSupervisions, DeadlineSupervisions, and LogicalSupervisions

5

68 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

in order to provide an aggregated supervision state.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-72-3) Attribute Type Mult. Kind Note*

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

please refer chapters corresponding to below mentioned tables in [\[12\]](#page-9-14).

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *PhmSupervision*, *[Referrable](#page-72-3)*

4

noSupervision [NoSupervision](#page-69-2) \* aggr Collection of NoSupervisions in the context of this Global

transition CheckpointTransition \* aggr Collection of CheckpointTransitions in the context of this

<span id="page-68-1"></span>**Table A.2: GlobalSupervision**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement

[RecoveryNotification](#page-72-1) 0..1 aggr Defines the RecoveryNotification.

<span id="page-68-0"></span>**Table A.3: HealthChannel**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement

5

69 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Note* This element defines a health channel representing the status of an external health channel.

*Base ARObject*, *[HealthChannel](#page-68-1)*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-72-3)*

[AliveSupervision](#page-67-3) \* aggr Collection of AliveSupervisions in the context of this

DeadlineSupervision \* aggr Collection of DeadlineSupervisions in the context of this

LogicalSupervision \* aggr Collection of LogicalSupervisions in the context of this

[SupervisionMode](#page-74-5) \* aggr Collection of SupervisionModes in the context of this

**Tags:**

GlobalSupervision. **Tags:**atp.Status=draft

GlobalSupervision. **Tags:**atp.Status=draft

GlobalSupervision. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

atp.Splitkey=supervisionMode.shortName

GlobalSupervision. **Stereotypes:** atpSplitable

atp.Status=draft

GlobalSupervision. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

0..1 iref Refers to the HealthChannel.

**Tags:**atp.Status=draft

ExecutableInstanceRef

**InstanceRef implemented by:**PhmHealthChannelIn

Supervision.

*Class* **GlobalSupervision**

*Class HealthChannel* (abstract)

*Note* This element defines the source of a health channel.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-72-3) Subclasses* [HealthChannelExternalStatus,](#page-68-0) HealthChannelSupervision *Attribute Type Mult. Kind Note*

**Tags:**atp.Status=draft

*Class* **HealthChannelExternalStatus**

healthChannel [PhmHealthChannel](#page-70-3) [Interface](#page-70-3)

**Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

alive Supervision

deadline Supervision

logical Supervision

supervision Mode

recovery Notification

\* aggr This is a list of statuses which shall trigger the Recovery Notification of this HealthChannelExternalStatus.

case) either a complete replacement or a prefix.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

monitored.

4

<span id="page-69-5"></span>**Table A.4: HealthChannelExternalStatus**

*Note* Defines a symbol to be used as (depending on the concrete case) either a complete replacement or a

*Subclasses* BswSchedulerNamePrefix, ExecutableEntityActivationReason, SectionNamePrefix, [SymbolProps,](#page-75-0)

<span id="page-69-3"></span>symbol CIdentifier 0..1 attr The symbol to be used as (depending on the concrete

<span id="page-69-2"></span>**Table A.5: ImplementationProps**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement *Note* Defines explicitly that NO supervision shall be applied for a specific Supervised Entity instance.

process Process 0..1 ref Reference to the Process this NoSupervision applies to.

<span id="page-69-4"></span>**Table A.6: NoSupervision**

*Note* This meta-class provides the ability to implement a checkpoint for interaction with the Platform Health

5

70 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

RPortPrototype 0..1 iref Instance reference to the RPortPrototype which

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

ExecutableInstanceRef

represents the Supervised Entity instance.

**InstanceRef implemented by:**RPortPrototypeIn

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *PhmSupervision*, *[Referrable](#page-72-3)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Base ARObject*, *AtpFeature*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-72-3)*

<span id="page-69-0"></span>process Process 0..1 ref Defines the Process this Health Channel shall be

*Class* **HealthChannelExternalStatus** notifiedStatus HealthChannelExternal

<span id="page-69-1"></span>ReportedStatus

*Class ImplementationProps* (abstract)

SymbolicNameProps

**Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

Management Supervised Entity.

*Attribute Type Mult. Kind Note*

**Tags:**atp.Status=draft

*Base ARObject*, *[Referrable](#page-72-3)*

*Class* **NoSupervision**

*Class* **PhmCheckpoint**

targetPhm Supervised Entity

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

prefix when generating code artifacts.

*Attribute Type Mult. Kind Note*

reporting of this Checkpoint to the Phm.

\* aggr Defines the possible set of status information available to

indication of this status the Phm.

status changes to this state.

**Tags:**atp.Status=draft

channel status changes to this state.

cause the Phm to trigger the Health Channel recovery

False: Indicates healthy state. Phm not to trigger the Health Channel recovery notification when the Health

True: Indicates unhealthy state. Phm to trigger the Health Channel recovery notification when the Health channel

**Tags:**atp.Status=draft

<span id="page-70-6"></span>Boolean 0..1 attr Defines whether this PhmHealthChannelStatus shall

notification.

**Tags:**atp.Status=draft

4

<span id="page-70-0"></span>checkpointId PositiveInteger 1 attr Defines the numeric value which is used to indicate the

<span id="page-70-3"></span>**Table A.7: PhmCheckpoint**

*Note* This meta-class provides the ability to implement a PortInterface for interaction with the Platform Health

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

<span id="page-70-5"></span>**Table A.8: PhmHealthChannelInterface**

<span id="page-70-2"></span>statusId PositiveInteger 0..1 attr Defines the numeric value which is used to indicate the

**Table A.9: PhmHealthChannelStatus**

<span id="page-70-1"></span>5

71 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PlatformHealthManagementInterface*, *[Port](#page-71-3)*

the health channel. **Tags:**atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* The PhmHealthChannelStatus specifies one possible status of the health channel.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Base ARObject*, *AtpFeature*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-72-3)*

atp.recommendedPackage=PlatformHealthManagementInterfaces

*Class* **PhmCheckpoint**

*Class* **PhmHealthChannelInterface**

**Tags:**

<span id="page-70-4"></span>status [PhmHealthChannel](#page-70-5) [Status](#page-70-5)

*Class* **PhmHealthChannelStatus**

triggers Recovery Notification atp.Status=draft

*[Interface](#page-71-3)*, *[Referrable](#page-72-3)*

**Tags:**atp.Status=draft

*Class* **PhmSupervisedEntityInterface**

*Attribute Type Mult. Kind Note*

Management Health Channel.

*Attribute Type Mult. Kind Note*

4

*Note* This meta-class provides the ability to implement a PortInterface for interaction with the Platform Health

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

<span id="page-71-0"></span>checkpoint [PhmCheckpoint](#page-69-4) \* aggr Defines the set of checkpoints which can be reported on

<span id="page-71-3"></span>**Table A.10: PhmSupervisedEntityInterface**

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-72-3) Subclasses AbstractRawDataStreamInterface*, *AbstractSynchronizedTimeBaseInterface*, ClientServerInterface,

> *CryptoInterface*, *DataInterface*, *DiagnosticPortInterface*, LogAndTraceInterface, ModeSwitchInterface, *PersistencyInterface*, *PlatformHealthManagementInterface*, SecurityEventReportInterface, Service

<span id="page-71-2"></span>[SymbolProps](#page-75-0) \* aggr This represents the SymbolProps used for the definition

**Tags:**

<span id="page-71-1"></span>**Table A.11: PortInterface**

*Note* This meta-class has the ability to describe the value of a execution error along with a documentation of its

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

executionError PositiveInteger 0..1 attr This attribute defines the numeric value which Execution

**Table A.12: ProcessExecutionError**

72 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

atp.Status=draft

**Tags:**atp.Status=draft

**Stereotypes:** atpSplitable

atp.Splitkey=namespace.shortName

of a hierarchical namespace applicable for the generation of code artifacts out of the definition of a ServiceInterface.

Management and Platform Health Management reports to State Management if the Process terminates unexpectedly or violates its supervision. It shall give further error information for error recovery.

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PlatformHealthManagementInterface*, *[Port](#page-71-3)*

this supervised entity. **Tags:**atp.Status=draft

atp.recommendedPackage=PlatformHealthManagementInterfaces

*Class* **PhmSupervisedEntityInterface**

atp.Status=draft

*[Interface](#page-71-3)*, *[Referrable](#page-72-3)*

**Tags:**

*Class PortInterface* (abstract)

*Class* **ProcessExecutionError**

semantics. **Tags:**

atp.Status=draft

namespace (ordered)

Management Supervised Entity.

*Attribute Type Mult. Kind Note*

Interface, TriggerInterface *Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

atp.recommendedPackage=ProcessExecutionErrors

*Element*, *[Referrable](#page-72-3)*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

Platform Health Management waits for an

acknowledgement by State Management after sending

Management instance that the recovery notification shall

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement *Note* This meta-class represents a PHM action that can trigger a recovery operation inside a piece of State

**Table A.13: RecoveryNotification**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement *Note* This meta-class represents the ability to associate a RecoveryNotification to a PPortPrototype while also being able to identify the respective Process in which the actual recovery executes.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

process Process 0..1 ref Reference to the process which represents the State

recoveryAction PPortPrototype 0..1 iref This reference identifies the PortPrototype to be

atp.recommendedPackage=RecoveryNotificationMappings

*Element*, *[Referrable](#page-72-3)*, *UploadablePackageElement*

TimeValue 0..1 attr The maximum acceptable amount of time (in seconds),

<span id="page-72-0"></span>the notification. **Tags:**atp.Status=draft

be applied to.

[RecoveryNotification](#page-72-1) 0..1 ref This reference identifies the applicable Recovery

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, ExclusiveAreaNestingOrder, *HwDescription Entity*, *[ImplementationProps](#page-69-5)*, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, Pnc MappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, Someip

<span id="page-72-3"></span>**Table A.14: RecoveryNotificationToPPortPrototypeMapping**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

5

73 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

RequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

ExecutableInstanceRef

Notification to be mapped. **Tags:**atp.Status=draft

addressed as part of a PHM recovery.

**InstanceRef implemented by:**PPortPrototypeIn

*Class* **RecoveryNotification**

**Tags:**

*Class Referrable* (abstract)

*Base ARObject*

atp.Status=draft

<span id="page-72-2"></span>recovery Notification Timeout

recovery Notification <span id="page-72-1"></span>Management software. **Tags:**atp.Status=draft

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-72-3) Attribute Type Mult. Kind Note*

*Class* **RecoveryNotificationToPPortPrototypeMapping**

*Attribute Type Mult. Kind Note*

needs to be unique within its context and is intended for humans but even more for technical reference.

variables that shall be added to the respective Process's

command-line arguments applicable to the enclosing

scheduling policy for the initial thread of the application.

launching and terminating the process depending on the

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

4

<span id="page-73-1"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

**Tags:**

TagWithOptionalValue \* aggr This aggregation represents the collection of environment

error

ProcessArgument \* aggr This aggregation represents the collection of

String 0..1 attr This attribute represents the ability to define the

Integer 0..1 attr This is the scheduling priority requested by the

timeout EnterExitTimeout 0..1 aggr This aggregation can be used to specify the timeouts for

**Table A.16: StartupConfig**

74 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

environment prior to launch. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

StartupConfig. **Tags:**atp.Status=draft

0..1 attr This attribute defines the termination behavior of the

application itself. **Tags:**atp.Status=draft

Process.

StartupConfig. **Tags:**atp.Status=draft

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-73-0"></span>**Table A.15: Referrable**

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

executionError [ProcessExecutionError](#page-71-1) 0..1 ref this reference is used to identify the applicable execution

*Class Referrable* (abstract)

*Class* **StartupConfig**

**Tags:**

atp.Status=draft

*Element*, *[Referrable](#page-72-3)*

TerminationBehavior

Enum

*Attribute Type Mult. Kind Note*

shortName Fragment

environment Variable

process Argument (ordered)

scheduling Policy

scheduling Priority

termination Behavior

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

atp.recommendedPackage=StartupConfigs

*Note* This meta-class represents a reusable startup configuration for processes..

reporting of this SupervisionCheckpoint to the Phm.

**InstanceRef implemented by:**PhmCheckpointIn

active in this specific SupervisionMode.

of time with EXPIRED supervision status of the enclosing GlobalSupervision before it is considered STOPPED.

**Tags:**atp.Status=draft

context of a PortInterface. **Tags:**atp.Status=draft

ExecutableInstanceRef

**Tags:**atp.Status=draft

monitored.

PhmSupervision \* ref The reference defines which PhmSupervisions shall be

TimeValue 0..1 attr Defines in this SupervisionMode the acceptable amount

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

0..1 ref Reference to SupervisionModeCondition (Condition

under which the configuration made under this SupervisionMode are to be applied).

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement *Note* This element contains an instance reference to a RPortPrototype representing a checkpoint for Platform

checkpointId PositiveInteger 0..1 attr Defines the numeric value which is used to identify the

<span id="page-74-3"></span>phmCheckpoint [PhmCheckpoint](#page-69-4) 0..1 iref Instance reference to the PhmCheckpoint defined in the

<span id="page-74-5"></span>**Table A.17: SupervisionCheckpoint**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement

<span id="page-74-0"></span>**Table A.18: SupervisionMode**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-72-3)*

*Subclasses* AdaptiveApplicationSwComponentType, *AtomicSwComponentType*, CompositionSwComponentType,

5

75 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-74-2"></span>process Process 0..1 ref Reference to the Process this checkoint shall be

*Class* **SupervisionCheckpoint**

*Class* **SupervisionMode**

modeCondition SupervisionMode

Condition

*Class SwComponentType* (abstract)

active Supervision

<span id="page-74-4"></span>expired Supervision Tolerance

*Note* This element defines a SupervisionMode. **Tags:**atp.Status=draft

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-72-3) Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Note* Base class for AUTOSAR software components.

ParameterSwComponentType *Attribute Type Mult. Kind Note*

<span id="page-74-1"></span>Health Management. **Tags:**atp.Status=draft

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-72-3) Attribute Type Mult. Kind Note*

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of

atp.Splitkey=port.shortName, port.variationPoint.short

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

0..1 aggr This adds a documentation to the SwComponentType. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:**vh.latestBindingTime=preCompileTime

atp.Splitkey=swComponentDocumentation, sw ComponentDocumentation.variationPoint.shortLabel

4

Type can communicate.

**Stereotypes:** atpVariation

xml.sequenceOffset=-10

PortPrototypes.

**Tags:**

Label

**Tags:**

<span id="page-75-0"></span>**Table A.19: SwComponentType**

**Table A.20: SymbolProps**

76 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

port PortPrototype \* aggr The PortPrototypes through which this SwComponent

portGroup PortGroup \* aggr A port group being part of this component.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base ARObject*, *[ImplementationProps](#page-69-5)*, *[Referrable](#page-72-3) Attribute Type Mult. Kind Note* – – – – –

*Note* This meta-class represents the ability to contribute a part of a namespace.

*Class SwComponentType* (abstract)

SwComponent Documentation

swComponent Documentation

*Class* **SymbolProps**

<span id="page-76-0"></span>**B Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document to describe Inter-Functional Cluster (IFC) interfaces. In addition, the standardized public interfaces which are accessible by user space applications (see chapters [8](#page-44-0) and [9\)](#page-66-0) can also be

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

77 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

provider. Additional interfaces, parameters and return values can be added.

<span id="page-76-1"></span>**B.1 Overview**

might depend e.g. on the used Operating System.

used for interaction between Functional Clusters.

<span id="page-77-0"></span>**C Platform Extension API (normative)**

<span id="page-77-1"></span>**C.1 WatchdogInterface**

*Kind:* function

*Return value:* None

*Kind:* function

*Return value:* None

*Symbol:* FireWatchdogReaction()

*Syntax:* void FireWatchdogReaction ();

*Description:* Interface to fire an error reaction of the hardware watchdog.

*Symbol:* AliveNotification()

<span id="page-77-4"></span><span id="page-77-2"></span>**C.1.1 WatchdogInterface::AliveNotification**

*Syntax:* void AliveNotification ();

reaction.

<span id="page-77-5"></span><span id="page-77-3"></span>**C.1.2 WatchdogInterface::FireWatchdogReaction**

The focus of the APIs in this section are for OEM-specific platform extensions. The abstraction of the interfaces is lower which could lead to a higher machine dependency.

This chapter lists the required APIs for PHM to interact with the hardware watchdog.

*Description:* Called cyclically by PHM in configurable cycle time. Note: This time might differ from the cycle

**Table C.1: WatchdogInterface::AliveNotification**

**Table C.2: WatchdogInterface::FireWatchdogReaction**

78 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

If PHM does not report aliveness in configured time, WatchdogInterface shall initiate watchdog

time of triggering the "real" hardware watchdog.

• [SWS\_PHM\_01116]{DRAFT}: Definition of an identifier for a [Supervised En-](#page-8-1)

• [SWS\_PHM\_01133]{DRAFT}: Definition of an identifier for a Supervised Entity

• [SWS\_PHM\_01120]{DRAFT}: Definition of an identifier for a [Health Channel](#page-7-11)

• [SWS\_PHM\_01121]{DRAFT}: Definition of an identifier for a Health Channel Pro-

• [SWS\_PHM\_00321]{DRAFT}: Underlying data types (*[\[RS\\_PHM\\_00101\]](#page-15-0), [\[RS\\_-](#page-16-0)*

• [SWS\_PHM\_01131]{DRAFT}: Identifier Class Template (*[\[RS\\_PHM\\_00101\]](#page-15-0),*

• [SWS\_PHM\_01010]{DRAFT}: PHM Class (*[\[RS\\_PHM\\_00101\]](#page-15-0), [\[RS\\_PHM\\_-](#page-16-0)*

• [SWS\_PHM\_00458]{DRAFT}: Creation of PHM service interface (*[\[RS\\_PHM\\_-](#page-15-0)*

• [SWS\_PHM\_01124]{DRAFT}: Copy constructor for the use by SupervisedEntity and by HealthChannel (*[\[RS\\_PHM\\_00101\]](#page-15-0), [\[RS\\_PHM\\_00102\]](#page-16-0), [\[RS\\_HM\\_09254\]](#page-13-3),*

• [SWS\_PHM\_01125]{DRAFT}: The Platform Health Management shall provide a protected method ReportCheckpoint, provided by PHM (*[\[RS\\_PHM\\_00101\]](#page-15-0),*

• [SWS\_PHM\_01126]{DRAFT}: The Platform Health Management shall provide a protected method ReportHealthStatus, provided by PHM (*[\[RS\\_PHM\\_00102\]](#page-16-0),*

• [SWS\_PHM\_01101]{DRAFT}: Folder structure for header files (*[\[RS\\_PHM\\_-](#page-14-1)*

• [SWS\_PHM\_01134]{DRAFT} (*[\[RS\\_PHM\\_00101\]](#page-15-0), [\[RS\\_HM\\_09237\]](#page-13-1), [\[RS\\_PHM\\_-](#page-14-1)*

• [SWS\_PHM\_01160]{DRAFT}: Restricted access on GetLocalSupervisionsSta-

• [SWS\_PHM\_01135]{DRAFT} (*[\[RS\\_PHM\\_00101\]](#page-15-0), [\[RS\\_HM\\_09237\]](#page-13-1), [\[RS\\_PHM\\_-](#page-14-1)*

79 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

• [SWS\_PHM\_01018]{DRAFT}: Header file namespace (*[\[RS\\_PHM\\_00002\]](#page-14-0)*)

• [SWS\_PHM\_01013]{DRAFT}: Header file existence (*[\[RS\\_PHM\\_00001\]](#page-14-1)*)

[titys](#page-8-1) (*[\[RS\\_PHM\\_00003\]](#page-15-1), [\[RS\\_PHM\\_09240\]](#page-17-2), [\[RS\\_PHM\\_09241\]](#page-18-2)*)

Prototype (*[\[RS\\_PHM\\_00003\]](#page-15-1), [\[RS\\_PHM\\_09240\]](#page-17-2),[\[RS\\_PHM\\_09241\]](#page-18-2)*)

totype (*[\[RS\\_PHM\\_00003\]](#page-15-1), [\[RS\\_PHM\\_09240\]](#page-17-2),[\[RS\\_PHM\\_09241\]](#page-18-2)*)

*[00101\]](#page-15-0), [\[RS\\_PHM\\_00102\]](#page-16-0), [\[RS\\_HM\\_09254\]](#page-13-3), [\[RS\\_PHM\\_09257\]](#page-18-1)*)

(*[\[RS\\_PHM\\_00003\]](#page-15-1), [\[RS\\_PHM\\_09240\]](#page-17-2),[\[RS\\_PHM\\_09241\]](#page-18-2)*)

*[PHM\\_00102\]](#page-16-0), [\[RS\\_HM\\_09254\]](#page-13-3), [\[RS\\_PHM\\_09257\]](#page-18-1)*)

*[00102\]](#page-16-0), [\[RS\\_HM\\_09254\]](#page-13-3), [\[RS\\_PHM\\_09257\]](#page-18-1)*)

*[\[RS\\_PHM\\_09257\]](#page-18-1)*)

*[\[RS\\_HM\\_09254\]](#page-13-3)*)

*[\[RS\\_HM\\_09254\]](#page-13-3)*)

*[00001\]](#page-14-1), [\[RS\\_PHM\\_00002\]](#page-14-0)*)

*[00001\]](#page-14-1), [\[RS\\_PHM\\_00002\]](#page-14-0)*)

tus (*[\[RS\\_HM\\_09237\]](#page-13-1)*)

*[00001\]](#page-14-1)*)

*[\[RS\\_PHM\\_00102\]](#page-16-0), [\[RS\\_HM\\_09254\]](#page-13-3), [\[RS\\_PHM\\_09257\]](#page-18-1)*)

<span id="page-78-0"></span>**D Removed requirements**

• [SWS\_PHM\_01161]{DRAFT}: Restricted access on GetGlobalSupervisionSta-

• [SWS\_PHM\_00103]{DRAFT}: Timeout Monitoring for notification to State Man-

<span id="page-79-1"></span>**[SWS\_PHM\_NA]**{DRAFT} dThese requirements are not applicable as they are not

80 of 80 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

within the scope of this release.c*[\(RS\\_PHM\\_00108,](#page-16-2) [RS\\_PHM\\_00109\)](#page-16-3)*

tus (*[\[RS\\_HM\\_09237\]](#page-13-1)*)

agement (*[\[RS\\_HM\\_09159\]](#page-13-6), [\[RS\\_HM\\_09249\]](#page-13-2)*)

<span id="page-79-0"></span>**E Not applicable requirements**