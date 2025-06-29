• Updated: RS\_EM\_00009 and

• Updated: RS\_EM\_00008 and

• Removed: RS\_EM\_00003,

• Added: [\[RS\\_EM\\_00014\]](#page-7-0).

• Removed: RS\_EM\_00006,

RS\_EM\_00004, RS\_EM\_00110 and

RS\_EM\_00007 and RS\_EM\_00012 • Minor changes and document clean

• Minor changes, document clean up

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

• Changed Document Status from

RS\_EM\_00103

RS\_EM\_00010

RS\_EM\_00111.

up

— AUTOSAR CONFIDENTIAL —

• Initial release

Final to published

**Document Title** Requirements on Execution

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

1 of 19

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

Release

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 720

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

2 of 19

writing from the publisher.

[1 Scope of this document](#page-3-0) 4

[2 Conventions to be used](#page-3-1) 4

[3 Acronyms and abbreviations](#page-4-1) 5

[4 Requirements Specification](#page-6-0) 7

[5 Requirements Tracing](#page-14-2) 15

[6 References](#page-18-1) 19

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

[5.1 Not applicable requirements](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . 19

[4.1 Functional Overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Functional Requirements](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2.1 Startup and Shutdown of Applications](#page-7-2) . . . . . . . . . . . . . 8 [4.2.2 Execution](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.3 State Management](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2.4 Support for Diagnostics](#page-14-0) . . . . . . . . . . . . . . . . . . . . . 15 [4.3 Non-Functional Requirements](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . 15

[2.1 Requirements Guidelines](#page-3-2) . . . . . . . . . . . . . . . . . . . . . . . . . 4 [2.1.1 Requirements quality](#page-3-3) . . . . . . . . . . . . . . . . . . . . . . 4 [2.1.2 Requirements identification](#page-3-4) . . . . . . . . . . . . . . . . . . . 4 [2.1.3 Requirements status](#page-4-0) . . . . . . . . . . . . . . . . . . . . . . . 5

**Table of Contents**

3 of 19

<span id="page-3-0"></span>**1 Scope of this document**

<span id="page-3-1"></span>**2 Conventions to be used**

<span id="page-3-2"></span>**2.1 Requirements Guidelines**

<span id="page-3-4"></span>**2.1.2 Requirements identification**

document are to be interpreted as follows, based on [\[2\]](#page-18-3).

an absolute requirement of the specification.

<span id="page-3-3"></span>**2.1.1 Requirements quality**

force of these words.

the specification.

different course.

4 of 19

police applications platform wide.

Traceability.

for Traceability.

This document specifies requirements of the AUTOSAR Adaptive Platform on the Execution Management. The motivation is to provide a standardized way to start, stop and

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-18-2), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-18-2), chapter Support

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

The following requirements are described within this document but not otherwise con-

The functionality described above is subject to modification and will be considered for

All technical terms used throughout this document – except the ones listed here – can

<span id="page-4-2"></span>Process A process is a loaded instance of an [Executable](#page-6-2) to be executed

<span id="page-4-3"></span>[Execution Management](#page-5-0). Execution Dependency Dependencies between [Executable](#page-6-2) instances can be config-

— AUTOSAR CONFIDENTIAL —

A type of [Process](#page-4-2) that self initiate termination procedure, please note that for a standard [Process](#page-4-2) this procedure is initiated by

ured to define a sequence for starting and terminating them.

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

be found in the official [\[3\]](#page-18-4) AUTOSAR Glossary or [\[4\]](#page-18-5) TPS Manifest Specification.

on a [Machine](#page-6-3).

this label.

provides.)

<span id="page-4-0"></span>**2.1.3 Requirements status**

sidered in this release:

another vendor may omit the same item.

• [\[RS\\_EM\\_00050\]](#page-11-1) – System-wide coordination

• [\[RS\\_EM\\_00051\]](#page-11-2) – External trigger conditions

• [\[RS\\_EM\\_00111\]](#page-12-0) – Identification of Processes

• [\[RS\\_EM\\_00014\]](#page-7-0) – Trusted Platform.

inclusion in a future release of this document.

**Term Description**

Self-terminating Process

5 of 19

<span id="page-4-1"></span>**3 Acronyms and abbreviations**

The element of the [AUTOSAR Adaptive Platform](#page-6-4) responsible for the ordered startup and shutdown of the [AUTOSAR Adap-](#page-6-4)

The element of the [Execution Management](#page-5-0) defining modes of operation for [AUTOSAR Adaptive Platform](#page-6-4). It allows flexible definition of functions which are active on the platform at any

A [Adaptive Platform Service](#page-6-6) within the [AUTOSAR Adap-](#page-6-4)

A [Function Group](#page-5-1) is a set of coherent [Processes](#page-4-2), which need to be controlled consistently. Depending on the state of the [Function Group](#page-5-1), [Processes](#page-4-2) are started or terminated. [Processes](#page-4-2) can belong to more than one [Function Group](#page-5-2)

"MachineState" is a [Function Group](#page-5-1) with a predefined name, which is mainly used to control [Machine](#page-6-3) lifecycle and [Processes](#page-4-2) of platform level [Applications](#page-6-5). Other [Function](#page-5-1) [Groups](#page-5-1) are sort of general purpose tools used (for example) to

The state of a [Function Group](#page-5-1) (except "MachineState"). It defines a set of active [Applications](#page-6-5) for any certain situation. The set of [Function Groups](#page-5-1) and their states is machine specific and is deployed as part of the [Machine Manifest](#page-5-3).

[tive Platform](#page-6-4) and the [Applications](#page-6-5).

[State](#page-5-2) (but at exactly one [Function Group](#page-5-1)).

control [Processes](#page-4-2) of user level [Applications](#page-6-5).

predefined states (Startup/Shutdown/Restart).

are reproducible, assuming a given initial internal state.

and for providing an interface to hardware resources.

by [Adaptive Applications](#page-6-10) running in the group.

[Adaptive Application](#page-6-10) interface to [Execution Manage](#page-5-0)[ment](#page-5-0) to support control of the process-internal cycle, a deterministic worker pool, activation time stamps and random numbers.

An execution platform supporting a continuous chain of trust from boot through to application supporting authentication (that all code executed is from the claimed source) and integrity validation (that prevents tampered code/data from being executed).

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

<span id="page-5-8"></span>Machine State The state of [Function Group](#page-5-1) "MachineState" with some

Time Determinism The results of a calculation are guaranteed to be available before

Data Determinism The results of a calculation only depend on the input data and

Communication Management <sup>A</sup> [Functional Cluster](#page-6-7) within the [Adaptive Platform](#page-6-8)

<span id="page-5-5"></span>Operating System Software responsible for managing [Processes](#page-4-2) on a [Machine](#page-6-3)

ResourceGroup Configuration element to enable restrictions on resources uses

ExecutionClient [Adaptive Application](#page-6-10) interface to [Execution Manage-](#page-5-0)

Platform Health Management <sup>A</sup> [Functional Cluster](#page-6-7) within the [Adaptive Platform](#page-6-8)

Recovery Action Actions defined by the integrator to control [Adaptive Appli](#page-6-10)[cation](#page-6-10) error recovery.

Service Instance Manifest [Manifest](#page-6-9) file to configure [Service](#page-6-11) usage of an [Adaptive](#page-6-10)

— AUTOSAR CONFIDENTIAL —

<span id="page-5-4"></span>Execution Manifest [Manifest](#page-6-9) file to configure execution of an [Executable](#page-6-2).

a given deadline.

Full Determinism Combination of Time and Data Determinism.

<span id="page-5-3"></span>Machine Manifest [Manifest](#page-6-9) file to configure a [Machine](#page-6-3).

[ment](#page-5-0).

Process State Lifecycle state of a [Process](#page-4-2)

[Foundation](#page-6-8)

[Application](#page-6-10).

[Foundation](#page-6-8)

given time.

[tive Platform](#page-6-4)

<span id="page-5-0"></span>Execution Management

<span id="page-5-6"></span>Identity and Access Manage-

<span id="page-5-7"></span>State Management

ment (IAM)

<span id="page-5-1"></span>Function Group

<span id="page-5-2"></span>Function Group State

DeterministicClient

Trusted Platform

6 of 19

**Table 3.1: Technical Terms**

The following technical terms used throughout this document are defined in the official [\[3\]](#page-18-4) AUTOSAR Glossary or [\[4\]](#page-18-5) TPS Manifest Specification – they are repeated here for

**Table 3.2: Glossary-defined Technical Terms**

The AUTOSAR Adaptive Platform provides services to influence the lifecycle of [Applications](#page-6-5) based on configuration. This document therefore includes requirements that determine the facilities provided by [Execution Management](#page-5-0) to affect the machine-wide startup, shutdown and restart of an [Application](#page-6-5) based on configura-

[Execution Management](#page-5-0) is responsible for all aspects of platform lifecycle manage-

• Required process hierarchy of started services, e.g., init and its child process.

• Provision of process isolation with each instance of an [Executable](#page-6-2) managed

— AUTOSAR CONFIDENTIAL —

**–** [Execution Management](#page-5-0) is the initial ("boot") process of the operating sys-

**–** after booting. The boot process in this case corresponds to machine init

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

tracing purposes.

**Term Description**

<span id="page-6-12"></span><span id="page-6-11"></span><span id="page-6-0"></span>**4 Requirements Specification**

ment and application lifecycle management, including:

• [Machine](#page-6-3) startup and shutdown.

tem.

process.

as a single process.

<span id="page-6-1"></span>**4.1 Functional Overview**

tion.

7 of 19

<span id="page-6-10"></span><span id="page-6-9"></span><span id="page-6-8"></span><span id="page-6-7"></span><span id="page-6-6"></span><span id="page-6-5"></span><span id="page-6-4"></span><span id="page-6-3"></span><span id="page-6-2"></span>Adaptive Application see [\[3\]](#page-18-4) AUTOSAR Glossary Application see [\[3\]](#page-18-4) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[3\]](#page-18-4) AUTOSAR Glossary Adaptive Platform Foundation see [\[3\]](#page-18-4) AUTOSAR Glossary Manifest see [\[3\]](#page-18-4) AUTOSAR Glossary Executable see [\[3\]](#page-18-4) AUTOSAR Glossary Functional Cluster see [\[3\]](#page-18-4) AUTOSAR Glossary Adaptive Platform Service see [\[3\]](#page-18-4) AUTOSAR Glossary Machine see [\[3\]](#page-18-4) AUTOSAR Glossary Service see [\[3\]](#page-18-4) AUTOSAR Glossary Service Interface see [\[3\]](#page-18-4) AUTOSAR Glossary Service Discovery see [\[3\]](#page-18-4) AUTOSAR Glossary

• Startup and shutdown of [Applications](#page-6-5).

• Privileges and use of access control

<span id="page-7-1"></span>**4.2 Functional Requirements**

**the execution of each [Process](#page-4-2).** d

–

<span id="page-7-2"></span>**4.2.1 Startup and Shutdown of Applications**

[Execution Manifest](#page-5-4).

*Rationale:* Isolation of [Executable](#page-6-2) instances from each other.

*Use Case:* Safety and security related [Applications](#page-6-5) require isolation.

point)

• State management

[agement](#page-5-0) functionality.

*Type:* draft

*Dependencies:* –

<span id="page-7-0"></span>*[00150,](#page-15-3) [RS\\_Main\\_00420\)](#page-17-0)*

*Description:*

*Supporting Material:*

**form.** d

8 of 19

**–** Loading [Executable](#page-6-2) based on a defined [Execution Dependency](#page-4-3).

**–** description and semantics of access control in manifest files

This section describes all requirements driving the work to define [Execution Man-](#page-5-0)

<span id="page-7-3"></span>**[RS\_EM\_00002]**{DRAFT} **[Execution Management](#page-5-0) shall set-up one process for**

c*[\(RS\\_Main\\_00010,](#page-15-0) [RS\\_Main\\_00049,](#page-15-1) [RS\\_Main\\_00080,](#page-15-2) [RS\\_Main\\_00320,](#page-16-0) [RS\\_Main\\_-](#page-15-3)*

**[RS\_EM\_00014]**{DRAFT} **[Execution Management](#page-5-0) shall support a Trusted Plat-**

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

For each instance of an [Executable](#page-6-2), [Execution Management](#page-5-0) shall allocate one POSIX process. Furthermore process specific properties (like priority, scheduling policy and access rights) shall be assigned based on the

**–** Conditions for the execution of [Applications](#page-6-5)

**–** Specific requirements until starting an [Executable](#page-6-2) main function (i.e. entry

[Execution Management](#page-5-0) shall ensure that integrity and authenticity are checked for all [Executables](#page-6-2) and their corresponding [Execution](#page-5-0)

[Management](#page-5-0) meta-data (i.e. processed Machine and Execution Manifests), and shall only allow starting [Executables](#page-6-2) that passed validation check.

[Execution Management](#page-5-0) takes over the responsibility from [Operating](#page-5-5) [System](#page-5-5) and/or boot loader for [AUTOSAR Adaptive Platform](#page-6-4) startup and hence for keeping the platform trusted. After the boot process has finished, [Execution Management](#page-5-0) is the only [AUTOSAR Adaptive Platform](#page-6-4) entity allowed to start [Executables](#page-6-2) and therefore responsible for the continuation of

*Use Case:* Verify the integrity and authenticity of software deployed on [AUTOSAR](#page-6-4)

**tion of OS resource budgets for [Process](#page-4-2) and groups of [Processes](#page-4-2).** d

single [Process](#page-4-2) and groups of [Processs](#page-4-2).

<span id="page-8-0"></span>**[RS\_EM\_00005]**{DRAFT} **[Execution Management](#page-5-0) shall support the configura-**

*Use Case:* Like cgroups (based on containers which contain one or more processes) and

c*[\(RS\\_Main\\_00002,](#page-14-3) [RS\\_Main\\_00010,](#page-15-0) [RS\\_Main\\_00106,](#page-15-5) [RS\\_Main\\_00340,](#page-16-2) [RS\\_Main\\_-](#page-15-3)*

**[RS\_EM\_00008]**{DRAFT} **[Execution Management](#page-5-0) shall support the binding of**

5

— AUTOSAR CONFIDENTIAL —

[Execution Management](#page-5-0) shall allow the binding of threads to specific set of processor cores based on configuration in the [Execution Manifest](#page-5-4). The

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

**all threads of a given Process to a specified set of processor cores.** d

binding granularity shall be at Process level.

*Rationale:* Mechanism to influence load balancing, reaction times, and latencies.

Based on the [Execution Manifest](#page-5-4), [Execution Management](#page-5-0) shall allocate OS resources to the [Process](#page-4-2). The allocation shall be possible for

*Type:* draft

platform trust.

–

[Adaptive Platform](#page-6-4).

c*[\(RS\\_Main\\_00170,](#page-15-4) [RS\\_Main\\_00514,](#page-17-1) [RS\\_Main\\_00180\)](#page-16-1)*

*Rationale:* Real-time guarantees shall be defined

ulimit.

–

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

<span id="page-8-1"></span>*[00150\)](#page-15-3)*

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Description:*

9 of 19

4

*Use Case:* Assign two parallel threads to two processor cores to achieve true parallelism.

c*[\(RS\\_Main\\_00010,](#page-15-0) [RS\\_Main\\_00050,](#page-15-6) [RS\\_Main\\_00106,](#page-15-5) [RS\\_Main\\_00320,](#page-16-0) [RS\\_Main\\_-](#page-17-2)*

**[RS\_EM\_00009]**{DRAFT} **[Execution Management](#page-5-0) shall ensure it is the sole en-**

*Description:* [Execution Management](#page-5-0) is responsible for starting child [Processes](#page-4-2) and

*Use Case:* Segregation between applications with different safety and/or security

c*[\(RS\\_Main\\_00010,](#page-15-0) [RS\\_Main\\_00011,](#page-15-7) [RS\\_Main\\_00049,](#page-15-1) [RS\\_Main\\_00150\)](#page-15-3)*

<span id="page-9-0"></span>**[RS\_EM\_00010] [Execution Management](#page-5-0) shall support multiple instances of**

*Description:* It shall be possible to start more than one [Process](#page-4-2) from a single [Executable](#page-6-2).

<span id="page-9-1"></span>**[RS\_EM\_00011] [Execution Management](#page-5-0) shall support self-initiated graceful**

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

*Use Case:* Redundancy of an [Executable](#page-6-2) by parallel execution of two instances.

c*[\(RS\\_Main\\_00002,](#page-14-3) [RS\\_Main\\_00049,](#page-15-1) [RS\\_Main\\_00106,](#page-15-5) [RS\\_Main\\_00501\)](#page-17-2)*

Instance specific information is described in [Process](#page-4-2) startup configuration.

[Management](#page-5-0) shall start [Processes](#page-4-2).

properties.

–

*Rationale:* Avoid code duplication.

–

**shutdown of [Processes](#page-4-2).** d

shall prevent such child [Processes](#page-4-2) from directly starting other processes.

required isolation of temporal and spatial properties. Only [Execution](#page-5-0)

[Execution Management](#page-5-0) needs full control of starting applications to ensure

*Dependencies:* –

<span id="page-9-2"></span>*[00501,](#page-17-2) [RS\\_Main\\_00150\)](#page-15-3)*

**tity starting [Processes](#page-4-2).** d

*Type:* draft

*Dependencies:* –

–

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**[Executables](#page-6-2).** d

*Type:* valid

*Dependencies:* –

*Supporting Material:*

10 of 19

*Description:* [Execution Management](#page-5-0) shall support self-initiated graceful shutdown of

*Use Case:* The process of an [Executable](#page-6-2) instance is finished and shuts down itself.

<span id="page-10-1"></span>**[RS\_EM\_00013]**{DRAFT} **[Execution Management](#page-5-0) shall support configurable**

Managament to, for example, restart the [Process](#page-4-2).

[Process](#page-4-2) exceeds pre-defined limits.

*Use Case:* Support PHM in recovering to a known good state when resource usage of a

<span id="page-10-0"></span>**[RS\_EM\_00100] [Execution Management](#page-5-0) shall support the ordered startup and**

*Description:* [Execution Management](#page-5-0) shall support the ordered startup and shutdown of

5

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

Self-initiated graceful shutdown enables a [Process](#page-4-2) to free allocated dedicated

[Execution Management](#page-5-0) shall support recovery actions (e.g. [Application](#page-6-5), [Executable](#page-6-2) or [Machine](#page-6-3) restart, degradation) in case an [Executable](#page-6-2) deviates from normal behavior. The recovery action shall be configurable in the

The integrator defines how a [Process](#page-4-2) should be recovered after deviation from normal behaviour. When such deviation is detected by Platform Health Monitor (PHM) that functional cluster requires support from Execution

[Machine](#page-6-3)/vehicle. Self-initiated [Process](#page-4-2) shutdown is, by definition, only be

resources and inform other interacting entities about its shutdown (e.g.

de-registering a service) to create a consistent state within the

*Type:* valid

*Dependencies:* –

**recovery actions.** d

*Dependencies:* –

*Description:*

*Rationale:*

*Supporting Material:*

11 of 19

*Type:* draft

*Rationale:*

*Supporting Material:*

[Processes](#page-4-2).

–

c*[\(RS\\_Main\\_00002,](#page-14-3) [RS\\_Main\\_00049\)](#page-15-1)*

–

c*[\(RS\\_Main\\_00010,](#page-15-0) [RS\\_Main\\_00012\)](#page-15-8)*

**shutdown of [Processes](#page-4-2).** d

*Type:* valid

initiated by the [Process](#page-4-2) itself.

[Execution Manifest](#page-5-4).

[Executable](#page-6-2) instances.

4

*Use Case:* An [Executable](#page-6-2) needs a specific functional cluster to be up and running

<span id="page-11-1"></span>**[RS\_EM\_00050]**{DRAFT} **[Execution Management](#page-5-0) shall perform [Machine](#page-6-3)-wide**

*Description:* [Execution Management](#page-5-0) shall provide an API for a [Process](#page-4-2) to register its activities for being able to coordinate their execution.

necessary [Machine](#page-6-3)-wide view for the coordination.

<span id="page-11-2"></span>**[RS\_EM\_00051]**{DRAFT} **[Execution Management](#page-5-0) shall provide APIs to the**

*Description:* [Execution Management](#page-5-0) shall provide an API for configuring the trigger

*Rationale:* [Execution Management](#page-5-0) shall have the information when to schedule the

5

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

**[Process](#page-4-2) for configuring external trigger conditions for its activities.** d

conditions of registered activities.

Usage of computation resources within the running [Processes](#page-4-2) shall be managed in the [Machine](#page-6-3) to ensure that activities can be coordinated across [Processes](#page-4-2). Registration enables [Execution Management](#page-5-0) to form the

*Rationale:* Coordinated scheduling of activities across [Executables](#page-6-2).

c*[\(RS\\_Main\\_00002,](#page-14-3) [RS\\_Main\\_00049,](#page-15-1) [RS\\_Main\\_00340,](#page-16-2) [RS\\_Main\\_00460\)](#page-17-3)*

and stopped in an arbitrary order.

before it can be started.

–

**coordination of [Processes](#page-4-2).** d

–

activities.

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00460\)](#page-17-3)*

*Type:* draft

*Dependencies:* –

12 of 19

Ensure that startup and shutdown dependencies between [Executable](#page-6-2) instances are respected, if an execution dependency is specified in the [Execution Manifest](#page-5-4) of an [Executable](#page-6-2) instance. If no execution

dependency is specified between [Executable](#page-6-2) instances, they can be started

*Rationale:*

*Supporting Material:*

<span id="page-11-0"></span>**4.2.2 Execution**

*Dependencies:* –

4

<span id="page-12-2"></span>**[RS\_EM\_00052]**{DRAFT} **[Execution Management](#page-5-0) shall provide APIs to the**

*Description:* [Execution Management](#page-5-0) shall provide an API for configuring the cyclic

*Rationale:* [Execution Management](#page-5-0) shall have the information when to schedule the

<span id="page-12-1"></span>**[RS\_EM\_00053]**{DRAFT} **[Execution Management](#page-5-0) shall provide APIs to the**

High ASIL systems require safety mechanism like software lockstep to be implemented on non-automotive grade microprocessors. The redundant

execution shall guarantee deterministic, i.e. reproducible results.

<span id="page-12-0"></span>**[RS\_EM\_00111]**{DRAFT} **[Execution Management](#page-5-0) shall assist identification of**

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

**[Process](#page-4-2) to support deterministic redundant execution of [Processes](#page-4-2).** d

*Description:* [Execution Management](#page-5-0) shall provide APIs to support deterministic

*Use Case:* Redundant execution of activities to implement software lockstep

redundant execution of [Processes](#page-4-2).

*Use Case:* Execution on data receipt, sequencing of activity execution.

**[Process](#page-4-2) for configuring cyclic triggering of its activities.** d

triggering of registered activities.

*Supporting Material:*

–

c*[\(RS\\_Main\\_00050,](#page-15-6) [RS\\_Main\\_00060\)](#page-15-9)*

activities.

*Use Case:* Cyclic execution of activities

–

c*[\(RS\\_Main\\_00050,](#page-15-6) [RS\\_Main\\_00340\)](#page-16-2)*

–

c*[\(RS\\_Main\\_00010,](#page-15-0) [RS\\_Main\\_00501\)](#page-17-2)*

**[Processes](#page-4-2) during [Machine](#page-6-3) runtime.** d

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

13 of 19

[Adaptive Applications](#page-6-10) shall be identifiable, for example by [Identity](#page-5-6) [and Access Management](#page-5-6), during runtime so that access restrictions can be enforced. [Execution Management](#page-5-0) spawns runtime processes based on [Execution Manifest](#page-5-4). [Execution Management](#page-5-0) is qualified to assist [AUTOSAR Adaptive Platform](#page-6-4) software, such as [Identity and Access](#page-5-6)

[Adaptive Applications](#page-6-10) shall be identifiable by [Identity and Access](#page-5-6) [Management](#page-5-6) on the basis of their runtime representation as spawned by

App A requests access on [Service Interface](#page-6-12). [Identity and Access](#page-5-6) [Management](#page-5-6) is able to retrieve runtime information of App A, e.g. POSIX pid or cryptographic token. [Execution Management](#page-5-0) assists [Identity and](#page-5-6) [Access Management](#page-5-6) by resolving this runtime information to the [Adaptive](#page-6-10)

<span id="page-13-2"></span>**[RS\_EM\_00101]**{DRAFT} **[Execution Management](#page-5-0) shall support [State Man-](#page-5-7)**

*Description:* [Execution Management](#page-5-0) shall provide an interface to [State Management](#page-5-7) to request a change in [Function Group State](#page-5-2).

*Use Case:* Provide a mechanism to define modes of operation of the [Machine](#page-6-3).

<span id="page-13-1"></span>**[RS\_EM\_00103] [Execution Management](#page-5-0) shall support [Process](#page-4-2) lifecycle man-**

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

To support the starting and stopping of [Processes](#page-4-2) based on declared

an interface to request [Function Group State](#page-5-2) (including [Machine](#page-5-8) [State](#page-5-8)) changes by the [State Management](#page-5-7) fuctional cluster. In response to state change requests, [Execution Management](#page-5-0) ensures that only the required set of [Application](#page-6-5) [Processes](#page-4-2) are running in any given operation conditions and therefore platform resources are saved for relevant [Processes](#page-4-2).

[Function Group State](#page-5-2) dependencies, [Execution Management](#page-5-0) provides

[Management](#page-5-6), by providing information about the link between runtime

representation and modelled [Process](#page-4-2).

[Execution Management](#page-5-0).

[Application](#page-6-10).

c*[\(RS\\_Main\\_00170,](#page-15-4) [RS\\_Main\\_00514,](#page-17-1) [RS\\_Main\\_00420\)](#page-17-0)*

–

<span id="page-13-0"></span>**4.2.3 State Management**

**[agement](#page-5-7) functionality.** d

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00460\)](#page-17-3)*

–

*Rationale:*

*Supporting Material:*

**agement.** d

14 of 19

*Type:* draft

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

The lifecycle of a [Process](#page-4-2) consists of its initialization, running and terminating (shutdown) phases. As well as supporting transitions between these phases of the [Process](#page-4-2) lifecycle, [Execution Management](#page-5-0) should ensure that phases, e.g. the startup and shutdown, of [Processes](#page-4-2) can be coordinated between groups of [Processes](#page-4-2) which shall run in the same [Machine State](#page-5-8) or [Function Group State](#page-5-2). Coordination and tracking of lifecycle phases enables [Execution Management](#page-5-0) to ensure that [Executable](#page-6-2)'s [Processes](#page-4-2) are fully established and running before other [Processes](#page-4-2) which depend on

[Management](#page-5-0) to ensure that Executable [Processes](#page-4-2) are fully established and

Coordination and tracking of lifecycle phases enables [Execution](#page-5-0)

running before other executable [Processes](#page-4-2) which depend on their

their functionality can be started.

c*[\(RS\\_Main\\_00049,](#page-15-1) [RS\\_Main\\_00050,](#page-15-6) [RS\\_Main\\_00106,](#page-15-5) [RS\\_Main\\_00460\)](#page-17-3)*

Support for Diagnostics is handled by [State Management](#page-5-7) and therefore the require-

The following tables reference the requirements specified in [\[6\]](#page-18-7) and links to the fulfill-

Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document. Likewise, an entry of [\[RS\\_EM\\_NA\]](#page-18-8) indicates that the source requirement has been evaluated as "not appli-

— AUTOSAR CONFIDENTIAL —

[\[RS\\_EM\\_00005\]](#page-8-0) [\[RS\\_EM\\_00010\]](#page-9-0) [\[RS\\_EM\\_00011\]](#page-9-1) [\[RS\\_EM\\_00100\]](#page-10-0)

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

functionality can be started.

*Type:* valid

*Description:*

*Rationale:*

*Use Case: Supporting Material:*

None.

ment of these.

15 of 19

*Dependencies:* –

–

<span id="page-14-0"></span>**4.2.4 Support for Diagnostics**

ments are replaced by the ones from [\[5\]](#page-18-6).

<span id="page-14-2"></span>**5 Requirements Tracing**

cable" to [Execution Management](#page-5-0).

<span id="page-14-3"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a

platforms

**Requirement Description Satisfied by**

software platform for high performance computing

<span id="page-14-1"></span>**4.3 Non-Functional Requirements**

[\[RS\\_EM\\_00002\]](#page-7-3) [\[RS\\_EM\\_00005\]](#page-8-0) [\[RS\\_EM\\_00008\]](#page-8-1) [\[RS\\_EM\\_00009\]](#page-9-2) [\[RS\\_EM\\_00013\]](#page-10-1) [\[RS\\_EM\\_00053\]](#page-12-1)

[\[RS\\_EM\\_00002\]](#page-7-3) [\[RS\\_EM\\_00009\]](#page-9-2) [\[RS\\_EM\\_00010\]](#page-9-0) [\[RS\\_EM\\_00011\]](#page-9-1) [\[RS\\_EM\\_00100\]](#page-10-0) [\[RS\\_EM\\_00103\]](#page-13-1)

[\[RS\\_EM\\_00008\]](#page-8-1) [\[RS\\_EM\\_00051\]](#page-11-2) [\[RS\\_EM\\_00052\]](#page-12-2) [\[RS\\_EM\\_00103\]](#page-13-1)

[\[RS\\_EM\\_00005\]](#page-8-0) [\[RS\\_EM\\_00008\]](#page-8-1) [\[RS\\_EM\\_00010\]](#page-9-0) [\[RS\\_EM\\_00103\]](#page-13-1)

[\[RS\\_EM\\_00002\]](#page-7-3) [\[RS\\_EM\\_00005\]](#page-8-0) [\[RS\\_EM\\_00008\]](#page-8-1) [\[RS\\_EM\\_00009\]](#page-9-2)

[\[RS\\_EM\\_00014\]](#page-7-0) [\[RS\\_EM\\_00111\]](#page-12-0)

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

[\[RS\\_EM\\_00009\]](#page-9-2)

[\[RS\\_EM\\_00013\]](#page-10-1)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_00051\]](#page-11-2)

[\[RS\\_EM\\_00002\]](#page-7-3)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

<span id="page-15-0"></span>**[RS\_Main\_00010]** AUTOSAR shall support the

<span id="page-15-7"></span>**[RS\_Main\_00011]** AUTOSAR shall support the

<span id="page-15-8"></span>**[RS\_Main\_00012]** AUTOSAR shall provide a

systems

systems

executed SW

control flows

Applications

<span id="page-15-2"></span>**[RS\_Main\_00080]** AUTOSAR shall provide means

foundation

<span id="page-15-12"></span>**[RS\_Main\_00140]** AUTOSAR shall provide network

<span id="page-15-3"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-15-14"></span>**[RS\_Main\_00161]** AUTOSAR shall provide a

<span id="page-15-13"></span>**[RS\_Main\_00160]** AUTOSAR shall provide means

<span id="page-15-4"></span>**[RS\_Main\_00170]** AUTOSAR shall provide secure

services

16 of 19

entire system

<span id="page-15-5"></span>**[RS\_Main\_00106]** AUTOSAR shall provide the

<span id="page-15-10"></span>**[RS\_Main\_00026]** AUTOSAR shall support high

<span id="page-15-11"></span>**[RS\_Main\_00030]** AUTOSAR shall support

<span id="page-15-1"></span>**[RS\_Main\_00049]** AUTOSAR shall provide an

<span id="page-15-6"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an

<span id="page-15-9"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a

development of safety related

development of reliable systems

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

unified way to describe software systems deployed to Adaptive and / or Classic platforms

— AUTOSAR CONFIDENTIAL —

[\[RS\\_EM\\_00014\]](#page-7-0)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_00100\]](#page-10-0)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

[\[RS\\_EM\\_00002\]](#page-7-3) [\[RS\\_EM\\_00008\]](#page-8-1)

[\[RS\\_EM\\_00005\]](#page-8-0) [\[RS\\_EM\\_00052\]](#page-12-2)

<span id="page-16-1"></span>**[RS\_Main\_00180]** AUTOSAR shall provide

<span id="page-16-3"></span>**[RS\_Main\_00190]** AUTOSAR shall support

<span id="page-16-4"></span>**[RS\_Main\_00230]** AUTOSAR shall support network

<span id="page-16-5"></span>**[RS\_Main\_00250]** AUTOSAR methodology shall

<span id="page-16-7"></span>**[RS\_Main\_00261]** AUTOSAR shall provide means for calibration

new releases

<span id="page-16-6"></span>**[RS\_Main\_00260]** AUTOSAR shall provide

<span id="page-16-8"></span>**[RS\_Main\_00270]** AUTOSAR shall provide

<span id="page-16-9"></span>**[RS\_Main\_00280]** AUTOSAR shall support

<span id="page-16-10"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data

groups

groups

<span id="page-16-0"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats

analysis

<span id="page-16-14"></span>**[RS\_Main\_00360]** AUTOSAR shall support variant management

optimization

<span id="page-16-15"></span>**[RS\_Main\_00410]** AUTOSAR shall provide

17 of 19

<span id="page-16-13"></span>**[RS\_Main\_00350]** AUTOSAR specifications shall

<span id="page-16-2"></span>**[RS\_Main\_00340]** AUTOSAR shall support the

design methods

<span id="page-16-12"></span>**[RS\_Main\_00310]** AUTOSAR shall support

<span id="page-16-11"></span>**[RS\_Main\_00301]** AUTOSAR shall specify profiles

mechanisms to protect

development process

roles and activities

services purposes

diagnostics means during runtime, for production and

mitigation strategies towards

exchange formats to support work-share in large inter and intra company development

for data exchange to support work-share in large inter- and intra-company development

hierarchical Application Software

to specify system development

continuous timing requirement

demonstrate the achievement of

— AUTOSAR CONFIDENTIAL —

be analyzable and support according methods to

safety related properties

specifications for routines commonly used by Application Software to support sharing and

standardized automotive communication protocols

intellectual property in a shared

standardized interoperability with non-AUTOSAR software

topologies including gateways

provide a predefinition of typical

[\[RS\\_EM\\_00002\]](#page-7-3) [\[RS\\_EM\\_00111\]](#page-12-0)

[\[RS\\_EM\\_00050\]](#page-11-1) [\[RS\\_EM\\_00100\]](#page-10-0) [\[RS\\_EM\\_00101\]](#page-13-2) [\[RS\\_EM\\_00103\]](#page-13-1)

[\[RS\\_EM\\_00008\]](#page-8-1) [\[RS\\_EM\\_00010\]](#page-9-0)

[\[RS\\_EM\\_00014\]](#page-7-0) [\[RS\\_EM\\_00111\]](#page-12-0)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_00053\]](#page-12-1)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

<span id="page-17-0"></span>**[RS\_Main\_00420]** AUTOSAR shall use established

<span id="page-17-5"></span>**[RS\_Main\_00440]** AUTOSAR shall standardize

<span id="page-17-6"></span>**[RS\_Main\_00445]** AUTOSAR shall standardize

<span id="page-17-3"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize

and SW

<span id="page-17-7"></span>**[RS\_Main\_00480]** AUTOSAR shall support the test

<span id="page-17-8"></span>**[RS\_Main\_00490]** AUTOSAR processes shall be

<span id="page-17-9"></span>**[RS\_Main\_00491]** AUTOSAR shall provide means for logging

<span id="page-17-10"></span>**[RS\_Main\_00500]** AUTOSAR shall provide naming conventions

<span id="page-17-11"></span>**[RS\_Main\_00503]** AUTOSAR shall support change

description

virtualization

<span id="page-17-13"></span>**[RS\_Main\_00510]** AUTOSAR shall support secure

<span id="page-17-2"></span>**[RS\_Main\_00501]** AUTOSAR shall support

<span id="page-17-12"></span>**[RS\_Main\_00507]** AUTOSAR shall reflect the

<span id="page-17-14"></span>**[RS\_Main\_00511]** AUTOSAR shall support

<span id="page-17-15"></span>**[RS\_Main\_00513]** AUTOSAR shall support

<span id="page-17-1"></span>**[RS\_Main\_00514]** AUTOSAR shall support the

<span id="page-17-4"></span>**[RS\_Main\_00650]** AUTOSAR shall support up -

software

<span id="page-17-16"></span>**[RS\_Main\_01001]** AUTOSAR shall support intra

<span id="page-17-17"></span>**[RS\_Main\_01002]** AUTOSAR shall support

<span id="page-17-18"></span>**[RS\_Main\_01003]** AUTOSAR shall support

<span id="page-17-19"></span>**[RS\_Main\_01004]** AUTOSAR shall support

<span id="page-17-20"></span>**[RS\_Main\_01005]** AUTOSAR shall establish

18 of 19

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

— AUTOSAR CONFIDENTIAL —

and download of data and

ECU communication

communication

dynamically

communication paths

software standards and

consolidate de-facto standards for basic software functionality

access to non-volatile memory

access to crypto-specific HW

methods to organize mode management on Application, ECU and System level

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

[\[RS\\_EM\\_NA\]](#page-18-8)

<span id="page-18-11"></span>**[RS\_Main\_01007]** AUTOSAR communication shall

<span id="page-18-12"></span>**[RS\_Main\_01008]** AUTOSAR shall provide secure

entities

<span id="page-18-9"></span>**[RS\_Main\_01026]** AUTOSAR shall support tracing

onboard

*[RS\\_Main\\_01005,](#page-17-20) [RS\\_Main\\_01007,](#page-18-11) [RS\\_Main\\_01008\)](#page-18-12)*

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_ManifestSpecification

http://www.ietf.org/rfc/rfc2119.txt

<span id="page-18-6"></span>[5] Requirements of State Management AUTOSAR\_RS\_StateManagement

AUTOSAR\_TR\_Glossary

<span id="page-18-5"></span>[4] Specification of Manifest

<span id="page-18-7"></span>[6] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-18-3"></span>[2] Key words for use in RFCs to Indicate Requirement Levels

<span id="page-18-1"></span>**6 References**

<span id="page-18-4"></span>[3] Glossary

19 of 19

<span id="page-18-2"></span>[1] Standardization Template

<span id="page-18-10"></span>**[RS\_Main\_01025]** AUTOSAR shall support

<span id="page-18-0"></span>**5.1 Not applicable requirements**

communication

target and onboard

assure quality of service on

communication with off-board

debugging of software on the

and profiling on the target and

<span id="page-18-8"></span>**[RS\_EM\_NA]**{DRAFT} dThese requirements are not applicable as they are not within the scope of this release.c*[\(RS\\_Main\\_01026,](#page-18-9) [RS\\_Main\\_01025,](#page-18-10) [RS\\_Main\\_00650,](#page-17-4) [RS\\_-](#page-15-10) [Main\\_00026,](#page-15-10) [RS\\_Main\\_00030,](#page-15-11) [RS\\_Main\\_00140,](#page-15-12) [RS\\_Main\\_00160,](#page-15-13) [RS\\_Main\\_00161,](#page-15-14) [RS\\_Main\\_00190,](#page-16-3) [RS\\_Main\\_00230,](#page-16-4) [RS\\_Main\\_00250,](#page-16-5) [RS\\_Main\\_00260,](#page-16-6) [RS\\_Main\\_-](#page-16-7) [00261,](#page-16-7) [RS\\_Main\\_00270,](#page-16-8) [RS\\_Main\\_00280,](#page-16-9) [RS\\_Main\\_00300,](#page-16-10) [RS\\_Main\\_00301,](#page-16-11) [RS\\_-](#page-16-12) [Main\\_00310,](#page-16-12) [RS\\_Main\\_00350,](#page-16-13) [RS\\_Main\\_00360,](#page-16-14) [RS\\_Main\\_00410,](#page-16-15) [RS\\_Main\\_00440,](#page-17-5) [RS\\_Main\\_00445,](#page-17-6) [RS\\_Main\\_00480,](#page-17-7) [RS\\_Main\\_00490,](#page-17-8) [RS\\_Main\\_00491,](#page-17-9) [RS\\_Main\\_-](#page-17-10) [00500,](#page-17-10) [RS\\_Main\\_00503,](#page-17-11) [RS\\_Main\\_00507,](#page-17-12) [RS\\_Main\\_00510,](#page-17-13) [RS\\_Main\\_00511,](#page-17-14) [RS\\_-](#page-17-15) [Main\\_00513,](#page-17-15) [RS\\_Main\\_01001,](#page-17-16) [RS\\_Main\\_01002,](#page-17-17) [RS\\_Main\\_01003,](#page-17-18) [RS\\_Main\\_01004,](#page-17-19)*

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement