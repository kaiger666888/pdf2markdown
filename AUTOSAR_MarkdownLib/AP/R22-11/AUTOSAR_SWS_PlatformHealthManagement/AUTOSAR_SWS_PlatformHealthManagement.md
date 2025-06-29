• Replaced Local Supervision with

• Rework of state machine for Global

GetGlobalSupervisionStatus() from

• Introduction of PhmErrorDomain functions and PhmException • Specification of Start and Stop of

Elementary Supervision

Supervision Status

class RecoveryAction

• Removed API

Supervisions

**Document Title** Specification of Platform Health

**Document Change History**

1 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 851

Management

• Health Channels are set to obsolete

notification to State Management

GetLocalSupervisionStatus() and GetGlobalSupervisionStatus() APIs

• Added Determination of Supervision

• Alignment of Enumeration Literal Indices of SupervisionStatus with Classic Platform WdgM types • Introduction of PhmErrorDomain • Introduction of WatchdogInterface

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

from SupervisedEntity class

Status from Foundation SWS\_HealthMonitoring • Added Mode Dependent Configuration Concept

• Removed retry after failed

• Removed

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

• Initial release

3 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

2018-03-29 18-03

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-12-0) 13

[5 Dependencies to other Functional Clusters](#page-14-0) 15

[6 Requirements Tracing](#page-15-0) 16

[7 Functional specification](#page-22-0) 23

[7.1 General description](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2 Supervision of Supervised Entities](#page-22-2) . . . . . . . . . . . . . . . . . . . . 23 [7.2.1 Start and Stop of Supervisions](#page-24-0) . . . . . . . . . . . . . . . . . 25 [7.2.1.1 Stopping of Alive Supervision for Self Terminating](#page-25-0)

[7.2.2 Supervision of processes started before Platform Health](#page-26-0)

[7.3 Health Channel Supervision](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.3.1 Health Status after Initialization](#page-27-0) . . . . . . . . . . . . . . . . . 28 [7.3.2 Configuration of Health Channel](#page-27-1) . . . . . . . . . . . . . . . . 28 [7.3.3 Reporting of Health Channel](#page-28-0) . . . . . . . . . . . . . . . . . . 29 [7.4 Supervision Modes](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.4.1 Effect of changing Mode](#page-29-0) . . . . . . . . . . . . . . . . . . . . 30 [7.5 Determination of Supervision Status](#page-31-0) . . . . . . . . . . . . . . . . . . . 32 [7.5.1 Determination of Elementary Supervision Status](#page-31-1) . . . . . . . 32 [7.5.2 Determination of Global Supervision Status](#page-36-0) . . . . . . . . . . 37 [7.6 Recovery actions](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.6.1 Notificaton to State Management](#page-43-0) . . . . . . . . . . . . . . . . 44 [7.6.2 Handling of Hardware Watchdog](#page-44-0) . . . . . . . . . . . . . . . . 45 [7.6.3 Configuration Parameters](#page-45-0) . . . . . . . . . . . . . . . . . . . . 46 [7.7 Multiple processes and multiple instances](#page-46-0) . . . . . . . . . . . . . . . . 47 [7.8 Functional cluster life-cycle](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . 48

5 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[Process](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . 26

[Management](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . 11 [3.2 Further applicable specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Known limitations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2 Applicability to car domains](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . 14

[5.1 Platform dependencies](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.1.1 Dependencies on Execution Management](#page-14-2) . . . . . . . . . . 15 [5.1.2 Dependencies on State Management](#page-14-3) . . . . . . . . . . . . . 15 [5.1.3 Dependencies on Watchdog Interface](#page-14-4) . . . . . . . . . . . . . 15 [5.1.4 Dependencies on other Functional Clusters](#page-14-5) . . . . . . . . . . 15 [5.2 Protocol layer dependencies](#page-14-6) . . . . . . . . . . . . . . . . . . . . . . . . 15

**Contents**

[7.8.1 Startup](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.8.2 Shutdown](#page-47-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.8.2.1 Handling of watchdog during shutdown](#page-47-3) . . . . . . . . 48

[8 API specification](#page-48-0) 49

[8.1 API Header files](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 8.1.1 [Supervised Entity](#page-48-2) . . . . . . . . . . . . . . . . . . . . . 49 8.1.2 [Health Channel](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . 50

[8.2 API Common Data Types](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . 51 [8.2.1 Generated Types](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.2.1.1 Enumeration for](#page-51-1) Checkpoint . . . . . . . . . . . . . 52 [8.2.1.2 Enumeration for](#page-52-0) Health Status . . . . . . . . . . 53

[8.3 API Reference](#page-56-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [8.3.1 SupervisedEntity API](#page-56-4) . . . . . . . . . . . . . . . . . . . . . . 57 [8.3.1.1 SupervisedEntity::SupervisedEntity](#page-57-0) . . . . . . . . . . 58 [8.3.1.2 SupervisedEntity::ReportCheckpoint](#page-57-1) . . . . . . . . . 58 [8.3.1.3 SupervisedEntity::~SupervisedEntity](#page-58-0) . . . . . . . . . 59 [8.3.1.4 SupervisedEntity::Operator=](#page-58-1) . . . . . . . . . . . . . 59 [8.3.2 HealthChannel API](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . 60 [8.3.2.1 HealthChannel::HealthChannel](#page-59-1) . . . . . . . . . . . . 60 [8.3.2.2 HealthChannel::ReportHealthStatus](#page-60-0) . . . . . . . . . 61 [8.3.2.3 HealthChannel::~HealthChannel](#page-60-1) . . . . . . . . . . . 61 [8.3.2.4 HealthChannel::Operator=](#page-61-0) . . . . . . . . . . . . . . . 62 [8.3.3 RecoveryAction API](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . 62 [8.3.3.1 RecoveryAction::RecoveryAction](#page-61-2) . . . . . . . . . . . 62 [8.3.3.2 RecoveryAction::Operator=](#page-62-0) . . . . . . . . . . . . . . 63 [8.3.3.3 RecoveryAction::~RecoveryAction](#page-63-0) . . . . . . . . . . 64 [8.3.3.4 RecoveryAction::RecoveryHandler](#page-63-1) . . . . . . . . . . 64 [8.3.3.5 RecoveryAction::Offer](#page-64-0) . . . . . . . . . . . . . . . . . 65 [8.3.3.6 RecoveryAction::StopOffer](#page-64-1) . . . . . . . . . . . . . . 65 [8.3.4 HealthChannelAction API](#page-64-2) . . . . . . . . . . . . . . . . . . . . 65 [8.3.4.1 HealthChannelAction::HealthChannelAction](#page-64-3) . . . . . 65 [8.3.4.2 HealthChannelAction::Operator=](#page-65-0) . . . . . . . . . . . 66 [8.3.4.3 HealthChannelAction::~HealthChannelAction](#page-66-0) . . . . 67 [8.3.4.4 HealthChannelAction::RecoveryHandler](#page-66-1) . . . . . . . 67

6 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[8.2.2 Non-generated types](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . 54 [8.2.2.1 ElementarySupervisionStatus](#page-53-1) . . . . . . . . . . . . . 54 [8.2.2.2 GlobalSupervisionStatus](#page-53-2) . . . . . . . . . . . . . . . . 54 [8.2.2.3 SupervisedEntity](#page-54-0) . . . . . . . . . . . . . . . . . . . . 55 [8.2.2.4 HealthChannel](#page-54-1) . . . . . . . . . . . . . . . . . . . . . 55 [8.2.2.5 RecoveryAction](#page-55-0) . . . . . . . . . . . . . . . . . . . . . 56 [8.2.2.6 HealthChannelAction](#page-55-1) . . . . . . . . . . . . . . . . . . 56 [8.2.2.7 TypeOfSupervision](#page-55-2) . . . . . . . . . . . . . . . . . . . 56 [8.2.2.8 Daisy Chaining Related Types \(Non-generated\)](#page-56-0) . . . 57 [8.2.2.9 Error and Exception Types](#page-56-1) . . . . . . . . . . . . . . . 57 [8.2.2.10 E2E Related Data Types](#page-56-2) . . . . . . . . . . . . . . . . 57

[8.3.4.5 HealthChannelAction::Offer](#page-67-0) . . . . . . . . . . . . . . 68 [8.3.4.6 HealthChannelAction::StopOffer](#page-67-1) . . . . . . . . . . . 68 [8.3.5 Forward supervision state \(daisy-chain\)](#page-68-0) . . . . . . . . . . . . 69 [8.4 API Errors](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [8.4.1 PhmErrc](#page-68-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [8.4.2 GetPhmDomain](#page-68-3) . . . . . . . . . . . . . . . . . . . . . . . . . 69 [8.4.3 MakeErrorCode](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . 70 [8.4.4 PhmException Class](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . 70 [8.4.4.1 PhmException::PhmException](#page-69-2) . . . . . . . . . . . . 70 [8.4.5 PhmErrorDomain Class](#page-70-0) . . . . . . . . . . . . . . . . . . . . . 71 [8.4.5.1 PhmErrorDomain::Errc](#page-70-1) . . . . . . . . . . . . . . . . . 71 [8.4.5.2 PhmErrorDomain::Exception](#page-71-0) . . . . . . . . . . . . . 72 [8.4.5.3 PhmErrorDomain::PhmErrorDomain](#page-71-1) . . . . . . . . . 72 [8.4.5.4 PhmErrorDomain::Name](#page-71-2) . . . . . . . . . . . . . . . . 72 [8.4.5.5 PhmErrorDomain::Message](#page-72-0) . . . . . . . . . . . . . . 73 [8.4.5.6 PhmErrorDomain::ThrowAsException](#page-72-1) . . . . . . . . 73

[9 Service Interfaces](#page-73-0) 74

[A Mentioned Manifest Elements](#page-74-0) 75

[B Interfaces to other Functional Clusters \(informative\)](#page-86-0) 87

[C Platform Extension API \(normative\)](#page-87-0) 88

[D Not applicable requirements](#page-88-0) 89

[E Change History](#page-89-0) 90

[R21-11](#page-89-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [E.1.1 Added Traceables in R21-11](#page-89-2) . . . . . . . . . . . . . . . . . . 90 [E.1.2 Changed Traceables in R21-11](#page-90-0) . . . . . . . . . . . . . . . . . 91 [E.1.3 Deleted Traceables in R21-11](#page-91-0) . . . . . . . . . . . . . . . . . 92

[R22-11](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [E.2.1 Added Traceables in R22-11](#page-92-1) . . . . . . . . . . . . . . . . . . 93 [E.2.2 Changed Traceables in R22-11](#page-94-0) . . . . . . . . . . . . . . . . . 95 [E.2.3 Deleted Traceables in R22-11](#page-95-0) . . . . . . . . . . . . . . . . . 96

[E.1 Change History of this document according to AUTOSAR Release](#page-89-1)

[E.2 Change History of this document according to AUTOSAR Release](#page-92-0)

7 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[B.1 Overview](#page-86-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87

[C.1 WatchdogInterface](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [C.1.1 WatchdogInterface::AliveNotification](#page-87-2) . . . . . . . . . . . . . . 88 [C.1.2 WatchdogInterface::FireWatchdogReaction](#page-87-3) . . . . . . . . . . 88

<span id="page-7-0"></span>**1 Introduction and functional overview**

functional cluster within the Adaptive Platform [\[1\]](#page-10-3).

relevant requirements from this standard.

Management].

This document is the software specification of the [Platform Health Management](#page-9-0)

The specification implements the requirements specified in [\[2,](#page-10-4) RS Platform Health

It also implements the general functionality described in the Foundation documents [\[3,](#page-10-5) RS Health Monitoring] and [\[4,](#page-10-6) ASWS Health Monitoring]. In addition to the functionality

[Health Monitoring](#page-8-2) is required by [\[5,](#page-10-7) ISO 26262:2018] (under the terms control flow monitoring, external monitoring facility, watchdog, logical monitoring, temporal monitoring, program sequence monitoring) and this specification is supposed to address all

8 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

specified in [\[4\]](#page-10-6), this document also defines [Health Channel Supervision](#page-8-1).

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

PHM Platform Health Management

<span id="page-8-3"></span>AUTOSAR Adaptive Platform see [\[6\]](#page-10-8) AUTOSAR Glossary

**Abbreviation: Description:**

**Acronym: Description:**

SE Supervised Entity

glossary].

The glossary below includes acronyms and abbreviations relevant to the specification or implementation of [Health Monitoring](#page-8-2) that are not included in the [\[6,](#page-10-8) AUTOSAR

E2E AUTOSAR End to End communication protection mechanism

<span id="page-8-5"></span>Alive Supervision Mechanism to check the timing constraints of cyclic [Supervised](#page-9-1)

ara::com Communication middleware for the [AUTOSAR Adaptive](#page-8-3)

<span id="page-8-4"></span>Checkpoint A point in the control flow of a [Supervised Entity](#page-9-1) where the

<span id="page-8-6"></span>Deadline Supervision Mechanism to check that the timing constraints for execution of

<span id="page-8-8"></span>Elementary Supervision Status Status that represents the current state of an [Alive Supervi-](#page-8-5)

<span id="page-8-7"></span>Function Group A [Function Group](#page-8-7) is a set of coherent [Processs](#page-9-3), which need

<span id="page-8-9"></span>Global Supervision Status Status that summarizes the [Elementary Supervision Sta-](#page-8-8)

<span id="page-8-11"></span>Health Channel Channel providing information about the [Health Status](#page-9-4) of a

<span id="page-8-1"></span>Health Channel Supervision Check if the health indicators registered by the supervised software are within the tolerances/limits.

<span id="page-8-2"></span>Health Monitoring Supervision of the software behaviour for correct timing and se-

9 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

ECU status, ...).

quence.

ured min and max limits.

[Platform](#page-8-3)

activity is reported.

<span id="page-8-10"></span>Daisy chaining Chaining multiple instances of [Health Monitoring](#page-8-2)

[Entitys](#page-9-1) to be within the configured min and max limits.

the transition from a Deadline Start [Checkpoint](#page-8-4) to a corresponding Deadline End [Checkpoint](#page-8-4) are within the config-

[sion](#page-8-5), [Deadline Supervision](#page-8-6) or [Logical Supervision](#page-9-2), based on the evaluation (correct/incorrect) of the supervision.

to be controlled consistently. Depending on the state of the [Function Group](#page-8-7), [Processes](#page-9-3) are started or terminated.

(sub)system. This might be the [Global Supervision Sta](#page-8-9)[tus](#page-8-9) of an application, the result any test routine or the status reported by a (sub)system (e.g. voltage monitoring, OS kernel,

[tus](#page-8-8) of a set of supervisions within a [Function Group](#page-8-7).

the [Global Supervision Status](#page-8-9) of an application, a Voltage State, an application state, the result of a RAM monitoring

[Supervised Entity](#page-9-1) or set of Supervised Entities) is executed in the sequence defined by the programmer (by the developed

supervision. A [Supervised Entity](#page-9-1) denotes a collection of [Checkpoints](#page-8-4) within the corresponding [SwComponentType](#page-84-0). A [SwComponentType](#page-84-0) can include zero, one or more Supervised Entities. A [Supervised Entity](#page-9-1) may be instantiated multiple times, in which case each instance is independently supervised.

[Entity](#page-9-1) Instances are to be monitored with a specific set of configuration parameters. Supervision parameters differ from one mode to other as the behavior (timing or sequence) of [Super](#page-9-1)[vised Entity](#page-9-1) changes from one mode to other. Modes are mutually exclusive. A mode can be "Normal", "Degradation".

<span id="page-9-4"></span>Health Status A set of states that are relevant to the supervised software (e.g.

<span id="page-9-2"></span>Logical Supervision Kind of online supervision of software that checks if the software [\(](#page-9-1)

<span id="page-9-3"></span>Process A [Process](#page-9-3) is a loaded instance of an executable to be executed

<span id="page-9-1"></span>Supervised Entity A whole or part of a [SwComponentType](#page-84-0) which is included in the

<span id="page-9-5"></span>Supervision Mode State of a machine or [Function Group](#page-8-7) in which [Supervised](#page-9-1)

**Table 2.1: Acronyms**

10 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

algorithm).

code).

<span id="page-9-0"></span>Platform Health Management [Health Monitoring](#page-8-2) for the Adaptive Platform

on a machine.

<span id="page-10-0"></span>**3 Related documentation**

<span id="page-10-3"></span>[1] Explanation of Adaptive Platform Design AUTOSAR\_EXP\_PlatformDesign

<span id="page-10-5"></span>[3] Requirements on Health Monitoring AUTOSAR\_RS\_HealthMonitoring

<span id="page-10-6"></span>[4] Specification of Health Monitoring

<http://www.iso.org>

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_BSWGeneral

<span id="page-10-11"></span>[9] Specification of State Management

<span id="page-10-14"></span>[12] Specification of Manifest

<span id="page-10-10"></span>[8] Specification of Adaptive Platform Core AUTOSAR\_SWS\_AdaptivePlatformCore

AUTOSAR\_SWS\_StateManagement

AUTOSAR\_SWS\_ExecutionManagement

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-10-2"></span>**3.2 Further applicable specification**

AUTOSAR\_EXP\_SWArchitecture

<span id="page-10-15"></span>[13] Explanation of Adaptive Platform Software Architecture

AUTOSAR\_EXP\_AdaptivePlatformInterfacesGuidelines

<span id="page-10-16"></span>[14] Guidelines for using Adaptive Platform interfaces

<span id="page-10-12"></span>[10] Specification of Execution Management

<span id="page-10-8"></span>[6] Glossary

AUTOSAR\_ASWS\_HealthMonitoring

<span id="page-10-9"></span>[7] General Specification of Basic Software Modules

<span id="page-10-4"></span>[2] Requirements on Platform Health Management AUTOSAR\_RS\_PlatformHealthManagement

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-10-7"></span>[5] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

<span id="page-10-13"></span>[11] Specification of Intrusion Detection System Manager for Adaptive Platform

AUTOSAR provides a general specification [\[7,](#page-10-9) SWS\_BSWGeneral] which is also applicable for [Platform Health Management](#page-9-0). The specification SWS General shall be

11 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

considered as additional and required specification for implementation of [Platform](#page-9-0)

AUTOSAR provides a core specification [\[8\]](#page-10-10) which is also applicable for [Platform](#page-9-0) [Health Management](#page-9-0). The chapter "General requirements for all FunctionalClusters" of this specification shall be considered as an additional and required specification for

12 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

implementation of [Platform Health Management](#page-9-0).

[Health Management](#page-9-0).

<span id="page-12-0"></span>**4 Constraints and assumptions**

currently not supported in this document release.

[Mode](#page-9-5) corresponding to old [Function Group](#page-8-7) state.

sive failures. Thereby the recovery might be hindered.

lease. See [\[9\]](#page-10-11) for information on "PowerMode".

not standardized in the specification.

• [Daisy chaining](#page-8-10) (i.e. forwarding Supervision Status, [Checkpoint](#page-8-4) or [Health](#page-8-11) [Channel](#page-8-11) information to an entity external to PHM or another PHM instance) is

Note: It is not intended to remove this feature from [AUTOSAR Adaptive Plat](#page-8-3)[form](#page-8-3) overall. Rather, it is an architectural question to which Functional Cluster

this feature belongs to, that is expected to be resolved for the next release.

• The configuration attribute for the alive notification cycle time (with respect to PHM sending AliveNotification to watchdog interface) is not specified for this re-

• A change in the value of Supervision (Alive/Deadline/Logical) configuration parameters between two [Function Group](#page-8-7) states wherein the process being supervised continues to execute on switching between these states is not considered. The Supervision continues as per configuration in the [Supervision](#page-9-5)

• Similar to above limitation, dynamic change between Supervision exclusion (disable) and Supervision inclusion (enable) on [Function Group](#page-8-7) state change wherein the process under consideration continues to execute on change in [Function Group](#page-8-7) state is not supported. Supervision exclusion or inclusion can be applied starting with the [Function Group](#page-8-7) state in which execution of the process begins and the same is applied until termination of the process.

• Currently specified mechanism of Notifying State Management on [Global Su](#page-8-9)[pervision Status](#page-8-9) reaching state [kStopped](#page-54-2) is insufficient in case of multiple failures. It could happen that the [Global Supervision Status](#page-8-9) remains in state [kStopped](#page-54-2) without further notification to State Management about succes-

• "PowerMode" dependent Supervision configuration is not supported in this re-

• Supervision is not supported for non-reporting processes (for information regarding what is a non-reporting process, please refer [\[10\]](#page-10-12)). Rationale: Supervision depends on process states. Non-reporting process is not expected to report its Execution State to Execution Management. Hence, [Platform Health Man](#page-9-0)[agement](#page-9-0) cannot be informed about the necessary process states by Execution

• Handling of multiple hardware watchdog instances is up to implementation and

13 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

• Interface with the Diagnostic Manager is not specified in this release.

• [Health Channels](#page-8-11) (HealthChannelExternalStatus) is set to obsolete.

<span id="page-12-1"></span>**4.1 Known limitations**

lease.

Management.

• State machine of [Elementary Supervision Status](#page-8-8) is not specified for inter process supervisions (inter process [Deadline Supervision](#page-8-6) and [Logical](#page-9-2)

14 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[Supervision](#page-9-2)) in this release.

<span id="page-13-0"></span>**4.2 Applicability to car domains**

No restriction

<span id="page-14-0"></span>**5 Dependencies to other Functional Clusters**

The interfaces within [AUTOSAR Adaptive Platform](#page-8-3) are not standardized.

The [Platform Health Management](#page-9-0) functional cluster is dependent on the Execu-

Following process state information is needed from Execution Management with re-

• process is about to be informed by Execution Management to terminate.

The [Platform Health Management](#page-9-0) functional cluster has an interface also with the State Management: If a failure is detected within a [Supervised Entity](#page-9-1) or via [Health Channel](#page-8-11), [Platform Health Management](#page-9-0) notifies State Management on

The [Platform Health Management](#page-9-0) functional cluster is dependent also on the

It is possible for all functional clusters to use the Supervision mechanisms provided by the [Platform Health Management](#page-9-0) by using [Checkpoints](#page-8-4) and the [Health](#page-8-11)

15 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-14-1"></span>**5.1 Platform dependencies**

tion Management Interface [\[10\]](#page-10-12).

• process terminated,

this failure.

None.

Watchdog Interface.

<span id="page-14-2"></span>**5.1.1 Dependencies on Execution Management**

spect to processes for which supervision is configured:

• process reporting Execution State kRunning,

<span id="page-14-3"></span>**5.1.2 Dependencies on State Management**

<span id="page-14-4"></span>**5.1.3 Dependencies on Watchdog Interface**

<span id="page-14-5"></span>**5.1.4 Dependencies on other Functional Clusters**

[Channels](#page-8-11) as the other Applications.

<span id="page-14-6"></span>**5.2 Protocol layer dependencies**

[\[SWS\\_PHM\\_01240\]](#page-68-4) [\[SWS\\_PHM\\_01241\]](#page-70-2) [\[SWS\\_PHM\\_01242\]](#page-69-3) [\[SWS\\_PHM\\_01243\]](#page-69-4) [\[SWS\\_PHM\\_01244\]](#page-69-5) [\[SWS\\_PHM\\_01245\]](#page-70-3) [\[SWS\\_PHM\\_01246\]](#page-71-3) [\[SWS\\_PHM\\_01247\]](#page-71-4) [\[SWS\\_PHM\\_01248\]](#page-71-5) [\[SWS\\_PHM\\_01249\]](#page-72-2) [\[SWS\\_PHM\\_01250\]](#page-72-3) [\[SWS\\_PHM\\_01251\]](#page-68-5)

[\[SWS\\_PHM\\_01246\]](#page-71-3)

[\[SWS\\_PHM\\_01243\]](#page-69-4) [\[SWS\\_PHM\\_01244\]](#page-69-5) [\[SWS\\_PHM\\_01247\]](#page-71-4) [\[SWS\\_PHM\\_01248\]](#page-71-5) [\[SWS\\_PHM\\_01249\]](#page-72-2) [\[SWS\\_PHM\\_01251\]](#page-68-5)

[\[SWS\\_PHM\\_01253\]](#page-47-4) [\[SWS\\_PHM\\_01254\]](#page-47-5) [\[SWS\\_PHM\\_01331\]](#page-24-1) [\[SWS\\_PHM\\_01332\]](#page-24-2) [\[SWS\\_PHM\\_01333\]](#page-24-3) [\[SWS\\_PHM\\_01335\]](#page-25-1) [\[SWS\\_PHM\\_01336\]](#page-26-2) [\[SWS\\_PHM\\_01337\]](#page-26-3) [\[SWS\\_PHM\\_01338\]](#page-26-4)

[\[SWS\\_PHM\\_00101\]](#page-43-1) [\[SWS\\_PHM\\_00102\]](#page-43-2) [\[SWS\\_PHM\\_00104\]](#page-43-3) [\[SWS\\_PHM\\_01147\]](#page-44-1) [\[SWS\\_PHM\\_01148\]](#page-44-2)

[\[SWS\\_PHM\\_01253\]](#page-47-4) [\[SWS\\_PHM\\_01254\]](#page-47-5)

[\[SWS\\_PHM\\_00104\]](#page-43-3) [\[SWS\\_PHM\\_00105\]](#page-44-3) [\[SWS\\_PHM\\_00106\]](#page-44-4)

[\[SWS\\_PHM\\_01253\]](#page-47-4) [\[SWS\\_PHM\\_01254\]](#page-47-5)

[\[SWS\\_PHM\\_00100\]](#page-22-3) [\[SWS\\_PHM\\_01137\]](#page-53-3) [\[SWS\\_PHM\\_01358\]](#page-53-4)

[\[SWS\\_PHM\\_01252\]](#page-47-6)

The following tables reference the requirements specified in [\[2\]](#page-10-4) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

<span id="page-15-10"></span>**[RS\_AP\_00127]** Usage of ara::core types. [\[SWS\\_PHM\\_01245\]](#page-70-3)

**Requirement Description Satisfied by**

<span id="page-15-0"></span>**6 Requirements Tracing**

<span id="page-15-8"></span>**[RS\_AP\_00119]** Return values / application errors.

<span id="page-15-9"></span>**[RS\_AP\_00132]** noexcept behavior of API

functions

<span id="page-15-2"></span>**[RS\_HM\_09125]** Health Monitoring shall provide

<span id="page-15-3"></span>**[RS\_HM\_09159]** Health Monitoring shall be able

<span id="page-15-6"></span>**[RS\_HM\_09222]** Health Monitoring shall provide

<span id="page-15-4"></span>**[RS\_HM\_09226]** Health Monitoring shall be able

<span id="page-15-7"></span>**[RS\_HM\_09235]** Health Monitoring shall provide

<span id="page-15-1"></span>**[RS\_HM\_09237]** Health Monitoring shall provide

<span id="page-15-5"></span>**[RS\_HM\_09244]** Health Monitoring shall support

watchdogs.

an Alive Supervision

to report supervision errors.

to wrongly trigger the serviced

a Logical Supervision

a Deadline Supervision

timeout watchdogs.

an interface to Supervised Entities informing them about their Supervision State.

16 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[\[SWS\\_PHM\\_01252\]](#page-47-6)

[\[SWS\\_PHM\\_01252\]](#page-47-6)

[\[SWS\\_PHM\\_00010\]](#page-27-2) [\[SWS\\_PHM\\_00100\]](#page-22-3) [\[SWS\\_PHM\\_00101\]](#page-43-1) [\[SWS\\_PHM\\_00102\]](#page-43-2) [\[SWS\\_PHM\\_00104\]](#page-43-3) [\[SWS\\_PHM\\_00105\]](#page-44-3) [\[SWS\\_PHM\\_00106\]](#page-44-4) [\[SWS\\_PHM\\_01252\]](#page-47-6) [\[SWS\\_PHM\\_01331\]](#page-24-1) [\[SWS\\_PHM\\_01332\]](#page-24-2) [\[SWS\\_PHM\\_01333\]](#page-24-3) [\[SWS\\_PHM\\_01334\]](#page-25-2) [\[SWS\\_PHM\\_01335\]](#page-25-1) [\[SWS\\_PHM\\_01336\]](#page-26-2) [\[SWS\\_PHM\\_01337\]](#page-26-3) [\[SWS\\_PHM\\_01338\]](#page-26-4)

[\[SWS\\_PHM\\_00424\]](#page-51-2) [\[SWS\\_PHM\\_00425\]](#page-51-3) [\[SWS\\_PHM\\_00426\]](#page-52-1) [\[SWS\\_PHM\\_01123\]](#page-57-2) [\[SWS\\_PHM\\_01127\]](#page-58-2) [\[SWS\\_PHM\\_01132\]](#page-54-3) [\[SWS\\_PHM\\_01211\]](#page-58-3) [\[SWS\\_PHM\\_01212\]](#page-57-3) [\[SWS\\_PHM\\_01213\]](#page-58-4) [\[SWS\\_PHM\\_01214\]](#page-57-4) [\[SWS\\_PHM\\_01215\]](#page-59-2) [\[SWS\\_PHM\\_01229\]](#page-23-0) [\[SWS\\_PHM\\_01334\]](#page-25-2) [\[SWS\\_PHM\\_01341\]](#page-23-1)

[\[SWS\\_PHM\\_01330\]](#page-28-2) [\[SWS\\_PHM\\_01339\]](#page-23-2)

[\[SWS\\_PHM\\_01229\]](#page-23-0) [\[SWS\\_PHM\\_01330\]](#page-28-2) [\[SWS\\_PHM\\_01339\]](#page-23-2)

**Requirement Description Satisfied by**

question-answer watchdogs.

building safety-related systems.

window watchdogs.

<span id="page-16-5"></span>**[RS\_HM\_09245]** Health Monitoring shall support

<span id="page-16-6"></span>**[RS\_HM\_09246]** Health Monitoring shall support

<span id="page-16-0"></span>**[RS\_HM\_09249]** Health Monitoring shall support

<span id="page-16-1"></span>**[RS\_HM\_09254]** Health Monitoring shall provide

<span id="page-16-3"></span>**[RS\_IAM\_00010]** Adaptive applications shall only

an interface to Supervised Entities to report the currently

<span id="page-16-2"></span>**[RS\_IAM\_00002]** Position of Policy Enforcement [\[SWS\\_PHM\\_01229\]](#page-23-0)

<span id="page-16-4"></span>**[RS\_Ids\_00810]** Basic SW security events [\[SWS\\_PHM\\_01339\]](#page-23-2)

17 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

be able to use AUTOSAR Resources when authorized

reached Checkpoint.

[\[SWS\\_PHM\\_00457\]](#page-59-3) [\[SWS\\_PHM\\_01002\]](#page-49-1) [\[SWS\\_PHM\\_01020\]](#page-49-2) [\[SWS\\_PHM\\_01114\]](#page-50-1) [\[SWS\\_PHM\\_01115\]](#page-50-2) [\[SWS\\_PHM\\_01122\]](#page-54-4) [\[SWS\\_PHM\\_01123\]](#page-57-2) [\[SWS\\_PHM\\_01127\]](#page-58-2) [\[SWS\\_PHM\\_01128\]](#page-60-2) [\[SWS\\_PHM\\_01132\]](#page-54-3) [\[SWS\\_PHM\\_01211\]](#page-58-3) [\[SWS\\_PHM\\_01212\]](#page-57-3) [\[SWS\\_PHM\\_01213\]](#page-58-4) [\[SWS\\_PHM\\_01214\]](#page-57-4) [\[SWS\\_PHM\\_01215\]](#page-59-2) [\[SWS\\_PHM\\_01221\]](#page-60-3) [\[SWS\\_PHM\\_01222\]](#page-59-4) [\[SWS\\_PHM\\_01223\]](#page-61-3) [\[SWS\\_PHM\\_01224\]](#page-60-4) [\[SWS\\_PHM\\_01225\]](#page-61-4)

[\[SWS\\_PHM\\_00457\]](#page-59-3) [\[SWS\\_PHM\\_01005\]](#page-48-3) [\[SWS\\_PHM\\_01113\]](#page-49-3) [\[SWS\\_PHM\\_01122\]](#page-54-4) [\[SWS\\_PHM\\_01123\]](#page-57-2) [\[SWS\\_PHM\\_01127\]](#page-58-2) [\[SWS\\_PHM\\_01128\]](#page-60-2) [\[SWS\\_PHM\\_01132\]](#page-54-3) [\[SWS\\_PHM\\_01211\]](#page-58-3) [\[SWS\\_PHM\\_01212\]](#page-57-3) [\[SWS\\_PHM\\_01213\]](#page-58-4) [\[SWS\\_PHM\\_01214\]](#page-57-4) [\[SWS\\_PHM\\_01215\]](#page-59-2) [\[SWS\\_PHM\\_01221\]](#page-60-3) [\[SWS\\_PHM\\_01222\]](#page-59-4) [\[SWS\\_PHM\\_01223\]](#page-61-3) [\[SWS\\_PHM\\_01224\]](#page-60-4) [\[SWS\\_PHM\\_01225\]](#page-61-4)

**Requirement Description Satisfied by**

Management shall provide a standardized header file structure for each service.

define the namespace for the

18 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

respective service.

<span id="page-17-1"></span>**[RS\_PHM\_00001]** The Platform Health

<span id="page-17-0"></span>**[RS\_PHM\_00002]** The service header files shall

[\[SWS\\_PHM\\_00424\]](#page-51-2) [\[SWS\\_PHM\\_00425\]](#page-51-3) [\[SWS\\_PHM\\_00426\]](#page-52-1) [\[SWS\\_PHM\\_01118\]](#page-52-2) [\[SWS\\_PHM\\_01119\]](#page-52-3) [\[SWS\\_PHM\\_01122\]](#page-54-4) [\[SWS\\_PHM\\_01129\]](#page-53-5) [\[SWS\\_PHM\\_01132\]](#page-54-3) [\[SWS\\_PHM\\_01138\]](#page-55-3) [\[SWS\\_PHM\\_01139\]](#page-55-4) [\[SWS\\_PHM\\_01140\]](#page-55-5) [\[SWS\\_PHM\\_01141\]](#page-61-5) [\[SWS\\_PHM\\_01142\]](#page-63-2) [\[SWS\\_PHM\\_01143\]](#page-64-4) [\[SWS\\_PHM\\_01144\]](#page-64-5) [\[SWS\\_PHM\\_01145\]](#page-63-3) [\[SWS\\_PHM\\_01149\]](#page-62-1) [\[SWS\\_PHM\\_01150\]](#page-62-2) [\[SWS\\_PHM\\_01151\]](#page-62-3) [\[SWS\\_PHM\\_01152\]](#page-62-4) [\[SWS\\_PHM\\_01231\]](#page-64-6) [\[SWS\\_PHM\\_01232\]](#page-66-2) [\[SWS\\_PHM\\_01233\]](#page-65-1) [\[SWS\\_PHM\\_01234\]](#page-65-2) [\[SWS\\_PHM\\_01235\]](#page-65-3) [\[SWS\\_PHM\\_01236\]](#page-66-3) [\[SWS\\_PHM\\_01237\]](#page-66-4) [\[SWS\\_PHM\\_01238\]](#page-67-2) [\[SWS\\_PHM\\_01239\]](#page-67-3)

[\[SWS\\_PHM\\_00424\]](#page-51-2) [\[SWS\\_PHM\\_00425\]](#page-51-3) [\[SWS\\_PHM\\_00426\]](#page-52-1) [\[SWS\\_PHM\\_01123\]](#page-57-2) [\[SWS\\_PHM\\_01127\]](#page-58-2) [\[SWS\\_PHM\\_01132\]](#page-54-3) [\[SWS\\_PHM\\_01211\]](#page-58-3) [\[SWS\\_PHM\\_01212\]](#page-57-3) [\[SWS\\_PHM\\_01213\]](#page-58-4) [\[SWS\\_PHM\\_01214\]](#page-57-4) [\[SWS\\_PHM\\_01215\]](#page-59-2) [\[SWS\\_PHM\\_01229\]](#page-23-0) [\[SWS\\_PHM\\_01341\]](#page-23-1)

**Requirement Description Satisfied by**

Management shall define how language specific data types are derived from modeled data

<span id="page-18-1"></span>**[RS\_PHM\_00003]** The Platform Health

<span id="page-18-0"></span>**[RS\_PHM\_00101]** Platform Health

Management shall provide a standardized C++ interface for the reporting of [Checkpoints](#page-8-4).

19 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

types.

[\[SWS\\_PHM\\_00457\]](#page-59-3) [\[SWS\\_PHM\\_01118\]](#page-52-2) [\[SWS\\_PHM\\_01119\]](#page-52-3) [\[SWS\\_PHM\\_01122\]](#page-54-4) [\[SWS\\_PHM\\_01128\]](#page-60-2) [\[SWS\\_PHM\\_01129\]](#page-53-5) [\[SWS\\_PHM\\_01221\]](#page-60-3) [\[SWS\\_PHM\\_01222\]](#page-59-4) [\[SWS\\_PHM\\_01223\]](#page-61-3) [\[SWS\\_PHM\\_01224\]](#page-60-4) [\[SWS\\_PHM\\_01225\]](#page-61-4) [\[SWS\\_PHM\\_01328\]](#page-28-3) [\[SWS\\_PHM\\_01329\]](#page-28-4) [\[SWS\\_PHM\\_01330\]](#page-28-2)

[\[SWS\\_PHM\\_00240\]](#page-29-1) [\[SWS\\_PHM\\_00241\]](#page-29-2) [\[SWS\\_PHM\\_00242\]](#page-30-0) [\[SWS\\_PHM\\_00243\]](#page-30-1) [\[SWS\\_PHM\\_00244\]](#page-29-3) [\[SWS\\_PHM\\_00245\]](#page-30-2) [\[SWS\\_PHM\\_01351\]](#page-33-0) [\[SWS\\_PHM\\_01352\]](#page-34-0) [\[SWS\\_PHM\\_01353\]](#page-34-1) [\[SWS\\_PHM\\_01354\]](#page-34-2) [\[SWS\\_PHM\\_01355\]](#page-35-0) [\[SWS\\_PHM\\_01356\]](#page-35-1)

[\[SWS\\_PHM\\_NA\]](#page-88-1)

[\[SWS\\_PHM\\_NA\]](#page-88-1)

**Requirement Description Satisfied by**

Management shall provide a standardized C++ interface for the reporting of Health

Management shall derive the Supervision Mode from Function

Management shall provide a standardized interface between

Management components used

Management shall provide the Daisy chaining interface

20 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

Platform Health

in a daisy chain.

over ara::com.

Group State(s).

<span id="page-19-0"></span>**[RS\_PHM\_00102]** Platform Health

<span id="page-19-1"></span>**[RS\_PHM\_00104]** Platform Health

<span id="page-19-2"></span>**[RS\_PHM\_00108]** Platform Health

<span id="page-19-3"></span>**[RS\_PHM\_00109]** Platform Health

Channel.

[\[SWS\\_PHM\\_00216\]](#page-37-0) [\[SWS\\_PHM\\_00217\]](#page-37-1) [\[SWS\\_PHM\\_00218\]](#page-38-0) [\[SWS\\_PHM\\_00219\]](#page-36-1) [\[SWS\\_PHM\\_00220\]](#page-38-1) [\[SWS\\_PHM\\_00221\]](#page-38-2) [\[SWS\\_PHM\\_00222\]](#page-38-3) [\[SWS\\_PHM\\_00223\]](#page-38-4) [\[SWS\\_PHM\\_00224\]](#page-38-5) [\[SWS\\_PHM\\_00225\]](#page-39-0) [\[SWS\\_PHM\\_00226\]](#page-39-1) [\[SWS\\_PHM\\_00227\]](#page-39-2) [\[SWS\\_PHM\\_00228\]](#page-39-3) [\[SWS\\_PHM\\_00229\]](#page-39-4) [\[SWS\\_PHM\\_00230\]](#page-40-0) [\[SWS\\_PHM\\_00231\]](#page-40-1) [\[SWS\\_PHM\\_00232\]](#page-40-2) [\[SWS\\_PHM\\_00233\]](#page-40-3) [\[SWS\\_PHM\\_00234\]](#page-40-4) [\[SWS\\_PHM\\_00237\]](#page-41-1) [\[SWS\\_PHM\\_00238\]](#page-41-2) [\[SWS\\_PHM\\_00239\]](#page-41-3) [\[SWS\\_PHM\\_01342\]](#page-31-2) [\[SWS\\_PHM\\_01343\]](#page-31-3) [\[SWS\\_PHM\\_01344\]](#page-32-0) [\[SWS\\_PHM\\_01345\]](#page-32-1) [\[SWS\\_PHM\\_01346\]](#page-32-2) [\[SWS\\_PHM\\_01347\]](#page-33-1) [\[SWS\\_PHM\\_01348\]](#page-33-2) [\[SWS\\_PHM\\_01349\]](#page-33-3) [\[SWS\\_PHM\\_01350\]](#page-33-4) [\[SWS\\_PHM\\_01351\]](#page-33-0) [\[SWS\\_PHM\\_01352\]](#page-34-0) [\[SWS\\_PHM\\_01353\]](#page-34-1) [\[SWS\\_PHM\\_01354\]](#page-34-2) [\[SWS\\_PHM\\_01355\]](#page-35-0) [\[SWS\\_PHM\\_01356\]](#page-35-1) [\[SWS\\_PHM\\_01357\]](#page-35-2)

[\[SWS\\_PHM\\_00224\]](#page-38-5) [\[SWS\\_PHM\\_00225\]](#page-39-0) [\[SWS\\_PHM\\_00228\]](#page-39-3) [\[SWS\\_PHM\\_00229\]](#page-39-4) [\[SWS\\_PHM\\_00230\]](#page-40-0) [\[SWS\\_PHM\\_00231\]](#page-40-1) [\[SWS\\_PHM\\_00238\]](#page-41-2) [\[SWS\\_PHM\\_00239\]](#page-41-3)

[\[SWS\\_PHM\\_01123\]](#page-57-2) [\[SWS\\_PHM\\_01211\]](#page-58-3) [\[SWS\\_PHM\\_01212\]](#page-57-3) [\[SWS\\_PHM\\_01213\]](#page-58-4) [\[SWS\\_PHM\\_01214\]](#page-57-4) [\[SWS\\_PHM\\_01215\]](#page-59-2)

**Requirement Description Satisfied by**

Supervision status

Management shall determine

<span id="page-20-0"></span>**[RS\_PHM\_00111]** Platform Health

<span id="page-20-1"></span>**[RS\_PHM\_00112]** Platform Health

<span id="page-20-2"></span>**[RS\_PHM\_09240]** Platform Health

reactions.

Management shall provide configurable delays of error

Management shall support multiple occurrences of the same Supervised Entity.

21 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[\[SWS\\_PHM\\_00424\]](#page-51-2) [\[SWS\\_PHM\\_00425\]](#page-51-3) [\[SWS\\_PHM\\_00426\]](#page-52-1)

[\[SWS\\_PHM\\_00010\]](#page-27-2) [\[SWS\\_PHM\\_00102\]](#page-43-2)

[\[SWS\\_PHM\\_00457\]](#page-59-3) [\[SWS\\_PHM\\_01118\]](#page-52-2) [\[SWS\\_PHM\\_01119\]](#page-52-3) [\[SWS\\_PHM\\_01122\]](#page-54-4) [\[SWS\\_PHM\\_01128\]](#page-60-2) [\[SWS\\_PHM\\_01129\]](#page-53-5) [\[SWS\\_PHM\\_01221\]](#page-60-3) [\[SWS\\_PHM\\_01222\]](#page-59-4) [\[SWS\\_PHM\\_01223\]](#page-61-3) [\[SWS\\_PHM\\_01224\]](#page-60-4) [\[SWS\\_PHM\\_01225\]](#page-61-4) [\[SWS\\_PHM\\_01328\]](#page-28-3) [\[SWS\\_PHM\\_01329\]](#page-28-4) [\[SWS\\_PHM\\_01330\]](#page-28-2)

**Requirement Description Satisfied by**

Checkpoints in a Supervised

Management shall provide an interface to receive Health Channel supervision status

Management shall provide an interface to Supervised Entities to report their health status.

22 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

multiple instances of

Entity occurrence.

<span id="page-21-2"></span>**[RS\_PHM\_09241]** Health Monitoring shall support

<span id="page-21-0"></span>**[RS\_PHM\_09255]** Platform Health

<span id="page-21-1"></span>**[RS\_PHM\_09257]** Platform Health

<span id="page-22-0"></span>**7 Functional specification**

The [Platform Health Management](#page-9-0) monitors applications with respect to timing constraints ([Alive Supervision](#page-8-5) and [Deadline Supervision](#page-8-6)) and logical program sequence ([Logical Supervision](#page-9-2)) as well as platform health ([Health](#page-8-1) [Channel Supervision](#page-8-1)). In case of a detected failure, [Platform Health Man](#page-9-0)[agement](#page-9-0) notifies State Management. As coordinator of the platform, State Manage-

Platform Health Management has also an interface to the hardware watchdog and can trigger a watchdog reaction in case of a critical failure where a notification to State

All the algorithms and the procedures for the [Platform Health Management](#page-9-0) are described in the Autosar Foundation document [\[4\]](#page-10-6) and are not specified here: only the Autosar Adaptive specificities, including the interfaces with the other functional clusters,

The interfaces of Health Management to other Functional Clusters are only informative

State Management coordinates the platform through Function Groups [\[9\]](#page-10-11). Within a

[Platform Health Management](#page-9-0) monitors [Supervised Entitys](#page-9-1). Each [Super](#page-9-1)[vised Entity](#page-9-1) maps to whole or part of a [Process](#page-9-3). The monitoring is active as long

[Platform Health Management](#page-9-0) provides three kinds of supervisions to monitor a [Supervised Entity](#page-9-1): [Alive Supervision](#page-8-5), [Deadline Supervision](#page-8-6) and [Logical Supervision](#page-9-2). The supervision algorithms are described in [\[4\]](#page-10-6). Only de-

The results of the supervisions of a [Supervised Entity](#page-9-1) Instance are reflected in the [Elementary Supervision Status](#page-8-8). The status of elementary supervisions within a [Function Group](#page-8-7) is conglomerated in the corresponding [Global Supervision](#page-8-9)

<span id="page-22-3"></span>**[SWS\_PHM\_00100]**{DRAFT} **Scope of Global Supervision** dThe Platform Health Management shall support one or a few [GlobalSupervision](#page-75-0) for a [Function](#page-8-7)

As described in [\[4\]](#page-10-6), the supervisions are based on checkpoints which are reported by

23 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

ment can decide how to handle the error and trigger a suitable recovery action.

<span id="page-22-1"></span>**7.1 General description**

Management is not sufficient.

are shown here below.

[Status](#page-8-9).

and are not standardized.

<span id="page-22-2"></span>**7.2 Supervision of Supervised Entities**

as the corresponding [Process](#page-9-3) is active.

[Group](#page-8-7).c*[\(RS\\_HM\\_09237,](#page-15-1) [RS\\_HM\\_09249\)](#page-16-0)*

the [Supervised Entity](#page-9-1) Instance.

Function Group, there may be multiple [Processes](#page-9-3) running.

tails specific for Adaptive Platform are described in this document.

<span id="page-23-1"></span>**[SWS\_PHM\_01341]**{DRAFT} **Reporting of Supervision Checkpoint mapped to No Supervision provision** dIf a [SupervisionCheckpoint](#page-83-0) reported to [Platform](#page-9-0)

• the corresponding [Supervised Entity](#page-9-1) instance is configured to [NoSupervi-](#page-78-0)

in the [Supervision Mode](#page-9-5) corresponding to the [Function Group](#page-8-7) State in which the process is executing, then [Platform Health Management](#page-9-0) shall ignore the reporting of the [SupervisionCheckpoint](#page-83-0) for evaluation of supervisions (Alive, Deadline

Note: The behavior in case of reported, undefined checkpoints is currently not speci-

<span id="page-23-0"></span>**[SWS\_PHM\_01229]**{DRAFT} **Restricted access on reporting of Checkpoints** dThe [Platform Health Management](#page-9-0) shall ignore the execution of [ReportCheckpoint](#page-57-5) for evaluation of Alive, Deadline and Logical Supervision if the reporting process does not correspond to the reported [SupervisionCheckpoint](#page-83-0), i.e. reporting process is not the same as reported [SupervisionCheckpoint](#page-83-0).[process](#page-83-1).c*[\(RS\\_PHM\\_00101,](#page-18-0)*

Example: Consider [SupervisionCheckpoint](#page-83-0) SV\_CP\_A is referencing Process Proc\_A through attribute [SupervisionCheckpoint](#page-83-0).[process](#page-83-1) in the manifest and it is referenced in [AliveSupervision](#page-74-1) through attribute [AliveSupervision](#page-74-1).[check](#page-74-2)[point](#page-74-2). In runtime, if a process other than Proc\_A (e.g: Proc\_B) reports SV\_CP\_A, then this reporting is not to be considered for evaluation of [Alive Supervision](#page-8-5).

If a checkpoint is reported by the "'wrong"' process, this is considered as access viola-

<span id="page-23-2"></span>**[SWS\_PHM\_01339]**{DRAFT} **Reporting access violation w.r.t. checkpoints to IdsM** dSecurity event PHM\_SEV\_ACCESSVIOLATION\_CHECKPOINT with the context data given in table [7.1](#page-24-4) shall be reported to IdsM (see [\[11\]](#page-10-13)) if it occurs that the reported [SupervisionCheckpoint](#page-83-0) does not correspond to the process reporting it, i.e. reporting process is not the same as reported [SupervisionCheckpoint](#page-83-0).[process](#page-83-1).c

24 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

• configured to (referenced in) [NoCheckpointSupervision](#page-77-0) or

[Health Management](#page-9-0) via [ReportCheckpoint](#page-57-5) is

and Logical).c*[\(RS\\_PHM\\_00101,](#page-18-0) [RS\\_HM\\_09254\)](#page-16-1)*

*[RS\\_HM\\_09254,](#page-16-1) [RS\\_IAM\\_00002,](#page-16-2) [RS\\_IAM\\_00010\)](#page-16-3)*

*[\(RS\\_IAM\\_00002,](#page-16-2) [RS\\_IAM\\_00010,](#page-16-3) [RS\\_Ids\\_00810\)](#page-16-4)*

tion and a potential security threat.

fied. This will be specified in the next release.

[sion](#page-78-0)

<span id="page-24-4"></span>*SEV component Description*

<span id="page-24-0"></span>**7.2.1 Start and Stop of Supervisions**

SEV ID 65

configured timeout.

*[HM\\_09249\)](#page-16-0)*

Name PHM\_SEV\_ACCESSVIOLATION\_CHECKPOINT

is this violation

Description Access violation with respect to reporting of checkpoint

Context Data • Identity of the process which is violating the access permissions

**Table 7.1: Checkpoint Access Violation SEV**

<span id="page-24-1"></span>**[SWS\_PHM\_01331]**{DRAFT} **Start of Alive Supervision** dThe [Platform Health](#page-9-0) [Management](#page-9-0) shall start the first [aliveReferenceCycle](#page-74-3) of a configured [AliveSu](#page-74-1)[pervision](#page-74-1) of a [Supervised Entity](#page-9-1) Instance as soon as the corresponding pro-

Rationale: Cyclic execution is expected only after process reached state kRunning. Execution Management monitors that the process reaches state kRunning within a

The information of process reporting Execution state kRunning is to be provided by Execution Management. through a vendor specific Inter Functional Cluster Interface.

<span id="page-24-2"></span>**[SWS\_PHM\_01332]**{DRAFT} **Checkpoints corresponding to Alive Supervision before kRunning** dWith respect to [Alive Supervision](#page-8-5), [Platform Health Man](#page-9-0)[agement](#page-9-0) shall ignore [Checkpoints](#page-8-4) reported by a [Supervised Entity](#page-9-1) Instance before the corresponding process reaches state kRunning.c*[\(RS\\_HM\\_09125,](#page-15-2) [RS\\_-](#page-16-0)*

Implementation hint: The same time base should be used between Execution Management and [Platform Health Management](#page-9-0) to synchronize the kRunning state

Note: The start of intra-process [Deadline Supervision](#page-8-6) and [Logical Supervi](#page-9-2)[sion](#page-9-2) (i.e. Logical and Deadline Supervision with all referenced [SupervisionCheck](#page-83-0)[point](#page-83-0)s corresponding to a single process) does not depend on the process reporting Execution State kRunning. That is, the [Deadline Supervision](#page-8-6) and [Logical](#page-9-2) [Supervision](#page-9-2) can start even before the process reaching state kRunning. Please

refer [\[4\]](#page-10-6) for details of [Deadline Supervision](#page-8-6) and [Logical Supervision](#page-9-2).

<span id="page-24-3"></span>**[SWS\_PHM\_01333]**{DRAFT} **Termination of Supervised Processes** dAs soon as [Platform Health Management](#page-9-0) receives the information from Execution Management that a supervised process is about to be notified to terminate (by issuing SIGTERM) or the process is terminated (considering the case of process terminat-

25 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

with the start of the Alive Supervision. See [\[SWS\\_PHM\\_01334\]](#page-25-2) for details.

cess reports Execution State kRunning.c*[\(RS\\_HM\\_09125,](#page-15-2) [RS\\_HM\\_09249\)](#page-16-0)*

• Function Group State in which process is executing when there

• Which [SupervisionCheckpoint](#page-83-0) is getting reported

ing abruptly, i.e. without SIGTERM issued by Execution Management), [Platform](#page-9-0) [Health Management](#page-9-0) shall stop all intra-process supervisions corresponding to the process (that is stop all Alive, Deadline and Logical Supervision involving [Supervi](#page-83-0)[sionCheckpoint](#page-83-0)s of the corresponding process only).c*[\(RS\\_HM\\_09125,](#page-15-2) [RS\\_HM\\_-](#page-16-0)*

Rationale: Process is expected to start terminating on receiving SIGTERM from Execution Management. Execution Management monitors the termination timeout once it issues SIGTERM to the process. Considering this, additional monitoring of the process by [Platform Health Management](#page-9-0) via Supervisions is considered to be not

<span id="page-25-2"></span>**[SWS\_PHM\_01334]**{DRAFT} **Time Source for Supervisions** dAll timing aspects related to [Platform Health Management](#page-9-0) shall be measured in the context of the reporting process using the same time source.c*[\(RS\\_HM\\_09254,](#page-16-1) [RS\\_HM\\_09249\)](#page-16-0)*

To avoid effect of delays and jitter in the inter-process communication to [Platform](#page-9-0) [Health Management](#page-9-0), timing aspects related to [Platform Health Management](#page-9-0) (i.e. synchronization of kRunning state between Execution Management and [Plat](#page-9-0)[form Health Management](#page-9-0), the timestamp w.r.t reporting of checkpoints (consider Deadline Supervision)) shall be taken in the context of the reporting process using the

Implementation Hint: ara::core::SteadyClock could be used to obtain time

In case of a Self-Terminating Process, the process can intentionally terminate even without SIGTERM being issued by Execution Management. Hence, it is necessary to mark the point in time at which the process starts to (self-) terminate so that the [Alive](#page-8-5) [Supervision](#page-8-5) could be stopped. This is intended to be achieved by process reporting a checkpoint named as [terminatingCheckpoint](#page-74-4). Additionally, a timeout (configurable) has to be monitored by [Platform Health Management](#page-9-0) to check that the process terminates within this duration since reporting of [terminatingCheckpoint](#page-74-4). This timeout check is to monitor that the process is not stuck in its execution and there-

Note: Unless SIGTERM is issued to the process by Execution Management, Execution

[Platform Health Management](#page-9-0) is to be informed by Execution Management re-

<span id="page-25-1"></span>**[SWS\_PHM\_01335]**{DRAFT} **Stopping of Alive Supervision for Self-Terminating Process** dIn case of Self-Terminating Process, [Alive Supervision](#page-8-5) shall be stopped on reporting of [terminatingCheckpoint](#page-74-4) by the process or as soon as [Platform Health Management](#page-9-0) receives the information from Execution Manage-

26 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-25-0"></span>**7.2.1.1 Stopping of Alive Supervision for Self Terminating Process**

Management will not monitor for process termination timeout.

*[09249\)](#page-16-0)*

necessary.

same time source.

fore is not terminating.

stamp (in other words, for time keeping).

garding the termination of the process.

ment that the process will be notified to terminate (by issuing SIGTERM), whichever is

<span id="page-26-2"></span>**[SWS\_PHM\_01336]**{DRAFT} **Timeout monitoring for termination of Self-Terminating Process** dOn reporting of [terminatingCheckpoint](#page-74-4) by a Self-Terminating Process, [Platform Health Management](#page-9-0) shall start monitoring the timeout. That is, [Platform Health Management](#page-9-0) shall monitor that the process terminates within [terminatingCheckpointTimeoutUntilTermination](#page-74-5) since reporting of [terminatingCheckpoint](#page-74-4). In case the process takes longer than [ter](#page-74-5)[minatingCheckpointTimeoutUntilTermination](#page-74-5) for termination, this shall be

<span id="page-26-3"></span>**[SWS\_PHM\_01337]**{DRAFT} **Unintended termination of Self-Terminating Process** dIf an [Alive Supervision](#page-8-5) is configured for a Self Terminating Process and if the process terminates without reporting [terminatingCheckpoint](#page-74-4) and no SIGTERM was issued to the process by Execution Management, then [Plat](#page-9-0)[form Health Management](#page-9-0) shall notify a failure of [Alive Supervision](#page-8-5) to State Management via [ara::phm::RecoveryAction::RecoveryHandler](#page-63-4).c*[\(RS\\_HM\\_-](#page-15-2)*

<span id="page-26-4"></span>**[SWS\_PHM\_01338]**{DRAFT} **Avoid redundant Monitoring of Termination for Self-Terminating Process** dIf an [Alive Supervision](#page-8-5) is configured for a Self Terminating Process and if after reporting of [terminatingCheckpoint](#page-74-4) and before [termi](#page-74-5)[natingCheckpointTimeoutUntilTermination](#page-74-5) is elapsed [Platform Health](#page-9-0) [Management](#page-9-0) receives the information from Execution Management that the process will be notified to terminate via SIGTERM, then [Platform Health Management](#page-9-0)

This is because, once SIGTERM is issued by Execution Management to the process,

<span id="page-26-0"></span>**7.2.2 Supervision of processes started before Platform Health Management**

Start of Supervision ([Alive Supervision](#page-8-5)/[Deadline Supervision](#page-8-6)/[Logical](#page-9-2) [Supervision](#page-9-2)) in case of processes that are started before [Platform Health](#page-9-0) [Management](#page-9-0) process (e.g, process corresponding to Execution Management) is not

Using [Health Channel Supervision](#page-8-1) the system integrator can hook external supervision results to the [Platform Health Management](#page-9-0). External supervision can be routines like RAM test, ROM test, kernel status, voltage monitoring etc. The external supervision performs the monitoring and debouncing. The determined result is

27 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

notified as failure to State Management.c*[\(RS\\_HM\\_09125,](#page-15-2) [RS\\_HM\\_09249\)](#page-16-0)*

shall stop monitoring the timeout.c*[\(RS\\_HM\\_09125,](#page-15-2) [RS\\_HM\\_09249\)](#page-16-0)*

Execution Management will monitor the process termination timeout.

standardized. It is up to Adaptive Platform Vendor specific decision.

<span id="page-26-1"></span>**7.3 Health Channel Supervision**

earlier.c*[\(RS\\_HM\\_09125,](#page-15-2) [RS\\_HM\\_09249\)](#page-16-0)*

*[09125,](#page-15-2) [RS\\_HM\\_09249\)](#page-16-0)*

classified according to the possible [Health Status](#page-9-4) values and sent to [Platform](#page-9-0)

• the result of an environment monitoring algorithm. e.g. Voltage Monitoring, Tem-

• the Global supervision status of the software under supervision.

• the result of a memory integrity test routine, e.g. RAM test, ROM test.

• the status of another platform instance or Virtual Machine or ECU.

[Management](#page-9-0) reports the status to State Management.

<span id="page-27-0"></span>**7.3.1 Health Status after Initialization**

[Health Channel](#page-8-11) in the configuration.

<span id="page-27-1"></span>**7.3.2 Configuration of Health Channel**

2. ID: Globally unique identifier (number)

following options:

A [Health Channel](#page-8-11) has the following configuration options:

1. Name: Globally unique name identifier, used by Applications.

• the status of the operating system or Kernel. e.g. OS Status, Kernel Status.

The various external monitoring routines shall report their result or status in the form of defined [Health Statuses](#page-9-4) to the [Platform Health Management](#page-9-0). The [Health](#page-9-4) [Status](#page-9-4) of a [Health Channel](#page-8-11) is the abstract format of the information that a [Health](#page-8-11) [Channel](#page-8-11) provides to the [Platform Health Management](#page-9-0). Two different [Health](#page-8-11) [Channels](#page-8-11) may have same [Health Status](#page-9-4) names to represent its result, e.g. high,

If a reaction on a determined [Health Status](#page-9-4) is necessary, [Platform Health](#page-9-0)

The [Health Status](#page-9-4) after initialization is controlled by the configuration container [HealthStatusInitValue](#page-27-3). This parameter may be configured once for each

<span id="page-27-2"></span>**[SWS\_PHM\_00010]**{OBSOLETE} **Not initialized Health Channel** dIf the container [HealthStatusInitValue](#page-27-3) does not exist or the [Health Channel](#page-8-11) does not already have an initial value, the [Platform Health Management](#page-9-0) shall treat the corresponding [Health Status](#page-9-4) as undefined and not use it until the corresponding [Health](#page-8-11) [Channel](#page-8-11) has been updated for the first time.c*[\(RS\\_PHM\\_09255,](#page-21-0) [RS\\_HM\\_09249\)](#page-16-0)*

<span id="page-27-3"></span>3. HealthStatusInitValue: Initial value of the corresponding Health Status.

A [Health Status](#page-9-4) represents a possible value of the [Health Channel](#page-8-11) and has the

28 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[Health Management](#page-9-0).

low, normal.

A [Health Channel](#page-8-11) can be

perature Monitoring.

1. Name: used by Applications, unique within the [Health Channel](#page-8-11)

2. ID: Identifier of the [Health Status](#page-9-4), unique within the [Health Channel](#page-8-11).

**Figure 7.1: [Health Channel](#page-8-11) configuration**

The current [Health Status](#page-9-4) is reported to [Platform Health Management](#page-9-0) via the

<span id="page-28-3"></span>**[SWS\_PHM\_01328]**{OBSOLETE} **Consistency of Health Status Identifier** dThe value of [healthStatusId](#page-60-6) reported via [ReportHealthStatus](#page-60-5) shall match the declared [statusId](#page-79-0) of the respective [PhmHealthChannelInterface](#page-78-1).[status](#page-78-2).c*[\(RS\\_-](#page-19-0)*

<span id="page-28-4"></span>**[SWS\_PHM\_01329]**{OBSOLETE} **Reporting of undefined Health Status Identifier** dIf a [healthStatusId](#page-60-6) is reported to [Platform Health Management](#page-9-0) and no corresponding [PhmHealthChannelStatus](#page-79-1) is configured in the context of the reporting [PhmHealthChannelInterface](#page-78-1), PHM shall ignore the reporting of healthStatus.c

<span id="page-28-2"></span>**[SWS\_PHM\_01330]**{OBSOLETE} **Restricted access on reporting of Health Status** dThe execution of [ReportHealthStatus](#page-60-5) shall be prevented (i.e, shall not be considered for notifying State Management) if the reporting process is not the same as the reported [HealthChannelExternalStatus](#page-76-0).[process](#page-76-1).c*[\(RS\\_PHM\\_00102,](#page-19-0) [RS\\_-](#page-21-1)*

Expected execution (timing or sequence) of the Software can change based on certain conditions. Hence, the value of the Supervision (Alive/Deadline/Logical) parameters might have to be changed based on conditions. For each such condition a mode called a [Supervision Mode](#page-9-5) can be configured. Currently, this condition can be configured

29 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-28-0"></span>**7.3.3 Reporting of Health Channel**

method [ReportHealthStatus](#page-60-5).

*[PHM\\_00102,](#page-19-0) [RS\\_PHM\\_09257\)](#page-21-1)*

*[\(RS\\_PHM\\_00102,](#page-19-0) [RS\\_PHM\\_09257\)](#page-21-1)*

<span id="page-28-1"></span>**7.4 Supervision Modes**

based on [Function Group](#page-8-7) State.

*[PHM\\_09257,](#page-21-1) [RS\\_IAM\\_00002,](#page-16-2) [RS\\_IAM\\_00010\)](#page-16-3)*

Note: It is possible to exclude (disable) Supervision for a [Supervised Entity](#page-9-1) Instance in a [Supervision Mode](#page-9-5). This can be achieved by configuring [NoSupervi-](#page-78-0)

In [AUTOSAR Adaptive Platform](#page-8-3), [Supervision Mode](#page-9-5) changes on [Function](#page-8-7)

Supervisions (Alive, Deadline and Logical) of the [Supervised Entitys](#page-9-1) correspond-

<span id="page-29-1"></span>**[SWS\_PHM\_00240]**{DRAFT} **Supervisions on termination of process** d[Alive](#page-8-5) [Supervision](#page-8-5), [Deadline Supervision](#page-8-6) and [Logical Supervision](#page-9-2) shall be stopped on termination of the corresponding process. Results of Alive, Deadline and

The termination of the process could be due to various reasons. It could be due to change in [Function Group](#page-8-7) State (the process is not configured to be executed in the new [Function Group](#page-8-7) State), a self-terminating process is terminating on its own

1. On termination of process, [Elementary Supervision Status](#page-8-8) of the corresponding [Supervised Entity](#page-9-1) Instance will be set to kDEACTIVATED.

2. For a process, monitoring is active when the process is executing (that is, when the Execution state of the process is "Initializing" or "Running" or "Terminating").

<span id="page-29-2"></span>**[SWS\_PHM\_00241]**{DRAFT} **Supervisions on Start of Process** dOn start of the process for which a Supervision ([Alive Supervision](#page-8-5), [Deadline Supervision](#page-8-6) and/or [Logical Supervision](#page-9-2)) is configured in the new [Function Group](#page-8-7) State, the Supervision ([Alive Supervision](#page-8-5), [Deadline Supervision](#page-8-6) and/or [Logi](#page-9-2)[cal Supervision](#page-9-2)) shall be performed as per the configured Supervision parameter values in the [Supervision Mode](#page-9-5) corresponding to new [Function Group](#page-8-7) State.c

<span id="page-29-3"></span>**[SWS\_PHM\_00244]**{DRAFT} **NoSupervision on Start of Process** dOn start of the process in the new [Function Group](#page-8-7) State, if [NoSupervision](#page-78-0) is configured for

30 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

or abrupt termination of a process (e.g. due to out of bound memory access).

It is deactivated (stopped) when the process is terminated.

[sion](#page-78-0) for the [Supervised Entity](#page-9-1) Instance in the [Supervision Mode](#page-9-5).

Function Group State change has following impact on processes:

Logical Supervision shall be set to correct.c*[\(RS\\_PHM\\_00104\)](#page-19-1)*

<span id="page-29-0"></span>**7.4.1 Effect of changing Mode**

• Certain processes are terminated.

• Certain processes are restarted.

• Certain processes are newly started.

• Remaining processes continue to execute.

ing to the processes shall be handled as follows.

[Group](#page-8-7) State change.

Note:

*[\(RS\\_PHM\\_00104\)](#page-19-1)*

a [Supervised Entity](#page-9-1) Instance corresponding to the process in the [Supervi](#page-9-5)[sion Mode](#page-9-5) corresponding to the new [Function Group](#page-8-7) State, then no Supervision (no [Alive Supervision](#page-8-5), [Deadline Supervision](#page-8-6) or [Logical Supervi](#page-9-2)[sion](#page-9-2)) shall be performed for the [Supervised Entity](#page-9-1) Instance in the [Supervision](#page-9-5)

Note: Even though it is supported to exclude (disable) Supervision in a particular [Supervision Mode](#page-9-5), dynamic change between Supervision inclusion (enable) and exclusion (disable) during execution of Process is not supported. Supervision exclusion can be applied starting from the [Supervision Mode](#page-9-5) corresponding to the [Function](#page-8-7) [Group](#page-8-7) state in which the execution of the process is started. Supervision exclusion continues until the termination of the process. The same principle applies to a change

<span id="page-30-3"></span>**Figure 7.2: Supervision Exclusion and change of Function Group State**

Figure [7.2](#page-30-3) shows an example: If Supervision is excluded in [Function Group](#page-8-7) state-A, same will continue in [Function Group](#page-8-7) state-B. Supervision can be applied again in

<span id="page-30-0"></span>**[SWS\_PHM\_00242]**{DRAFT} **Supervisions on Restart of Process** dSupervisions on restart of a process due to [Function Group](#page-8-7) State change shall be handled as termination of process (see [\[SWS\\_PHM\\_00240\]](#page-29-1)) followed by start of process (see

<span id="page-30-1"></span>**[SWS\_PHM\_00243]**{DRAFT} **Continuation of Supervisions** dSupervisions (Alive, Deadline and Logical) shall be continued with same values of Supervision parameters if the corresponding process continues to execute on [Function Group](#page-8-7) State

<span id="page-30-2"></span>**[SWS\_PHM\_00245]**{DRAFT} **Continuation of NoSupervision (Supervision Exclusion)** dIf [NoSupervision](#page-78-0) is configured for a [Supervised Entity](#page-9-1) Instance in the [Supervision Mode](#page-9-5) corresponding to the [Function Group](#page-8-7) State, in which the execution of the corresponding process starts, then no Supervision (no [Alive Supervi](#page-8-5)[sion](#page-8-5), [Deadline Supervision](#page-8-6) or [Logical Supervision](#page-9-2)) shall be continued on change in [Function Group](#page-8-7) State to a new state if the process continues to execute

31 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

state-C wherein the process is restarted (but not in state-B).

on [Function Group](#page-8-7) State change.c*[\(RS\\_PHM\\_00104\)](#page-19-1)*

[\[SWS\\_PHM\\_00241\]](#page-29-2)).c*[\(RS\\_PHM\\_00104\)](#page-19-1)*

change.c*[\(RS\\_PHM\\_00104\)](#page-19-1)*

[Mode](#page-9-5) corresponding to new [Function Group](#page-8-7) State.c*[\(RS\\_PHM\\_00104\)](#page-19-1)*

in supervision parameters.

<span id="page-31-0"></span>**7.5 Determination of Supervision Status**

<span id="page-31-1"></span>**7.5.1 Determination of Elementary Supervision Status**

1. Previous value of the [Elementary Supervision Status](#page-8-8),

[vision](#page-9-2). This is done based on the following:

[Status](#page-8-8) for intra process supervision is specified.

[Supervision](#page-9-2).c*[\(RS\\_PHM\\_00111\)](#page-20-0)*

supervision with all possible states.

sions.

Based on the results of [Alive Supervision](#page-8-5), [Deadline Supervision](#page-8-6) and [Log](#page-9-2)[ical Supervision](#page-9-2) the [Elementary Supervision Status](#page-8-8) and [Global Su](#page-8-9)[pervision Status](#page-8-9) are determined. Please refer [\[4\]](#page-10-6) for details of these Supervi-

The [Elementary Supervision Status](#page-8-8) state machine determines the status of an individual [Alive Supervision](#page-8-5), [Deadline Supervision](#page-8-6) and [Logical Super-](#page-9-2)

2. Current values of the result (correct/incorrect) of the corresponding [Alive Su-](#page-8-5)

[pervision](#page-8-5), [Deadline Supervision](#page-8-6) and [Logical Supervision](#page-9-2)

The state machine is initialized at the initialization of the [Platform Health Man](#page-9-0)[agement](#page-9-0). Note: In this release, only state machine for [Elementary Supervision](#page-8-8)

<span id="page-31-2"></span>**[SWS\_PHM\_01342]**{DRAFT} **Tracking of Elementary Supervision Status** dThe [Platform Health Management](#page-9-0) shall track the [Elementary Supervision](#page-8-8) [Status](#page-8-8) of each [Alive Supervision](#page-8-5), [Deadline Supervision](#page-8-6) and [Logical](#page-9-2)

Figure [7.3](#page-32-3) shows the state machine for [Elementary Supervision Status](#page-8-8) of a

<span id="page-31-3"></span>**[SWS\_PHM\_01343]**{DRAFT} **States of state machine for Elementary Supervision Status** dThe [Platform Health Management](#page-9-0) shall have the [Elementary Super](#page-8-8)[vision Statuses](#page-8-8) kOK, kDEACTIVATED, kEXPIRED and kFAILED.c*[\(RS\\_PHM\\_-](#page-20-0) [00111\)](#page-20-0)* See also figure [7.3](#page-32-3) and [ara::phm::ElementarySupervisionStatus](#page-53-6).

32 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

Please note that the status kFAILED is only relevant for [Alive Supervision](#page-8-5).

<span id="page-32-3"></span>**Figure 7.3: Elementary Supervision Status**

For the transitions between the states of the [Elementary Supervision Status](#page-8-8)

<span id="page-32-0"></span>**[SWS\_PHM\_01344]**{DRAFT} **Initialization of state machine for Elementary Supervision Status** dOn start of [Platform Health Management](#page-9-0) all state machines for [Elementary Supervision Status](#page-8-8) shall be initialized to kDEACTIVATED and for [Alive Supervision](#page-8-5) the counter for failed Alive Supervision reference cycles shall

<span id="page-32-1"></span>**[SWS\_PHM\_01345]**{DRAFT} **Keep Elementary Supervision Status kOK** dIf the [El](#page-8-8)[ementary Supervision Status](#page-8-8) is kOK and the results of the corresponding supervision are correct, i.e. all checkpoints are reported according to configuration and in case of [Alive Supervision](#page-8-5) the counter for failed Alive Supervision reference cycles is zero, then the [Platform Health Management](#page-9-0) shall keep the supervision in

<span id="page-32-2"></span>**[SWS\_PHM\_01346]**{DRAFT} **Switch Elementary Supervision Status from kOK to kEXPIRED** dIf the [Elementary Supervision Status](#page-8-8) is kOK AND in case the

1. [Alive Supervision](#page-8-5) a permanent failure is detected, i.e. the counter for failed Alive Supervision reference cycles exceeds failure tolerance [failedRefer-](#page-74-6)

33 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

be set to zero (0).c*[\(RS\\_PHM\\_00111\)](#page-20-0)* See transition (1) in figure [7.3.](#page-32-3)

the [Elementary Supervision Status](#page-8-8) kOK.c*[\(RS\\_PHM\\_00111\)](#page-20-0)*

[Elementary Supervision Status](#page-8-8) corresponds to

[enceCyclesTolerance](#page-74-6)) OR

the following rules apply:

2. [Deadline Supervision](#page-8-6) or [Logical Supervision](#page-9-2) the result of the super-

THEN the [Platform Health Management](#page-9-0) shall change the [Elementary Super](#page-8-8)[vision Status](#page-8-8) to kEXPIRED and stop the corresponding supervision.c*[\(RS\\_PHM\\_-](#page-20-0)*

The below requirements show the important difference of [Alive Supervision](#page-8-5) versus [Deadline Supervision](#page-8-6) and [Logical Supervision](#page-9-2): the [Alive Supervi-](#page-8-5)

<span id="page-33-1"></span>**[SWS\_PHM\_01347]**{DRAFT} **Switch Elementary Supervision Status from kOK to kFAILED** dIf [Elementary Supervision Status](#page-8-8) is kOK AND the corresponding supervision is [Alive Supervision](#page-8-5) AND a temporary failure is detected, i.e. the counter for failed Alive Supervision reference cycles is greater than zero but does not exceed failure tolerance [failedReferenceCyclesTolerance](#page-74-6), THEN the [Plat](#page-9-0)[form Health Management](#page-9-0) shall change the [Elementary Supervision Sta-](#page-8-8)

<span id="page-33-2"></span>**[SWS\_PHM\_01348]**{DRAFT} **Keep Elementary Supervision Status kFAILED** dIf the [Elementary Supervision Status](#page-8-8) is kFAILED AND the counter for failed Alive Supervision reference cycles is greater than zero but does not exceed failure tolerance [failedReferenceCyclesTolerance](#page-74-6) THEN the [Platform Health](#page-9-0) [Management](#page-9-0) shall keep the [Elementary Supervision Status](#page-8-8) kFAILED.c*[\(RS\\_-](#page-20-0)*

<span id="page-33-3"></span>**[SWS\_PHM\_01349]**{DRAFT} **Switch Elementary Supervision Status from kFAILED to kOK** dIf the [Elementary Supervision Status](#page-8-8) is kFAILED AND there is no failure present in the [Alive Supervision](#page-8-5), i.e. the counter for failed Alive Supervision reference cycles is zero, THEN the [Platform Health Management](#page-9-0) shall change the [Elementary Supervision Status](#page-8-8) to kOK.c*[\(RS\\_PHM\\_00111\)](#page-20-0)*

<span id="page-33-4"></span>**[SWS\_PHM\_01350]**{DRAFT} **Switch Elementary Supervision Status from kFAILED to kEXPIRED** dIf the [Elementary Supervision Status](#page-8-8) is kFAILED AND if the [Alive Supervision](#page-8-5) has a permanent failure, i.e. the counter for failed Alive Supervision reference cycles exceeds failure tolerance [failedReferenceCy](#page-74-6)[clesTolerance](#page-74-6), THEN the [Platform Health Management](#page-9-0) shall change the [El](#page-8-8)[ementary Supervision Status](#page-8-8) to kEXPIRED and stop the corresponding super-

<span id="page-33-0"></span>**[SWS\_PHM\_01351]**{DRAFT} **Switch Elementary Supervision Status from kOK to kDEACTIVATED** dIf the [Elementary Supervision Status](#page-8-8) is kOK AND [Platform](#page-9-0) [Health Management](#page-9-0) receives the information from Execution Management that the corresponding process is about to be notified to terminate (by issuing SIGTERM) or the process is terminated (considering the case of process terminating abruptly, i.e. without SIGTERM issued by Execution Management), THEN the [Platform Health Man](#page-9-0)[agement](#page-9-0) shall change the [Elementary Supervision Status](#page-8-8) to kDEACTIVATED

34 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

vision is incorrect

*[PHM\\_00111\)](#page-20-0)*

See transition (5) in figure [7.3.](#page-32-3)

*[00111\)](#page-20-0)* See transition (2) in figure [7.3.](#page-32-3)

[sion](#page-8-5) has an error tolerance for failed reference cycles.

vision.c*[\(RS\\_PHM\\_00111\)](#page-20-0)* See transition (6) in figure [7.3.](#page-32-3)

[tus](#page-8-8) to kFAILED.c*[\(RS\\_PHM\\_00111\)](#page-20-0)* See transition (3) in figure [7.3.](#page-32-3)

and for [Alive Supervision](#page-8-5) the counter for failed Alive Supervision reference cycles shall be set to zero (0).c*[\(RS\\_PHM\\_00111,](#page-20-0) [RS\\_PHM\\_00104\)](#page-19-1)* See transition (7) in

<span id="page-34-0"></span>**[SWS\_PHM\_01352]**{DRAFT} **Switch Elementary Supervision Status from kFAILED to kDEACTIVATED** dIf the [Elementary Supervision Status](#page-8-8) is kFAILED AND [Platform Health Management](#page-9-0) receives the information from Execution Management that the corresponding process is about to be notified to terminate (by issuing SIGTERM) or the process is terminated (considering the case of process terminating abruptly, i.e. without SIGTERM issued by Execution Management), THEN the [Platform Health Management](#page-9-0) shall change the [Elementary Super](#page-8-8)[vision Status](#page-8-8) to kDEACTIVATED and the counter for failed [Alive Supervision](#page-8-5) reference cycles shall be set to zero (0).c*[\(RS\\_PHM\\_00111,](#page-20-0) [RS\\_PHM\\_00104\)](#page-19-1)* See

<span id="page-34-1"></span>**[SWS\_PHM\_01353]**{DRAFT} **Keep Elementary Supervision Status kDEACTIVATED** dIf the [Elementary Supervision Status](#page-8-8) is kDEACTIVATED then, unless there is a switch to a [Supervision Mode](#page-9-5) (due to change in corresponding [Function](#page-8-7) [Group](#page-8-7) State) in which the corresponding supervision is configured to be monitored

• for [Alive Supervision](#page-8-5): the corresponding Process reports Execution State

• for [Deadline Supervision](#page-8-6) and [Logical Supervision](#page-9-2): any checkpoint

the [Platform Health Management](#page-9-0) shall not perform the supervision and keep the [Elementary Supervision Status](#page-8-8) kDEACTIVATED.c*[\(RS\\_PHM\\_00111,](#page-20-0) [RS\\_-](#page-19-1)*

<span id="page-34-2"></span>**[SWS\_PHM\_01354]**{DRAFT} **Switch Elementary Supervision Status from kDE-ACTIVATED to kOK** dIf the [Elementary Supervision Status](#page-8-8) is kDEACTIVATED AND there is a switch to a [Supervision Mode](#page-9-5) (due to change in corresponding [Function Group](#page-8-7) State) in which the [Supervised Entity](#page-9-1) Instance is configured

• for [Alive Supervision](#page-8-5): the corresponding Process reports Execution State

• for [Deadline Supervision](#page-8-6): when first time the checkpoint of the Supervision

• for [Logical Supervision](#page-9-2): when first time the checkpoint of the Supervision is reported and the supervision result for reporting of this checkpoint is correct

THEN [Platform Health Management](#page-9-0) shall change the [Elementary Supervi](#page-8-8)[sion Status](#page-8-8) to kOK.c*[\(RS\\_PHM\\_00111,](#page-20-0) [RS\\_PHM\\_00104\)](#page-19-1)* See transition (9) in fig-

35 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

corresponding to the supervision is reported

figure [7.3.](#page-32-3)

AND

transition (8) in figure [7.3.](#page-32-3)

kRunning

to be monitored AND

kRunning

is reported

ure [7.3.](#page-32-3)

*[PHM\\_00104\)](#page-19-1)*

<span id="page-35-0"></span>**[SWS\_PHM\_01355]**{DRAFT} **Switch Elementary Supervision Status from kEX-PIRED to kDEACTIVATED** dIf the [Elementary Supervision Status](#page-8-8) is kEX-PIRED AND the [Elementary Supervision Status](#page-8-8) does not correspond to Operating System, Execution Management or State Management AND [Platform Health](#page-9-0) [Management](#page-9-0) receives the information from Execution Management that the corresponding process is about to be notified to terminate (by issuing SIGTERM) or the process is terminated (considering the case of process terminating abruptly, i.e. without SIGTERM issued by Execution Management), THEN the [Platform Health Man](#page-9-0)[agement](#page-9-0) shall change the [Elementary Supervision Status](#page-8-8) to kDEACTIVATED and for [Alive Supervision](#page-8-5) the counter for failed Alive Supervision reference cycles shall be set to zero (0).c*[\(RS\\_PHM\\_00111,](#page-20-0) [RS\\_PHM\\_00104\)](#page-19-1)* See transition (4) in

Note: Transition (4) is not applicable in case of [Elementary Supervision Sta](#page-8-8)[tus](#page-8-8) corresponding to supervision of Operating System, Execution Management or State Management reaches kEXPIRED. In this case, recovery (state change from kEXPIRED to kDEACTIVATED) is intended to be through watchdog action (see

Note: How to determine whether a supervision corresponds to Execution Management/Operating System is not standardized. A relation to State Management can be determined via the attribute [functionClusterAffiliation](#page-80-0) in the configuration of

Configuration of Supervisions ([AliveSupervision](#page-74-1)/ [DeadlineSupervision](#page-75-1)/ [Log](#page-77-1)[icalSupervision](#page-77-1)) have reference to [SupervisionCheckpoint](#page-83-0) which in turn

This [Process](#page-80-1) contains the attribute [Process](#page-80-1).[functionClusterAffilia](#page-80-0)[tion](#page-80-0) and one of the values standardized for this attribute by AUTOSAR is "'STATE\_MANAGEMENT"'. In this way it is possible to Identify which Supervisions

<span id="page-35-1"></span>**[SWS\_PHM\_01356]**{DRAFT} **Keep Elementary Supervision Status kEXPIRED** dIf the [Elementary Supervision Status](#page-8-8) is kEXPIRED then, unless [Platform](#page-9-0) [Health Management](#page-9-0) receives the information from Execution Management that the corresponding process is about to be notified to terminate (by issuing SIGTERM) or the process is terminated (considering the case of process terminating abruptly, i.e. without SIGTERM issued by Execution Management), the [Platform Health Management](#page-9-0) shall not perform the supervision and keep the [Elementary Supervision Status](#page-8-8)

<span id="page-35-2"></span>**[SWS\_PHM\_01357]**{DRAFT} **Switch Elementary Supervision Status from kDEAC-TIVATED to kEXPIRED** dIf the [Elementary Supervision Status](#page-8-8) is kDEACTI-VATED and it corresponds to [Logical Supervision](#page-9-2), when first time the checkpoint of the supervision is reported and the supervision result for reporting of this checkpoint is incorrect, then [Platform Health Management](#page-9-0) shall change the [Elementary](#page-8-8) [Supervision Status](#page-8-8) to kEXPIRED and stop the corresponding supervision.c*[\(RS\\_-](#page-20-0)*

36 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

refers [Process](#page-80-1) in [SupervisionCheckpoint](#page-83-0).[process](#page-83-1).

kEXPIRED.c*[\(RS\\_PHM\\_00111,](#page-20-0) [RS\\_PHM\\_00104\)](#page-19-1)*

*[PHM\\_00111\)](#page-20-0)* See transition (10) in figure [7.3.](#page-32-3)

figure [7.3.](#page-32-3)

[Process](#page-80-1):

[\[SWS\\_PHM\\_00105\]](#page-44-3)).

correspond to State Management.

Note: Transition (10) is applicable for [Elementary Supervision Status](#page-8-8) of [Log-](#page-9-2)

The [Global Supervision Status](#page-8-9) is determined based on the [Elementary Su](#page-8-8)[pervision Status](#page-8-8) of a set of Alive, Deadline and/or Logical Supervisions within a [Function Group](#page-8-7) which are configured as part of a single [GlobalSupervision](#page-75-0). [Global Supervision Status](#page-8-9) is "worst-of" all included [Elementary Supervi-](#page-8-8)

The [Global Supervision Status](#page-8-9) has similar values as the [Elementary Su](#page-8-8)[pervision Status](#page-8-8). The main differences are the addition of the kSTOPPED value.

The [Platform Health Management](#page-9-0) reports a detected failure to State Management as soon as state kEXPIRED is reached. State kSTOPPED is used only for critical failures which need a direct reaction via hardware watchdog. From AUTOSAR point of view, this is relevant for failures in supervisions corresponding to Operating System, State Management or Execution Management. [Platform Health Manage](#page-9-0)[ment](#page-9-0) triggers the watchdog reaction by not setting a correct watchdog trigger condition as soon as state kSTOPPED is reached, see [\[SWS\\_PHM\\_00105\]](#page-44-3). This transition and therefore the reaction can be postponed for a configurable amount of time, named [expiredSupervisionTolerance](#page-84-1). This could be used to allow clean-up activities

The [expiredSupervisionTolerance](#page-84-1) is implemented within the state machine of the [Global Supervision Status](#page-8-9). The defined state machine is in the state kEX-PIRED while the error reaction is postponed. Since the transition to state kSTOPPED is only applicable for supervisions triggering a watchdog reaction, the parameter [ex](#page-84-1)[piredSupervisionTolerance](#page-84-1) is only relevant in this case. **That means, it is mandatory to configure [expiredSupervisionTolerance](#page-84-1) only in case of Global Supervision corresponding to Operating System, State Management or Execution Management.** A constraint in this regard is not added in [\[12\]](#page-10-14) as Execution Management is not a modelled process and Operating System is not represented in the

A change in [Global Supervision Status](#page-8-9) can be logged by Platform Health Man-

<span id="page-36-1"></span>**[SWS\_PHM\_00219]**{DRAFT} **Calculation of Global Supervision Status** dThe [Plat](#page-9-0)[form Health Management](#page-9-0) shall calculate the [Global Supervision Status](#page-8-9) of

Whether the evaluation of [Global Supervision Status](#page-8-9) and the [Elementary](#page-8-8) [Supervision Status](#page-8-8) that it aggregates is time triggered (periodic evaluation) or [e](#page-8-6)vent triggered (on availability of a new result for [Alive Supervision](#page-8-5) / [Deadline](#page-8-6)

37 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

before a watchdog reset, e.g. writing the error cause, writing NVRAM data.

[ical Supervision](#page-9-2) only.

[sion Statuses](#page-8-8).

model.

agement for test/debugging purposes.

each configured [GlobalSupervision](#page-75-0).c*[\(RS\\_PHM\\_00111\)](#page-20-0)*

<span id="page-36-0"></span>**7.5.2 Determination of Global Supervision Status**

Figure [7.4](#page-37-2) shows the values and transitions between them.

[Supervision](#page-8-6) / [Logical Supervision](#page-9-2)) is up to Adaptive Platform Vendor's deci-

<span id="page-37-0"></span>**[SWS\_PHM\_00216]**{DRAFT} **States of the state machine for Global Supervision Status** dThe [Platform Health Management](#page-9-0) shall have the [Global Supervi](#page-8-9)[sion Statuses](#page-8-9) kOK, kDEACTIVATED, kFAILED, kEXPIRED and kSTOPPED, see [ara::phm::GlobalSupervisionStatus](#page-53-7).c*[\(RS\\_PHM\\_00111\)](#page-20-0)* See also figure [7.4.](#page-37-2)

<span id="page-37-2"></span>**Figure 7.4: Global Supervision Status**

<span id="page-37-1"></span>**[SWS\_PHM\_00217]**{DRAFT} **One Global Supervision Status per Global Supervision** dThe [Platform Health Management](#page-9-0) shall have one [Global Supervision](#page-8-9)

38 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[Status](#page-8-9) per [GlobalSupervision](#page-75-0) configured.c*[\(RS\\_PHM\\_00111\)](#page-20-0)*

sion.

Each [GlobalSupervision](#page-75-0) is a set of [Alive Supervision](#page-8-5), [Deadline Su](#page-8-6)[pervision](#page-8-6) and/or [Logical Supervision](#page-9-2) corresponding to a single [Function](#page-8-7) [Group](#page-8-7). There can be one or more [GlobalSupervision](#page-75-0) per [Function Group](#page-8-7). But a [GlobalSupervision](#page-75-0) does not span across multiple [Function Groups](#page-8-7).

<span id="page-38-0"></span>**[SWS\_PHM\_00218]**{DRAFT} **Initialization of Global Supervision Status** dThe [Global Supervision Status](#page-8-9) shall be initialized with kDEACTIVATED.c*[\(RS\\_-](#page-20-0)*

The [Platform Health Management](#page-9-0) provides a feature to postpone the error reaction (the error reaction being not setting a correct watchdog trigger condition) for a

<span id="page-38-1"></span>**[SWS\_PHM\_00220]**{DRAFT} **Switch Global Supervision Status from kDEACTI-VATED to kOK** dIf the [Global Supervision Status](#page-8-9) is kDEACTIVATED, the [Ele](#page-8-8)[mentary Supervision Status](#page-8-8) of at least one Alive, Deadline or Logical Supervision is kOK and no supervision is in [Elementary Supervision Status](#page-8-8) kFAILED or kEXPIRED, then the [Platform Health Management](#page-9-0) shall change the [Global](#page-8-9) [Supervision Status](#page-8-9) to kOK.c*[\(RS\\_PHM\\_00111\)](#page-20-0)* See transition (2) in figure [7.4.](#page-37-2)

<span id="page-38-2"></span>**[SWS\_PHM\_00221]**{DRAFT} **Keep Global Supervision Status kOK** dIf the [Global](#page-8-9) [Supervision Status](#page-8-9) is kOK, the [Elementary Supervision Status](#page-8-8) of at least one Alive, Deadline or Logical Supervision is kOK and no supervision is in [El](#page-8-8)[ementary Supervision Status](#page-8-8) kFAILED or kEXPIRED, then the [Platform](#page-9-0) [Health Management](#page-9-0) shall keep the [Global Supervision Status](#page-8-9) kOK.c*[\(RS\\_-](#page-20-0)*

<span id="page-38-3"></span>**[SWS\_PHM\_00222]**{DRAFT} **Switch Global Supervision Status from kOK to kDE-ACTIVATED** dIf the [Global Supervision Status](#page-8-9) is kOK or kFAILED or kEX-PIRED AND the [Elementary Supervision Status](#page-8-8) of all Alive, Deadline and Logical Supervisions is kDEACTIVATED, then the [Platform Health Management](#page-9-0) shall set the [Global Supervision Status](#page-8-9) to kDEACTIVATED and stop measuring Expired Supervision Time.c*[\(RS\\_PHM\\_00111\)](#page-20-0)* See transitions (6), (14) and (15) in figure

<span id="page-38-4"></span>**[SWS\_PHM\_00223]**{DRAFT} **Switch Global Supervision Status from kOK to kFAILED** dIf the [Global Supervision Status](#page-8-9) is kOK, the [Elementary Super](#page-8-8)[vision Status](#page-8-8) of at least one Alive, Deadline or Logical Supervision is kFAILED and no supervision is in [Elementary Supervision Status](#page-8-8) kEXPIRED, then the [Platform Health Management](#page-9-0) shall change the [Global Supervision Sta-](#page-8-9)

<span id="page-38-5"></span>**[SWS\_PHM\_00224]**{DRAFT} **Switch Global Supervision Status from kOK to kEX-PIRED for SM/EM/OS supervision** dIf the [Global Supervision Status](#page-8-9) is kOK, the [Elementary Supervision Status](#page-8-8) of at least one Alive, Deadline or Logical Supervision is kEXPIRED and in case the [GlobalSupervision](#page-75-0) corresponds to Operating System, Execution Management or State Management the [expiredSuper](#page-84-1)[visionTolerance](#page-84-1) is configured to a value larger than zero, then the [Platform](#page-9-0)

39 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[tus](#page-8-9) to kFAILED.c*[\(RS\\_PHM\\_00111\)](#page-20-0)* See transition (7) in figure [7.4.](#page-37-2)

configurable amount of time, named [expiredSupervisionTolerance](#page-84-1).

*[PHM\\_00111\)](#page-20-0)* See transition (1) in figure [7.4.](#page-37-2)

*[PHM\\_00111\)](#page-20-0)*

[7.4.](#page-37-2)

[Health Management](#page-9-0) shall change the [Global Supervision Status](#page-8-9) to kEX-PIRED and start measuring Expired Supervision Time.c*[\(RS\\_PHM\\_00111,](#page-20-0) [RS\\_PHM\\_-](#page-20-1)*

Note: [expiredSupervisionTolerance](#page-84-1) and hence the Expired Supervision Time are applicable in case of Global Supervision Status corresponding to Operating Sys-

<span id="page-39-0"></span>**[SWS\_PHM\_00225]**{DRAFT} **Switch Global Supervision Status from kOK to kSTOPPED** dIf the [Global Supervision Status](#page-8-9) is kOK, the [Elementary Su](#page-8-8)[pervision Status](#page-8-8) of at least one Alive, Deadline or Logical Supervision is kEXPIRED, the [expiredSupervisionTolerance](#page-84-1) is configured to zero and the [GlobalSupervision](#page-75-0) corresponds to Operating System, Execution Management or State Management, then the [Platform Health Management](#page-9-0) shall change the [Global Supervision Status](#page-8-9) to kSTOPPED.c*[\(RS\\_PHM\\_00111,](#page-20-0) [RS\\_PHM\\_-](#page-20-1)*

<span id="page-39-1"></span>**[SWS\_PHM\_00226]**{DRAFT} **Keep Global Supervision Status kFAILED** dIf the [Global Supervision Status](#page-8-9) is kFAILED, the [Elementary Supervision](#page-8-8) [Status](#page-8-8) of at least one Alive, Deadline or Logical Supervision is kFAILED and no supervision is in [Elementary Supervision Status](#page-8-8) kEXPIRED, then the [Platform](#page-9-0) [Health Management](#page-9-0) shall keep the [Global Supervision Status](#page-8-9) kFAILED.c

<span id="page-39-2"></span>**[SWS\_PHM\_00227]**{DRAFT} **Switch Global Supervision Status from kFAILED to kOK** dIf the [Global Supervision Status](#page-8-9) is kFAILED, the [Elementary Super](#page-8-8)[vision Status](#page-8-8) of at least one Alive, Deadline or Logical Supervision is kOK and no supervision is in [Elementary Supervision Status](#page-8-8) kFAILED or kEXPIRED, then the [Platform Health Management](#page-9-0) shall change the [Global Supervision](#page-8-9)

<span id="page-39-3"></span>**[SWS\_PHM\_00228]**{DRAFT} **Switch Global Supervision Status from kFAILED to kEXPIRED** dIf the [Global Supervision Status](#page-8-9) is kFAILED, the [Elementary](#page-8-8) [Supervision Status](#page-8-8) of at least one Alive, Deadline or Logical Supervision is kEX-PIRED and in case the [GlobalSupervision](#page-75-0) corresponds to Operating System, Execution Management or State Management the [expiredSupervisionTolerance](#page-84-1) is configured to a value larger than zero, then the [Platform Health Management](#page-9-0) shall change the [Global Supervision Status](#page-8-9) to kEXPIRED and start measuring Expired Supervision Time.c*[\(RS\\_PHM\\_00111,](#page-20-0) [RS\\_PHM\\_00112\)](#page-20-1)* See transition (11) in

<span id="page-39-4"></span>**[SWS\_PHM\_00229]**{DRAFT} **Switch Global Supervision Status from kFAILED to kSTOPPED** dIf the [Global Supervision Status](#page-8-9) is kFAILED, the [Elemen](#page-8-8)[tary Supervision Status](#page-8-8) of at least one Alive, Deadline or Logical Supervision is kEXPIRED, the [expiredSupervisionTolerance](#page-84-1) is configured to zero and the [GlobalSupervision](#page-75-0) corresponds to Operating System, Execution Management or State Management, then the [Platform Health Management](#page-9-0) shall change

40 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[Status](#page-8-9) to kOK.c*[\(RS\\_PHM\\_00111\)](#page-20-0)* See transition (10) in figure [7.4.](#page-37-2)

*[00112\)](#page-20-1)* See transition (8) in figure [7.4.](#page-37-2)

*[00112\)](#page-20-1)* See transition (9) in figure [7.4.](#page-37-2)

*[\(RS\\_PHM\\_00111\)](#page-20-0)*

figure [7.4.](#page-37-2)

tem, Execution Management or State Management only.

the [Global Supervision Status](#page-8-9) to kSTOPPED.c*[\(RS\\_PHM\\_00111,](#page-20-0) [RS\\_PHM\\_-](#page-20-1)*

<span id="page-40-0"></span>**[SWS\_PHM\_00230]**{DRAFT} **Keep Global Supervision Status kEXPIRED** dIf the

less than the configured [expiredSupervisionTolerance](#page-84-1) OR

• the [GlobalSupervision](#page-75-0) corresponds to Operating System, Execution Management or State Management and the measured Expired Supervision Time is

• the [GlobalSupervision](#page-75-0) DOES NOT correspond to Operating System, Execution Management or State Management and the [Elementary Supervision](#page-8-8) [Status](#page-8-8) of at least one corresponding Alive, Deadline or Logical Supervision is

then the [Platform Health Management](#page-9-0) shall keep the [Global Supervision](#page-8-9)

<span id="page-40-1"></span>**[SWS\_PHM\_00231]**{DRAFT} **Switch Global Supervision Status from kEXPIRED to kSTOPPED** dIf the [Global Supervision Status](#page-8-9) is kEXPIRED,[GlobalSupervi](#page-75-0)[sion](#page-75-0) corresponds to Operating System, Execution Management or State Management, the [Elementary Supervision Status](#page-8-8) of at least one Alive, Deadline or Logical Supervision is kEXPIRED and the measured Expired Supervision Time is equal to or greater than the configured [expiredSupervisionTolerance](#page-84-1), then the [Plat](#page-9-0)[form Health Management](#page-9-0) shall change the [Global Supervision Status](#page-8-9) to kSTOPPED.c*[\(RS\\_PHM\\_00111,](#page-20-0) [RS\\_PHM\\_00112\)](#page-20-1)* See transition (13) in figure [7.4.](#page-37-2)

Note: Transition (13) in figure 7.4 is only applicable for [GlobalSupervision](#page-75-0) that does correspond to Operating System, Execution Management or State Management.

<span id="page-40-2"></span>**[SWS\_PHM\_00232]**{DRAFT} **Keep Global Supervision Status kSTOPPED** dIf the [Global Supervision Status](#page-8-9) is kSTOPPED, the [Elementary Supervision](#page-8-8) [Status](#page-8-8) of at least one Alive, Deadline or Logical Supervision is kEXPIRED and the [GlobalSupervision](#page-75-0) corresponds to Operating System, Execution Management or State Management, then the [Platform Health Management](#page-9-0) shall keep the

<span id="page-40-3"></span>**[SWS\_PHM\_00233]**{DRAFT} **Switch Global Supervision Status from kEXPIRED to kOK** dIf the [Global Supervision Status](#page-8-9) is kEXPIRED, the [Elementary Su](#page-8-8)[pervision Status](#page-8-8) of at least one Alive, Deadline or Logical Supervision is kOK and no supervision is in [Elementary Supervision Status](#page-8-8) kFAILED or kEXPIRED, then the [Platform Health Management](#page-9-0) shall change the [Global Supervision](#page-8-9)

<span id="page-40-4"></span>**[SWS\_PHM\_00234]**{DRAFT} **Switch Global Supervision Status from kEXPIRED to kFAILED** dIf the [Global Supervision Status](#page-8-9) is kEXPIRED, the [Elemen](#page-8-8)[tary Supervision Status](#page-8-8) of at least one Alive, Deadline or Logical Supervision is kFAILED and no supervision is in [Elementary Supervision Status](#page-8-8) kEXPIRED, then the [Platform Health Management](#page-9-0) shall change the [Global Supervision](#page-8-9)

41 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[Global Supervision Status](#page-8-9) kSTOPPED.c*[\(RS\\_PHM\\_00111\)](#page-20-0)*

[Status](#page-8-9) to kOK.c*[\(RS\\_PHM\\_00111\)](#page-20-0)* See transition (16) in figure [7.4.](#page-37-2)

[Status](#page-8-9) to kFAILED.c*[\(RS\\_PHM\\_00111\)](#page-20-0)* See transition (17) in figure [7.4.](#page-37-2)

*[00112\)](#page-20-1)* See transition (12) in figure [7.4.](#page-37-2)

kEXPIRED,

[Global Supervision Status](#page-8-9) is kEXPIRED,

[Status](#page-8-9) kEXPIRED.c*[\(RS\\_PHM\\_00111,](#page-20-0) [RS\\_PHM\\_00112\)](#page-20-1)*

Note: Transitions (15), (16) and (17) in figure 7.4 is not applicable in case of [Global-](#page-75-0)[Supervision](#page-75-0) corresponding to Operating System, Execution Management or State Management as [Elementary Supervision Status](#page-8-8) of supervisions corresponding to these is not allowed to leave the state kEXPIRED until watchdog action is taken

<span id="page-41-1"></span>**[SWS\_PHM\_00237]**{DRAFT} **Switch Global Supervision Status from kDEACTI-VATED to kFAILED** dIf the [Global Supervision Status](#page-8-9) is kDEACTIVATED, the [Elementary Supervision Status](#page-8-8) of at least one Alive, Deadline or Logical Supervision is kFAILED and no supervision is in [Elementary Supervision Sta](#page-8-8)[tus](#page-8-8) kEXPIRED, then the [Platform Health Management](#page-9-0) shall change the [Global](#page-8-9) [Supervision Status](#page-8-9) to kFAILED.c*[\(RS\\_PHM\\_00111\)](#page-20-0)* See transition (3) in figure

<span id="page-41-2"></span>**[SWS\_PHM\_00238]**{DRAFT} **Switch Global Supervision Status from kDEACTI-VATED to kEXPIRED** dIf the [Global Supervision Status](#page-8-9) is kDEACTIVATED, the [Elementary Supervision Status](#page-8-8) of at least one Alive, Deadline or Logical Supervision is kEXPIRED and in case the [GlobalSupervision](#page-75-0) corresponds to Operating System, Execution Management or State Management the [expiredSuper](#page-84-1)[visionTolerance](#page-84-1) is configured to a value larger than zero, then the [Platform](#page-9-0) [Health Management](#page-9-0) shall change the [Global Supervision Status](#page-8-9) to kEX-PIRED and start measuring Expired Supervision Time.c*[\(RS\\_PHM\\_00111,](#page-20-0) [RS\\_PHM\\_-](#page-20-1)*

<span id="page-41-3"></span>**[SWS\_PHM\_00239]**{DRAFT} **Switch Global Supervision Status from kDEACTI-VATED to kSTOPPED** dIf the [Global Supervision Status](#page-8-9) is kDEACTIVATED, the [Elementary Supervision Status](#page-8-8) of at least one Alive, Deadline or Logical Supervision is kEXPIRED, the [expiredSupervisionTolerance](#page-84-1) is configured to zero and the [GlobalSupervision](#page-75-0) corresponds to Operating System, Execution Management or State Management, then the [Platform Health Management](#page-9-0) shall change the [Global Supervision Status](#page-8-9) to kSTOPPED.c*[\(RS\\_PHM\\_00111,](#page-20-0) [RS\\_PHM\\_-](#page-20-1)*

Note: How to distinguish whether a [GlobalSupervision](#page-75-0) corresponds to Execution

The scope of [Platform Health Management](#page-9-0) is to monitor the safety relevant [Pro](#page-9-3)[cesses](#page-9-3) on the platform and report detect failures to State Management. If a failure in State Management is detected, [Platform Health Management](#page-9-0) can trigger a reac-

42 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

Management/State Management/Operating System is not standardized.

(see [\[SWS\\_PHM\\_00105\]](#page-44-3)).

*[00112\)](#page-20-1)* See transition (4) in figure [7.4.](#page-37-2)

*[00112\)](#page-20-1)* See transition (5) in figure [7.4.](#page-37-2)

<span id="page-41-0"></span>**7.6 Recovery actions**

tion via hardware watchdog.

[7.4.](#page-37-2)

**Figure 7.5: Platform Health Management and the environment**

43 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-43-0"></span>**7.6.1 Notificaton to State Management**

or stop triggering the serviced watchdog.

*[\(RS\\_HM\\_09159,](#page-15-3) [RS\\_HM\\_09249\)](#page-16-0)*

ured for [Platform Health Management](#page-9-0).

*[09255\)](#page-21-0)*

to another state.

The [Platform Health Management](#page-9-0) debounces the failures of [Supervised En](#page-9-1)[titys](#page-9-1), see the [Elementary Supervision Status](#page-8-8) kFAILED in chapter [7.5.](#page-31-0) After the debouncing, a recovery action is necessary. Thus, [Platform Health Manage](#page-9-0)[ment](#page-9-0) notifies State Management. State Management as a coordinator of the platform can decide how a detected failure shall be handled and can trigger corresponding recovery actions. In most cases this might include switching the faulty [Function Group](#page-8-7)

According to ISO 26262, it has to be ensured that a reaction is triggered after a safetyrelevant failure occurred. Therefore, [Platform Health Management](#page-9-0) has to make sure that State Management receives the notification on a detected failure. The [Plat](#page-9-0)[form Health Management](#page-9-0) monitors the return of the [RecoveryHandler](#page-63-5) with a configurable timeout. If State Management will not regularly return from the [Recov](#page-63-5)[eryHandler](#page-63-5) in time, the PHM will do its own countermeasures by wrongly triggering

<span id="page-43-1"></span>**[SWS\_PHM\_00101]**{DRAFT} **Notification to State Management due to Supervision failure** dIf the status of the mapped [GlobalSupervision](#page-75-0) via [RecoveryNoti](#page-81-0)[ficationToPPortPrototypeMapping](#page-81-0) switches to state kEXPIRED, the Platform Health Management shall notify State Management via the method [RecoveryHan](#page-63-5)[dler](#page-63-5). The parameter [executionError](#page-63-6) shall contain the corresponding [Function](#page-8-7) [Group](#page-8-7) and the current [ProcessExecutionError](#page-81-1). The parameter [supervision](#page-63-7) shall contain the [TypeOfSupervision](#page-55-6) which causes the transition to state kEXPIRED.c

Note: A [GlobalSupervision](#page-75-0) corresponds to whole or part of a [Function Group](#page-8-7), i.e. for each [GlobalSupervision](#page-75-0) always the same [Function Group](#page-8-7) is reported. The [ProcessExecutionError](#page-81-1) is defined within the [StartupConfig](#page-82-0), wherefore the

<span id="page-43-2"></span>**[SWS\_PHM\_00102]**{OBSOLETE} **Notification to State Management due to [Health](#page-9-4) [Status](#page-9-4)** dIf the [Health Status](#page-9-4) of a [Health Channel](#page-8-11) switches and a reaction of State Management is required, i.e. [PhmHealthChannelStatus](#page-79-1).[triggersRecov](#page-79-2)[eryNotification](#page-79-2) equals true for the corresponding [PhmHealthChannelStatus](#page-79-1)[.](#page-79-0) [statusId](#page-79-0), the Platform Health Management shall notify State Management via the method [RecoveryHandler](#page-66-5). The parameter [healthStatusId](#page-67-4) shall be passed from the method [ReportHealthStatus](#page-60-5).c*[\(RS\\_HM\\_09159,](#page-15-3) [RS\\_HM\\_09249,](#page-16-0) [RS\\_PHM\\_-](#page-21-0)*

This means that the information about whether a reaction is required has to be config-

<span id="page-43-3"></span>**[SWS\_PHM\_00104]**{DRAFT} **Reaction on timeout for notification to State Management** dIf after sending a notification on a failure to State Management via the method [RecoveryHandler](#page-63-5) no acknowledgment by State Management is received [b](#page-9-0)efore [RecoveryNotification](#page-81-2).[recoveryNotificationTimeout](#page-81-3), [Platform](#page-9-0)

44 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

executionError.executionError depends on the current used [StartupConfig](#page-82-0).

[Health Management](#page-9-0) shall stop calling [WatchdogInterface::AliveNotifica](#page-87-4)[tion](#page-87-4) and call [WatchdogInterface::FireWatchdogReaction](#page-87-5).c*[\(RS\\_HM\\_09159,](#page-15-3)*

<span id="page-44-1"></span>**[SWS\_PHM\_01147]**{DRAFT} **Enable handler** d[Platform Health Management](#page-9-0) shall enable potential invocations of [RecoveryHandler](#page-63-5) when [Offer](#page-64-7) is called.c*[\(RS\\_-](#page-15-3)*

<span id="page-44-2"></span>**[SWS\_PHM\_01148]**{DRAFT} **Disable handler** d[Platform Health Management](#page-9-0) shall disable invocations of [RecoveryHandler](#page-63-5) when [StopOffer](#page-64-8) is called.c*[\(RS\\_-](#page-15-3)*

The [Platform Health Management](#page-9-0) is the only Functional Cluster with an interface to the hardware watchdog. Therefore, the watchdog supervises [Platform Health](#page-9-0) [Management](#page-9-0) and PHM can initiate a reaction of the watchdog by stop triggering or by sending a false trigger. Since this reaction means usually a reset of the machine, it has an impact on all functions and should be used only as a last resort in order to ensure freedom from interference. Failures that require a watchdog reaction are supervision failures in State Management and Execution Management since in these cases a recovery action via State Management as described in section [7.6.1](#page-43-0) is not

[Platform Health Management](#page-9-0) handles the hardware watchdog via the WatchdogInterface. PHM indicates aliveness to WatchdogInterface cyclically. WatchdogInterface will trigger the hardware watchdog correctly as long as PHM indicates aliveness. If PHM does not report aliveness in configured time, WatchdogInterface shall

In case a critical failure is detected, PHM can trigger recovery action through Watch-

<span id="page-44-4"></span>**[SWS\_PHM\_00106]**{DRAFT} **Recovery Action for Failures in Execution or State Management** dAs long as no [Global Supervision Status](#page-8-9) corresponding to State Management or Execution Management has reached state kSTOPPED and Notification to State Management has not failed, [Platform Health Management](#page-9-0) shall call [WatchdogInterface::AliveNotification](#page-87-4) periodically.c*[\(RS\\_HM\\_09249,](#page-16-0)*

<span id="page-44-3"></span>**[SWS\_PHM\_00105]**{DRAFT} **Recovery Action for Failures in Execution Management or State Management** dIf the [Global Supervision Status](#page-8-9) corresponding to State Management or Execution Management switches to kSTOPPED, [Platform](#page-9-0) [Health Management](#page-9-0) shall stop calling [WatchdogInterface::AliveNotifica](#page-87-4)[tion](#page-87-4) and call [WatchdogInterface::FireWatchdogReaction](#page-87-5).c*[\(RS\\_HM\\_09249,](#page-16-0)*

45 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*[RS\\_HM\\_09249,](#page-16-0) [RS\\_HM\\_09226\)](#page-15-4)*

<span id="page-44-0"></span>**7.6.2 Handling of Hardware Watchdog**

*[HM\\_09159\)](#page-15-3)*

*[HM\\_09159\)](#page-15-3)*

possible.

dogInterface.

*[RS\\_HM\\_09226\)](#page-15-4)*

*[RS\\_HM\\_09226\)](#page-15-4)*

initiate watchdog reaction.

Configuration of recovery actions within [Platform Health Management](#page-9-0) has one

1. [recoveryNotificationTimeout](#page-81-3): the maximum acceptable amount of time [Platform Health Management](#page-9-0) waits for an acknowledgment by State Man-

46 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-45-0"></span>**7.6.3 Configuration Parameters**

agement after sending the notification.

parameter:

<span id="page-46-0"></span>**7.7 Multiple processes and multiple instances**

in the chapter "'Supervised Entities and Checkpoints"' in [\[12\]](#page-10-14).

During the application deployment phase, a single [Supervised Entity](#page-9-1) or a single [Health Channel](#page-8-11) may be instanciated several times: this happens for example when the same C++ object class representing a [Supervised Entity](#page-9-1) or a [Health](#page-8-11) [Channel](#page-8-11) is explicitly instanciated inside the code or when the same executable containing the [Supervised Entity](#page-9-1) or the [Health Channel](#page-8-11) is started/run multiple times. In such a case, each instance of the [Supervised Entity](#page-9-1) is individually supervised, each [Alive Supervision](#page-8-5), [Deadline Supervision](#page-8-6) and [Logical](#page-9-2) [Supervision](#page-9-2) generating an instance of [Elementary Supervision Status](#page-8-8).

A specific instance of a [Supervised Entity](#page-9-1) or [Health Channel](#page-8-11) identifies itself at run time via an InstanceSpecifier. The API usage of the ara::core::InstanceSpecifier is specified in SWS\_CORE\_10200 and chapter "'InstanceSpecifier data type"' in [\[8\]](#page-10-10). The modelling relation of the InstanceSpecifier and its usage in PHM is explained in detail

<span id="page-46-1"></span>**Figure 7.6: Example of multiple instance of the same Supervised Entity**

Figure [7.6](#page-46-1) shows an example of a single [Supervised Entity](#page-9-1) (called SE\_A) belonging to a unique SW Component (SWComponent\_X in the example). SWComponent\_X is instanciated explicitly twice in the same process (Process 1) and another time in a different process/application (process 2). In such a case, three instances of the Port

47 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

Prototype representing the [Supervised Entity](#page-9-1) are created.

<span id="page-47-0"></span>**7.8 Functional cluster life-cycle**

*[RS\\_HM\\_09244,](#page-15-5) [RS\\_HM\\_09245,](#page-16-5) [RS\\_HM\\_09246\)](#page-16-6)*

<span id="page-47-3"></span>**7.8.2.1 Handling of watchdog during shutdown**

<span id="page-47-6"></span>**[SWS\_PHM\_01252]**{DRAFT} **Handling of Watchdog after Startup** d[Plat](#page-9-0)[form Health Management](#page-9-0) shall call [WatchdogInterface::AliveNotifica](#page-87-4)[tion](#page-87-4) before reporting kRunning to Execution Management using the method ara::exec::ExecutionClient::ReportExecutionState.c*[\(RS\\_HM\\_09249,](#page-16-0)*

The intention is to take over the control of the HW watchdog as early as possible.

It is the integrators responsibility to make correct use of the shutdown mechanism. Details for ensuring safe execution are given in [\[14\]](#page-10-16). Details on the sequence of machine

<span id="page-47-4"></span>**[SWS\_PHM\_01253]**{DRAFT} **Termination of Supervisions at SIGTERM** d[Platform](#page-9-0) [Health Management](#page-9-0) shall stop all configured supervisions (eg: delete all supervision objects) after receiving SIGTERM.c*[\(RS\\_HM\\_09222,](#page-15-6) [RS\\_HM\\_09125,](#page-15-2) [RS\\_HM\\_-](#page-15-7)*

<span id="page-47-5"></span>**[SWS\_PHM\_01254]**{DRAFT} **Global Supervision Status at SIGTERM** d[Platform](#page-9-0) [Health Management](#page-9-0) shall change all [Global Supervision Statuses](#page-8-9) to DE-ACTIVATED after receiving SIGTERM.c*[\(RS\\_HM\\_09222,](#page-15-6) [RS\\_HM\\_09125,](#page-15-2) [RS\\_HM\\_-](#page-15-7)*

Handling of watchdog during and after Shutdown of Platform Health Management will

Note: Platform Health Management will no more be able to handle the servicing of the

48 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

More information on the machine startup sequence can be found in [\[13\]](#page-10-15).

<span id="page-47-1"></span>**7.8.1 Startup**

<span id="page-47-2"></span>**7.8.2 Shutdown**

*[09235\)](#page-15-7)*

*[09235\)](#page-15-7)*

not be specified.

watchdog once it is shutdown.

shutdown can be found in [\[13\]](#page-10-15).

<span id="page-48-0"></span>**8 API specification**

This section describes the header files of the ara::phm API.

For each [Supervised Entity](#page-9-1), a separate namespace is generated.

define the namespace unique, e.g. by using the company domain name.

The generated header files provide the generated types for [Supervised Entitys](#page-9-1)

Namespaces are used to separate the definition of services from each other to prevent name conflicts and they allow to use reasonably short names. It is recommended to

<span id="page-48-3"></span>**[SWS\_PHM\_01005] Namespace of generated header files for a [Supervised En](#page-9-1)[tity](#page-9-1)** dBased on the [symbol](#page-77-2) attributes of the ordered [SymbolProps](#page-85-0) aggregated by [PhmSupervisedEntityInterface](#page-79-3), the C++ namespace of a [Supervised En-](#page-9-1)

<sup>6</sup> namespace <PhmSupervisedEntityInterface.namespace[0].symbol> { <sup>7</sup> namespace <PhmSupervisedEntityInterface.namespace[1].symbol> {

<sup>9</sup> namespace <PhmSupervisedEntityInterface.namespace[n].symbol> {

<sup>15</sup> } // namespace <PhmSupervisedEntityInterface.namespace[n].symbol>

<sup>17</sup> } // namespace <PhmSupervisedEntityInterface.namespace[1].symbol> <sup>18</sup> } // namespace <PhmSupervisedEntityInterface.namespace[0].symbol>

with all namespace names converted to lower-case letters. These namespaces are taken from [namespace](#page-80-2) attribute configured under [PhmSupervisedEntityInter](#page-79-3)[face](#page-79-3). Also, see "Namespace" under "Service Interface" chapter in [\[12\]](#page-10-14).c*[\(RS\\_PHM\\_-](#page-17-0)*

49 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<sup>11</sup> namespace <PhmSupervisedEntityInterface.shortName> {

<sup>13</sup> } // namespace <PhmSupervisedEntityInterface.shortName>

<span id="page-48-1"></span>**8.1 API Header files**

and [Health Channels](#page-8-11).

[tity](#page-9-1) shall be:

3

5

10

14

19

21

*[00002\)](#page-17-0)*

<sup>12</sup> ...

<sup>1</sup> namespace ara { <sup>2</sup> namespace phm {

<sup>8</sup> namespace <...> {

<sup>16</sup> } // namespace <...>

<sup>22</sup> } // namespace phm <sup>23</sup> } // namespace ara

<sup>4</sup> namespace supervised\_entities {

<sup>20</sup> } // namespace supervised\_entities

<span id="page-48-2"></span>**8.1.1 [Supervised Entity](#page-9-1)**

So an example namespace could be e.g.

[\[SWS\\_PHM\\_01005\]](#page-48-3).c*[\(RS\\_PHM\\_00001\)](#page-17-1)*

[shortName](#page-82-1)c*[\(RS\\_PHM\\_00001\)](#page-17-1)*

with several files in the same folder.

<span id="page-49-0"></span>**8.1.2 [Health Channel](#page-8-11)**

[Supervised Entitys](#page-9-1).

<sup>1</sup> namespace ara { <sup>2</sup> namespace phm {

<sup>7</sup> namespace <...> {

<sup>3</sup> namespace health\_channels {

[Channel](#page-8-11) shall be:

4

9

13

<sup>11</sup> ...

[Entity](#page-9-1).

where:

platform vendor,

ara::phm::supervised\_entities::oem:body::headlights::low\_beam

with low\_beam being the name of the [Supervised Entity](#page-9-1) and body, headlights and low\_beam are namespaces used to organize and uniquely identify the [Supervised](#page-9-1)

<span id="page-49-2"></span>**[SWS\_PHM\_01020] Folder structure for [Supervised Entity](#page-9-1) files** dThe generated header files defined by [\[SWS\\_PHM\\_01002\]](#page-49-1) shall be located within the folder:

<folder>/ara/phm/supervised\_entities/<namespace[0]>/.../<namespace[n]>/

<folder> is the start folder for the ara::phm header files specific for a project or

<namespace[0]> ... <namespace[n]> are the namespace names as defined in

<span id="page-49-1"></span>**[SWS\_PHM\_01002] Generated header files for [Supervised Entitys](#page-9-1)** dThe [Platform Health Management](#page-9-0) shall provide one [Supervised Entity](#page-9-1) *header file* for each [PhmSupervisedEntityInterface](#page-79-3) defined in the input by using the file name <name>.h, where <name> is the [PhmSupervisedEntityInterface](#page-79-3)[.](#page-82-1)

So effectively, for each [Supervised Entity](#page-9-1), there is a separate generated file. There can be several [Supervised Entitys](#page-9-1) in the same namespace, which results

The generation of files/namespaces for [Health Channels](#page-8-11) is similar to the one of

<span id="page-49-3"></span>**[SWS\_PHM\_01113]**{OBSOLETE} **Namespace of generated header files for a [Health Channel](#page-8-11)** dBased on the [symbol](#page-77-2) attributes of the ordered [SymbolProps](#page-85-0) aggregated by [PhmHealthChannelInterface](#page-78-1), the C++ namespace of the [Health](#page-8-11)

<sup>5</sup> namespace <PhmHealthChannelInterface.namespace[0].symbol> { <sup>6</sup> namespace <PhmHealthChannelInterface.namespace[1].symbol> {

<sup>8</sup> namespace <PhmHealthChannelInterface.namespace[n].symbol> {

50 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<sup>10</sup> namespace <PhmHealthChannelInterface.shortName> {

<sup>12</sup> } // namespace <PhmHealthChannelInterface.shortName>

<sup>14</sup> } // namespace <PhmHealthChannelInterface.namespace[n].symbol>

<sup>16</sup> } // namespace <PhmHealthChannelInterface.namespace[1].symbol> <sup>17</sup> } // namespace <PhmHealthChannelInterface.namespace[0].symbol>

with all namespace names converted to lower-case letters. These namespaces are taken from [namespace](#page-80-2) attribute configured under [PhmHealthChannelInterface](#page-78-1). Also, see "Namespace" under "Service Interface" chapter in [\[12\]](#page-10-14).c*[\(RS\\_PHM\\_00002\)](#page-17-0)*

with pressure being the name of the [Health Channel](#page-8-11) and oem, drivetrain and wheels are namespaces used to organize and uniquely identify the [Health Channel](#page-8-11).

<span id="page-50-1"></span>**[SWS\_PHM\_01114]**{OBSOLETE} **Folder structure for [Health Channel](#page-8-11) files** dThe generated header files defined by [\[SWS\\_PHM\\_01002\]](#page-49-1) shall be located within the

<folder>/ara/phm/health\_channels/<namespace[0]>/.../<namespace[n]>/

<folder> is the start folder for the ara::phm header files specific for a project or

<namespace[0]> ... <namespace[n]> are the namespace names as defined in

<span id="page-50-2"></span>**[SWS\_PHM\_01115]**{OBSOLETE} **Generated header files for [Health Channels](#page-8-11)** dThe [Platform Health Management](#page-9-0) shall provide one [Health Channel](#page-8-11) *header file* for each [HealthChannel](#page-76-2) defined in the input by using the file name <name>.h,

So effectively, for each [Health Channel](#page-8-11), there is a separate generated file. There can be several [Health Channels](#page-8-11) in the same namespace, which results with several

This chapter describes the standardized types provided by the ara::phm API. The

51 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

where <name> is the [HealthChannel](#page-76-2).[shortName](#page-82-1)c*[\(RS\\_PHM\\_00001\)](#page-17-1)*

ara::phm API is based on the ara::core types defined in [\[8\]](#page-10-10).

ara::phm::health\_channels::oem::drivetrain::wheels:pressure

<sup>15</sup> } // namespace <...>

<sup>21</sup> } // namespace phm <sup>22</sup> } // namespace ara

<sup>19</sup> } // namespace health\_channels

So an example namespace could be e.g.

[\[SWS\\_PHM\\_01113\]](#page-49-3).c*[\(RS\\_PHM\\_00001\)](#page-17-1)*

<span id="page-50-0"></span>**8.2 API Common Data Types**

18

20

folder:

where:

platform vendor,

files in the same folder.

This chapter describes the types used by [Platform Health Management](#page-9-0) which

An Enumeration is not a plain primitive data type, but a structural description defined with a set of custom identifiers known as *enumerators* representing the possible values. In C++, an enumeration is a first-class object and can take any of these enumerators

For each [Supervised Entity](#page-9-1), an enumeration is generated containing the corre-

<span id="page-51-2"></span>**[SWS\_PHM\_00424] Enumeration for [Supervised Entity](#page-9-1)** dFor each [PhmSuper](#page-79-3)[visedEntityInterface](#page-79-3), there shall exist the corresponding type declaration as:

where <enumerator-list> are the enumerators as defined by [\[SWS\\_PHM\\_00425\]](#page-51-3).c*[\(RS\\_PHM\\_00003,](#page-18-1) [RS\\_PHM\\_00101,](#page-18-0) [RS\\_HM\\_09254,](#page-16-1) [RS\\_-](#page-21-2)*

<span id="page-51-3"></span>**[SWS\_PHM\_00425] Definition of enumerators of [Supervised Entitys](#page-9-1)** dFor each [PhmCheckpoint](#page-78-3) contained in the [PhmSupervisedEntityInterface](#page-79-3), there shall exist the corresponding enumeration nested in the declaration defined by

<span id="page-51-0"></span>**8.2.1 Generated Types**

sponding [Checkpoints](#page-8-4).

<enumerator-list>

[\[SWS\\_PHM\\_00424\]](#page-51-2) as:

**<suffix>** shall be "U".

For example, this can generate:

enum class Checkpoints : std::uint32\_t

InitializingFinished = 2U

Initializing = 0U, StartupTest = 1U,

as a value.

};

*[PHM\\_09241\)](#page-21-2)*

where:

{

};

are generated dependent on the input configuration.

<span id="page-51-1"></span>**8.2.1.1 Enumeration for [Checkpoint](#page-8-4)**

enum class Checkpoints : std::uint32\_t {

<enumeratorLiteral> = <initializer><suffix>,

**<enumeratorLiteral>** is [PhmCheckpoint](#page-78-3).[shortName](#page-82-1)

**<initializer>** is the [PhmCheckpoint](#page-78-3).[checkpointId](#page-78-4)

c*[\(RS\\_PHM\\_00003,](#page-18-1) [RS\\_PHM\\_00101,](#page-18-0) [RS\\_HM\\_09254,](#page-16-1) [RS\\_PHM\\_09241\)](#page-21-2)*

52 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-52-1"></span>**[SWS\_PHM\_00426] Namespace for [Checkpoints](#page-8-4)** dThe enumeration containing [Checkpoints](#page-8-4) specified in [\[SWS\\_PHM\\_00424\]](#page-51-2) shall be generated in the namespace of the corresponding [PhmSupervisedEntityInterface](#page-79-3) described in [\[SWS\\_PHM\\_01005\]](#page-48-3).c*[\(RS\\_PHM\\_00003,](#page-18-1) [RS\\_PHM\\_00101,](#page-18-0) [RS\\_HM\\_09254,](#page-16-1) [RS\\_-](#page-21-2)*

The generation for [Health Channels](#page-8-11) is similar to the one of [Supervised Enti-](#page-9-1)

For each [Health Channel](#page-8-11), an enumeration is generated containing the correspond-

<span id="page-52-2"></span>**[SWS\_PHM\_01118]**{OBSOLETE} **Enumeration for [Health Channel](#page-8-11)** dFor each [PhmHealthChannelInterface](#page-78-1), there shall exist the corresponding type declaration

where <enumerator-list> are the enumerators as defined by [\[SWS\\_PHM\\_01119\]](#page-52-3)c

<span id="page-52-3"></span>**[SWS\_PHM\_01119]**{OBSOLETE} **Definition of enumerators of [Health Channels](#page-8-11)** dFor each [PhmHealthChannelStatus](#page-79-1) contained in the [PhmHealthChannelIn](#page-78-1)[terface](#page-78-1), there shall exist the corresponding enumeration nested in the declaration

53 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*[PHM\\_09241\)](#page-21-2)*

ing [Health Statuses](#page-9-4).

[tys](#page-9-1).

as:

};

where:

{

};

<span id="page-52-0"></span>**8.2.1.2 Enumeration for [Health Status](#page-9-4)**

enum class HealthStatuses : uint32\_t {

*[\(RS\\_PHM\\_00003,](#page-18-1) [RS\\_PHM\\_00102,](#page-19-0) [RS\\_PHM\\_09257\)](#page-21-1)*

<enumeratorLiteral> = <initializer><suffix>,

c*[\(RS\\_PHM\\_00003,](#page-18-1) [RS\\_PHM\\_00102,](#page-19-0) [RS\\_PHM\\_09257\)](#page-21-1)*

**<enumeratorLiteral>** is [PhmHealthChannelStatus](#page-79-1).[shortName](#page-82-1)

**<initializer>** is the [PhmHealthChannelStatus](#page-79-1).[statusId](#page-79-0)

<enumerator-list>

defined by [\[SWS\\_PHM\\_01118\]](#page-52-2) as:

**<suffix>** shall be "U".

For example, this can generate:

Low = 0U, High = 1U, Ok = 2U,

VeryLow = 3U, VeryHigh = 4U

enum class HealthStatuses : uint32\_t

<span id="page-53-5"></span>**[SWS\_PHM\_01129]**{OBSOLETE} **Enumeration for [Health Channel](#page-8-11)** dThe enumeration containing [Health Statuses](#page-9-4) specified in [\[SWS\\_PHM\\_01118\]](#page-52-2) shall be generated in the namespace of the corresponding [PhmHealthChannelInterface](#page-78-1) described in [\[SWS\\_PHM\\_01113\]](#page-49-3)c*[\(RS\\_PHM\\_00003,](#page-18-1) [RS\\_PHM\\_00102,](#page-19-0) [RS\\_PHM\\_-](#page-21-1)*

*Syntax:* enum class ElementarySupervisionStatus : std::uint32\_t {...};

*Description:* Enumeration of elementary supervision status. Scoped Enumeration of uint32\_t.

*Syntax:* enum class GlobalSupervisionStatus : std::uint32\_t {...};

*Values:* kOK= 0 At least one Elementary Supervision corresponding

<span id="page-53-7"></span>5

54 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

to the Global Supervision is in status kOK and none

in status kFailed or kExpired.

<span id="page-53-6"></span>kOK= 0 Supervision is active and no failure is present. kFailed= 1 A failure was detected but still within tolerance/ debouncing.

kExpired= 2 A failure was detected and qualified.

kDeactivated= 4 Supervision is not active.

*[09257\)](#page-21-1)*

*Values:*

c*[\(RS\\_HM\\_09237\)](#page-15-1)*

<span id="page-53-0"></span>**8.2.2 Non-generated types**

<span id="page-53-4"></span>**[SWS\_PHM\_01358]**{DRAFT} d

*Kind:* enumeration

*Underlying type:* std::uint32\_t

This section defines the types that are non-generated.

<span id="page-53-1"></span>**8.2.2.1 ElementarySupervisionStatus**

*Symbol:* ElementarySupervisionStatus

*Header file:* #include "ara/phm/supervised\_entity.h"

*Scope:* namespace ara::phm

<span id="page-53-2"></span>**8.2.2.2 GlobalSupervisionStatus**

*Symbol:* GlobalSupervisionStatus *Scope:* namespace ara::phm

<span id="page-53-3"></span>**[SWS\_PHM\_01137]**{DRAFT} d

*Kind:* enumeration

*Underlying type:* std::uint32\_t

to the Global Supervision is in status kFailed but

to the Global Supervision is in status kExpired but the time elapsed since reaching kExpired has not

to the Global Supervision is in status kExpired and the time elapsed since reaching kExpired has

Global Supervision are in status kDeactivated.

4

*Header file:* #include "ara/phm/supervised\_entity.h"

c*[\(RS\\_HM\\_09237\)](#page-15-1)*

<span id="page-54-5"></span><span id="page-54-0"></span>**8.2.2.3 SupervisedEntity**

<span id="page-54-3"></span>**[SWS\_PHM\_01132]** d

*[00002\)](#page-17-0)*

*Kind:* class

<span id="page-54-1"></span>**8.2.2.4 HealthChannel**

*Kind:* class

*Symbol:* SupervisedEntity *Scope:* namespace ara::phm

*Syntax:* template <typename EnumT>

*Header file:* #include "ara/phm/supervised\_entity.h"

*Description:* SupervisedEntity Class.

<span id="page-54-4"></span>**[SWS\_PHM\_01122]**{OBSOLETE} d

*Description:* HealthChannel Class.

*Syntax:* template <typename EnumT>

*Header file:* #include "ara/phm/health\_channel.h"

*Symbol:* HealthChannel *Scope:* namespace ara::phm

*Description:* Enumeration of global supervision status. Scoped Enumeration of uint32\_t.

class ara::phm::SupervisedEntity {...}; *Template param:* typename EnumT An enum type that contains a list of checkpoint

<span id="page-54-7"></span>class ara::phm::HealthChannel {...};

*Template param:* typename EnumT An enum type that contains health status Identifier

55 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

c*[\(RS\\_PHM\\_00003,](#page-18-1) [RS\\_PHM\\_00101,](#page-18-0) [RS\\_HM\\_09254,](#page-16-1) [RS\\_PHM\\_00001,](#page-17-1) [RS\\_PHM\\_-](#page-17-0)*

kFailed= 1 At least one Elementary Supervision corresponding

kExpired= 2 At least one Elementary Supervision corresponding

<span id="page-54-2"></span>kStopped= 3 At least one Elementary Supervision corresponding

kDeactivated= 4 All Elementary Supervisions corresponding to the

<span id="page-54-6"></span>identifier

none in status kExpired.

exceeded the tolerance.

exceeded the tolerance.

c*[\(RS\\_PHM\\_00003,](#page-18-1) [RS\\_PHM\\_00102,](#page-19-0) [RS\\_PHM\\_09257,](#page-21-1) [RS\\_PHM\\_00001,](#page-17-1) [RS\\_PHM\\_-](#page-17-0)*

class ara::phm::HealthChannelAction {...}; *Template param:* typename EnumT An enum type that contains checkpoint identifier

*Syntax:* enum class TypeOfSupervision : std::uint32\_t {...};

<span id="page-55-6"></span>AliveSupervision= 0 Supervision is of type AliveSupervision. DeadlineSupervision= 1 Supervision is of type DeadlineSupervision.

LogicalSupervision= 2 Supervision is of type LogicalSupervision.

5

56 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*[00002\)](#page-17-0)*

<span id="page-55-0"></span>**8.2.2.5 RecoveryAction**

*Kind:* class

c*[\(RS\\_PHM\\_00003\)](#page-18-1)*

<span id="page-55-5"></span>**[SWS\_PHM\_01140]**{DRAFT} d

<span id="page-55-7"></span>*Symbol:* RecoveryAction *Scope:* namespace ara::phm

<span id="page-55-1"></span>**8.2.2.6 HealthChannelAction**

*Kind:* class

c*[\(RS\\_PHM\\_00003\)](#page-18-1)*

*Values:*

<span id="page-55-2"></span>**8.2.2.7 TypeOfSupervision**

<span id="page-55-3"></span>**[SWS\_PHM\_01138]**{DRAFT} d

*Kind:* enumeration *Symbol:* TypeOfSupervision *Scope:* namespace ara::phm

*Underlying type:* std::uint32\_t

<span id="page-55-4"></span>**[SWS\_PHM\_01139]**{OBSOLETE} d

<span id="page-55-8"></span>*Symbol:* HealthChannelAction *Scope:* namespace ara::phm

*Syntax:* template <typename EnumT>

*Header file:* #include "ara/phm/health\_channel\_action.h" *Description:* HealthChannelAction abstract class.

*Syntax:* class ara::phm::RecoveryAction {...};

*Header file:* #include "ara/phm/recovery\_action.h" *Description:* RecoveryAction abstract class.

4

The ara::phm API does not explicitly make use of C++ exceptions. The AUTOSAR implementer is free to provide an exception-free implementation or an implementation that uses Unchecked Exceptions. The implementer is however not allowed to define

ara::phm API builds upon a clean separation of exception types into Unchecked Ex-

The former ones (i.e., Unchecked Exceptions) can basically occur in *any* ara::phm API call, are not formally modeled in the Manifest, and are fully implementation specific.

The latter ones (i.e., Checked Exceptions) are not used by Health Management API.

The usage of E2E communication protection for Health Management is not standard-

[SupervisedEntity](#page-54-5) API can be used to report [Checkpoint](#page-8-4)s or to query the status

57 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Description:* Enumeration of type of supervision. Scoped Enumeration of uint32\_t.

<span id="page-56-0"></span>**8.2.2.8 Daisy Chaining Related Types (Non-generated)**

[Daisy chaining](#page-8-10) is not supported in this AUTOSAR release.

*Header file:* #include "ara/phm/recovery\_action.h"

<span id="page-56-1"></span>**8.2.2.9 Error and Exception Types**

ceptions and Checked Exceptions.

<span id="page-56-2"></span>**8.2.2.10 E2E Related Data Types**

<span id="page-56-3"></span>**8.3 API Reference**

<span id="page-56-4"></span>**8.3.1 SupervisedEntity API**

of a [SupervisedEntity](#page-54-5).

c*[\(RS\\_PHM\\_00003\)](#page-18-1)*

Checked Exceptions.

ized.

<span id="page-57-0"></span>**8.3.1.1 SupervisedEntity::SupervisedEntity**

*Scope:* [class ara::phm::SupervisedEntity](#page-54-6)

*Header file:* #include "ara/phm/supervised\_entity.h" *Description:* Creation of a SupervisedEntity.

*Symbol:* SupervisedEntity(const SupervisedEntity &se)

*Scope:* [class ara::phm::SupervisedEntity](#page-54-6)

*Header file:* #include "ara/phm/supervised\_entity.h"

*Symbol:* SupervisedEntity(SupervisedEntity &&se)

*Header file:* #include "ara/phm/supervised\_entity.h" *Description:* Move constructor for SupervisedEntity.

<span id="page-57-5"></span><span id="page-57-1"></span>**8.3.1.2 SupervisedEntity::ReportCheckpoint**

*Scope:* [class ara::phm::SupervisedEntity](#page-54-6)

*Symbol:* SupervisedEntity(const ara::core::InstanceSpecifier &instance)

*Syntax:* explicit ara::phm::SupervisedEntity< EnumT >::SupervisedEntity (const ara::core::InstanceSpecifier &instance); *Parameters (in):* instance instance specifier of the supervised entity.

c*[\(RS\\_PHM\\_00101,](#page-18-0) [RS\\_HM\\_09254,](#page-16-1) [RS\\_PHM\\_09240,](#page-20-2) [RS\\_PHM\\_00001,](#page-17-1) [RS\\_PHM\\_-](#page-17-0)*

Note that additionally process Identification information is necessary. This has to be

c*[\(RS\\_PHM\\_00101,](#page-18-0) [RS\\_HM\\_09254,](#page-16-1) [RS\\_PHM\\_09240,](#page-20-2) [RS\\_PHM\\_00001,](#page-17-1) [RS\\_PHM\\_-](#page-17-0)*

*Syntax:* ara::phm::SupervisedEntity< EnumT >::SupervisedEntity (Supervised

c*[\(RS\\_PHM\\_00101,](#page-18-0) [RS\\_HM\\_09254,](#page-16-1) [RS\\_PHM\\_09240,](#page-20-2) [RS\\_PHM\\_00001,](#page-17-1) [RS\\_PHM\\_-](#page-17-0)*

58 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Parameters (in):* se The SupervisedEntity object to be moved.

*Syntax:* ara::phm::SupervisedEntity< EnumT >::SupervisedEntity (const

SupervisedEntity &se)=delete;

*Description:* The copy constructor for SupervisedEntity shall not be used.

Entity &&se) noexcept;

<span id="page-57-2"></span>**[SWS\_PHM\_01123]** d

*[00002\)](#page-17-0)*

*[00002\)](#page-17-0)*

*[00002\)](#page-17-0)*

*Kind:* function

obtained by the constructor.

*Kind:* function

<span id="page-57-3"></span>**[SWS\_PHM\_01212]** d

<span id="page-57-4"></span>**[SWS\_PHM\_01214]** d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-58-2"></span>**[SWS\_PHM\_01127]** d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

<span id="page-58-3"></span>**[SWS\_PHM\_01211]** d

<span id="page-58-4"></span>**[SWS\_PHM\_01213]** d

*Kind:* function

*[00002\)](#page-17-0)*

*[00002\)](#page-17-0)*

*Kind:* function

*Exception Safety:* noexcept

*Symbol:* ~SupervisedEntity()

*Scope:* [class ara::phm::SupervisedEntity](#page-54-6)

<span id="page-58-1"></span>**8.3.1.4 SupervisedEntity::Operator=**

*Header file:* #include "ara/phm/supervised\_entity.h" *Description:* Destructor of a SupervisedEntity.

*Symbol:* operator=(const SupervisedEntity &se) *Scope:* [class ara::phm::SupervisedEntity](#page-54-6)

*Header file:* #include "ara/phm/supervised\_entity.h"

*Symbol:* ReportCheckpoint(EnumT checkpointId) *Scope:* [class ara::phm::SupervisedEntity](#page-54-6)

*Header file:* #include "ara/phm/supervised\_entity.h" *Description:* Reports an occurrence of a Checkpoint.

<span id="page-58-0"></span>**8.3.1.3 SupervisedEntity::~SupervisedEntity**

checkpointId) noexcept; *Parameters (in):* checkpointId checkpoint identifier.

*Syntax:* void ara::phm::SupervisedEntity< EnumT >::ReportCheckpoint (EnumT

*Syntax:* ara::phm::SupervisedEntity< EnumT >::~SupervisedEntity () noexcept;

c*[\(RS\\_PHM\\_00101,](#page-18-0) [RS\\_HM\\_09254,](#page-16-1) [RS\\_PHM\\_09240,](#page-20-2) [RS\\_PHM\\_00001,](#page-17-1) [RS\\_PHM\\_-](#page-17-0)*

*Syntax:* [SupervisedEntity&](#page-54-6) ara::phm::SupervisedEntity< EnumT >::operator= (const [SupervisedEntity](#page-54-6) &se)=delete;

c*[\(RS\\_PHM\\_00101,](#page-18-0) [RS\\_HM\\_09254,](#page-16-1) [RS\\_PHM\\_09240,](#page-20-2) [RS\\_PHM\\_00001,](#page-17-1) [RS\\_PHM\\_-](#page-17-0)*

59 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Description:* The copy assignment operator for SupervisedEntity shall not be used.

c*[\(RS\\_PHM\\_00101,](#page-18-0) [RS\\_HM\\_09254,](#page-16-1) [RS\\_PHM\\_00001,](#page-17-1) [RS\\_PHM\\_00002\)](#page-17-0)*

<span id="page-59-2"></span>**[SWS\_PHM\_01215]** d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-59-0"></span>**8.3.2 HealthChannel API**

*Kind:* function

obtained by the constructor.

*Kind:* function

<span id="page-59-4"></span>**[SWS\_PHM\_01222]**{OBSOLETE} d

*Scope:* [class ara::phm::HealthChannel](#page-54-7)

*Header file:* #include "ara/phm/health\_channel.h"

*[00002\)](#page-17-0)*

*Symbol:* operator=(SupervisedEntity &&se) *Scope:* [class ara::phm::SupervisedEntity](#page-54-6)

*Header file:* #include "ara/phm/supervised\_entity.h"

<span id="page-59-1"></span>**8.3.2.1 HealthChannel::HealthChannel**

*Scope:* [class ara::phm::HealthChannel](#page-54-7)

*Header file:* #include "ara/phm/health\_channel.h" *Description:* Creation of a HealthChannel.

*Symbol:* HealthChannel(const HealthChannel &channel)

&channel)=delete;

*Description:* The copy constructor for HealthChannel shall not be used.

<span id="page-59-3"></span>**[SWS\_PHM\_00457]**{OBSOLETE} d

*Description:* Move assignment operator for SupervisedEntity.

*Symbol:* HealthChannel(const ara::core::InstanceSpecifier &instance)

*Syntax:* explicit ara::phm::HealthChannel< EnumT >::HealthChannel (const ara::core::InstanceSpecifier &instance); *Parameters (in):* instance instance specifier of the health channel

c*[\(RS\\_PHM\\_00102,](#page-19-0) [RS\\_PHM\\_09257,](#page-21-1) [RS\\_PHM\\_00001,](#page-17-1) [RS\\_PHM\\_00002\)](#page-17-0)*

c*[\(RS\\_PHM\\_00102,](#page-19-0) [RS\\_PHM\\_09257,](#page-21-1) [RS\\_PHM\\_00001,](#page-17-1) [RS\\_PHM\\_00002\)](#page-17-0)*

Note that additionally process Identification information is necessary. This has to be

*Syntax:* ara::phm::HealthChannel< EnumT >::HealthChannel (const HealthChannel

60 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Syntax:* [SupervisedEntity&](#page-54-6) ara::phm::SupervisedEntity< EnumT >::operator= [\(](#page-54-6)

c*[\(RS\\_PHM\\_00101,](#page-18-0) [RS\\_HM\\_09254,](#page-16-1) [RS\\_PHM\\_09240,](#page-20-2) [RS\\_PHM\\_00001,](#page-17-1) [RS\\_PHM\\_-](#page-17-0)*

*Parameters (in):* se The SupervisedEntity object to be moved. *Return value:* SupervisedEntity & The moved SupervisedEntity object.

[SupervisedEntity](#page-54-6) &&se) noexcept;

mapping is implementation specific.

<span id="page-60-4"></span>**[SWS\_PHM\_01224]**{OBSOLETE} d

*Symbol:* HealthChannel(HealthChannel &&channel)

&&channel) noexcept;

*Syntax:* ara::phm::HealthChannel< EnumT >::HealthChannel (HealthChannel

*Parameters (in):* channel The HealthChannel object to be moved.

c*[\(RS\\_PHM\\_00102,](#page-19-0) [RS\\_PHM\\_09257,](#page-21-1) [RS\\_PHM\\_00001,](#page-17-1) [RS\\_PHM\\_00002\)](#page-17-0)*

*Syntax:* void ara::phm::HealthChannel< EnumT >::ReportHealthStatus (EnumT

c*[\(RS\\_PHM\\_00102,](#page-19-0) [RS\\_PHM\\_09257,](#page-21-1) [RS\\_PHM\\_00001,](#page-17-1) [RS\\_PHM\\_00002\)](#page-17-0)*

*Syntax:* ara::phm::HealthChannel< EnumT >::~HealthChannel () noexcept;

c*[\(RS\\_PHM\\_00102,](#page-19-0) [RS\\_PHM\\_09257,](#page-21-1) [RS\\_PHM\\_00001,](#page-17-1) [RS\\_PHM\\_00002\)](#page-17-0)*

61 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Parameters (in):* healthStatusId The identifier representing the Health Status. The

*Scope:* [class ara::phm::HealthChannel](#page-54-7)

*Header file:* #include "ara/phm/health\_channel.h" *Description:* Move constructor for HealthChannel.

<span id="page-60-5"></span><span id="page-60-0"></span>**8.3.2.2 HealthChannel::ReportHealthStatus**

*Symbol:* ReportHealthStatus(EnumT healthStatusId)

<span id="page-60-6"></span>healthStatusId) noexcept;

*Scope:* [class ara::phm::HealthChannel](#page-54-7)

*Header file:* #include "ara/phm/health\_channel.h"

<span id="page-60-1"></span>**8.3.2.3 HealthChannel::~HealthChannel**

*Scope:* [class ara::phm::HealthChannel](#page-54-7)

*Header file:* #include "ara/phm/health\_channel.h" *Description:* Destructor of a HealthChannel.

<span id="page-60-3"></span>**[SWS\_PHM\_01221]**{OBSOLETE} d

*Symbol:* ~HealthChannel()

*Kind:* function

*Exception Safety:* noexcept

*Description:* Reports a Health Status.

<span id="page-60-2"></span>**[SWS\_PHM\_01128]**{OBSOLETE} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

<span id="page-61-0"></span>**8.3.2.4 HealthChannel::Operator=**

<span id="page-61-3"></span>**[SWS\_PHM\_01223]**{OBSOLETE} d

<span id="page-61-4"></span>**[SWS\_PHM\_01225]**{OBSOLETE} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-61-1"></span>**8.3.3 RecoveryAction API**

<span id="page-61-5"></span>**[SWS\_PHM\_01141]**{DRAFT} d

*Kind:* function

c*[\(RS\\_PHM\\_00003\)](#page-18-1)*

obtained by the constructor.

*Symbol:* operator=(const HealthChannel &channel)

*Syntax:* [HealthChannel&](#page-54-7) ara::phm::HealthChannel< EnumT >::operator= (const

*Syntax:* [HealthChannel&](#page-54-7) ara::phm::HealthChannel< EnumT >::operator= [\(Health](#page-54-7)

*Parameters (in):* channel The HealthChannel object to be moved. *Return value:* HealthChannel & The moved HealthChannel object.

c*[\(RS\\_PHM\\_00102,](#page-19-0) [RS\\_PHM\\_09257,](#page-21-1) [RS\\_PHM\\_00001,](#page-17-1) [RS\\_PHM\\_00002\)](#page-17-0)*

*Symbol:* RecoveryAction(const ara::core::InstanceSpecifier &instance)

*Syntax:* explicit ara::phm::RecoveryAction::RecoveryAction (const ara::core::InstanceSpecifier &instance); *Parameters (in):* instance instance specifier to the PPortPrototype of a Phm

Note that additionally process Identification information is necessary. This has to be

62 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

RecoveryActionInterface

[HealthChannel](#page-54-7) &channel)=delete;

c*[\(RS\\_PHM\\_00102,](#page-19-0) [RS\\_PHM\\_09257,](#page-21-1) [RS\\_PHM\\_00001,](#page-17-1) [RS\\_PHM\\_00002\)](#page-17-0)*

*Description:* The copy assignment operator for HealthChannel shall not be used.

[Channel](#page-54-7) &&channel) noexcept;

*Scope:* [class ara::phm::HealthChannel](#page-54-7)

*Header file:* #include "ara/phm/health\_channel.h"

*Symbol:* operator=(HealthChannel &&channel) *Scope:* [class ara::phm::HealthChannel](#page-54-7)

*Header file:* #include "ara/phm/health\_channel.h"

<span id="page-61-2"></span>**8.3.3.1 RecoveryAction::RecoveryAction**

*Scope:* [class ara::phm::RecoveryAction](#page-55-7)

*Header file:* #include "ara/phm/recovery\_action.h" *Description:* Creation of an RecoveryAction.

*Description:* Move assignment operator for HealthChannel.

*Kind:* function

<span id="page-62-1"></span>**[SWS\_PHM\_01149]**{DRAFT} d

*Symbol:* RecoveryAction(RecoveryAction &&ra) *Scope:* [class ara::phm::RecoveryAction](#page-55-7)

noexcept;

*Header file:* #include "ara/phm/recovery\_action.h" *Description:* Move constructor for RecoveryAction.

*Symbol:* RecoveryAction(const RecoveryAction &)

&)=delete; *Header file:* #include "ara/phm/recovery\_action.h"

*Description:* The copy constructor for RecoveryAction shall not be used.

*Scope:* [class ara::phm::RecoveryAction](#page-55-7)

<span id="page-62-0"></span>**8.3.3.2 RecoveryAction::Operator=**

*Symbol:* operator=(RecoveryAction &&ra) *Scope:* [class ara::phm::RecoveryAction](#page-55-7)

*Header file:* #include "ara/phm/recovery\_action.h"

*Symbol:* operator=(const RecoveryAction &) *Scope:* [class ara::phm::RecoveryAction](#page-55-7)

&&ra) noexcept;

*Description:* Move assignment operator for RecoveryAction.

<span id="page-62-3"></span>**[SWS\_PHM\_01151]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-62-4"></span>**[SWS\_PHM\_01152]**{DRAFT} d

*Kind:* function

c*[\(RS\\_PHM\\_00003\)](#page-18-1)*

*Syntax:* ara::phm::RecoveryAction::RecoveryAction (RecoveryAction &&ra)

*Parameters (in):* ra The RecoveryAction object to be moved.

*Syntax:* ara::phm::RecoveryAction::RecoveryAction (const RecoveryAction

*Syntax:* [RecoveryAction&](#page-55-7) ara::phm::RecoveryAction::operator= [\(RecoveryAction](#page-55-7)

5

63 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Parameters (in):* ra The RecoveryAction object to be moved. *Return value:* RecoveryAction & The moved RecoveryAction object.

*Kind:* function

*Exception Safety:* noexcept

<span id="page-62-2"></span>**[SWS\_PHM\_01150]**{DRAFT} d

*Kind:* function

c*[\(RS\\_PHM\\_00003\)](#page-18-1)*

c*[\(RS\\_PHM\\_00003\)](#page-18-1)*

4 *Syntax:* [RecoveryAction&](#page-55-7) ara::phm::RecoveryAction::operator= (const [Recovery](#page-55-7)

[Action](#page-55-7) &)=delete;

*Description:* The copy assignment operator for RecoveryAction shall not be used.

*Syntax:* virtual ara::phm::RecoveryAction::~RecoveryAction () noexcept;

*Symbol:* RecoveryHandler(const ara::exec::ExecutionErrorEvent &executionError, TypeOfSupervision

64 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

ara::exec::ExecutionErrorEvent &executionError, [TypeOfSupervision](#page-55-6)

<span id="page-63-6"></span>executionError Information on detected error, shall give further

<span id="page-63-7"></span>supervision The type of elementary supervision which failed.

The handler invocation needs to be enabled before by a call of RecoveryAction::Offer.

information for error recovery.

*Syntax:* virtual void ara::phm::RecoveryAction::RecoveryHandler (const

*Header file:* #include "ara/phm/recovery\_action.h"

<span id="page-63-0"></span>**8.3.3.3 RecoveryAction::~RecoveryAction**

*Scope:* [class ara::phm::RecoveryAction](#page-55-7)

*Header file:* #include "ara/phm/recovery\_action.h" *Description:* Destructor for RecoveryAction.

<span id="page-63-5"></span><span id="page-63-1"></span>**8.3.3.4 RecoveryAction::RecoveryHandler**

<span id="page-63-4"></span>supervision)

supervision)=0;

*Scope:* [class ara::phm::RecoveryAction](#page-55-7)

*Header file:* #include "ara/phm/recovery\_action.h" *Description:* RecoveryHandler to be invoked by PHM.

c*[\(RS\\_PHM\\_00003\)](#page-18-1)*

<span id="page-63-3"></span>**[SWS\_PHM\_01145]**{DRAFT} d

*Symbol:* ~RecoveryAction()

*Kind:* function

*Exception Safety:* noexcept

<span id="page-63-2"></span>**[SWS\_PHM\_01142]**{DRAFT} d

*Kind:* function

*Return value:* None

c*[\(RS\\_PHM\\_00003\)](#page-18-1)*

*Parameters (in):*

c*[\(RS\\_PHM\\_00003\)](#page-18-1)*

errors defined below.

failure of communication with PHM daemon

<span id="page-64-7"></span><span id="page-64-0"></span>**8.3.3.5 RecoveryAction::Offer**

<span id="page-64-4"></span>**[SWS\_PHM\_01143]**{DRAFT} d

*Scope:* [class ara::phm::RecoveryAction](#page-55-7)

*Header file:* #include "ara/phm/recovery\_action.h"

<span id="page-64-8"></span><span id="page-64-1"></span>**8.3.3.6 RecoveryAction::StopOffer**

*Scope:* [class ara::phm::RecoveryAction](#page-55-7)

*Header file:* #include "ara/phm/recovery\_action.h" *Description:* Disables invocations of RecoveryHandler.

*Scope:* [class ara::phm::HealthChannelAction](#page-55-8)

*Syntax:* void ara::phm::RecoveryAction::StopOffer ();

<span id="page-64-3"></span>**8.3.4.1 HealthChannelAction::HealthChannelAction**

*Symbol:* HealthChannelAction(const ara::core::InstanceSpecifier &instance)

*Syntax:* explicit ara::phm::HealthChannelAction< EnumT >::HealthChannelAction (const ara::core::InstanceSpecifier &instance); 5

65 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-64-5"></span>**[SWS\_PHM\_01144]**{DRAFT} d

*Kind:* function *Symbol:* StopOffer()

*Return value:* None

<span id="page-64-2"></span>**8.3.4 HealthChannelAction API**

<span id="page-64-6"></span>**[SWS\_PHM\_01231]**{OBSOLETE} d

*Kind:* function

c*[\(RS\\_PHM\\_00003\)](#page-18-1)*

*Description:* Enables potential invocations of RecoveryHandler.

*Syntax:* ara::core::Result<void> ara::phm::RecoveryAction::Offer ();

*Return value:* ara::core::Result< void > A Result, being either empty or containing any of the

*Errors:* ara::phm::phmErrc::kOfferFailed Returned if service could not be offered due to

*Kind:* function *Symbol:* Offer()

c*[\(RS\\_PHM\\_00003\)](#page-18-1)*

HealthChannelActionInterface

4 *Parameters (in):* instance instance specifier to the PPortPrototype of a Phm

Note that additionally process Identification information is necessary. This has to be

*Syntax:* ara::phm::HealthChannelAction< EnumT >::HealthChannelAction (Health

*Parameters (in):* hca The HealthChannelAction object to be moved.

*Syntax:* ara::phm::HealthChannelAction< EnumT >::HealthChannelAction (const

*Syntax:* [HealthChannelAction&](#page-55-8) ara::phm::HealthChannelAction< EnumT >::operator=

5

66 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[\(HealthChannelAction](#page-55-8) &&hca) & noexcept; *Parameters (in):* hca The HealthChannelAction object to be moved. *Return value:* HealthChannelAction & The moved HealthChannelAction object.

HealthChannelAction &)=delete;

*Description:* The copy constructor for HealthChannelAction shall not be used.

ChannelAction &&hca) noexcept;

*Header file:* #include "ara/phm/health\_channel\_action.h" *Description:* Creation of an HealthChannelAction.

*Symbol:* HealthChannelAction(HealthChannelAction &&hca)

*Scope:* [class ara::phm::HealthChannelAction](#page-55-8)

*Header file:* #include "ara/phm/health\_channel\_action.h" *Description:* Move constructor for HealthChannelAction.

*Symbol:* HealthChannelAction(const HealthChannelAction &)

*Scope:* [class ara::phm::HealthChannelAction](#page-55-8)

<span id="page-65-0"></span>**8.3.4.2 HealthChannelAction::Operator=**

*Symbol:* operator=(HealthChannelAction &&hca) *Scope:* [class ara::phm::HealthChannelAction](#page-55-8)

<span id="page-65-3"></span>**[SWS\_PHM\_01235]**{OBSOLETE} d

*Kind:* function

*Header file:* #include "ara/phm/health\_channel\_action.h"

c*[\(RS\\_PHM\\_00003\)](#page-18-1)*

obtained by the constructor.

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

<span id="page-65-2"></span>**[SWS\_PHM\_01234]**{OBSOLETE} d

c*[\(RS\\_PHM\\_00003\)](#page-18-1)*

c*[\(RS\\_PHM\\_00003\)](#page-18-1)*

<span id="page-65-1"></span>**[SWS\_PHM\_01233]**{OBSOLETE} d

4

*Syntax:* [HealthChannelAction&](#page-55-8) ara::phm::HealthChannelAction< EnumT >::operator=

*Syntax:* virtual ara::phm::HealthChannelAction< EnumT >::~HealthChannelAction

*Syntax:* virtual void ara::phm::HealthChannelAction< EnumT >::RecoveryHandler

5

67 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

(const [HealthChannelAction](#page-55-8) &)=delete;

*Description:* The copy assignment operator for HealthChannelAction shall not be used.

*Exception Safety:* noexcept

*Kind:* function

<span id="page-66-3"></span>**[SWS\_PHM\_01236]**{OBSOLETE} d

<span id="page-66-2"></span>**[SWS\_PHM\_01232]**{OBSOLETE} d

*Symbol:* ~HealthChannelAction()

<span id="page-66-4"></span>**[SWS\_PHM\_01237]**{OBSOLETE} d

*Kind:* function

*Scope:* [class ara::phm::HealthChannelAction](#page-55-8)

() noexcept;

*Header file:* #include "ara/phm/health\_channel\_action.h" *Description:* Destructor for HealthChannelAction.

<span id="page-66-5"></span><span id="page-66-1"></span>**8.3.4.4 HealthChannelAction::RecoveryHandler**

*Symbol:* RecoveryHandler(EnumT healthStatusId) *Scope:* [class ara::phm::HealthChannelAction](#page-55-8)

(EnumT healthStatusId)=0;

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_PHM\\_00003\)](#page-18-1)*

c*[\(RS\\_PHM\\_00003\)](#page-18-1)*

c*[\(RS\\_PHM\\_00003\)](#page-18-1)*

*Header file:* #include "ara/phm/health\_channel\_action.h"

*Symbol:* operator=(const HealthChannelAction &) *Scope:* [class ara::phm::HealthChannelAction](#page-55-8)

*Header file:* #include "ara/phm/health\_channel\_action.h"

<span id="page-66-0"></span>**8.3.4.3 HealthChannelAction::~HealthChannelAction**

*Description:* Move assignment operator for HealthChannelAction.

mapping is implementation specific.

4 *Parameters (in):* healthStatusId The identifier representing the Health Status. The

*Syntax:* ara::core::Result<void> ara::phm::HealthChannelAction< EnumT >::Offer

*Return value:* ara::core::Result< void > A Result, being either empty or containing any of the

*Errors:* ara::phm::phmErrc::kOfferFailed Returned if service could not be offered due to

*Syntax:* void ara::phm::HealthChannelAction< EnumT >::StopOffer ();

68 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-67-4"></span>The handler invocation needs to be enabled before by a call of HealthChannelAction::Offer.

errors defined below.

failure of communication with PHM daemon

*Return value:* None

c*[\(RS\\_PHM\\_00003\)](#page-18-1)*

*Header file:* #include "ara/phm/health\_channel\_action.h" *Description:* RecoveryHandler to be invoked by PHM.

<span id="page-67-0"></span>**8.3.4.5 HealthChannelAction::Offer**

<span id="page-67-2"></span>**[SWS\_PHM\_01238]**{OBSOLETE} d

*Scope:* [class ara::phm::HealthChannelAction](#page-55-8)

*Header file:* #include "ara/phm/health\_channel\_action.h" *Description:* Enables potential invocations of RecoveryHandler.

();

<span id="page-67-1"></span>**8.3.4.6 HealthChannelAction::StopOffer**

*Scope:* [class ara::phm::HealthChannelAction](#page-55-8)

*Header file:* #include "ara/phm/health\_channel\_action.h" *Description:* Disables invocations of RecoveryHandler.

<span id="page-67-3"></span>**[SWS\_PHM\_01239]**{OBSOLETE} d

*Kind:* function *Symbol:* StopOffer()

*Return value:* None

c*[\(RS\\_PHM\\_00003\)](#page-18-1)*

*Kind:* function *Symbol:* Offer()

c*[\(RS\\_PHM\\_00003\)](#page-18-1)*

communication with Phm daemon.

<span id="page-68-0"></span>**8.3.5 Forward supervision state (daisy-chain)**

[agement](#page-9-0) cluster are listed in section [8.4.1.](#page-68-2)

<span id="page-68-1"></span>**8.4 API Errors**

<span id="page-68-2"></span>**8.4.1 PhmErrc**

c*[\(RS\\_AP\\_00119\)](#page-15-8)*

<span id="page-68-3"></span>**8.4.2 GetPhmDomain**

<span id="page-68-5"></span>**[SWS\_PHM\_01251]**{DRAFT} d

*Symbol:* GetPhmDomain() *Scope:* namespace ara::phm

c*[\(RS\\_AP\\_00119,](#page-15-8) [RS\\_AP\\_00132\)](#page-15-9)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-68-4"></span>**[SWS\_PHM\_01240]**{DRAFT} d

<span id="page-68-6"></span>*Kind:* enumeration *Symbol:* PhmErrc

*Scope:* namespace ara::phm

*Underlying type:* ara::core::ErrorDomain::CodeType

*Header file:* #include "ara/phm/phm\_error\_domain.h"

noexcept;

*Header file:* #include "ara/phm/phm\_error\_domain.h" *Description:* Returns the global PhmErrorDomain object.

This feature is not supported by this AUTOSAR release.

The [Platform Health Management](#page-9-0) cluster implements an error handling based on ara::core::Result. The errors supported by the [Platform Health Man-](#page-9-0)

*Syntax:* enum class PhmErrc : ara::core::ErrorDomain::CodeType {...}; *Values:* kOfferFailed= 2 Service could not be offered due to failure of

*Description:* Defines an enumeration class for the Platform Health Management error codes.

*Syntax:* constexpr const ara::core::ErrorDomain& ara::phm::GetPhmDomain ()

69 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Return value:* const ara::core::ErrorDomain & The global PhmErrorDomain object.

<span id="page-69-0"></span>**8.4.3 MakeErrorCode**

<span id="page-69-5"></span>**[SWS\_PHM\_01244]**{DRAFT} d

*Scope:* namespace ara::phm

*Description:* Creates an error code.

c*[\(RS\\_AP\\_00119,](#page-15-8) [RS\\_AP\\_00132\)](#page-15-9)*

<span id="page-69-1"></span>**8.4.4 PhmException Class**

<span id="page-69-3"></span>**[SWS\_PHM\_01242]**{DRAFT} d

<span id="page-69-6"></span>*Symbol:* PhmException *Scope:* namespace ara::phm *Base class:* ara::core::Exception

*Kind:* class

c*[\(RS\\_AP\\_00119\)](#page-15-8)*

*Symbol:* MakeErrorCode(PhmErrc code, ara::core::ErrorDomain::SupportDataType data)

*Parameters (in):* code Error code number.

*Return value:* ara::core::ErrorCode An ErrorCode object.

the API is added to be in sync with the base class from ara::core.

*Header file:* #include "ara/phm/phm\_error\_domain.h"

*Header file:* #include "ara/phm/phm\_error\_domain.h"

<span id="page-69-2"></span>**8.4.4.1 PhmException::PhmException**

*Scope:* [class ara::phm::PhmException](#page-69-6)

<span id="page-69-4"></span>**[SWS\_PHM\_01243]**{DRAFT} d

*Kind:* function

*Description:* Exception type thrown by Platform Health Management.

*Symbol:* PhmException(ara::core::ErrorCode errorCode)

errorCode) noexcept;

*Syntax:* constexpr ara::core::ErrorCode ara::phm::MakeErrorCode [\(PhmErrc](#page-68-6) code,

There are no standardized exceptions w.r.t [Platform Health Management](#page-9-0). But

*Syntax:* class ara::phm::PhmException : public ara::core::Exception {...};

*Syntax:* explicit ara::phm::PhmException::PhmException (ara::core::ErrorCode

5

70 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

ara::core::ErrorDomain::SupportDataType data) noexcept;

data Vendor defined data associated with the error.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

4

The error handling requires an ara::core::ErrorDomain, which can be used to

*Syntax:* class ara::phm::PhmErrorDomain final : public ara::core::ErrorDomain

71 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Description:* Construct a new PlatformHealthManagement exception object containing an error code.

*Parameters (in):* errorCode The error code.

*Header file:* #include "ara/phm/phm\_error\_domain.h"

check the errors returned via ara::core::Result.

<span id="page-70-4"></span>{...};

*Header file:* #include "ara/phm/phm\_error\_domain.h"

*Description:* Defines the error domain for Platform Health Management.

*Syntax:* using ara::phm::PhmErrorDomain::Errc = PhmErrc;

*Exception Safety:* noexcept

c*[\(RS\\_AP\\_00119,](#page-15-8) [RS\\_AP\\_00132\)](#page-15-9)*

<span id="page-70-0"></span>**8.4.5 PhmErrorDomain Class**

<span id="page-70-2"></span>**[SWS\_PHM\_01241]**{DRAFT} d

*Symbol:* PhmErrorDomain *Scope:* namespace ara::phm *Base class:* ara::core::ErrorDomain

*Unique ID:* 0x8000'0000'0000'0602

<span id="page-70-1"></span>**8.4.5.1 PhmErrorDomain::Errc**

*Scope:* [class ara::phm::PhmErrorDomain](#page-70-4)

*Header file:* #include "ara/phm/phm\_error\_domain.h" *Description:* Alias for the error code value enumeration.

<span id="page-70-3"></span>**[SWS\_PHM\_01245]**{DRAFT} d

*Kind:* type alias *Symbol:* Errc

*Derived from:* PhmErrc

c*[\(RS\\_AP\\_00119,](#page-15-8) [RS\\_AP\\_00127\)](#page-15-10)*

*Kind:* class

c*[\(RS\\_AP\\_00119\)](#page-15-8)*

<span id="page-71-0"></span>**8.4.5.2 PhmErrorDomain::Exception**

*Scope:* [class ara::phm::PhmErrorDomain](#page-70-4)

*Header file:* #include "ara/phm/phm\_error\_domain.h" *Description:* Alias for the exception base class.

<span id="page-71-1"></span>**8.4.5.3 PhmErrorDomain::PhmErrorDomain**

*Scope:* [class ara::phm::PhmErrorDomain](#page-70-4)

*Header file:* #include "ara/phm/phm\_error\_domain.h" *Description:* Creates a PhmErrorDomain instance.

*Syntax:* using ara::phm::PhmErrorDomain::Exception = PhmException;

*Syntax:* ara::phm::PhmErrorDomain::PhmErrorDomain () noexcept;

*Syntax:* const char\* ara::phm::PhmErrorDomain::Name () const noexcept override;

72 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-71-3"></span>**[SWS\_PHM\_01246]**{DRAFT} d

*Derived from:* PhmException

c*[\(RS\\_AP\\_00119,](#page-15-8) [RS\\_AP\\_00127\)](#page-15-10)*

<span id="page-71-4"></span>**[SWS\_PHM\_01247]**{DRAFT} d

*Symbol:* PhmErrorDomain()

c*[\(RS\\_AP\\_00119,](#page-15-8) [RS\\_AP\\_00132\)](#page-15-9)*

<span id="page-71-2"></span>**8.4.5.4 PhmErrorDomain::Name**

*Scope:* [class ara::phm::PhmErrorDomain](#page-70-4)

*Return value:* const char \* "Phm".

*Header file:* #include "ara/phm/phm\_error\_domain.h" *Description:* Returns the name of the error domain.

<span id="page-71-5"></span>**[SWS\_PHM\_01248]**{DRAFT} d

*Kind:* function *Symbol:* Name()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

c*[\(RS\\_AP\\_00119,](#page-15-8) [RS\\_AP\\_00132\)](#page-15-9)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Kind:* type alias *Symbol:* Exception

<span id="page-72-0"></span>**8.4.5.5 PhmErrorDomain::Message**

*Symbol:* Message(CodeType errorCode) *Scope:* [class ara::phm::PhmErrorDomain](#page-70-4)

*Header file:* #include "ara/phm/phm\_error\_domain.h"

<span id="page-72-1"></span>**8.4.5.6 PhmErrorDomain::ThrowAsException**

*Scope:* [class ara::phm::PhmErrorDomain](#page-70-4)

*Header file:* #include "ara/phm/phm\_error\_domain.h"

*Description:* Throws the exception associated with the error code.

*Description:* Returns the message associated with the error code.

*Syntax:* const char\* ara::phm::PhmErrorDomain::Message (CodeType errorCode)

*Return value:* const char \* The message associated with the error code.

There are no standardized exceptions w.r.t [Platform Health Management](#page-9-0). But

ara::core::ErrorCode &errorCode) const override;

73 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

these are added to be in sync with the base class from ara::core().

*Syntax:* void ara::phm::PhmErrorDomain::ThrowAsException (const

*Symbol:* ThrowAsException(const ara::core::ErrorCode &errorCode)

*Parameters (in):* errorCode The error to throw.

const noexcept override; *Parameters (in):* errorCode The error code number.

<span id="page-72-2"></span>**[SWS\_PHM\_01249]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

c*[\(RS\\_AP\\_00119,](#page-15-8) [RS\\_AP\\_00132\)](#page-15-9)*

<span id="page-72-3"></span>**[SWS\_PHM\_01250]**{DRAFT} d

*Kind:* function

*Return value:* None *Thread Safety:* no

c*[\(RS\\_AP\\_00119\)](#page-15-8)*

[Platform Health Management](#page-9-0) does not specify any [AUTOSAR Adaptive](#page-8-3)

74 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-73-0"></span>**9 Service Interfaces**

[Platform](#page-8-3) Service Interface.

compares the amount of received Alive Indications for the SupervisionCheckpoint against the expectedAlive

SupervisionCheckpoint within the aliveReferenceCycle.

ReferenceCycles with incorrect/failed AliveSupervision.

Checkpoint that are acceptable to be additional to the expectedAliveIndications within the aliveReferenceCycle.

Checkpoint that are acceptable to be missing to the expectedAliveIndications within the aliveReferenceCycle.

as the terminating checkpoint of this AliveSupervision.

announced its start of termination by reporting

<span id="page-74-0"></span>**A Mentioned Manifest Elements**

*Note* Defines an AliveSupervision for one checkpoint. **Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

*Aggregated by* [GlobalSupervision.](#page-75-0)[aliveSupervision](#page-75-2)

Chapter is generated.

<span id="page-74-3"></span>aliveReference Cycle

expectedAlive Indications

<span id="page-74-6"></span>failedReference Cycles Tolerance

terminating Checkpoint

terminating Checkpoint TimeoutUntil Termination

*Class* **AliveSupervision**

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained directly in the scope of describing specific meta-model semantics. For further details,

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement

<span id="page-74-2"></span>checkpoint [SupervisionCheckpoint](#page-83-0) 0..1 ref Reference to a checkpoint in the context of Alive

<span id="page-74-1"></span>TimeValue 0..1 attr Time period at which the Alive Supervision mechanism

Indications.

Supervision.

PositiveInteger 0..1 attr Defines the amount of expected Alive Indications of the

PositiveInteger 0..1 attr This attribute defines the acceptable amount of alive

maxMargin PositiveInteger 0..1 attr Defines the amount of Alive Indications of the Supervision

minMargin PositiveInteger 0..1 attr Defines the amount of Alive Indications of the Supervision

**Table A.1: AliveSupervision**

75 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

terminatingCheckpoint. **Tags:**atp.Status=draft

<span id="page-74-4"></span>[SupervisionCheckpoint](#page-83-0) 0..1 ref Reference to the SupervisionCheckpoint which is defined

<span id="page-74-5"></span>TimeValue 0..1 attr Defines the time a process shall terminate after it has

please refer chapters corresponding to below mentioned tables in [\[12\]](#page-10-14).

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *PhmSupervision*, *[Referrable](#page-82-2)*

is considered to be met for transition.

considered to be met for transition.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

Supervision.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement

maxDeadline TimeValue 0..1 attr Defines the longest time span before which the deadline

minDeadline TimeValue 0..1 attr Defines the shortest time span after which the deadline is

transition CheckpointTransition 0..1 ref Reference to the transition in the context of a Deadline

<span id="page-75-0"></span>**Table A.2: DeadlineSupervision**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement *Note* This element defines a collection of AliveSupervisions, DeadlineSupervisions, and LogicalSupervisions

<span id="page-75-2"></span>[AliveSupervision](#page-74-1) \* aggr Collection of AliveSupervisions in the context of this

<span id="page-75-3"></span>[DeadlineSupervision](#page-75-1) \* aggr Collection of DeadlineSupervisions in the context of this

<span id="page-75-4"></span>[LogicalSupervision](#page-77-1) \* aggr Collection of LogicalSupervisions in the context of this

noSupervision [NoSupervision](#page-78-0) \* aggr Collection of NoSupervisions in the context of this Global

5

76 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

GlobalSupervision. **Tags:**atp.Status=draft

GlobalSupervision. **Tags:**atp.Status=draft

GlobalSupervision. **Tags:**atp.Status=draft

Supervision.

[SupervisionMode](#page-84-2) \* aggr Collection of SupervisionModes in the context of this

**Tags:**

\* aggr Definition of No Checkpoint Supervision. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

atp.Splitkey=supervisionMode.shortName

GlobalSupervision. **Stereotypes:** atpSplitable

atp.Status=draft

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *PhmSupervision*, *[Referrable](#page-82-2)*

in order to provide an aggregated supervision state.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-82-2) Aggregated by* PlatformHealthManagementContribution.globalSupervision *Attribute Type Mult. Kind Note*

*Class* **DeadlineSupervision**

*Class* **GlobalSupervision**

alive Supervision

deadline Supervision

logical Supervision

noCheckpoint Supervision

<span id="page-75-7"></span>supervision Mode

**Tags:**atp.Status=draft

<span id="page-75-6"></span><span id="page-75-5"></span>[NoCheckpoint](#page-77-0) [Supervision](#page-77-0)

*Note* Defines an DeadlineSupervision for one transition.

*Attribute Type Mult. Kind Note*

<span id="page-75-1"></span>**Tags:**atp.Status=draft

*Aggregated by* [GlobalSupervision.](#page-75-0)[deadlineSupervision](#page-75-3)

4

transition CheckpointTransition \* aggr Collection of CheckpointTransitions in the context of this

<span id="page-76-2"></span>**Table A.3: GlobalSupervision**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement

<span id="page-76-0"></span>**Table A.4: HealthChannel**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement

*Note* This element defines a health channel representing the status of an external health channel.

<span id="page-76-1"></span>process [Process](#page-80-1) 0..1 ref Defines the Process this Health Channel shall be

<span id="page-76-3"></span>**Table A.5: HealthChannelExternalStatus**

*Note* Defines a symbol to be used as (depending on the concrete case) either a complete replacement or a

5

77 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Base ARObject*, *[HealthChannel](#page-76-2)*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-82-2)*

healthChannel RPortPrototype 0..1 iref Refers to the HealthChannel.

GlobalSupervision. **Tags:**atp.Status=draft

[RecoveryNotification](#page-81-2) 0..1 ref Defines the RecoveryNotification for this HealthChannel.

**Tags:**atp.Status=draft

**Stereotypes:** atpUriDef **Tags:**atp.Status=draft

ExecutableInstanceRef

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

monitored.

**InstanceRef implemented by:**RPortPrototypeIn

\* aggr This is a list of statuses which shall trigger the Recovery Notification of this HealthChannelExternalStatus.

*Class* **GlobalSupervision**

*Class HealthChannel* (abstract)

recovery Notification

*Note* This element defines the source of a health channel.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-82-2) Subclasses* [HealthChannelExternalStatus,](#page-76-0) HealthChannelSupervision *Aggregated by* PlatformHealthManagementContribution.healthChannel *Attribute Type Mult. Kind Note*

**Tags:**atp.Status=draft

*Class* **HealthChannelExternalStatus**

notifiedStatus HealthChannelExternal

ReportedStatus

*Class ImplementationProps* (abstract)

*Base ARObject*, *[Referrable](#page-82-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

prefix when generating code artifacts.

**Tags:**atp.Status=draft

*Aggregated by* PlatformHealthManagementContribution.healthChannel *Attribute Type Mult. Kind Note*

case) either a complete replacement or a prefix.

4

*Subclasses* BswSchedulerNamePrefix, ExecutableEntityActivationReason, SectionNamePrefix, [SymbolProps,](#page-85-0)

<span id="page-77-2"></span>symbol CIdentifier 0..1 attr The symbol to be used as (depending on the concrete

<span id="page-77-1"></span>**Table A.6: ImplementationProps**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement

finalCheckpoint [SupervisionCheckpoint](#page-83-0) \* ref Reference to the final Checkpoint(s) for this Logical

initialCheckpoint [SupervisionCheckpoint](#page-83-0) \* ref Reference to the initial Checkpoint(s) for this Logical

transition CheckpointTransition \* ref Reference to the transitions for this LogicalSupervision.

<span id="page-77-0"></span>**Table A.7: LogicalSupervision**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement

checkpoint [SupervisionCheckpoint](#page-83-0) \* ref Reference to the set of SupervisionCheckpoints which

**Table A.8: NoCheckpointSupervision**

78 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Note* Defines explicitly that NO supervision shall be applied for a set of SupervisionCheckpoints.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *PhmSupervision*, *[Referrable](#page-82-2)*

Supervision. **Tags:**

Supervision. **Tags:**

**Tags:**

atp.Status=draft xml.sequenceOffset=10

atp.Status=draft xml.sequenceOffset=30

**Tags:**atp.Status=draft

shall not be considered for any kind of supervision.

atp.Status=draft xml.sequenceOffset=20

*Note* Defines a LogicalSupervision graph consisting of transitions, initial- and final checkpoints.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *PhmSupervision*, *[Referrable](#page-82-2)*

*Class ImplementationProps* (abstract)

*Class* **LogicalSupervision**

SymbolicNameProps

**Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

*Aggregated by* [GlobalSupervision.](#page-75-0)[logicalSupervision](#page-75-4)

*Class* **NoCheckpointSupervision**

**Tags:**atp.Status=draft

*Aggregated by* [GlobalSupervision.](#page-75-0)[noCheckpointSupervision](#page-75-5) *Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement *Note* Defines explicitly that NO supervision shall be applied for a specific Supervised Entity instance.

process [Process](#page-80-1) 0..1 ref Reference to the Process this NoSupervision applies to.

<span id="page-78-3"></span>**Table A.9: NoSupervision**

*Note* This meta-class provides the ability to implement a checkpoint for interaction with the Platform Health

<span id="page-78-4"></span>checkpointId PositiveInteger 0..1 attr Defines the numeric value which is used to indicate the

<span id="page-78-1"></span>**Table A.10: PhmCheckpoint**

*Note* This meta-class provides the ability to implement a PortInterface for interaction with the Platform Health

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

**Table A.11: PhmHealthChannelInterface**

79 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PlatformHealthManagementInterface*, *[Port](#page-79-5)*

the health channel. **Tags:**atp.Status=draft

RPortPrototype 0..1 iref Instance reference to the RPortPrototype which

**Tags:**atp.Status=draft

**Stereotypes:** atpUriDef **Tags:**atp.Status=draft

ExecutableInstanceRef

represents the Supervised Entity instance.

reporting of this Checkpoint to the Phm.

\* aggr Defines the possible set of status information available to

**Tags:**atp.Status=draft

**InstanceRef implemented by:**RPortPrototypeIn

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *PhmSupervision*, *[Referrable](#page-82-2)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Base ARObject*, *AtpFeature*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-82-2) Aggregated by AtpClassifier*.atpFeature, [PhmSupervisedEntityInterface.](#page-79-3)[checkpoint](#page-79-4)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=PlatformHealthManagementInterfaces

*Class* **NoSupervision**

*Class* **PhmCheckpoint**

targetPhm Supervised Entity

<span id="page-78-0"></span>**Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

Management Supervised Entity.

*Attribute Type Mult. Kind Note*

Management Health Channel.

*Attribute Type Mult. Kind Note*

**Tags:**atp.Status=draft

*Class* **PhmHealthChannelInterface**

**Tags:**

*Aggregated by* ARPackage.element

<span id="page-78-2"></span>status [PhmHealthChannel](#page-79-1) [Status](#page-79-1)

atp.Status=draft

*[Interface](#page-79-5)*, *[Referrable](#page-82-2)*

*Aggregated by* [GlobalSupervision.](#page-75-0)[noSupervision](#page-75-6)

cause the Phm to trigger the Health Channel recovery

False: Indicates healthy state. Phm not to trigger the Health Channel recovery notification when the Health

True: Indicates unhealthy state. Phm to trigger the Health Channel recovery notification when the Health channel

indication of this status the Phm.

status changes to this state.

**Tags:**atp.Status=draft

channel status changes to this state.

**Tags:**atp.Status=draft

<span id="page-79-2"></span>Boolean 0..1 attr Defines whether this PhmHealthChannelStatus shall

notification.

*Class* **PhmHealthChannelStatus**

triggers Recovery Notification <span id="page-79-1"></span>**Tags:**atp.Status=draft

*Class* **PhmSupervisedEntityInterface**

atp.Status=draft

*[Interface](#page-79-5)*, *[Referrable](#page-82-2)*

**Tags:**

*Aggregated by* ARPackage.element

*Class PortInterface* (abstract)

*Aggregated by* ARPackage.element

Management Supervised Entity.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* The PhmHealthChannelStatus specifies one possible status of the health channel.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=PlatformHealthManagementInterfaces

<span id="page-79-0"></span>statusId PositiveInteger 0..1 attr Defines the numeric value which is used to indicate the

<span id="page-79-3"></span>**Table A.12: PhmHealthChannelStatus**

*Note* This meta-class provides the ability to implement a PortInterface for interaction with the Platform Health

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

<span id="page-79-4"></span>checkpoint [PhmCheckpoint](#page-78-3) \* aggr Defines the set of checkpoints which can be reported on

<span id="page-79-5"></span>**Table A.13: PhmSupervisedEntityInterface**

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-82-2) Subclasses AbstractRawDataStreamInterface*, *AbstractSynchronizedTimeBaseInterface*, ClientServerInterface,

EventReportInterface, ServiceInterface, *StateManagementPortInterface*, TriggerInterface

5

80 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*CryptoInterface*, *DataInterface*, *DiagnosticPortInterface*, FirewallStateSwitchInterface, LogAndTrace Interface, ModeSwitchInterface, *PersistencyInterface*, *PlatformHealthManagementInterface*, Security

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PlatformHealthManagementInterface*, *[Port](#page-79-5)*

this supervised entity. **Tags:**atp.Status=draft

*Base ARObject*, *AtpFeature*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-82-2)*

*Aggregated by AtpClassifier*.atpFeature, [PhmHealthChannelInterface.](#page-78-1)[status](#page-78-2)

*Attribute Type Mult. Kind Note*

of a hierarchical namespace applicable for the generation of code artifacts out of the definition of a ServiceInterface.

design-time representation for the Process that owns the

numberOfRestartAttempts = "0" OR Attribute not existing,

numberOfRestartAttempts = "1", start a second time

that can be reported by the enclosing SoftwareCluster.

4

**Table A.14: PortInterface**

<span id="page-80-2"></span>[SymbolProps](#page-85-0) \* aggr This represents the SymbolProps used for the definition

**Tags:**

atp.Status=draft

**Stereotypes:** atpSplitable

atp.Splitkey=namespace.shortName

*Class PortInterface* (abstract)

namespace (ordered)

*Class* **Process**

<span id="page-80-0"></span>functionCluster Affiliation

numberOf RestartAttempts

processState Machine

stateDependent StartupConfig

<span id="page-80-1"></span>**Tags:**

*Aggregated by* ARPackage.element

atp.Status=draft

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

atp.recommendedPackage=Processes

*Attribute Type Mult. Kind Note*

ModeDeclarationGroup

StateDependentStartup

Prototype

Config

*Note* This meta-class provides information required to execute the referenced executable.

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *Identifiable*,

design ProcessDesign 0..1 ref This reference represents the identification of the

preMapping Boolean 0..1 attr This attribute describes whether the executable is

securityEvent SecurityEventDefinition \* ref The reference identifies the collection of SecurityEvents

**Table A.15: Process**

81 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

executable Executable 0..1 ref Reference to executable that is executed in the process.

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-82-2)*, *UploadablePackageElement*

reference.

String 0..1 attr This attribute specifies which functional cluster the

PositiveInteger 0..1 attr This attribute defines how often a process shall be

start once

**Tags:**

**Tags:**atp.Status=draft

**Stereotypes:** atpUriDef **Tags:**atp.Status=draft

process is affiliated with. **Tags:**atp.Status=draft

restarted if the start fails.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

atp.Splitkey=securityEvent

atp.Status=draft

\* aggr Applicable startup configurations. **Tags:**atp.Status=draft

preloaded into the memory. **Tags:**atp.Status=draft

0..1 aggr Set of Process States that are defined for the process.

**Stereotypes:** atpSplitable; atpUriDef

Management and Platform Health Management reports to State Management if the Process terminates unexpectedly or violates its supervision. It shall give further error information for error recovery.

*Class* **ProcessExecutionError**

*Aggregated by* ARPackage.element

*Class* **RecoveryNotification**

**Tags:**

*Aggregated by* ARPackage.element

**Tags:**

*Aggregated by* ARPackage.element

atp.Status=draft

<span id="page-81-3"></span>recovery Notification Timeout

Management software.

*Attribute Type Mult. Kind Note*

*Class* **RecoveryNotificationToPPortPrototypeMapping**

*Attribute Type Mult. Kind Note*

atp.Status=draft

<span id="page-81-1"></span>semantics. **Tags:**

atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

atp.recommendedPackage=ProcessExecutionErrors

*Element*, *[Referrable](#page-82-2)*, *UploadablePackageElement*

atp.recommendedPackage=RecoveryNotifications

*Element*, *[Referrable](#page-82-2)*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

*Note* This meta-class has the ability to describe the value of a execution error along with a documentation of its

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

executionError PositiveInteger 0..1 attr This attribute defines the numeric value which Execution

<span id="page-81-2"></span>**Table A.16: ProcessExecutionError**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement *Note* This meta-class represents a PHM action that can trigger a recovery operation inside a piece of State

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

**Table A.17: RecoveryNotification**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement *Note* This meta-class represents the ability to associate a RecoveryNotification to a PPortPrototype while also being able to identify the respective Process in which the actual recovery executes.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

5

82 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

atp.recommendedPackage=RecoveryNotificationMappings

*Element*, *[Referrable](#page-82-2)*, *UploadablePackageElement*

TimeValue 0..1 attr The maximum acceptable amount of time (in seconds),

<span id="page-81-0"></span>the notification. **Tags:**atp.Status=draft

Platform Health Management waits for an

acknowledgement by State Management after sending

**Tags:**atp.Status=draft

Management instance that the recovery notification shall

4

be applied to.

[RecoveryNotification](#page-81-2) 0..1 ref This reference identifies the applicable Recovery

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, ExclusiveAreaNestingOrder, *HwDescription Entity*, *[ImplementationProps](#page-76-3)*, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, Pnc MappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, Someip

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-82-0"></span>**Table A.19: Referrable**

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

5

83 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-82-2"></span>**Table A.18: RecoveryNotificationToPPortPrototypeMapping**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-82-1"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

RequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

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

process [Process](#page-80-1) 0..1 ref Reference to the process which represents the State

recoveryAction PPortPrototype 0..1 iref This reference identifies the PortPrototype to be

*Class* **RecoveryNotificationToPPortPrototypeMapping**

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

atp.recommendedPackage=StartupConfigs

*Note* This meta-class represents a reusable startup configuration for processes..

recovery Notification

shortName Fragment

*Class* **StartupConfig**

**Tags:**

*Aggregated by* ARPackage.element

atp.Status=draft

*Element*, *[Referrable](#page-82-2)*

*Attribute Type Mult. Kind Note*

*Class Referrable* (abstract)

*Base ARObject*

variables that shall be added to the respective Process's

command-line arguments applicable to the enclosing

scheduling policy for the initial thread of the application.

launching and terminating the process depending on the

reporting of this SupervisionCheckpoint to the Phm.

**InstanceRef implemented by:**PhmCheckpointIn

4

executionError [ProcessExecutionError](#page-81-1) 0..1 ref this reference is used to identify the applicable execution

TagWithOptionalValue \* aggr This aggregation represents the collection of environment

error

ProcessArgument \* aggr This aggregation represents the collection of

String 0..1 attr This attribute represents the ability to define the

Integer 0..1 attr This is the scheduling priority requested by the

timeout EnterExitTimeout 0..1 aggr This aggregation can be used to specify the timeouts for

<span id="page-83-0"></span>**Table A.20: StartupConfig**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement *Note* This element contains an instance reference to a RPortPrototype representing a checkpoint for Platform

checkpointId PositiveInteger 0..1 attr Defines the numeric value which is used to identify the

phmCheckpoint [PhmCheckpoint](#page-78-3) 0..1 iref Instance reference to the PhmCheckpoint defined in the

**Table A.21: SupervisionCheckpoint**

84 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-83-1"></span>process [Process](#page-80-1) 0..1 ref Reference to the Process this checkoint shall be

environment prior to launch. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

context of a PortInterface. **Stereotypes:** atpUriDef **Tags:**atp.Status=draft

ExecutableInstanceRef

**Tags:**atp.Status=draft

monitored.

StartupConfig. **Tags:**atp.Status=draft

0..1 attr This attribute defines the termination behavior of the

application itself. **Tags:**atp.Status=draft

Process.

StartupConfig. **Tags:**atp.Status=draft

*Class* **StartupConfig**

environment Variable

process Argument (ordered)

scheduling Policy

scheduling Priority

termination Behavior

TerminationBehavior

Health Management. **Tags:**atp.Status=draft

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-82-2) Aggregated by* PlatformHealthManagementContribution.checkpoint *Attribute Type Mult. Kind Note*

Enum

*Class* **SupervisionCheckpoint**

active in this specific SupervisionMode.

of time with EXPIRED supervision status of the enclosing GlobalSupervision before it is considered STOPPED.

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of

atp.Splitkey=port.shortName, port.variationPoint.short

atp.Splitkey=portGroup.shortName, portGroup.variation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement

<span id="page-84-0"></span>**Table A.22: SupervisionMode**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-82-2)*

*Subclasses* AdaptiveApplicationSwComponentType, *AtomicSwComponentType*, CompositionSwComponentType,

port PortPrototype \* aggr The PortPrototypes through which this SwComponent

portGroup PortGroup \* aggr A port group being part of this component.

<span id="page-84-2"></span>PhmSupervision \* ref The reference defines which PhmSupervisions shall be

TimeValue 0..1 attr Defines in this SupervisionMode the acceptable amount

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

Type can communicate.

PortPrototypes.

**Tags:**

Label

**Tags:**

5

85 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

Point.shortLabel

0..1 ref Reference to SupervisionModeCondition (Condition

under which the configuration made under this SupervisionMode are to be applied).

*Class* **SupervisionMode**

modeCondition SupervisionMode

Condition

*Class SwComponentType* (abstract)

*Aggregated by* ARPackage.element

active Supervision

<span id="page-84-1"></span>expired Supervision Tolerance

*Note* This element defines a SupervisionMode. **Tags:**atp.Status=draft

*Aggregated by* [GlobalSupervision.](#page-75-0)[supervisionMode](#page-75-7)

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-82-2)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Note* Base class for AUTOSAR software components.

ParameterSwComponentType

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

0..1 aggr This adds a documentation to the SwComponentType. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

xml.sequenceOffset=-10

atp.Splitkey=swComponentDocumentation, sw ComponentDocumentation.variationPoint.shortLabel

4

<span id="page-85-0"></span>**Table A.23: SwComponentType**

*Aggregated by* Allocator.namespace, ApApplicationErrorDomain.namespace, *AtomicSwComponentType*.symbolProps,

**Table A.24: SymbolProps**

86 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*CppImplementationDataType*.namespace, ImplementationDataType.symbolProps, *[PortInterface](#page-79-5)*[.](#page-80-2)

**Tags:**

*Class SwComponentType* (abstract)

*Class* **SymbolProps**

SwComponent Documentation

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base ARObject*, *[ImplementationProps](#page-76-3)*, *[Referrable](#page-82-2)*

*Attribute Type Mult. Kind Note* – – – – –

*Note* This meta-class represents the ability to contribute a part of a namespace.

[namespace,](#page-80-2) SecurityEventDefinition.eventSymbolName

swComponent Documentation

<span id="page-86-0"></span>**B Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document to describe Inter-Functional Cluster (IFC) interfaces. In addition, the standardized public interfaces which are accessible by user space applications (see chapters [8](#page-48-0) and [9\)](#page-73-0) can also be

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

87 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

provider. Additional interfaces, parameters and return values can be added.

<span id="page-86-1"></span>**B.1 Overview**

might depend e.g. on the used Operating System.

used for interaction between Functional Clusters.

<span id="page-87-0"></span>**C Platform Extension API (normative)**

<span id="page-87-1"></span>**C.1 WatchdogInterface**

*Kind:* function

*Return value:* None

*Kind:* function

*Return value:* None

*Symbol:* FireWatchdogReaction()

*Syntax:* void FireWatchdogReaction ();

*Description:* Interface to fire an error reaction of the hardware watchdog.

*Symbol:* AliveNotification()

<span id="page-87-4"></span><span id="page-87-2"></span>**C.1.1 WatchdogInterface::AliveNotification**

*Syntax:* void AliveNotification ();

reaction.

<span id="page-87-5"></span><span id="page-87-3"></span>**C.1.2 WatchdogInterface::FireWatchdogReaction**

The focus of the APIs in this section are for OEM-specific platform extensions. The abstraction of the interfaces is lower which could lead to a higher machine dependency.

This chapter lists the required APIs for PHM to interact with the hardware watchdog.

*Description:* Called cyclically by PHM in configurable cycle time. Note: This time might differ from the cycle

**Table C.1: WatchdogInterface::AliveNotification**

**Table C.2: WatchdogInterface::FireWatchdogReaction**

88 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

If PHM does not report aliveness in configured time, WatchdogInterface shall initiate watchdog

time of triggering the "real" hardware watchdog.

<span id="page-88-0"></span>**D Not applicable requirements**

<span id="page-88-1"></span>**[SWS\_PHM\_NA]**{DRAFT} dThese requirements are not applicable as they are not

89 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

within the scope of this release.c*[\(RS\\_PHM\\_00108,](#page-19-2) [RS\\_PHM\\_00109\)](#page-19-3)*

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These constraints and specification

<span id="page-89-1"></span>**E.1 Change History of this document according to AUTOSAR Re-**

5

90 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[\[SWS\\_PHM\\_00106\]](#page-44-4) Recovery Action for Failures in Execution or State Management

<span id="page-89-0"></span>**E Change History**

**lease R21-11**

**Number Heading**

[SWS\_PHM\_00201] [SWS\_PHM\_00202] [SWS\_PHM\_00203] [SWS\_PHM\_00204] [SWS\_PHM\_00205] [SWS\_PHM\_00206] [SWS\_PHM\_00207] [SWS\_PHM\_00208] [SWS\_PHM\_00209] [SWS\_PHM\_00210] [SWS\_PHM\_00211] [SWS\_PHM\_00212] [SWS\_PHM\_00213] [SWS\_PHM\_00214] [SWS\_PHM\_00215] [\[SWS\\_PHM\\_00216\]](#page-37-0) [\[SWS\\_PHM\\_00217\]](#page-37-1) [\[SWS\\_PHM\\_00218\]](#page-38-0) [\[SWS\\_PHM\\_00219\]](#page-36-1) [\[SWS\\_PHM\\_00220\]](#page-38-1) [\[SWS\\_PHM\\_00221\]](#page-38-2) [\[SWS\\_PHM\\_00222\]](#page-38-3) [\[SWS\\_PHM\\_00223\]](#page-38-4) [\[SWS\\_PHM\\_00224\]](#page-38-5) [\[SWS\\_PHM\\_00225\]](#page-39-0) [\[SWS\\_PHM\\_00226\]](#page-39-1)

<span id="page-89-2"></span>**E.1.1 Added Traceables in R21-11**

items do not appear as hyperlinks in the document.

4

**Number Heading**

[\[SWS\\_PHM\\_00240\]](#page-29-1) Supervisions on termination of process

[\[SWS\\_PHM\\_00241\]](#page-29-2) Supervisions on Start of Process [\[SWS\\_PHM\\_00242\]](#page-30-0) Supervisions on Restart of Process

[\[SWS\\_PHM\\_00244\]](#page-29-3) NoSupervision on Start of Process

Management

[\[SWS\\_PHM\\_00245\]](#page-30-2) Continuation of NoSupervision (Supervision Exclusion)

[\[SWS\\_PHM\\_00101\]](#page-43-1) Notification to State Management due to Supervision failure [\[SWS\\_PHM\\_00104\]](#page-43-3) Reaction on timeout for notification to State Management

[\[SWS\\_PHM\\_01005\]](#page-48-3) Namespace of generated header files for a Supervised Entity [\[SWS\\_PHM\\_01113\]](#page-49-3) Namespace of generated header files for a Health Channel

**Table E.1: Added Traceables in R21-11**

Recovery Action for Failures in Execution Management or State

5

91 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[\[SWS\\_PHM\\_00243\]](#page-30-1) Continuation of Supervisions

<span id="page-90-0"></span>**E.1.2 Changed Traceables in R21-11**

**Number Heading**

[\[SWS\\_PHM\\_00227\]](#page-39-2) [\[SWS\\_PHM\\_00228\]](#page-39-3) [\[SWS\\_PHM\\_00229\]](#page-39-4) [\[SWS\\_PHM\\_00230\]](#page-40-0) [\[SWS\\_PHM\\_00231\]](#page-40-1) [\[SWS\\_PHM\\_00232\]](#page-40-2) [\[SWS\\_PHM\\_00233\]](#page-40-3) [\[SWS\\_PHM\\_00234\]](#page-40-4) [SWS\_PHM\_00235] [SWS\_PHM\_00236] [\[SWS\\_PHM\\_00237\]](#page-41-1) [\[SWS\\_PHM\\_00238\]](#page-41-2) [\[SWS\\_PHM\\_00239\]](#page-41-3)

[\[SWS\\_PHM\\_01240\]](#page-68-4) [\[SWS\\_PHM\\_01241\]](#page-70-2)

[\[SWS\\_PHM\\_00105\]](#page-44-3)

[\[SWS\\_PHM\\_01127\]](#page-58-2) [\[SWS\\_PHM\\_01128\]](#page-60-2) [\[SWS\\_PHM\\_01132\]](#page-54-3) [SWS\_PHM\_01136]

4

**Number Heading**

[SWS\_PHM\_01227] Consistency of Checkpoint Identifier

[\[SWS\\_PHM\\_01328\]](#page-28-3) Consistency of Health Status Identifier

<span id="page-91-0"></span>**E.1.3 Deleted Traceables in R21-11**

[SWS\_PHM\_00321] Underlying data types

[SWS\_PHM\_00458] Creation of PHM service interface

**Number Heading**

[SWS\_PHM\_01010] PHM Class

[\[SWS\\_PHM\\_01329\]](#page-28-4) Reporting of undefined Health Status Identifier [\[SWS\\_PHM\\_01330\]](#page-28-2) Restricted access on reporting of Health Status

[SWS\_PHM\_00103] Timeout Monitoring for notification to State Management

**Table E.2: Changed Traceables in R21-11**

5

92 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[SWS\_PHM\_01228] Reporting of undefined Checkpoint Identifier [\[SWS\\_PHM\\_01229\]](#page-23-0) Restricted access on reporting of Checkpoints

[\[SWS\\_PHM\\_01137\]](#page-53-3) [\[SWS\\_PHM\\_01142\]](#page-63-2) [\[SWS\\_PHM\\_01143\]](#page-64-4) [SWS\_PHM\_01146] [\[SWS\\_PHM\\_01149\]](#page-62-1) [\[SWS\\_PHM\\_01150\]](#page-62-2) [\[SWS\\_PHM\\_01151\]](#page-62-3) [\[SWS\\_PHM\\_01152\]](#page-62-4) [\[SWS\\_PHM\\_01212\]](#page-57-3) [\[SWS\\_PHM\\_01213\]](#page-58-4) [\[SWS\\_PHM\\_01214\]](#page-57-4) [\[SWS\\_PHM\\_01215\]](#page-59-2) [\[SWS\\_PHM\\_01222\]](#page-59-4) [\[SWS\\_PHM\\_01223\]](#page-61-3) [\[SWS\\_PHM\\_01224\]](#page-60-4) [\[SWS\\_PHM\\_01225\]](#page-61-4)

[\[SWS\\_PHM\\_01233\]](#page-65-1) [\[SWS\\_PHM\\_01234\]](#page-65-2) [\[SWS\\_PHM\\_01235\]](#page-65-3) [\[SWS\\_PHM\\_01236\]](#page-66-3) [\[SWS\\_PHM\\_01238\]](#page-67-2)

4

[SWS\_PHM\_01124] Copy constructor for the use by SupervisedEntity and by HealthChannel

**Table E.3: Deleted Traceables in R21-11**

<span id="page-92-0"></span>**E.2 Change History of this document according to AUTOSAR Re-**

5

93 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[SWS\_PHM\_01125] The Platform Health Management shall provide a protected method ReportCheckpoint, provided by PHM

[SWS\_PHM\_01126] The Platform Health Management shall provide a protected method ReportHealthStatus, provided by PHM

**Number Heading**

[SWS\_PHM\_01134] [SWS\_PHM\_01135]

**lease R22-11**

**Number Heading**

[\[SWS\\_PHM\\_01242\]](#page-69-3) [\[SWS\\_PHM\\_01243\]](#page-69-4) [\[SWS\\_PHM\\_01244\]](#page-69-5) [\[SWS\\_PHM\\_01245\]](#page-70-3) [\[SWS\\_PHM\\_01246\]](#page-71-3) [\[SWS\\_PHM\\_01247\]](#page-71-4) [\[SWS\\_PHM\\_01248\]](#page-71-5) [\[SWS\\_PHM\\_01249\]](#page-72-2) [\[SWS\\_PHM\\_01250\]](#page-72-3) [\[SWS\\_PHM\\_01251\]](#page-68-5)

<span id="page-92-1"></span>**E.2.1 Added Traceables in R22-11**

[\[SWS\\_PHM\\_01252\]](#page-47-6) Handling of Watchdog after Startup

[SWS\_PHM\_01013] Header file existence [SWS\_PHM\_01018] Header file namespace

[SWS\_PHM\_01101] Folder structure for header files

[SWS\_PHM\_01131] Identifier Identifier Class Template

[SWS\_PHM\_01116] Definition of an identifier for a Supervised Entity [SWS\_PHM\_01120] Definition of an identifier for a Health Channel

[SWS\_PHM\_01121] Definition of an identifier for a Health Channel Prototype

[SWS\_PHM\_01133] Definition of an identifier for a Supervised Entity Prototype

[SWS\_PHM\_01160] Restricted access on GetLocalSupervisionsStatus [SWS\_PHM\_01161] Restricted access on GetGlobalSupervisionStatus

4

[\[SWS\\_PHM\\_01332\]](#page-24-2) Checkpoints corresponding to Alive Supervision before kRunning

[\[SWS\\_PHM\\_01338\]](#page-26-4) Avoid redundant Monitoring of Termination for Self-Terminating Process

[\[SWS\\_PHM\\_01341\]](#page-23-1) Reporting of Supervision Checkpoint mapped to No Supervision provision

[\[SWS\\_PHM\\_01335\]](#page-25-1) Stopping of Alive Supervision for Self-Terminating Process [\[SWS\\_PHM\\_01336\]](#page-26-2) Timeout monitoring for termination of Self-Terminating Process

[\[SWS\\_PHM\\_01343\]](#page-31-3) States of state machine for Elementary Supervision Status [\[SWS\\_PHM\\_01344\]](#page-32-0) Initialization of state machine for Elementary Supervision Status

[\[SWS\\_PHM\\_01346\]](#page-32-2) Switch Elementary Supervision Status from kOK to kEXPIRED [\[SWS\\_PHM\\_01347\]](#page-33-1) Switch Elementary Supervision Status from kOK to kFAILED

[\[SWS\\_PHM\\_01349\]](#page-33-3) Switch Elementary Supervision Status from kFAILED to kOK

[\[SWS\\_PHM\\_01353\]](#page-34-1) Keep Elementary Supervision Status kDEACTIVATED

[\[SWS\\_PHM\\_01356\]](#page-35-1) Keep Elementary Supervision Status kEXPIRED

[\[SWS\\_PHM\\_01350\]](#page-33-4) Switch Elementary Supervision Status from kFAILED to kEXPIRED [\[SWS\\_PHM\\_01351\]](#page-33-0) Switch Elementary Supervision Status from kOK to kDEACTIVATED [\[SWS\\_PHM\\_01352\]](#page-34-0) Switch Elementary Supervision Status from kFAILED to kDEACTIVATED

[\[SWS\\_PHM\\_01354\]](#page-34-2) Switch Elementary Supervision Status from kDEACTIVATED to kOK

[\[SWS\\_PHM\\_01355\]](#page-35-0) Switch Elementary Supervision Status from kEXPIRED to kDEACTIVATED

[\[SWS\\_PHM\\_01357\]](#page-35-2) Switch Elementary Supervision Status from kDEACTIVATED to kEXPIRED

**Table E.4: Added Traceables in R22-11**

94 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[\[SWS\\_PHM\\_01337\]](#page-26-3) Unintended termination of Self-Terminating Process

[\[SWS\\_PHM\\_01339\]](#page-23-2) Reporting access violation w.r.t. checkpoints to IdsM

[\[SWS\\_PHM\\_01342\]](#page-31-2) Tracking of Elementary Supervision Status

[\[SWS\\_PHM\\_01345\]](#page-32-1) Keep Elementary Supervision Status kOK

[\[SWS\\_PHM\\_01348\]](#page-33-2) Keep Elementary Supervision Status kFAILED

**Number Heading**

[\[SWS\\_PHM\\_01358\]](#page-53-4)

[\[SWS\\_PHM\\_01253\]](#page-47-4) Termination of Supervisions at SIGTERM [\[SWS\\_PHM\\_01254\]](#page-47-5) Global Supervision Status at SIGTERM

[\[SWS\\_PHM\\_01333\]](#page-24-3) Termination of Supervised Processes

[\[SWS\\_PHM\\_01331\]](#page-24-1) Start of Alive Supervision

[\[SWS\\_PHM\\_01334\]](#page-25-2) Time Source for Supervisions

<span id="page-94-0"></span>**E.2.2 Changed Traceables in R22-11**

[\[SWS\\_PHM\\_00101\]](#page-43-1) Notification to State Management due to Supervision failure

[\[SWS\\_PHM\\_00106\]](#page-44-4) Recovery Action for Failures in Execution or State Management

[\[SWS\\_PHM\\_00220\]](#page-38-1) Switch Global Supervision Status from kDEACTIVATED to kOK

[\[SWS\\_PHM\\_00222\]](#page-38-3) Switch Global Supervision Status from kOK to kDEACTIVATED

[\[SWS\\_PHM\\_00223\]](#page-38-4) Switch Global Supervision Status from kOK to kFAILED

[\[SWS\\_PHM\\_00225\]](#page-39-0) Switch Global Supervision Status from kOK to kSTOPPED

[\[SWS\\_PHM\\_00227\]](#page-39-2) Switch Global Supervision Status from kFAILED to kOK

[\[SWS\\_PHM\\_00228\]](#page-39-3) Switch Global Supervision Status from kFAILED to kEXPIRED [\[SWS\\_PHM\\_00229\]](#page-39-4) Switch Global Supervision Status from kFAILED to kSTOPPED

[\[SWS\\_PHM\\_00231\]](#page-40-1) Switch Global Supervision Status from kEXPIRED to kSTOPPED

**Table E.5: Changed Traceables in R22-11**

95 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[\[SWS\\_PHM\\_00233\]](#page-40-3) Switch Global Supervision Status from kEXPIRED to kOK [\[SWS\\_PHM\\_00234\]](#page-40-4) Switch Global Supervision Status from kEXPIRED to kFAILED [\[SWS\\_PHM\\_00237\]](#page-41-1) Switch Global Supervision Status from kDEACTIVATED to kFAILED [\[SWS\\_PHM\\_00238\]](#page-41-2) Switch Global Supervision Status from kDEACTIVATED to kEXPIRED [\[SWS\\_PHM\\_00239\]](#page-41-3) Switch Global Supervision Status from kDEACTIVATED to kSTOPPED

[\[SWS\\_PHM\\_00216\]](#page-37-0) States of the state machine for Global Supervision Status [\[SWS\\_PHM\\_00217\]](#page-37-1) One Global Supervision Status per Global Supervision

Management

[\[SWS\\_PHM\\_00218\]](#page-38-0) Initialization of Global Supervision Status

[\[SWS\\_PHM\\_00221\]](#page-38-2) Keep Global Supervision Status kOK

supervision

[\[SWS\\_PHM\\_00226\]](#page-39-1) Keep Global Supervision Status kFAILED

[\[SWS\\_PHM\\_00230\]](#page-40-0) Keep Global Supervision Status kEXPIRED

[\[SWS\\_PHM\\_00232\]](#page-40-2) Keep Global Supervision Status kSTOPPED

[\[SWS\\_PHM\\_00424\]](#page-51-2) Enumeration for [Supervised Entity](#page-9-1)

[\[SWS\\_PHM\\_01229\]](#page-23-0) Restricted access on reporting of Checkpoints

Recovery Action for Failures in Execution Management or State

Switch Global Supervision Status from kOK to kEXPIRED for SM/EM/OS

**Number Heading**

[\[SWS\\_PHM\\_00105\]](#page-44-3)

[\[SWS\\_PHM\\_00224\]](#page-38-5)

[\[SWS\\_PHM\\_00457\]](#page-59-3) [\[SWS\\_PHM\\_01123\]](#page-57-2) [\[SWS\\_PHM\\_01137\]](#page-53-3)

[\[SWS\\_PHM\\_01240\]](#page-68-4) [\[SWS\\_PHM\\_01241\]](#page-70-2)

<span id="page-95-0"></span>**E.2.3 Deleted Traceables in R22-11**

[SWS\_PHM\_01227] Consistency of Checkpoint Identifier

[SWS\_PHM\_01228] Reporting of undefined Checkpoint Identifier

**Table E.6: Deleted Traceables in R22-11**

96 of 96 Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

**Number Heading**

[SWS\_PHM\_00201] [SWS\_PHM\_00202] [SWS\_PHM\_00203] [SWS\_PHM\_00204] [SWS\_PHM\_00205] [SWS\_PHM\_00206] [SWS\_PHM\_00207] [SWS\_PHM\_00208] [SWS\_PHM\_00209] [SWS\_PHM\_00210] [SWS\_PHM\_00211] [SWS\_PHM\_00212] [SWS\_PHM\_00213] [SWS\_PHM\_00214] [SWS\_PHM\_00215] [SWS\_PHM\_00235] [SWS\_PHM\_00236] [SWS\_PHM\_01136] [SWS\_PHM\_01146]