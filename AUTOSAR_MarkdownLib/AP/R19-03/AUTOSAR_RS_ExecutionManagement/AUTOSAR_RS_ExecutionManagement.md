• Updated: RS\_EM\_00008 and

• Removed: RS\_EM\_00003,

• Added: [\[RS\\_EM\\_00014\]](#page-7-0).

• Removed: RS\_EM\_00006,

RS\_EM\_00004, RS\_EM\_00110 and

RS\_EM\_00007 and RS\_EM\_00012 • Minor changes and document clean

• Minor changes, document clean up

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

RS\_EM\_00010

RS\_EM\_00111.

up

— AUTOSAR CONFIDENTIAL —

• Initial release

**Document Title** Requirements on Execution

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 720

**Document Status** Final

**Part of Standard Release** 19-03

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

1 of 18

Management

**Document Change History**

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 18

writing from the publisher.

[1 Scope of this document](#page-3-0) 4

[2 Conventions to be used](#page-3-1) 4

[3 Acronyms and abbreviations](#page-3-2) 4

[4 Requirements Specification](#page-6-0) 7

[5 Requirements Tracing](#page-13-1) 14

[6 References](#page-17-1) 18

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

[5.1 Not applicable requirements](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . 18

[4.1 Functional Overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Functional Requirements](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2.1 Startup and Shutdown of Applications](#page-7-1) . . . . . . . . . . . . . 8 [4.2.2 Execution](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2.3 State Management](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2.4 Support for Diagnostics](#page-13-0) . . . . . . . . . . . . . . . . . . . . . 14

[3.1 Constraints and assumptions](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . 6 [3.1.1 Limitations](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [3.1.2 Applicability to car domains](#page-5-2) . . . . . . . . . . . . . . . . . . . 6

**Table of Contents**

3 of 18

<span id="page-3-0"></span>**1 Scope of this document**

<span id="page-3-1"></span>**2 Conventions to be used**

<span id="page-3-2"></span>**3 Acronyms and abbreviations**

**Term Description**

police applications platform wide.

Traceability.

for Traceability.

Self-terminating Process

<span id="page-3-4"></span>Execution Management

<span id="page-3-6"></span>Identity and Access Manage-

<span id="page-3-7"></span>State Management

ment (IAM)

4 of 18

This document specifies requirements of the AUTOSAR Adaptive Platform on the Execution Management. The motivation is to provide a standardized way to start, stop and

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-17-2), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-17-2), chapter Support

All technical terms used throughout this document – except the ones listed here – can

<span id="page-3-3"></span>Process A process is a loaded instance of an [Executable](#page-5-3) to be executed

<span id="page-3-5"></span>[Execution Management](#page-3-4). Execution Dependency Dependencies between [Executable](#page-5-3) instances can be config-

A type of [Process](#page-3-3) that self initiate termination procedure, please note that for a standard [Process](#page-3-3) this procedure is initiated by

ured to define a sequence for starting and terminating them.

[tive Platform](#page-5-5) and the [Applications](#page-5-6).

The element of the [AUTOSAR Adaptive Platform](#page-5-5) responsible for the ordered startup and shutdown of the [AUTOSAR Adap-](#page-5-5)

The element of the [Execution Management](#page-3-4) defining modes of operation for [AUTOSAR Adaptive Platform](#page-5-5). It allows flexible definition of functions which are active on the platform at any

A [Adaptive Platform Service](#page-5-7) within the [AUTOSAR Adap-](#page-5-5)

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

be found in the official [\[2\]](#page-17-3) AUTOSAR Glossary or [\[3\]](#page-17-4) TPS Manifest Specification.

on a [Machine](#page-5-4).

given time.

[tive Platform](#page-5-5)

— AUTOSAR CONFIDENTIAL —

A [Function Group](#page-4-0) is a set of coherent [Processes](#page-3-3), which need to be controlled consistently. Depending on the state of the [Function Group](#page-4-0), [Processes](#page-3-3) are started or terminated. [Processes](#page-3-3) can belong to more than one [Function Group](#page-4-0). "MachineState" is a [Function Group](#page-4-0) with a predefined name, which is mainly used to control [Machine](#page-5-4) lifecycle and [Processes](#page-3-3) of platform level [Applications](#page-5-6). Other [Function](#page-4-0) [Groups](#page-4-0) are sort of general purpose tools used (for example) to

The state of a [Function Group](#page-4-0) (except "MachineState"). It defines a set of active [Applications](#page-5-6) for any certain situation. The set of [Function Groups](#page-4-0) and their states is machine specific and is deployed as part of the [Machine Manifest](#page-4-1).

control [Processes](#page-3-3) of user level [Applications](#page-5-6).

predefined states (Startup/Shutdown/Restart).

are reproducible, assuming a given initial internal state.

and for providing an interface to hardware resources.

by [Adaptive Applications](#page-5-11) running in the group.

[Adaptive Application](#page-5-11) interface to [Execution Manage](#page-3-4)[ment](#page-3-4) to support control of the process-internal cycle, a deterministic worker pool, activation time stamps and random numbers.

An execution platform supporting a continuous chain of trust from boot through to application supporting authentication (that all code executed is from the claimed source) and integrity validation (that prevents tampered code/data from being executed).

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

<span id="page-4-5"></span>Machine State The state of [Function Group](#page-4-0) "MachineState" with some

Time Determinism The results of a calculation are guaranteed to be available before

Data Determinism The results of a calculation only depend on the input data and

Communication Management <sup>A</sup> [Functional Cluster](#page-5-8) within the [Adaptive Platform](#page-5-9)

<span id="page-4-3"></span>Operating System Software responsible for managing [Processes](#page-3-3) on a [Machine](#page-5-4)

ResourceGroup Configuration element to enable restrictions on resources uses

ExecutionClient [Adaptive Application](#page-5-11) interface to [Execution Manage-](#page-3-4)

Platform Health Management <sup>A</sup> [Functional Cluster](#page-5-8) within the [Adaptive Platform](#page-5-9)

Recovery Action Actions defined by the integrator to control [Adaptive Appli](#page-5-11)[cation](#page-5-11) error recovery.

Service Instance Manifest [Manifest](#page-5-10) file to configure [Service](#page-5-12) usage of an [Adaptive](#page-5-11)

**Table 3.1: Technical Terms**

The following technical terms used throughout this document are defined in the official [\[2\]](#page-17-3) AUTOSAR Glossary or [\[3\]](#page-17-4) TPS Manifest Specification – they are repeated here for

— AUTOSAR CONFIDENTIAL —

<span id="page-4-2"></span>Execution Manifest [Manifest](#page-5-10) file to configure execution of an [Executable](#page-5-3).

a given deadline.

Full Determinism Combination of Time and Data Determinism.

<span id="page-4-1"></span>Machine Manifest [Manifest](#page-5-10) file to configure a [Machine](#page-5-4).

[ment](#page-3-4).

Process State Lifecycle state of a [Process](#page-3-3)

[Foundation](#page-5-9)

[Application](#page-5-11).

[Foundation](#page-5-9)

<span id="page-4-0"></span>Function Group

<span id="page-4-4"></span>Function Group State

DeterministicClient

Trusted Platform

tracing purposes.

5 of 18

**Term Description**

<span id="page-5-11"></span><span id="page-5-10"></span><span id="page-5-9"></span><span id="page-5-8"></span><span id="page-5-7"></span><span id="page-5-6"></span><span id="page-5-5"></span><span id="page-5-4"></span><span id="page-5-3"></span>Adaptive Application see [\[2\]](#page-17-3) AUTOSAR Glossary Application see [\[2\]](#page-17-3) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[2\]](#page-17-3) AUTOSAR Glossary Adaptive Platform Foundation see [\[2\]](#page-17-3) AUTOSAR Glossary Manifest see [\[2\]](#page-17-3) AUTOSAR Glossary Executable see [\[2\]](#page-17-3) AUTOSAR Glossary Functional Cluster see [\[2\]](#page-17-3) AUTOSAR Glossary Adaptive Platform Service see [\[2\]](#page-17-3) AUTOSAR Glossary Machine see [\[2\]](#page-17-3) AUTOSAR Glossary Service see [\[2\]](#page-17-3) AUTOSAR Glossary Service Interface see [\[2\]](#page-17-3) AUTOSAR Glossary Service Discovery see [\[2\]](#page-17-3) AUTOSAR Glossary

<span id="page-5-13"></span><span id="page-5-12"></span><span id="page-5-0"></span>**3.1 Constraints and assumptions**

• [\[RS\\_EM\\_00050\]](#page-10-1) – System-wide coordination

• [\[RS\\_EM\\_00051\]](#page-10-2) – External trigger conditions

• [\[RS\\_EM\\_00111\]](#page-11-0) – Identification of Processes

• [\[RS\\_EM\\_00014\]](#page-7-0) – Trusted Platform.

inclusion in a future release of this document.

<span id="page-5-2"></span>**3.1.2 Applicability to car domains**

No restrictions to applicability.

6 of 18

<span id="page-5-1"></span>**3.1.1 Limitations**

sidered in this release:

ture releases.

**Table 3.2: Glossary-defined Technical Terms**

This chapter lists known limitations of [Execution Management](#page-3-4) in terms of unimplemented requirements with the intent to provide an indication how [Execution Man](#page-3-4)[agement](#page-3-4) within the context of the [AUTOSAR Adaptive Platform](#page-5-5) will evolve in fu-

The following requirements are described within this document but not otherwise con-

The functionality described above is subject to modification and will be considered for

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

<span id="page-6-0"></span>**4 Requirements Specification**

ment and application lifecycle management, including:

• Startup and shutdown of [Applications](#page-5-6).

• Privileges and use of access control

<span id="page-6-2"></span>**4.2 Functional Requirements**

• [Machine](#page-5-4) startup and shutdown.

tem.

process.

as a single process.

point)

• State management

[agement](#page-3-4) functionality.

7 of 18

The AUTOSAR Adaptive Platform provides services to influence the lifecycle of [Applications](#page-5-6) based on configuration. This document therefore includes requirements that determine the facilities provided by [Execution Management](#page-3-4) to affect the machine-wide startup, shutdown and restart of an [Application](#page-5-6) based on configura-

[Execution Management](#page-3-4) is responsible for all aspects of platform lifecycle manage-

• Required process hierarchy of started services, e.g., init and its child process.

• Provision of process isolation with each instance of an [Executable](#page-5-3) managed

**–** Loading [Executable](#page-5-3) based on a defined [Execution Dependency](#page-3-5).

**–** description and semantics of access control in manifest files

This section describes all requirements driving the work to define [Execution Man-](#page-3-4)

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

**–** Conditions for the execution of [Applications](#page-5-6)

**–** Specific requirements until starting an [Executable](#page-5-3) main function (i.e. entry

**–** [Execution Management](#page-3-4) is the initial ("boot") process of the operating sys-

**–** after booting. The boot process in this case corresponds to machine init

<span id="page-6-1"></span>**4.1 Functional Overview**

tion.

<span id="page-7-1"></span>**4.2.1 Startup and Shutdown of Applications**

[Execution Manifest](#page-4-2).

*Rationale:* Isolation of [Executable](#page-5-3) instances from each other.

*Use Case:* Safety and security related [Applications](#page-5-6) require isolation.

**cution of each [Process](#page-3-3).** d

*Type:* draft

*Dependencies:* –

*Type:* draft

–

<span id="page-7-0"></span>*[RS\\_Main\\_00150,](#page-14-2) [RS\\_Main\\_00420\)](#page-15-1)*

platform trust.

–

[Adaptive Platform](#page-5-5).

c*[\(RS\\_Main\\_00170,](#page-14-3) [RS\\_Main\\_00514,](#page-16-0) [RS\\_Main\\_00180\)](#page-14-4)*

**resource budgets for [Process](#page-3-3) and groups of [Processes](#page-3-3).** d

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

8 of 18

*Dependencies:* –

<span id="page-7-3"></span>**[RS\_EM\_00002] [Execution Management](#page-3-4) shall set-up one process for the exe-**

c*[\(RS\\_Main\\_00010,](#page-13-2) [RS\\_Main\\_00049,](#page-14-0) [RS\\_Main\\_00080,](#page-14-1) [RS\\_Main\\_00320,](#page-15-0)*

[Execution Management](#page-3-4) shall ensure that integrity and authenticity are checked for all [Executables](#page-5-3) and their corresponding [Execution](#page-3-4)

[Management](#page-3-4) meta-data (i.e. processed Machine and Execution Manifests), and shall only allow starting [Executables](#page-5-3) that passed validation check.

[Execution Management](#page-3-4) takes over the responsibility from [Operating](#page-4-3) [System](#page-4-3) and/or boot loader for [AUTOSAR Adaptive Platform](#page-5-5) startup and hence for keeping the platform trusted. After the boot process has finished, [Execution Management](#page-3-4) is the only [AUTOSAR Adaptive Platform](#page-5-5) entity allowed to start [Executables](#page-5-3) and therefore responsible for the continuation of

**[RS\_EM\_00014] [Execution Management](#page-3-4) shall support a Trusted Platform.** d

*Use Case:* Verify the integrity and authenticity of software deployed on [AUTOSAR](#page-5-5)

<span id="page-7-2"></span>**[RS\_EM\_00005] [Execution Management](#page-3-4) shall support the configuration of OS**

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

For each instance of an [Executable](#page-5-3), [Execution Management](#page-3-4) shall allocate one POSIX process. Furthermore process specific properties (like priority, scheduling policy and access rights) shall be assigned based on the

Based on the [Execution Manifest](#page-4-2), [Execution Management](#page-3-4) shall allocate OS resources to the [Process](#page-3-3). The allocation shall be possible for

*Use Case:* Like cgroups (based on containers which contain one or more processes) and

c*[\(RS\\_Main\\_00002,](#page-13-3) [RS\\_Main\\_00010,](#page-13-2) [RS\\_Main\\_00106,](#page-14-5) [RS\\_Main\\_00340,](#page-15-2)*

**[RS\_EM\_00008] [Execution Management](#page-3-4) shall support the binding of all**

[Execution Management](#page-3-4) shall allow the binding of threads to specific set of processor cores based on configuration in the [Execution Manifest](#page-4-2). The

[Execution Management](#page-3-4) needs full control of starting applications to ensure

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

required isolation of temporal and spatial properties. Only [Execution](#page-3-4)

single [Process](#page-3-3) and groups of [Processs](#page-3-3).

**threads of a given Process to a specified set of processor cores.** d

binding granularity shall be at Process level.

*Rationale:* Mechanism to influence load balancing, reaction times, and latencies.

**[RS\_EM\_00009] Only [Execution Management](#page-3-4) shall start [Processes](#page-3-3).** d

[Management](#page-3-4) shall start [Processes](#page-3-3).

*Description:* [Execution Management](#page-3-4) shall prevent [Processes](#page-3-3) from directly starting

*Use Case:* Segregation between applications with different safety and/or security

<span id="page-8-0"></span>c*[\(RS\\_Main\\_00010,](#page-13-2) [RS\\_Main\\_00011,](#page-13-4) [RS\\_Main\\_00049,](#page-14-0) [RS\\_Main\\_00150\)](#page-14-2)*

— AUTOSAR CONFIDENTIAL —

*Use Case:* Assign two parallel threads to two processor cores to achieve true parallelism.

c*[\(RS\\_Main\\_00010,](#page-13-2) [RS\\_Main\\_00050,](#page-14-6) [RS\\_Main\\_00106,](#page-14-5) [RS\\_Main\\_00320,](#page-15-0)*

*Rationale:* Real-time guarantees shall be defined

ulimit.

–

–

<span id="page-8-2"></span>*[RS\\_Main\\_00501,](#page-16-1) [RS\\_Main\\_00150\)](#page-14-2)*

other [Processes](#page-3-3).

properties.

–

*Type:* draft

*Dependencies:* –

*Description:*

*Supporting Material:*

<span id="page-8-1"></span>*[RS\\_Main\\_00150\)](#page-14-2)*

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

9 of 18

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

**[RS\_EM\_00010] [Execution Management](#page-3-4) shall support multiple instances of**

*Description:* It shall be possible to start more than one [Process](#page-3-3) from a single [Executable](#page-5-3).

<span id="page-9-0"></span>**[RS\_EM\_00011] [Execution Management](#page-3-4) shall support self-initiated graceful**

*Description:* [Execution Management](#page-3-4) shall support self-initiated graceful shutdown of

*Use Case:* The process of an [Executable](#page-5-3) instance is finished and shuts down itself.

<span id="page-9-1"></span>**[RS\_EM\_00013] [Execution Management](#page-3-4) shall support configurable recovery**

Managament to, for example, restart the [Process](#page-3-3).

5

— AUTOSAR CONFIDENTIAL —

*Use Case:* Redundancy of an [Executable](#page-5-3) by parallel execution of two instances.

c*[\(RS\\_Main\\_00002,](#page-13-3) [RS\\_Main\\_00049,](#page-14-0) [RS\\_Main\\_00106,](#page-14-5) [RS\\_Main\\_00501\)](#page-16-1)*

Instance specific information is described in [Process](#page-3-3) startup configuration.

Self-initiated graceful shutdown enables a [Process](#page-3-3) to free allocated dedicated

[Execution Management](#page-3-4) shall support recovery actions (e.g. [Application](#page-5-6), [Executable](#page-5-3) or [Machine](#page-5-4) restart, degradation) in case an [Executable](#page-5-3) deviates from normal behavior. The recovery action shall be configurable in the

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

The integrator defines how a [Process](#page-3-3) should be recovered after deviation from normal behaviour. When such deviation is detected by Platform Health Monitor (PHM) that functional cluster requires support from Execution

[Machine](#page-5-4)/vehicle. Self-initiated [Process](#page-3-3) shutdown is, by definition, only be

resources and inform other interacting entities about its shutdown (e.g.

de-registering a service) to create a consistent state within the

**[Executables](#page-5-3).** d

*Type:* draft

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**actions.** d

*Description:*

*Rationale:*

10 of 18

*Dependencies:* –

*Rationale:* Avoid code duplication.

–

[Processes](#page-3-3).

–

c*[\(RS\\_Main\\_00002,](#page-13-3) [RS\\_Main\\_00049\)](#page-14-0)*

initiated by the [Process](#page-3-3) itself.

[Execution Manifest](#page-4-2).

**shutdown of [Processes](#page-3-3).** d

*Type:* draft

*Dependencies:* –

*Type:* draft

4

<span id="page-10-3"></span>**[RS\_EM\_00100] [Execution Management](#page-3-4) shall support the ordered startup and**

*Description:* [Execution Management](#page-3-4) shall support the ordered startup and shutdown of

*Use Case:* An [Executable](#page-5-3) needs a specific functional cluster to be up and running

<span id="page-10-1"></span>**[RS\_EM\_00050] [Execution Management](#page-3-4) shall perform [Machine](#page-5-4)-wide coordina-**

*Description:* [Execution Management](#page-3-4) shall provide an API for a [Process](#page-3-3) to register its activities for being able to coordinate their execution.

necessary [Machine](#page-5-4)-wide view for the coordination.

— AUTOSAR CONFIDENTIAL —

Usage of computation resources within the running [Processes](#page-3-3) shall be managed in the [Machine](#page-5-4) to ensure that activities can be coordinated across [Processes](#page-3-3). Registration enables [Execution Management](#page-3-4) to form the

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

*Rationale:* Coordinated scheduling of activities across [Executables](#page-5-3).

c*[\(RS\\_Main\\_00002,](#page-13-3) [RS\\_Main\\_00049,](#page-14-0) [RS\\_Main\\_00340,](#page-15-2) [RS\\_Main\\_00460\)](#page-16-2)*

Ensure that startup and shutdown dependencies between [Executable](#page-5-3) instances are respected, if an execution dependency is specified in the [Execution Manifest](#page-4-2) of an [Executable](#page-5-3) instance. If no execution

dependency is specified between [Executable](#page-5-3) instances, they can be started

*Use Case:* Support PHM in recovering to a known good state when resource usage of a

[Process](#page-3-3) exceeds pre-defined limits.

[Executable](#page-5-3) instances.

before it can be started.

and stopped in an arbitrary order.

*Supporting Material:*

*Rationale:*

*Supporting Material:*

<span id="page-10-0"></span>**4.2.2 Execution**

**tion of [Processes](#page-3-3).** d

*Type:* draft

*Dependencies:* –

–

*Use Case:*

*Supporting Material:*

11 of 18

<span id="page-10-2"></span>c*[\(RS\\_Main\\_00460\)](#page-16-2)*

–

c*[\(RS\\_Main\\_00010,](#page-13-2) [RS\\_Main\\_00012\)](#page-14-7)*

–

**shutdown of [Processes](#page-3-3).** d

*Type:* draft

*Dependencies:* –

**[RS\_EM\_00051] [Execution Management](#page-3-4) shall provide APIs to the [Process](#page-3-3) for**

*Description:* [Execution Management](#page-3-4) shall provide an API for configuring the trigger

*Rationale:* [Execution Management](#page-3-4) shall have the information when to schedule the

<span id="page-11-2"></span>**[RS\_EM\_00052] [Execution Management](#page-3-4) shall provide APIs to the [Process](#page-3-3) for**

*Description:* [Execution Management](#page-3-4) shall provide an API for configuring the cyclic

*Rationale:* [Execution Management](#page-3-4) shall have the information when to schedule the

<span id="page-11-1"></span>**[RS\_EM\_00053] [Execution Management](#page-3-4) shall provide APIs to the [Process](#page-3-3) to**

High ASIL systems require safety mechanism like software lockstep to be implemented on non-automotive grade microprocessors. The redundant

execution shall guarantee deterministic, i.e. reproducible results.

<span id="page-11-0"></span>**[RS\_EM\_00111] [Execution Management](#page-3-4) shall assist identification of [Pro-](#page-3-3)**

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

*Description:* [Execution Management](#page-3-4) shall provide APIs to support deterministic

*Use Case:* Redundant execution of activities to implement software lockstep

**configuring external trigger conditions for its activities.** d

conditions of registered activities.

triggering of registered activities.

**support deterministic redundant execution of [Processes](#page-3-3).** d

redundant execution of [Processes](#page-3-3).

*Use Case:* Execution on data receipt, sequencing of activity execution.

activities.

–

c*[\(RS\\_Main\\_00050,](#page-14-6) [RS\\_Main\\_00060\)](#page-14-8)*

**configuring cyclic triggering of its activities.** d

activities.

*Use Case:* Cyclic execution of activities

–

c*[\(RS\\_Main\\_00050,](#page-14-6) [RS\\_Main\\_00340\)](#page-15-2)*

–

c*[\(RS\\_Main\\_00010,](#page-13-2) [RS\\_Main\\_00501\)](#page-16-1)*

**[cesses](#page-3-3) during [Machine](#page-5-4) runtime.** d

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

12 of 18

*Supporting Material:*

[Adaptive Applications](#page-5-11) shall be identifiable, for example by [Identity](#page-3-6) [and Access Management](#page-3-6), during runtime so that access restrictions can be enforced. [Execution Management](#page-3-4) spawns runtime processes based on [Execution Manifest](#page-4-2). [Execution Management](#page-3-4) is qualified to assist [AUTOSAR Adaptive Platform](#page-5-5) software, such as [Identity and Access](#page-3-6)

[Adaptive Applications](#page-5-11) shall be identifiable by [Identity and Access](#page-3-6) [Management](#page-3-6) on the basis of their runtime representation as spawned by

App A requests access on [Service Interface](#page-5-13). [Identity and Access](#page-3-6) [Management](#page-3-6) is able to retrieve runtime information of App A, e.g. POSIX pid or cryptographic token. [Execution Management](#page-3-4) assists [Identity and](#page-3-6) [Access Management](#page-3-6) by resolving this runtime information to the [Adaptive](#page-5-11)

<span id="page-12-2"></span>**[RS\_EM\_00101] [Execution Management](#page-3-4) shall support [State Management](#page-3-7)**

*Description:* [Execution Management](#page-3-4) shall provide an interface to [State Management](#page-3-7) to request a change in [Function Group State](#page-4-4).

*Use Case:* Provide a mechanism to define modes of operation of the [Machine](#page-5-4).

<span id="page-12-1"></span>**[RS\_EM\_00103] [Execution Management](#page-3-4) shall support [Process](#page-3-3) lifecycle man-**

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

To support the starting and stopping of [Processes](#page-3-3) based on declared

an interface to request [Function Group State](#page-4-4) (including [Machine](#page-4-5) [State](#page-4-5)) changes by the [State Management](#page-3-7) fuctional cluster. In response to state change requests, [Execution Management](#page-3-4) ensures that only the required set of [Application](#page-5-6) [Processes](#page-3-3) are running in any given operation conditions and therefore platform resources are saved for relevant [Processes](#page-3-3).

[Function Group State](#page-4-4) dependencies, [Execution Management](#page-3-4) provides

[Management](#page-3-6), by providing information about the link between runtime

representation and modelled [Process](#page-3-3).

[Execution Management](#page-3-4).

[Application](#page-5-11).

c*[\(RS\\_Main\\_00170,](#page-14-3) [RS\\_Main\\_00514,](#page-16-0) [RS\\_Main\\_00420\)](#page-15-1)*

–

<span id="page-12-0"></span>**4.2.3 State Management**

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00460\)](#page-16-2)*

–

*Type:* draft

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

**functionality.** d

*Rationale:*

*Supporting Material:*

**agement.** d

13 of 18

*Dependencies:* –

[\[RS\\_EM\\_00005\]](#page-7-2) [\[RS\\_EM\\_00010\]](#page-8-0) [\[RS\\_EM\\_00011\]](#page-9-0) [\[RS\\_EM\\_00100\]](#page-10-3)

[\[RS\\_EM\\_00002\]](#page-7-3) [\[RS\\_EM\\_00005\]](#page-7-2) [\[RS\\_EM\\_00008\]](#page-8-1) [\[RS\\_EM\\_00009\]](#page-8-2) [\[RS\\_EM\\_00013\]](#page-9-1) [\[RS\\_EM\\_00053\]](#page-11-1)

[\[RS\\_EM\\_00009\]](#page-8-2)

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

The lifecycle of a [Process](#page-3-3) consists of its startup, running and terminating (shutdown) phases. As well as supporting transitions between these phases of the [Process](#page-3-3) lifecycle, [Execution Management](#page-3-4) should ensure that phases, e.g. the startup and shutdown, of [Processes](#page-3-3) can be coordinated between groups of [Processes](#page-3-3) which shall run in the same [Machine State](#page-4-5) or [Function Group State](#page-4-4). Coordination and tracking of lifecycle phases enables [Execution Management](#page-3-4) to ensure that [Executable](#page-5-3)'s [Processes](#page-3-3) are fully established and running before other [Processes](#page-3-3) which depend on

Coordination and tracking of lifecycle phases enables [Execution](#page-3-4)

running before other executable [Processes](#page-3-3) which depend on their

[Management](#page-3-4) to ensure that Executable [Processes](#page-3-3) are fully established and

their functionality can be started.

c*[\(RS\\_Main\\_00049,](#page-14-0) [RS\\_Main\\_00050,](#page-14-6) [RS\\_Main\\_00106,](#page-14-5) [RS\\_Main\\_00460\)](#page-16-2)*

Support for Diagnostics is handled by [State Management](#page-3-7) and therefore the require-

The following tables reference the requirements specified in [\[5\]](#page-17-6) and links to the fulfill-

Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document. Likewise, an entry of [\[RS\\_EM\\_NA\]](#page-17-7) indicates that the source requirement has been evaluated as "not appli-

— AUTOSAR CONFIDENTIAL —

functionality can be started.

*Type:* draft

*Description:*

*Rationale:*

*Use Case: Supporting Material:*

ment of these.

14 of 18

*Dependencies:* –

–

<span id="page-13-0"></span>**4.2.4 Support for Diagnostics**

ments are replaced by the ones from [\[4\]](#page-17-5).

<span id="page-13-1"></span>**5 Requirements Tracing**

cable" to [Execution Management](#page-3-4).

<span id="page-13-3"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a

platforms

systems

<span id="page-13-2"></span>**[RS\_Main\_00010]** AUTOSAR shall support the

<span id="page-13-4"></span>**[RS\_Main\_00011]** AUTOSAR shall support the

**Requirement Description Satisfied by**

software platform for high performance computing

development of safety related

development of reliable systems

[\[RS\\_EM\\_00002\]](#page-7-3) [\[RS\\_EM\\_00009\]](#page-8-2) [\[RS\\_EM\\_00010\]](#page-8-0) [\[RS\\_EM\\_00011\]](#page-9-0) [\[RS\\_EM\\_00100\]](#page-10-3) [\[RS\\_EM\\_00103\]](#page-12-1)

[\[RS\\_EM\\_00008\]](#page-8-1) [\[RS\\_EM\\_00051\]](#page-10-2) [\[RS\\_EM\\_00052\]](#page-11-2) [\[RS\\_EM\\_00103\]](#page-12-1)

[\[RS\\_EM\\_00005\]](#page-7-2) [\[RS\\_EM\\_00008\]](#page-8-1) [\[RS\\_EM\\_00010\]](#page-8-0) [\[RS\\_EM\\_00103\]](#page-12-1)

[\[RS\\_EM\\_00002\]](#page-7-3) [\[RS\\_EM\\_00005\]](#page-7-2) [\[RS\\_EM\\_00008\]](#page-8-1) [\[RS\\_EM\\_00009\]](#page-8-2)

[\[RS\\_EM\\_00014\]](#page-7-0) [\[RS\\_EM\\_00111\]](#page-11-0)

[\[RS\\_EM\\_00013\]](#page-9-1)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_00051\]](#page-10-2)

[\[RS\\_EM\\_00002\]](#page-7-3)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_00014\]](#page-7-0)

[\[RS\\_EM\\_NA\]](#page-17-7)

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

<span id="page-14-7"></span>**[RS\_Main\_00012]** AUTOSAR shall provide a

systems

executed SW

control flows

Applications

<span id="page-14-1"></span>**[RS\_Main\_00080]** AUTOSAR shall provide means

foundation

<span id="page-14-11"></span>**[RS\_Main\_00140]** AUTOSAR shall provide network

<span id="page-14-2"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-14-13"></span>**[RS\_Main\_00161]** AUTOSAR shall provide a

<span id="page-14-12"></span>**[RS\_Main\_00160]** AUTOSAR shall provide means

<span id="page-14-3"></span>**[RS\_Main\_00170]** AUTOSAR shall provide secure

services

<span id="page-14-4"></span>**[RS\_Main\_00180]** AUTOSAR shall provide

<span id="page-14-14"></span>**[RS\_Main\_00190]** AUTOSAR shall support

15 of 18

entire system

<span id="page-14-5"></span>**[RS\_Main\_00106]** AUTOSAR shall provide the

<span id="page-14-9"></span>**[RS\_Main\_00026]** AUTOSAR shall support high

<span id="page-14-10"></span>**[RS\_Main\_00030]** AUTOSAR shall support

<span id="page-14-0"></span>**[RS\_Main\_00049]** AUTOSAR shall provide an

<span id="page-14-6"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an

<span id="page-14-8"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a

software platform to support the development of highly available

speed and high bandwidth communication between

development processes for safety related systems

Execution Management for running multiple applications

Execution Framework towards applications to implement concurrent application internal

standardized software interface for communication between

to describe a component model

possibility to extend the software

for Application Software

with new SWCs without recompiling the platform

independent communication mechanisms for applications

deployment and reallocation of AUTOSAR Application Software

to describe interfaces of the

access to ECU data and

mechanisms to protect

development process

unified way to describe software systems deployed to Adaptive and / or Classic platforms

intellectual property in a shared

standardized interoperability with non-AUTOSAR software

— AUTOSAR CONFIDENTIAL —

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_00100\]](#page-10-3)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

[\[RS\\_EM\\_00002\]](#page-7-3) [\[RS\\_EM\\_00008\]](#page-8-1)

[\[RS\\_EM\\_00005\]](#page-7-2) [\[RS\\_EM\\_00052\]](#page-11-2)

[\[RS\\_EM\\_00002\]](#page-7-3) [\[RS\\_EM\\_00111\]](#page-11-0)

<span id="page-15-3"></span>**[RS\_Main\_00230]** AUTOSAR shall support network

roles and activities

<span id="page-15-4"></span>**[RS\_Main\_00250]** AUTOSAR methodology shall

<span id="page-15-5"></span>**[RS\_Main\_00261]** AUTOSAR shall provide means for calibration

new releases

<span id="page-15-6"></span>**[RS\_Main\_00270]** AUTOSAR shall provide

<span id="page-15-7"></span>**[RS\_Main\_00280]** AUTOSAR shall support

<span id="page-15-8"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data

groups

groups

<span id="page-15-0"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats

analysis

<span id="page-15-12"></span>**[RS\_Main\_00360]** AUTOSAR shall support variant management

optimization

<span id="page-15-1"></span>**[RS\_Main\_00420]** AUTOSAR shall use established

<span id="page-15-14"></span>**[RS\_Main\_00440]** AUTOSAR shall standardize

<span id="page-15-15"></span>**[RS\_Main\_00445]** AUTOSAR shall standardize

16 of 18

and SW

<span id="page-15-13"></span>**[RS\_Main\_00410]** AUTOSAR shall provide

<span id="page-15-11"></span>**[RS\_Main\_00350]** AUTOSAR specifications shall

<span id="page-15-2"></span>**[RS\_Main\_00340]** AUTOSAR shall support the

design methods

<span id="page-15-10"></span>**[RS\_Main\_00310]** AUTOSAR shall support

<span id="page-15-9"></span>**[RS\_Main\_00301]** AUTOSAR shall specify profiles

topologies including gateways

provide a predefinition of typical

mitigation strategies towards

exchange formats to support work-share in large inter and intra company development

for data exchange to support work-share in large inter- and intra-company development

hierarchical Application Software

to specify system development

continuous timing requirement

demonstrate the achievement of

be analyzable and support according methods to

safety related properties

specifications for routines commonly used by Application Software to support sharing and

software standards and

consolidate de-facto standards for basic software functionality

access to non-volatile memory

access to crypto-specific HW

— AUTOSAR CONFIDENTIAL —

standardized automotive communication protocols

[\[RS\\_EM\\_00050\]](#page-10-1) [\[RS\\_EM\\_00100\]](#page-10-3) [\[RS\\_EM\\_00101\]](#page-12-2) [\[RS\\_EM\\_00103\]](#page-12-1)

[\[RS\\_EM\\_00008\]](#page-8-1) [\[RS\\_EM\\_00010\]](#page-8-0)

[\[RS\\_EM\\_00014\]](#page-7-0) [\[RS\\_EM\\_00111\]](#page-11-0)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_00053\]](#page-11-1)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

[\[RS\\_EM\\_NA\]](#page-17-7)

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

<span id="page-16-2"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize

<span id="page-16-5"></span>**[RS\_Main\_00480]** AUTOSAR shall support the test

<span id="page-16-6"></span>**[RS\_Main\_00490]** AUTOSAR processes shall be

<span id="page-16-7"></span>**[RS\_Main\_00491]** AUTOSAR shall provide means for logging

<span id="page-16-8"></span>**[RS\_Main\_00500]** AUTOSAR shall provide naming conventions

<span id="page-16-9"></span>**[RS\_Main\_00503]** AUTOSAR shall support change

description

virtualization

<span id="page-16-11"></span>**[RS\_Main\_00510]** AUTOSAR shall support secure

<span id="page-16-1"></span>**[RS\_Main\_00501]** AUTOSAR shall support

<span id="page-16-10"></span>**[RS\_Main\_00507]** AUTOSAR shall reflect the

<span id="page-16-12"></span>**[RS\_Main\_00511]** AUTOSAR shall support

<span id="page-16-13"></span>**[RS\_Main\_00513]** AUTOSAR shall support

<span id="page-16-0"></span>**[RS\_Main\_00514]** AUTOSAR shall support the

<span id="page-16-4"></span>**[RS\_Main\_00650]** AUTOSAR shall support up -

software

<span id="page-16-14"></span>**[RS\_Main\_01001]** AUTOSAR shall support intra

<span id="page-16-15"></span>**[RS\_Main\_01002]** AUTOSAR shall support

<span id="page-16-16"></span>**[RS\_Main\_01003]** AUTOSAR shall support

<span id="page-16-17"></span>**[RS\_Main\_01004]** AUTOSAR shall support

<span id="page-16-18"></span>**[RS\_Main\_01005]** AUTOSAR shall establish

of implementations

compliant to ISO26262

redundancy concepts

of communication and

application software at runtime.

stages of a software system development in a formal model

onboard communication

language bindings for different programming languages

development of secure systems

service-oriented communication

data-oriented communication

standards for wireless off-board

and download of data and

ECU communication

communication

communication

target and onboard

dynamically

<span id="page-16-19"></span>**[RS\_Main\_01007]** AUTOSAR communication shall

<span id="page-16-20"></span>**[RS\_Main\_01008]** AUTOSAR shall provide secure

entities

<span id="page-16-3"></span>**[RS\_Main\_01025]** AUTOSAR shall support

17 of 18

communication paths

assure quality of service on

communication with off-board

debugging of software on the

— AUTOSAR CONFIDENTIAL —

methods to organize mode management on Application, ECU and System level

[\[RS\\_EM\\_NA\]](#page-17-7)

<span id="page-17-8"></span>**[RS\_Main\_01026]** AUTOSAR shall support tracing

onboard

*[RS\\_Main\\_01005,](#page-16-18) [RS\\_Main\\_01007,](#page-16-19) [RS\\_Main\\_01008\)](#page-16-20)*

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-17-5"></span>[4] Requirements of State Management AUTOSAR\_RS\_StateManagement

<span id="page-17-1"></span>**6 References**

<span id="page-17-3"></span>[2] Glossary

18 of 18

<span id="page-17-2"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-17-4"></span>[3] Specification of Manifest

<span id="page-17-6"></span>[5] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-17-0"></span>**5.1 Not applicable requirements**

and profiling on the target and

<span id="page-17-7"></span>**[RS\_EM\_NA]** d These requirements are not applicable as they are not within the scope of this release. c*[\(RS\\_Main\\_01026,](#page-17-8) [RS\\_Main\\_01025,](#page-16-3) [RS\\_Main\\_00650,](#page-16-4) [RS\\_Main\\_00026,](#page-14-9) [RS\\_Main\\_00030,](#page-14-10) [RS\\_Main\\_00140,](#page-14-11) [RS\\_Main\\_00160,](#page-14-12) [RS\\_Main\\_00161,](#page-14-13) [RS\\_Main\\_00190,](#page-14-14) [RS\\_Main\\_00230,](#page-15-3) [RS\\_Main\\_00250,](#page-15-4) [RS\\_Main\\_00261,](#page-15-5) [RS\\_Main\\_00270,](#page-15-6) [RS\\_Main\\_00280,](#page-15-7) [RS\\_Main\\_00300,](#page-15-8) [RS\\_Main\\_00301,](#page-15-9) [RS\\_Main\\_00310,](#page-15-10) [RS\\_Main\\_00350,](#page-15-11) [RS\\_Main\\_00360,](#page-15-12) [RS\\_Main\\_00410,](#page-15-13) [RS\\_Main\\_00440,](#page-15-14) [RS\\_Main\\_00445,](#page-15-15) [RS\\_Main\\_00480,](#page-16-5) [RS\\_Main\\_00490,](#page-16-6) [RS\\_Main\\_00491,](#page-16-7) [RS\\_Main\\_00500,](#page-16-8) [RS\\_Main\\_00503,](#page-16-9) [RS\\_Main\\_00507,](#page-16-10) [RS\\_Main\\_00510,](#page-16-11) [RS\\_Main\\_00511,](#page-16-12) [RS\\_Main\\_00513,](#page-16-13) [RS\\_Main\\_01001,](#page-16-14) [RS\\_Main\\_01002,](#page-16-15) [RS\\_Main\\_01003,](#page-16-16) [RS\\_Main\\_01004,](#page-16-17)*

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement