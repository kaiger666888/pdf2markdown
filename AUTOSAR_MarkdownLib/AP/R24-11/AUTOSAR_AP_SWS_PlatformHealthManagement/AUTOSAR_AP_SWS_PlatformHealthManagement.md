• Removed Health Channels from

• Set SupervisedEntity class and RecoveryAction APIs to final

safety information on APIs

• Update of threadsafety and exception

• Introduction of violation messages to ReportCheckpoint() and constructors

• Addition of thread safety information to

• Addition of explanations and examples

• Renaming of PHM security event

• Added "k" prefix to enum TypeOfSupervision

specification

PHM APIs

• Changed return type of RecoveryHandler API to

ara::core::Future

<span id="page-0-0"></span>**Document Title** Specification of Platform Health

**Document Change History**

5

1 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 851

Management

• Replaced Local Supervision with

• Rework of state machine for Global

GetGlobalSupervisionStatus() from

• Introduction of PhmErrorDomain functions and PhmException

• Specification of Start and Stop of

• Health Channels are set to obsolete

• Removed retry after failed notification to

• Removed GetLocalSupervisionStatus() and GetGlobalSupervisionStatus() APIs

• Added Determination of Supervision

• Added Mode Dependent Configuration

• Alignment of Enumeration Literal Indices of SupervisionStatus with Classic

from SupervisedEntity class

Status from Foundation SWS\_HealthMonitoring

Platform WdgM types

• Introduction of PhmErrorDomain

• Introduction of WatchdogInterface

Concept

5

2 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

Elementary Supervision

Supervision Status

class RecoveryAction

• Removed API

Supervisions

State Management

4

AUTOSAR Release Management

AUTOSAR Release Management

2022-11-24 R22-11

2021-11-25 R21-11

• Changed role of PHM to a monitor who notifies State Management, thus rework

• Moving specification of Health Channel Supervision from Foundation to Adaptive

• Reintroduced Enum for Checkpoints and

• Added recovery action via application

• Usage of ara::core types in PHM

• Set data types to uint32\_t by default

• Editorial rework of chapters 7 and 8

• Changed Document Status from Final to

• Modified the API for Supervised Entity

• Modified the interface with the Execution

• Described the interfaces with functional clusters execution management and

• Integration of Identity and Access

of logic and interfaces.

Management for PHM

Platform

APIs

published

Manager

• Initial release

3 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

and Health Channel

state management

Health Status

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other Functional Clusters](#page-13-0) 14

[6 Requirements Tracing](#page-16-0) 17

[7 Functional specification](#page-19-0) 20

[7.1 General description](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2 Supervision of Supervised Entities](#page-19-2) . . . . . . . . . . . . . . . . . . . . 20 [7.2.1 Start and Stop of Supervisions](#page-23-0) . . . . . . . . . . . . . . . . . 24 [7.2.1.1 Stopping of Alive Supervision for Self Terminating](#page-24-0)

[7.2.2 Supervision of processes started before Platform Health](#page-26-0)

[7.3 Supervision Modes](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.3.1 Effect of changing Mode](#page-26-2) . . . . . . . . . . . . . . . . . . . . 27 [7.4 Determination of Supervision Status](#page-29-0) . . . . . . . . . . . . . . . . . . . 30 [7.4.1 Determination of Elementary Supervision Status](#page-29-1) . . . . . . . 30 [7.4.2 Determination of Global Supervision Status](#page-35-0) . . . . . . . . . . 36 [7.5 Recovery actions](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.5.1 Notificaton to State Management](#page-44-0) . . . . . . . . . . . . . . . . 45 [7.5.2 Handling of Hardware Watchdog](#page-45-0) . . . . . . . . . . . . . . . . 46 [7.5.3 Configuration Parameters](#page-46-0) . . . . . . . . . . . . . . . . . . . . 47 [7.6 Multiple processes and multiple instances](#page-47-0) . . . . . . . . . . . . . . . . 48 [7.7 Functional cluster life-cycle](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.7.1 Startup](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.7.2 Shutdown](#page-48-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.7.2.1 Handling of watchdog during shutdown](#page-48-3) . . . . . . . . 49

[7.8 Reporting](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.8.1 Security Events](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.8.2 Log Messages](#page-50-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.8.3 Violation Messages](#page-50-3) . . . . . . . . . . . . . . . . . . . . . . . 51

5 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

[Process](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . 25

[Management](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . 11 [3.2 Further applicable specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Known limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . 13

[5.1 Provided Interfaces](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.2 Required Interfaces](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.3 Additional dependencies on Execution Management](#page-15-0) . . . . . . . . . . 16

**Contents**

[8 API specification](#page-52-0) 53

[8.1.1.1 ara::phm::supervised\\_entities::{<hierarchical-](#page-53-2)

[8.2 Header: ara/phm/phm\\_error\\_domain.h](#page-55-0) . . . . . . . . . . . . . . . . . . 56 [8.2.1 Non-Member Types](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . 56 [8.2.1.1 Enumeration: PhmErrc](#page-55-2) . . . . . . . . . . . . . . . . . 56 [8.2.2 Non-Member Functions](#page-56-0) . . . . . . . . . . . . . . . . . . . . . 57 [8.2.2.1 Other](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [8.2.3 Class: PhmErrorDomain](#page-57-0) . . . . . . . . . . . . . . . . . . . . 58 [8.2.3.1 Public Member Types](#page-57-1) . . . . . . . . . . . . . . . . . 58 [8.2.3.2 Public Member Functions](#page-58-0) . . . . . . . . . . . . . . . 59 [8.2.4 Class: PhmException](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . 61 [8.2.4.1 Public Member Functions](#page-61-0) . . . . . . . . . . . . . . . 62

[8.3 Header: ara/phm/recovery\\_action.h](#page-61-1) . . . . . . . . . . . . . . . . . . . . 62 [8.3.1 Non-Member Types](#page-61-2) . . . . . . . . . . . . . . . . . . . . . . . 62 [8.3.1.1 Enumeration: TypeOfSupervision](#page-61-3) . . . . . . . . . . . 62 [8.3.2 Class: RecoveryAction](#page-62-0) . . . . . . . . . . . . . . . . . . . . . 63 [8.3.2.1 Public Member Functions](#page-62-1) . . . . . . . . . . . . . . . 63

[8.4 Header: ara/phm/supervised\\_entity.h](#page-68-0) . . . . . . . . . . . . . . . . . . . 69 [8.4.1 Non-Member Types](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . 69 [8.4.1.1 Enumeration: ElementarySupervisionStatus](#page-68-2) . . . . . 69 [8.4.1.2 Enumeration: GlobalSupervisionStatus](#page-68-3) . . . . . . . . 69 [8.4.2 Class: SupervisedEntity](#page-69-0) . . . . . . . . . . . . . . . . . . . . . 70 [8.4.2.1 Public Member Functions](#page-70-0) . . . . . . . . . . . . . . . 71

[9 Service Interfaces](#page-74-0) 75

[10 Configuration](#page-75-0) 76

[A Mentioned Manifest Elements](#page-76-0) 77

[B Demands and constraints on Base Software \(normative\)](#page-86-0) 87

[C Platform Extension API \(normative\)](#page-87-0) 88

6 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

[C.1 Header: apext/phm/watchdog\\_interface.h](#page-87-1) . . . . . . . . . . . . . . . . 88 [C.1.1 Class: WatchdogInterface](#page-87-2) . . . . . . . . . . . . . . . . . . . . 88 [C.1.1.1 Public Member Functions](#page-87-3) . . . . . . . . . . . . . . . 88

[10.1 Default Values](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [10.2 Semantic Constraints](#page-75-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76

[directory-path-lower>}/{<phmssi-sn>}.h](#page-53-0) . . . . . . . . . . . . . . . . . . 54 [8.1.1 Namespaces](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 54

[8.1.2 Non-Member Types](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . 55 [8.1.2.1 Enumeration: {<phmssi-sn>}](#page-54-1) . . . . . . . . . . . . . 55 [8.1.3 Global Variables](#page-54-2) . . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.1.3.1 {<symbol-phm-checkpoint>}](#page-54-3) . . . . . . . . . . . . . . 55

[namespace-list-lower-skeleton>}](#page-53-2) . . . . . . . . . . . 54

[8.1 Header: ara/phm/supervised\\_entities/{<si-namespace-derived-](#page-53-0)

[D Not implemented requirements](#page-89-0) 90

[E Change History of AUTOSAR traceable items](#page-90-0) 91

[lease R21-11](#page-90-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [E.1.1 Added Specification Items in R21-11](#page-90-2) . . . . . . . . . . . . . . 91 [E.1.2 Changed Specification Items in R21-11](#page-91-0) . . . . . . . . . . . . 92 [E.1.3 Deleted Specification Items in R21-11](#page-92-0) . . . . . . . . . . . . . 93

[lease R22-11](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [E.2.1 Added Specification Items in R22-11](#page-93-1) . . . . . . . . . . . . . . 94 [E.2.2 Changed Specification Items in R22-11](#page-95-0) . . . . . . . . . . . . 96 [E.2.3 Deleted Specification Items in R22-11](#page-96-0) . . . . . . . . . . . . . 97

[lease R23-11](#page-96-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [E.3.1 Added Specification Items in R23-11](#page-96-2) . . . . . . . . . . . . . . 97 [E.3.2 Changed Specification Items in R23-11](#page-97-0) . . . . . . . . . . . . 98 [E.3.3 Deleted Specification Items in R23-11](#page-97-1) . . . . . . . . . . . . . 98

[lease R24-11](#page-97-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 98 [E.4.1 Added Specification Items in R24-11](#page-97-3) . . . . . . . . . . . . . . 98 [E.4.2 Changed Specification Items in R24-11](#page-98-0) . . . . . . . . . . . . 99 [E.4.3 Deleted Specification Items in R24-11](#page-99-0) . . . . . . . . . . . . . 100 [E.4.4 Added Constraints in R24-11](#page-100-0) . . . . . . . . . . . . . . . . . . 101 [E.4.5 Changed Constraints in R24-11](#page-100-1) . . . . . . . . . . . . . . . . 101 [E.4.6 Deleted Constraints in R24-11](#page-100-2) . . . . . . . . . . . . . . . . . 101

[E.1 Traceable item history of this document according to AUTOSAR Re-](#page-90-1)

[E.2 Traceable item history of this document according to AUTOSAR Re-](#page-93-0)

[E.3 Traceable item history of this document according to AUTOSAR Re-](#page-96-1)

[E.4 Traceable item history of this document according to AUTOSAR Re-](#page-97-2)

7 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

<span id="page-7-0"></span>**1 Introduction and functional overview**

functional cluster within the Adaptive Platform [\[1\]](#page-10-3).

relevant requirements from this standard.

RS Health Monitoring] and [\[4,](#page-10-6) ASWS Health Monitoring].

Management].

This document is the software specification of the [Platform Health Management](#page-9-0)

The specification implements the requirements specified in [\[2,](#page-10-4) RS Platform Health

It also implements the general functionality described in the Foundation documents [\[3,](#page-10-5)

[Health Monitoring](#page-9-1) is required by [\[5,](#page-10-7) ISO 26262:2018] (under the terms control flow monitoring, external monitoring facility, watchdog, logical monitoring, temporal monitoring, program sequence monitoring) and this specification is supposed to address all

8 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

**Acronym: Description:**

SE Supervised Entity

**Acronym: Description:**

<span id="page-8-1"></span>AUTOSAR Adaptive

<span id="page-8-6"></span>Elementary Supervision

Platform

Status

The glossary below includes acronyms and abbreviations that are only relevant within

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

<span id="page-8-3"></span>Alive Supervision Mechanism to check the timing constraints of cyclic

[Adaptive Platform](#page-8-1)

<span id="page-8-2"></span>Checkpoint A point in the control flow of a [Supervised Entity](#page-9-2)

<span id="page-8-7"></span>Daisy chaining Chaining multiple instances of [Health Monitoring](#page-9-1)

<span id="page-8-4"></span>Deadline Supervision Mechanism to check that the timing constraints for

limits.

<span id="page-8-5"></span>Function Group A [Function Group](#page-8-5) is a set of coherent

see [\[6\]](#page-10-8) AUTOSAR Glossary

where the activity is reported.

min and max limits. ara::com Communication middleware for the [AUTOSAR](#page-8-1)

[Supervised Entitys](#page-9-2) to be within the configured

execution of the transition from a Deadline Start [Checkpoint](#page-8-2) to a corresponding Deadline End [Checkpoint](#page-8-2) are within the configured min and max

Status that represents the current state of an [Alive](#page-8-3)

[Processes](#page-9-4), which need to be controlled consistently. Depending on the state of the [Function Group](#page-8-5), [Processes](#page-9-4) are started or terminated. Function

[Supervision](#page-8-3), [Deadline Supervision](#page-8-4) or [Logical Supervision](#page-9-3), based on the evaluation

(correct/incorrect) of the supervision.

Groups and their state are controlled by StateManagement, see [\[7\]](#page-10-9) for more details.

5

9 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

this specification. A general list of acronyms and abbreviations is available in [\[6\]](#page-10-8).

E2E AUTOSAR End to End communication protection

mechanism

PHM Platform Health Management

the current status of a set of (functionally coherent)

user level Applications. The set of [Function](#page-8-5) [Groups](#page-8-5) and their [Function Group States](#page-9-5) is machine specific and are configured in the Machine

[Supervision Status](#page-8-6) of a set of supervisions

the software ([Supervised Entity](#page-9-2) or set of Supervised Entities) is executed in the sequence defined by the programmer (by the developed code).

[Health Monitoring](#page-9-1) for the Adaptive Platform

included in the supervision. A [Supervised Entity](#page-9-2) denotes a collection of [Checkpoints](#page-8-2) within the

[SwComponentType](#page-84-0) can include zero, one or more Supervised Entities. A [Supervised Entity](#page-9-2) may be instantiated multiple times, in which case each

[Supervised Entity](#page-9-2) Instances are to be monitored

Supervision parameters differ from one mode to other as the behavior (timing or sequence) of [Supervised](#page-9-2) [Entity](#page-9-2) changes from one mode to other. Modes are

with a specific set of configuration parameters.

mutually exclusive. A mode can be "Normal",

corresponding [SwComponentType](#page-84-0). A

instance is independently supervised.

Manifest. See [\[7\]](#page-10-9) for more details.

within a [Function Group](#page-8-5).

<span id="page-9-3"></span><span id="page-9-1"></span>Health Monitoring Supervision of the software behaviour for correct timing and sequence. Logical Supervision Kind of online supervision of software that checks if

<span id="page-9-4"></span><span id="page-9-2"></span>Process [Process](#page-9-4) is a loaded instance of an executable to be executed on a machine. Supervised Entity A whole or part of a [SwComponentType](#page-84-0) which is

<span id="page-9-6"></span>Supervision Mode State of a machine or [Function Group](#page-8-5) in which

"Degradation".

**Table 2.2: Technical terms used in the Scope of this Document**

10 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

<span id="page-9-5"></span>4 Function Group State The element of State Management that characterizes

<span id="page-9-7"></span>Global Supervision Status Status that summarizes the [Elementary](#page-8-6)

<span id="page-9-0"></span>Platform Health Management

<span id="page-10-0"></span>**3 Related documentation**

<span id="page-10-3"></span>[1] Explanation of Adaptive Platform Design AUTOSAR\_AP\_EXP\_PlatformDesign

<span id="page-10-5"></span>[3] Requirements on Health Monitoring

<span id="page-10-6"></span>[4] Specification of Health Monitoring

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_AP\_SWS\_Core

<span id="page-10-14"></span>[12] Specification of Manifest

cluster.

<span id="page-10-9"></span>[7] Specification of State Management

<span id="page-10-10"></span>[8] Specification of Adaptive Platform Core

<span id="page-10-11"></span>[9] Specification of Execution Management

AUTOSAR\_AP\_EXP\_SWArchitecture

<https://www.iso.org>

<span id="page-10-8"></span>[6] Glossary

AUTOSAR\_FO\_RS\_HealthMonitoring

AUTOSAR\_FO\_ASWS\_HealthMonitoring

AUTOSAR\_AP\_SWS\_StateManagement

AUTOSAR\_AP\_SWS\_ExecutionManagement

AUTOSAR\_AP\_TPS\_ManifestSpecification

<span id="page-10-15"></span>[13] Guidelines for using Adaptive Platform interfaces AUTOSAR\_AP\_EXP\_InterfacesGuidelines

<span id="page-10-2"></span>**3.2 Further applicable specification**

<span id="page-10-12"></span>[10] Explanation of Adaptive Platform Software Architecture

AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

<span id="page-10-13"></span>[11] Specification of Intrusion Detection System Manager for Adaptive Platform

AUTOSAR provides a core specification [\[8\]](#page-10-10) which is also applicable for this functional cluster. The chapter "General requirements for all Functional Clusters" of [\[8\]](#page-10-10) shall be considered an additional and required specification for implementing this functional

11 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

<span id="page-10-4"></span>[2] Requirements on Platform Health Management AUTOSAR\_AP\_RS\_PlatformHealthManagement

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-10-7"></span>[5] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

<span id="page-11-0"></span>**4 Constraints and assumptions**

ported in this document release.

• [Daisy chaining](#page-8-7) (i.e. forwarding Supervision Status or [Checkpoint](#page-8-2) information to an entity external to PHM or another PHM instance) is currently not sup-

• The configuration attribute for the alive notification cycle time (with respect to PHM sending AliveNotification to watchdog interface) is not specified for this re-

• A change in the value of Supervision (Alive/Deadline/Logical) configuration parameters between two [Function Group States](#page-9-5) wherein the process being supervised continues to execute on switching between these states is not considered. The Supervision continues as per configuration in the [Supervision](#page-9-6)

• Similar to above limitation, dynamic change between Supervision exclusion (disable) and Supervision inclusion (enable) on [Function Group State](#page-9-5) change wherein the process under consideration continues to execute on change in [Function Group State](#page-9-5) is not supported. Supervision exclusion or inclusion can be applied starting with the [Function Group State](#page-9-5) in which execution of the process begins and the same is applied until termination of the process.

• Currently specified mechanism of Notifying State Management on [Global Su](#page-9-7)[pervision Status](#page-9-7) reaching state [kStopped](#page-69-1) is insufficient in case of multiple failures. It could happen that the [Global Supervision Status](#page-9-7) remains in state [kStopped](#page-69-1) without further notification to State Management about succes-

• "PowerMode" dependent Supervision configuration is not supported in this re-

• Supervision is not supported for non-reporting processes (for information regarding what is a non-reporting process, please refer [\[9\]](#page-10-11)). Rationale: Supervision depends on process states. Non-reporting process is not expected to report its Execution State to Execution Management. Hence, [Platform Health Man](#page-9-0)[agement](#page-9-0) cannot be informed about the necessary process states by Execution

• Handling of multiple hardware watchdog instances is up to implementation and

• State machine of [Elementary Supervision Status](#page-8-6) is not specified for inter process supervisions (inter process [Deadline Supervision](#page-8-4) and [Logical](#page-9-3)

12 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

• Interface with the Diagnostic Manager is not specified in this release.

[Mode](#page-9-6) corresponding to old [Function Group State](#page-9-5).

sive failures. Thereby the recovery might be hindered.

lease. See [\[7\]](#page-10-9) for information on "PowerMode".

not standardized in the specification.

[Supervision](#page-9-3)) in this release.

<span id="page-11-1"></span>**4.1 Known limitations**

lease.

Management.

<span id="page-12-0"></span>**4.2 Applicability to car domains**

13 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

No restriction

<span id="page-13-0"></span>**5 Dependencies to other Functional Clusters**

of the overall AUTOSAR Adaptive Platform is provided in [\[10\]](#page-10-12).

«aapFunctionalClust... Execution Management daemon-based

> «use» «aapRequiredPort»

<span id="page-13-1"></span>**5.1 Provided Interfaces**

cluster towards other functional clusters.

«aapFunctionalClust... State Management daemon-based

> «use» «aapRequiredPort»

*Interface Functional Cluster Purpose*

+ ReportCheckpoint()

<span id="page-13-2"></span>daemon-based

**ters**

tive Platform.

This chapter defines the dependencies of this functional cluster to other functional clusters. AUTOSAR decided not to standardize interfaces which are exclusively used between functional clusters to allow efficient implementations which might depend e.g., on the used operating system. The goal of this chapter is to provide an informative guideline for the interactions between functional clusters without specifying syntactical details. This ensures compatibility between documents specifying different functional clusters and supports parallel implementation of different functional clusters. Details of internal interfaces are up to the platform provider. Additional internal interfaces, parameters, and return values can be added. A detailed technical architecture documentation

This section provides an overview of the public interfaces provided by this functional

«aapFunctionalClust... Diagnostic Management daemon-based

> «use» «aapRequiredPort»

«aapFunctionalClust... Time Synchronization daemon-based

> «use» «aapRequiredPort»

enable supervision of its daemon process(es) by

Platform Health Management.

«aapFunctionalCluster» Platform Health Management

**Figure 5.1: Interfaces provided by Platform Health Management to other Functional Clus-**

Figure [5.1](#page-13-2) shows interfaces provided by Platform Health Management to other Functional Clusters within the AUTOSAR Adaptive Platform. [Table](#page-0-0) [5.1](#page-0-0) provides a complete list of interfaces provided to other Functional Clusters within the AUTOSAR Adap-

[SupervisedEntity](#page-69-2) Diagnostic Management Diagnostic Management should use this interface to

5

14 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

«aapAPI,aapPortInterface» SupervisedEntity

«use» «aapRequiredPort»

«aapFunctionalCluster» Update and Configuration Management daemon-based

enable supervision of its process(es) by Platform

supervision of its process(es) by Platform Health

enable supervision of its daemon process by Platform

This interface should be used to supervise the daemon process(es) of Update and Configuration

> «aapPortInterface,aapAPI» RecoveryAction

«use»

«aapFunctionalCluster» State Management

«aapProvidedPort»

daemon-based

+ Offer() + StopOffer() «aapCallbackMethod» + RecoveryHandler()

4

**Table 5.1: Interfaces provided to other Functional Clusters**

This section provides an overview of the public interfaces required by this functional

«aapFunctionalCluster» Platform Health Management

«aapAPI,aapNativeInterface» ExecutionClient

+ ReportExecutionState(ExecutionState): Result

«aapFunctionalCluster» Execution Management

**Figure 5.2: Interfaces required by Platform Health Management from other Functional**

Figure [5.2](#page-14-1) shows the interfaces required by Platform Health Management from other Functional Clusters within the AUTOSAR Adaptive Platform. [Table](#page-0-0) [5.2](#page-0-0) provides a complete list of required interfaces from other Functional Clusters within the AUTOSAR

15 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

+ Create()

«use» «use»

daemon-based

Execution Management Execution Management shall use this interface to

Management. Time Synchronization Time Synchronization should use this interface to

Management.

Health Management. State Management State Management shall use this interface to enable

Health Management

*Interface Functional Cluster Purpose*

Update and Configuration

Management

<span id="page-14-0"></span>**5.2 Required Interfaces**

cluster from other functional clusters.

«aapAPI,aapNativeInterface» Logger

<span id="page-14-1"></span>«aapFunctionalCluster» Log and Trace

**Clusters**

Adaptive Platform.

daemon-based

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

report the state of its daemon process to Execution

ExecutionClient Platform Health Management uses this interface to

to log standardized messages.

trigger failure recovery.

Management.

Log and Trace Logger Platform Health Management shall use this interface

State Management RecoveryAction Platform Health Management uses this interface to

**Table 5.2: Interfaces required from other Functional Clusters**

The [Platform Health Management](#page-9-0) functional cluster is dependent on the Execu-

Following process state information is needed from Execution Management with re-

• process is about to be informed by Execution Management to terminate.

16 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

<span id="page-15-0"></span>**5.3 Additional dependencies on Execution Management**

*Functional Cluster Interface Purpose*

spect to processes for which supervision is configured:

• process reporting Execution State kRunning,

Execution Management

tion Management Interface [\[9\]](#page-10-11).

• process terminated,

The following tables reference the requirements specified in AUTOSAR RS PlatformHealthManagement [\[2\]](#page-10-4) and AUTOSAR RS HealthMonitoring [\[3\]](#page-10-5) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_PHM\\_01005\]](#page-53-3)

[\[SWS\\_PHM\\_01246\]](#page-58-1)

[\[SWS\\_PHM\\_00424\]](#page-54-4)

[\[SWS\\_PHM\\_01242\]](#page-60-1) [\[SWS\\_PHM\\_01243\]](#page-61-4) [\[SWS\\_PHM\\_01244\]](#page-56-2) [\[SWS\\_PHM\\_01245\]](#page-57-3) [\[SWS\\_PHM\\_01246\]](#page-58-1) [\[SWS\\_PHM\\_01247\]](#page-58-2) [\[SWS\\_PHM\\_01248\]](#page-59-0) [\[SWS\\_PHM\\_01249\]](#page-59-1) [\[SWS\\_PHM\\_01250\]](#page-60-2) [\[SWS\\_PHM\\_01251\]](#page-56-3)

[\[SWS\\_PHM\\_01145\]](#page-64-0) [\[SWS\\_PHM\\_01211\]](#page-72-0)

[\[SWS\\_PHM\\_01141\]](#page-65-0) [\[SWS\\_PHM\\_01142\]](#page-66-0) [\[SWS\\_PHM\\_01143\]](#page-66-1) [\[SWS\\_PHM\\_01144\]](#page-67-0) [\[SWS\\_PHM\\_01149\]](#page-63-0) [\[SWS\\_PHM\\_01151\]](#page-64-1) [\[SWS\\_PHM\\_01214\]](#page-70-1) [\[SWS\\_PHM\\_01215\]](#page-71-0) [\[SWS\\_PHM\\_01243\]](#page-61-4) [\[SWS\\_PHM\\_01244\]](#page-56-2) [\[SWS\\_PHM\\_01247\]](#page-58-2) [\[SWS\\_PHM\\_01248\]](#page-59-0) [\[SWS\\_PHM\\_01249\]](#page-59-1) [\[SWS\\_PHM\\_01251\]](#page-56-3)

[\[SWS\\_PHM\\_01123\]](#page-72-1) [\[SWS\\_PHM\\_01141\]](#page-65-0)

[\[SWS\\_PHM\\_01123\]](#page-72-1) [\[SWS\\_PHM\\_01141\]](#page-65-0)

[\[SWS\\_PHM\\_01253\]](#page-48-4) [\[SWS\\_PHM\\_01254\]](#page-48-5) [\[SWS\\_PHM\\_01331\]](#page-23-1) [\[SWS\\_PHM\\_01332\]](#page-23-2) [\[SWS\\_PHM\\_01333\]](#page-24-1) [\[SWS\\_PHM\\_01335\]](#page-25-0) [\[SWS\\_PHM\\_01336\]](#page-25-1) [\[SWS\\_PHM\\_01337\]](#page-25-2)

[\[SWS\\_PHM\\_01138\]](#page-61-5) [\[SWS\\_PHM\\_01140\]](#page-62-2) [\[SWS\\_PHM\\_01141\]](#page-65-0) [\[SWS\\_PHM\\_01142\]](#page-66-0) [\[SWS\\_PHM\\_01143\]](#page-66-1) [\[SWS\\_PHM\\_01144\]](#page-67-0) [\[SWS\\_PHM\\_01145\]](#page-64-0) [\[SWS\\_PHM\\_01149\]](#page-63-0) [\[SWS\\_PHM\\_01150\]](#page-62-3) [\[SWS\\_PHM\\_01151\]](#page-64-1)

[\[SWS\\_PHM\\_01253\]](#page-48-4) [\[SWS\\_PHM\\_01254\]](#page-48-5)

[\[SWS\\_PHM\\_00104\]](#page-44-1) [\[SWS\\_PHM\\_00105\]](#page-46-1) [\[SWS\\_PHM\\_00106\]](#page-46-2) [\[SWS\\_PHM\\_00107\]](#page-46-3)

[\[SWS\\_PHM\\_01253\]](#page-48-4) [\[SWS\\_PHM\\_01254\]](#page-48-5)

[\[SWS\\_PHM\\_01338\]](#page-26-3)

[\[SWS\\_PHM\\_01152\]](#page-63-1)

requirement this means that this requirement is not fulfilled by this document.

<span id="page-16-9"></span>**[RS\_AP\_00119]** Return values / application errors [\[SWS\\_PHM\\_01240\]](#page-55-3) [\[SWS\\_PHM\\_01241\]](#page-57-2)

<span id="page-16-8"></span>**[RS\_AP\_00127]** Usage of ara::core types [\[SWS\\_PHM\\_00424\]](#page-54-4) [\[SWS\\_PHM\\_01245\]](#page-57-3)

<span id="page-16-10"></span>**[RS\_AP\_00159]** usage of "noexcept" specifier [\[SWS\\_PHM\\_01123\]](#page-72-1) [\[SWS\\_PHM\\_01127\]](#page-73-0)

<span id="page-16-15"></span><span id="page-16-14"></span>**[RS\_AP\_00171]** PortInterfaceMappingViolation [\[SWS\\_PHM\\_01123\]](#page-72-1) [\[SWS\\_PHM\\_01141\]](#page-65-0) **[RS\_AP\_00172]** ProcessMappingViolation [\[SWS\\_PHM\\_01123\]](#page-72-1) [\[SWS\\_PHM\\_01141\]](#page-65-0)

5

17 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

**Requirement Description Satisfied by**

<span id="page-16-7"></span>**[RS\_AP\_00122]** Type names [\[SWS\\_PHM\\_00424\]](#page-54-4)

represent a rich and modern programming environment

<span id="page-16-0"></span>**6 Requirements Tracing**

<span id="page-16-5"></span>**[RS\_AP\_00114]** C++ interface shall be compatible with C++14

<span id="page-16-6"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform shall

<span id="page-16-13"></span>**[RS\_AP\_00170]** InstanceSpecifierMappingIntegrity Violation

<span id="page-16-16"></span>**[RS\_AP\_00173]** InstanceSpecifierAlreadyInUse Violation

<span id="page-16-1"></span>**[RS\_HM\_09125]** Health Monitoring shall provide an

<span id="page-16-11"></span>**[RS\_HM\_09159]** Health Monitoring shall be able to

<span id="page-16-3"></span>**[RS\_HM\_09222]** Health Monitoring shall provide a

<span id="page-16-2"></span>**[RS\_HM\_09226]** Health Monitoring shall be able to

<span id="page-16-4"></span>**[RS\_HM\_09235]** Health Monitoring shall provide a

watchdogs.

Alive Supervision

report supervision errors.

Logical Supervision

Deadline Supervision

wrongly trigger the serviced

destructors

<span id="page-16-12"></span>**[RS\_AP\_00134]** noexcept behavior of class

[\[SWS\\_PHM\\_01137\]](#page-68-4) [\[SWS\\_PHM\\_01358\]](#page-68-5)

[\[SWS\\_PHM\\_00101\]](#page-44-2) [\[SWS\\_PHM\\_00104\]](#page-44-1) [\[SWS\\_PHM\\_00105\]](#page-46-1) [\[SWS\\_PHM\\_00106\]](#page-46-2) [\[SWS\\_PHM\\_00107\]](#page-46-3) [\[SWS\\_PHM\\_01252\]](#page-48-6) [\[SWS\\_PHM\\_01331\]](#page-23-1) [\[SWS\\_PHM\\_01332\]](#page-23-2) [\[SWS\\_PHM\\_01333\]](#page-24-1) [\[SWS\\_PHM\\_01334\]](#page-24-2) [\[SWS\\_PHM\\_01335\]](#page-25-0) [\[SWS\\_PHM\\_01336\]](#page-25-1) [\[SWS\\_PHM\\_01337\]](#page-25-2) [\[SWS\\_PHM\\_01338\]](#page-26-3)

[\[SWS\\_PHM\\_00424\]](#page-54-4) [\[SWS\\_PHM\\_00425\]](#page-54-5) [\[SWS\\_PHM\\_01123\]](#page-72-1) [\[SWS\\_PHM\\_01127\]](#page-73-0) [\[SWS\\_PHM\\_01132\]](#page-69-3) [\[SWS\\_PHM\\_01211\]](#page-72-0) [\[SWS\\_PHM\\_01212\]](#page-70-2) [\[SWS\\_PHM\\_01213\]](#page-71-1) [\[SWS\\_PHM\\_01214\]](#page-70-1) [\[SWS\\_PHM\\_01215\]](#page-71-0) [\[SWS\\_PHM\\_01229\]](#page-22-0) [\[SWS\\_PHM\\_01341\]](#page-22-1)

[\[SWS\\_PHM\\_00240\]](#page-27-0) [\[SWS\\_PHM\\_00241\]](#page-27-1) [\[SWS\\_PHM\\_00242\]](#page-28-0) [\[SWS\\_PHM\\_00243\]](#page-28-1) [\[SWS\\_PHM\\_00244\]](#page-27-2) [\[SWS\\_PHM\\_00245\]](#page-28-2) [\[SWS\\_PHM\\_01351\]](#page-32-0) [\[SWS\\_PHM\\_01352\]](#page-32-1) [\[SWS\\_PHM\\_01353\]](#page-33-0) [\[SWS\\_PHM\\_01354\]](#page-33-1) [\[SWS\\_PHM\\_01355\]](#page-33-2) [\[SWS\\_PHM\\_01356\]](#page-34-0)

[\[SWS\\_PHM\\_00216\]](#page-36-0) [\[SWS\\_PHM\\_00217\]](#page-37-0) [\[SWS\\_PHM\\_00218\]](#page-37-1) [\[SWS\\_PHM\\_00219\]](#page-35-1) [\[SWS\\_PHM\\_00220\]](#page-37-2) [\[SWS\\_PHM\\_00221\]](#page-37-3) [\[SWS\\_PHM\\_00222\]](#page-38-0) [\[SWS\\_PHM\\_00223\]](#page-38-1) [\[SWS\\_PHM\\_00224\]](#page-38-2) [\[SWS\\_PHM\\_00225\]](#page-39-0) [\[SWS\\_PHM\\_00226\]](#page-39-1) [\[SWS\\_PHM\\_00227\]](#page-39-2) [\[SWS\\_PHM\\_00228\]](#page-39-3) [\[SWS\\_PHM\\_00229\]](#page-40-0) [\[SWS\\_PHM\\_00230\]](#page-40-1) [\[SWS\\_PHM\\_00231\]](#page-40-2) [\[SWS\\_PHM\\_00232\]](#page-41-0) [\[SWS\\_PHM\\_00233\]](#page-41-1) [\[SWS\\_PHM\\_00234\]](#page-41-2) [\[SWS\\_PHM\\_00237\]](#page-42-0) [\[SWS\\_PHM\\_00238\]](#page-42-1) [\[SWS\\_PHM\\_00239\]](#page-42-2) [\[SWS\\_PHM\\_01147\]](#page-45-1) [\[SWS\\_PHM\\_01148\]](#page-45-2) [\[SWS\\_PHM\\_01342\]](#page-29-2) [\[SWS\\_PHM\\_01343\]](#page-29-3) [\[SWS\\_PHM\\_01344\]](#page-30-0) [\[SWS\\_PHM\\_01345\]](#page-30-1) [\[SWS\\_PHM\\_01346\]](#page-31-0) [\[SWS\\_PHM\\_01347\]](#page-31-1) [\[SWS\\_PHM\\_01348\]](#page-31-2) [\[SWS\\_PHM\\_01349\]](#page-31-3) [\[SWS\\_PHM\\_01350\]](#page-32-2) [\[SWS\\_PHM\\_01351\]](#page-32-0) [\[SWS\\_PHM\\_01352\]](#page-32-1) [\[SWS\\_PHM\\_01353\]](#page-33-0) [\[SWS\\_PHM\\_01354\]](#page-33-1) [\[SWS\\_PHM\\_01355\]](#page-33-2) [\[SWS\\_PHM\\_01356\]](#page-34-0) [\[SWS\\_PHM\\_01357\]](#page-34-1)

[\[SWS\\_PHM\\_00224\]](#page-38-2) [\[SWS\\_PHM\\_00225\]](#page-39-0) [\[SWS\\_PHM\\_00228\]](#page-39-3) [\[SWS\\_PHM\\_00229\]](#page-40-0) [\[SWS\\_PHM\\_00230\]](#page-40-1) [\[SWS\\_PHM\\_00231\]](#page-40-2) [\[SWS\\_PHM\\_00238\]](#page-42-1) [\[SWS\\_PHM\\_00239\]](#page-42-2)

[\[SWS\\_PHM\\_00105\]](#page-46-1) [\[SWS\\_PHM\\_00106\]](#page-46-2) [\[SWS\\_PHM\\_00107\]](#page-46-3) [\[SWS\\_PHM\\_01252\]](#page-48-6)

[\[SWS\\_PHM\\_01252\]](#page-48-6)

[\[SWS\\_PHM\\_01252\]](#page-48-6)

[\[SWS\\_PHM\\_01252\]](#page-48-6)

4

**Requirement Description Satisfied by**

timeout watchdogs.

window watchdogs.

question-answer watchdogs.

building safety-related systems.

<span id="page-17-9"></span>**[RS\_Ids\_00810]** Basic SW security events [\[SWS\\_PHM\\_01340\]](#page-50-4)

shall provide a standardized C++ interface for the reporting of

shall derive the Supervision Mode from Function Group State(s).

shall determine Supervision status

shall provide configurable delays of

5

18 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

at highest safety integrity level

interface to Supervised Entities informing them about their Supervision State.

<span id="page-17-10"></span>**[RS\_HM\_09237]** Health Monitoring shall provide an

<span id="page-17-6"></span>**[RS\_HM\_09244]** Health Monitoring shall support

<span id="page-17-7"></span>**[RS\_HM\_09245]** Health Monitoring shall support

<span id="page-17-8"></span>**[RS\_HM\_09246]** Health Monitoring shall support

<span id="page-17-1"></span>**[RS\_HM\_09249]** Health Monitoring shall support

<span id="page-17-0"></span>**[RS\_PHM\_00101]** Platform Health Management

<span id="page-17-2"></span>**[RS\_PHM\_00104]** Platform Health Management

<span id="page-17-3"></span>**[RS\_PHM\_00111]** Platform Health Management

<span id="page-17-4"></span>**[RS\_PHM\_00112]** Platform Health Management

<span id="page-17-5"></span>**[RS\_PHM\_00114]** Platform Health Management

error reactions.

Checkpoints.

[\[SWS\\_PHM\\_00101\]](#page-44-2) [\[SWS\\_PHM\\_01147\]](#page-45-1)

[\[SWS\\_PHM\\_01211\]](#page-72-0) [\[SWS\\_PHM\\_01212\]](#page-70-2) [\[SWS\\_PHM\\_01213\]](#page-71-1) [\[SWS\\_PHM\\_01214\]](#page-70-1)

[\[SWS\\_PHM\\_00424\]](#page-54-4) [\[SWS\\_PHM\\_00425\]](#page-54-5)

[\[SWS\\_PHM\\_00105\]](#page-46-1)

[\[SWS\\_PHM\\_00105\]](#page-46-1)

[\[SWS\\_PHM\\_01148\]](#page-45-2)

[\[SWS\\_PHM\\_01229\]](#page-22-0)

[\[SWS\\_PHM\\_01339\]](#page-23-3)

[\[SWS\\_PHM\\_01215\]](#page-71-0)

4

**Requirement Description Satisfied by**

fails then Platform Health

Management shall trigger a watchdog

Management fails then Platform Health Management shall trigger a

notify State Management in case an AUTOSAR Adaptive Platform functional cluster, Adaptive Application or service other than Execution Management and State

<span id="page-18-3"></span>**[RS\_PHM\_00115]** If supervision of State Management

reset.

<span id="page-18-2"></span>**[RS\_PHM\_00117]** Platform Health Management shall

<span id="page-18-0"></span>**[RS\_PHM\_00118]** PHM shall only process a checkpoint

<span id="page-18-1"></span>**[RS\_PHM\_00119]** A security event shall be raised if a

<span id="page-18-6"></span>**[RS\_PHM\_09240]** Platform Health Management

<span id="page-18-5"></span>**[RS\_PHM\_09241]** Health Monitoring shall support

processes.

watchdog reset.

Management fails.

reported from corresponding

checkpoint is reported from a non-corresponding process.

shall support multiple occurrences of the same Supervised Entity.

multiple instances of Checkpoints in a Supervised Entity occurrence.

**Table 6.1: Requirements Tracing**

19 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

<span id="page-18-4"></span>**[RS\_PHM\_00116]** If supervision of Execution

<span id="page-19-0"></span>**7 Functional specification**

The [Platform Health Management](#page-9-0) monitors applications with respect to timing constraints ([Alive Supervision](#page-8-3) and [Deadline Supervision](#page-8-4)) and logical program sequence ([Logical Supervision](#page-9-3)). With the same means, functional clusters like State Management and Execution Management can be monitored. In case of a detected failure, [Platform Health Management](#page-9-0) notifies State Management. As coordinator of the platform, State Management can decide how to handle the error and

Platform Health Management has also an interface to the hardware watchdog and can trigger a watchdog reaction in case of a critical failure where a notification to State

All the algorithms and the procedures for the [Platform Health Management](#page-9-0) are described in the Autosar Foundation document [\[4\]](#page-10-6) and are not specified here: only the Autosar Adaptive specificities, including the interfaces with the other functional clusters,

The interfaces of Health Management to other Functional Clusters are only informative

State Management coordinates the platform through Function Groups [\[7\]](#page-10-9). Within a

[Platform Health Management](#page-9-0) monitors [Supervised Entitys](#page-9-2). Each [Super](#page-9-2)[vised Entity](#page-9-2) maps to whole or part of a [Process](#page-9-4). The monitoring is active as long

[Platform Health Management](#page-9-0) provides three kinds of supervisions to monitor a [Supervised Entity](#page-9-2): [Alive Supervision](#page-8-3), [Deadline Supervision](#page-8-4) and [Logical Supervision](#page-9-3). The supervision algorithms are described in [\[4\]](#page-10-6). Only de-

The results of the supervisions of a [Supervised Entity](#page-9-2) Instance are reflected in the [Elementary Supervision Status](#page-8-6).There exists one [Elementary Super](#page-8-6)[vision Status](#page-8-6) per Alive, Deadline, Logical Supervision. The status of elementary supervisions within a [Function Group](#page-8-5) is conglomerated in the corresponding

One [Elementary Supervision Status](#page-8-6) contributes to only one [Global Super](#page-9-7)[vision Status](#page-9-7). Which [Elementary Supervision Status](#page-8-6) contributes to which

20 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

<span id="page-19-1"></span>**7.1 General description**

trigger a suitable recovery action.

Management is not sufficient.

are shown here below.

and are not standardized.

<span id="page-19-2"></span>**7.2 Supervision of Supervised Entities**

as the corresponding [Process](#page-9-4) is active.

[Global Supervision Status](#page-9-7).

Function Group, there may be multiple [Processes](#page-9-4) running.

tails specific for Adaptive Platform are described in this document.

[Global Supervision Status](#page-9-7) is determined by to which Global Supervision the

Scope of Global Supervision: Global Supervision corresponds to whole or part of a [Function Group](#page-8-5). A Global Supervision can contain all or a certain set of Elementary Supervisions corresponding to processes controlled within a single Function Group context. The mapping from Supervisions to Global Supervision is flexible. Through configuration, user can decide which Supervisions belong to which Global Supervision.

• all Supervisions comprising a Global Supervision are corresponding to processes

<span id="page-20-0"></span>**Figure 7.1: Allowed mappings of Elementary Supervisions to Global Supervisions**

21 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

corresponding supervision belongs to in the Manifest.

controlled within a single Function Group context and

• a Supervision can be part of only one Global Supervision.

But there are following restrictions:

<span id="page-21-0"></span>**Figure 7.2: Mappings of Elementary Supervisions to Global Supervisions which are not**

Example: Let Processes A, B and C be contained in Function Group 1 and Process D be contained in Function Group 2. Then the following mappings are allowed, see

1. Supervisions corresponding to Process A and Process B comprising a Global Supervision GS\_1, Supervisions corresponding to Process C comprising another

2. All Supervisions corresponding to Processes in Function Group 2 are part of a

3. All Alive and Deadline Supervisions corresponding to Processes A, B and C comprise a Global Supervision GS\_1, all Logical Supervisions corresponding to Pro-

22 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

cesses A, B and C comprise another Global Supervision GS\_2.

**supported**

figure [7.1:](#page-20-0)

Global Supervision GS\_2.

single Global Supervision GS\_3.

The following mappings are not allowed, see figure [7.2:](#page-21-0)

1. Supervisions corresponding to Processes C and D are part of a Global Supervision GS\_2 since then the Global Supervision would span across multiple [Func-](#page-8-5)

2. Logical Supervision LogicalSup\_1 corresponding to Process A is part of two

As described in [\[4\]](#page-10-6), the supervisions are based on checkpoints which are reported by

<span id="page-22-1"></span>**[SWS\_PHM\_01341] Reporting of Supervision Checkpoint mapped to No Super-**

dIf a [SupervisionCheckpoint](#page-84-1) reported to [Platform Health Management](#page-9-0) via

• the corresponding [Supervised Entity](#page-9-2) instance is configured to [NoSupervi-](#page-78-1)

in the [Supervision Mode](#page-9-6) corresponding to the [Function Group State](#page-9-5) in which the process is executing, then [Platform Health Management](#page-9-0) shall ignore the reporting of the [SupervisionCheckpoint](#page-84-1) for evaluation of supervisions (Alive, Dead-

Note: The behavior in case of reported, undefined checkpoints is currently not speci-

dThe [Platform Health Management](#page-9-0) shall ignore the execution of [ara::phm::](#page-73-1) [SupervisedEntity::ReportCheckpoint](#page-73-1) for evaluation of Alive, Deadline and Logical Supervision if the reporting process does not correspond to the reported [Su](#page-84-1)[pervisionCheckpoint](#page-84-1), i.e. reporting process is not the same as reported [Super-](#page-84-1)

Example: Consider [SupervisionCheckpoint](#page-84-1) SV\_CP\_A is referencing Process Proc\_A through attribute [SupervisionCheckpoint](#page-84-1).[process](#page-84-2) in the manifest and it is referenced in [AliveSupervision](#page-76-1) through attribute [AliveSupervision](#page-76-1).[check](#page-76-2)[point](#page-76-2). In runtime, if a process other than Proc\_A (e.g: Proc\_B) reports SV\_CP\_A, then this reporting is not to be considered for evaluation of [Alive Supervision](#page-8-3).

If a checkpoint is reported by the "'wrong"' process, this is considered as access viola-

23 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

[tion Groups](#page-8-5).

**vision provision**

[sion](#page-78-1)

line and Logical).c

Global Supervisions GS\_1 and GS\_2.

[ara::phm::SupervisedEntity::ReportCheckpoint](#page-73-1) is

• configured to (referenced in) [NoCheckpointSupervision](#page-78-0) or

<span id="page-22-0"></span>**[SWS\_PHM\_01229] Restricted access on reporting of Checkpoints**

the [Supervised Entity](#page-9-2) Instance.

*Upstream requirements:* [RS\\_PHM\\_00101](#page-17-0)

fied. This will be specified in the next release.

[visionCheckpoint](#page-84-1).[process](#page-84-2).c

tion and a potential security threat.

*Upstream requirements:* [RS\\_PHM\\_00101,](#page-17-0) [RS\\_PHM\\_00118](#page-18-0)

<span id="page-23-3"></span>**[SWS\_PHM\_01339] Reporting access violation w.r.t. checkpoints to IdsM**

• Identity of the process which is violating the access permissions

dIf it occurs that the reported [SupervisionCheckpoint](#page-84-1) does not correspond to the process reporting it, i.e. reporting process is not the same as reported [SupervisionCheckpoint](#page-84-1).[process](#page-84-2), THEN Security event SEV\_ACCESSVIOLATION\_PHM\_CHECKPOINT defined in [\[SWS\\_PHM\\_01340\]](#page-50-4) shall be

• Function Group State in which process is executing when there is this violation

dThe [Platform Health Management](#page-9-0) shall start the first [aliveReferenceCycle](#page-76-3) of a configured [AliveSupervision](#page-76-1) of a [Supervised Entity](#page-9-2) Instance as soon as

Rationale: Cyclic execution is expected only after process reached state kRunning. Execution Management monitors that the process reaches state kRunning within a

The information of process reporting Execution state kRunning is to be provided by Execution Management. through a vendor specific Inter Functional Cluster Interface.

<span id="page-23-2"></span>**[SWS\_PHM\_01332] Checkpoints corresponding to Alive Supervision before**

dWith respect to [Alive Supervision](#page-8-3), [Platform Health Management](#page-9-0) shall ignore [Checkpoints](#page-8-2) reported by a [Supervised Entity](#page-9-2) Instance before the corre-

Implementation hint: The same time base should be used between Execution Management and [Platform Health Management](#page-9-0) to synchronize the kRunning state

24 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

with the start of the Alive Supervision. See [\[SWS\\_PHM\\_01334\]](#page-24-2) for details.

*Upstream requirements:* [RS\\_PHM\\_00119](#page-18-1)

<span id="page-23-0"></span>**7.2.1 Start and Stop of Supervisions**

configured timeout.

**kRunning**

<span id="page-23-1"></span>**[SWS\_PHM\_01331] Start of Alive Supervision** *Upstream requirements:* [RS\\_HM\\_09125,](#page-16-1) [RS\\_HM\\_09249](#page-17-1)

*Upstream requirements:* [RS\\_HM\\_09125,](#page-16-1) [RS\\_HM\\_09249](#page-17-1)

sponding process reaches state kRunning.c

c

reported to IdsM (see [\[11\]](#page-10-13)) with the following context data:

• Which [SupervisionCheckpoint](#page-84-1) is getting reported

the corresponding process reports Execution State kRunning.c

Note: The start of intra-process [Deadline Supervision](#page-8-4) and [Logical Supervi](#page-9-3)[sion](#page-9-3) (i.e. Logical and Deadline Supervision with all referenced [SupervisionCheck](#page-84-1)[point](#page-84-1)s corresponding to a single process) does not depend on the process reporting Execution State kRunning. That is, the [Deadline Supervision](#page-8-4) and [Logical](#page-9-3) [Supervision](#page-9-3) can start even before the process reaching state kRunning. Please

dAs soon as [Platform Health Management](#page-9-0) receives the information from Execution Management that a supervised process is about to be notified to terminate (by issuing SIGTERM) or the process is terminated (considering the case of process terminating abruptly, i.e. without SIGTERM issued by Execution Management), [Platform](#page-9-0) [Health Management](#page-9-0) shall stop all intra-process supervisions corresponding to the process (that is stop all Alive, Deadline and Logical Supervision involving [Supervi-](#page-84-1)

Rationale: Process is expected to start terminating on receiving SIGTERM from Execution Management. Execution Management monitors the termination timeout once it issues SIGTERM to the process. Considering this, additional monitoring of the process by [Platform Health Management](#page-9-0) via Supervisions is considered to be not

dAll timing aspects related to [Platform Health Management](#page-9-0) shall be measured in

To avoid effect of delays and jitter in the inter-process communication to [Platform](#page-9-0) [Health Management](#page-9-0), timing aspects related to [Platform Health Management](#page-9-0) (i.e. synchronization of kRunning state between Execution Management and [Plat](#page-9-0)[form Health Management](#page-9-0), the timestamp w.r.t reporting of checkpoints (consider Deadline Supervision)) shall be taken in the context of the reporting process using the

Implementation Hint: ara::core::SteadyClock could be used to obtain time

In case of a Self-Terminating Process, the process can intentionally terminate even without SIGTERM being issued by Execution Management. Hence, it is necessary to [m](#page-8-3)ark the point in time at which the process starts to (self-) terminate so that the [Alive](#page-8-3)

25 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

<span id="page-24-0"></span>**7.2.1.1 Stopping of Alive Supervision for Self Terminating Process**

refer [\[4\]](#page-10-6) for details of [Deadline Supervision](#page-8-4) and [Logical Supervision](#page-9-3).

<span id="page-24-1"></span>**[SWS\_PHM\_01333] Termination of Supervised Processes**

[sionCheckpoint](#page-84-1)s of the corresponding process only).c

<span id="page-24-2"></span>**[SWS\_PHM\_01334] Time Source for Supervisions**

the context of the reporting process using the same time source.c

*Upstream requirements:* [RS\\_HM\\_09249](#page-17-1)

stamp (in other words, for time keeping).

necessary.

same time source.

*Upstream requirements:* [RS\\_HM\\_09125,](#page-16-1) [RS\\_HM\\_09249](#page-17-1)

[Supervision](#page-8-3) could be stopped. This is intended to be achieved by process reporting a checkpoint named as [terminatingCheckpoint](#page-76-4). Additionally, a timeout (configurable) has to be monitored by [Platform Health Management](#page-9-0) to check that the process terminates within this duration since reporting of [terminatingCheckpoint](#page-76-4). This timeout check is to monitor that the process is not stuck in its execution and there-

Note: Unless SIGTERM is issued to the process by Execution Management, Execution

[Platform Health Management](#page-9-0) is to be informed by Execution Management re-

<span id="page-25-0"></span>**[SWS\_PHM\_01335] Stopping of Alive Supervision for Self-Terminating Process**

dIn case of Self-Terminating Process, [Alive Supervision](#page-8-3) shall be stopped on reporting of [terminatingCheckpoint](#page-76-4) by the process or as soon as [Platform](#page-9-0) [Health Management](#page-9-0) receives the information from Execution Management that the

<span id="page-25-1"></span>**[SWS\_PHM\_01336] Timeout monitoring for termination of Self-Terminating Pro-**

dOn reporting of [terminatingCheckpoint](#page-76-4) by a Self-Terminating Process, [Plat](#page-9-0)[form Health Management](#page-9-0) shall start monitoring the timeout. That is, [Plat](#page-9-0)[form Health Management](#page-9-0) shall monitor that the process terminates within [termi](#page-76-5)[natingCheckpointTimeoutUntilTermination](#page-76-5) since reporting of [terminat](#page-76-4)[ingCheckpoint](#page-76-4). In case the process takes longer than [terminatingCheck](#page-76-5)[pointTimeoutUntilTermination](#page-76-5) for termination, this shall be notified as failure

<span id="page-25-2"></span>**[SWS\_PHM\_01337] Unintended termination of Self-Terminating Process**

dIf an [Alive Supervision](#page-8-3) is configured for a Self Terminating Process and if the process terminates without reporting [terminatingCheckpoint](#page-76-4) and no SIGTERM was issued to the process by Execution Management, then [Platform Health Man](#page-9-0)[agement](#page-9-0) shall notify a failure of [Alive Supervision](#page-8-3) to State Management via

26 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

process will be notified to terminate (by issuing SIGTERM), whichever is earlier.c

Management will not monitor for process termination timeout.

*Upstream requirements:* [RS\\_HM\\_09125,](#page-16-1) [RS\\_HM\\_09249](#page-17-1)

*Upstream requirements:* [RS\\_HM\\_09125,](#page-16-1) [RS\\_HM\\_09249](#page-17-1)

*Upstream requirements:* [RS\\_HM\\_09125,](#page-16-1) [RS\\_HM\\_09249](#page-17-1)

[ara::phm::RecoveryAction::RecoveryHandler](#page-66-2).c

fore is not terminating.

**cess**

to State Management.c

garding the termination of the process.

<span id="page-26-3"></span>**[SWS\_PHM\_01338] Avoid redundant Monitoring of Termination for Self-**

dIf an [Alive Supervision](#page-8-3) is configured for a Self Terminating Process and if after reporting of [terminatingCheckpoint](#page-76-4) and before [terminatingCheck](#page-76-5)[pointTimeoutUntilTermination](#page-76-5) is elapsed [Platform Health Management](#page-9-0) receives the information from Execution Management that the process will be notified to terminate via SIGTERM, then [Platform Health Management](#page-9-0) shall stop monitor-

This is because, once SIGTERM is issued by Execution Management to the process,

<span id="page-26-0"></span>**7.2.2 Supervision of processes started before Platform Health Management**

Start of Supervision ([Alive Supervision](#page-8-3)/[Deadline Supervision](#page-8-4)/[Logical](#page-9-3) [Supervision](#page-9-3)) in case of processes that are started before [Platform Health](#page-9-0) [Management](#page-9-0) process (e.g, process corresponding to Execution Management) is not

Expected execution (timing or sequence) of the Software can change based on certain conditions. Hence, the value of the Supervision (Alive/Deadline/Logical) parameters might have to be changed based on conditions. For each such condition a mode called a [Supervision Mode](#page-9-6) can be configured. Currently, this condition can be configured

Note: It is possible to exclude (disable) Supervision for a [Supervised Entity](#page-9-2) Instance in a [Supervision Mode](#page-9-6). This can be achieved by configuring [NoSupervi-](#page-78-1)

In [AUTOSAR Adaptive Platform](#page-8-1), [Supervision Mode](#page-9-6) changes on [Function](#page-9-5)

27 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

[sion](#page-78-1) for the [Supervised Entity](#page-9-2) Instance in the [Supervision Mode](#page-9-6).

[Function Group State](#page-9-5) change has following impact on processes:

Execution Management will monitor the process termination timeout.

standardized. It is up to Adaptive Platform Vendor specific decision.

**Terminating Process**

ing the timeout.c

<span id="page-26-1"></span>**7.3 Supervision Modes**

based on [Function Group State](#page-9-5).

<span id="page-26-2"></span>**7.3.1 Effect of changing Mode**

• Certain processes are terminated.

• Certain processes are restarted.

• Certain processes are newly started.

[Group State](#page-9-5) change.

*Upstream requirements:* [RS\\_HM\\_09125,](#page-16-1) [RS\\_HM\\_09249](#page-17-1)

• Remaining processes continue to execute.

ing to the processes shall be handled as follows.

line and Logical Supervision shall be set to correct.c

*Upstream requirements:* [RS\\_PHM\\_00104](#page-17-2)

Note:

[Group State](#page-9-5).c

<span id="page-27-0"></span>**[SWS\_PHM\_00240] Supervisions on termination of process**

Supervisions (Alive, Deadline and Logical) of the [Supervised Entitys](#page-9-2) correspond-

d[Alive Supervision](#page-8-3), [Deadline Supervision](#page-8-4) and [Logical Supervision](#page-9-3) shall be stopped on termination of the corresponding process. Results of Alive, Dead-

The termination of the process could be due to various reasons. It could be due to change in [Function Group State](#page-9-5) (the process is not configured to be executed in the new [Function Group](#page-8-5) State), a self-terminating process is terminating on its own

1. On termination of process, [Elementary Supervision Status](#page-8-6) of the corresponding [Supervised Entity](#page-9-2) Instance will be set to kDEACTIVATED.

2. For a process, monitoring is active when the process is executing (that is, when the Execution state of the process is "Initializing" or "Running" or "Terminating").

dOn start of the process for which a Supervision ([Alive Supervision](#page-8-3), [Deadline](#page-8-4) [Supervision](#page-8-4) and/or [Logical Supervision](#page-9-3)) is configured in the new [Function](#page-9-5) [Group State](#page-9-5), the Supervision ([Alive Supervision](#page-8-3), [Deadline Supervision](#page-8-4) and/or [Logical Supervision](#page-9-3)) shall be performed as per the configured Supervision parameter values in the [Supervision Mode](#page-9-6) corresponding to new [Function](#page-9-5)

dOn start of the process in the new [Function Group State](#page-9-5), if [NoSupervision](#page-78-1) is configured for a [Supervised Entity](#page-9-2) Instance corresponding to the process in the [Supervision Mode](#page-9-6) corresponding to the new [Function Group State](#page-9-5), then no Supervision (no [Alive Supervision](#page-8-3), [Deadline Supervision](#page-8-4) or [Logical](#page-9-3) [Supervision](#page-9-3)) shall be performed for the [Supervised Entity](#page-9-2) Instance in the [Su-](#page-9-6)

28 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

[pervision Mode](#page-9-6) corresponding to new [Function Group State](#page-9-5).c

or abrupt termination of a process (e.g. due to out of bound memory access).

It is deactivated (stopped) when the process is terminated.

<span id="page-27-1"></span>**[SWS\_PHM\_00241] Supervisions on Start of Process**

<span id="page-27-2"></span>**[SWS\_PHM\_00244] NoSupervision on Start of Process**

*Upstream requirements:* [RS\\_PHM\\_00104](#page-17-2)

*Upstream requirements:* [RS\\_PHM\\_00104](#page-17-2)

Note: Even though it is supported to exclude (disable) Supervision in a particular [Supervision Mode](#page-9-6), dynamic change between Supervision inclusion (enable) and exclusion (disable) during execution of Process is not supported. Supervision exclusion can be applied starting from the [Supervision Mode](#page-9-6) corresponding to the [Function](#page-9-5) [Group State](#page-9-5) in which the execution of the process is started. Supervision exclusion continues until the termination of the process. The same principle applies to a change

<span id="page-28-3"></span>**Figure 7.3: Supervision Exclusion and change of Function Group State**

Figure [7.3](#page-28-3) shows an example: If Supervision is excluded in [Function Group](#page-9-5) [State](#page-9-5)-A, same will continue in [Function Group State](#page-9-5)-B. Supervision can be ap-

dSupervisions on restart of a process due to [Function Group State](#page-9-5) change shall be handled as termination of process (see [\[SWS\\_PHM\\_00240\]](#page-27-0)) followed by start of

dSupervisions (Alive, Deadline and Logical) shall be continued with same values of Supervision parameters if the corresponding process continues to execute on [Function](#page-9-5)

dIf [NoSupervision](#page-78-1) is configured for a [Supervised Entity](#page-9-2) Instance in the [Su](#page-9-6)[pervision Mode](#page-9-6) corresponding to the [Function Group State](#page-9-5), in which the execution of the corresponding process starts, then no Supervision (no [Alive Super](#page-8-3)[vision](#page-8-3), [Deadline Supervision](#page-8-4) or [Logical Supervision](#page-9-3)) shall be continued on change in [Function Group State](#page-9-5) to a new state if the process continues to

29 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

<span id="page-28-2"></span>**[SWS\_PHM\_00245] Continuation of NoSupervision (Supervision Exclusion)**

plied again in state-C wherein the process is restarted (but not in state-B).

<span id="page-28-0"></span>**[SWS\_PHM\_00242] Supervisions on Restart of Process**

<span id="page-28-1"></span>**[SWS\_PHM\_00243] Continuation of Supervisions**

*Upstream requirements:* [RS\\_PHM\\_00104](#page-17-2)

process (see [\[SWS\\_PHM\\_00241\]](#page-27-1)).c

*Upstream requirements:* [RS\\_PHM\\_00104](#page-17-2)

*Upstream requirements:* [RS\\_PHM\\_00104](#page-17-2)

execute on [Function Group State](#page-9-5) change.c

[Group State](#page-9-5) change.c

in supervision parameters.

<span id="page-29-0"></span>**7.4 Determination of Supervision Status**

<span id="page-29-1"></span>**7.4.1 Determination of Elementary Supervision Status**

1. Previous value of the [Elementary Supervision Status](#page-8-6),

<span id="page-29-2"></span>**[SWS\_PHM\_01342] Tracking of Elementary Supervision Status**

[Statuses](#page-8-6) kOK, kDEACTIVATED, kEXPIRED and kFAILED.c

[vision](#page-9-3). This is done based on the following:

[Status](#page-8-6) for intra process supervision is specified.

*Upstream requirements:* [RS\\_PHM\\_00111](#page-17-3)

supervision with all possible states.

*Upstream requirements:* [RS\\_PHM\\_00111](#page-17-3)

[Supervision](#page-9-3).c

sions.

Based on the results of [Alive Supervision](#page-8-3), [Deadline Supervision](#page-8-4) and [Log](#page-9-3)[ical Supervision](#page-9-3) the [Elementary Supervision Status](#page-8-6) and [Global Su](#page-9-7)[pervision Status](#page-9-7) are determined. Please refer [\[4\]](#page-10-6) for details of these Supervi-

The [Elementary Supervision Status](#page-8-6) state machine determines the status of an individual [Alive Supervision](#page-8-3), [Deadline Supervision](#page-8-4) and [Logical Super-](#page-9-3)

2. Current values of the result (correct/incorrect) of the corresponding [Alive Su-](#page-8-3)

[pervision](#page-8-3), [Deadline Supervision](#page-8-4) and [Logical Supervision](#page-9-3)

The state machine is initialized at the initialization of the [Platform Health Man](#page-9-0)[agement](#page-9-0). Note: In this release, only state machine for [Elementary Supervision](#page-8-6)

dThe [Platform Health Management](#page-9-0) shall track the [Elementary Supervision](#page-8-6) [Status](#page-8-6) of each [Alive Supervision](#page-8-3), [Deadline Supervision](#page-8-4) and [Logical](#page-9-3)

Figure [7.4](#page-30-2) shows the state machine for [Elementary Supervision Status](#page-8-6) of a

<span id="page-29-3"></span>**[SWS\_PHM\_01343] States of state machine for Elementary Supervision Status**

dThe [Platform Health Management](#page-9-0) shall have the [Elementary Supervision](#page-8-6)

30 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

See also figure [7.4](#page-30-2) and [ara::phm::ElementarySupervisionStatus](#page-68-6).

Please note that the status kFAILED is only relevant for [Alive Supervision](#page-8-3).

<span id="page-30-2"></span>**Figure 7.4: Elementary Supervision Status**

For the transitions between the states of the [Elementary Supervision Status](#page-8-6)

<span id="page-30-0"></span>**[SWS\_PHM\_01344] Initialization of state machine for Elementary Supervision**

dOn start of [Platform Health Management](#page-9-0) all state machines for [Elementary](#page-8-6) [Supervision Status](#page-8-6) shall be initialized to kDEACTIVATED and for [Alive Super](#page-8-3)[vision](#page-8-3) the counter for failed Alive Supervision reference cycles shall be set to zero

dIf the [Elementary Supervision Status](#page-8-6) is kOK and the results of the corresponding supervision are correct, i.e. all checkpoints are reported according to configuration and in case of [Alive Supervision](#page-8-3) the counter for failed Alive Supervision reference cycles is zero, then the [Platform Health Management](#page-9-0) shall keep the

31 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

<span id="page-30-1"></span>**[SWS\_PHM\_01345] Keep Elementary Supervision Status kOK**

supervision in the [Elementary Supervision Status](#page-8-6) kOK.c

the following rules apply:

*Upstream requirements:* [RS\\_PHM\\_00111](#page-17-3)

*Upstream requirements:* [RS\\_PHM\\_00111](#page-17-3)

See transition (1) in figure [7.4.](#page-30-2)

**Status**

(0).c

<span id="page-31-0"></span>**[SWS\_PHM\_01346] Switch Elementary Supervision Status from kOK to kEXPIRED**

dIf the [Elementary Supervision Status](#page-8-6) is kOK AND in case the [Elementary](#page-8-6)

1. [Alive Supervision](#page-8-3) a permanent failure is detected, i.e. the counter for failed Alive Supervision reference cycles exceeds failure tolerance [failedRefer-](#page-76-6)

2. [Deadline Supervision](#page-8-4) or [Logical Supervision](#page-9-3) the result of the super-

THEN the [Platform Health Management](#page-9-0) shall change the [Elementary Super-](#page-8-6)

The below requirements show the important difference of [Alive Supervision](#page-8-3) versus [Deadline Supervision](#page-8-4) and [Logical Supervision](#page-9-3): the [Alive Supervi-](#page-8-3)

<span id="page-31-1"></span>**[SWS\_PHM\_01347] Switch Elementary Supervision Status from kOK to kFAILED**

dIf [Elementary Supervision Status](#page-8-6) is kOK AND the corresponding supervision is [Alive Supervision](#page-8-3) AND a temporary failure is detected, i.e. the counter for failed Alive Supervision reference cycles is greater than zero but does not exceed failure tolerance [failedReferenceCyclesTolerance](#page-76-6), THEN the [Platform](#page-9-0) [Health Management](#page-9-0) shall change the [Elementary Supervision Status](#page-8-6) to

dIf the [Elementary Supervision Status](#page-8-6) is kFAILED AND the counter for failed Alive Supervision reference cycles is greater than zero but does not exceed failure tolerance [failedReferenceCyclesTolerance](#page-76-6) THEN the [Platform Health](#page-9-0)

<span id="page-31-3"></span>**[SWS\_PHM\_01349] Switch Elementary Supervision Status from kFAILED to kOK**

dIf the [Elementary Supervision Status](#page-8-6) is kFAILED AND there is no failure present in the [Alive Supervision](#page-8-3), i.e. the counter for failed Alive Supervision ref-

32 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

[Management](#page-9-0) shall keep the [Elementary Supervision Status](#page-8-6) kFAILED.c

[vision Status](#page-8-6) to kEXPIRED and stop the corresponding supervision.c

<span id="page-31-2"></span>**[SWS\_PHM\_01348] Keep Elementary Supervision Status kFAILED**

[sion](#page-8-3) has an error tolerance for failed reference cycles.

*Upstream requirements:* [RS\\_PHM\\_00111](#page-17-3)

[Supervision Status](#page-8-6) corresponds to

[enceCyclesTolerance](#page-76-6)) OR

vision is incorrect

See transition (2) in figure [7.4.](#page-30-2)

See transition (3) in figure [7.4.](#page-30-2)

*Upstream requirements:* [RS\\_PHM\\_00111](#page-17-3)

*Upstream requirements:* [RS\\_PHM\\_00111](#page-17-3)

kFAILED.c

*Upstream requirements:* [RS\\_PHM\\_00111](#page-17-3)

erence cycles is zero, THEN the [Platform Health Management](#page-9-0) shall change the

<span id="page-32-2"></span>**[SWS\_PHM\_01350] Switch Elementary Supervision Status from kFAILED to kEX-**

dIf the [Elementary Supervision Status](#page-8-6) is kFAILED AND if the [Alive Su](#page-8-3)[pervision](#page-8-3) has a permanent failure, i.e. the counter for failed Alive Supervision reference cycles exceeds failure tolerance [failedReferenceCyclesTolerance](#page-76-6), THEN the [Platform Health Management](#page-9-0) shall change the [Elementary Super-](#page-8-6)

<span id="page-32-0"></span>**[SWS\_PHM\_01351] Switch Elementary Supervision Status from kOK to kDEAC-**

dIf the [Elementary Supervision Status](#page-8-6) is kOK AND [Platform Health Man](#page-9-0)[agement](#page-9-0) receives the information from Execution Management that the corresponding process is about to be notified to terminate (by issuing SIGTERM) or the process is terminated (considering the case of process terminating abruptly, i.e. without SIGTERM issued by Execution Management), THEN the [Platform Health Management](#page-9-0) shall change the [Elementary Supervision Status](#page-8-6) to kDEACTIVATED and for [Alive](#page-8-3) [Supervision](#page-8-3) the counter for failed Alive Supervision reference cycles shall be set to

<span id="page-32-1"></span>**[SWS\_PHM\_01352] Switch Elementary Supervision Status from kFAILED to kDE-**

dIf the [Elementary Supervision Status](#page-8-6) is kFAILED AND [Platform Health](#page-9-0) [Management](#page-9-0) receives the information from Execution Management that the corresponding process is about to be notified to terminate (by issuing SIGTERM) or the process is terminated (considering the case of process terminating abruptly, i.e. without SIGTERM issued by Execution Management), THEN the [Platform Health Man](#page-9-0)[agement](#page-9-0) shall change the [Elementary Supervision Status](#page-8-6) to kDEACTIVATED and the counter for failed [Alive Supervision](#page-8-3) reference cycles shall be set to zero

33 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

[vision Status](#page-8-6) to kEXPIRED and stop the corresponding supervision.c

*Upstream requirements:* [RS\\_PHM\\_00111,](#page-17-3) [RS\\_PHM\\_00104](#page-17-2)

*Upstream requirements:* [RS\\_PHM\\_00111,](#page-17-3) [RS\\_PHM\\_00104](#page-17-2)

[Elementary Supervision Status](#page-8-6) to kOK.c

See transition (5) in figure [7.4.](#page-30-2)

See transition (6) in figure [7.4.](#page-30-2)

See transition (7) in figure [7.4.](#page-30-2)

*Upstream requirements:* [RS\\_PHM\\_00111](#page-17-3)

**PIRED**

**TIVATED**

zero (0).c

**ACTIVATED**

(0).c

See transition (8) in figure [7.4.](#page-30-2)

AND

**to kOK**

AND

kRunning

kRunning

is reported

[sion Status](#page-8-6) to kOK.c

**kDEACTIVATED**

See transition (9) in figure [7.4.](#page-30-2)

<span id="page-33-0"></span>**[SWS\_PHM\_01353] Keep Elementary Supervision Status kDEACTIVATED**

dIf the [Elementary Supervision Status](#page-8-6) is kDEACTIVATED then, unless there is a switch to a [Supervision Mode](#page-9-6) (due to change in corresponding [Function](#page-9-5) [Group State](#page-9-5)) in which the corresponding supervision is configured to be monitored

• for [Alive Supervision](#page-8-3): the corresponding Process reports Execution State

• for [Deadline Supervision](#page-8-4) and [Logical Supervision](#page-9-3): any checkpoint

the [Platform Health Management](#page-9-0) shall not perform the supervision and keep the

<span id="page-33-1"></span>**[SWS\_PHM\_01354] Switch Elementary Supervision Status from kDEACTIVATED**

dIf the [Elementary Supervision Status](#page-8-6) is kDEACTIVATED AND there is a switch to a [Supervision Mode](#page-9-6) (due to change in corresponding [Function Group](#page-9-5) [State](#page-9-5)) in which the [Supervised Entity](#page-9-2) Instance is configured to be monitored

• for [Alive Supervision](#page-8-3): the corresponding Process reports Execution State

• for [Deadline Supervision](#page-8-4): when first time the checkpoint of the Supervision

• for [Logical Supervision](#page-9-3): when first time the checkpoint of the Supervision is reported and the supervision result for reporting of this checkpoint is correct

THEN [Platform Health Management](#page-9-0) shall change the [Elementary Supervi-](#page-8-6)

<span id="page-33-2"></span>**[SWS\_PHM\_01355] Switch Elementary Supervision Status from kEXPIRED to**

dIf the [Elementary Supervision Status](#page-8-6) is kEXPIRED AND the [Elementary](#page-8-6) [Supervision Status](#page-8-6) does not correspond to Operating System, Execution Management or State Management AND [Platform Health Management](#page-9-0) receives the

34 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

*Upstream requirements:* [RS\\_PHM\\_00111,](#page-17-3) [RS\\_PHM\\_00104](#page-17-2)

corresponding to the supervision is reported

*Upstream requirements:* [RS\\_PHM\\_00111,](#page-17-3) [RS\\_PHM\\_00104](#page-17-2)

*Upstream requirements:* [RS\\_PHM\\_00111,](#page-17-3) [RS\\_PHM\\_00104](#page-17-2)

[Elementary Supervision Status](#page-8-6) kDEACTIVATED.c

information from Execution Management that the corresponding process is about to be notified to terminate (by issuing SIGTERM) or the process is terminated (considering the case of process terminating abruptly, i.e. without SIGTERM issued by Execution Management), THEN the [Platform Health Management](#page-9-0) shall change the [Ele](#page-8-6)[mentary Supervision Status](#page-8-6) to kDEACTIVATED and for [Alive Supervision](#page-8-3)

the counter for failed Alive Supervision reference cycles shall be set to zero (0).c

Note: Transition (4) is not applicable in case of [Elementary Supervision Sta](#page-8-6)[tus](#page-8-6) corresponding to supervision of Operating System, Execution Management or State Management reaches kEXPIRED. In this case, recovery (state change from kEXPIRED to kDEACTIVATED) is intended to be through watchdog action (see

Note: How to determine whether a supervision corresponds to Execution Management/Operating System is not standardized. A relation to State Management can be determined via the attribute [functionClusterAffiliation](#page-81-0) in the configuration of

Configuration of Supervisions ([AliveSupervision](#page-76-1)/ [DeadlineSupervision](#page-76-7)/ [Log](#page-77-0)[icalSupervision](#page-77-0)) have reference to [SupervisionCheckpoint](#page-84-1) which in turn

This [Process](#page-81-1) contains the attribute [Process](#page-81-1).[functionClusterAffilia](#page-81-0)[tion](#page-81-0) and one of the values standardized for this attribute by AUTOSAR is "'STATE\_MANAGEMENT"'. In this way it is possible to Identify which Supervisions

dIf the [Elementary Supervision Status](#page-8-6) is kEXPIRED then, unless [Platform](#page-9-0) [Health Management](#page-9-0) receives the information from Execution Management that the corresponding process is about to be notified to terminate (by issuing SIGTERM) or the process is terminated (considering the case of process terminating abruptly, i.e. without SIGTERM issued by Execution Management), the [Platform Health Management](#page-9-0) shall not perform the supervision and keep the [Elementary Supervision Status](#page-8-6)

<span id="page-34-1"></span>**[SWS\_PHM\_01357] Switch Elementary Supervision Status from kDEACTIVATED**

dIf the [Elementary Supervision Status](#page-8-6) is kDEACTIVATED and it corresponds to [Logical Supervision](#page-9-3), when first time the checkpoint of the supervision is reported and the supervision result for reporting of this checkpoint is incorrect, then [Platform Health Management](#page-9-0) shall change the [Elementary Supervi-](#page-8-6)

35 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

[sion Status](#page-8-6) to kEXPIRED and stop the corresponding supervision.c

<span id="page-34-0"></span>**[SWS\_PHM\_01356] Keep Elementary Supervision Status kEXPIRED**

refers [Process](#page-81-1) in [SupervisionCheckpoint](#page-84-1).[process](#page-84-2).

*Upstream requirements:* [RS\\_PHM\\_00111,](#page-17-3) [RS\\_PHM\\_00104](#page-17-2)

See transition (4) in figure [7.4.](#page-30-2)

correspond to State Management.

*Upstream requirements:* [RS\\_PHM\\_00111](#page-17-3)

[\[SWS\\_PHM\\_00105\]](#page-46-1)).

[Process](#page-81-1):

kEXPIRED.c

**to kEXPIRED**

Note: Transition (10) is applicable for [Elementary Supervision Status](#page-8-6) of [Log-](#page-9-3)

The [Global Supervision Status](#page-9-7) is determined based on the [Elementary Su](#page-8-6)[pervision Status](#page-8-6) of a set of Alive, Deadline and/or Logical Supervisions within a [Function Group](#page-8-5) which are configured as part of a single [GlobalSupervision](#page-77-1). [Global Supervision Status](#page-9-7) is "worst-of" all included [Elementary Supervi-](#page-8-6)

The [Global Supervision Status](#page-9-7) has similar values as the [Elementary Su](#page-8-6)[pervision Status](#page-8-6). The main differences are the addition of the kSTOPPED value.

The [Platform Health Management](#page-9-0) reports a detected failure to State Management as soon as state kEXPIRED is reached. State kSTOPPED is used only for critical failures which need a direct reaction via hardware watchdog. From AUTOSAR point of view, this is relevant for failures in supervisions corresponding to Operating System, State Management or Execution Management. [Platform Health Manage](#page-9-0)[ment](#page-9-0) triggers the watchdog reaction by not setting a correct watchdog trigger condition as soon as state kSTOPPED is reached, see [\[SWS\\_PHM\\_00105\]](#page-46-1). This transition and therefore the reaction can be postponed for a configurable amount of time, named [expiredSupervisionTolerance](#page-84-3). This could be used to allow clean-up activities

The [expiredSupervisionTolerance](#page-84-3) is implemented within the state machine of the [Global Supervision Status](#page-9-7). The defined state machine is in the state kEX-PIRED while the error reaction is postponed. Since the transition to state kSTOPPED is only applicable for supervisions triggering a watchdog reaction, the parameter [ex](#page-84-3)[piredSupervisionTolerance](#page-84-3) is only relevant in this case. **That means, it is mandatory to configure [expiredSupervisionTolerance](#page-84-3) only in case of Global Supervision corresponding to Operating System, State Management or Execution Management.** A constraint in this regard is not added in [\[12\]](#page-10-14) as Execution Management is not a modelled process and Operating System is not represented in the

A change in [Global Supervision Status](#page-9-7) can be logged by Platform Health Man-

dThe [Platform Health Management](#page-9-0) shall calculate the [Global Supervision](#page-9-7)

36 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

<span id="page-35-1"></span>**[SWS\_PHM\_00219] Calculation of Global Supervision Status**

[Status](#page-9-7) of each configured [GlobalSupervision](#page-77-1).c

before a watchdog reset, e.g. writing the error cause, writing NVRAM data.

See transition (10) in figure [7.4.](#page-30-2)

<span id="page-35-0"></span>**7.4.2 Determination of Global Supervision Status**

Figure [7.5](#page-36-1) shows the values and transitions between them.

[ical Supervision](#page-9-3) only.

[sion Statuses](#page-8-6).

model.

agement for test/debugging purposes.

*Upstream requirements:* [RS\\_PHM\\_00111](#page-17-3)

Whether the evaluation of [Global Supervision Status](#page-9-7) and the [Elementary](#page-8-6) [Supervision Status](#page-8-6) that it aggregates is time triggered (periodic evaluation) or event triggered (on availability of a new result for [Alive Supervision](#page-8-3) / [Deadline](#page-8-4) [Supervision](#page-8-4) / [Logical Supervision](#page-9-3)) is up to Adaptive Platform Vendor's deci-

<span id="page-36-0"></span>**[SWS\_PHM\_00216] States of the state machine for Global Supervision Status**

dThe [Platform Health Management](#page-9-0) shall have the [Global Supervision](#page-9-7) [Statuses](#page-9-7) kOK, kDEACTIVATED, kFAILED, kEXPIRED and kSTOPPED, see [ara::](#page-68-7)

<span id="page-36-1"></span>**Figure 7.5: Global Supervision Status**

37 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

sion.

*Upstream requirements:* [RS\\_PHM\\_00111](#page-17-3)

[phm::GlobalSupervisionStatus](#page-68-7).c

See also figure [7.5.](#page-36-1)

<span id="page-37-0"></span>**[SWS\_PHM\_00217] One Global Supervision Status per Global Supervision**

dThe [Platform Health Management](#page-9-0) shall have one [Global Supervision](#page-9-7)

Each [GlobalSupervision](#page-77-1) is a set of [Alive Supervision](#page-8-3), [Deadline Su](#page-8-4)[pervision](#page-8-4) and/or [Logical Supervision](#page-9-3) corresponding to a single [Function](#page-8-5) [Group](#page-8-5). There can be one or more [GlobalSupervision](#page-77-1) per [Function Group](#page-8-5). But a [GlobalSupervision](#page-77-1) does not span across multiple [Function Groups](#page-8-5).

dThe [Global Supervision Status](#page-9-7) shall be initialized with kDEACTIVATED.c

configurable amount of time, named [expiredSupervisionTolerance](#page-84-3).

<span id="page-37-3"></span>**[SWS\_PHM\_00221] Keep Global Supervision Status kOK**

The [Platform Health Management](#page-9-0) provides a feature to postpone the error reaction (the error reaction being not setting a correct watchdog trigger condition) for a

<span id="page-37-2"></span>**[SWS\_PHM\_00220]Switch Global Supervision Status from kDEACTIVATED to kOK**

dIf the [Global Supervision Status](#page-9-7) is kDEACTIVATED, the [Elementary Su](#page-8-6)[pervision Status](#page-8-6) of at least one Alive, Deadline or Logical Supervision is kOK and no supervision is in [Elementary Supervision Status](#page-8-6) kFAILED or kEXPIRED, then the [Platform Health Management](#page-9-0) shall change the [Global Supervision](#page-9-7)

dIf the [Global Supervision Status](#page-9-7) is kOK, the [Elementary Supervision](#page-8-6) [Status](#page-8-6) of at least one Alive, Deadline or Logical Supervision is kOK and no supervision is in [Elementary Supervision Status](#page-8-6) kFAILED or kEXPIRED, then the [Platform Health Management](#page-9-0) shall keep the [Global Supervision Status](#page-9-7)

38 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

*Upstream requirements:* [RS\\_PHM\\_00111](#page-17-3)

*Upstream requirements:* [RS\\_PHM\\_00111](#page-17-3)

*Upstream requirements:* [RS\\_PHM\\_00111](#page-17-3)

*Upstream requirements:* [RS\\_PHM\\_00111](#page-17-3)

See transition (1) in figure [7.5.](#page-36-1)

[Status](#page-9-7) to kOK.c

kOK.c

See transition (2) in figure [7.5.](#page-36-1)

[Status](#page-9-7) per [GlobalSupervision](#page-77-1) configured.c

<span id="page-37-1"></span>**[SWS\_PHM\_00218] Initialization of Global Supervision Status**

<span id="page-38-0"></span>**[SWS\_PHM\_00222]Switch Global Supervision Status from kOK to kDEACTIVATED**

dIf the [Global Supervision Status](#page-9-7) is kOK or kFAILED or kEXPIRED AND the [Elementary Supervision Status](#page-8-6) of all Alive, Deadline and Logical Supervisions is kDEACTIVATED, then the [Platform Health Management](#page-9-0) shall set the [Global](#page-9-7) [Supervision Status](#page-9-7) to kDEACTIVATED and stop measuring Expired Supervision

These transitions can occur when State Management has caused change in the state of the [Function Group](#page-8-5) corresponding to the Global Supervision such that the Processes corresponding to the [Supervised Entity](#page-9-2) instances whose Supervisions ([Alive Supervisions](#page-8-3), [Deadline Supervisions](#page-8-4) and/or [Logical Supervi](#page-9-3)[sions](#page-9-3)) are aggregated in the Global Supervision, are terminated. Typically, this can

<span id="page-38-1"></span>**[SWS\_PHM\_00223] Switch Global Supervision Status from kOK to kFAILED**

dIf the [Global Supervision Status](#page-9-7) is kOK, the [Elementary Supervision](#page-8-6) [Status](#page-8-6) of at least one Alive, Deadline or Logical Supervision is kFAILED and no supervision is in [Elementary Supervision Status](#page-8-6) kEXPIRED, then the [Plat](#page-9-0)[form Health Management](#page-9-0) shall change the [Global Supervision Status](#page-9-7) to

<span id="page-38-2"></span>**[SWS\_PHM\_00224] Switch Global Supervision Status from kOK to kEXPIRED for**

dIf the [Global Supervision Status](#page-9-7) is kOK, the [Elementary Supervision](#page-8-6) [Status](#page-8-6) of at least one Alive, Deadline or Logical Supervision is kEXPIRED and in case the [GlobalSupervision](#page-77-1) corresponds to Operating System, Execution Management or State Management the [expiredSupervisionTolerance](#page-84-3) is configured to a value larger than zero, then the [Platform Health Management](#page-9-0) shall change the [Global Supervision Status](#page-9-7) to kEXPIRED and start measuring Expired Su-

Note: [expiredSupervisionTolerance](#page-84-3) and hence the Expired Supervision Time are applicable in case of Global Supervision Status corresponding to Operating Sys-

39 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

*Upstream requirements:* [RS\\_PHM\\_00111](#page-17-3)

See transitions (6), (14) and (15) in figure [7.5.](#page-36-1)

*Upstream requirements:* [RS\\_PHM\\_00111](#page-17-3)

See transition (7) in figure [7.5.](#page-36-1)

See transition (8) in figure [7.5.](#page-36-1)

**SM/EM/OS supervision**

pervision Time.c

occur due to change in [Function Group State](#page-9-5) to Off state.

*Upstream requirements:* [RS\\_PHM\\_00111,](#page-17-3) [RS\\_PHM\\_00112](#page-17-4)

tem, Execution Management or State Management only.

Time.c

kFAILED.c

<span id="page-39-0"></span>**[SWS\_PHM\_00225] Switch Global Supervision Status from kOK to kSTOPPED**

dIf the [Global Supervision Status](#page-9-7) is kOK, the [Elementary Supervision](#page-8-6) [Status](#page-8-6) of at least one Alive, Deadline or Logical Supervision is kEXPIRED, the [expiredSupervisionTolerance](#page-84-3) is configured to zero and the [GlobalSupervi](#page-77-1)[sion](#page-77-1) corresponds to Operating System, Execution Management or State Management, then the [Platform Health Management](#page-9-0) shall change the [Global Super-](#page-9-7)

dIf the [Global Supervision Status](#page-9-7) is kFAILED, the [Elementary Supervi](#page-8-6)[sion Status](#page-8-6) of at least one Alive, Deadline or Logical Supervision is kFAILED and no supervision is in [Elementary Supervision Status](#page-8-6) kEXPIRED, then the [Platform Health Management](#page-9-0) shall keep the [Global Supervision Status](#page-9-7)

<span id="page-39-2"></span>**[SWS\_PHM\_00227] Switch Global Supervision Status from kFAILED to kOK**

dIf the [Global Supervision Status](#page-9-7) is kFAILED, the [Elementary Supervi](#page-8-6)[sion Status](#page-8-6) of at least one Alive, Deadline or Logical Supervision is kOK and no supervision is in [Elementary Supervision Status](#page-8-6) kFAILED or kEXPIRED, then the [Platform Health Management](#page-9-0) shall change the [Global Supervision](#page-9-7)

<span id="page-39-3"></span>**[SWS\_PHM\_00228]Switch Global Supervision Status from kFAILED to kEXPIRED**

dIf the [Global Supervision Status](#page-9-7) is kFAILED, the [Elementary Supervi](#page-8-6)[sion Status](#page-8-6) of at least one Alive, Deadline or Logical Supervision is kEXPIRED and in case the [GlobalSupervision](#page-77-1) corresponds to Operating System, Execution Management or State Management the [expiredSupervisionTolerance](#page-84-3) is configured to a value larger than zero, then the [Platform Health Management](#page-9-0) shall change the [Global Supervision Status](#page-9-7) to kEXPIRED and start measuring Expired Su-

40 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

*Upstream requirements:* [RS\\_PHM\\_00111,](#page-17-3) [RS\\_PHM\\_00112](#page-17-4)

<span id="page-39-1"></span>**[SWS\_PHM\_00226] Keep Global Supervision Status kFAILED**

[vision Status](#page-9-7) to kSTOPPED.c

*Upstream requirements:* [RS\\_PHM\\_00111](#page-17-3)

*Upstream requirements:* [RS\\_PHM\\_00111](#page-17-3)

See transition (10) in figure [7.5.](#page-36-1)

See transition (11) in figure [7.5.](#page-36-1)

*Upstream requirements:* [RS\\_PHM\\_00111,](#page-17-3) [RS\\_PHM\\_00112](#page-17-4)

See transition (9) in figure [7.5.](#page-36-1)

kFAILED.c

[Status](#page-9-7) to kOK.c

pervision Time.c

<span id="page-40-0"></span>**[SWS\_PHM\_00229]Switch Global Supervision Status from kFAILED to kSTOPPED**

dIf the [Global Supervision Status](#page-9-7) is kFAILED, the [Elementary Supervi](#page-8-6)[sion Status](#page-8-6) of at least one Alive, Deadline or Logical Supervision is kEXPIRED, the [expiredSupervisionTolerance](#page-84-3) is configured to zero and the [GlobalSupervi](#page-77-1)[sion](#page-77-1) corresponds to Operating System, Execution Management or State Management, then the [Platform Health Management](#page-9-0) shall change the [Global Super-](#page-9-7)

• the [GlobalSupervision](#page-77-1) corresponds to Operating System, Execution Management or State Management and the measured Expired Supervision Time is

• the [GlobalSupervision](#page-77-1) DOES NOT correspond to Operating System, Execution Management or State Management and the [Elementary Supervision](#page-8-6) [Status](#page-8-6) of at least one corresponding Alive, Deadline or Logical Supervision is

then the [Platform Health Management](#page-9-0) shall keep the [Global Supervision](#page-9-7)

<span id="page-40-2"></span>**[SWS\_PHM\_00231] Switch Global Supervision Status from kEXPIRED to**

dIf the [Global Supervision Status](#page-9-7) is kEXPIRED,[GlobalSupervision](#page-77-1) corresponds to Operating System, Execution Management or State Management, the [Elementary Supervision Status](#page-8-6) of at least one Alive, Deadline or Logical Supervision is kEXPIRED and the measured Expired Supervision Time is equal to or greater than the configured [expiredSupervisionTolerance](#page-84-3), then the [Plat](#page-9-0)[form Health Management](#page-9-0) shall change the [Global Supervision Status](#page-9-7) to

Note: Transition (13) in figure 7.4 is only applicable for [GlobalSupervision](#page-77-1) that does correspond to Operating System, Execution Management or State Management.

41 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

less than the configured [expiredSupervisionTolerance](#page-84-3) OR

*Upstream requirements:* [RS\\_PHM\\_00111,](#page-17-3) [RS\\_PHM\\_00112](#page-17-4)

*Upstream requirements:* [RS\\_PHM\\_00111,](#page-17-3) [RS\\_PHM\\_00112](#page-17-4) dIf the [Global Supervision Status](#page-9-7) is kEXPIRED,

*Upstream requirements:* [RS\\_PHM\\_00111,](#page-17-3) [RS\\_PHM\\_00112](#page-17-4)

<span id="page-40-1"></span>**[SWS\_PHM\_00230] Keep Global Supervision Status kEXPIRED**

[vision Status](#page-9-7) to kSTOPPED.c

See transition (12) in figure [7.5.](#page-36-1)

kEXPIRED,

[Status](#page-9-7) kEXPIRED.c

**kSTOPPED**

kSTOPPED.c

See transition (13) in figure [7.5.](#page-36-1)

<span id="page-41-0"></span>**[SWS\_PHM\_00232] Keep Global Supervision Status kSTOPPED**

dIf the [Global Supervision Status](#page-9-7) is kSTOPPED, the [Elementary Supervi](#page-8-6)[sion Status](#page-8-6) of at least one Alive, Deadline or Logical Supervision is kEXPIRED and the [GlobalSupervision](#page-77-1) corresponds to Operating System, Execution Management or State Management, then the [Platform Health Management](#page-9-0) shall keep

<span id="page-41-1"></span>**[SWS\_PHM\_00233] Switch Global Supervision Status from kEXPIRED to kOK**

dIf the [Global Supervision Status](#page-9-7) is kEXPIRED, the [Elementary Supervi](#page-8-6)[sion Status](#page-8-6) of at least one Alive, Deadline or Logical Supervision is kOK and no supervision is in [Elementary Supervision Status](#page-8-6) kFAILED or kEXPIRED, then the [Platform Health Management](#page-9-0) shall change the [Global Supervision](#page-9-7)

This transition can occur when State Management has caused change in the state of the [Function Group](#page-8-5) corresponding to the Global Supervision such that the Process corresponding to the [Supervised Entity](#page-9-2) instance whose [Elementary Super](#page-8-6)[vision Status](#page-8-6) caused the [Global Supervision Status](#page-9-7) to reach state kEX-

<span id="page-41-2"></span>**[SWS\_PHM\_00234]Switch Global Supervision Status from kEXPIRED to kFAILED**

dIf the [Global Supervision Status](#page-9-7) is kEXPIRED, the [Elementary Supervi](#page-8-6)[sion Status](#page-8-6) of at least one Alive, Deadline or Logical Supervision is kFAILED and no supervision is in [Elementary Supervision Status](#page-8-6) kEXPIRED, then the [Platform Health Management](#page-9-0) shall change the [Global Supervision Sta-](#page-9-7)

This transition can occur when State Management has caused change in the state of the [Function Group](#page-8-5) corresponding to the Global Supervision such that the Process corresponding to the [Supervised Entity](#page-9-2) instance whose [Elementary Super](#page-8-6)[vision Status](#page-8-6) caused the [Global Supervision Status](#page-9-7) to reach state kEX-PIRED is terminated or restarted. However, there exists another executing process whose corresponding [Supervised Entity](#page-9-2) instance is in [Elementary Supervi-](#page-8-6)

Note: Transitions (15), (16) and (17) in figure 7.4 is not applicable in case of [Global-](#page-77-1)[Supervision](#page-77-1) corresponding to Operating System, Execution Management or State

42 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

[sion Status](#page-8-6) kFAILED and is not terminated or restarted.

*Upstream requirements:* [RS\\_PHM\\_00111](#page-17-3)

*Upstream requirements:* [RS\\_PHM\\_00111](#page-17-3)

See transition (16) in figure [7.5.](#page-36-1)

PIRED is terminated or restarted.

See transition (17) in figure [7.5.](#page-36-1)

*Upstream requirements:* [RS\\_PHM\\_00111](#page-17-3)

[Status](#page-9-7) to kOK.c

[tus](#page-9-7) to kFAILED.c

the [Global Supervision Status](#page-9-7) kSTOPPED.c

Management as [Elementary Supervision Status](#page-8-6) of supervisions corresponding to these is not allowed to leave the state kEXPIRED until watchdog action is taken

<span id="page-42-0"></span>**[SWS\_PHM\_00237] Switch Global Supervision Status from kDEACTIVATED to**

dIf the [Global Supervision Status](#page-9-7) is kDEACTIVATED, the [Elementary Su](#page-8-6)[pervision Status](#page-8-6) of at least one Alive, Deadline or Logical Supervision is kFAILED and no supervision is in [Elementary Supervision Status](#page-8-6) kEXPIRED, then the [Platform Health Management](#page-9-0) shall change the [Global Supervision](#page-9-7)

<span id="page-42-1"></span>**[SWS\_PHM\_00238] Switch Global Supervision Status from kDEACTIVATED to**

dIf the [Global Supervision Status](#page-9-7) is kDEACTIVATED, the [Elementary Su](#page-8-6)[pervision Status](#page-8-6) of at least one Alive, Deadline or Logical Supervision is kEX-PIRED and in case the [GlobalSupervision](#page-77-1) corresponds to Operating System, Execution Management or State Management the [expiredSupervisionTolerance](#page-84-3) is configured to a value larger than zero, then the [Platform Health Management](#page-9-0) shall change the [Global Supervision Status](#page-9-7) to kEXPIRED and start measuring

<span id="page-42-2"></span>**[SWS\_PHM\_00239] Switch Global Supervision Status from kDEACTIVATED to**

dIf the [Global Supervision Status](#page-9-7) is kDEACTIVATED, the [Elementary Su](#page-8-6)[pervision Status](#page-8-6) of at least one Alive, Deadline or Logical Supervision is kEX-PIRED, the [expiredSupervisionTolerance](#page-84-3) is configured to zero and the [Glob](#page-77-1)[alSupervision](#page-77-1) corresponds to Operating System, Execution Management or State Management, then the [Platform Health Management](#page-9-0) shall change the [Global](#page-9-7)

Note: How to distinguish whether a [GlobalSupervision](#page-77-1) corresponds to Execution

43 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

Management/State Management/Operating System is not standardized.

(see [\[SWS\\_PHM\\_00105\]](#page-46-1)).

[Status](#page-9-7) to kFAILED.c

See transition (3) in figure [7.5.](#page-36-1)

Expired Supervision Time.c

See transition (4) in figure [7.5.](#page-36-1)

*Upstream requirements:* [RS\\_PHM\\_00111](#page-17-3)

*Upstream requirements:* [RS\\_PHM\\_00111,](#page-17-3) [RS\\_PHM\\_00112](#page-17-4)

*Upstream requirements:* [RS\\_PHM\\_00111,](#page-17-3) [RS\\_PHM\\_00112](#page-17-4)

[Supervision Status](#page-9-7) to kSTOPPED.c

See transition (5) in figure [7.5.](#page-36-1)

**kFAILED**

**kEXPIRED**

**kSTOPPED**

The scope of [Platform Health Management](#page-9-0) is to monitor the safety relevant [Pro](#page-9-4)[cesses](#page-9-4) on the platform and report detect failures to State Management. If a failure in State Management is detected, [Platform Health Management](#page-9-0) can trigger a reac-

**Figure 7.6: Platform Health Management and the environment**

44 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

<span id="page-43-0"></span>**7.5 Recovery actions**

tion via hardware watchdog.

<span id="page-44-0"></span>**7.5.1 Notificaton to State Management**

triggering or stop triggering the serviced watchdog.

*Upstream requirements:* [RS\\_HM\\_09249,](#page-17-1) [RS\\_PHM\\_00117](#page-18-2)

*Upstream requirements:* [RS\\_HM\\_09249,](#page-17-1) [RS\\_HM\\_09226](#page-16-2)

[phm::RecoveryAction::RecoveryHandler](#page-66-2) AND

[terface::FireWatchdogReaction](#page-88-0) if

• a failure is detected AND

transition to state kEXPIRED.c

[ment](#page-9-0).

The [Platform Health Management](#page-9-0) debounces the failures of [Supervised En](#page-9-2)[titys](#page-9-2), see the [Elementary Supervision Status](#page-8-6) kFAILED in chapter [7.4.](#page-29-0) After the debouncing, a recovery action is necessary. Thus, [Platform Health Manage](#page-9-0)[ment](#page-9-0) notifies State Management. State Management as a coordinator of the platform can decide how a detected failure shall be handled and can trigger corresponding recovery actions. In most cases this might include switching the faulty [Function Group](#page-8-5) to another state. In case a failure cannot be handled, State Management can request a watchdog reaction via corresponding error code to [Platform Health Manage-](#page-9-0)

According to ISO 26262, it has to be ensured that a reaction is triggered after a safetyrelevant failure occurred. Therefore, [Platform Health Management](#page-9-0) has to make sure that State Management receives the notification on a detected failure. The [Plat](#page-9-0)[form Health Management](#page-9-0) monitors the return of the [ara::phm::RecoveryAc](#page-66-2)[tion::RecoveryHandler](#page-66-2) with a configurable timeout. If no response by State Management is received in time, the PHM will do its own countermeasures by wrongly

<span id="page-44-2"></span>**[SWS\_PHM\_00101] Notification to State Management due to Supervision failure**

dIf the status of the mapped [GlobalSupervision](#page-77-1) via [RecoveryNotification-](#page-82-0)[ToPPortPrototypeMapping](#page-82-0) switches to state kEXPIRED, the Platform Health Management shall notify State Management via the method [ara::phm::Recovery-](#page-66-2)[Action::RecoveryHandler](#page-66-2). The parameter [executionError](#page-66-3) shall contain the corresponding [Function Group](#page-8-5) and the current [ProcessExecutionError](#page-82-1). The parameter [supervision](#page-66-4) shall contain the [TypeOfSupervision](#page-61-6) which causes the

Note: A [GlobalSupervision](#page-77-1) corresponds to whole or part of a [Function Group](#page-8-5), i.e. for each [GlobalSupervision](#page-77-1) always the same [Function Group](#page-8-5) is reported. The [ProcessExecutionError](#page-82-1) is defined within the [StartupConfig](#page-83-0), wherefore the

executionError.executionError depends on the current used [StartupConfig](#page-83-0).

<span id="page-44-1"></span>**[SWS\_PHM\_00104] Reaction on timeout for notification to State Management**

dThe [Platform Health Management](#page-9-0) shall stop calling [apext::phm::Watch](#page-87-4)[dogInterface::AliveNotification](#page-87-4) and call [apext::phm::WatchdogIn-](#page-88-0)

• a notification of this failure is sent to State Management via the method [ara::](#page-66-2)

45 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

• the time between failure detection and reception of an acknowledgment response by State Management is longer than [RecoveryNotification](#page-82-2).[recoveryNo-](#page-82-3)

Note 1: Possible reasons that the acknowledgment response is not received within given time interval: [ara::phm::RecoveryAction::RecoveryHandler](#page-66-2) is not of-

Note 2: If the method [ara::phm::RecoveryAction::RecoveryHandler](#page-66-2) returns

d[Platform Health Management](#page-9-0) shall enable potential invocations of [ara::](#page-66-2) [phm::RecoveryAction::RecoveryHandler](#page-66-2) when [ara::phm::RecoveryAc-](#page-66-5)

d[Platform Health Management](#page-9-0) shall disable invocations of [ara::phm::](#page-66-2) [RecoveryAction::RecoveryHandler](#page-66-2) when [ara::phm::RecoveryAction::](#page-67-1)

The [Platform Health Management](#page-9-0) is the only Functional Cluster with an interface to the hardware watchdog. Therefore, the watchdog supervises [Platform Health](#page-9-0) [Management](#page-9-0) and PHM can initiate a reaction of the watchdog by stop triggering or by sending a false trigger. Since this reaction means usually a reset of the machine, it has an impact on all functions and should be used only as a last resort in order to ensure freedom from interference. Failures that require a watchdog reaction are supervision failures in State Management and Execution Management since in these cases a recovery action via State Management as described in section [7.5.1](#page-44-0) is not

[Platform Health Management](#page-9-0) handles the hardware watchdog via the WatchdogInterface. PHM indicates aliveness to WatchdogInterface cyclically. WatchdogInterface will trigger the hardware watchdog correctly as long as PHM indicates aliveness. If PHM does not report aliveness in configured time, WatchdogInterface shall

46 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

[tificationTimeout](#page-82-3).

without an error, no further action is taken.

*Upstream requirements:* [RS\\_PHM\\_00111,](#page-17-3) [RS\\_PHM\\_00117](#page-18-2)

*Upstream requirements:* [RS\\_PHM\\_00111,](#page-17-3) [RS\\_PHM\\_00117](#page-18-2)

<span id="page-45-1"></span>**[SWS\_PHM\_01147] Enable handler**

<span id="page-45-2"></span>**[SWS\_PHM\_01148] Disable handler**

<span id="page-45-0"></span>**7.5.2 Handling of Hardware Watchdog**

fered or IPC is not working.

[tion::Offer](#page-66-5) is called.c

[StopOffer](#page-67-1) is called.c

possible.

initiate watchdog reaction.

c

In case a critical failure is detected, PHM can trigger recovery action through Watch-

dAs long as no [Global Supervision Status](#page-9-7) corresponding to State Management or Execution Management has reached state kSTOPPED, Notification to State Management has not failed and no error code kSMCanNotHandleRecovery was received, [Platform Health Management](#page-9-0) shall call [apext::phm::WatchdogIn-](#page-87-4)

<span id="page-46-1"></span>**[SWS\_PHM\_00105] Recovery Action for Failures in Execution Management or**

*Upstream requirements:* [RS\\_HM\\_09249,](#page-17-1) [RS\\_HM\\_09226,](#page-16-2) [RS\\_PHM\\_00115,](#page-18-3) [RS\\_PHM\\_00116,](#page-18-4)

dIf the [Global Supervision Status](#page-9-7) corresponding to State Management or Execution Management switches to kSTOPPED, [Platform Health Management](#page-9-0) shall stop calling [apext::phm::WatchdogInterface::AliveNotification](#page-87-4) and call

<span id="page-46-3"></span>**[SWS\_PHM\_00107] Reaction on a return of kSMCanNotHandleRecovery for noti-**

dIf the method [ara::phm::RecoveryAction::RecoveryHandler](#page-66-2) returns the error kSMCanNotHandleRecovery, the [Platform Health Management](#page-9-0) shall stop calling [apext::phm::WatchdogInterface::AliveNotification](#page-87-4) and call

Configuration of recovery actions within [Platform Health Management](#page-9-0) has one

1. [recoveryNotificationTimeout](#page-82-3): the maximum acceptable amount of time [Platform Health Management](#page-9-0) waits for a response by State Management

47 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

<span id="page-46-2"></span>**[SWS\_PHM\_00106] Alive Notification to Hardware Watchdog** *Upstream requirements:* [RS\\_HM\\_09249,](#page-17-1) [RS\\_HM\\_09226,](#page-16-2) [RS\\_PHM\\_00114](#page-17-5)

[terface::AliveNotification](#page-87-4) periodically.c

[RS\\_PHM\\_00114](#page-17-5)

[apext::phm::WatchdogInterface::FireWatchdogReaction](#page-88-0).c

*Upstream requirements:* [RS\\_HM\\_09249,](#page-17-1) [RS\\_HM\\_09226,](#page-16-2) [RS\\_PHM\\_00114](#page-17-5)

[apext::phm::WatchdogInterface::FireWatchdogReaction](#page-88-0).c

dogInterface.

**State Management**

**fication to State Management**

<span id="page-46-0"></span>**7.5.3 Configuration Parameters**

after detection of failure.

parameter:

<span id="page-47-0"></span>**7.6 Multiple processes and multiple instances**

chapter "'Supervised Entities and Checkpoints"' in [\[12\]](#page-10-14).

During the application deployment phase, a single [Supervised Entity](#page-9-2) may be instanciated several times: this happens for example when the same C++ object class representing a [Supervised Entity](#page-9-2) is explicitly instanciated inside the code or when the same executable containing the [Supervised Entity](#page-9-2) is started/run multiple times. In such a case, each instance of the [Supervised Entity](#page-9-2) is individually supervised, each [Alive Supervision](#page-8-3), [Deadline Supervision](#page-8-4) and [Logical](#page-9-3) [Supervision](#page-9-3) generating an instance of [Elementary Supervision Status](#page-8-6).

A specific instance of a [Supervised Entity](#page-9-2) identifies itself at run time via an InstanceSpecifier. The API usage of the ara::core::InstanceSpecifier is specified in SWS\_CORE\_10200 and chapter "'InstanceSpecifier data type"' in [\[8\]](#page-10-10). The modelling relation of the InstanceSpecifier and its usage in PHM is explained in detail in the

<span id="page-47-1"></span>**Figure 7.7: Example of multiple instance of the same Supervised Entity**

Figure [7.7](#page-47-1) shows an example of a single [Supervised Entity](#page-9-2) (called SE\_A) belonging to a unique SW Component (SWComponent\_X in the example). SWComponent\_X is instanciated explicitly twice in the same process (Process 1) and another time in a different process/application (process 2). In such a case, three instances of the Port

48 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

Prototype representing the [Supervised Entity](#page-9-2) are created.

<span id="page-48-0"></span>**7.7 Functional cluster life-cycle**

<span id="page-48-1"></span>**7.7.1 Startup**

<span id="page-48-2"></span>**7.7.2 Shutdown**

not be specified.

shutdown can be found in [\[10\]](#page-10-12).

This section defines behavior of this functional cluster during its life-cycle. Please note that there is a general behavior for ara::core::Initialize and ara::core::Deinitialize

*Upstream requirements:* [RS\\_HM\\_09249,](#page-17-1) [RS\\_HM\\_09244,](#page-17-6) [RS\\_HM\\_09245,](#page-17-7) [RS\\_HM\\_09246,](#page-17-8) [RS\\_-](#page-17-5)

d[Platform Health Management](#page-9-0) shall call [apext::phm::WatchdogInter](#page-87-4)[face::AliveNotification](#page-87-4) before reporting kRunning to Execution Management using the method ara::exec::ExecutionClient::ReportExecutionState.c

It is the integrators responsibility to make correct use of the shutdown mechanism. Details for ensuring safe execution are given in [\[13\]](#page-10-15). Details on the sequence of machine

d[Platform Health Management](#page-9-0) shall stop all configured supervisions (eg: delete

d[Platform Health Management](#page-9-0) shall change all [Global Supervision Sta-](#page-9-7)

Handling of watchdog during and after Shutdown of Platform Health Management will

49 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

The intention is to take over the control of the HW watchdog as early as possible.

More information on the machine startup sequence can be found in [\[10\]](#page-10-12).

<span id="page-48-4"></span>**[SWS\_PHM\_01253] Termination of Supervisions at SIGTERM** *Upstream requirements:* [RS\\_HM\\_09222,](#page-16-3) [RS\\_HM\\_09125,](#page-16-1) [RS\\_HM\\_09235](#page-16-4)

<span id="page-48-5"></span>**[SWS\_PHM\_01254] Global Supervision Status at SIGTERM** *Upstream requirements:* [RS\\_HM\\_09222,](#page-16-3) [RS\\_HM\\_09125,](#page-16-1) [RS\\_HM\\_09235](#page-16-4)

all supervision objects) after receiving SIGTERM.c

[tuses](#page-9-7) to kDEACTIVATED after receiving SIGTERM.c

<span id="page-48-3"></span>**7.7.2.1 Handling of watchdog during shutdown**

defined in [\[8\]](#page-10-10) by [SWS\_CORE\_90021] and [SWS\_CORE\_90022].

<span id="page-48-6"></span>**[SWS\_PHM\_01252] Handling of Watchdog after Startup**

[PHM\\_00114](#page-17-5)

Note: Platform Health Management will no more be able to handle the servicing of the

50 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

watchdog once it is shutdown.

Access violation with respect to reporting of checkpoint. 65

<span id="page-50-0"></span>**7.8 Reporting**

d

c

<span id="page-50-1"></span>**7.8.1 Security Events**

*Status:* DRAFT

SEV\_ACCESSVIOLATION\_PHM\_

<span id="page-50-2"></span>**7.8.2 Log Messages**

<span id="page-50-3"></span>**7.8.3 Violation Messages**

*MessageId* 0x80001ffc

*MessageType*

*Info*

*Dlt-Message* InstanceSpecifierMappingIntegrityViolation

DLT\_LOG\_FATAL

location An implementation-defined identifier of the location

{filename}:{linenumber}.

where the violation was detected, for example

DLT messages).

CHECKPOINT

*Upstream requirements:* [RS\\_Ids\\_00810](#page-17-9)

This section lists all security events defined by this functional cluster.

*Name Description ID*

This functional cluster does not define any non-verbose log messages (i.e., modelled

This section lists all violation messages (i.e., DLT messages logged for Violations ac-

*Description* InstanceSpecifier either cannot be resolved in the model in the context of your executable, or it refers to

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

51 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

processIdentifier Identifier of the process that caused the violation. uint8 [encoding UTF-8] NoUnit

instanceSpecifier InstanceSpecifier used to try to create the object. uint8 [encoding UTF-8] NoUnit className Name of the class that was instantiated. uint8 [encoding UTF-8] NoUnit

a model element other than a PortPrototype. String format: "Violation detected in {processIdentifier} at {location}: Invalid InstanceSpecifer {instanceSpecifier} in a constructor of class: {className}"

<span id="page-50-5"></span>uint8 [encoding UTF-8] NoUnit

cording to [SWS\_CORE\_00021]) defined by this functional cluster.

<span id="page-50-4"></span>**[SWS\_PHM\_01340] Security events for PHM**

uint8 [encoding UTF-8] NoUnit

<span id="page-51-2"></span>uint8 [encoding UTF-8] NoUnit

uint8 [encoding UTF-8] NoUnit

*Dlt-Message* PortInterfaceMappingViolation

*Dlt-Message* ProcessMappingViolation

DLT\_LOG\_FATAL

location An implementation-defined identifier of the location

{filename}:{linenumber}.

*Dlt-Message* InstanceSpecifierAlreadyInUseViolation

DLT\_LOG\_FATAL

location An implementation-defined identifier of the location

{filename}:{linenumber}.

where the violation was detected, for example

process"

*MessageId* 0x80001ff9

*MessageType*

*Info*

where the violation was detected, for example

*MessageId* 0x80001ffa

*MessageType*

*Info*

DLT\_LOG\_FATAL

location An implementation-defined identifier of the location

{filename}:{linenumber}.

where the violation was detected, for example

*MessageId* 0x80001ffb

*MessageType*

*Info*

*Description* The type of mapping does not match the expected type of PortInterface: {portInterfaceTypeName}

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

processIdentifier Identifier of the process that caused the violation. uint8 [encoding UTF-8] NoUnit

instanceSpecifier InstanceSpecifier used to try to create the object. uint8 [encoding UTF-8] NoUnit className Name of the class that was instantiated. uint8 [encoding UTF-8] NoUnit

*Description* Matching InstanceRef exists, but no matching (modelled) Process found that matches the (runtime)

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Description* Violation message that is sent in case a constructor in the ara framework was called with an Instance

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

52 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

processIdentifier Identifier of the process that caused the violation. uint8 [encoding UTF-8] NoUnit

instanceSpecifier InstanceSpecifier used to try to create the object. uint8 [encoding UTF-8] NoUnit className Name of the class that was instantiated. uint8 [encoding UTF-8] NoUnit

Specifier already in use in this process. String format: "Violation detected in {processIdentifier} at {location}: InstanceSpecifer {instanceSpecifier} in constructor of class {className} already in use in this

processIdentifier Identifier of the process that caused the violation. uint8 [encoding UTF-8] NoUnit

instanceSpecifier InstanceSpecifier used to try to create the object. uint8 [encoding UTF-8] NoUnit className Name of the class that was instantiated. uint8 [encoding UTF-8] NoUnit

{instanceSpecifier} in a constructor of class: {className}"

<span id="page-51-1"></span>process. String format: "Violation detected in {processIdentifier} at {location}: Invalid InstanceSpecifer

<span id="page-51-0"></span>referenced by a {mappingTypeName}. String format: "Violation detected in {processIdentifier} at {location}: Invalid InstanceSpecifer {instanceSpecifier} in a constructor of class: {className}"

This chapter provides a reference of the APIs defined by this functional cluster. The API is described in the following chapters in tables. Table [8.1](#page-0-0) explains the content that

*Kind:* Defines the kind of the declaration that this API table describes. The following values are

• function (Declaration of a member or non-member function)

*Scope:* Defines the scope that may be a namespace (in case of a class or non-member function) or a

*Exception Safety:* Defines whether a function is exception-safe, not exception safe or conditionally exception safe

*Errors:* Error type (0..\*) List of defined error codes that may be returned by the function with

**Table 8.1: Explanation of an API table**

53 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

*Thread Safety:* Defines whether a function is thread-safe, not thread-safe, or conditional according to [SWS\_CORE\_13200] and [SWS\_CORE\_13202]

Defines the forwarding header file to be included according to [SWS\_CORE\_90001]

Template parameter(s) used to parametrize the template

their recoverability class defined in [RS\_AP\_00160]. APIs can be extended with vendor-specific error codes. These are not part of

Parameter(s) that are passed to the function

Parameter(s) that are returned to the caller

the AUTOSAR SWS specifications

<span id="page-52-0"></span>**8 API specification**

is described in such an API table.

*Forwarding Header*

*Symbol:* Entity name

*Syntax:* Description of C++ syntax *Template Param:* Template parameter

*Parameters (in):* Parameter declaration

*Parameters (out):* Parameter declaration

(0..\*)

(0..\*)

(0..\*)

*Description:* Brief description of the function

*File:*

supported:

• class (Declaration of a class)

• struct (Declaration of a structure) • type alias (Declaration of a type alias) • enumeration (Declaration of an enumeration)

• variable (Declaration of a variable) *Header File:* Defines the header file to be included according to [SWS\_CORE\_90001]

class declaration (in case of a member)

*Return Value:* Return type Type of the value that the function returns

*Exceptions:* List of exceptions that may be thrown from the function

*Violations:* List of violations that may occur in the function

as per [\[SWS\\_PHM\\_01005\]](#page-53-3) whereby: for each inner namespace in the hierarchy, an inner directory shall be created to contain the

<span id="page-53-0"></span>**8.1 Header: ara/phm/supervised\_entities/{<si-namespace-**

[{<si-namespace-derived-directory-path-lower>}/](#page-53-4)[{<phmssi-sn>}.](#page-53-5)h

according to this directory and path/file name convention - a multiple inclusion guard shall be

[{<phmssi-sn>}](#page-53-5) The file name as given by [PhmSupervisedEntityInterface](#page-78-2). [shortName](#page-83-1) converted to lower-case.

// File=ara/phm/supervised\_entities/n/n\_plus\_1/n\_plus\_2/si\_checkpoint.

**derived-directory-path-lower>}/{<phmssi-sn>}.h**

<span id="page-53-6"></span>**[SWS\_PHM\_01002] File name, includes and multiple inclusion guard** d

*Description:* For each modeled [PhmSupervisedEntityInterface](#page-78-2) a header file shall be generated

placed around the whole header file as per [SWS\_CORE\_90002].

<span id="page-53-5"></span>header file

#ifndef N\_NPLUS1\_NPLUS2\_SI\_CHECKPOINT\_H\_ (2) #define N\_NPLUS1\_NPLUS2\_SI\_CHECKPOINT\_H\_ (2)

#endif // N\_NPLUS1\_NPLUS2\_SI\_CHECKPOINT\_H\_ (2)

<span id="page-53-2"></span>**8.1.1.1 ara::phm::supervised\_entities::{<hierarchical-namespace-list-lower-**

<si-namespace-derived-directory-path-lower>}/{<phmssi-sn>}.h"

[namespace](#page-80-1). For each [namespace](#page-80-1) in the **ordered** list: [namespace](#page-80-1)[N+1] shall be an inner

<span id="page-53-3"></span>**[SWS\_PHM\_01005] Checkpoint Header File: service namespace**

*Syntax:* namespace {<hierarchical-namespace-list-lower-skeleton>}

*Description:* The generator shall use the [SymbolProps](#page-85-0) aggregated in the role [PortInterface](#page-80-0).

namespace of [namespace](#page-80-1)[N] converted to lower-case.

54 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

*Kind:* Header File

*Descriptors:*

*Example:*

<span id="page-53-1"></span>**8.1.1 Namespaces**

**skeleton>}**

*Kind:* namespace

*Upstream requirements:* [RS\\_AP\\_00114](#page-16-5)

*Header file:* #include "ara/phm/supervised\_entities/{

*Scope:* namespace ara::phm::supervised\_entities

c

d

c

*Syntax:* ara/phm/supervised\_entities[/](#page-53-4)

<span id="page-53-4"></span>[}](#page-53-4)

...

[{<si-namespace](#page-53-4)[derived-directory](#page-53-4)[path-lower>](#page-53-4)

h (1)

*Shown as "..." in Syntax*. The list of enumerations (checkpoints) for the [PhmSupervisedEntityInterface](#page-78-2). For each checkpoint in [{<phm-checkpoint-list>}](#page-54-7), [\[SWS\\_PHM\\_00425\]](#page-54-5) shall be

<span id="page-54-0"></span>**8.1.2 Non-Member Types**

*Kind:* enumeration

*Symbol:* [{<phmssi-sn>}](#page-54-6) *Underlying type:* std::uint32\_t

*Values:* [{<phm-checkpoint-](#page-54-7)

*Descriptors:* [{<phm-checkpoint-](#page-54-7)

<span id="page-54-3"></span>**8.1.3.1 {<symbol-phm-checkpoint>}**

*Upstream requirements:* [RS\\_PHM\\_00101,](#page-17-0) [RS\\_PHM\\_09241](#page-18-5)

*Header file:* #include "ara/phm/supervised\_entities/{

<span id="page-54-2"></span>**8.1.3 Global Variables**

*Kind:* variable

**[checkpoint>}](#page-54-8)**

[list>](#page-54-7) [}](#page-54-7)

<span id="page-54-7"></span>[list>](#page-54-7) [}](#page-54-7)

d

c

d

<span id="page-54-1"></span>**8.1.2.1 Enumeration: {<phmssi-sn>}**

<span id="page-54-6"></span>[RS\\_AP\\_00127](#page-16-8)

*Scope:* namespace ara::phm::supervised\_entities::{

*Syntax:* enum class [{<phmssi-sn>}](#page-54-6) : std::uint32\_t {...};

*Header file:* #include "ara/phm/supervised\_entities/{

*Forwarding header file:* #include "ara/phm/supervised\_entities/{

<span id="page-54-4"></span>**[SWS\_PHM\_00424] Definition of API enum ara::phm::supervised\_entities:: {<hierarchical-namespace-list-lower-skeleton>}::[{<phmssi-sn>}](#page-54-6)** *Upstream requirements:* [RS\\_PHM\\_00101,](#page-17-0) [RS\\_PHM\\_09241,](#page-18-5) [RS\\_AP\\_00130,](#page-16-6) [RS\\_AP\\_00122,](#page-16-7)

<hierarchical-namespace-list-lower-skeleton>}

--

applied.

<span id="page-54-8"></span><span id="page-54-5"></span>**[SWS\_PHM\_00425] Definition of API variable ara::phm::supervised\_entities:: {<hierarchical-namespace-list-lower-skeleton>}::[{<symbol-phm-](#page-54-8)**

5

55 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

<si-namespace-derived-directory-path-lower>}/{<phmssi-sn>}.h"

*Description:* Defines the checkpoints for the ara::phm::PhmSupervisedEntityInterface

<si-namespace-derived-directory-path-lower>}/[{<phmssi-sn>}](#page-54-6).h"

<si-namespace-derived-directory-path-lower>}/[{<phmssi-sn>}](#page-54-6)\_fwd.h"

The checkpoint enumerator symbol name as given by

The checkpoint enumerator value as given by [PhmCheckpoint](#page-78-3).

[PhmCheckpoint](#page-78-3). [shortName](#page-83-1).

4

*Description:* For each enumeration in [{<phm-checkpoint-list>}](#page-54-7) in [\[SWS\\_PHM\\_00424\]](#page-54-4) there shall exist

enum class MyPhmCheckpoints : std::uint32\_t {

[checkpointId](#page-78-4).

<hierarchical-namespace-list-lower-skeleton>}

*Scope:* namespace ara::phm::supervised\_entities::{

a C++ enumerator declaration.

[{<symbol-phm](#page-54-8)[checkpoint>](#page-54-8)

[{<phm-checkpoint-](#page-55-4)

<span id="page-55-0"></span>**8.2 Header: ara/phm/phm\_error\_domain.h**

<span id="page-55-3"></span>**[SWS\_PHM\_01240] Definition of API enum ara::phm::PhmErrc**

*Syntax:* enum class PhmErrc : ara::core::ErrorDomain::CodeType {...};

*Description:* Defines an enumeration class for the Platform Health Management error codes.

Phm daemon

56 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

<span id="page-55-5"></span>kOfferFailed= 2 Service could not be offered due to failure of communication with

Management will take over by firing the watchdog.

State Management cannot handle the recovery and PlatformHealth

*Syntax:* [{<symbol-phm-checkpoint>}](#page-54-8) = [{<phm-checkpoint-value>};](#page-55-4)

Initializing = 0U, StartupTest = 1U,

InitializingFinished = 2U

*Symbol:* [{<symbol-phm-checkpoint>}](#page-54-8)

[}](#page-54-8)

};

<span id="page-55-1"></span>**8.2.1 Non-Member Types**

<span id="page-55-2"></span>**8.2.1.1 Enumeration: PhmErrc**

*Upstream requirements:* [RS\\_AP\\_00119](#page-16-9)

*Header file:* #include "ara/phm/phm\_error\_domain.h"

*Forwarding header file:* #include "ara/phm/phm\_fwd.h" *Scope:* namespace ara::phm

*Underlying type:* ara::core::ErrorDomain::CodeType

kSMCanNotHandle Recovery= 3

*Kind:* enumeration

*Symbol:* PhmErrc

<span id="page-55-4"></span>[value>](#page-55-4) [}](#page-55-4)

*Type:* --

*Descriptors:*

*Example:*

c

d

*Values:*

c

<span id="page-56-0"></span>**8.2.2 Non-Member Functions**

*Upstream requirements:* [RS\\_AP\\_00119,](#page-16-9) [RS\\_AP\\_00159](#page-16-10)

*Header file:* #include "ara/phm/phm\_error\_domain.h"

Domain &

*Description:* Returns the global PhmErrorDomain object.

*Upstream requirements:* [RS\\_AP\\_00119,](#page-16-9) [RS\\_AP\\_00159](#page-16-10)

*Header file:* #include "ara/phm/phm\_error\_domain.h"

*Parameters (in):* code Error code number.

*Return value:* ara::core::ErrorCode An ErrorCode object.

*Scope:* namespace ara::phm

*Scope:* namespace ara::phm

*Return value:* const ara::core::Error

*Exception Safety:* exception safe *Thread Safety:* thread-safe

**8.2.2.1.2 MakeErrorCode**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Description:* Creates an error code.

<span id="page-56-3"></span>**[SWS\_PHM\_01251] Definition of API function ara::phm::GetPhmDomain**

*Syntax:* constexpr const ara::core::ErrorDomain & GetPhmDomain () noexcept;

<span id="page-56-2"></span>**[SWS\_PHM\_01244] Definition of API function ara::phm::MakeErrorCode**

*Syntax:* constexpr ara::core::ErrorCode MakeErrorCode [\(PhmErrc](#page-55-5) code,

ara::core::ErrorDomain::SupportDataType data) noexcept;

data Vendor defined data associated with the error.

57 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

The global PhmErrorDomain object.

**8.2.2.1.1 GetPhmDomain**

*Kind:* function

<span id="page-56-1"></span>**8.2.2.1 Other**

d

c

d

c

<span id="page-57-0"></span>**8.2.3 Class: PhmErrorDomain**

*Upstream requirements:* [RS\\_AP\\_00119](#page-16-9)

*Header file:* #include "ara/phm/phm\_error\_domain.h"

*Upstream requirements:* [RS\\_AP\\_00119,](#page-16-9) [RS\\_AP\\_00127](#page-16-8)

*Header file:* #include "ara/phm/phm\_error\_domain.h" *Scope:* [class ara::phm::PhmErrorDomain](#page-57-4)

*Description:* Alias for the error code value enumeration.

*Syntax:* using Errc = PhmErrc;

<span id="page-57-4"></span>*Forwarding header file:* #include "ara/phm/phm\_fwd.h" *Scope:* namespace ara::phm *Symbol:* PhmErrorDomain *Base class:* ara::core::ErrorDomain

*Kind:* class

<span id="page-57-1"></span>**8.2.3.1 Public Member Types**

**8.2.3.1.1 Type Alias: Errc**

*Kind:* type alias

*Symbol:* Errc

d

c

d

c

<span id="page-57-2"></span>**[SWS\_PHM\_01241] Definition of API class ara::phm::PhmErrorDomain**

*Syntax:* class PhmErrorDomain final : public ara::core::ErrorDomain {...};

<span id="page-57-3"></span>**[SWS\_PHM\_01245] Definition of API type ara::phm::PhmErrorDomain::Errc**

58 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

*Unique ID:* As per [ara::phm::PhmErrorDomain](#page-57-4) in [SWS\_CORE\_90023] *Description:* Defines the error domain for Platform Health Management.

<span id="page-58-1"></span>**[SWS\_PHM\_01246] Definition of API type ara::phm::PhmErrorDo-**

<span id="page-58-2"></span>**[SWS\_PHM\_01247] Definition of API function ara::phm::PhmErrorDomain::Phm**

59 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

**8.2.3.1.2 Type Alias: Exception**

*Upstream requirements:* [RS\\_AP\\_00119,](#page-16-9) [RS\\_AP\\_00127](#page-16-8)

*Header file:* #include "ara/phm/phm\_error\_domain.h" *Scope:* [class ara::phm::PhmErrorDomain](#page-57-4)

*Syntax:* using Exception = PhmException; *Description:* Alias for the exception base class.

*Upstream requirements:* [RS\\_AP\\_00119,](#page-16-9) [RS\\_AP\\_00159](#page-16-10)

*Header file:* #include "ara/phm/phm\_error\_domain.h" *Scope:* [class ara::phm::PhmErrorDomain](#page-57-4) *Syntax:* PhmErrorDomain () noexcept;

*Description:* Creates a PhmErrorDomain instance.

**main::Exception**

*Kind:* type alias

*Symbol:* Exception

<span id="page-58-0"></span>**8.2.3.2 Public Member Functions**

**8.2.3.2.1.1 Default Constructor**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

**ErrorDomain**

d

c

**8.2.3.2.1 Special Member Functions**

d

c

<span id="page-59-1"></span>**[SWS\_PHM\_01249] Definition of API function ara::phm::PhmErrorDo-**

*Syntax:* const char \* Message (CodeType errorCode) const noexcept override;

<span id="page-59-0"></span>**[SWS\_PHM\_01248] Definition of API function ara::phm::PhmErrorDomain::Name**

60 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

*Return value:* const char \* The message associated with the error code.

**8.2.3.2.2 Member Functions**

*Upstream requirements:* [RS\\_AP\\_00119,](#page-16-9) [RS\\_AP\\_00159](#page-16-10)

*Header file:* #include "ara/phm/phm\_error\_domain.h" *Scope:* [class ara::phm::PhmErrorDomain](#page-57-4)

*Parameters (in):* errorCode The error code number.

*Description:* Returns the message associated with the error code.

*Upstream requirements:* [RS\\_AP\\_00119,](#page-16-9) [RS\\_AP\\_00159](#page-16-10)

*Header file:* #include "ara/phm/phm\_error\_domain.h" *Scope:* [class ara::phm::PhmErrorDomain](#page-57-4)

*Return value:* const char \* "Phm".

*Description:* Returns the name of the error domain.

*Syntax:* const char \* Name () const noexcept override;

**8.2.3.2.2.1 Message**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

**8.2.3.2.2.2 Name**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

**main::Message**

d

c

d

c

<span id="page-60-2"></span>**[SWS\_PHM\_01250] Definition of API function ara::phm::PhmErrorDo-**

*Syntax:* void ThrowAsException (const ara::core::ErrorCode &errorCode) const

exceptions are disabled in the compiler toolchain.

<span id="page-60-1"></span>**[SWS\_PHM\_01242] Definition of API class ara::phm::PhmException**

*Syntax:* class PhmException : public ara::core::Exception {...};

61 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

*Description:* Exception type thrown by Platform Health Management.

As per [SWS\_CORE\_10304], this function does not participate in overload resolution when C++

**8.2.3.2.2.3 ThrowAsException**

*Upstream requirements:* [RS\\_AP\\_00119](#page-16-9)

*Header file:* #include "ara/phm/phm\_error\_domain.h" *Scope:* [class ara::phm::PhmErrorDomain](#page-57-4)

override; *Parameters (in):* errorCode The error to throw.

*Description:* Throws the exception associated with the error code.

**main::ThrowAsException**

*Kind:* function

*Return value:* None

*Exception Safety:* not exception safe *Thread Safety:* thread-safe

<span id="page-60-0"></span>**8.2.4 Class: PhmException**

*Kind:* class

<span id="page-60-3"></span>*Symbol:* PhmException *Base class:* ara::core::Exception

*Upstream requirements:* [RS\\_AP\\_00119](#page-16-9)

*Header file:* #include "ara/phm/phm\_error\_domain.h"

*Forwarding header file:* #include "ara/phm/phm\_fwd.h" *Scope:* namespace ara::phm

d

c

d

c

<span id="page-61-4"></span>**[SWS\_PHM\_01243] Definition of API function ara::phm::PhmException::PhmEx-**

*Syntax:* explicit PhmException (ara::core::ErrorCode errorCode) noexcept;

*Description:* Construct a new PlatformHealthManagement exception object containing an error code.

<span id="page-61-5"></span>**[SWS\_PHM\_01138] Definition of API enum ara::phm::TypeOfSupervision**

*Syntax:* enum class TypeOfSupervision : std::uint32\_t {...}; *Values:* kAliveSupervision= 0 Supervision is of type AliveSupervision.

> <span id="page-61-6"></span>kDeadlineSupervision= 1 Supervision is of type DeadlineSupervision. 5

62 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

<span id="page-61-0"></span>**8.2.4.1 Public Member Functions**

*Upstream requirements:* [RS\\_AP\\_00119,](#page-16-9) [RS\\_AP\\_00159](#page-16-10)

*Header file:* #include "ara/phm/phm\_error\_domain.h" *Scope:* [class ara::phm::PhmException](#page-60-3)

*Parameters (in):* errorCode The error code.

<span id="page-61-1"></span>**8.3 Header: ara/phm/recovery\_action.h**

<span id="page-61-3"></span>**8.3.1.1 Enumeration: TypeOfSupervision**

*Header file:* #include "ara/phm/recovery\_action.h" *Forwarding header file:* #include "ara/phm/phm\_fwd.h" *Scope:* namespace ara::phm *Symbol:* TypeOfSupervision *Underlying type:* std::uint32\_t

*Upstream requirements:* [RS\\_HM\\_09159](#page-16-11)

*Kind:* enumeration

**8.2.4.1.1 Constructors**

**ception**

d

c

d

**8.2.4.1.1.1 PhmException**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-61-2"></span>**8.3.1 Non-Member Types**

4 kLogicalSupervision= 2 Supervision is of type LogicalSupervision.

<span id="page-62-3"></span>**[SWS\_PHM\_01150] Definition of API function ara::phm::RecoveryAc-**

63 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

*Description:* Enumeration of type of supervision. Scoped Enumeration of uint32\_t.

<span id="page-62-2"></span>**[SWS\_PHM\_01140] Definition of API class ara::phm::RecoveryAction**

c

d

c

d

c

<span id="page-62-0"></span>**8.3.2 Class: RecoveryAction**

*Kind:* class

<span id="page-62-4"></span>*Symbol:* RecoveryAction

<span id="page-62-1"></span>**8.3.2.1 Public Member Functions**

**8.3.2.1.1.1 Copy Constructor**

**tion::RecoveryAction**

*Kind:* function

**8.3.2.1.1 Special Member Functions**

*Upstream requirements:* [RS\\_HM\\_09159](#page-16-11)

*Header file:* #include "ara/phm/recovery\_action.h" *Scope:* [class ara::phm::RecoveryAction](#page-62-4)

*Syntax:* RecoveryAction (const RecoveryAction &)=delete; *Description:* The copy constructor for RecoveryAction shall not be used.

*Upstream requirements:* [RS\\_HM\\_09159](#page-16-11)

*Header file:* #include "ara/phm/recovery\_action.h" *Forwarding header file:* #include "ara/phm/phm\_fwd.h" *Scope:* namespace ara::phm

*Syntax:* class RecoveryAction {...}; *Description:* RecoveryAction abstract class.

<span id="page-63-0"></span>**[SWS\_PHM\_01149] Definition of API function ara::phm::RecoveryAc-**

<span id="page-63-1"></span>**[SWS\_PHM\_01152] Definition of API function ara::phm::RecoveryAc-**

64 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

*Syntax:* [RecoveryAction](#page-62-4) & operator= (const [RecoveryAction](#page-62-4) &)=delete;

*Description:* The copy assignment operator for RecoveryAction shall not be used.

**8.3.2.1.1.2 Move Constructor**

*Upstream requirements:* [RS\\_HM\\_09159,](#page-16-11) [RS\\_AP\\_00159](#page-16-10)

*Syntax:* RecoveryAction (RecoveryAction &&ra) noexcept; *Parameters (in):* ra The RecoveryAction object to be moved.

*Header file:* #include "ara/phm/recovery\_action.h" *Scope:* [class ara::phm::RecoveryAction](#page-62-4)

*Description:* Move constructor for RecoveryAction.

**8.3.2.1.1.3 Copy Assignment Operator**

*Upstream requirements:* [RS\\_HM\\_09159](#page-16-11)

*Header file:* #include "ara/phm/recovery\_action.h" *Scope:* [class ara::phm::RecoveryAction](#page-62-4)

*Kind:* function

**tion::RecoveryAction**

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined

d

c

d

c

**tion::operator=**

**8.3.2.1.1.4 Move Assignment Operator**

*Upstream requirements:* [RS\\_HM\\_09159,](#page-16-11) [RS\\_AP\\_00159](#page-16-10)

*Description:* Move assignment operator for RecoveryAction.

*Upstream requirements:* [RS\\_HM\\_09159,](#page-16-11) [RS\\_AP\\_00134](#page-16-12)

*Syntax:* virtual ~RecoveryAction () noexcept;

*Header file:* #include "ara/phm/recovery\_action.h" *Scope:* [class ara::phm::RecoveryAction](#page-62-4)

*Description:* Destructor for RecoveryAction.

*Header file:* #include "ara/phm/recovery\_action.h" *Scope:* [class ara::phm::RecoveryAction](#page-62-4)

**tion::operator=**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

**8.3.2.1.1.5 Destructor**

**tion::~RecoveryAction**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

d

c

d

c

<span id="page-64-1"></span>**[SWS\_PHM\_01151] Definition of API function ara::phm::RecoveryAc-**

<span id="page-64-0"></span>**[SWS\_PHM\_01145] Definition of API function ara::phm::RecoveryAc-**

65 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

*Syntax:* [RecoveryAction](#page-62-4) & operator= [\(RecoveryAction](#page-62-4) &&ra) noexcept;

*Parameters (in):* ra The RecoveryAction object to be moved. *Return value:* RecoveryAction & The moved RecoveryAction object.

InstanceSpecifier either cannot be resolved in the model in the context of your executable, or it refers to a model element other than a PortPrototype. String format: "Violation detected in {process Identifier} at {location}: Invalid InstanceSpecifer {instanceSpecifier}

[RecoveryNotificationToPPortPrototypeMapping](#page-82-0) needs

Matching InstanceRef exists, but no matching (modelled) Process found that matches the (runtime) process. String format: "Violation detected in {processIdentifier} at {location}: Invalid Instance Specifer {instanceSpecifier} in a constructor of class: {className}"

Violation message that is sent in case a constructor in the ara framework was called with an InstanceSpecifier already in use in this process. String format: "Violation detected in {process Identifier} at {location}: InstanceSpecifer {instanceSpecifier} in constructor of class {className} already in use in this process"

[PhmSupervisionRecoveryNotificationInterface](#page-79-0).

in a constructor of class: {className}"

A [PortPrototype](#page-80-2) that is referenced by a

<span id="page-65-0"></span>**[SWS\_PHM\_01141] Definition of API function ara::phm::RecoveryAc-**

*Upstream requirements:* [RS\\_HM\\_09159,](#page-16-11) [RS\\_AP\\_00159,](#page-16-10) [RS\\_AP\\_00170,](#page-16-13) [RS\\_AP\\_00171,](#page-16-14) [RS\\_-](#page-16-15)

*Syntax:* explicit RecoveryAction (const ara::core::InstanceSpecifier &instance)

*Parameters (in):* instance instance specifier to the PPortPrototype of a PhmRecoveryAction Interface

to be typed by a

66 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

[AP\\_00172,](#page-16-15) [RS\\_AP\\_00173](#page-16-16)

**8.3.2.1.2 Constructors**

**tion::RecoveryAction**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Header file:* #include "ara/phm/recovery\_action.h" *Scope:* [class ara::phm::RecoveryAction](#page-62-4)

noexcept;

[InstanceSpeci](#page-50-5)[fierMappingIn](#page-50-5)[tegrityViolation](#page-50-5)

[PortInterfaceMap](#page-51-0)[pingViolation](#page-51-0)

[ProcessMappingVio-](#page-51-1)

[InstanceSpecifier-](#page-51-2)[AlreadyInUseViola-](#page-51-2)

[lation](#page-51-1)

[tion](#page-51-2)

*Description:* Creation of an RecoveryAction.

d

*Violations:*

c

**8.3.2.1.2.1 RecoveryAction**

<span id="page-66-5"></span>Service could not be offered due to failure of communication with

<span id="page-66-1"></span>**[SWS\_PHM\_01143] Definition of API function ara::phm::RecoveryAction::Offer**

*Return value:* ara::core::Result< void > A Result, being either empty or containing any of the errors defined below.

Phm daemon

<span id="page-66-0"></span>**[SWS\_PHM\_01142] Definition of API function ara::phm::RecoveryAc-**

<span id="page-66-2"></span>recovery.

5

67 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

*Return value:* ara::core::Future< void > void if recovery is successful, otherwise it returns kSMCanNot

<span id="page-66-4"></span>supervision The type of elementary supervision which failed.

HandleRecovery error

ara::exec::ExecutionErrorEvent &executionError, [TypeOfSupervision](#page-61-6)

<span id="page-66-3"></span>executionError Information on detected error, shall give further information for error

*Syntax:* virtual ara::core::Future< void > RecoveryHandler (const

supervision) noexcept=0;

**8.3.2.1.3 Member Functions**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

**8.3.2.1.3.2 RecoveryHandler**

**tion::RecoveryHandler**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Parameters (in):*

*Upstream requirements:* [RS\\_HM\\_09159,](#page-16-11) [RS\\_AP\\_00159](#page-16-10)

*Syntax:* ara::core::Result< void > Offer () noexcept;

*Errors:* PhmErrc::kOfferFailed rollback\_semantics

*Description:* Enables potential invocations of RecoveryHandler.

*Upstream requirements:* [RS\\_HM\\_09159,](#page-16-11) [RS\\_AP\\_00159](#page-16-10)

*Header file:* #include "ara/phm/recovery\_action.h" *Scope:* [class ara::phm::RecoveryAction](#page-62-4)

*Header file:* #include "ara/phm/recovery\_action.h" *Scope:* [class ara::phm::RecoveryAction](#page-62-4)

**8.3.2.1.3.1 Offer**

d

c

d

4

<span id="page-67-0"></span>**[SWS\_PHM\_01144] Definition of API function ara::phm::RecoveryAction::Stop**

68 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

HandleRecovery State Management cannot handle the recovery and PlatformHealth

The handler invocation needs to be enabled before by a call of RecoveryAction::Offer.

Management will take over by firing the watchdog.

*Errors:* PhmErrc::kSMCanNot rollback\_semantics

*Description:* RecoveryHandler to be invoked by PHM.

*Upstream requirements:* [RS\\_HM\\_09159,](#page-16-11) [RS\\_AP\\_00159](#page-16-10)

*Header file:* #include "ara/phm/recovery\_action.h" *Scope:* [class ara::phm::RecoveryAction](#page-62-4) *Syntax:* void StopOffer () noexcept;

*Description:* Disables invocations of RecoveryHandler.

c

**Offer**

d

c

**8.3.2.1.3.3 StopOffer**

*Kind:* function

<span id="page-67-1"></span>*Return value:* None

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

<span id="page-68-0"></span>**8.4 Header: ara/phm/supervised\_entity.h**

<span id="page-68-2"></span>**8.4.1.1 Enumeration: ElementarySupervisionStatus**

<span id="page-68-5"></span>**[SWS\_PHM\_01358] Definition of API enum ara::phm::ElementarySupervisionSta-**

*Syntax:* enum class ElementarySupervisionStatus : std::uint32\_t {...};

kDeactivated= 4 Supervision is not active. *Description:* Enumeration of elementary supervision status. Scoped Enumeration of uint32\_t.

<span id="page-68-6"></span>kOK= 0 Supervision is active and no failure is present.

kExpired= 2 A failure was detected and qualified.

<span id="page-68-4"></span>**[SWS\_PHM\_01137] Definition of API enum ara::phm::GlobalSupervisionStatus**

*Syntax:* enum class GlobalSupervisionStatus : std::uint32\_t {...};

*Values:* kOK= 0 At least one Elementary Supervision corresponding to the Global

5

69 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

<span id="page-68-7"></span>Supervision is in status kOK and none in status kFailed or kExpired.

kFailed= 1 A failure was detected but still within tolerance/debouncing.

<span id="page-68-1"></span>**8.4.1 Non-Member Types**

*Upstream requirements:* [RS\\_HM\\_09237](#page-17-10)

*Header file:* #include "ara/phm/supervised\_entity.h"

<span id="page-68-3"></span>**8.4.1.2 Enumeration: GlobalSupervisionStatus**

*Header file:* #include "ara/phm/supervised\_entity.h"

*Forwarding header file:* #include "ara/phm/phm\_fwd.h" *Scope:* namespace ara::phm *Symbol:* GlobalSupervisionStatus

*Upstream requirements:* [RS\\_HM\\_09237](#page-17-10)

*Kind:* enumeration

*Underlying type:* std::uint32\_t

*Forwarding header file:* #include "ara/phm/phm\_fwd.h" *Scope:* namespace ara::phm *Symbol:* ElementarySupervisionStatus

*Kind:* enumeration

*Underlying type:* std::uint32\_t

**tus**

d

*Values:*

c

d

Supervision is in status kFailed but none in status kExpired.

Supervision is in status kExpired but the time elapsed since reaching kExpired has not exceeded the tolerance.

Supervision is in status kExpired and the time elapsed since

4

*Description:* Enumeration of global supervision status. Scoped Enumeration of uint32\_t.

<span id="page-69-3"></span>**[SWS\_PHM\_01132] Definition of API class ara::phm::SupervisedEntity**

<span id="page-69-2"></span>class SupervisedEntity final {...};

*Template param:* typename EnumT An enum type that contains a list of checkpoint identifier

70 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

c

d

c

<span id="page-69-0"></span>**8.4.2 Class: SupervisedEntity**

*Kind:* class

*Upstream requirements:* [RS\\_PHM\\_00101](#page-17-0)

*Header file:* #include "ara/phm/supervised\_entity.h"

*Forwarding header file:* #include "ara/phm/phm\_fwd.h" *Scope:* namespace ara::phm *Symbol:* SupervisedEntity

*Syntax:* template <typename EnumT>

*Description:* SupervisedEntity Class.

kFailed= 1 At least one Elementary Supervision corresponding to the Global

kExpired= 2 At least one Elementary Supervision corresponding to the Global

<span id="page-69-1"></span>kStopped= 3 At least one Elementary Supervision corresponding to the Global

Supervision are in status kDeactivated.

kDeactivated= 4 All Elementary Supervisions corresponding to the Global

reaching kExpired has exceeded the tolerance.

<span id="page-70-0"></span>**8.4.2.1 Public Member Functions**

**8.4.2.1.1.1 Copy Constructor**

**tity::SupervisedEntity**

*Kind:* function

**8.4.2.1.1.2 Move Constructor**

**tity::SupervisedEntity**

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined

d

c

d

c

**8.4.2.1.1 Special Member Functions**

*Upstream requirements:* [RS\\_PHM\\_00101,](#page-17-0) [RS\\_PHM\\_09240](#page-18-6)

*Syntax:* SupervisedEntity (const SupervisedEntity &se)=delete;

*Upstream requirements:* [RS\\_PHM\\_00101,](#page-17-0) [RS\\_PHM\\_09240,](#page-18-6) [RS\\_AP\\_00159](#page-16-10)

*Syntax:* SupervisedEntity (SupervisedEntity &&se) noexcept; *Parameters (in):* se The SupervisedEntity object to be moved.

*Description:* The copy constructor for SupervisedEntity shall not be used.

*Header file:* #include "ara/phm/supervised\_entity.h" *Scope:* [class ara::phm::SupervisedEntity](#page-69-2)

*Header file:* #include "ara/phm/supervised\_entity.h" *Scope:* [class ara::phm::SupervisedEntity](#page-69-2)

*Description:* Move constructor for SupervisedEntity.

<span id="page-70-2"></span>**[SWS\_PHM\_01212] Definition of API function ara::phm::SupervisedEn-**

<span id="page-70-1"></span>**[SWS\_PHM\_01214] Definition of API function ara::phm::SupervisedEn-**

71 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

**8.4.2.1.1.3 Move Assignment Operator**

*Header file:* #include "ara/phm/supervised\_entity.h" *Scope:* [class ara::phm::SupervisedEntity](#page-69-2)

*Description:* Move assignment operator for SupervisedEntity.

*Upstream requirements:* [RS\\_PHM\\_00101,](#page-17-0) [RS\\_PHM\\_09240](#page-18-6)

*Header file:* #include "ara/phm/supervised\_entity.h" *Scope:* [class ara::phm::SupervisedEntity](#page-69-2)

**8.4.2.1.1.4 Copy Assignment Operator**

**tity::operator=**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

d

c

d

c

**tity::operator=**

*Kind:* function

<span id="page-71-0"></span>**[SWS\_PHM\_01215] Definition of API function ara::phm::SupervisedEn-**

*Upstream requirements:* [RS\\_PHM\\_00101,](#page-17-0) [RS\\_PHM\\_09240,](#page-18-6) [RS\\_AP\\_00159](#page-16-10)

*Parameters (in):* se The SupervisedEntity object to be moved. *Return value:* SupervisedEntity & The moved SupervisedEntity object.

*Syntax:* [SupervisedEntity](#page-69-2) & operator= [\(SupervisedEntity](#page-69-2) &&se) noexcept;

<span id="page-71-1"></span>**[SWS\_PHM\_01213] Definition of API function ara::phm::SupervisedEn-**

*Syntax:* [SupervisedEntity](#page-69-2) & operator= (const [SupervisedEntity](#page-69-2) &se)=delete;

72 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

*Description:* The copy assignment operator for SupervisedEntity shall not be used.

<span id="page-72-0"></span>**[SWS\_PHM\_01211] Definition of API function ara::phm::SupervisedEn-**

<span id="page-72-1"></span>**[SWS\_PHM\_01123] Definition of API function ara::phm::SupervisedEn-**

*Upstream requirements:* [RS\\_PHM\\_00101,](#page-17-0) [RS\\_AP\\_00159,](#page-16-10) [RS\\_AP\\_00170,](#page-16-13) [RS\\_AP\\_00171,](#page-16-14) [RS\\_-](#page-16-15)

InstanceSpecifier either cannot be resolved in the model in the context of your executable, or it refers to a model element other than a PortPrototype. String format: "Violation detected in {process Identifier} at {location}: Invalid InstanceSpecifer {instanceSpecifier}

[PhmSupervisedEntityInterface](#page-78-2) needs to be referenced by a

in a constructor of class: {className}"

A [PortPrototype](#page-80-2) that is typed by a

[SupervisionCheckpoint](#page-84-1).

5

73 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

[AP\\_00172,](#page-16-15) [RS\\_AP\\_00173](#page-16-16)

*Parameters (in):* instance instance specifier of the supervised entity.

*Syntax:* explicit SupervisedEntity (const ara::core::InstanceSpecifier

*Upstream requirements:* [RS\\_PHM\\_00101,](#page-17-0) [RS\\_PHM\\_09240,](#page-18-6) [RS\\_AP\\_00134](#page-16-12)

**8.4.2.1.1.5 Destructor**

**tity::~SupervisedEntity**

*Kind:* function

**8.4.2.1.2 Constructors**

**tity::SupervisedEntity**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Header file:* #include "ara/phm/supervised\_entity.h" *Scope:* [class ara::phm::SupervisedEntity](#page-69-2)

&instance) noexcept;

[InstanceSpeci](#page-50-5)[fierMappingIn](#page-50-5)[tegrityViolation](#page-50-5)

[PortInterfaceMap](#page-51-0)[pingViolation](#page-51-0)

**8.4.2.1.2.1 SupervisedEntity**

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Header file:* #include "ara/phm/supervised\_entity.h" *Scope:* [class ara::phm::SupervisedEntity](#page-69-2) *Syntax:* ~SupervisedEntity () noexcept;

*Description:* Destructor of a SupervisedEntity.

d

c

d

*Violations:*

A wrong process is trying to create this SupervisedEntity object (i.e. none of the corresponding SupervisionCheckpoint references

<span id="page-73-1"></span>ReportCheckpoint was invoked by a process which is not modelled by the corresponding [SupervisionCheckpoint](#page-84-1).process

Violation message that is sent in case a constructor in the ara framework was called with an InstanceSpecifier already in use in this process. String format: "Violation detected in {process Identifier} at {location}: InstanceSpecifer {instanceSpecifier} in constructor of class {className} already in use in this process"

includes a reference to the current process).

4

<span id="page-73-0"></span>**[SWS\_PHM\_01127] Definition of API function ara::phm::SupervisedEn-**

reference.

74 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

[ProcessMappingVio-](#page-51-1)

[InstanceSpecifier-](#page-51-2)[AlreadyInUseViola-](#page-51-2)

*Upstream requirements:* [RS\\_PHM\\_00101,](#page-17-0) [RS\\_AP\\_00159](#page-16-10)

*Parameters (in):* checkpointId checkpoint identifier.

missionsViolation

*Description:* Reports an occurrence of a Checkpoint.

*Syntax:* void ReportCheckpoint (EnumT checkpointId) noexcept;

*Header file:* #include "ara/phm/supervised\_entity.h" *Scope:* [class ara::phm::SupervisedEntity](#page-69-2)

[lation](#page-51-1)

[tion](#page-51-2)

*Description:* Creation of a SupervisedEntity.

**8.4.2.1.3 Member Functions**

**8.4.2.1.3.1 ReportCheckpoint**

**tity::ReportCheckpoint**

*Kind:* function

*Return value:* None

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Violations:* InsufficientPer-

c

d

c

[Platform Health Management](#page-9-0) does not specify any [AUTOSAR Adaptive](#page-8-1)

75 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

<span id="page-74-0"></span>**9 Service Interfaces**

[Platform](#page-8-1) Service Interface.

The configuration model of this functional cluster is defined in [\[12\]](#page-10-14). This chapter defines the default values for attributes and semantic constraints for elements specified in [\[12\]](#page-10-14)

Platform Health Management is configured using [PlatformHealthManage](#page-79-1)[mentContribution](#page-79-1)s and their contents. The reporting to State Management is

This functional cluster does not define any default values for attributes specified in

This section defines semantic constraints for elements specified in [\[12\]](#page-10-14) that are part of

<span id="page-75-3"></span>**[SWS\_PHM\_CONSTR\_00001] Configurable Namespace for PlatformHealthManagement** d[PlatformHealthManagementInterface](#page-79-2).[namespace](#page-80-1) shall exist for

76 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

configured using [PhmSupervisionRecoveryNotificationInterface](#page-79-0).

that are part of the configuration model of this functional cluster.

<span id="page-75-0"></span>**10 Configuration**

<span id="page-75-1"></span>**10.1 Default Values**

<span id="page-75-2"></span>**10.2 Semantic Constraints**

[PhmSupervisedEntityInterface](#page-78-2).c

the configuration model of this functional cluster.

[\[12\]](#page-10-14).

compares the amount of received Alive Indications for the SupervisionCheckpoint against the expectedAlive

SupervisionCheckpoint within the aliveReferenceCycle.

ReferenceCycles with incorrect/failed AliveSupervision.

Checkpoint that are acceptable to be additional to the expectedAliveIndications within the aliveReferenceCycle.

Checkpoint that are acceptable to be missing to the expectedAliveIndications within the aliveReferenceCycle.

as the terminating checkpoint of this AliveSupervision.

announced its start of termination by reporting

is considered to be met for transition.

considered to be met for transition.

Supervision.

<span id="page-76-0"></span>**A Mentioned Manifest Elements**

*Note* Defines an AliveSupervision for one checkpoint.

*Attribute Type Mult. Kind Note*

*Aggregated by* [GlobalSupervision.](#page-77-1)[aliveSupervision](#page-77-2)

Chapter is generated.

<span id="page-76-3"></span>aliveReference Cycle

expectedAlive Indications

<span id="page-76-6"></span>failedReference Cycles Tolerance

terminating Checkpoint

terminating Checkpoint TimeoutUntil Termination

*Class* **DeadlineSupervision**

*Note* Defines an DeadlineSupervision for one transition.

*Attribute Type Mult. Kind Note*

*Aggregated by* [GlobalSupervision.](#page-77-1)[deadlineSupervision](#page-77-3)

*Class* **AliveSupervision**

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained directly in the scope of describing specific meta-model semantics. For further details,

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement

<span id="page-76-2"></span>checkpoint [SupervisionCheckpoint](#page-84-1) 0..1 ref Reference to a checkpoint in the context of Alive

<span id="page-76-1"></span>TimeValue 0..1 attr Time period at which the Alive Supervision mechanism

Indications.

Supervision.

PositiveInteger 0..1 attr Defines the amount of expected Alive Indications of the

<span id="page-76-4"></span>[SupervisionCheckpoint](#page-84-1) 0..1 ref Reference to the SupervisionCheckpoint which is defined

terminatingCheckpoint.

<span id="page-76-5"></span>TimeValue 0..1 attr Defines the time a process shall terminate after it has

PositiveInteger 0..1 attr This attribute defines the acceptable amount of alive

maxMargin PositiveInteger 0..1 attr Defines the amount of Alive Indications of the Supervision

minMargin PositiveInteger 0..1 attr Defines the amount of Alive Indications of the Supervision

<span id="page-76-7"></span>**Table A.1: AliveSupervision**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement

maxDeadline TimeValue 0..1 attr Defines the longest time span before which the deadline

minDeadline TimeValue 0..1 attr Defines the shortest time span after which the deadline is

**Table A.2: DeadlineSupervision**

77 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

transition CheckpointTransition 0..1 ref Reference to the transition in the context of a Deadline

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *PhmSupervision*, *[Referrable](#page-83-2)*

please refer chapters corresponding to below mentioned tables in [\[12\]](#page-10-14).

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *PhmSupervision*, *[Referrable](#page-83-2)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement *Note* This element defines a collection of AliveSupervisions, DeadlineSupervisions, and LogicalSupervisions

noSupervision [NoSupervision](#page-78-1) \* aggr Collection of NoSupervisions in the context of this Global

transition CheckpointTransition \* aggr Collection of CheckpointTransitions in the context of this

<span id="page-77-0"></span>**Table A.3: GlobalSupervision**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement

finalCheckpoint [SupervisionCheckpoint](#page-84-1) \* ref Reference to the final Checkpoint(s) for this Logical

initialCheckpoint [SupervisionCheckpoint](#page-84-1) \* ref Reference to the initial Checkpoint(s) for this Logical

transition CheckpointTransition \* ref Reference to the transitions for this LogicalSupervision.

**Table A.4: LogicalSupervision**

78 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

*Note* Defines a LogicalSupervision graph consisting of transitions, initial- and final checkpoints.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *PhmSupervision*, *[Referrable](#page-83-2)*

<span id="page-77-2"></span>[AliveSupervision](#page-76-1) \* aggr Collection of AliveSupervisions in the context of this

<span id="page-77-3"></span>[DeadlineSupervision](#page-76-7) \* aggr Collection of DeadlineSupervisions in the context of this

<span id="page-77-4"></span>[LogicalSupervision](#page-77-0) \* aggr Collection of LogicalSupervisions in the context of this

GlobalSupervision.

GlobalSupervision.

GlobalSupervision.

GlobalSupervision. **Stereotypes:** atpSplitable

GlobalSupervision.

Supervision.

Supervision.

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=30

**Tags:** atp.Splitkey=supervisionMode.shortName

Supervision.

[SupervisionMode](#page-84-4) \* aggr Collection of SupervisionModes in the context of this

\* aggr Definition of No Checkpoint Supervision.

<span id="page-77-1"></span>in order to provide an aggregated supervision state.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-83-2) Aggregated by* [PlatformHealthManagementContribution](#page-79-1)[.globalSupervision](#page-79-3) *Attribute Type Mult. Kind Note*

*Class* **GlobalSupervision**

<span id="page-77-6"></span><span id="page-77-5"></span>[NoCheckpoint](#page-78-0) [Supervision](#page-78-0)

*Class* **LogicalSupervision**

*Aggregated by* [GlobalSupervision.](#page-77-1)[logicalSupervision](#page-77-4)

*Attribute Type Mult. Kind Note*

alive Supervision

deadline Supervision

logical Supervision

noCheckpoint Supervision

<span id="page-77-7"></span>supervision Mode

<span id="page-78-0"></span>shall not be considered for any kind of supervision.

represents the Supervised Entity instance.

reporting of this Checkpoint to the Phm.

**InstanceRef implemented by:** RPortPrototypeIn

**Stereotypes:** atpUriDef

ExecutableInstanceRef

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement

checkpoint [SupervisionCheckpoint](#page-84-1) \* ref Reference to the set of SupervisionCheckpoints which

<span id="page-78-1"></span>**Table A.5: NoCheckpointSupervision**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement *Note* Defines explicitly that NO supervision shall be applied for a specific Supervised Entity instance.

process [Process](#page-81-1) 0..1 ref Reference to the Process this NoSupervision applies to.

<span id="page-78-3"></span>**Table A.6: NoSupervision**

*Note* This meta-class provides the ability to implement a checkpoint for interaction with the Platform Health

<span id="page-78-4"></span>checkpointId PositiveInteger 0..1 attr Defines the numeric value which is used to indicate the

<span id="page-78-2"></span>**Table A.7: PhmCheckpoint**

*Note* This meta-class provides the ability to implement a PortInterface for interaction with the Platform Health

<span id="page-78-5"></span>checkpoint [PhmCheckpoint](#page-78-3) \* aggr Defines the set of checkpoints which can be reported on

**Table A.8: PhmSupervisedEntityInterface**

79 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PlatformHealthManagementInterface](#page-79-2)*, *[Port](#page-80-0)*

this supervised entity.

**Tags:** atp.recommendedPackage=PlatformHealthManagementInterfaces *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

RPortPrototype 0..1 iref Instance reference to the RPortPrototype which

*Note* Defines explicitly that NO supervision shall be applied for a set of SupervisionCheckpoints.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *PhmSupervision*, *[Referrable](#page-83-2)*

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *PhmSupervision*, *[Referrable](#page-83-2)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Base ARObject*, *AtpFeature*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-83-2) Aggregated by AtpClassifier*.atpFeature, [PhmSupervisedEntityInterface.](#page-78-2)[checkpoint](#page-78-5)

*Class* **NoCheckpointSupervision**

*Class* **NoSupervision**

*Class* **PhmCheckpoint**

targetPhm Supervised Entity

*Aggregated by* [GlobalSupervision.](#page-77-1)[noSupervision](#page-77-6)

*Attribute Type Mult. Kind Note*

Management Supervised Entity.

*Attribute Type Mult. Kind Note*

Management Supervised Entity.

*Attribute Type Mult. Kind Note*

*[Interface](#page-80-0)*, *[Referrable](#page-83-2)*

*Aggregated by* ARPackage.element

*Class* **PhmSupervisedEntityInterface**

*Aggregated by* [GlobalSupervision.](#page-77-1)[noCheckpointSupervision](#page-77-5) *Attribute Type Mult. Kind Note*

*Class* **PhmSupervisionRecoveryNotificationInterface**

*Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note*

SupervisionMode Condition

*Class PlatformHealthManagementInterface* (abstract)

Health Management.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Class* **PlatformHealthManagementContribution**

<span id="page-79-0"></span>notification.

*Aggregated by* ARPackage.element

*Aggregated by* ARPackage.element

global Supervision

supervision ModeCondition

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Note* This meta-class represents a PortInterface that can be taken for implementing a PHM Supervision

**Table A.9: PhmSupervisionRecoveryNotificationInterface**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement

**Tags:** atp.recommendedPackage=PlatformHealthManagementContributions *Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-83-2)*, *UploadableDeploymentElement*, *UploadablePackageElement*

<span id="page-79-4"></span>checkpoint [SupervisionCheckpoint](#page-84-1) \* aggr Collection of checkpoints in the context of a Platform

healthChannel HealthChannel \* aggr Collection of HealthChannels in the context of a Platform

**Table A.10: PlatformHealthManagementContribution**

*Note* This meta-class provides the abstract ability to define a PortInterface for the interaction with Platform

<span id="page-79-2"></span>5

80 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

**Tags:**

<span id="page-79-3"></span>[GlobalSupervision](#page-77-1) \* aggr Collection of GlobalSupervisions in the context of a

**Tags:**

**Tags:**

**Tags:**

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PhmAbstractRecoveryNotificationInterface*,

<span id="page-79-1"></span>HealthManagementContribution. **Stereotypes:** atpSplitable

atp.Splitkey=checkpoint.shortName

PlatformHealthManagementContribution.

atp.Splitkey=globalSupervision.shortName

xml.sequenceOffset=10

**Stereotypes:** atpSplitable

xml.sequenceOffset=30

xml.sequenceOffset=40

**Stereotypes:** atpSplitable

xml.sequenceOffset=20

HealthManagementContribution. **Stereotypes:** atpSplitable

atp.Splitkey=healthChannel.shortName

\* aggr Collection of SupervisionModeConditions in the context of a PlatformHealthManagementContribution.

atp.Splitkey=supervisionModeCondition.shortName

**Tags:** atp.recommendedPackage=PlatformHealthManagementInterfaces *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

*[PlatformHealthManagementInterface](#page-79-2)*, *[PortInterface](#page-80-0)*, *[Referrable](#page-83-2)*

*Note* This element defines a contribution to the Platform Health Management.

of a hierarchical namespace applicable for the generation of code artifacts out of the definition of a ServiceInterface.

4

<span id="page-80-0"></span>**Table A.11: PlatformHealthManagementInterface**

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-83-2) Subclasses AbstractRawDataStreamInterface*, *AbstractSynchronizedTimeBaseInterface*, ClientServerInterface,

<span id="page-80-2"></span>**Table A.12: PortInterface**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-83-2)*

ModePortAnnotation \* aggr Annotations on this mode port.

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

5

81 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

*CryptoInterface*, *DataInterface*, *DiagnosticPortInterface*, FirewallStateSwitchInterface, *IdsmAbstractPort Interface*, LogAndTraceInterface, ModeSwitchInterface, NetworkManagementPortInterface, *Persistency Interface*, *[PlatformHealthManagementInterface](#page-79-2)*, ServiceInterface, *StateManagementPortInterface*,

<span id="page-80-1"></span>[SymbolProps](#page-85-0) \* aggr This represents the SymbolProps used for the definition

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

0..1 aggr Annotations on this delegated port.

**Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=namespace.shortName

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-80-0)*, *[Referrable](#page-83-2) Subclasses PhmAbstractRecoveryNotificationInterface*, PhmRecoveryActionInterface, [PhmSupervisedEntityInterface](#page-78-2)

*Class PlatformHealthManagementInterface* (abstract)

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Aggregated by* ARPackage.element

*Class PortInterface* (abstract)

TriggerInterface

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Aggregated by AtpClassifier*.atpFeature, *[SwComponentType](#page-84-0)*[.port](#page-85-1) *Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

*Class PortPrototype* (abstract)

existence of ports.

DelegatedPort Annotation

Annotation

IoHwAbstractionServer

namespace (ordered)

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

qualification of the semantics of a PortPrototype.

design-time representation for the Process that owns the

numberOfRestartAttempts = "0" OR Attribute not existing,

This attribute is used to support the modeling of execution dependencies that utilize the condition of process state. Please note that the process states may not be modeled arbitrarily at any stage of the AUTOSAR workflow because the supported states are standardized in the context of the SWS Execution Management [\[9\]](#page-10-11).

numberOfRestartAttempts = "1", start a second time

\* aggr Collection of annotations of this ports sender/receiver

4

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *Identifiable*,

design ProcessDesign 0..1 ref This reference represents the identification of the

preMapping Boolean 0..1 attr This attribute describes whether the executable is

**Table A.14: Process**

82 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

executable Executable \* ref Reference to executable that is executed in the process.

*Note* This meta-class provides information required to execute the referenced Executable.

**Table A.13: PortPrototype**

PortPrototypeProps 0..1 aggr This attribute allows for the definition of further

\* aggr Annotations on this parameter port.

communication.

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-83-2)*, *UploadableDeploymentElement*, *Uploadable*

reference.

String 0..1 attr This attribute specifies which functional cluster the

PositiveInteger 0..1 attr This attribute defines how often a process shall be

start once

**Stereotypes:** atpUriDef

Process is affiliated with.

restarted if the start fails.

preloaded into the memory.

\* aggr Applicable startup configurations.

0..1 aggr Set of Process States that are defined for the process.

*Class PortPrototype* (abstract)

ParameterPort Annotation

SenderReceiver Annotation

*PackageElement*

*Attribute Type Mult. Kind Note*

ModeDeclarationGroup

StateDependentStartup

Prototype

Config

*Aggregated by* ARPackage.element

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

<span id="page-81-1"></span>**Tags:** atp.recommendedPackage=Processes

parameterPort Annotation

portPrototype Props

senderReceiver Annotation

<span id="page-81-0"></span>functionCluster Affiliation

numberOf RestartAttempts

processState Machine

stateDependent StartupConfig

*Class* **Process**

triggerPort Annotation

Management and Platform Health Management reports to State Management if the Process terminates unexpectedly or violates its supervision. It shall give further error information for error recovery.

*Class* **ProcessExecutionError**

*Aggregated by* ARPackage.element

*Class* **RecoveryNotification**

*Aggregated by* ARPackage.element

*Aggregated by* ARPackage.element

<span id="page-82-3"></span>recovery Notification Timeout

recovery Notification Management software.

*Attribute Type Mult. Kind Note*

*Class* **RecoveryNotificationToPPortPrototypeMapping**

*Attribute Type Mult. Kind Note*

<span id="page-82-1"></span>semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=ProcessExecutionErrors

**Tags:** atp.recommendedPackage=RecoveryNotifications

*Note* This meta-class has the ability to describe the value of a execution error along with a documentation of its

executionError PositiveInteger 0..1 attr This attribute defines the numeric value which Execution

<span id="page-82-2"></span>**Table A.15: ProcessExecutionError**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement *Note* This meta-class represents a PHM action that can trigger a recovery operation inside a piece of State

**Table A.16: RecoveryNotification**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement *Note* This meta-class represents the ability to associate a RecoveryNotification to a PPortPrototype while also being able to identify the respective Process in which the actual recovery executes.

**Tags:** atp.recommendedPackage=RecoveryNotificationMappings

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-83-2)*, *UploadableDeploymentElement*, *UploadablePackageElement*

process [Process](#page-81-1) 0..1 ref Reference to the process which represents the State

recoveryAction PPortPrototype 0..1 iref This reference identifies the PortPrototype to be

TimeValue 0..1 attr The maximum acceptable amount of time (in seconds),

<span id="page-82-0"></span>the notification.

be applied to.

[RecoveryNotification](#page-82-2) 0..1 ref This reference identifies the applicable Recovery

**Table A.17: RecoveryNotificationToPPortPrototypeMapping**

83 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

ExecutableInstanceRef

Notification to be mapped.

Platform Health Management waits for an

acknowledgement by State Management after sending

Management instance that the recovery notification shall

**InstanceRef implemented by:** PPortPrototypeIn

addressed as part of a PHM recovery.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-83-2)*, *UploadableDeploymentElement*, *UploadablePackageElement*

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-83-2)*, *UploadableDeploymentElement*, *UploadablePackageElement*

needs to be unique within its context and is intended for humans but even more for technical reference.

variables that shall be added to the respective Process's

child Processes. When setting this parameter to true two things should be kept in mind: 1) safety and security implication of this configuration, 2) the fact that Process will assume management responsibilities for child Processes (i.e. it will be responsible for terminating

command-line arguments applicable to the enclosing

scheduling policy for the initial thread of the application.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

*Class Referrable* (abstract)

*Base ARObject*

shortName Fragment

environment Variable

permissionTo CreateChild Process

process Argument (ordered)

scheduling Policy

scheduling Priority

termination Behavior

*Class* **StartupConfig**

*Aggregated by* ARPackage.element

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

*Attribute Type Mult. Kind Note*

TerminationBehavior

Enum

*Note* This meta-class represents a reusable startup configuration for processes.. **Tags:** atp.recommendedPackage=StartupConfigs

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-83-1"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

RequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

<span id="page-83-2"></span>VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, ExclusiveAreaNestingOrder, *HwDescription Entity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, Pnc MappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, Someip

**Tags:**

TagWithOptionalValue \* aggr This aggregation represents the collection of environment

error

ProcessArgument \* aggr This aggregation represents the collection of

String 0..1 attr This attribute represents the ability to define the

Integer 0..1 attr This is the scheduling priority requested by the

5

84 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

Boolean 0..1 attr This attribute defines if Process is permitted to create

environment prior to launch.

Processes that it creates).

0..1 attr This attribute defines the termination behavior of the

StartupConfig.

application itself.

Process.

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-83-0"></span>**Table A.18: Referrable**

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-83-2)*, *UploadableDeploymentElement*, *UploadablePackageElement*

executionError [ProcessExecutionError](#page-82-1) 0..1 ref this reference is used to identify the applicable execution

launching and terminating the process depending on the

reporting of this SupervisionCheckpoint to the Phm.

**InstanceRef implemented by:** PhmCheckpointIn

active in this specific SupervisionMode.

under which the configuration made under this SupervisionMode are to be applied).

0..1 ref Reference to SupervisionModeCondition (Condition

of time with EXPIRED supervision status of the enclosing GlobalSupervision before it is considered STOPPED.

context of a PortInterface. **Stereotypes:** atpUriDef

ExecutableInstanceRef

monitored.

PhmSupervision \* ref The reference defines which PhmSupervisions shall be

TimeValue 0..1 attr Defines in this SupervisionMode the acceptable amount

4

timeout EnterExitTimeout 0..1 aggr This aggregation can be used to specify the timeouts for

<span id="page-84-1"></span>**Table A.19: StartupConfig**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement *Note* This element contains an instance reference to a RPortPrototype representing a checkpoint for Platform

checkpointId PositiveInteger 0..1 attr Defines the numeric value which is used to identify the

phmCheckpoint [PhmCheckpoint](#page-78-3) 0..1 iref Instance reference to the PhmCheckpoint defined in the

<span id="page-84-4"></span>**Table A.20: SupervisionCheckpoint**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement

<span id="page-84-0"></span>**Table A.21: SupervisionMode**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-83-2)*

5

85 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

<span id="page-84-2"></span>process [Process](#page-81-1) 0..1 ref Reference to the Process this checkoint shall be

StartupConfig.

*Class* **StartupConfig**

*Class* **SupervisionCheckpoint**

*Class* **SupervisionMode**

modeCondition SupervisionMode

Condition

*Class SwComponentType* (abstract)

active Supervision

<span id="page-84-3"></span>expired Supervision Tolerance

*Note* This element defines a SupervisionMode.

*Aggregated by* [GlobalSupervision.](#page-77-1)[supervisionMode](#page-77-7)

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-83-2)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Note* Base class for AUTOSAR software components.

*Attribute Type Mult. Kind Note*

Health Management.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-83-2) Aggregated by* [PlatformHealthManagementContribution](#page-79-1)[.checkpoint](#page-79-4) *Attribute Type Mult. Kind Note*

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of

atp.Splitkey=port.shortName, port.variationPoint.short

atp.Splitkey=portGroup.shortName, portGroup.variation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

vh.latestBindingTime=preCompileTime

xml.sequenceOffset=-10

atp.Splitkey=swComponentDocumentation, sw ComponentDocumentation.variationPoint.shortLabel

0..1 aggr This adds a documentation to the SwComponentType. **Stereotypes:** atpSplitable; atpVariation

4

*Subclasses* AdaptiveApplicationSwComponentType, *AtomicSwComponentType*, CompositionSwComponentType,

<span id="page-85-1"></span>port [PortPrototype](#page-80-2) \* aggr The PortPrototypes through which this SwComponent

portGroup PortGroup \* aggr A port group being part of this component.

Type can communicate.

PortPrototypes.

**Tags:**

Label

**Tags:**

**Tags:**

<span id="page-85-0"></span>**Table A.22: SwComponentType**

*Aggregated by* Allocator.namespace, ApApplicationErrorDomain.namespace, *AtomicSwComponentType*.symbolProps,

**Table A.23: SymbolProps**

86 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

*CppImplementationDataType*.namespace, ImplementationDataType.symbolProps, *[PortInterface](#page-80-0)*[.](#page-80-1)

Point.shortLabel

*Class SwComponentType* (abstract)

SwComponent Documentation

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base ARObject*, *ImplementationProps*, *[Referrable](#page-83-2)*

*Attribute Type Mult. Kind Note* – – – – –

*Note* This meta-class represents the ability to contribute a part of a namespace.

[namespace,](#page-80-1) SecurityEventDefinition.eventSymbolName

*Aggregated by* ARPackage.element

swComponent Documentation

*Class* **SymbolProps**

ParameterSwComponentType

*Attribute Type Mult. Kind Note*

<span id="page-86-0"></span>**B Demands and constraints on Base Software**

This functional cluster defines no demands or constraints for the Base Software on which the AUTOSAR Adaptive Platform is running on (usually a POSIX-compatible

87 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

**(normative)**

operating system).

<span id="page-87-0"></span>**C Platform Extension API (normative)**

<span id="page-87-1"></span>**C.1 Header: apext/phm/watchdog\_interface.h**

<span id="page-87-2"></span>**C.1.1 Class: WatchdogInterface**

*Upstream requirements:* [RS\\_PHM\\_00101](#page-17-0)

*Header file:* #include "apext/phm/watchdog\_interface.h"

*Syntax:* class WatchdogInterface {...}; *Description:* class for interface to hardware watchdog

*Upstream requirements:* [RS\\_PHM\\_00101,](#page-17-0) [RS\\_PHM\\_09240](#page-18-6)

*Header file:* #include "apext/phm/watchdog\_interface.h" *Scope:* [class apext::phm::WatchdogInterface](#page-87-5)

*Syntax:* void AliveNotification ();

*Forwarding header file:* #include "apext/phm/phm\_fwd.h" *Scope:* namespace apext::phm

<span id="page-87-5"></span>*Symbol:* WatchdogInterface

<span id="page-87-3"></span>**C.1.1.1 Public Member Functions**

**C.1.1.1.1 Member Functions**

**C.1.1.1.1.1 AliveNotification**

**face::AliveNotification**

*Kind:* function

*Return value:* None

*Kind:* class

d

c

d

The focus of the APIs in this section are for OEM-specific platform extensions. The abstraction of the interfaces is lower which could lead to a higher machine dependency.

**[SWS\_PHM\_01257] Definition of API class apext::phm::WatchdogInterface**

**[SWS\_PHM\_01255] Definition of API function apext::phm::WatchdogInter-**

<span id="page-87-4"></span>5

88 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

4

*Description:* Called cyclically by PHM in configurable cycle time. Note: This time might differ from the cycle

**[SWS\_PHM\_01256] Definition of API function apext::phm::WatchdogInter-**

89 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

If PHM does not report aliveness in configured time, WatchdogInterface shall initiate watchdog

time of triggering the "real" hardware watchdog.

*Exception Safety:* not exception safe *Thread Safety:* implementation defined

c

d

c

reaction

**C.1.1.1.1.2 FireWatchdogReaction**

*Upstream requirements:* [RS\\_PHM\\_00101](#page-17-0)

*Header file:* #include "apext/phm/watchdog\_interface.h" *Scope:* [class apext::phm::WatchdogInterface](#page-87-5)

*Description:* Interface to fire an error reaction of the Watchdog.

<span id="page-88-0"></span>*Syntax:* void FireWatchdogReaction ();

**face::FireWatchdogReaction**

*Kind:* function

*Return value:* None

*Exception Safety:* not exception safe *Thread Safety:* implementation defined

<span id="page-89-0"></span>**D Not implemented requirements**

sponding requirement specifications.

This functional cluster implements all functional requirements specified in the corre-

90 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

<span id="page-90-0"></span>**E Change History of AUTOSAR traceable items**

items do not appear as hyperlinks in the document.

**AUTOSAR Release R21-11**

<span id="page-90-2"></span>**E.1.1 Added Specification Items in R21-11**

**Number Heading**

[SWS\_PHM\_00201] [SWS\_PHM\_00202] [SWS\_PHM\_00203] [SWS\_PHM\_00204] [SWS\_PHM\_00205] [SWS\_PHM\_00206] [SWS\_PHM\_00207] [SWS\_PHM\_00208] [SWS\_PHM\_00209] [SWS\_PHM\_00210] [SWS\_PHM\_00211] [SWS\_PHM\_00212] [SWS\_PHM\_00213] [SWS\_PHM\_00214] [SWS\_PHM\_00215] [\[SWS\\_PHM\\_00216\]](#page-36-0) [\[SWS\\_PHM\\_00217\]](#page-37-0) [\[SWS\\_PHM\\_00218\]](#page-37-1) [\[SWS\\_PHM\\_00219\]](#page-35-1) [\[SWS\\_PHM\\_00220\]](#page-37-2) [\[SWS\\_PHM\\_00221\]](#page-37-3) [\[SWS\\_PHM\\_00222\]](#page-38-0) [\[SWS\\_PHM\\_00223\]](#page-38-1) [\[SWS\\_PHM\\_00224\]](#page-38-2) [\[SWS\\_PHM\\_00225\]](#page-39-0) [\[SWS\\_PHM\\_00226\]](#page-39-1)

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These constraints and specification

<span id="page-90-1"></span>**E.1 Traceable item history of this document according to**

5

91 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

[\[SWS\\_PHM\\_00106\]](#page-46-2) Recovery Action for Failures in Execution or State Management

4

**Number Heading**

[\[SWS\\_PHM\\_00240\]](#page-27-0) Supervisions on termination of process

[\[SWS\\_PHM\\_00241\]](#page-27-1) Supervisions on Start of Process [\[SWS\\_PHM\\_00242\]](#page-28-0) Supervisions on Restart of Process

[\[SWS\\_PHM\\_00244\]](#page-27-2) NoSupervision on Start of Process

[\[SWS\\_PHM\\_00245\]](#page-28-2) Continuation of NoSupervision (Supervision Exclusion)

[\[SWS\\_PHM\\_00101\]](#page-44-2) Notification to State Management due to Supervision failure [\[SWS\\_PHM\\_00104\]](#page-44-1) Reaction on timeout for notification to State Management

[\[SWS\\_PHM\\_01005\]](#page-53-3) Namespace of generated header files for a Supervised Entity [SWS\_PHM\_01113] Namespace of generated header files for a Health Channel

**Table E.1: Added Specification Items in R21-11**

Recovery Action for Failures in Execution Management or State

5

92 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

[\[SWS\\_PHM\\_00243\]](#page-28-1) Continuation of Supervisions

<span id="page-91-0"></span>**E.1.2 Changed Specification Items in R21-11**

Management

**Number Heading**

[\[SWS\\_PHM\\_00227\]](#page-39-2) [\[SWS\\_PHM\\_00228\]](#page-39-3) [\[SWS\\_PHM\\_00229\]](#page-40-0) [\[SWS\\_PHM\\_00230\]](#page-40-1) [\[SWS\\_PHM\\_00231\]](#page-40-2) [\[SWS\\_PHM\\_00232\]](#page-41-0) [\[SWS\\_PHM\\_00233\]](#page-41-1) [\[SWS\\_PHM\\_00234\]](#page-41-2) [SWS\_PHM\_00235] [SWS\_PHM\_00236] [\[SWS\\_PHM\\_00237\]](#page-42-0) [\[SWS\\_PHM\\_00238\]](#page-42-1) [\[SWS\\_PHM\\_00239\]](#page-42-2)

[\[SWS\\_PHM\\_01240\]](#page-55-3) [\[SWS\\_PHM\\_01241\]](#page-57-2)

[\[SWS\\_PHM\\_00105\]](#page-46-1)

[\[SWS\\_PHM\\_01127\]](#page-73-0) [SWS\_PHM\_01128] [\[SWS\\_PHM\\_01132\]](#page-69-3) [SWS\_PHM\_01136]

4

**Number Heading**

[SWS\_PHM\_01227] Consistency of Checkpoint Identifier

[SWS\_PHM\_01328] Consistency of Health Status Identifier

<span id="page-92-0"></span>**E.1.3 Deleted Specification Items in R21-11**

[SWS\_PHM\_00458] Creation of PHM service interface

[SWS\_PHM\_00321] Underlying data types

**Number Heading**

[SWS\_PHM\_01010] PHM Class

[SWS\_PHM\_01329] Reporting of undefined Health Status Identifier [SWS\_PHM\_01330] Restricted access on reporting of Health Status

[SWS\_PHM\_00103] Timeout Monitoring for notification to State Management

**Table E.2: Changed Specification Items in R21-11**

5

93 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

[SWS\_PHM\_01228] Reporting of undefined Checkpoint Identifier [\[SWS\\_PHM\\_01229\]](#page-22-0) Restricted access on reporting of Checkpoints

[\[SWS\\_PHM\\_01137\]](#page-68-4) [\[SWS\\_PHM\\_01142\]](#page-66-0) [\[SWS\\_PHM\\_01143\]](#page-66-1) [SWS\_PHM\_01146] [\[SWS\\_PHM\\_01149\]](#page-63-0) [\[SWS\\_PHM\\_01150\]](#page-62-3) [\[SWS\\_PHM\\_01151\]](#page-64-1) [\[SWS\\_PHM\\_01152\]](#page-63-1) [\[SWS\\_PHM\\_01212\]](#page-70-2) [\[SWS\\_PHM\\_01213\]](#page-71-1) [\[SWS\\_PHM\\_01214\]](#page-70-1) [\[SWS\\_PHM\\_01215\]](#page-71-0) [SWS\_PHM\_01222] [SWS\_PHM\_01223] [SWS\_PHM\_01224] [SWS\_PHM\_01225]

[SWS\_PHM\_01233] [SWS\_PHM\_01234] [SWS\_PHM\_01235] [SWS\_PHM\_01236] [SWS\_PHM\_01238]

4

[SWS\_PHM\_01124] Copy constructor for the use by SupervisedEntity and by HealthChannel

**Table E.3: Deleted Specification Items in R21-11**

<span id="page-93-0"></span>**E.2 Traceable item history of this document according to**

5

94 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

[SWS\_PHM\_01125] The Platform Health Management shall provide a protected method ReportCheckpoint, provided by PHM

[SWS\_PHM\_01126] The Platform Health Management shall provide a protected method ReportHealthStatus, provided by PHM

**Number Heading**

[SWS\_PHM\_01134] [SWS\_PHM\_01135]

[SWS\_PHM\_01013] Header file existence [SWS\_PHM\_01018] Header file namespace

[SWS\_PHM\_01101] Folder structure for header files

[SWS\_PHM\_01131] Identifier Identifier Class Template

**AUTOSAR Release R22-11**

<span id="page-93-1"></span>**E.2.1 Added Specification Items in R22-11**

[\[SWS\\_PHM\\_01252\]](#page-48-6) Handling of Watchdog after Startup

**Number Heading**

[\[SWS\\_PHM\\_01242\]](#page-60-1) [\[SWS\\_PHM\\_01243\]](#page-61-4) [\[SWS\\_PHM\\_01244\]](#page-56-2) [\[SWS\\_PHM\\_01245\]](#page-57-3) [\[SWS\\_PHM\\_01246\]](#page-58-1) [\[SWS\\_PHM\\_01247\]](#page-58-2) [\[SWS\\_PHM\\_01248\]](#page-59-0) [\[SWS\\_PHM\\_01249\]](#page-59-1) [\[SWS\\_PHM\\_01250\]](#page-60-2) [\[SWS\\_PHM\\_01251\]](#page-56-3)

[SWS\_PHM\_01116] Definition of an identifier for a Supervised Entity [SWS\_PHM\_01120] Definition of an identifier for a Health Channel

[SWS\_PHM\_01121] Definition of an identifier for a Health Channel Prototype

[SWS\_PHM\_01133] Definition of an identifier for a Supervised Entity Prototype

[SWS\_PHM\_01160] Restricted access on GetLocalSupervisionsStatus [SWS\_PHM\_01161] Restricted access on GetGlobalSupervisionStatus

4

[\[SWS\\_PHM\\_01332\]](#page-23-2) Checkpoints corresponding to Alive Supervision before kRunning

[\[SWS\\_PHM\\_01338\]](#page-26-3) Avoid redundant Monitoring of Termination for Self-Terminating Process

[\[SWS\\_PHM\\_01341\]](#page-22-1) Reporting of Supervision Checkpoint mapped to No Supervision provision

[\[SWS\\_PHM\\_01335\]](#page-25-0) Stopping of Alive Supervision for Self-Terminating Process [\[SWS\\_PHM\\_01336\]](#page-25-1) Timeout monitoring for termination of Self-Terminating Process

[\[SWS\\_PHM\\_01343\]](#page-29-3) States of state machine for Elementary Supervision Status [\[SWS\\_PHM\\_01344\]](#page-30-0) Initialization of state machine for Elementary Supervision Status

[\[SWS\\_PHM\\_01346\]](#page-31-0) Switch Elementary Supervision Status from kOK to kEXPIRED [\[SWS\\_PHM\\_01347\]](#page-31-1) Switch Elementary Supervision Status from kOK to kFAILED

[\[SWS\\_PHM\\_01349\]](#page-31-3) Switch Elementary Supervision Status from kFAILED to kOK

[\[SWS\\_PHM\\_01353\]](#page-33-0) Keep Elementary Supervision Status kDEACTIVATED

[\[SWS\\_PHM\\_01356\]](#page-34-0) Keep Elementary Supervision Status kEXPIRED

[\[SWS\\_PHM\\_01350\]](#page-32-2) Switch Elementary Supervision Status from kFAILED to kEXPIRED [\[SWS\\_PHM\\_01351\]](#page-32-0) Switch Elementary Supervision Status from kOK to kDEACTIVATED [\[SWS\\_PHM\\_01352\]](#page-32-1) Switch Elementary Supervision Status from kFAILED to kDEACTIVATED

[\[SWS\\_PHM\\_01354\]](#page-33-1) Switch Elementary Supervision Status from kDEACTIVATED to kOK

[\[SWS\\_PHM\\_01355\]](#page-33-2) Switch Elementary Supervision Status from kEXPIRED to kDEACTIVATED

[\[SWS\\_PHM\\_01357\]](#page-34-1) Switch Elementary Supervision Status from kDEACTIVATED to kEXPIRED

**Table E.4: Added Specification Items in R22-11**

95 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

[\[SWS\\_PHM\\_01337\]](#page-25-2) Unintended termination of Self-Terminating Process

[\[SWS\\_PHM\\_01339\]](#page-23-3) Reporting access violation w.r.t. checkpoints to IdsM

[\[SWS\\_PHM\\_01342\]](#page-29-2) Tracking of Elementary Supervision Status

[\[SWS\\_PHM\\_01345\]](#page-30-1) Keep Elementary Supervision Status kOK

[\[SWS\\_PHM\\_01348\]](#page-31-2) Keep Elementary Supervision Status kFAILED

**Number Heading**

[\[SWS\\_PHM\\_01358\]](#page-68-5)

[\[SWS\\_PHM\\_01253\]](#page-48-4) Termination of Supervisions at SIGTERM [\[SWS\\_PHM\\_01254\]](#page-48-5) Global Supervision Status at SIGTERM

[\[SWS\\_PHM\\_01333\]](#page-24-1) Termination of Supervised Processes

[\[SWS\\_PHM\\_01331\]](#page-23-1) Start of Alive Supervision

[\[SWS\\_PHM\\_01334\]](#page-24-2) Time Source for Supervisions

<span id="page-95-0"></span>**E.2.2 Changed Specification Items in R22-11**

Management

[\[SWS\\_PHM\\_00218\]](#page-37-1) Initialization of Global Supervision Status

[\[SWS\\_PHM\\_00221\]](#page-37-3) Keep Global Supervision Status kOK

supervision

[\[SWS\\_PHM\\_00226\]](#page-39-1) Keep Global Supervision Status kFAILED

[\[SWS\\_PHM\\_00230\]](#page-40-1) Keep Global Supervision Status kEXPIRED

[\[SWS\\_PHM\\_00232\]](#page-41-0) Keep Global Supervision Status kSTOPPED

[\[SWS\\_PHM\\_00424\]](#page-54-4) Enumeration for [Supervised Entity](#page-9-2)

[\[SWS\\_PHM\\_01229\]](#page-22-0) Restricted access on reporting of Checkpoints

[\[SWS\\_PHM\\_00101\]](#page-44-2) Notification to State Management due to Supervision failure

[\[SWS\\_PHM\\_00106\]](#page-46-2) Recovery Action for Failures in Execution or State Management

[\[SWS\\_PHM\\_00220\]](#page-37-2) Switch Global Supervision Status from kDEACTIVATED to kOK

[\[SWS\\_PHM\\_00222\]](#page-38-0) Switch Global Supervision Status from kOK to kDEACTIVATED

[\[SWS\\_PHM\\_00223\]](#page-38-1) Switch Global Supervision Status from kOK to kFAILED

[\[SWS\\_PHM\\_00225\]](#page-39-0) Switch Global Supervision Status from kOK to kSTOPPED

[\[SWS\\_PHM\\_00227\]](#page-39-2) Switch Global Supervision Status from kFAILED to kOK

[\[SWS\\_PHM\\_00228\]](#page-39-3) Switch Global Supervision Status from kFAILED to kEXPIRED [\[SWS\\_PHM\\_00229\]](#page-40-0) Switch Global Supervision Status from kFAILED to kSTOPPED

[\[SWS\\_PHM\\_00231\]](#page-40-2) Switch Global Supervision Status from kEXPIRED to kSTOPPED

**Table E.5: Changed Specification Items in R22-11**

96 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

[\[SWS\\_PHM\\_00233\]](#page-41-1) Switch Global Supervision Status from kEXPIRED to kOK [\[SWS\\_PHM\\_00234\]](#page-41-2) Switch Global Supervision Status from kEXPIRED to kFAILED [\[SWS\\_PHM\\_00237\]](#page-42-0) Switch Global Supervision Status from kDEACTIVATED to kFAILED [\[SWS\\_PHM\\_00238\]](#page-42-1) Switch Global Supervision Status from kDEACTIVATED to kEXPIRED [\[SWS\\_PHM\\_00239\]](#page-42-2) Switch Global Supervision Status from kDEACTIVATED to kSTOPPED

[\[SWS\\_PHM\\_00216\]](#page-36-0) States of the state machine for Global Supervision Status [\[SWS\\_PHM\\_00217\]](#page-37-0) One Global Supervision Status per Global Supervision

Recovery Action for Failures in Execution Management or State

Switch Global Supervision Status from kOK to kEXPIRED for SM/EM/OS

**Number Heading**

[\[SWS\\_PHM\\_00105\]](#page-46-1)

[\[SWS\\_PHM\\_00224\]](#page-38-2)

[SWS\_PHM\_00457] [\[SWS\\_PHM\\_01123\]](#page-72-1) [\[SWS\\_PHM\\_01137\]](#page-68-4)

[\[SWS\\_PHM\\_01240\]](#page-55-3) [\[SWS\\_PHM\\_01241\]](#page-57-2)

<span id="page-96-0"></span>**E.2.3 Deleted Specification Items in R22-11**

[SWS\_PHM\_01227] Consistency of Checkpoint Identifier

**AUTOSAR Release R23-11**

<span id="page-96-2"></span>**E.3.1 Added Specification Items in R23-11**

[\[SWS\\_PHM\\_01340\]](#page-50-4) Security events for PHM

**Number Heading**

[SWS\_PHM\_01228] Reporting of undefined Checkpoint Identifier

**Table E.6: Deleted Specification Items in R22-11**

<span id="page-96-1"></span>**E.3 Traceable item history of this document according to**

**Table E.7: Added Specification Items in R23-11**

97 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

**Number Heading**

[SWS\_PHM\_00201] [SWS\_PHM\_00202] [SWS\_PHM\_00203] [SWS\_PHM\_00204] [SWS\_PHM\_00205] [SWS\_PHM\_00206] [SWS\_PHM\_00207] [SWS\_PHM\_00208] [SWS\_PHM\_00209] [SWS\_PHM\_00210] [SWS\_PHM\_00211] [SWS\_PHM\_00212] [SWS\_PHM\_00213] [SWS\_PHM\_00214] [SWS\_PHM\_00215] [SWS\_PHM\_00235] [SWS\_PHM\_00236] [SWS\_PHM\_01136] [SWS\_PHM\_01146]

<span id="page-97-0"></span>**E.3.2 Changed Specification Items in R23-11**

Action

<span id="page-97-1"></span>**E.3.3 Deleted Specification Items in R23-11**

[SWS\_PHM\_00100] Scope of Global Supervision

**AUTOSAR Release R24-11**

<span id="page-97-3"></span>**E.4.1 Added Specification Items in R24-11**

Management

**Number Heading**

**Number Heading**

[\[SWS\\_PHM\\_00107\]](#page-46-3)

[\[SWS\\_PHM\\_01240\]](#page-55-3) Definition of API enum ara::phm::PhmErrc

[\[SWS\\_PHM\\_01241\]](#page-57-2) Definition of API class ara::phm::PhmErrorDomain

[\[SWS\\_PHM\\_01339\]](#page-23-3) Reporting access violation w.r.t. checkpoints to IdsM

[SWS\_PHM\_00457] Definition of API function ara::phm::HealthChannel::HealthChannel [\[SWS\\_PHM\\_01123\]](#page-72-1) Definition of API function ara::phm::SupervisedEntity::SupervisedEntity [\[SWS\\_PHM\\_01127\]](#page-73-0) Definition of API function ara::phm::SupervisedEntity::ReportCheckpoint [SWS\_PHM\_01128] Definition of API function ara::phm::HealthChannel::ReportHealthStatus

[\[SWS\\_PHM\\_01141\]](#page-65-0) Definition of API function ara::phm::RecoveryAction::RecoveryAction [\[SWS\\_PHM\\_01142\]](#page-66-0) Definition of API function ara::phm::RecoveryAction::RecoveryHandler

[SWS\_PHM\_01231] Definition of API function ara::phm::HealthChannelAction::HealthChannel

[\[SWS\\_PHM\\_01250\]](#page-60-2) Definition of API function ara::phm::PhmErrorDomain::ThrowAsException

**Table E.8: Changed Specification Items in R23-11**

**Table E.9: Deleted Specification Items in R23-11**

<span id="page-97-2"></span>**E.4 Traceable item history of this document according to**

**Table E.10: Added Specification Items in R24-11**

98 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

Reaction on a return of kSMCanNotHandleRecovery for notification to State

[SWS\_PHM\_01237] Definition of API function ara::phm::HealthChannelAction::RecoveryHandler

[\[SWS\\_PHM\\_01138\]](#page-61-5) Definition of API enum ara::phm::TypeOfSupervision

[\[SWS\\_PHM\\_01143\]](#page-66-1) Definition of API function ara::phm::RecoveryAction::Offer [\[SWS\\_PHM\\_01144\]](#page-67-0) Definition of API function ara::phm::RecoveryAction::StopOffer

[SWS\_PHM\_01238] Definition of API function ara::phm::HealthChannelAction::Offer [SWS\_PHM\_01239] Definition of API function ara::phm::HealthChannelAction::StopOffer

**Number Heading**

<span id="page-98-0"></span>**E.4.2 Changed Specification Items in R24-11**

Management [\[SWS\\_PHM\\_00106\]](#page-46-2) Alive Notification to Hardware Watchdog

[<phmssi-sn>}](#page-54-6)

[\[SWS\\_PHM\\_00104\]](#page-44-1) Reaction on timeout for notification to State Management

[<symbol-phm-checkpoint>}](#page-54-8)

[\[SWS\\_PHM\\_01143\]](#page-66-1) Definition of API function ara::phm::RecoveryAction::Offer [\[SWS\\_PHM\\_01144\]](#page-67-0) Definition of API function ara::phm::RecoveryAction::StopOffer

[\[SWS\\_PHM\\_01123\]](#page-72-1) Definition of API function ara::phm::SupervisedEntity::SupervisedEntity [\[SWS\\_PHM\\_01127\]](#page-73-0) Definition of API function ara::phm::SupervisedEntity::ReportCheckpoint

[\[SWS\\_PHM\\_01141\]](#page-65-0) Definition of API function ara::phm::RecoveryAction::RecoveryAction [\[SWS\\_PHM\\_01142\]](#page-66-0) Definition of API function ara::phm::RecoveryAction::RecoveryHandler

[\[SWS\\_PHM\\_01145\]](#page-64-0) Definition of API function ara::phm::RecoveryAction::~RecoveryAction [\[SWS\\_PHM\\_01149\]](#page-63-0) Definition of API function ara::phm::RecoveryAction::RecoveryAction [\[SWS\\_PHM\\_01150\]](#page-62-3) Definition of API function ara::phm::RecoveryAction::RecoveryAction

[\[SWS\\_PHM\\_01211\]](#page-72-0) Definition of API function ara::phm::SupervisedEntity::~SupervisedEntity [\[SWS\\_PHM\\_01212\]](#page-70-2) Definition of API function ara::phm::SupervisedEntity::SupervisedEntity

[\[SWS\\_PHM\\_01214\]](#page-70-1) Definition of API function ara::phm::SupervisedEntity::SupervisedEntity

[\[SWS\\_PHM\\_01151\]](#page-64-1) Definition of API function ara::phm::RecoveryAction::operator= [\[SWS\\_PHM\\_01152\]](#page-63-1) Definition of API function ara::phm::RecoveryAction::operator=

[\[SWS\\_PHM\\_01213\]](#page-71-1) Definition of API function ara::phm::SupervisedEntity::operator=

[\[SWS\\_PHM\\_01215\]](#page-71-0) Definition of API function ara::phm::SupervisedEntity::operator=

[\[SWS\\_PHM\\_01243\]](#page-61-4) Definition of API function ara::phm::PhmException::PhmException

[\[SWS\\_PHM\\_01248\]](#page-59-0) Definition of API function ara::phm::PhmErrorDomain::Name [\[SWS\\_PHM\\_01249\]](#page-59-1) Definition of API function ara::phm::PhmErrorDomain::Message

[\[SWS\\_PHM\\_01247\]](#page-58-2) Definition of API function ara::phm::PhmErrorDomain::PhmErrorDomain

[\[SWS\\_PHM\\_01250\]](#page-60-2) Definition of API function ara::phm::PhmErrorDomain::ThrowAsException

5

99 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

[\[SWS\\_PHM\\_01240\]](#page-55-3) Definition of API enum ara::phm::PhmErrc

[\[SWS\\_PHM\\_01241\]](#page-57-2) Definition of API class ara::phm::PhmErrorDomain

[\[SWS\\_PHM\\_01244\]](#page-56-2) Definition of API function ara::phm::MakeErrorCode

[\[SWS\\_PHM\\_01251\]](#page-56-3) Definition of API function ara::phm::GetPhmDomain

[\[SWS\\_PHM\\_01252\]](#page-48-6) Handling of Watchdog after Startup

[\[SWS\\_PHM\\_01002\]](#page-53-6) File name, includes and multiple inclusion guard [\[SWS\\_PHM\\_01005\]](#page-53-3) Checkpoint Header File: service namespace

[\[SWS\\_PHM\\_01132\]](#page-69-3) Definition of API class ara::phm::SupervisedEntity

Recovery Action for Failures in Execution Management or State

<hierarchical-namespace-list-lower-skeleton>}::[{](#page-54-6)

Definition of API enum ara::phm::supervised\_entities::{

Definition of API variable ara::phm::supervised\_entities::{ <hierarchical-namespace-list-lower-skeleton>}::[{](#page-54-8)

**Number Heading**

[\[SWS\\_PHM\\_00105\]](#page-46-1)

[\[SWS\\_PHM\\_00424\]](#page-54-4)

[\[SWS\\_PHM\\_00425\]](#page-54-5)

4

**Table E.11: Changed Specification Items in R24-11**

[SWS\_PHM\_00102] Notification to State Management due to Health Status

[SWS\_PHM\_01020] Folder structure for [Supervised Entity](#page-9-2) files

[SWS\_PHM\_01119] Definition of enumerators of Health Channel [SWS\_PHM\_01122] Definition of API class ara::phm::HealthChannel

[SWS\_PHM\_01139] Definition of API class ara::phm::HealthChannelAction

[SWS\_PHM\_01114] Folder structure for Health Channel files [SWS\_PHM\_01115] Generated header files for Health Channel

[SWS\_PHM\_01118] Enumeration for Health Channel

[SWS\_PHM\_01129] Enumeration for Health Channel

[SWS\_PHM\_01231] Definition of API function

[SWS\_PHM\_01232] Definition of API function

[SWS\_PHM\_01233] Definition of API function

[SWS\_PHM\_01234] Definition of API function

[SWS\_PHM\_00457] Definition of API function ara::phm::HealthChannel::HealthChannel

[SWS\_PHM\_01128] Definition of API function ara::phm::HealthChannel::ReportHealthStatus

[SWS\_PHM\_01221] Definition of API function ara::phm::HealthChannel::~HealthChannel [SWS\_PHM\_01222] Definition of API function ara::phm::HealthChannel::HealthChannel [SWS\_PHM\_01223] Definition of API function ara::phm::HealthChannel::operator= [SWS\_PHM\_01224] Definition of API function ara::phm::HealthChannel::HealthChannel [SWS\_PHM\_01225] Definition of API function ara::phm::HealthChannel::operator=

ara::phm::HealthChannelAction::HealthChannelAction

ara::phm::HealthChannelAction::~HealthChannelAction

ara::phm::HealthChannelAction::HealthChannelAction

ara::phm::HealthChannelAction::HealthChannelAction

[SWS\_PHM\_01237] Definition of API function ara::phm::HealthChannelAction::RecoveryHandler

5

100 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

[SWS\_PHM\_01235] Definition of API function ara::phm::HealthChannelAction::operator= [SWS\_PHM\_01236] Definition of API function ara::phm::HealthChannelAction::operator=

[SWS\_PHM\_01238] Definition of API function ara::phm::HealthChannelAction::Offer

[SWS\_PHM\_01113] Namespace of generated header files for a Health Channel

**Number Heading**

**Number Heading**

[\[SWS\\_PHM\\_01340\]](#page-50-4) Security events for PHM

<span id="page-99-0"></span>**E.4.3 Deleted Specification Items in R24-11**

[SWS\_PHM\_00010] Not initialized Health Channel

[SWS\_PHM\_00426] Namespace for [Checkpoints](#page-8-2)

4

**Table E.12: Deleted Specification Items in R24-11**

[SWS\_PHM\_01239] Definition of API function ara::phm::HealthChannelAction::StopOffer

Configurable Namespace for PlatformHealthManagement

**Table E.13: Added Constraints in R24-11**

101 of 101 Document ID 851: AUTOSAR\_AP\_SWS\_PlatformHealthManagement

[SWS\_PHM\_01328] Consistency of Health Status Identifier

[SWS\_PHM\_01329] Reporting of undefined Health Status Identifier [SWS\_PHM\_01330] Restricted access on reporting of Health Status

**Number Heading**

<span id="page-100-0"></span>**E.4.4 Added Constraints in R24-11**

<span id="page-100-1"></span>**E.4.5 Changed Constraints in R24-11**

<span id="page-100-2"></span>**E.4.6 Deleted Constraints in R24-11**

**Number Heading**

[\[SWS\\_PHM\\_-](#page-75-3) [CONSTR\\_-](#page-75-3) [00001\]](#page-75-3)

none

none