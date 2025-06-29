• Modified the API for Supervised Entity and Health Channel • Modified the interface with the

• Described the interfaces with functional clusters execution

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

management and state management

Execution Manager

• Initial release

Specification of Platform Health

Management for Adaptive

Platform

**Document Change History**

— AUTOSAR CONFIDENTIAL —

**Document Title**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 851

**Document Status** Final

**Part of Standard Release** 19-03

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

1 of 30

Adaptive Platform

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

2 of 30

writing from the publisher.

Adaptive Platform

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and abbreviations](#page-5-0) 6

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-8-0) 9

[5 Dependencies to other modules](#page-9-0) 10

[6 Requirements Tracing](#page-10-0) 11

[7 Functional specification](#page-13-0) 14

[8 Platform Health Management API specification](#page-16-0) 17

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[8.1 C++ language binding](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.1.1 API Header files](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.1.2 API Types](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.1.2.1 Checkpoint](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . 19 [8.1.2.2 HealthStatus](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . 19 [8.1.2.3 LocalSupervisionStatus](#page-18-3) . . . . . . . . . . . . . . . . 19 [8.1.2.4 GlobalSupervisionStatus](#page-18-4) . . . . . . . . . . . . . . . . 19 [8.1.2.5 SupervisedEntity](#page-19-0) . . . . . . . . . . . . . . . . . . . . 20 [8.1.2.6 Daisy Chaining Related Types \(Non-generated\)](#page-20-0) . . . 21 [8.1.2.7 Error and Exception Types](#page-20-1) . . . . . . . . . . . . . . . 21 [8.1.2.8 E2E Related Data Types](#page-20-2) . . . . . . . . . . . . . . . . 21 [8.1.3 API Reference](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 8.1.3.1 [SupervisedEntity](#page-21-1) API . . . . . . . . . . . . . . . 22 8.1.3.2 [HealthChannel](#page-23-0) API . . . . . . . . . . . . . . . . . 24 [8.1.3.3 Forward supervision state \(daisy-chain\)](#page-24-0) . . . . . . . 25

[7.1 General description](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2 Supervision of Supervised Entities](#page-13-2) . . . . . . . . . . . . . . . . . . . . 14 [7.3 Supervision Modes](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.4 Recovery actions](#page-13-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.5 Multiple processes and multiple instances](#page-14-0) . . . . . . . . . . . . . . . . 15

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . 8 [3.2 Related specification](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 Platform dependencies](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.1.1 Dependencies on Execution Management](#page-9-2) . . . . . . . . . . 10 [5.1.2 Dependencies on State Management](#page-9-3) . . . . . . . . . . . . . 10 [5.1.3 Dependencies on Watchdog Interface](#page-9-4) . . . . . . . . . . . . . 10 [5.1.4 Dependencies on other Functional Clusters](#page-9-5) . . . . . . . . . . 10

**Table of Contents**

3 of 30

Adaptive Platform

[A Not applicable requirements](#page-25-0) 26

[B Removed requirements](#page-25-1) 26

[C Interfaces to other Functional Clusters \(informative\)](#page-26-0) 27

[D Mentioned Class Tables](#page-27-2) 28

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

4 of 30

[C.1 Interface Tables](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [C.1.1 Process State Transition Event](#page-27-1) . . . . . . . . . . . . . . . . . 28

Adaptive Platform

<span id="page-4-0"></span>**1 Introduction and functional overview**

tional cluster within the Adaptive Platform [\[1\]](#page-7-3).

relevant requirements from this standard.

RS Health Monitoring] and [\[4,](#page-7-6) SWS Health Monitoring].

Management].

5 of 30

This document is the software specification of the Platform Health Management func-

The specification implements the requirements specified in [\[2,](#page-7-4) RS Platform Health

It also implements the general functionality described in the Foundation documents [\[3,](#page-7-5)

[Health Monitoring](#page-5-1) is required by [\[5,](#page-7-7) ISO 26262] (under the terms control flow monitoring, external monitoring facility, watchdog, logical monitoring, temporal monitoring, program sequence monitoring) and this specification is supposed to address all

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

Adaptive Platform

<span id="page-5-0"></span>**2 Acronyms and abbreviations**

**Abbreviation: Description:**

SE Supervised Entity

**Acronym: Description:**

PHM Platform Health Management

<span id="page-5-2"></span>AUTOSAR Adaptive Platform see [\[6\]](#page-7-8) AUTOSAR Glossary

glossary].

6 of 30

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

<span id="page-5-10"></span>Health Status A set of states that are relevant to the supervised software (e.g.

— AUTOSAR CONFIDENTIAL —

[Entity](#page-6-0)s to be within the configured min and max limits.

the transition from a to a corresponding are within the configured

least one of [Checkpoint](#page-5-3)s is an Initial [Checkpoint](#page-5-3) and there is a path (through Transitions) between any two [Checkpoint](#page-5-3)s of

(sub)system. This might be the [Global Supervision Sta](#page-5-4)[tus](#page-5-4) of an application, the result any test routine or the status reported by a (sub)system (e.g. voltage monitoring, OS kernel,

the [Global Supervision Status](#page-5-4) of an application, a Voltage State, an application state, the result of a RAM monitoring

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

all [Supervised Entity](#page-6-0)s of a software subsystem.

CM AUTOSAR Adaptive Communication Management DM AUTOSAR Adaptive Diagnostic Management

[Platform](#page-5-2)

activity is reported.

<span id="page-5-8"></span>Daisy chaining Chaining multiple instances of [Health Monitoring](#page-5-1)

min and max limits.

the Graph.

ECU status, ...).

quence.

algorithm).

Adaptive Platform

([Supervised Entity](#page-6-0) or set of Supervised Entities) is executed in the sequence defined by the programmer (by the developed

[sion](#page-5-5), [Deadline Supervision](#page-5-6) and [Logical Supervision](#page-6-2)

vised Entity denotes a collection of [Checkpoint](#page-5-3)s within a software component. There may be zero, one or more Supervised Entities in a Software Component. A [Supervised Entity](#page-6-0) may be instantiated multiple times, in which case each instance is in-

<span id="page-6-2"></span>Logical Supervision Kind of online supervision of software that checks if the software

<span id="page-6-1"></span>Local Supervision Status Status that represents the current result of [Alive Supervi-](#page-5-5)

<span id="page-6-0"></span>Supervised Entity A software entity which is included in the supervision. A Super-

dependently supervised.

**Table 2.1: Acronyms**

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

of a single [Supervised Entity](#page-6-0).

code).

7 of 30

<span id="page-6-3"></span>Platform Health Management [Health Monitoring](#page-5-1) for the Adaptive Platform

Adaptive Platform

<span id="page-7-0"></span>**3 Related documentation**

<span id="page-7-3"></span>[1] Explanation of Adaptive Platform Design AUTOSAR\_EXP\_PlatformDesign

<span id="page-7-5"></span>[3] Requirements on Health Monitoring AUTOSAR\_RS\_HealthMonitoring

<span id="page-7-6"></span>[4] Specification of Health Monitoring

<http://www.iso.org>

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_CoreTypes

<span id="page-7-11"></span>[9] Methodology for Adaptive Platform

AUTOSAR\_TR\_AdaptiveMethodology

AUTOSAR\_RS\_CPP14Guidelines

<span id="page-7-2"></span>**3.2 Related specification**

<span id="page-7-8"></span>[6] Glossary

tems

See section [3.1.](#page-7-1)

8 of 30

AUTOSAR\_SWS\_HealthMonitoring

<span id="page-7-9"></span>[7] Specification of Execution Management

AUTOSAR\_SWS\_ExecutionManagement

<span id="page-7-10"></span>[8] Specification of Core Types for Adaptive Platform

AUTOSAR\_RS\_PlatformHealthManagement

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-7-4"></span>[2] Requirements on Platform Health Management for Adaptive Platform

<span id="page-7-7"></span>[5] ISO 26262 (Part 1-10) – Road vehicles – Functional Safety, First edition

<span id="page-7-12"></span>[10] Guidelines for the use of the C++14 language in critical and safety-related sys-

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

Adaptive Platform

<span id="page-8-0"></span>**4 Constraints and assumptions**

available in this release. c*[\(RS\\_HM\\_09237\)](#page-10-2)*

<span id="page-8-2"></span>**4.2 Applicability to car domains**

<span id="page-8-5"></span>**[SWS\_PHM\_00110]**{DRAFT} dDaisy chaining (i.e. forwarding Supervision Status, Checkpoint or Health channel information to an entity external to PHM or another PHM instance) is currently not supported in this document release. c*[\(RS\\_PHM\\_00108,](#page-12-0)*

**[SWS\_PHM\_00111]**{DRAFT} dPlatform Health Management configuration related to Supervision Modes is not fully supported in this document release. c*[\(RS\\_PHM\\_00104,](#page-11-0)*

**[SWS\_PHM\_00112]**{DRAFT} dAn API to inform Supervised Entities about the Supervision states is available only in polling mode. No API using notification mode is

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

Interface with the Diagnostic Manager is not specified in this release.

<span id="page-8-1"></span>**4.1 Limitations**

<span id="page-8-4"></span>*[RS\\_PHM\\_00109\)](#page-12-1)*

<span id="page-8-3"></span>*[RS\\_HM\\_09253\)](#page-10-1)*

No restriction

9 of 30

Adaptive Platform

<span id="page-9-0"></span>**5 Dependencies to other modules**

<span id="page-9-2"></span>**5.1.1 Dependencies on Execution Management**

<span id="page-9-3"></span>**5.1.2 Dependencies on State Management**

<span id="page-9-4"></span>**5.1.3 Dependencies on Watchdog Interface**

<span id="page-9-5"></span>**5.1.4 Dependencies on other Functional Clusters**

The interfaces within AUTOSAR Platform are not standardized.

The Platform Health Management functional cluster is dependent on the Execution Management Interface [\[7\]](#page-7-9). The Execution Management Interfaces are used by Platform Health Manager for error recovery to request restarting a Process associated to an Application or to force entering a predefined safe state. The Platform Health Manager can also request the Execution Manager to provide the state of all processes currently running on the Machine. The inter functional cluster interface between Platform Health Manager and the Execution Manager is also used for notifying a state

The Platform Health Management functional cluster has an interface also with the State Management: the Platform Health Manager can request the State Manager to switch to a specific Machine, Function Group or Application State and the State Manager can signal the Platform Helath Manager about a Machine, Function Group or Application State change. This interface is provided by the public API of the State Manager, using

The Platform Health Management functional cluster is dependent also on the Watch-

It is possible for all functional clusters to use the Supervision mechanisms provided by the Platform Health Management by using [Checkpoint](#page-5-3)s and the [Health Channel](#page-5-7)s

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-9-1"></span>**5.1 Platform dependencies**

change of a process.

ara::com.

dog Interface.

10 of 30

as the other Applications.

Adaptive Platform

[\[SWS\\_PHM\\_00112\]](#page-8-3) [\[SWS\\_PHM\\_01134\]](#page-22-0) [\[SWS\\_PHM\\_01135\]](#page-22-1) [\[SWS\\_PHM\\_01136\]](#page-18-5) [\[SWS\\_PHM\\_01137\]](#page-18-6)

[\[SWS\\_PHM\\_00457\]](#page-23-1) [\[SWS\\_PHM\\_01116\]](#page-25-2) [\[SWS\\_PHM\\_01120\]](#page-25-3) [\[SWS\\_PHM\\_01121\]](#page-26-1) [\[SWS\\_PHM\\_01123\]](#page-21-2) [\[SWS\\_PHM\\_01133\]](#page-25-4)

[\[SWS\\_PHM\\_01116\]](#page-25-2) [\[SWS\\_PHM\\_01120\]](#page-25-3) [\[SWS\\_PHM\\_01121\]](#page-26-1) [\[SWS\\_PHM\\_01133\]](#page-25-4)

[\[SWS\\_PHM\\_00111\]](#page-8-4)

[\[SWS\\_PHM\\_00321\]](#page-26-2) [\[SWS\\_PHM\\_00424\]](#page-25-5) [\[SWS\\_PHM\\_00425\]](#page-25-6) [\[SWS\\_PHM\\_00458\]](#page-26-3) [\[SWS\\_PHM\\_01010\]](#page-26-4) [\[SWS\\_PHM\\_01123\]](#page-21-2) [\[SWS\\_PHM\\_01124\]](#page-26-5) [\[SWS\\_PHM\\_01125\]](#page-26-6) [\[SWS\\_PHM\\_01126\]](#page-26-7) [\[SWS\\_PHM\\_01127\]](#page-21-3) [\[SWS\\_PHM\\_01131\]](#page-26-8) [\[SWS\\_PHM\\_01132\]](#page-19-1) [\[SWS\\_PHM\\_01138\]](#page-18-7)

[\[SWS\\_PHM\\_00321\]](#page-26-2) [\[SWS\\_PHM\\_00457\]](#page-23-1) [\[SWS\\_PHM\\_00458\]](#page-26-3) [\[SWS\\_PHM\\_01010\]](#page-26-4) [\[SWS\\_PHM\\_01118\]](#page-25-7) [\[SWS\\_PHM\\_01119\]](#page-25-8) [\[SWS\\_PHM\\_01122\]](#page-19-2) [\[SWS\\_PHM\\_01124\]](#page-26-5) [\[SWS\\_PHM\\_01128\]](#page-23-2) [\[SWS\\_PHM\\_01131\]](#page-26-8) [\[SWS\\_PHM\\_01139\]](#page-18-8)

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

The following tables reference the requirements specified in [\[2\]](#page-7-4) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

an interface to Supervised Entities informing them about their Supervision State.

multiple occurrences of the same Supervised Entity.

multiple instances of

Entity occurrence.

Checkpoints in a Supervised

mode-dependent behavior of Supervised Entities and it shall support the supervision on the transitions between Checkpoints belonging different Supervision

an interface to Supervised Entities to report the currently

an interface to Supervised Entities for report their health

— AUTOSAR CONFIDENTIAL —

reached Checkpoint.

<span id="page-10-2"></span>**[RS\_HM\_09237]** Health Monitoring shall provide

<span id="page-10-5"></span>**[RS\_HM\_09240]** Health Monitoring shall support

<span id="page-10-6"></span>**[RS\_HM\_09241]** Health Monitoring shall support

<span id="page-10-1"></span>**[RS\_HM\_09253]** Health Monitoring shall support

Modes.

<span id="page-10-3"></span>**[RS\_HM\_09254]** Health Monitoring shall provide

<span id="page-10-4"></span>**[RS\_HM\_09257]** Health Monitoring shall provide

status.

11 of 30

<span id="page-10-0"></span>**6 Requirements Tracing**

Adaptive Platform

[\[SWS\\_PHM\\_01002\]](#page-25-9) [\[SWS\\_PHM\\_01013\]](#page-16-3) [\[SWS\\_PHM\\_01020\]](#page-25-10) [\[SWS\\_PHM\\_01101\]](#page-16-4) [\[SWS\\_PHM\\_01114\]](#page-25-11) [\[SWS\\_PHM\\_01115\]](#page-25-12)

[\[SWS\\_PHM\\_01005\]](#page-25-13) [\[SWS\\_PHM\\_01018\]](#page-16-5) [\[SWS\\_PHM\\_01113\]](#page-25-14)

[\[SWS\\_PHM\\_00424\]](#page-25-5) [\[SWS\\_PHM\\_00425\]](#page-25-6) [\[SWS\\_PHM\\_01116\]](#page-25-2) [\[SWS\\_PHM\\_01118\]](#page-25-7) [\[SWS\\_PHM\\_01119\]](#page-25-8) [\[SWS\\_PHM\\_01120\]](#page-25-3) [\[SWS\\_PHM\\_01121\]](#page-26-1) [\[SWS\\_PHM\\_01122\]](#page-19-2) [\[SWS\\_PHM\\_01132\]](#page-19-1) [\[SWS\\_PHM\\_01133\]](#page-25-4)

[\[SWS\\_PHM\\_00321\]](#page-26-2) [\[SWS\\_PHM\\_00424\]](#page-25-5) [\[SWS\\_PHM\\_00425\]](#page-25-6) [\[SWS\\_PHM\\_00458\]](#page-26-3) [\[SWS\\_PHM\\_01010\]](#page-26-4) [\[SWS\\_PHM\\_01123\]](#page-21-2) [\[SWS\\_PHM\\_01124\]](#page-26-5) [\[SWS\\_PHM\\_01125\]](#page-26-6) [\[SWS\\_PHM\\_01127\]](#page-21-3) [\[SWS\\_PHM\\_01131\]](#page-26-8) [\[SWS\\_PHM\\_01132\]](#page-19-1) [\[SWS\\_PHM\\_01134\]](#page-22-0) [\[SWS\\_PHM\\_01135\]](#page-22-1) [\[SWS\\_PHM\\_01138\]](#page-18-7)

[\[SWS\\_PHM\\_00321\]](#page-26-2) [\[SWS\\_PHM\\_00457\]](#page-23-1) [\[SWS\\_PHM\\_00458\]](#page-26-3) [\[SWS\\_PHM\\_01010\]](#page-26-4) [\[SWS\\_PHM\\_01118\]](#page-25-7) [\[SWS\\_PHM\\_01119\]](#page-25-8) [\[SWS\\_PHM\\_01122\]](#page-19-2) [\[SWS\\_PHM\\_01124\]](#page-26-5) [\[SWS\\_PHM\\_01126\]](#page-26-7) [\[SWS\\_PHM\\_01128\]](#page-23-2) [\[SWS\\_PHM\\_01131\]](#page-26-8) [\[SWS\\_PHM\\_01139\]](#page-18-8)

[\[SWS\\_PHM\\_00111\]](#page-8-4)

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

**Requirement Description Satisfied by**

[Management](#page-6-3) shall provide a standardized header file structure for each service.

define the namespace for the

[Management](#page-6-3) shall define how language specific data types are derived from modeled data

[Management](#page-6-3) shall provide a standardized C++ interface for the reporting of [Checkpoints](#page-5-3) .

[Management](#page-6-3) shall provide a standardized C++ interface for the reporting of [Health](#page-5-7)

[Management](#page-6-3) shall realize the Supervision Mode as a tuple of Execution Management states.

— AUTOSAR CONFIDENTIAL —

respective service.

<span id="page-11-1"></span>**[RS\_PHM\_00001]** The [Platform Health](#page-6-3)

<span id="page-11-2"></span>**[RS\_PHM\_00002]** The service header files shall

types.

<span id="page-11-5"></span>**[RS\_PHM\_00003]** The [Platform Health](#page-6-3)

<span id="page-11-3"></span>**[RS\_PHM\_00101]** [Platform Health](#page-6-3)

<span id="page-11-4"></span>**[RS\_PHM\_00102]** [Platform Health](#page-6-3)

<span id="page-11-0"></span>**[RS\_PHM\_00104]** [Platform Health](#page-6-3)

12 of 30

[Channel](#page-5-7) .

Adaptive Platform

**Requirement Description Satisfied by**

[Platform Health](#page-6-3)

in a daisy chain.

over [ara::com](#page-5-9) .

[Management](#page-6-3) shall provide a standardized interface between

[Management](#page-6-3) components used

[Management](#page-6-3) shall provide the [Daisy chaining](#page-5-8) interface

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-12-0"></span>**[RS\_PHM\_00108]** [Platform Health](#page-6-3)

<span id="page-12-1"></span>**[RS\_PHM\_00109]** [Platform Health](#page-6-3)

13 of 30

Adaptive Platform

AUTOSAR AP Release 19-03

[\[SWS\\_PHM\\_00110\]](#page-8-5) [\[SWS\\_PHM\\_NA\]](#page-25-15)

[\[SWS\\_PHM\\_00110\]](#page-8-5) [\[SWS\\_PHM\\_NA\]](#page-25-15)

The Platform Health Management supervises the Applications and could trigger a Recovery Action in case any [Supervised Entity](#page-6-0) fails. The Recovery Actions are defined by the integrator based on the software architecture requirements for the Platform Health Management and configured in the Manifests. The Execution Management is responsible for the state dependent management of Application start/stop. All the algorithms and the procedures for the Platform Health Management are described in the Autosar Foundation document [\[4\]](#page-7-6) and are not specified here: only the Autosar Adaptive specificities, including the interfaces with the other functional clusters, are shown here below. The interfaces of Health Management to other Functional Cluster are only

In order to determine if a [Supervised Entity](#page-6-0) is activated or deactivated at the specific time, the Platform Health Management uses the interface with the Execution Manager: the Platform Health Management requests the state of all processes by invoking GetAllProcessState() and it is notified by the Execution Manager by a change in a process state by ProcessChanged() internal interface (for example when a process

A Supervision Mode represents an overall state of a machine or a group of Applications. It is identified by a tuple <machine state, function group state, application state>. The Platform Health Management uses the interface provided by the State Manager

(StateChage() API) to be notified when one of the states has changed.

The following recovery actions are available for an Autosar Adaptive Platform:

• Request the State Manager to switch to a specified FunctionGroup state (Re-

• Request the Execution Manager to force switching to a specified Safe State (En-

• Request the Execution Manager to restart a specified process (ProcessRestart

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

— AUTOSAR CONFIDENTIAL —

<span id="page-13-0"></span>**7 Functional specification**

<span id="page-13-1"></span>**7.1 General description**

informative and not standardized.

<span id="page-13-3"></span>**7.3 Supervision Modes**

<span id="page-13-4"></span>**7.4 Recovery actions**

questState ara::com API ).

terSafeState Lib-API).

Lib-API).

14 of 30

<span id="page-13-2"></span>**7.2 Supervision of Supervised Entities**

state has changed from running to terminating).

Adaptive Platform

• Request the Watchdog driver to perform a watchdog reset (implementor specific

• Report error information to the Diagnostic Manager: not specified in this release.

• Forward error information to another PHM entity or an Application: not specified

**Figure 7.1: [Platform Health Management](#page-6-3) and the environment**

During the application deployment phase, a single [Supervised Entity](#page-6-0) or a single [Health Channel](#page-5-7) may be instanciated several times: this happens for example when the same C++ object class representing a [Supervised Entity](#page-6-0) or a [Health Chan](#page-5-7)[nel](#page-5-7) is explicitly instanciated inside the code or when the same executable or the same process containing the [Supervised Entity](#page-6-0) or the [Health Channel](#page-5-7) is started/run multiple times. In such a case, each instance of the [Supervised Entity](#page-6-0) is individually supervised, each of them generating an instance of the [Local Supervision](#page-6-1)

In order to identify the relevant instance of the [Supervised Entity](#page-6-0) or [Health](#page-5-7) [Channel](#page-5-7), the reference to meta-model name of the specific instance shall be used.

The parameter metaModelIdentifier is actually a meta-model related string in the syntax <shortname context1>/<shortname context2>/.../<shortname contextN>/<shortname of PortPrototype>, where the shortname of the Port

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

ara::core::InstanceSpecifier (StringView metaModelIdentifier);

that is defined in the Autosar Adaptive Platform Core Types specification [\[8\]](#page-7-10).

<span id="page-14-0"></span>**7.5 Multiple processes and multiple instances**

This can be done by a call to the function:

API).

[Status](#page-6-1).

15 of 30

in this release.

Adaptive Platform

Prototype corresponds to the Port representing the [Supervised Entity](#page-6-0) or [Health](#page-5-7)

<span id="page-15-0"></span>**Figure 7.2: Example of multiple instance of the same [Supervised Entity](#page-6-0)**

Figure [7.2](#page-15-0) shows an example of a single [Supervised Entity](#page-6-0) (called SE\_A) belonging to a unique SW Component (SWCompontent\_X in the example). SWComponent\_X is instanciated explicitely twice in the same process (Process 1) and another time in a different process/application (process 2). In such a case, three instances of the

These names shall be provided as Instance Specifiers during the creation of the Su-

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

Port Prototype respresenting the [Supervised Entity](#page-6-0) are created:

• <context>/.../App1/SW\_Component\_X/SE\_A\_Inst1

• <context>/.../App1/SW\_Component\_X/SE\_A\_Inst2

• <context>/.../App2/SW\_Component\_X/SE\_A

pervised Entities.

16 of 30

[Channel](#page-5-7) in the meta-model.

Adaptive Platform

<span id="page-16-0"></span>**8 Platform Health Management API specification**

The input for the generated header files of [Platform Health Management](#page-6-3) are the AUTOSAR metamodel classes within the [PlatformHealthManagementContribu](#page-28-0)[tion](#page-28-0) description, as defined in the AUTOSAR Adaptive Methodology Specification [\[9\]](#page-7-11).

The header files include the types that provide the ara::phm API. Such type defini-

1. [LocalSupervisionStatus](#page-18-9) - an enum class representing [Local Supervi-](#page-6-1)

2. [GlobalSupervisionStatus](#page-18-10) - an enum class representing [Global Super-](#page-5-4)

<span id="page-16-4"></span>**[SWS\_PHM\_01101]**{DRAFT} **Folder structure for header files** d The *header file*s

<folder> is the start folder for the ara::phm header files specific for a project or

**[SWS\_PHM\_01018]**{DRAFT} **Header file namespace** d The C++ namespace for the

**[SWS\_PHM\_01013]**{DRAFT} **Header file existence** d The platform health manage-

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

This section describes the header files of the ara::phm API.

tions are used in the standardized interfaces defined in chapter [8.1.3.](#page-21-0)

3. [SupervisedEntity](#page-19-3) - a class to report [Checkpoints](#page-5-3).

4. [HealthChannel](#page-19-4) - a class to report [Health Statuses](#page-5-10).

data type definitions included by the *header files* shall be:

<span id="page-16-1"></span>**8.1 C++ language binding**

<span id="page-16-2"></span>**8.1.1 API Header files**

There are following classes:

[sion Status](#page-6-1).

[vision Status](#page-5-4).

shall be located within the folder:

<span id="page-16-5"></span>platform vendor. c*[\(RS\\_PHM\\_00001\)](#page-11-1)*

ment shall provide the following header files:

2. LocalSupervisionStatus.h

<folder>/ara/phm/

<sup>1</sup> namespace ara { <sup>2</sup> namespace phm {

<span id="page-16-3"></span>c*[\(RS\\_PHM\\_00002\)](#page-11-2)*

1. PHM.h

17 of 30

<sup>4</sup> } // namespace phm <sup>5</sup> } // namespace ara

where:

<sup>3</sup> ...

Adaptive Platform

It is not mandatory that all data type definitions are located directly in the above mentioned *header file directory*. Health Management implementation can also distribute the definitions into different header files, but at least all those header files need to be

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

3. GlobalSupervisionStatus.h

included into the above mentioned *header file directory* .

4. SupervisedEntity.h

5. HealthChannel.h

c*[\(RS\\_PHM\\_00001\)](#page-11-1)*

18 of 30

Adaptive Platform

This chapter describes the standardized types provided by the ara::phm API.

<span id="page-18-7"></span>**[SWS\_PHM\_01138]**{DRAFT} **Definition for [Checkpoint](#page-5-3) data type** d

<span id="page-18-8"></span>**[SWS\_PHM\_01139]**{DRAFT} **Definition for [Health Status](#page-5-10) data type** d

<span id="page-18-5"></span>**[SWS\_PHM\_01136]**{DRAFT} **Definition of enumeration for [Local Supervision](#page-6-1) [Statuss](#page-6-1)** d [Platform Health Management](#page-6-3) shall provide a [LocalSupervision-](#page-18-9)

<span id="page-18-6"></span>**[SWS\_PHM\_01137]**{DRAFT} **Definition of enumeration for [Global Supervi](#page-5-4)[sion Statuss](#page-5-4)** d [Platform Health Management](#page-6-3) shall provide a [GlobalSuper-](#page-18-10)

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

using ara::phm::Checkpoint = typedef std::uint16\_t

using ara::phm::HealthStatus = typedef std::uint32\_t

enum class LocalSupervisionStatus : uint8\_t

<span id="page-18-0"></span>**8.1.2 API Types**

<span id="page-18-1"></span>**8.1.2.1 Checkpoint**

<span id="page-18-2"></span>**8.1.2.2 HealthStatus**

[Status](#page-18-9) enum class:

DEINIT,

OK, FAILED, EXPIRED

c*[\(RS\\_HM\\_09237\)](#page-10-2)*

DEACTIVATED,

<span id="page-18-10"></span><span id="page-18-4"></span>**8.1.2.4 GlobalSupervisionStatus**

[visionStatus](#page-18-10) enum class:

{

};

19 of 30

c*[\(RS\\_HM\\_09254,](#page-10-3) [RS\\_PHM\\_00101\)](#page-11-3)*

c*[\(RS\\_HM\\_09257,](#page-10-4) [RS\\_PHM\\_00102\)](#page-11-4)*

<span id="page-18-9"></span><span id="page-18-3"></span>**8.1.2.3 LocalSupervisionStatus**

Adaptive Platform

enum class GlobalSupervisionStatus : uint8\_t

<span id="page-19-1"></span>**[SWS\_PHM\_01132]**{DRAFT} **[SupervisedEntity](#page-19-3) Class Template** d [Platform](#page-6-3) [Health Management](#page-6-3) shall provide a [SupervisedEntity](#page-19-3) class template which shall provide a method to report [Checkpoints](#page-5-3) and to retrieve the local and global

supervision status corresponding to the related [SupervisedEntity](#page-19-3).

ara::core::InstanceSpecifier const& instance\_id);

void ReportCheckpoint(Checkpoint checkpoint\_id);

c*[\(RS\\_PHM\\_00003,](#page-11-5) [RS\\_PHM\\_00101,](#page-11-3) [RS\\_HM\\_09254\)](#page-10-3)*

provide a method to report the [Health Status](#page-5-10).

LocalSupervisionStatus GetLocalSupervisionStatus();

GlobalSupervisionStatus GetGlobalSupervisionStatus();

<span id="page-19-2"></span>**[SWS\_PHM\_01122]**{DRAFT} **[HealthChannel](#page-19-4) Class Template** d [Platform](#page-6-3) [Health Management](#page-6-3) shall provide a [HealthChannel](#page-19-4) class template which shall

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

DEINIT,

<span id="page-19-3"></span><span id="page-19-0"></span>**8.1.2.5 SupervisedEntity**

class SupervisedEntity

SupervisedEntity(

<span id="page-19-4"></span>**8.1.2.5.1 HealthChannel**

class HealthChannel

HealthChannel(

OK, FAILED, EXPIRED, STOPPED

c*[\(RS\\_HM\\_09237\)](#page-10-2)*

DEACTIVATED,

{

};

{

};

{

public:

20 of 30

public:

Adaptive Platform

ara::core::InstanceSpecifier const& instance\_id);

c*[\(RS\\_PHM\\_00003,](#page-11-5) [RS\\_PHM\\_00102,](#page-11-4) [RS\\_HM\\_09257\)](#page-10-4)*

<span id="page-20-0"></span>**8.1.2.6 Daisy Chaining Related Types (Non-generated)**

Daisy chaining is not supported in this AUTOSAR release.

<span id="page-20-1"></span>**8.1.2.7 Error and Exception Types**

<span id="page-20-2"></span>**8.1.2.8 E2E Related Data Types**

Checked Exceptions.

ized.

21 of 30

};

void ReportHealthStatus(HealthStatus healthStatus\_id);

The ara::phm API does not explicitly make use of C++ exceptions. The AUTOSAR implementer is free to provide an exception-free implementation or an implementation that uses Unchecked Exceptions. The implementer is however not allowed to define

ara::phm API does hereby strictly follow [\[10,](#page-7-12) AUTOSAR CPP14 guidelines] regarding exception usage. I.e. there is a clean separation of exception types into Unchecked

The former ones (i.e., Unchecked Exceptions) can basically occur in *any* ara::phm API call, are not formally modeled in the Manifest, and are fully implementation specific.

The latter ones (i.e., Checked Exceptions) are not used by Health Management API.

The usage of E2E communication protection for Health Management is not standard-

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

Exceptions and Checked Exceptions, which ara::phm API builds upon.

Adaptive Platform

[SupervisedEntity](#page-19-3) API can be used to report checkpoints or to query the status of a [SupervisedEntity](#page-19-3). It is possible to query a [SupervisedEntity](#page-19-3) for which [Checkpoints](#page-5-3) are reported, or not. So one can imagine a centralized error handler that queries all [SupervisedEntitys](#page-19-3) by creating the [SupervisedEntity](#page-19-3) objects

The Platform Health Management shall provide constructor for class [SupervisedEn-](#page-19-3)

<span id="page-21-2"></span>SupervisedEntity(ara::core::InstanceSpecifier const& instance);

*Syntax:* inline SupervisedEntity (ara::core::InstanceSpecifier const

*Parameters (in):* instance instance specifier of the supervised entity.

*Symbol:* ara::phm::SupervisedEntity::SupervisedEntity(ara::core::InstanceSpecifier const &instance)

The Platform Health Management shall provide a method ReportCheckpoint, provided

5

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[tity](#page-19-3) indicating the instance specifier of the [SupervisedEntity](#page-19-3).

<span id="page-21-0"></span>**8.1.3 API Reference**

<span id="page-21-1"></span>**8.1.3.1 [SupervisedEntity](#page-19-3) API**

and calling their getter methods.

**[SWS\_PHM\_01123]**{DRAFT} d

*Kind:* function

*Thread Safety:* tbd

**8.1.3.1.2 ReportCheckpoint**

**[SWS\_PHM\_01127]**{DRAFT} d

*Kind:* function

22 of 30

by [SupervisedEntity](#page-19-3).

**8.1.3.1.1 Creation of a [SupervisedEntity](#page-19-3)**

*Scope:* class ara::phm::SupervisedEntity

&instance);

c*[\(RS\\_PHM\\_00101,](#page-11-3) [RS\\_HM\\_09254,](#page-10-3) [RS\\_HM\\_09240\)](#page-10-5)*

<span id="page-21-3"></span>void ReportCheckpoint(Checkpoint checkpointId);

*Symbol:* ara::phm::SupervisedEntity::ReportCheckpoint(Enum t)

*Scope:* class ara::phm::SupervisedEntity

*Header file:* #include "ara/phm/supervised\_entity.h" *Description:* Creation of a SupervisedEntity.

Adaptive Platform

4

The Platform Health Management shall provide a method GetLocalSupervisionStatus,

Which shall return the current [Local Supervision Status](#page-6-1) of this [Super-](#page-19-3)

The Platform Health Management shall provide a method GetGlobalSupervisionSta-

Which shall return the current [Global Supervision Status](#page-5-4) of this [Super-](#page-19-3)

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Syntax:* void ReportCheckpoint (Enum t);

*Header file:* #include "ara/phm/supervised\_entity.h" *Description:* Reports an occurrence of a Checkpoint.

c*[\(RS\\_PHM\\_00101,](#page-11-3) [RS\\_HM\\_09254\)](#page-10-3)*

provided by [SupervisedEntity](#page-19-3).

**[SWS\_PHM\_01134]**{DRAFT} d

*Scope:* class ara::phm::SupervisedEntity

*Header file:* #include "ara/phm/supervised\_entity.h"

c*[\(RS\\_PHM\\_00101,](#page-11-3) [RS\\_HM\\_09237\)](#page-10-2)*

**8.1.3.1.4 GetGlobalSupervisionStatus**

tus, provided by [SupervisedEntity](#page-19-3).

**[SWS\_PHM\_01135]**{DRAFT} d

*Kind:* function

*Thread Safety:* tbd

<span id="page-22-0"></span>[visedEntity](#page-19-3).

<span id="page-22-1"></span>[visedEntity](#page-19-3).

23 of 30

**8.1.3.1.3 GetLocalSupervisionStatus**

*Return value:* None *Thread Safety:* tbd

*Parameters (in):* t checkpoint identifier.

LocalSupervisionStatus GetLocalSupervisionStatus();

*Symbol:* ara::phm::SupervisedEntity::GetLocalSupervisionStatus()

*Syntax:* LocalSupervisionStatus GetLocalSupervisionStatus (); *Return value:* LocalSupervisionStatus the local supervision status.

*Description:* returns the local supervision status that the supervised entity belongs to

GlobalSupervisionStatus GetGlobalSupervisionStatus();

Adaptive Platform

*Kind:* function

*Thread Safety:* tbd

*Symbol:* ara::phm::SupervisedEntity::GetGlobalSupervisionStatus()

*Syntax:* GlobalSupervisionStatus GetGlobalSupervisionStatus (); *Return value:* GlobalSupervisionStatus the global supervision status.

*Description:* returns the global supervision status that the supervised entity belongs to

The Platform Health Management shall provide constructor for class [HealthChannel](#page-19-4)

<span id="page-23-1"></span>HealthChannel(ara::core::InstanceSpecifier const& instance);

*Symbol:* ara::phm::HealthChannel::HealthChannel(ara::core::InstanceSpecifier const &instance)

*Parameters (in):* instance instance specifier of the health channel

*Syntax:* inline HealthChannel (ara::core::InstanceSpecifier const &instance);

The Platform Health Management shall provide a method ReportHealthStatus, pro-

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Scope:* class ara::phm::SupervisedEntity

*Header file:* #include "ara/phm/supervised\_entity.h"

c*[\(RS\\_PHM\\_00101,](#page-11-3) [RS\\_HM\\_09237\)](#page-10-2)*

**8.1.3.2.1 Creation of a [HealthChannel](#page-19-4)**

*Scope:* class ara::phm::HealthChannel

*Header file:* #include "ara/phm/health\_channel.h" *Description:* Creation of a HealthChannel.

c*[\(RS\\_PHM\\_00102,](#page-11-4) [RS\\_HM\\_09257,](#page-10-4) [RS\\_HM\\_09240\)](#page-10-5)*

void ReportHealthStatus(HealthStatus status);

<span id="page-23-2"></span>Where Enum is defined by the class template [HealthChannel](#page-19-4)

indicating the instance specifier of the [HealthChannel](#page-19-4).

<span id="page-23-0"></span>**8.1.3.2 [HealthChannel](#page-19-4) API**

**[SWS\_PHM\_00457]**{DRAFT} d

**8.1.3.2.2 ReportHealthStatus**

**[SWS\_PHM\_01128]**{DRAFT} d

24 of 30

vided by [HealthChannel](#page-19-4).

*Kind:* function

*Thread Safety:* tbd

Adaptive Platform

*Kind:* function

*Return value:* None *Thread Safety:* tbd

25 of 30

*Symbol:* ara::phm::HealthChannel::ReportHealthStatus(Enum t)

*Parameters (in):* t the Health Status.

*Syntax:* void ReportHealthStatus (Enum t);

<span id="page-24-0"></span>**8.1.3.3 Forward supervision state (daisy-chain)**

This feature is not supported by this AUTOSAR release.

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Scope:* class ara::phm::HealthChannel

*Header file:* #include "ara/phm/health\_channel.h"

*Description:* Reports a Health Status.

c*[\(RS\\_PHM\\_00102,](#page-11-4) [RS\\_HM\\_09257\)](#page-10-4)*

Adaptive Platform

<span id="page-25-0"></span>**A Not applicable requirements**

<span id="page-25-1"></span>**B Removed requirements**

<span id="page-25-15"></span>**[SWS\_PHM\_NA]**{DRAFT} d These requirements are not applicable as they are not

<span id="page-25-13"></span>**[SWS\_PHM\_01005]**{DRAFT} **Namespace of generated header files for a [Super-](#page-6-0)**

<span id="page-25-10"></span>**[SWS\_PHM\_01020]**{DRAFT} **Folder structure for [Supervised Entity](#page-6-0) files** d

<span id="page-25-9"></span>**[SWS\_PHM\_01002]**{DRAFT} **Generated header files for Supervised Entities** d

<span id="page-25-14"></span>**[SWS\_PHM\_01113]**{DRAFT} **Namespace of generated header files for a [Health](#page-5-7)**

<span id="page-25-11"></span>**[SWS\_PHM\_01114]**{DRAFT} **Folder structure for [Supervised Entity](#page-6-0) files** d

<span id="page-25-12"></span>**[SWS\_PHM\_01115]**{DRAFT} **Generated header files for [Health Channels](#page-5-7)** d This

<span id="page-25-5"></span>**[SWS\_PHM\_00424]**{DRAFT} **Enumeration for [Supervised Entity](#page-6-0)** d This requirement has been removed. c*[\(RS\\_PHM\\_00003,](#page-11-5) [RS\\_PHM\\_00101,](#page-11-3) [RS\\_HM\\_09254\)](#page-10-3)*

<span id="page-25-6"></span>**[SWS\_PHM\_00425]**{DRAFT} **Definition of enumerators of [Supervised Enti](#page-6-0)[tys](#page-6-0)** d This requirement has been removed. c*[\(RS\\_PHM\\_00003,](#page-11-5) [RS\\_PHM\\_00101,](#page-11-3)*

**[SWS\_PHM\_01116]**{DRAFT} **Definition of an identifier for a [Supervised En](#page-6-0)[titys](#page-6-0)** d This requirement has been removed. c*[\(RS\\_PHM\\_00003,](#page-11-5) [RS\\_HM\\_09240,](#page-10-5)*

**[SWS\_PHM\_01133]**{DRAFT} **Definition of an identifier for a Supervised Entity Prototype** d This requirement has been removed. c*[\(RS\\_PHM\\_00003,](#page-11-5) [RS\\_HM\\_09240,](#page-10-5)*

<span id="page-25-7"></span>**[SWS\_PHM\_01118]**{DRAFT} **Enumeration for [Health Channel](#page-5-7)** d This require-

<span id="page-25-8"></span>**[SWS\_PHM\_01119]**{DRAFT} **Definition of enumerators of [Health Channels](#page-5-7)** d This requirement has been removed. c*[\(RS\\_PHM\\_00003,](#page-11-5) [RS\\_PHM\\_00102,](#page-11-4)*

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

ment has been removed. c*[\(RS\\_PHM\\_00003,](#page-11-5) [RS\\_PHM\\_00102,](#page-11-4) [RS\\_HM\\_09257\)](#page-10-4)*

**[vised Entity](#page-6-0)** d This requirement has been removed. c*[\(RS\\_PHM\\_00002\)](#page-11-2)*

This requirement has been removed. c*[\(RS\\_PHM\\_00001\)](#page-11-1)*

This requirement has been removed. c*[\(RS\\_PHM\\_00001\)](#page-11-1)*

This requirement has been removed. c*[\(RS\\_PHM\\_00001\)](#page-11-1)*

requirement has been removed. c*[\(RS\\_PHM\\_00001\)](#page-11-1)*

<span id="page-25-2"></span>*[RS\\_HM\\_09254\)](#page-10-3)*

<span id="page-25-4"></span>*[RS\\_HM\\_09241\)](#page-10-6)*

*[RS\\_HM\\_09241\)](#page-10-6)*

<span id="page-25-3"></span>*[RS\\_HM\\_09257\)](#page-10-4)*

26 of 30

**[Channel](#page-5-7)** d This requirement has been removed. c*[\(RS\\_PHM\\_00002\)](#page-11-2)*

within the scope of this release. c*[\(RS\\_PHM\\_00108,](#page-12-0) [RS\\_PHM\\_00109\)](#page-12-1)*

Adaptive Platform

**[SWS\_PHM\_01120]**{DRAFT} **Definition of an identifier for a [Health Chan](#page-5-7)[nel](#page-5-7)** d This requirement has been removed. c*[\(RS\\_PHM\\_00003,](#page-11-5) [RS\\_HM\\_09240,](#page-10-5)*

**[SWS\_PHM\_01121]**{DRAFT} **Definition of an identifier for a Health Channel Prototype** d This requirement has been removed. c*[\(RS\\_PHM\\_00003,](#page-11-5) [RS\\_HM\\_09240,](#page-10-5)*

<span id="page-26-2"></span>**[SWS\_PHM\_00321]**{DRAFT} **Underlying data types** d This requirement has been removed. c*[\(RS\\_PHM\\_00101,](#page-11-3) [RS\\_PHM\\_00102,](#page-11-4) [RS\\_HM\\_09254,](#page-10-3) [RS\\_HM\\_09257\)](#page-10-4)*

<span id="page-26-8"></span>**[SWS\_PHM\_01131]**{DRAFT} **Identifier Class Template** d This requirement has been removed. c*[\(RS\\_PHM\\_00101,](#page-11-3) [RS\\_PHM\\_00102,](#page-11-4) [RS\\_HM\\_09254,](#page-10-3)*

**[SWS\_PHM\_01010]**{DRAFT} **PHM Class** d This requirement has been removed. c

<span id="page-26-3"></span>**[SWS\_PHM\_00458]**{DRAFT} **Creation of PHM service interface** d This requirement has been removed. c*[\(RS\\_PHM\\_00101,](#page-11-3) [RS\\_PHM\\_00102,](#page-11-4) [RS\\_HM\\_09254,](#page-10-3)*

**[SWS\_PHM\_01124]**{DRAFT} **Copy constructor for the use by SupervisedEntity and by HealthChannel** d This requirement has been removed. c*[\(RS\\_PHM\\_00101,](#page-11-3)*

**[SWS\_PHM\_01125]**{DRAFT} **The Platform Health Management shall provide a protected method ReportCheckpoint, provided by PHM** d This requirement has

<span id="page-26-7"></span>**[SWS\_PHM\_01126]**{DRAFT} **The Platform Health Management shall provide a protected method ReportHealthStatus, provided by PHM** d This requirement has

<span id="page-26-0"></span>**C Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document to describe Inter-Functional Cluster (IFC) interfaces. In addition, the standardized public interfaces which are accessible by user space applications can also be used for inter-

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementa-

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*[\(RS\\_PHM\\_00101,](#page-11-3) [RS\\_PHM\\_00102,](#page-11-4) [RS\\_HM\\_09254,](#page-10-3) [RS\\_HM\\_09257\)](#page-10-4)*

<span id="page-26-6"></span>*[RS\\_PHM\\_00102,](#page-11-4) [RS\\_HM\\_09254,](#page-10-3) [RS\\_HM\\_09257\)](#page-10-4)*

been removed. c*[\(RS\\_PHM\\_00101,](#page-11-3) [RS\\_HM\\_09254\)](#page-10-3)*

been removed. c*[\(RS\\_PHM\\_00102,](#page-11-4) [RS\\_HM\\_09254\)](#page-10-3)*

might depend e.g. on the used Operating System.

action between Functional Clusters.

27 of 30

<span id="page-26-1"></span>*[RS\\_HM\\_09241\)](#page-10-6)*

*[RS\\_HM\\_09241\)](#page-10-6)*

<span id="page-26-4"></span>*[RS\\_HM\\_09257\)](#page-10-4)*

<span id="page-26-5"></span>*[RS\\_HM\\_09257\)](#page-10-4)*

Adaptive Platform

tion of different Functional Clusters. Details of the interfaces are up to the platform

Name Description Requirements

cess that changed state.

deactivated

State New state of the specified process.

**Table C.1: Process State Transition Event**

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* This meta-class provides the ability to implement a PortInterface for interaction with the Platform Health

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

checkpoint PhmCheckpoint \* aggr Defines the set of checkpoints which can be reported on

**Table D.1: PhmSupervisedEntityInterface**

— AUTOSAR CONFIDENTIAL —

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PlatformHealthManagementInterface](#page-28-1)*, *Port*

this supervised entity. **Tags:** atp.Status=draft

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

The process state change notification can be used by the Platform Health Manager to detemine which Supervision Entity is activated or

provider. Additional interfaces, parameters and return values can be added.

**Parameters (in)** Process identifier Unique named identifier of the Pro-

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=PlatformHealthManagementInterfaces

<span id="page-27-0"></span>**C.1 Interface Tables**

**Parameters (inout)** None **Parameters (out)** None **Return value** None

<span id="page-27-1"></span>**C.1.1 Process State Transition Event**

*Intended users* Execution Management

<span id="page-27-2"></span>**D Mentioned Class Tables**

*Class* **PhmSupervisedEntityInterface**

<span id="page-27-3"></span>Management Supervised Entity.

*Attribute Type Mul. Kind Note*

**Tags:** atp.Status=draft

*Interface*, *Referrable*

28 of 30

Process State

*Name proposal* \*ProcessChanged\* **Functionality** Notify a change of a Adaptive Platform

<span id="page-28-0"></span>PlatformHealthManagementContribution.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

HealthManagementContribution. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

HealthManagementContribution. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

HealthManagementContribution. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

PlatformHealthManagementContribution.

PlatformHealthManagementContribution.

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

atp.Status=draft xml.sequenceOffset=60

atp.Status=draft xml.sequenceOffset=50

atp.Status=draft xml.sequenceOffset=10

atp.Status=draft xml.sequenceOffset=30

atp.Status=draft xml.sequenceOffset=40

<span id="page-28-1"></span>atp.Status=draft xml.sequenceOffset=20

LocalSupervision \* aggr Collection of LocalSupervisions in the context of a

GlobalSupervision \* aggr Collection of GlobalSupervisions in the context of a

*Class* **PlatformHealthManagementContribution**

atp.Status=draft

global Supervision

local Supervision

29 of 30

*Note* This element defines a contribution to the Platform Health Management.

*Element*, *Referrable*, *UploadablePackageElement*

**Tags:** atp.ManifestKind=ExecutionManifest

*Attribute Type Mul. Kind Note*

*Class PlatformHealthManagementInterface* (abstract)

Health Management. **Tags:** atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement

action PhmAction \* aggr Collection of Actions and ActionLists in the context of a

arbitration PhmArbitration \* aggr Collection of Arbitrations in the context of a Platform

checkpoint SupervisionCheckpoint \* aggr Collection of checkpoints in the context of a Platform

healthChannel HealthChannel \* aggr Collection of HealthChannels in the context of a Platform

**Table D.2: PlatformHealthManagementContribution**

*Note* This meta-class provides the abstract ability to define a PortInterface for the interaction with Platform

5

— AUTOSAR CONFIDENTIAL —

atp.recommendedPackage=PlatformHealthManagementContributions *Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

Adaptive Platform

4

**Table D.3: PlatformHealthManagementInterface**

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*

*Class PlatformHealthManagementInterface* (abstract)

30 of 30

*Subclasses* PhmHealthChannelInterface, [PhmSupervisedEntityInterface](#page-27-3) *Attribute Type Mul. Kind Note* – – – – –

Adaptive Platform