Specification of Platform Health

• Described the interfaces with functional clusters execution

• Initial release

management and state management

Management for Adaptive

Platform

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

**Document Title**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 851

**Document Status** Final

**Part of Standard Release** 18-10

2018-10-31 18-10

2018-03-29 18-03

1 of 51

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

2 of 51

writing from the publisher.

Adaptive Platform

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and abbreviations](#page-5-0) 6

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-8-0) 9

[5 Dependencies to other modules](#page-9-0) 10

[6 Requirements Tracing](#page-10-0) 11

[7 Functional specification](#page-13-0) 14

[8 Platform Health Management API specification](#page-15-0) 16

[A Not applicable requirements](#page-34-0) 35

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[8.1 C++ language binding](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [8.1.1 API Header files](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [8.1.1.1 Generated header file\(s\)](#page-15-3) . . . . . . . . . . . . . . . . 16 [8.1.1.2 Non-generated header files](#page-18-0) . . . . . . . . . . . . . . 19 [8.1.2 API Types](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.1.2.1 Generated Types](#page-20-1) . . . . . . . . . . . . . . . . . . . . 21 [8.1.2.2 Non-generated types](#page-24-0) . . . . . . . . . . . . . . . . . . 25 [8.1.2.3 Daisy Chaining Related Types \(Non-generated\)](#page-27-0) . . . 28 [8.1.2.4 Error and Exception Types](#page-27-1) . . . . . . . . . . . . . . . 28 [8.1.2.5 E2E Related Data Types](#page-27-2) . . . . . . . . . . . . . . . . 28 [8.1.3 API Reference](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 8.1.3.1 [SupervisedEntity](#page-28-1) API . . . . . . . . . . . . . . . 29 8.1.3.2 [HealthChannel](#page-30-0) API . . . . . . . . . . . . . . . . . 31 [8.1.3.3](#page-31-0) PHM API . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.1.3.4 Forward supervision state \(daisy-chain\)](#page-33-0) . . . . . . . 34

[7.1 General description](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2 Supervision of Supervised Entities](#page-13-2) . . . . . . . . . . . . . . . . . . . . 14 [7.3 Supervision Modes](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.4 Recovery actions](#page-13-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . 8 [3.2 Related specification](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 Platform dependencies](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.1.1 Dependencies on Execution Management](#page-9-2) . . . . . . . . . . 10 [5.1.2 Dependencies on State Management](#page-9-3) . . . . . . . . . . . . . 10 [5.1.3 Dependencies on Watchdog Interface](#page-9-4) . . . . . . . . . . . . . 10 [5.1.4 Dependencies on other Functional Clusters](#page-9-5) . . . . . . . . . . 10

**Table of Contents**

3 of 51

Adaptive Platform

[B Interfaces to other Functional Clusters \(informative\)](#page-34-1) 35

[C Example implementation of](#page-35-0) ara::phm 36

[D Mentioned Class Tables](#page-46-0) 47

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

4 of 51

[B.1 Interface Tables](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [B.1.1 Process State Transition Event](#page-34-3) . . . . . . . . . . . . . . . . . 35

[C.1 Application](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [C.2 PHM Generated code](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [C.3 PHM Non-generated code](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . 42

Adaptive Platform

<span id="page-4-0"></span>**1 Introduction and functional overview**

tional cluster within the Adaptive Platform [\[1\]](#page-7-3).

relevant requirements from this standard.

RS Health Monitoring] and [\[4,](#page-7-6) SWS Health Monitoring].

Management].

5 of 51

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

<span id="page-5-8"></span>PHM Platform Health Management

glossary].

6 of 51

The glossary below includes acronyms and abbreviations relevant to the specification or implementation of [Health Monitoring](#page-5-1) that are not included in the [\[6,](#page-7-8) AUTOSAR

E2E AUTOSAR End to End communication protection mechanism

<span id="page-5-4"></span>Alive Supervision Mechanism to check the timing constraints of cyclic [Supervised](#page-6-0)

<span id="page-5-2"></span>Checkpoint A point in the control flow of a [Supervised Entity](#page-6-0) where the

<span id="page-5-5"></span>Deadline Supervision Mechanism to check that the timing constraints for execution of

<span id="page-5-3"></span>Global Supervision Status Status that summarizes the [Local Supervision Status](#page-6-1) of

Graph A set of [Checkpoint](#page-5-2)s connected through Transitions, where at

<span id="page-5-6"></span>Health Channel Channel providing information about the health status of a

<span id="page-5-1"></span>Health Monitoring Supervision of the software behaviour for correct timing and se-

<span id="page-5-9"></span>Health Status A set of states that are relevant to the supervised software (e.g.

— AUTOSAR CONFIDENTIAL —

activity is reported.

<span id="page-5-7"></span>Daisy chaining Chaining multiple instances of [Health Monitoring](#page-5-1)

min and max limits.

the Graph.

ECU status, ...).

quence.

algorithm).

[Entity](#page-6-0)s to be within the configured min and max limits.

the transition from a to a corresponding are within the configured

least one of [Checkpoint](#page-5-2)s is an Initial [Checkpoint](#page-5-2) and there is a path (through Transitions) between any two [Checkpoint](#page-5-2)s of

(sub)system. This might be the [Global Supervision Sta](#page-5-3)[tus](#page-5-3) of an application, the result any test routine or the status reported by a (sub)system (e.g. voltage monitoring, OS kernel,

the [Global Supervision Status](#page-5-3) of an application, a Voltage State, an application state, the result of a RAM monitoring

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

all [Supervised Entity](#page-6-0)s of a software subsystem.

CM AUTOSAR Adaptive Communication Management DM AUTOSAR Adaptive Diagnostic Management

Adaptive Platform

([Supervised Entity](#page-6-0) or set of Supervised Entities) is executed in the sequence defined by the programmer (by the developed

[sion](#page-5-4), [Deadline Supervision](#page-5-5) and [Logical Supervision](#page-6-2)

vised Entity denotes a collection of [Checkpoint](#page-5-2)s within a software component. There may be zero, one or more Supervised Entities in a Software Component. A [Supervised Entity](#page-6-0) may be instantiated multiple times, in which case each instance is in-

<span id="page-6-2"></span>Logical Supervision Kind of online supervision of software that checks if the software

<span id="page-6-1"></span>Local Supervision Status Status that represents the current result of [Alive Supervi-](#page-5-4)

<span id="page-6-0"></span>Supervised Entity A software entity which is included in the supervision. A Super-

dependently supervised.

**Table 2.1: Acronyms**

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

of a single [Supervised Entity](#page-6-0).

code).

7 of 51

<span id="page-6-3"></span>Platform Health Management [Health Monitoring](#page-5-1) for the Adaptive Platform

Adaptive Platform

<span id="page-7-0"></span>**3 Related documentation**

<span id="page-7-3"></span>[1] Explanation of Adaptive Platform Design AUTOSAR\_EXP\_PlatformDesign

<span id="page-7-5"></span>[3] Requirements on Health Monitoring AUTOSAR\_RS\_HealthMonitoring

<span id="page-7-6"></span>[4] Specification of Health Monitoring

<http://www.iso.org>

AUTOSAR\_TR\_Glossary

<span id="page-7-8"></span>[6] Glossary

tems

See section [3.1.](#page-7-1)

8 of 51

AUTOSAR\_SWS\_HealthMonitoring

<span id="page-7-9"></span>[7] Specification of Execution Management

AUTOSAR\_TR\_AdaptiveMethodology

AUTOSAR\_RS\_CPP14Guidelines

<span id="page-7-2"></span>**3.2 Related specification**

<span id="page-7-10"></span>[8] Methodology for Adaptive Platform

AUTOSAR\_SWS\_ExecutionManagement

AUTOSAR\_RS\_PlatformHealthManagement

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-7-4"></span>[2] Requirements on Platform Health Management for Adaptive Platform

<span id="page-7-7"></span>[5] ISO 26262 (Part 1-10) – Road vehicles – Functional Safety, First edition

<span id="page-7-11"></span>[9] Guidelines for the use of the C++14 language in critical and safety-related sys-

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

Adaptive Platform

<span id="page-8-0"></span>**4 Constraints and assumptions**

<span id="page-8-5"></span>**[SWS\_PHM\_00110]** dDaisy chaining (i.e. forwarding Supervision Status, Checkpoint or Health channel information to an entity external to PHM or another PHM instance) is currently not supported in this document release. c*[\(RS\\_PHM\\_00108,](#page-12-0)*

**[SWS\_PHM\_00111]** dPlatform Health Management configuration related to Supervision Modes is not fully supported in this document release. c*[\(RS\\_PHM\\_00104,](#page-11-0)*

**[SWS\_PHM\_00112]** dAn API to inform Supervised Entities about the Supervision states is available only in polling mode. No API using notification mode is available

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

Interface with the Diagnostic Manager is not specified in this release.

<span id="page-8-1"></span>**4.1 Limitations**

<span id="page-8-4"></span>*[RS\\_PHM\\_00109\)](#page-12-1)*

<span id="page-8-3"></span>*[RS\\_HM\\_09253\)](#page-10-1)*

No restriction

9 of 51

in this release. c*[\(RS\\_HM\\_09237\)](#page-10-2)*

<span id="page-8-2"></span>**4.2 Applicability to car domains**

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

It is possible for all functional clusters to use the Supervision mechanisms provided by the Platform Health Management by using [Checkpoint](#page-5-2)s and the [Health Channel](#page-5-6)s

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-9-1"></span>**5.1 Platform dependencies**

change of a process.

ara::com.

dog Interface.

10 of 51

as the other Applications.

Adaptive Platform

[\[SWS\\_PHM\\_00112\]](#page-8-3) [\[SWS\\_PHM\\_01134\]](#page-29-0) [\[SWS\\_PHM\\_01135\]](#page-29-1) [\[SWS\\_PHM\\_01136\]](#page-25-0) [\[SWS\\_PHM\\_01137\]](#page-25-1)

[\[SWS\\_PHM\\_00457\]](#page-30-1) [\[SWS\\_PHM\\_01116\]](#page-21-0) [\[SWS\\_PHM\\_01120\]](#page-23-0) [\[SWS\\_PHM\\_01121\]](#page-23-1) [\[SWS\\_PHM\\_01123\]](#page-28-2) [\[SWS\\_PHM\\_01133\]](#page-21-1)

[\[SWS\\_PHM\\_01116\]](#page-21-0) [\[SWS\\_PHM\\_01120\]](#page-23-0) [\[SWS\\_PHM\\_01121\]](#page-23-1) [\[SWS\\_PHM\\_01133\]](#page-21-1)

[\[SWS\\_PHM\\_00111\]](#page-8-4)

[\[SWS\\_PHM\\_00321\]](#page-24-1) [\[SWS\\_PHM\\_00424\]](#page-20-2) [\[SWS\\_PHM\\_00425\]](#page-20-3) [\[SWS\\_PHM\\_00458\]](#page-31-1) [\[SWS\\_PHM\\_01010\]](#page-26-0) [\[SWS\\_PHM\\_01123\]](#page-28-2) [\[SWS\\_PHM\\_01124\]](#page-31-2) [\[SWS\\_PHM\\_01125\]](#page-32-0) [\[SWS\\_PHM\\_01127\]](#page-28-3) [\[SWS\\_PHM\\_01131\]](#page-24-2) [\[SWS\\_PHM\\_01132\]](#page-25-2)

[\[SWS\\_PHM\\_00321\]](#page-24-1) [\[SWS\\_PHM\\_00457\]](#page-30-1) [\[SWS\\_PHM\\_00458\]](#page-31-1) [\[SWS\\_PHM\\_01010\]](#page-26-0) [\[SWS\\_PHM\\_01118\]](#page-22-0) [\[SWS\\_PHM\\_01119\]](#page-22-1) [\[SWS\\_PHM\\_01122\]](#page-26-1) [\[SWS\\_PHM\\_01124\]](#page-31-2) [\[SWS\\_PHM\\_01126\]](#page-33-1) [\[SWS\\_PHM\\_01128\]](#page-30-2) [\[SWS\\_PHM\\_01131\]](#page-24-2)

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

<span id="page-10-4"></span>**[RS\_HM\_09240]** Health Monitoring shall support

<span id="page-10-5"></span>**[RS\_HM\_09241]** Health Monitoring shall support

<span id="page-10-1"></span>**[RS\_HM\_09253]** Health Monitoring shall support

Modes.

<span id="page-10-3"></span>**[RS\_HM\_09254]** Health Monitoring shall provide

<span id="page-10-6"></span>**[RS\_HM\_09257]** Health Monitoring shall provide

status.

11 of 51

<span id="page-10-0"></span>**6 Requirements Tracing**

Adaptive Platform

[\[SWS\\_PHM\\_01002\]](#page-16-0) [\[SWS\\_PHM\\_01013\]](#page-18-1) [\[SWS\\_PHM\\_01020\]](#page-16-1) [\[SWS\\_PHM\\_01101\]](#page-18-2) [\[SWS\\_PHM\\_01114\]](#page-17-0) [\[SWS\\_PHM\\_01115\]](#page-17-1)

[\[SWS\\_PHM\\_01005\]](#page-15-4) [\[SWS\\_PHM\\_01018\]](#page-18-3) [\[SWS\\_PHM\\_01113\]](#page-16-2)

[\[SWS\\_PHM\\_00424\]](#page-20-2) [\[SWS\\_PHM\\_00425\]](#page-20-3) [\[SWS\\_PHM\\_01116\]](#page-21-0) [\[SWS\\_PHM\\_01118\]](#page-22-0) [\[SWS\\_PHM\\_01119\]](#page-22-1) [\[SWS\\_PHM\\_01120\]](#page-23-0) [\[SWS\\_PHM\\_01121\]](#page-23-1) [\[SWS\\_PHM\\_01122\]](#page-26-1) [\[SWS\\_PHM\\_01132\]](#page-25-2) [\[SWS\\_PHM\\_01133\]](#page-21-1)

[\[SWS\\_PHM\\_00321\]](#page-24-1) [\[SWS\\_PHM\\_00424\]](#page-20-2) [\[SWS\\_PHM\\_00425\]](#page-20-3) [\[SWS\\_PHM\\_00458\]](#page-31-1) [\[SWS\\_PHM\\_01010\]](#page-26-0) [\[SWS\\_PHM\\_01123\]](#page-28-2) [\[SWS\\_PHM\\_01124\]](#page-31-2) [\[SWS\\_PHM\\_01125\]](#page-32-0) [\[SWS\\_PHM\\_01127\]](#page-28-3) [\[SWS\\_PHM\\_01131\]](#page-24-2) [\[SWS\\_PHM\\_01132\]](#page-25-2) [\[SWS\\_PHM\\_01134\]](#page-29-0) [\[SWS\\_PHM\\_01135\]](#page-29-1)

[\[SWS\\_PHM\\_00321\]](#page-24-1) [\[SWS\\_PHM\\_00457\]](#page-30-1) [\[SWS\\_PHM\\_00458\]](#page-31-1) [\[SWS\\_PHM\\_01010\]](#page-26-0) [\[SWS\\_PHM\\_01118\]](#page-22-0) [\[SWS\\_PHM\\_01119\]](#page-22-1) [\[SWS\\_PHM\\_01122\]](#page-26-1) [\[SWS\\_PHM\\_01124\]](#page-31-2) [\[SWS\\_PHM\\_01126\]](#page-33-1) [\[SWS\\_PHM\\_01128\]](#page-30-2) [\[SWS\\_PHM\\_01131\]](#page-24-2)

[\[SWS\\_PHM\\_00111\]](#page-8-4)

[\[SWS\\_PHM\\_NA\]](#page-34-4)

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

**Requirement Description Satisfied by**

[Management](#page-6-3) shall provide a standardized header file structure for each service.

define the namespace for the

[Management](#page-6-3) shall define how language specific data types are derived from modeled data

[Management](#page-6-3) shall provide a standardized C++ interface for the reporting of [Checkpoints](#page-5-2) .

[Management](#page-6-3) shall provide a standardized C++ interface for the reporting of [Health](#page-5-6)

[Management](#page-6-3) shall realize the Supervision Mode as a tuple of Execution Management states.

[Management](#page-6-3) shall support different allocations/distributions of a [Supervised Entity](#page-6-0) through threads and processes.

— AUTOSAR CONFIDENTIAL —

respective service.

<span id="page-11-2"></span>**[RS\_PHM\_00001]** The [Platform Health](#page-6-3)

<span id="page-11-1"></span>**[RS\_PHM\_00002]** The service header files shall

types.

<span id="page-11-3"></span>**[RS\_PHM\_00003]** The [Platform Health](#page-6-3)

<span id="page-11-4"></span>**[RS\_PHM\_00101]** [Platform Health](#page-6-3)

<span id="page-11-5"></span>**[RS\_PHM\_00102]** [Platform Health](#page-6-3)

<span id="page-11-0"></span>**[RS\_PHM\_00104]** [Platform Health](#page-6-3)

<span id="page-11-6"></span>**[RS\_PHM\_00105]** [Platform Health](#page-6-3)

12 of 51

[Channel](#page-5-6) .

Adaptive Platform

[\[SWS\\_PHM\\_NA\]](#page-34-4)

[\[SWS\\_PHM\\_NA\]](#page-34-4)

[\[SWS\\_PHM\\_00110\]](#page-8-5)

[\[SWS\\_PHM\\_00110\]](#page-8-5)

**Requirement Description Satisfied by**

[Management](#page-6-3) shall support allocating of multiple

[Management](#page-6-3) shall support multiple instantiation.

[Management](#page-6-3) shall provide a standardized interface between

[Management](#page-6-3) components used

[Management](#page-6-3) shall provide the [Daisy chaining](#page-5-7) interface

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

[Platform Health](#page-6-3)

in a daisy chain.

over ara::com .

[Supervised Entitys](#page-6-0) to the same process or thread.

<span id="page-12-2"></span>**[RS\_PHM\_00106]** [Platform Health](#page-6-3)

<span id="page-12-3"></span>**[RS\_PHM\_00107]** [Platform Health](#page-6-3)

<span id="page-12-0"></span>**[RS\_PHM\_00108]** [Platform Health](#page-6-3)

<span id="page-12-1"></span>**[RS\_PHM\_00109]** [Platform Health](#page-6-3)

13 of 51

Adaptive Platform

The Platform Health Management supervises the Applications and could trigger a Recovery Action in case any [Supervised Entity](#page-6-0) fails. The Recovery Actions are defined by the integrator based on the software architecture requirements for the Platform Health Management and configured in the Manifests. The Execution Management is responsible for the state dependent management of Application start/stop. All the algorithms and the procedures for the Platform Health Management are described in the Autosar Foundation document [\[4\]](#page-7-6) and are not specified here: only the Autosar Adaptive specificities, including the interfaces with the other functional clusters, are shown here below. The interfaces of Health Management to other Functional Cluster are only

In order to determine if a [Supervised Entity](#page-6-0) is activated or deactivated at the specific time, the Platform Health Management uses the interface with the Execution Manager: the Platform Health Management requests the state of all processes by invoking GetAllProcessState() and it is notified by the Execution Manager by a change in a process state by ProcessChanged() internal interface (for example when a process

A Supervision Mode represents an overall state of a machine or a group of Applications. It is identified by a tuple <machine state, function group state, application state>. The Platform Health Management uses the interface provided by the State Manager

(StateChage() API) to be notified when one of the states has changed.

The following recovery actions are available for an Autosar Adaptive Platform:

• Request the State Manager to switch to a specified Machine, FunctionGroup or

• Request the Execution Manager to force switching to a specified Machine or FunctionGroup State (EnterSafeState API). This action shall be configured instead of the corresponding API with the State Manager if the State Manager has

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<span id="page-13-0"></span>**7 Functional specification**

<span id="page-13-1"></span>**7.1 General description**

informative and not standardized.

<span id="page-13-3"></span>**7.3 Supervision Modes**

<span id="page-13-4"></span>**7.4 Recovery actions**

14 of 51

<span id="page-13-2"></span>**7.2 Supervision of Supervised Entities**

state has changed from running to terminating).

Application state (RequestState API).

issues detected by the supervision mechanisms.

Adaptive Platform

• Request the Execution Manager to restart a specified process (ProcessRestart

• Request the Watchdog driver to perform a watchdog reset (implementor specific

• Report error information to the Diagnostic Manager: not specified in this release.

• Forward error information to another PHM entity or an Application: not specified

**Figure 7.1: [Platform Health Management](#page-6-3) and the environment**

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

API).

API).

15 of 51

in this release.

Adaptive Platform

<span id="page-15-0"></span>**8 Platform Health Management API specification**

that this approach will be modified in upcoming AUTOSAR releases.

This section describes the header files of the ara::phm API.

and [Health Channels](#page-5-6) to use the platform health management.

For each [Supervised Entity](#page-6-0), a separate namespace is generated.

<span id="page-15-4"></span>define the namespace unique, e.g. by using the company domain name.

Note that in this release (2018-10) the C++ language binding uses generated types that are made available to the application (e.g. enumerations with checkpoints), which is generated by AUTOSAR toolchain based on the AUTOSAR manifest. It is possible

The input for the generated header files of [Platform Health Management](#page-6-3) are the AUTOSAR metamodel classes within the [PlatformHealthManagementContribu](#page-48-0)[tion](#page-48-0) description, as defined in the AUTOSAR Adaptive Methodology Specification [\[8\]](#page-7-10).

The generated header files provide the generated types for [Supervised Entitys](#page-6-0)

Namespaces are used to separate the definition of services from each other to prevent name conflicts and they allow to use reasonably short names. It is recommended to

**[SWS\_PHM\_01005] Namespace of generated header files for a [Supervised En](#page-6-0)[tity](#page-6-0)** d Based on the [symbol](#page-47-0) attributes of the ordered [SymbolProps](#page-50-0) aggregated by [PhmSupervisedEntityInterface](#page-48-1), the C++ namespace of a [Supervised En-](#page-6-0)

<sup>6</sup> namespace <PhmSupervisedEntityInterface.namespace[0].symbol> { <sup>7</sup> namespace <PhmSupervisedEntityInterface.namespace[1].symbol> {

<sup>9</sup> namespace <PhmSupervisedEntityInterface.namespace[n].symbol> {

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<sup>11</sup> namespace <PhmSupervisedEntityInterface.shortName> {

<span id="page-15-1"></span>**8.1 C++ language binding**

<span id="page-15-3"></span>**8.1.1.1 Generated header file(s)**

**8.1.1.1.1 [Supervised Entity](#page-6-0)**

[tity](#page-6-0) shall be:

3

5

10

16 of 51

<sup>1</sup> namespace ara { <sup>2</sup> namespace phm {

<sup>8</sup> namespace <...> {

<sup>4</sup> namespace supervised\_entities {

<span id="page-15-2"></span>**8.1.1 API Header files**

Adaptive Platform

<sup>13</sup> } // namespace <PhmSupervisedEntityInterface.shortName>

<sup>15</sup> } // namespace <PhmSupervisedEntityInterface.namespace[n].symbol>

<sup>17</sup> } // namespace <PhmSupervisedEntityInterface.namespace[1].symbol> <sup>18</sup> } // namespace <PhmSupervisedEntityInterface.namespace[0].symbol>

with all namespace names converted to lower-case letters. c*[\(RS\\_PHM\\_00002\)](#page-11-1)*

ara::phm::supervised\_entities::oem:body::headlights::low\_beam

with low\_beam being the name of the [Supervised Entity](#page-6-0) and body, headlights and low\_beam are namespaces used to organize uniquely identify the [Supervised](#page-6-0)

**[SWS\_PHM\_01020] Folder structure for [Supervised Entity](#page-6-0) files** d The generated header files defined by [\[SWS\\_PHM\\_01002\]](#page-16-0) shall be located within the folder:

<folder>/ara/phm/supervised\_entities/<namespace[0]>/.../<namespace[n]>/

<folder> is the start folder for the ara::phm header files specific for a project or

<namespace[0]> ... <namespace[n]> are the namespace names as defined in

**[SWS\_PHM\_01002] Generated header files for Supervised Entities** d The Platform health management shall provide one [Supervised Entity](#page-6-0) *header file* for each [PhmSupervisedEntityInterface](#page-48-1) defined in the input by using the file name <name>.h, where <name> is the [PhmSupervisedEntityInterface](#page-48-1).[shortName](#page-50-1) c

So effectively, for each [Supervised Entity](#page-6-0), there is a separate generated file. There can be several [Supervised Entitys](#page-6-0) in the same namespace, which results

The generation of files/namespaces for [Health Channels](#page-5-6) is similar to the one of

**[SWS\_PHM\_01113] Namespace of generated header files for a [Health Chan](#page-5-6)[nel](#page-5-6)** d Based on the [symbol](#page-47-0) attributes of the ordered [SymbolProps](#page-50-0) aggregated by

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<sup>12</sup> ...

<sup>16</sup> } // namespace <...>

<sup>22</sup> } // namespace phm <sup>23</sup> } // namespace ara

So example namespace could be e.g.

<span id="page-16-0"></span>[\[SWS\\_PHM\\_01005\]](#page-15-4). c*[\(RS\\_PHM\\_00001\)](#page-11-2)*

with several files in the same folder.

**8.1.1.1.2 [Health Channel](#page-5-6)**

<span id="page-16-2"></span>[Supervised Entity](#page-6-0).

17 of 51

<sup>20</sup> } // namespace supervised\_entities

14

19

21

<span id="page-16-1"></span>[Entity](#page-6-0).

where:

platform vendor,

*[\(RS\\_PHM\\_00001\)](#page-11-2)*

Adaptive Platform

[PhmHealthChannelInterface](#page-47-1) in role, the C++ namespace of the [Health Chan-](#page-5-6)

<sup>5</sup> namespace <PhmHealthChannelInterface.namespace[0].symbol> { <sup>6</sup> namespace <PhmHealthChannelInterface.namespace[1].symbol> {

<sup>8</sup> namespace <PhmHealthChannelInterface.namespace[n].symbol> {

<sup>14</sup> } // namespace <PhmHealthChannelInterface.namespace[n].symbol>

<sup>16</sup> } // namespace <PhmHealthChannelInterface.namespace[1].symbol> <sup>17</sup> } // namespace <PhmHealthChannelInterface.namespace[0].symbol>

with all namespace names converted to lower-case letters. c*[\(RS\\_PHM\\_00002\)](#page-11-1)*

ara::phm::health\_channels::oem::drivetrain::wheels:pressure

with pressure being the name of the [Health Channel](#page-5-6) and oem, drivetrain and wheels are namespaces used to organize uniquely identify the [Health Channel](#page-5-6).

<span id="page-17-0"></span>**[SWS\_PHM\_01114] Folder structure for [Supervised Entity](#page-6-0) files** d The generated header files defined by [\[SWS\\_PHM\\_01002\]](#page-16-0) shall be located within the folder:

<folder> is the start folder for the ara::phm header files specific for a project or

<namespace[0]> ... <namespace[n]> are the namespace names as defined in

<span id="page-17-1"></span>**[SWS\_PHM\_01115] Generated header files for [Health Channels](#page-5-6)** d The platform health management shall provide one [Health Channel](#page-5-6) *header file* for each [HealthChannel](#page-46-1) defined in the input by using the file name <name>.h, where

So effectively, for each [Health Channel](#page-5-6), there is a separate generated file. There can be several [Health Channels](#page-5-6) in the same namespace, which results with several

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<name> is the [HealthChannel](#page-46-1).[shortName](#page-50-1) c*[\(RS\\_PHM\\_00001\)](#page-11-2)*

<folder>/ara/phm/health\_channels/<namespace[0]>/.../<namespace[n]>/

<sup>10</sup> namespace <PhmHealthChannelInterface.shortName> {

<sup>12</sup> } // namespace <PhmHealthChannelInterface.shortName>

[nel](#page-5-6) shall be:

4

9

13

18

20

where:

18 of 51

platform vendor,

files in the same folder.

<sup>11</sup> ...

<sup>1</sup> namespace ara { <sup>2</sup> namespace phm {

<sup>7</sup> namespace <...> {

<sup>15</sup> } // namespace <...>

<sup>21</sup> } // namespace phm <sup>22</sup> } // namespace ara

<sup>19</sup> } // namespace health\_channels

So example namespace could be e.g.

[\[SWS\\_PHM\\_01113\]](#page-16-2). c*[\(RS\\_PHM\\_00001\)](#page-11-2)*

<sup>3</sup> namespace health\_channels {

Adaptive Platform

The Non-generated header files include the types that provide the ara::phm API. Such type definitions are used in the standardized interfaces defined in chapter [8.1.3.](#page-28-0)

1. [PHM](#page-5-8) - existing in one instance per application, providing supervisions executed

2. [LocalSupervisionStatus](#page-25-3) - an enum class representing [Local Supervi-](#page-6-1)

3. [GlobalSupervisionStatus](#page-25-4) - an enum class representing [Global Super-](#page-5-3)

<span id="page-18-2"></span>**[SWS\_PHM\_01101] Folder structure for non-generated files** d The *Non-generated*

<folder> is the start folder for the ara::phm header files specific for a project or

<span id="page-18-3"></span>**[SWS\_PHM\_01018] Non-generated header file namespace** d The C++ namespace

<span id="page-18-1"></span>**[SWS\_PHM\_01013] Non-generated header file existence** d The platform health

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

management shall provide the following non-generated header files:

for the data type definitions included by the *Non-generated header file* shall be:

locally and providing the communication with remote [PHM](#page-5-8) components.

4. [SupervisedEntity](#page-25-5) - a class to report [Checkpoints](#page-5-2).

5. [HealthChannel](#page-26-2) - a class to report [Health Statuses](#page-5-9).

<span id="page-18-0"></span>**8.1.1.2 Non-generated header files**

There are following classes:

[sion Status](#page-6-1).

[vision Status](#page-5-3).

<folder>/ara/phm/

<sup>1</sup> namespace ara { <sup>2</sup> namespace phm {

c*[\(RS\\_PHM\\_00002\)](#page-11-1)*

<sup>4</sup> } // namespace phm <sup>5</sup> } // namespace ara

1. PHM.hpp and PHM.cpp

2. LocalSupervisionStatus

4. SupervisedEntity.hpp

5. HealthChannel.hpp

c*[\(RS\\_PHM\\_00001\)](#page-11-2)*

19 of 51

3. GlobalSupervisionStatus.hpp

where:

<sup>3</sup> ...

*header file*s shall be located within the folder:

platform vendor. c*[\(RS\\_PHM\\_00001\)](#page-11-2)*

Adaptive Platform

Note that in the current demonstrator SupervisedEntity.cpp and HealthChannel.cpp are

It is not mandatory that all data type definitions are located directly in the *Nongenerated header file*. Health Management implementation can also distribute the definitions into different header files, but at least all those header files need to be in-

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

not needed as they are implemented as class templates.

cluded into the *Non-generated header file*.

20 of 51

Adaptive Platform

This chapter describes the standardized types provided by the ara::phm API, both the ones generated from the description based on the AUTOSAR Metamodel and the

The types described in this chapter will exist only if there is a related [PhmSu](#page-48-1)[pervisedEntityInterface](#page-48-1) or [PhmHealthChannelInterface](#page-47-1) configured by the user, i.e. they are fully dependent on the input configuration. These types are intended to be used for the unique, configuration-dependent identification of [Supervised En-](#page-6-0)

An Enumeration is not a plain primitive data type, but a structural description defined with a set of custom identifiers known as *enumerators* representing the possible values. In C++, an enumeration is a first-class object and can take any of these enumerators

The following three items are generated for each [Supervised Entity](#page-6-0), within the

<span id="page-20-2"></span>**[SWS\_PHM\_00424] Enumeration for [Supervised Entity](#page-6-0)** d For each [PhmSuper](#page-48-1)[visedEntityInterface](#page-48-1), there shall exist the corresponding type declaration as:

**<enumerator-list>** are the enumerators as defined by [\[SWS\\_PHM\\_00425\]](#page-20-3).

<span id="page-20-3"></span>**[SWS\_PHM\_00425] Definition of enumerators of [Supervised Entitys](#page-6-0)** d For each [PhmCheckpoint](#page-47-2) contained in the [PhmSupervisedEntityInterface](#page-48-1), there shall exist the corresponding enumeration nested in the declaration defined by

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

**[EnumUnderlyingType](#page-24-3)** defines the standardized underlying type for the Id.

**8.1.2.1.1 Generated code for [PhmSupervisedEntityInterface](#page-48-1)**

1. An enumeration with the [Checkpoints](#page-5-2)

2. A type identifying this [Supervised Entity](#page-6-0)

enum class Checkpoints : EnumUnderlyingType {

c*[\(RS\\_PHM\\_00003,](#page-11-3) [RS\\_PHM\\_00101,](#page-11-4) [RS\\_HM\\_09254\)](#page-10-3)*

3. A type identifying each [Supervised Entity](#page-6-0) prototype

<span id="page-20-0"></span>**8.1.2 API Types**

as a value.

namespace:

};

where:

21 of 51

<enumerator-list>

[\[SWS\\_PHM\\_00424\]](#page-20-2) as:

specific ones that are non-generated.

<span id="page-20-1"></span>**8.1.2.1 Generated Types**

[titys](#page-6-0) and [Health Channels](#page-5-6).

Adaptive Platform

<enumeratorLiteral> = <initializer><suffix>,

**<enumeratorLiteral>** is [PhmCheckpoint](#page-47-2).[shortName](#page-50-1)

**<initializer>** is the [PhmCheckpoint](#page-47-2).[checkpointId](#page-47-3)

c*[\(RS\\_PHM\\_00003,](#page-11-3) [RS\\_PHM\\_00101,](#page-11-4) [RS\\_HM\\_09254\)](#page-10-3)*

enum class Checkpoints : EnumUnderlyingType

InitializingFinished = 2U

c*[\(RS\\_PHM\\_00003,](#page-11-3) [RS\\_HM\\_09240,](#page-10-4) [RS\\_HM\\_09241\)](#page-10-5)*

template <PrototypeType PrototypeId>

**[SWS\_PHM\_01116] Definition of an identifier for a [Supervised Entitys](#page-6-0)** d For

**<supervisedEntityId>** is [PhmSupervisedEntityInterface](#page-48-1).[super-](#page-48-2)

each [Supervised Entity](#page-6-0) there shall exist a corresponding declaration as:

using SE = Identifier<<supervisedEntityId><suffix>,

PrototypeId, Checkpoints>;

**[PrototypeType](#page-24-4)** defines the standardized underlying type for a prototype

For example, this can generate (with 100U being the Supervised Entity ID):

<span id="page-21-1"></span>using SE = Identifier<100U, PrototypeId, Checkpoints>;

using Prototype<prototypeId> = SE<<prototypeId><suffix>>;

**Identifer** is a class template provided by [Platform Health Management](#page-6-3).

**[SWS\_PHM\_01133] Definition of an identifier for a Supervised Entity Prototype** d For each [RPortPrototype](#page-50-2) of Supervised Entity Prototype that is typed by [Phm-](#page-48-1)[SupervisedEntityInterface](#page-48-1) there shall exist a list of corresponding declarations

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

Initializing = 0U, StartupTest = 1U,

template <PrototypeType PrototypeId>

where:

{

<span id="page-21-0"></span>};

where:

as:

where:

22 of 51

**<suffix>** shall be "U".

For example, this can generate:

[visedEntityId](#page-48-2)

**<suffix>** shall be "U"

Adaptive Platform

**<prototypeId>** is [RPortPrototype](#page-50-2).[shortName](#page-50-1).

c*[\(RS\\_PHM\\_00003,](#page-11-3) [RS\\_HM\\_09240,](#page-10-4) [RS\\_HM\\_09241\)](#page-10-5)*

1. An enumeration with the [Health Statuses](#page-5-9)

enum class HealthStatuses : EnumUnderlyingType {

c*[\(RS\\_PHM\\_00003,](#page-11-3) [RS\\_PHM\\_00102,](#page-11-5) [RS\\_HM\\_09257\)](#page-10-6)*

<enumeratorLiteral> = <initializer><suffix>,

2. A type identifying this [Health Channel](#page-5-6)

<enumerator-list>

**8.1.2.1.2 Enumeration for [PhmHealthChannelInterface](#page-47-1)**

Items are generated for each [Health Channel](#page-5-6), within the namespace:

3. A type identifying each possible [Health Channel](#page-5-6) prototype.

For example, this can generate, for a [Supervised Entity](#page-6-0) that has 2 prototypes:

The generation for [Health Channels](#page-5-6) is similar to the one of [Supervised Enti-](#page-6-0)

<span id="page-22-0"></span>**[SWS\_PHM\_01118] Enumeration for [Health Channel](#page-5-6)** d For each [PhmHealthChannelInterface](#page-47-1), there shall exist the corresponding type dec-

**<enumerator-list>** are the enumerators as defined by [\[SWS\\_PHM\\_01119\]](#page-22-1)

<span id="page-22-1"></span>**[SWS\_PHM\_01119] Definition of enumerators of [Health Channels](#page-5-6)** d For each [PhmHealthChannelStatus](#page-48-3) contained in the [PhmHealthChannelInterface](#page-47-1), there shall exist the corresponding enumeration nested in the declaration defined by

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

**[EnumUnderlyingType](#page-24-3)** defines the standardized underlying type for the Id.

**<enumeratorLiteral>** is [PhmHealthChannelStatus](#page-48-3).[shortName](#page-50-1)

**<initializer>** is the [PhmHealthChannelStatus](#page-48-3).[statusId](#page-48-4)

**<suffix>** shall be "U".

[tys](#page-6-0).

laration as:

};

where:

where:

23 of 51

[\[SWS\\_PHM\\_00424\]](#page-20-2) as:

**<suffix>** shall be "U".

using Prototype0 = SE<0U>; using Prototype1 = SE<1U>; Adaptive Platform

c*[\(RS\\_PHM\\_00003,](#page-11-3) [RS\\_PHM\\_00102,](#page-11-5) [RS\\_HM\\_09257\)](#page-10-6)*

enum class HealthStatuses : EnumUnderlyingType

[HealthChannel](#page-46-1) there shall exist a corresponding declaration as:

template <PrototypeType PrototypeId>

c*[\(RS\\_PHM\\_00003,](#page-11-3) [RS\\_HM\\_09240,](#page-10-4) [RS\\_HM\\_09241\)](#page-10-5)*

[terface](#page-47-1).numberOfPrototypes - 1.

c*[\(RS\\_PHM\\_00003,](#page-11-3) [RS\\_HM\\_09240,](#page-10-4) [RS\\_HM\\_09241\)](#page-10-5)*

template <PrototypeType PrototypeId>

**[SWS\_PHM\_01120] Definition of an identifier for a [Health Channel](#page-5-6)** d For each

**<HealthChannelId>** is [PhmHealthChannelInterface](#page-47-1).[healthChannelId](#page-47-4)

**Identifer** is a class template provided by [Platform Health Management](#page-6-3).

**[SWS\_PHM\_01121] Definition of an identifier for a Health Channel Prototype** d For each Health Channel Prototype there shall exist a list of corresponding declarations as:

**<prototypeId>** is list of numbers in the range from 0 to [PhmHealthChannelIn-](#page-47-1)

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

For example, this can generate, for a [Health Channel](#page-5-6) that has 4 prototypes:

**[PrototypeType](#page-24-4)** defines the standardized underlying type for a prototype

<span id="page-23-1"></span>using HC = Identifier<102U, PrototypeId, HealthStatuses>;

using Prototype<prototypeId> = SE<<prototypeId><suffix>>;

using HC = Identifier<<HealthChannelId><suffix>, PrototypeId, HealthStatuses>;

For example, this can generate:

Low = 0U, High = 1U, Ok = 2U, VeryLow = 3, VeryHigh = 4

{

<span id="page-23-0"></span>};

where:

where:

24 of 51

**<suffix>** shall be "U"

For example, this can generate:

**<suffix>** shall be "U".

using Prototype0 = HC<0>; using Prototype1 = HC<1>; using Prototype2 = HC<2>; using Prototype3 = HC<3>; Adaptive Platform

<span id="page-24-0"></span>**8.1.2.2 Non-generated types**

**8.1.2.2.1 Data types**

<span id="page-24-3"></span>EnumUnderlyingType:

[Health Status](#page-5-9) takes 4 bytes.

**8.1.2.2.2 [Identifier](#page-24-5)**

struct Identifier

[HealthChannel](#page-26-2).

type.

{

};

25 of 51

This section defines the types that are non-generated.

using InterfaceType = std::uint16\_t; using PrototypeType = std::uint8\_t; using InstanceType = std::int32\_t; using EnumUnderlyingType = std::uint8\_t;

<span id="page-24-1"></span>**[SWS\_PHM\_00321] Underlying data types** d [Platform Health Management](#page-6-3) shall provide the following data types - InterfaceType, PrototypeType, InstanceType,

This means that a globally unique serialized representation of a [Checkpoint](#page-5-2) or of a

<span id="page-24-5"></span><span id="page-24-2"></span>**[SWS\_PHM\_01131] Identifier Class Template** d [Platform Health Management](#page-6-3) shall provide a [Identifier](#page-24-5) class, which represents uniquely a prototype of a Supervised Entity Prototype/Health Channel Prototype and it identifies its enumeration

template <InterfaceType Id, PrototypeType PrototypeId, typename Enum>

/// definition of the supervised entity Id / health channel Id

constexpr static PrototypeType prototypeId = PrototypeId;

[Identifier](#page-24-5) is used by the generated classes [SupervisedEntity](#page-25-5) and

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

/// definition of all checkpoints/health statuses of this SE

c*[\(RS\\_PHM\\_00101,](#page-11-4) [RS\\_PHM\\_00102,](#page-11-5) [RS\\_HM\\_09254,](#page-10-3) [RS\\_HM\\_09257\)](#page-10-6)*

constexpr static InterfaceType id = Id;

c*[\(RS\\_PHM\\_00101,](#page-11-4) [RS\\_PHM\\_00102,](#page-11-5) [RS\\_HM\\_09254,](#page-10-3) [RS\\_HM\\_09257\)](#page-10-6)*

/// definition of the prototype Id,

using EnumType = Enum;

<span id="page-24-4"></span>Adaptive Platform

<span id="page-25-0"></span>**[SWS\_PHM\_01136] Definition of enumeration for [Local Supervision Sta](#page-6-1)[tuss](#page-6-1)** d [Platform Health Management](#page-6-3) shall provide a [LocalSupervisionSta-](#page-25-3)

<span id="page-25-1"></span>**[SWS\_PHM\_01137] Definition of enumeration for [Global Supervision Sta](#page-5-3)[tuss](#page-5-3)** d [Platform Health Management](#page-6-3) shall provide a [GlobalSupervision-](#page-25-4)

<span id="page-25-2"></span>**[SWS\_PHM\_01132] [SupervisedEntity](#page-25-5) Class Template** d [Platform Health](#page-6-3) [Management](#page-6-3) shall provide a [SupervisedEntity](#page-25-5) class template which shall inherit

class SupervisedEntity<Identifier<InterfaceId, PrototypeId, Enum>>

explicit SupervisedEntity(PHM& phm) : PHM{phm} {}

— AUTOSAR CONFIDENTIAL —

template <InterfaceType InterfaceId, PrototypeType PrototypeId, typename Enum>

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

from [PHM](#page-5-8) and which shall provide a method to report [Checkpoints](#page-5-2).

<span id="page-25-3"></span>**8.1.2.2.3 LocalSupervisionStatus**

enum class LocalSupervisionStatus : uint8\_t

enum class GlobalSupervisionStatus : uint8\_t

[tus](#page-25-3) enum class:

DEINIT,

OK, FAILED, EXPIRED

c*[\(RS\\_HM\\_09237\)](#page-10-2)*

[Status](#page-25-4) enum class:

DEINIT,

<span id="page-25-5"></span>**8.1.2.2.5 SupervisedEntity**

: private PHM

public:

OK, FAILED, EXPIRED, STOPPED

c*[\(RS\\_HM\\_09237\)](#page-10-2)*

DEACTIVATED,

DEACTIVATED,

<span id="page-25-4"></span>**8.1.2.2.4 GlobalSupervisionStatus**

{

};

{

};

{

26 of 51

Adaptive Platform

void ReportCheckpoint(Enum t);

c*[\(RS\\_PHM\\_00003,](#page-11-3) [RS\\_PHM\\_00101,](#page-11-4) [RS\\_HM\\_09254\)](#page-10-3)*

and which shall provide a method to report the [Health Status](#page-5-9).

void ReportHealthStatus(Enum t);

c*[\(RS\\_PHM\\_00003,](#page-11-3) [RS\\_PHM\\_00102,](#page-11-5) [RS\\_HM\\_09257\)](#page-10-6)*

[SupervisedEntity](#page-25-5) and [HealthChannel](#page-26-2)).

<sup>10</sup> // implementation-specific, shallow-copy

<sup>5</sup> // implementation-specific

};

{

};

**8.1.2.2.7 PHM**

<sup>1</sup> class PHM

<sup>3</sup> public: <sup>4</sup> PHM() {

<sup>8</sup> PHM(PHM& phm) {

<sup>2</sup> {

7

9

<sup>6</sup> }

27 of 51

<span id="page-26-2"></span>**8.1.2.2.6 HealthChannel**

: private PHM

public:

LocalSupervisionStatus GetLocalSupervisionStatus();

GlobalSupervisionStatus GetGlobalSupervisionStatus();

<span id="page-26-1"></span>**[SWS\_PHM\_01122] [HealthChannel](#page-26-2) Class Template** d [Platform Health Man](#page-6-3)[agement](#page-6-3) shall provide a [HealthChannel](#page-26-2) class template which shall inherit from [PHM](#page-5-8)

class HealthChannel<Identifier<InterfaceId, PrototypeId, Enum>>

explicit HealthChannel(PHM& phm) : PHM{phm} {}

<span id="page-26-0"></span>**[SWS\_PHM\_01010] PHM Class** d The Platform Health Management shall provide a C++ class named PHM, which shall be responsible for the establishment of the communication with the PHM Daemon and the establishment of the supervision executed locally and which shall contain a copy-constructor and two protected methods (used by

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

template <InterfaceType InterfaceId, PrototypeType PrototypeId, typename Enum>

Adaptive Platform

<sup>14</sup> // remaining special member functions and destructor according to C++14

<sup>15</sup> // It is implementation specific if they are delete, default or have

<sup>19</sup> void ReportCheckpoint(InterfaceType supervisedEntityId, PrototypeType

<sup>21</sup> void ReportHealthStatus(InterfaceType healthChannelId, PrototypeType

c*[\(RS\\_PHM\\_00101,](#page-11-4) [RS\\_PHM\\_00102,](#page-11-5) [RS\\_HM\\_09254,](#page-10-3) [RS\\_HM\\_09257\)](#page-10-6)*

<span id="page-27-0"></span>**8.1.2.3 Daisy Chaining Related Types (Non-generated)**

Daisy chaining is not supported in this AUTOSAR release.

<span id="page-27-1"></span>**8.1.2.4 Error and Exception Types**

<span id="page-27-2"></span>**8.1.2.5 E2E Related Data Types**

Checked Exceptions.

ized.

28 of 51

prototypeId, InstanceType instanceId, EnumUnderlyingType checkpointId);

prototypeId, InstanceType instanceId, EnumUnderlyingType healthStatusId)

The ara::phm API does not explicitly make use of C++ exceptions. The AUTOSAR implementer is free to provide an exception-free implementation or an implementation that uses Unchecked Exceptions. The implementer is however not allowed to define

ara::phm API does hereby strictly follow [\[9,](#page-7-11) AUTOSAR CPP14 guidelines] regarding exception usage. I.e. there is a clean separation of exception types into Unchecked

The former ones (i.e., Unchecked Exceptions) can basically occur in *any* ara::phm API call, are not formally modeled in the Manifest, and are fully implementation specific.

The latter ones (i.e., Checked Exceptions) are not used by Health Management API.

The usage of E2E communication protection for Health Management is not standard-

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

Exceptions and Checked Exceptions, which ara::phm API builds upon.

<sup>16</sup> // Probably the move constructor does not make sense.

11

13

17

20

<sup>22</sup> }; 23

<sup>12</sup> }

<sup>18</sup> protected:

;

coding guidelines.

custom implementation.

Adaptive Platform

[SupervisedEntity](#page-25-5) API can be used to report checkpoints or to query the status of a [SupervisedEntity](#page-25-5). It is possible to query a [SupervisedEntity](#page-25-5) for which [Checkpoints](#page-5-2) are reported, or not. So one can imagine a centralized error handler that queries all [SupervisedEntitys](#page-25-5) by creating the [SupervisedEntity](#page-25-5) objects

The Platform Health Management shall provide constructor for class [SupervisedEn-](#page-25-5)

**[SWS\_PHM\_01123]** d The function ara::phm::SupervisedEntity::SupervisedEntity is

*Syntax:* explicit inline ara::phm::SupervisedEntity< InterfaceId, PrototypeId, Enum >::SupervisedEntity (PHM const &phm);

**Table 8.1: function ara::phm::SupervisedEntity::SupervisedEntity**

The Platform Health Management shall provide a method ReportCheckpoint, provided

**[SWS\_PHM\_01127]** d The function ara::phm::SupervisedEntity::ReportCheckpoint is

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

defined in Table [8.1.](#page-28-4) c*[\(RS\\_PHM\\_00101,](#page-11-4) [RS\\_HM\\_09254,](#page-10-3) [RS\\_HM\\_09240\)](#page-10-4)*

<span id="page-28-4"></span>*Symbol:* ara::phm::SupervisedEntity::SupervisedEntity(PHM const &phm)

*Parameters (in):* phm reference to PHM class.

<span id="page-28-3"></span>Where Enum is defined by the class template [SupervisedEntity](#page-25-5)

defined in Table [8.2.](#page-29-2) c*[\(RS\\_PHM\\_00101,](#page-11-4) [RS\\_HM\\_09254\)](#page-10-3)*

<span id="page-28-0"></span>**8.1.3 API Reference**

<span id="page-28-1"></span>**8.1.3.1 [SupervisedEntity](#page-25-5) API**

and calling their getter methods.

[tity](#page-25-5) accepting the reference to [PHM](#page-5-8).

*Kind:* function

*Thread Safety:* tbd

**8.1.3.1.2 ReportCheckpoint**

void ReportCheckpoint(Enum t);

by [SupervisedEntity](#page-25-5).

29 of 51

**8.1.3.1.1 Creation of a [SupervisedEntity](#page-25-5)**

<span id="page-28-2"></span>SupervisedEntity(PHM& phm): PHM{phm}

*Scope:* class ara::phm::SupervisedEntity

*Header file:* #include "ara/phm/supervised\_entity.h" *Description:* Creation of a SupervisedEntity.

Adaptive Platform

<span id="page-29-2"></span>*Symbol:* ara::phm::SupervisedEntity::ReportCheckpoint(Enum t)

*Syntax:* void ara::phm::SupervisedEntity< InterfaceId, PrototypeId, Enum

**Table 8.2: function ara::phm::SupervisedEntity::ReportCheckpoint**

The Platform Health Management shall provide a method GetLocalSupervisionStatus,

Which shall return the current [Local Supervision Status](#page-6-1) of this [Super-](#page-25-5)

**[SWS\_PHM\_01134]** d The function ara::phm::SupervisedEntity::GetLocalSupervision

PrototypeId, Enum >::GetLocalSupervisionStatus ();

**Table 8.3: function ara::phm::SupervisedEntity::GetLocalSupervisionStatus**

The Platform Health Management shall provide a method GetGlobalSupervisionSta-

Which shall return the current [Global Supervision Status](#page-5-3) of this [Super-](#page-25-5)

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*Syntax:* LocalSupervisionStatus ara::phm::SupervisedEntity< InterfaceId,

>::ReportCheckpoint (Enum t); *Parameters (in):* t checkpoint identifier.

LocalSupervisionStatus GetLocalSupervisionStatus();

Status is defined in Table [8.3.](#page-29-3) c*[\(RS\\_PHM\\_00101,](#page-11-4) [RS\\_HM\\_09237\)](#page-10-2)*

*Return value:* LocalSupervisionStatus the local supervision status.

*Description:* returns the local supervision status that the supervised entity belongs to

<span id="page-29-3"></span>*Symbol:* ara::phm::SupervisedEntity::GetLocalSupervisionStatus()

the local supervision status.

GlobalSupervisionStatus GetGlobalSupervisionStatus();

*Scope:* class ara::phm::SupervisedEntity

*Header file:* #include "ara/phm/supervised\_entity.h" *Description:* Reports an occurrence of a Checkpoint.

**8.1.3.1.3 GetLocalSupervisionStatus**

provided by [SupervisedEntity](#page-25-5).

*Kind:* function

*Thread Safety:* tbd

<span id="page-29-1"></span>[visedEntity](#page-25-5).

30 of 51

*Scope:* class ara::phm::SupervisedEntity

*Header file:* #include "ara/phm/supervised\_entity.h"

**8.1.3.1.4 GetGlobalSupervisionStatus**

tus, provided by [SupervisedEntity](#page-25-5).

<span id="page-29-0"></span>[visedEntity](#page-25-5).

*Kind:* function

*Return value:* None *Thread Safety:* tbd

Adaptive Platform

**[SWS\_PHM\_01135]** d The function ara::phm::SupervisedEntity::GetGlobalSupervision

PrototypeId, Enum >::GetGlobalSupervisionStatus ();

**Table 8.4: function ara::phm::SupervisedEntity::GetGlobalSupervisionStatus**

The Platform Health Management shall provide constructor for class [HealthChannel](#page-26-2)

**[SWS\_PHM\_00457]** d The function ara::phm::HealthChannel::HealthChannel is de-

*Syntax:* explicit inline ara::phm::HealthChannel< InterfaceId, PrototypeId, Enum >::HealthChannel (PHM const &phm);

**Table 8.5: function ara::phm::HealthChannel::HealthChannel**

The Platform Health Management shall provide a method ReportHealthStatus, pro-

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

fined in Table [8.5.](#page-30-4) c*[\(RS\\_PHM\\_00102,](#page-11-5) [RS\\_HM\\_09257,](#page-10-6) [RS\\_HM\\_09240\)](#page-10-4)*

<span id="page-30-4"></span>*Symbol:* ara::phm::HealthChannel::HealthChannel(PHM const &phm)

*Parameters (in):* phm reference to PHM class.

<span id="page-30-2"></span>Where Enum is defined by the class template [HealthChannel](#page-26-2)

*Syntax:* GlobalSupervisionStatus ara::phm::SupervisedEntity< InterfaceId,

Status is defined in Table [8.4.](#page-30-3) c*[\(RS\\_PHM\\_00101,](#page-11-4) [RS\\_HM\\_09237\)](#page-10-2)*

*Return value:* GlobalSupervisionStatus the global supervision status.

*Description:* returns the global supervision status that the supervised entity belongs to

<span id="page-30-3"></span>*Symbol:* ara::phm::SupervisedEntity::GetGlobalSupervisionStatus()

the global supervision status.

*Kind:* function

*Thread Safety:* tbd

<span id="page-30-0"></span>**8.1.3.2 [HealthChannel](#page-26-2) API**

accepting the reference to [PHM](#page-5-8).

*Kind:* function

*Thread Safety:* tbd

**8.1.3.2.2 ReportHealthStatus**

void ReportHealthStatus(Enum t);

vided by [HealthChannel](#page-26-2).

31 of 51

**8.1.3.2.1 Creation of a [HealthChannel](#page-26-2)**

<span id="page-30-1"></span>HealthChannel(PHM& phm): PHM{phm}

*Scope:* class ara::phm::HealthChannel

*Header file:* #include "ara/phm/health\_channel.h" *Description:* Creation of a HealthChannel.

*Scope:* class ara::phm::SupervisedEntity

*Header file:* #include "ara/phm/supervised\_entity.h"

Adaptive Platform

**[SWS\_PHM\_01128]** d The function ara::phm::HealthChannel::ReportHealthStatus is

*Syntax:* void ara::phm::HealthChannel< InterfaceId, PrototypeId, Enum >::Report

**Table 8.6: function ara::phm::HealthChannel::ReportHealthStatus**

The Platform Health Management shall provide a default constructor for class [PHM](#page-5-8).

**[SWS\_PHM\_00458]** d The function ara::phm::PHM::PHM is defined in Table [8.7.](#page-31-4) c

**Table 8.7: function ara::phm::PHM::PHM**

**8.1.3.3.2 Copy constructor for the use by [SupervisedEntity](#page-25-5) and by**

The Platform Health Management shall provide a copy default constructor for class

**[SWS\_PHM\_01124]** d The function ara::phm::PHM::PHM is defined in Table [8.8.](#page-32-1) c

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

*[\(RS\\_PHM\\_00101,](#page-11-4) [RS\\_PHM\\_00102,](#page-11-5) [RS\\_HM\\_09254,](#page-10-3) [RS\\_HM\\_09257\)](#page-10-6)*

*[\(RS\\_PHM\\_00101,](#page-11-4) [RS\\_PHM\\_00102,](#page-11-5) [RS\\_HM\\_09254,](#page-10-3) [RS\\_HM\\_09257\)](#page-10-6)*

<span id="page-31-3"></span>defined in Table [8.6.](#page-31-3) c*[\(RS\\_PHM\\_00102,](#page-11-5) [RS\\_HM\\_09257\)](#page-10-6) Symbol:* ara::phm::HealthChannel::ReportHealthStatus(Enum t)

HealthStatus (Enum t); *Parameters (in):* t the Helath Status.

*Kind:* function

*Return value:* None *Thread Safety:* tbd

<span id="page-31-0"></span>**8.1.3.3 [PHM](#page-5-8) API**

<span id="page-31-1"></span>PHM()

[PHM](#page-5-8).

32 of 51

<span id="page-31-2"></span>PHM(PHM& phm)

*Scope:* class ara::phm::HealthChannel

*Header file:* #include "ara/phm/health\_channel.h"

**8.1.3.3.1 Creation of PHM service interface**

*Description:* Reports a Health Status.

<span id="page-31-4"></span>*Symbol:* ara::phm::PHM::PHM()

*Scope:* class ara::phm::PHM

*Header file:* #include "ara/phm/phm.h" *Description:* Creation of a PHM object.

**[HealthChannel](#page-26-2)**

*Kind:* function

*Syntax:* PHM (); *Thread Safety:* tbd

Adaptive Platform

<span id="page-32-1"></span>*Symbol:* ara::phm::PHM::PHM(PHM const &other)

provided by [PHM](#page-5-8), used by [SupervisedEntity](#page-25-5).

ble [8.9.](#page-32-2) c*[\(RS\\_PHM\\_00101,](#page-11-4) [RS\\_HM\\_09254\)](#page-10-3)*

noexcept;

*Parameters (in):* other Reference to the PHM object to be copied.

**Table 8.8: function ara::phm::PHM::PHM**

The Platform Health Management shall provide a protected method ReportCheckpoint,

PrototypeType prototypeId, InstanceType instanceId,

<span id="page-32-0"></span>**[SWS\_PHM\_01125]** d The function ara::phm::PHM::ReportCheckpoint is defined in Ta-

<span id="page-32-2"></span>*Symbol:* ara::phm::PHM::ReportCheckpoint(InterfaceType supervisedEntityId, PrototypeType prototype Id, InstanceType instanceId, EnumUnderlyingType checkpointId)

*Syntax:* void ReportCheckpoint (InterfaceType supervisedEntityId, PrototypeType

checkpointId ID of the Checkpoint.

*Description:* Report a checkpoint occurrence to PHM. This method is provided for usage in SupervisedEntity. **Table 8.9: function ara::phm::PHM::ReportCheckpoint**

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

supervisedEntityId ID of the Supervised Entity.

prototypeId ID of the Supervised Entity Prototype. instanceId ID of the Supervised Entity Instance.

EnumUnderlyingType checkpointId);

prototypeId, InstanceType instanceId, EnumUnderlyingType checkpointId)

*Description:* Copy constructor for the use by SupervisedEntity and by HealthChannel.

void ReportCheckpoint(InterfaceType supervisedEntityId,

*Kind:* function

*Thread Safety:* tbd

**8.1.3.3.3 ReportCheckpoint**

*Kind:* function

*Visibility:* protected

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* tbd

*Parameters (in):*

33 of 51

*Scope:* class ara::phm::PHM

*Header file:* #include "ara/phm/phm.h"

*Scope:* class ara::phm::PHM

*Syntax:* PHM (PHM const &other);

*Header file:* #include "ara/phm/phm.h"

Adaptive Platform

void ReportHealthStatus(InterfaceType healthChannelId, PrototypeType prototypeId, InstanceType instanceId,

The Platform Health Management shall provide a protected method ReportHealthSta-

<span id="page-33-1"></span>**[SWS\_PHM\_01126]** d The function ara::phm::PHM::ReportHealthStatus is defined in

<span id="page-33-2"></span>*Symbol:* ara::phm::PHM::ReportHealthStatus(InterfaceType healthChannelId, PrototypeType prototype Id, InstanceType instanceId, EnumUnderlyingType healthStatusId)

*Syntax:* void ReportHealthStatus (InterfaceType healthChannelId, PrototypeType

*Description:* Report a Health Status to PHM. This method is provided for usage in HealthChannel.

**Table 8.10: function ara::phm::PHM::ReportHealthStatus**

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

healthChannelId ID of the Health Channel. prototypeId ID of the Health Channel. instanceId ID of the Health Channel.

healthStatusId ID of the Health Status to be reported.

EnumUnderlyingType healthStatusId);

prototypeId, InstanceType instanceId, EnumUnderlyingType healthStatus

**8.1.3.3.4 ReportHealthStatus**

*Kind:* function

*Visibility:* protected

*Return value:* None *Thread Safety:* tbd

*Parameters (in):*

34 of 51

*Scope:* class ara::phm::PHM

tus, provided by [PHM](#page-5-8), used by [HealthChannel](#page-26-2).

Table [8.10.](#page-33-2) c*[\(RS\\_PHM\\_00102,](#page-11-5) [RS\\_HM\\_09257\)](#page-10-6)*

Id);

*Header file:* #include "ara/phm/phm.h"

<span id="page-33-0"></span>**8.1.3.4 Forward supervision state (daisy-chain)**

This feature is not supported by this AUTOSAR release.

Adaptive Platform

<span id="page-34-0"></span>**A Not applicable requirements**

might depend e.g. on the used Operating System.

action between Functional Clusters.

<span id="page-34-2"></span>**B.1 Interface Tables**

**Parameters (inout)** None **Parameters (out)** None **Return value** None

35 of 51

<span id="page-34-3"></span>**B.1.1 Process State Transition Event**

*Intended users* Execution Management

Process State

*Name proposal* \*ProcessChanged\* **Functionality** Notify a change of a

<span id="page-34-4"></span>**[SWS\_PHM\_NA]** d These requirements are not applicable as they are not within the

<span id="page-34-1"></span>**B Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document to describe Inter-Functional Cluster (IFC) interfaces. In addition, the standardized public interfaces which are accessible by user space applications can also be used for inter-

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

Name Description Requirements

cess that changed state.

deactivated

State New state of the specified process.

**Table B.1: Process State Transition Event**

— AUTOSAR CONFIDENTIAL —

The process state change notification can be used by the Platform Health Manager to detemine which Supervision Entity is activated or

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

provider. Additional interfaces, parameters and return values can be added.

**Parameters (in)** Process identifier Unique named identifier of the Pro-

scope of this release. c*[\(RS\\_PHM\\_00105,](#page-11-6) [RS\\_PHM\\_00106,](#page-12-2) [RS\\_PHM\\_00107\)](#page-12-3)*

Adaptive Platform

<span id="page-35-0"></span>**C Example implementation of ara::phm**

The following listing shows an example adaptive application. It has:

3. WheelPressure [Health Channel](#page-5-6) that is in four instances

<sup>5</sup> // generated files with the Supervised Entities and Health Channels.

<sup>10</sup> // this file is just for the purpose of the demonstration, they are not

<sup>25</sup> << "for each supervised entity prototype, e.g. engine::

<sup>28</sup> std::cout << "Id of engine0 Supervised Entity Prototype: " <<

static\_cast<int>(engine::Prototype0::prototypeId)

<sup>26</sup> << "a type with 3 attributes, available for the application:

<sup>27</sup> std::cout << "Id of engine Supervised Entity: " << engine::Prototype0::

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

1. Engine [Supervised Entity](#page-6-0) that is a single instance

2. Wheel [Supervised Entity](#page-6-0) that is in four instances

instance, enum), this is cleanly encapsulated by the API.

<sup>6</sup> #include "ara/phm/health\_channels/TyrePressure.hpp" <sup>7</sup> #include "ara/phm/supervised\_entities/Engine.hpp" <sup>8</sup> #include "ara/phm/supervised\_entities/Wheel.hpp"

<sup>1</sup> #include "ara/phm/HealthChannel.hpp"

needed in production code

<sup>13</sup> // namespace with non-generated phm code

<sup>24</sup> << "PHM Demo" << std::endl

<sup>17</sup> using namespace ara::phm::supervised\_entities; <sup>18</sup> using namespace ara::phm::health\_channels;

<sup>16</sup> // namespaces with the generated code

<sup>11</sup> #include <typeinfo>

<sup>14</sup> using namespace ara::phm;

<sup>23</sup> std::cout << std::endl

" << std::endl;

<sup>29</sup> << std::endl;

Prototype0, there is "

interfaceId << std::endl;

<sup>3</sup> #include "ara/phm/SupervisedEntity.hpp"

<sup>2</sup> #include "ara/phm/PHM.hpp"

4

9

12

15

19

<sup>21</sup> { 22

<sup>20</sup> int main()

36 of 51

demonstrator.

<span id="page-35-1"></span>**C.1 Application**

This chapter provides an example implementation of ara::phm API. This chapter is informative. It can be used as a user manual, as an implementation hint or as an initial

There are no explicit integer identifiers in the application code (for supervised entity,

Adaptive Platform

std::cout << "Enum type for engine: " << typeid(engine::Prototype0::

 // example 1: single prototype of SE (engine0) with 3 checkpoints std::cout << std::endl << "example 1: single prototype of SE (engine)

engine0.ReportCheckpoint(engine::Checkpoints::InitializingFinished);

 // example 2: four prototypes of the same SE, each with 2 checkpoints std::cout << std::endl << "example 2: four prototypes of the same SE (

 engine0.ReportCheckpoint(engine::Checkpoints::Initializing); engine0.ReportCheckpoint(engine::Checkpoints::StartupTest);

std::cout << std::endl << "Creating phm" << std::endl;

SupervisedEntity<engine::Prototype0> engine0{phm};

wheel), each with 4 checkpoints" << std::endl; SupervisedEntity<wheel::Prototype0> wheel0{phm}; SupervisedEntity<wheel::Prototype1> wheel1{phm}; SupervisedEntity<wheel::Prototype2> wheel2{phm}; SupervisedEntity<wheel::Prototype3> wheel3{phm};

 wheel0.ReportCheckpoint(wheel::Checkpoints::Started); wheel0.ReportCheckpoint(wheel::Checkpoints::Finished);

 wheel1.ReportCheckpoint(wheel::Checkpoints::Started); wheel1.ReportCheckpoint(wheel::Checkpoints::Finished);

 wheel2.ReportCheckpoint(wheel::Checkpoints::Started); wheel2.ReportCheckpoint(wheel::Checkpoints::Finished);

 wheel3.ReportCheckpoint(wheel::Checkpoints::Started); wheel3.ReportCheckpoint(wheel::Checkpoints::Finished);

wheel pressure health status)" << std::endl; HealthChannel<tyre\_pressure::Prototype0> tyre0{phm}; HealthChannel<tyre\_pressure::Prototype1> tyre1{phm}; HealthChannel<tyre\_pressure::Prototype2> tyre2{phm}; HealthChannel<tyre\_pressure::Prototype3> tyre3{phm};

 // example 3: four prototypes of the type wheel pressure health status std::cout << std::endl << "example 3: four prototypes of the type (

std::cout << "- prototype 0 - with 2 health statuses reported" << std::

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

 tyre0.ReportHealthStatus(tyre\_pressure::HealthStatuses::Low); tyre0.ReportHealthStatus(tyre\_pressure::HealthStatuses::Ok);

EnumType).name() << std::endl;

with 3 checkpoints" << std::endl;

std::cout << "- prototype 0" << std::endl;

std::cout << "- prototype 0" << std::endl;

std::cout << "- prototype 1" << std::endl;

std::cout << "- prototype 2" << std::endl;

std::cout << "- prototype 3" << std::endl;

std::cout << "- prototype 1" << std::endl;

 

 

endl;

37 of 51

PHM phm{};

Adaptive Platform

tyre1.ReportHealthStatus(tyre\_pressure::HealthStatuses::Ok);

tyre2.ReportHealthStatus(tyre\_pressure::HealthStatuses::High);

// example 4: access to local and global supervision status:

LocalSupervisionStatus localSupervisionStatus = engine0.

GlobalSupervisionStatus globalSupervisionStatus = engine0.

tyre3.ReportHealthStatus(tyre\_pressure::HealthStatuses::VeryLow);

std::cout << std::endl << "example 4: SE access to local and global

 // underlying type uint8\_t casted to uit32\_t to be able to print it std::cout << " Local supervision status: " << static\_cast<uint32\_t>(

 // underlying type uint8\_t casted to uit32\_t to be able to print it std::cout << " Global supervision status: " << static\_cast<uint32\_t>(

for each supervised entity prototype, e.g. engine::Prototype0, there is a

Enum type for engine: N3ara3phm19supervised\_entities6engine11CheckpointsE

Received checkpoint. Supervised entity:100 Prototype:0 Instance:86521

Received checkpoint. Supervised entity:100 Prototype:0 Instance:86521

Received checkpoint. Supervised entity:100 Prototype:0 Instance:86521

Received checkpoint. Supervised entity:101 Prototype:0 Instance:86521

example 2: four prototypes of the same SE (wheel), each with 4 checkpoints

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

std::cout << "- prototype 2" << std::endl;

std::cout << "- prototype 3" << std::endl;

supervision status" << std::endl;

localSupervisionStatus) << std::endl;

globalSupervisionStatus) << std::endl;

This example application generates the following text output:

type with 3 attributes, available for the application:

example 1: single prototype of SE (engine) with 3 checkpoints

GetLocalSupervisionStatus();

GetGlobalSupervisionStatus();

Id of engine Supervised Entity: 100

Id of engine0 Supervised Entity Prototype: 0

 

 

}

return 0;

PHM Demo

Creating phm

- prototype 0

Checkpoint:0

Checkpoint:1

Checkpoint:2

Checkpoint:0

- prototype 0

38 of 51

Adaptive Platform

<sup>19</sup> Received checkpoint. Supervised entity:101 Prototype:0 Instance:86521

<sup>21</sup> Received checkpoint. Supervised entity:101 Prototype:1 Instance:86521

<sup>22</sup> Received checkpoint. Supervised entity:101 Prototype:1 Instance:86521

<sup>24</sup> Received checkpoint. Supervised entity:101 Prototype:2 Instance:86521

<sup>25</sup> Received checkpoint. Supervised entity:101 Prototype:2 Instance:86521

<sup>27</sup> Received checkpoint. Supervised entity:101 Prototype:3 Instance:86521

<sup>28</sup> Received checkpoint. Supervised entity:101 Prototype:3 Instance:86521

<sup>30</sup> example 3: four prototypes of the type (wheel pressure health status)

<sup>32</sup> Received health status. Health channel:102 Prototype:0 Instance:86521

<sup>33</sup> Received health status. Health channel:102 Prototype:0 Instance:86521

<sup>35</sup> Received health status. Health channel:102 Prototype:1 Instance:86521

<sup>37</sup> Received health status. Health channel:102 Prototype:2 Instance:86521

<sup>39</sup> Received health status. Health channel:102 Prototype:3 Instance:86521

<sup>41</sup> example 4: SE access to local and global supervision status

The following information is generated out of the configuration files:

1. namespace of [Supervised Entity](#page-6-0) or [Health Channel](#page-5-6)

2. a separate type for each [Supervised Entity](#page-6-0) or [Health Channel](#page-5-6)

3. a separate enumeration for the list of possible [Checkpoints](#page-5-2) or [Health Sta-](#page-5-9)

4. a separate type for each instance of [Supervised Entity](#page-6-0) or [Health Chan-](#page-5-6)

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<sup>31</sup> - prototype 0 - with 2 health statuses reported

Checkpoint:1 <sup>20</sup> - prototype 1

Checkpoint:0

Checkpoint:1 <sup>23</sup> - prototype 2

Checkpoint:0

Checkpoint:1 <sup>26</sup> - prototype 3

Checkpoint:0

Checkpoint:1

Health status:0

Health status:2

Health status:2

Health status:1

Health status:3

[tuses](#page-5-9)

[nel](#page-5-6).

39 of 51

<sup>42</sup> Local supervision status: 1 <sup>43</sup> Global supervision status: 1

<span id="page-38-0"></span>**C.2 PHM Generated code**

<sup>34</sup> - prototype 1

<sup>36</sup> - prototype 2

<sup>38</sup> - prototype 3

29

40

Adaptive Platform

The following two files show the generated types for the example application for [Su-](#page-6-0)

[pervised Entitys](#page-6-0):

#include "ara/phm/PHM.hpp"

namespace supervised\_entities

 #ifndef \_ARA\_PHM\_SUPERVISED\_ENTITIES\_ENGINE\_HPP #define \_ARA\_PHM\_SUPERVISED\_ENTITIES\_ENGINE\_HPP

 // definition of all health statuses of this SE enum class Checkpoints : EnumUnderlyingType

using SE = Identifier<100U, PrototypeId, Checkpoints>;

#endif // \_ARA\_PHM\_SUPERVISED\_ENTITIES\_ENGINE\_HPP

 #ifndef \_ARA\_PHM\_SUPERVISED\_ENTITIES\_WHEEL\_HPP #define \_ARA\_PHM\_SUPERVISED\_ENTITIES\_WHEEL\_HPP

// definition of the supervised entity prototype - with prototype ID

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

Engine:

namespace ara

namespace phm

namespace engine

 Initializing = 0U, StartupTest = 1U,

InitializingFinished = 2U

 using Prototype0 = SE<0U>; } // namespace engine

#include "ara/phm/PHM.hpp"

namespace supervised\_entities

 } // namespace phm } // namespace ara

template <PrototypeType PrototypeId>

} // namespace supervised\_entities

{

 { 

 { 

 { 

{

 }; 

{

 { 

 { 

Wheel:

namespace ara

namespace phm

namespace wheel

40 of 51

Adaptive Platform

 { 

{

 }; 

{

 { 

 { 

 { 

{

 }; 

41 of 51

namespace ara

namespace phm

 Low = 0U, High = 1U, Ok = 2U, VeryLow = 3, VeryHigh = 4

 Started = 0U, Finished = 1U

 // definition of all checkpoints of this SE enum class Checkpoints : EnumUnderlyingType

using SE = Identifier<101U, PrototypeId, Checkpoints>;

#endif // \_ARA\_PHM\_SUPERVISED\_ENTITIES\_WHEEL\_HPP

A similar code is generated for [Health Channels](#page-5-6): #ifndef \_ARA\_PHM\_HEALTH\_CHANNELS\_TYREPRESSURE\_HPP #define \_ARA\_PHM\_HEALTH\_CHANNELS\_TYREPRESSURE\_HPP

 // definition of all possible health statuses enum class HealthStatuses : EnumUnderlyingType

template <PrototypeType PrototypeId>

// definition of the supervised entity - with the SE ID

using HC = Identifier<102U, PrototypeId, HealthStatuses>;

// definition of the supervised entity prototype - with prototype ID

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

template <PrototypeType PrototypeId>

} // namespace supervised\_entities

 using Prototype0 = SE<0>; using Prototype1 = SE<1>; using Prototype2 = SE<2>; using Prototype3 = SE<3>; } // namespace wheel

#include "ara/phm/PHM.hpp"

namespace health\_channels

namespace tyre\_pressure

 } // namespace phm } // namespace ara Adaptive Platform

 using Prototype0 = HC<0>; using Prototype1 = HC<1>; using Prototype2 = HC<2>; using Prototype3 = HC<3>; } // namespace tyre\_pressure } // namespace health\_channels

#endif // \_ARA\_PHM\_HEALTH\_CHANNELS\_TYREPRESSURE\_HPP

PHM operates fully based on the xml/json configuration.

Class PHM provides supervision checks executed locally and it provides a communication with remote PHM daemons. It sees [Checkpoints](#page-5-2)/[Health Statuses](#page-5-9) as a tuples of 3 integers (id, instance id, serialized enum value), taking together 4 bytes.

<span id="page-41-0"></span>**C.3 PHM Non-generated code**

 } // namespace phm } // namespace ara

PHM.hpp (simplified):

 #include <cstdint> #include <iostream> #include <type\_traits> #include <unistd.h>

// non-generated code

~PHM() = default;

 using InterfaceType = uint16\_t; using PrototypeType = uint8\_t; using InstanceType = int32\_t;

using EnumUnderlyingType = uint8\_t;

PHM() : instanceId{getpid()} {}

PHM(PHM& phm) : instanceId{phm.instanceId} {}

void ReportCheckpoint(InterfaceType supervisedEntityId,

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

 PrototypeType prototypeId, InstanceType instanceId,

namespace ara

namespace phm

class PHM

public:

protected:

42 of 51

 #ifndef \_ARA\_PHM\_PHM\_HPP #define \_ARA\_PHM\_PHM\_HPP

{

 { 

{

Adaptive Platform

EnumUnderlyingType checkpointId);

 void ReportHealthStatus(InterfaceType healthChannelId, PrototypeType prototypeId, InstanceType instanceId,

InstanceType GetInstanceId() { return instanceId; };

EnumUnderlyingType healthStatusId);

// An identifier for each Supervised Entity prototype or Health Channel

template <InterfaceType InterfaceId, PrototypeType PrototypeId, typename

 /// definition of the supervised entity Id / health channel Id constexpr static InterfaceType interfaceId = InterfaceId;

constexpr static PrototypeType prototypeId = PrototypeId;

PHM.cpp (simplified - the methods only print out the identifiers):

void PHM::ReportCheckpoint(InterfaceType supervisedEntityId,

EnumUnderlyingType checkpointId)

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

 PrototypeType prototypeId, InstanceType instanceId,

std::cout << " Received checkpoint. "

/// definition of all checkpoints/health statuses of this SE

 }; 

 { 

 }; 

 { };

{

 { 

 { 

43 of 51

private:

prototype

struct Identifier

Enum>

InstanceType instanceId;

using EnumType = Enum;

#endif // \_ARA\_PHM\_PHM\_HPP

#include "ara/phm/PHM.hpp"

template <typename T>

 } // namespace phm } // namespace ara

namespace ara

namespace phm

/// definition of the prototype Id,

struct DependentFalse : std::false\_type

Adaptive Platform

<< "Supervised entity:" << +supervisedEntityId << " Prototype

<< " Checkpoint:" << static\_cast<int>(checkpointId) << std::

<< "Health channel:" << +healthChannelId << " Prototype:" <<

<< " Health status:" << static\_cast<int>(healthStatusId) <<

The class PHM is used by classes SupervisedEntity and HealthChannel, which are template classes over the generated types. Moreover, they also inherit from PHM to have a access it its protected methods (it is a has-a relationship realized with private

The class LocalSupervisionStatus provides the strongly typed enum with the possible

The class GlobalSupervisionStatus provides the strongly typed enum with the possible

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<< " Instance:" << static\_cast<int>(instanceId)

 void PHM::ReportHealthStatus(InterfaceType healthChannelId, PrototypeType prototypeId, InstanceType instanceId,

EnumUnderlyingType healthStatusId)

<< " Instance:" << static\_cast<int>(instanceId)

:" << static\_cast<int>(prototypeId)

std::cout << " Received health status. "

static\_cast<int>(prototypeId)

values of [Local Supervision Status](#page-6-1).

 #ifndef \_ARA\_PHM\_LOCALSUPERVISIONSTATUS\_HPP #define \_ARA\_PHM\_LOCALSUPERVISIONSTATUS\_HPP

 /// Enumeration of local supervision status. enum class LocalSupervisionStatus : uint8\_t

#endif // \_ARA\_PHM\_LOCALSUPERVISIONSTATUS\_HPP

#ifndef \_ARA\_PHM\_GLOBALSUPERVISIONSTATUS\_HPP

values of [Global Supervision Status](#page-5-3).

GlobalSupervisionStatus.hpp:

LocalSupervisionStatus.hpp:

#include <cstdint>

endl;

std::endl;

inheritance).

 } // namespace phm } // namespace ara

 } 

 { 

}

{

 }; 

 DEINIT, DEACTIVATED,

 OK, FAILED, EXPIRED

44 of 51

Adaptive Platform

#define \_ARA\_PHM\_GLOBALSUPERVISIONSTATUS\_HPP

 /// Enumeration of global supervision STATUS. enum class GlobalSupervisionStatus : uint8\_t

#endif // \_ARA\_PHM\_GLOBALSUPERVISIONSTATUS\_HPP

 #include <ara/phm/GlobalSupervisionStatus.hpp> #include <ara/phm/LocalSupervisionStatus.hpp>

created using Identifier template");

void ReportCheckpoint(Enum t);

explicit SupervisedEntity(PHM& phm) : PHM{phm} {}

LocalSupervisionStatus GetLocalSupervisionStatus();

static\_assert(DependentFalse<T>::value, "SupervisedEntity must be

 template <InterfaceType Id, PrototypeType PrototypeId, typename Enum> class SupervisedEntity<Identifier<Id, PrototypeId, Enum>> : private PHM

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

 #ifndef \_ARA\_PHM\_SUPERVISEDENTITY\_HPP #define \_ARA\_PHM\_SUPERVISEDENTITY\_HPP

{

 }; 

{

 { 

{

 }; 

{

 

public:

45 of 51

 DEINIT, DEACTIVATED,

 OK, FAILED, EXPIRED, STOPPED

#include <cstdint>

SupervisedEntity.hpp:

 #include <cstdint> #include <iostream> #include <type\_traits>

#include "ara/phm/PHM.hpp"

using namespace ara::phm;

 template <typename T> class SupervisedEntity

namespace ara

namespace phm

Adaptive Platform

GlobalSupervisionStatus GetGlobalSupervisionStatus();

Enum>>::GetLocalSupervisionStatus() {

Enum>>::GetGlobalSupervisionStatus() {

introduce differences to SupervisedEntity):

 #ifndef \_ARA\_PHM\_HEALTHCHANNEL\_HPP #define \_ARA\_PHM\_HEALTHCHANNEL\_HPP

return LocalSupervisionStatus::DEACTIVATED;

return GlobalSupervisionStatus::DEACTIVATED;

template <InterfaceType Id, PrototypeType PrototypeId, typename Enum>

auto checkpointId = static\_cast<std::underlying\_type\_t<Enum>>(t);

void SupervisedEntity<Identifier<Id, PrototypeId, Enum>>::ReportCheckpoint(

PHM::ReportCheckpoint(Id, PrototypeId, GetInstanceId(), checkpointId);

 template <InterfaceType Id, PrototypeType PrototypeId, typename Enum> LocalSupervisionStatus SupervisedEntity<Identifier<Id, PrototypeId,

 template <InterfaceType Id, PrototypeType PrototypeId, typename Enum> GlobalSupervisionStatus SupervisedEntity<Identifier<Id, PrototypeId,

HealthChannel.hpp (right now looking similar, but we assume that new use cases will

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

{

 

 

{

 { 

}

}

#endif

 } // namespace phm } // namespace ara

 #include <cstdint> #include <iostream> #include <type\_traits>

namespace ara

namespace phm

46 of 51

template <typename T>

#include <ara/phm/PHM.hpp>

Enum t)

Adaptive Platform

<sup>18</sup> static\_assert(DependentFalse<T>::value, "HealthChannel must be created

<sup>21</sup> template <InterfaceType Id, PrototypeType PrototypeId, typename Enum> <sup>22</sup> class HealthChannel<Identifier<Id, PrototypeId, Enum>> : private PHM

<sup>30</sup> template <InterfaceType Id, PrototypeType PrototypeId, typename Enum> <sup>31</sup> void HealthChannel<Identifier<Id, PrototypeId, Enum>>::ReportHealthStatus(

<sup>33</sup> auto healthStatusId = static\_cast<std::underlying\_type\_t<Enum>>(t);

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement

**Table D.1: HealthChannel**

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

<sup>35</sup> PHM::ReportHealthStatus(Id, PrototypeId, GetInstanceId(),

directly in the scope of describing specific meta-model semantics.

<sup>25</sup> explicit HealthChannel(PHM& phm) : PHM{phm} {}

<sup>16</sup> class HealthChannel

using Identifier template");

<sup>27</sup> void ReportHealthStatus(Enum t);

<span id="page-46-0"></span>**D Mentioned Class Tables**

*Note* This element defines the source of a health channel.

<span id="page-46-1"></span>**Tags:** atp.ManifestKind=ExecutionManifest

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-50-3) Subclasses* HealthChannelExternalStatus, HealthChannelSupervision *Attribute Type Mul. Kind Note* – – – – –

*Class HealthChannel* (abstract)

atp.Status=draft

<sup>17</sup> {

<sup>19</sup> }; 20

<sup>23</sup> {

26

<sup>28</sup> }; 29

<sup>32</sup> {

<sup>36</sup> }

<sup>39</sup> #endif

47 of 51

34

<sup>24</sup> public:

Enum t)

healthStatusId);

<sup>37</sup> } // namespace phm <sup>38</sup> } // namespace ara Adaptive Platform

case) either a complete replacement or a prefix.

reporting of this Checkpoint to the Phm.

reporting of this Health Channel to the Phm.

\* aggr Defines the possible set of status information available to

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

**Tags:** atp.Status=draft

*Class ImplementationProps* (abstract)

SymbolicNameProps

*Base ARObject*, *[Referrable](#page-50-3)*

*Class* **PhmCheckpoint**

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

<span id="page-47-5"></span>prefix when generating code artifacts.

*Attribute Type Mul. Kind Note*

Management Supervised Entity.

*Attribute Type Mul. Kind Note*

Management Health Channel. **Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Interface*, *[Referrable](#page-50-3)*

status [PhmHealthChannel](#page-48-3) [Status](#page-48-3)

healthChannel

<span id="page-47-4"></span>Id

48 of 51

**Tags:** atp.Status=draft

*Class* **PhmHealthChannelInterface**

*Note* Defines a symbol to be used as (depending on the concrete case) either a complete replacement or a

*Subclasses* BswSchedulerNamePrefix, ExecutableEntityActivationReason, SectionNamePrefix, [SymbolProps,](#page-50-0)

<span id="page-47-0"></span>symbol CIdentifier 1 attr The symbol to be used as (depending on the concrete

*Note* This meta-class provides the ability to implement a checkpoint for interaction with the Platform Health

<span id="page-47-3"></span>checkpointId PositiveInteger 1 attr Defines the numeric value which is used to indicate the

<span id="page-47-1"></span>**Table D.3: PhmCheckpoint**

*Note* This meta-class provides the ability to implement a PortInterface for interaction with the Platform Health

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

**Table D.4: PhmHealthChannelInterface**

— AUTOSAR CONFIDENTIAL —

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PlatformHealthManagementInterface](#page-49-0)*, *Port*

PositiveInteger 1 attr Defines the numeric value which is used to indicate the

**Tags:** atp.Status=draft

the health channel. **Tags:** atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Base ARObject*, *AtpFeature*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-50-3)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=PlatformHealthManagementInterfaces

<span id="page-47-2"></span>**Table D.2: ImplementationProps**

Adaptive Platform

indication of this status the Phm.

**Tags:** atp.Status=draft

*Class* **PhmHealthChannelStatus**

<span id="page-48-3"></span>**Tags:** atp.Status=draft

*Class* **PhmSupervisedEntityInterface**

*Attribute Type Mul. Kind Note*

Management Supervised Entity.

*Attribute Type Mul. Kind Note*

**Tags:** atp.Status=draft

*Interface*, *[Referrable](#page-50-3)*

*Class* **PlatformHealthManagementContribution**

atp.Status=draft

*Note* This element defines a contribution to the Platform Health Management.

*Element*, *[Referrable](#page-50-3)*, *UploadablePackageElement*

**Tags:** atp.ManifestKind=ExecutionManifest

*Attribute Type Mul. Kind Note*

<span id="page-48-2"></span>supervised EntityId

49 of 51

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* The PhmHealthChannelStatus specifies one possible status of the health channel.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=PlatformHealthManagementInterfaces

<span id="page-48-4"></span>statusId PositiveInteger 1 attr Defines the numeric value which is used to indicate the

<span id="page-48-1"></span>**Table D.5: PhmHealthChannelStatus**

*Note* This meta-class provides the ability to implement a PortInterface for interaction with the Platform Health

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

checkpoint [PhmCheckpoint](#page-47-2) \* aggr Defines the set of checkpoints which can be reported on

**Table D.6: PhmSupervisedEntityInterface**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::PlatformHealthManagement

action PhmAction \* aggr Collection of Actions and ActionLists in the context of a

5

— AUTOSAR CONFIDENTIAL —

atp.recommendedPackage=PlatformHealthManagementContributions *Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PlatformHealthManagementInterface](#page-49-0)*, *Port*

PositiveInteger 1 attr Defines the numeric value which is used to interact with

this supervised entity. **Tags:** atp.Status=draft

<span id="page-48-0"></span>**Tags:** atp.Status=draft

this Supervised Entity when calling the Phm.

PlatformHealthManagementContribution.

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

atp.Status=draft xml.sequenceOffset=60

*Base ARObject*, *AtpFeature*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-50-3)*

Adaptive Platform

HealthManagementContribution. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

HealthManagementContribution. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

HealthManagementContribution. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

PlatformHealthManagementContribution.

PlatformHealthManagementContribution.

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

atp.Status=draft xml.sequenceOffset=50

atp.Status=draft xml.sequenceOffset=10

atp.Status=draft xml.sequenceOffset=30

atp.Status=draft xml.sequenceOffset=40

<span id="page-49-0"></span>atp.Status=draft xml.sequenceOffset=20

LocalSupervision \* aggr Collection of LocalSupervisions in the context of a

GlobalSupervision \* aggr Collection of GlobalSupervisions in the context of a

4

arbitration PhmArbitration \* aggr Collection of Arbitrations in the context of a Platform

checkpoint SupervisionCheckpoint \* aggr Collection of checkpoints in the context of a Platform

healthChannel [HealthChannel](#page-46-1) \* aggr Collection of HealthChannels in the context of a Platform

**Table D.7: PlatformHealthManagementContribution**

*Note* This meta-class provides the abstract ability to define a PortInterface for the interaction with Platform

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-50-3)*

**Table D.8: PlatformHealthManagementInterface**

— AUTOSAR CONFIDENTIAL —

*Class* **PlatformHealthManagementContribution**

*Class PlatformHealthManagementInterface* (abstract)

*Subclasses* [PhmHealthChannelInterface,](#page-47-1) [PhmSupervisedEntityInterface](#page-48-1) *Attribute Type Mul. Kind Note* – – – – –

Health Management. **Tags:** atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

global Supervision

local Supervision

50 of 51

Adaptive Platform

on another port providing the specified interface.

needs to be unique within its context and is intended for humans but even more for technical reference.

**Tags:** xml.enforceMinMultiplicity=true

Document ID 851: AUTOSAR\_SWS\_PlatformHealthManagement

composed of several shortNameFragments.

xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

*Class* **RPortPrototype**

*Class Referrable* (abstract)

<span id="page-50-1"></span>ConnectionIdent

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base ARObject*, *[ImplementationProps](#page-47-5)*, *[Referrable](#page-50-3) Attribute Type Mul. Kind Note* – – – – –

subject to a name clash on the level of RTE source code.

*Base ARObject*

*Class* **SymbolProps**

required Interface

shortName Fragment

51 of 51

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

<span id="page-50-2"></span>*MultilanguageReferrable*, *PortPrototype*, *[Referrable](#page-50-3)*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

<span id="page-50-3"></span>**Table D.9: RPortPrototype**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

shortName Identifier 1 attr This specifies an identifying shortName for the object. It

<span id="page-50-0"></span>**Table D.10: Referrable**

*Note* This meta-class represents the ability to attach with the symbol attribute a symbolic name that is conform

**Table D.11: SymbolProps**

— AUTOSAR CONFIDENTIAL —

to C language requirements to another meta-class, e.g. AtomicSwComponentType, that is a potential

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, DiagnosticDebounceAlgorithmProps, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, Event Handler, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *[ImplementationProps](#page-47-5)*, LinSlaveConfigIdent, ModeTransition, *MultilanguageReferrable*, *NetworkConfiguration*, PncMappingIdent, *SingleLanguage Referrable*, SocketConnectionBundle, SomeipRequiredEventGroup, TimeSyncServerConfiguration, Tp

PortInterface 1 tref The interface that this port requires, i.e. the port depends

**Stereotypes:** isOfType

*Note* Component port requiring a certain port interface.

*Attribute Type Mul. Kind Note*

Adaptive Platform