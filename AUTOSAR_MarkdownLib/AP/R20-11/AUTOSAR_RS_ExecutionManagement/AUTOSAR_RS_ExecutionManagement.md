**Document Title** Requirements on Execution

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 720

Management

**Document Change History**

• Added: RS\_EM\_00150

RS\_EM\_00103

RS\_EM\_00010

RS\_EM\_00111.

up

1 of 20 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

• Initial release

Final to published

• Updated: RS\_EM\_00009 and

• Updated: RS\_EM\_00008 and

• Removed: RS\_EM\_00003,

• Added: [\[RS\\_EM\\_00014\]](#page-8-0).

• Removed: RS\_EM\_00006,

RS\_EM\_00004, RS\_EM\_00110 and

RS\_EM\_00007 and RS\_EM\_00012 • Minor changes and document clean

• Minor changes, document clean up

• Changed Document Status from

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 20 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of this document](#page-3-0) 4

[2 Conventions to be used](#page-3-1) 4

[3 Acronyms and abbreviations](#page-4-1) 5

[4 Requirements Specification](#page-6-0) 7

[5 Requirements Tracing](#page-15-2) 16

[6 References](#page-19-1) 20

3 of 20 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

[5.1 Not applicable requirements](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . 20

[4.1 Functional Overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Functional Requirements](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2.1 Startup and Shutdown of Applications](#page-7-1) . . . . . . . . . . . . . 8 [4.2.2 Execution](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.3 State Management](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2.4 Error Handling](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.2.5 Support for Diagnostics](#page-15-0) . . . . . . . . . . . . . . . . . . . . . 16 [4.3 Non-Functional Requirements](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . 16

[2.1 Requirements Guidelines](#page-3-2) . . . . . . . . . . . . . . . . . . . . . . . . . 4 [2.1.1 Requirements quality](#page-3-3) . . . . . . . . . . . . . . . . . . . . . . 4 [2.1.2 Requirements identification](#page-3-4) . . . . . . . . . . . . . . . . . . . 4 [2.1.3 Requirements status](#page-4-0) . . . . . . . . . . . . . . . . . . . . . . . 5

**Table of Contents**

<span id="page-3-0"></span>**1 Scope of this document**

<span id="page-3-1"></span>**2 Conventions to be used**

<span id="page-3-2"></span>**2.1 Requirements Guidelines**

<span id="page-3-4"></span>**2.1.2 Requirements identification**

document are to be interpreted as follows, based on [\[2\]](#page-19-3).

an absolute requirement of the specification.

<span id="page-3-3"></span>**2.1.1 Requirements quality**

force of these words.

the specification.

different course.

police applications platform wide.

Traceability.

for Traceability.

This document specifies requirements of the AUTOSAR Adaptive Platform on the Execution Management. The motivation is to provide a standardized way to start, stop and

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-19-2), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-19-2), chapter Support

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

4 of 20 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

The following requirements are described within this document but not otherwise con-

The functionality described above is subject to modification and will be considered for

All technical terms used throughout this document – except the ones listed here – can

A [process](#page-4-2) refers to the OS concept of a running process. **Attention:** [process](#page-4-2) is **not equal** to [Modelled Process](#page-4-3) (see below). Hence each [Modelled Process](#page-4-3) has at some time a related (OS) process but a process may not always have a related

be found in the official [\[3\]](#page-19-4) AUTOSAR Glossary or [\[4\]](#page-19-5) TPS Manifest Specification.

[Modelled Process](#page-4-3).

<span id="page-4-3"></span>Modelled Process A Modelled Process is an instance of an [Executable](#page-6-2) to be executed on a [Machine](#page-6-3).

5 of 20 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

this label.

provides.)

<span id="page-4-2"></span>process

<span id="page-4-0"></span>**2.1.3 Requirements status**

sidered in this release:

another vendor may omit the same item.

• [\[RS\\_EM\\_00050\]](#page-11-1) – System-wide coordination

• [\[RS\\_EM\\_00051\]](#page-11-2) – External trigger conditions

• [\[RS\\_EM\\_00111\]](#page-12-0) – Identification of Processes

• [\[RS\\_EM\\_00014\]](#page-8-0) – Trusted Platform.

inclusion in a future release of this document.

**Term Description**

<span id="page-4-1"></span>**3 Acronyms and abbreviations**

ured to define a sequence for starting and terminating them.

[tive Platform](#page-6-4) and [Adaptive Applications](#page-6-5).

are active on the platform at any given time.

The element of the [AUTOSAR Adaptive Platform](#page-6-4) responsible for the ordered startup and shutdown of the [AUTOSAR Adap-](#page-6-4)

The element defining modes of operation for [AUTOSAR Adap](#page-6-4)[tive Platform](#page-6-4). It allows flexible definition of functions which

A [Adaptive Platform Service](#page-6-6) within the [AUTOSAR Adap-](#page-6-4)

A [Function Group](#page-5-0) is a set of coherent [Modelled Pro](#page-4-3)[cesses](#page-4-3), which need to be controlled consistently. Depending on the state of the [Function Group](#page-5-0), [processes](#page-4-2) (related to

[processes](#page-4-2) can belong to more than one [Function Group](#page-5-1)

"MachineFG" is a [Function Group](#page-5-0) with a predefined name, which is mainly used to control [Machine](#page-6-3) lifecycle and [pro](#page-4-2)[cesses](#page-4-2) of platform level [Applications](#page-6-7). Other [Function](#page-5-0) [Groups](#page-5-0) are sort of general purpose tools used (for example) to

The element of [State Management](#page-5-2) that characterizes the current status of a set of (functionally coherent) user-level [Appli-](#page-6-7)

The set of [Function Groups](#page-5-0) and their [Function Group](#page-5-1) [States](#page-5-1) is machine specific and are configured in [Machine](#page-5-3)

A state of [Function Group](#page-5-0) "MachineFG" with some predefined states (Startup/Shutdown/Restart). This can term can refer to the current state ("The Machine State is ..."), to a specific state ("In Machine State Startup ..."), or to a set of states ("In Machine

[Manifest](#page-6-10) file to configure execution of an [Adaptive Appli](#page-6-5)[cation](#page-6-5). An [Execution Manifest](#page-5-4) is created at integration time and deployed onto a [Machine](#page-6-3) together with the [Exe](#page-6-2)[cutable](#page-6-2) to which it is attached. It supports the integration of the [Executable](#page-6-2) code and describes the configuration properties (startup parameters, resource group assignment etc.) of each

[Manifest](#page-6-10) file to configure a [Machine](#page-6-3). The [Machine Man](#page-5-3)[ifest](#page-5-3) holds all configuration information which cannot be as-

are reproducible, assuming a given initial internal state.

[process](#page-4-2), i.e. started instance of that [Executable](#page-6-2).

and for providing an interface to hardware resources.

by [Adaptive Applications](#page-6-5) running in the group.

signed to a specific [Executable](#page-6-2) or [process](#page-4-2).

the [Modelled Processes](#page-4-3)) are started or terminated.

[State](#page-5-1) (but at exactly one [Function Group](#page-5-0)).

control [processes](#page-4-2) of user level [Applications](#page-6-7).

<span id="page-5-6"></span>Execution Dependency Dependencies between [Executable](#page-6-2) instances can be config-

[tive Platform](#page-6-4)

[cations](#page-6-7).

[Manifest](#page-5-3).

a given deadline.

Full Determinism Combination of Time and Data Determinism.

[Foundation](#page-6-9)

States Startup or Shutdown ..."). Time Determinism The results of a calculation are guaranteed to be available before

Data Determinism The results of a calculation only depend on the input data and

Communication Management <sup>A</sup> [Functional Cluster](#page-6-8) within the [Adaptive Platform](#page-6-9)

<span id="page-5-7"></span>Operating System Software responsible for managing [processes](#page-4-2) on a [Machine](#page-6-3)

ResourceGroup Configuration element to enable restrictions on resources uses

6 of 20 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

<span id="page-5-5"></span>Execution Management

<span id="page-5-8"></span>Identity and Access Manage-

<span id="page-5-2"></span>State Management

ment (IAM)

<span id="page-5-0"></span>Function Group

<span id="page-5-1"></span>Function Group State

<span id="page-5-9"></span>Machine State

<span id="page-5-4"></span>Execution Manifest

<span id="page-5-3"></span>Machine Manifest

[Adaptive Application](#page-6-5) interface to [Execution Manage](#page-5-5)[ment](#page-5-5) to support control of the process-internal cycle, a deterministic worker pool, activation time stamps and random numbers.

An execution platform supporting a continuous chain of trust from boot through to application supporting authentication (that all code executed is from the claimed source) and integrity validation (that prevents tampered code/data from being executed).

ExecutionClient [Adaptive Application](#page-6-5) interface to [Execution Manage-](#page-5-5)

Platform Health Management <sup>A</sup> [Functional Cluster](#page-6-8) within the [Adaptive Platform](#page-6-9)

Recovery Action Actions defined by the integrator to control [Adaptive Appli](#page-6-5)[cation](#page-6-5) error recovery.

Service Instance Manifest [Manifest](#page-6-10) file to configure [Service](#page-6-11) usage of an [Adaptive](#page-6-5)

**Table 3.1: Technical Terms**

The following technical terms used throughout this document are defined in the official [\[3\]](#page-19-4) AUTOSAR Glossary or [\[4\]](#page-19-5) TPS Manifest Specification – they are repeated here for

**Table 3.2: Glossary-defined Technical Terms**

The AUTOSAR Adaptive Platform provides services to influence the lifecycle of [Applications](#page-6-7) based on configuration. This document therefore includes requirements that determine the facilities provided by [Execution Management](#page-5-5) to affect the machine-wide startup, shutdown and restart of an [Application](#page-6-7) based on configura-

7 of 20 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

[ment](#page-5-5).

Process State Lifecycle state of a [Modelled Process](#page-4-3)

[Foundation](#page-6-9)

[Application](#page-6-5).

DeterministicClient

Trusted Platform

tracing purposes.

**Term Description**

<span id="page-6-12"></span><span id="page-6-11"></span><span id="page-6-0"></span>**4 Requirements Specification**

<span id="page-6-1"></span>**4.1 Functional Overview**

tion.

<span id="page-6-10"></span><span id="page-6-9"></span><span id="page-6-8"></span><span id="page-6-7"></span><span id="page-6-6"></span><span id="page-6-5"></span><span id="page-6-4"></span><span id="page-6-3"></span><span id="page-6-2"></span>Adaptive Application see [\[3\]](#page-19-4) AUTOSAR Glossary Application see [\[3\]](#page-19-4) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[3\]](#page-19-4) AUTOSAR Glossary Adaptive Platform Foundation see [\[3\]](#page-19-4) AUTOSAR Glossary Manifest see [\[3\]](#page-19-4) AUTOSAR Glossary Executable see [\[3\]](#page-19-4) AUTOSAR Glossary Functional Cluster see [\[3\]](#page-19-4) AUTOSAR Glossary Adaptive Platform Service see [\[3\]](#page-19-4) AUTOSAR Glossary Machine see [\[3\]](#page-19-4) AUTOSAR Glossary Service see [\[3\]](#page-19-4) AUTOSAR Glossary Service Interface see [\[3\]](#page-19-4) AUTOSAR Glossary Service Discovery see [\[3\]](#page-19-4) AUTOSAR Glossary

[Execution Management](#page-5-5) is responsible for all aspects of platform lifecycle manage-

• Required process hierarchy of started services, e.g., init and its child process.

• Provision of process isolation with each instance of an [Executable](#page-6-2) managed

**–** Loading [Executable](#page-6-2) based on a defined [Execution Dependency](#page-5-6).

**–** description and semantics of access control in manifest files

This section describes all requirements driving the work to define [Execution Man-](#page-5-5)

<span id="page-7-2"></span>**[RS\_EM\_00002]**{DRAFT} **[Execution Management](#page-5-5) shall set-up one process for**

5

8 of 20 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

For each instance of an [Executable](#page-6-2), [Execution Management](#page-5-5) shall allocate one POSIX process. Furthermore process specific properties (like priority, scheduling policy and access rights) shall be assigned based on the

**–** Conditions for the execution of [Applications](#page-6-7)

**–** Specific requirements until starting an [Executable](#page-6-2) main function (i.e. entry

**–** [Execution Management](#page-5-5) is the initial ("boot") process of the operating sys-

**–** after booting. The boot process in this case corresponds to machine init

ment and application lifecycle management, including:

• Startup and shutdown of [Applications](#page-6-7).

• Privileges and use of access control

<span id="page-7-0"></span>**4.2 Functional Requirements**

<span id="page-7-1"></span>**4.2.1 Startup and Shutdown of Applications**

**the execution of each [Modelled Process](#page-4-3).** d

[Execution Manifest](#page-5-4).

• [Machine](#page-6-3) startup and shutdown.

tem.

process.

as a single process.

point)

• State management

[agement](#page-5-5) functionality.

*Type:* draft

*Description:*

4

c*[\(RS\\_Main\\_00010,](#page-15-3) [RS\\_Main\\_00049,](#page-15-4) [RS\\_Main\\_00080,](#page-16-0) [RS\\_Main\\_00320,](#page-17-0) [RS\\_Main\\_-](#page-16-1)*

<span id="page-8-0"></span>**[RS\_EM\_00014]**{DRAFT} **[Execution Management](#page-5-5) shall support a Trusted Plat-**

*Use Case:* Verify the integrity and authenticity of software deployed on [AUTOSAR](#page-6-4)

**tion of OS resource budgets for [process](#page-4-2) and groups of [processes](#page-4-2).** d

single [process](#page-4-2) and groups of [processs](#page-4-2).

<span id="page-8-1"></span>**[RS\_EM\_00005]**{DRAFT} **[Execution Management](#page-5-5) shall support the configura-**

*Use Case:* Like cgroups (based on containers which contain one or more processes) and

c*[\(RS\\_Main\\_00002,](#page-15-5) [RS\\_Main\\_00010,](#page-15-3) [RS\\_Main\\_00106,](#page-16-4) [RS\\_Main\\_00340,](#page-17-2) [RS\\_Main\\_-](#page-16-1)*

9 of 20 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

Based on the [Execution Manifest](#page-5-4), [Execution Management](#page-5-5) shall allocate OS resources to the [process](#page-4-2). The allocation shall be possible for

[Execution Management](#page-5-5) shall ensure that integrity and authenticity are checked for all [Executables](#page-6-2) and their corresponding [Execution](#page-5-5)

[Management](#page-5-5) meta-data (i.e. processed Machine and Execution Manifests), and shall only allow starting [Executables](#page-6-2) that passed validation check.

[Execution Management](#page-5-5) takes over the responsibility from [Operating](#page-5-7) [System](#page-5-7) and/or boot loader for [AUTOSAR Adaptive Platform](#page-6-4) startup and hence for keeping the platform trusted. After the boot process has finished, [Execution Management](#page-5-5) is the only [AUTOSAR Adaptive Platform](#page-6-4) entity allowed to start [Executables](#page-6-2) and therefore responsible for the continuation of

*Rationale:* Isolation of [Executable](#page-6-2) instances from each other.

*Use Case:* Safety and security related [Applications](#page-6-7) require isolation.

*Dependencies:* –

*Type:* draft

–

*[00150,](#page-16-1) [RS\\_Main\\_00420,](#page-17-1) [RS\\_SAF\\_21201\)](#page-19-6)*

platform trust.

–

[Adaptive Platform](#page-6-4).

c*[\(RS\\_Main\\_00170,](#page-16-2) [RS\\_Main\\_00514,](#page-18-0) [RS\\_Main\\_00180\)](#page-16-3)*

*Rationale:* Real-time guarantees shall be defined

ulimit.

–

*Supporting Material:*

**form.** d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*[00150\)](#page-16-1)*

*Dependencies:* –

*Type:* draft

*Dependencies:* –

<span id="page-9-1"></span>**[RS\_EM\_00008]**{DRAFT} **[Execution Management](#page-5-5) shall support the binding of**

[Execution Management](#page-5-5) shall allow the binding of threads to specific set of processor cores based on configuration in the [Execution Manifest](#page-5-4). The

**all threads of a given process to a specified set of processor cores.** d

binding granularity shall be at process level.

*Rationale:* Mechanism to influence load balancing, reaction times, and latencies.

*Use Case:* Assign two parallel threads to two processor cores to achieve true parallelism.

c*[\(RS\\_Main\\_00010,](#page-15-3) [RS\\_Main\\_00050,](#page-15-6) [RS\\_Main\\_00106,](#page-16-4) [RS\\_Main\\_00320,](#page-17-0) [RS\\_Main\\_-](#page-17-3)*

<span id="page-9-2"></span>**[RS\_EM\_00009]**{DRAFT} **[Execution Management](#page-5-5) shall ensure it is the sole en-**

*Description:* [Execution Management](#page-5-5) is responsible for starting child [processes](#page-4-2) and

*Use Case:* Segregation between applications with different safety and/or security

c*[\(RS\\_Main\\_00010,](#page-15-3) [RS\\_Main\\_00011,](#page-15-7) [RS\\_Main\\_00049,](#page-15-4) [RS\\_Main\\_00150,](#page-16-1) [RS\\_SAF\\_-](#page-19-6)*

<span id="page-9-0"></span>**[RS\_EM\_00010] [Execution Management](#page-5-5) shall support multiple instances of**

5

10 of 20 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

[Management](#page-5-5) shall start [processes](#page-4-2).

[Process](#page-4-3) startup configuration.

properties.

–

*Rationale:* Avoid code duplication.

shall prevent such child [processes](#page-4-2) from directly starting other processes.

required isolation of temporal and spatial properties. Only [Execution](#page-5-5)

[Execution Management](#page-5-5) needs full control of starting applications to ensure

It shall be possible to start more than one [Modelled Process](#page-4-3) from a single [Executable](#page-6-2). Instance specific information is described in [Modelled](#page-4-3)

*Type:* draft

*Dependencies:* –

*[00501,](#page-17-3) [RS\\_Main\\_00150\)](#page-16-1)*

**tity starting [processes](#page-4-2).** d

*Type:* draft

*Dependencies:* –

–

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**[Executables](#page-6-2).** d

*Description:*

*Type:* valid

*Dependencies:* –

*[21201\)](#page-19-6)*

4

<span id="page-10-0"></span>**[RS\_EM\_00011] [Execution Management](#page-5-5) shall support self-initiated graceful**

*Description:* [Execution Management](#page-5-5) shall support self-initiated graceful shutdown of

*Use Case:* The process of an [Executable](#page-6-2) instance is finished and shuts down itself.

<span id="page-10-1"></span>**[RS\_EM\_00100] [Execution Management](#page-5-5) shall support the ordered startup and**

*Description:* [Execution Management](#page-5-5) shall support the ordered startup and shutdown of

*Use Case:* An [Executable](#page-6-2) needs a specific functional cluster to be up and running

11 of 20 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

c*[\(RS\\_Main\\_00002,](#page-15-5) [RS\\_Main\\_00049,](#page-15-4) [RS\\_Main\\_00340,](#page-17-2) [RS\\_Main\\_00460\)](#page-17-4)*

Ensure that startup and shutdown dependencies between [Executable](#page-6-2) instances are respected, if an execution dependency is specified in the [Execution Manifest](#page-5-4) of an [Executable](#page-6-2) instance. If no execution

dependency is specified between [Executable](#page-6-2) instances, they can be started

Self-initiated graceful shutdown enables a [process](#page-4-2) to free allocated dedicated

[Machine](#page-6-3)/vehicle. Self-initiated [process](#page-4-2) shutdown is, by definition, only be

resources and inform other interacting entities about its shutdown (e.g.

de-registering a service) to create a consistent state within the

*Use Case:* Redundancy of an [Executable](#page-6-2) by parallel execution of two instances.

c*[\(RS\\_Main\\_00002,](#page-15-5) [RS\\_Main\\_00049,](#page-15-4) [RS\\_Main\\_00106,](#page-16-4) [RS\\_Main\\_00501\)](#page-17-3)*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

–

[processes](#page-4-2).

–

c*[\(RS\\_Main\\_00002,](#page-15-5) [RS\\_Main\\_00049\)](#page-15-4)*

–

**shutdown of [processes](#page-4-2).** d

*Type:* valid

*Dependencies:* –

initiated by the [process](#page-4-2) itself.

[Executable](#page-6-2) instances.

before it can be started.

and stopped in an arbitrary order.

**shutdown of [processes](#page-4-2).** d

*Type:* valid

*Dependencies:* –

<span id="page-11-1"></span>**[RS\_EM\_00050]**{DRAFT} **[Execution Management](#page-5-5) shall perform [Machine](#page-6-3)-wide**

*Description:* [Execution Management](#page-5-5) shall provide an API for a [process](#page-4-2) to register its activities for being able to coordinate their execution.

necessary [Machine](#page-6-3)-wide view for the coordination.

<span id="page-11-2"></span>**[RS\_EM\_00051]**{DRAFT} **[Execution Management](#page-5-5) shall provide APIs to the**

*Description:* [Execution Management](#page-5-5) shall provide an API for configuring the trigger

*Rationale:* [Execution Management](#page-5-5) shall have the information when to schedule the

<span id="page-11-3"></span>**[RS\_EM\_00052]**{DRAFT} **[Execution Management](#page-5-5) shall provide APIs to the**

*Description:* [Execution Management](#page-5-5) shall provide an API for configuring the cyclic

*Rationale:* [Execution Management](#page-5-5) shall have the information when to schedule the

5

12 of 20 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

**[process](#page-4-2) for configuring external trigger conditions for its activities.** d

conditions of registered activities.

**[process](#page-4-2) for configuring cyclic triggering of its activities.** d

triggering of registered activities.

*Use Case:* Execution on data receipt, sequencing of activity execution.

Usage of computation resources within the running [processes](#page-4-2) shall be managed in the [Machine](#page-6-3) to ensure that activities can be coordinated across [processes](#page-4-2). Registration enables [Execution Management](#page-5-5) to form the

*Rationale:* Coordinated scheduling of activities across [Executables](#page-6-2).

<span id="page-11-0"></span>**4.2.2 Execution**

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

*Use Case:*

*Supporting Material:*

**coordination of [processes](#page-4-2).** d

–

c*[\(RS\\_Main\\_00460,](#page-17-4) [RS\\_SAF\\_21202\)](#page-19-7)*

activities.

–

c*[\(RS\\_Main\\_00050,](#page-15-6) [RS\\_Main\\_00060\)](#page-15-8)*

activities.

*Use Case:* Cyclic execution of activities

4

<span id="page-12-1"></span>**[RS\_EM\_00053]**{DRAFT} **[Execution Management](#page-5-5) shall provide APIs to the**

High ASIL systems require safety mechanism like software lockstep to be implemented on non-automotive grade microprocessors. The redundant

execution shall guarantee deterministic, i.e. reproducible results.

<span id="page-12-2"></span>**[RS\_EM\_00113]**{DRAFT} **[Execution Management](#page-5-5) shall support time-triggered**

*Description:* [Execution Management](#page-5-5) shall facilitate time-triggered periodic execution.

*Use Case:* Redundant execution of activities to implement software lockstep

need to contain at least external timers, but are not limited to.

<span id="page-12-0"></span>**[RS\_EM\_00111]**{DRAFT} **[Execution Management](#page-5-5) shall assist identification of**

5

13 of 20 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

Algorithms in processes can be time-triggered. The OS needs to provide mechanisms to allow the time-triggered execution of applications. The triggers

**[process](#page-4-2) to support deterministic redundant execution of [processes](#page-4-2).** d

*Description:* [Execution Management](#page-5-5) shall provide APIs to support deterministic

*Use Case:* Redundant execution of activities to implement software lockstep

redundant execution of [processes](#page-4-2).

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**execution.** d

*Rationale:*

*Supporting Material:*

*Type:* draft

*Dependencies:* –

*Type:* draft

*Type:* draft

*Dependencies:* –

–

c*[\(RS\\_Main\\_00050,](#page-15-6) [RS\\_Main\\_00340\)](#page-17-2)*

–

–

c*[\(RS\\_Main\\_00010,](#page-15-3) [RS\\_Main\\_00501\)](#page-17-3)*

**[processes](#page-4-2) during [Machine](#page-6-3) runtime.** d

c*[\(RS\\_Main\\_00010,](#page-15-3) [RS\\_Main\\_00501,](#page-17-3) [RS\\_SAF\\_21202\)](#page-19-7)*

4

<span id="page-13-2"></span>**[RS\_EM\_00101]**{DRAFT} **[Execution Management](#page-5-5) shall support [State Man-](#page-5-2)**

*Description:* [Execution Management](#page-5-5) shall provide an interface to [State Management](#page-5-2) to request a change in [Function Group State](#page-5-1).

*Use Case:* Provide a mechanism to define modes of operation of the [Machine](#page-6-3).

<span id="page-13-1"></span>**[RS\_EM\_00103] [Execution Management](#page-5-5) shall support [process](#page-4-2) lifecycle man-**

14 of 20 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

To support the starting and stopping of [processes](#page-4-2) based on declared

an interface to request [Function Group State](#page-5-1) (including [Machine](#page-5-9) [State](#page-5-9)) changes by the [State Management](#page-5-2) fuctional cluster. In response to state change requests, [Execution Management](#page-5-5) ensures that only the required set of [Application](#page-6-7) [processes](#page-4-2) are running in any given operation conditions and therefore platform resources are saved for relevant [processes](#page-4-2).

[Function Group State](#page-5-1) dependencies, [Execution Management](#page-5-5) provides

representation and [Modelled Process](#page-4-3).

[Execution Management](#page-5-5).

[Application](#page-6-5).

c*[\(RS\\_Main\\_00170,](#page-16-2) [RS\\_Main\\_00514,](#page-18-0) [RS\\_Main\\_00420\)](#page-17-1)*

–

<span id="page-13-0"></span>**4.2.3 State Management**

**[agement](#page-5-2) functionality.** d

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00460\)](#page-17-4)*

–

*Rationale:*

*Supporting Material:*

**agement.** d

[Adaptive Applications](#page-6-5) shall be identifiable, for example by [Identity](#page-5-8) [and Access Management](#page-5-8), during runtime so that access restrictions can be enforced. [Execution Management](#page-5-5) spawns runtime processes based on [Execution Manifest](#page-5-4). [Execution Management](#page-5-5) is qualified to assist [AUTOSAR Adaptive Platform](#page-6-4) software, such as [Identity and Access](#page-5-8)

[Adaptive Applications](#page-6-5) shall be identifiable by [Identity and Access](#page-5-8) [Management](#page-5-8) on the basis of their runtime representation as spawned by

App A requests access on [Service Interface](#page-6-12). [Identity and Access](#page-5-8) [Management](#page-5-8) is able to retrieve runtime information of App A, e.g. POSIX pid or cryptographic token. [Execution Management](#page-5-5) assists [Identity and](#page-5-8) [Access Management](#page-5-8) by resolving this runtime information to the [Adaptive](#page-6-5)

[Management](#page-5-8), by providing information about the link between runtime

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

The lifecycle of a [process](#page-4-2) consists of its initialization, running and terminating (shutdown) phases. As well as supporting transitions between these phases of the [process](#page-4-2) lifecycle, [Execution Management](#page-5-5) should ensure that phases, e.g. the startup and shutdown, of [processes](#page-4-2) can be coordinated between groups of [processes](#page-4-2) which shall run in the same [Machine State](#page-5-9) or [Function Group State](#page-5-1). Coordination and tracking of lifecycle phases enables [Execution Management](#page-5-5) to ensure that [Executable](#page-6-2)'s [processes](#page-4-2) are fully established and running before other [processes](#page-4-2) which depend on

[Management](#page-5-5) to ensure that Executable [processes](#page-4-2) are fully established and

[Execution Management](#page-5-5) may face conditions where it has no mechanism to recover the system. These situations are typically expected to result from a misconfigured system and therefore a suitable response might be to halt

[Execution Management](#page-5-5) can not start PHM or [State Management](#page-5-2) and hence the platform as a whole cannot be started, it is not possible to recover from this situation hence [Execution Management](#page-5-5) must halt startup.

Coordination and tracking of lifecycle phases enables [Execution](#page-5-5)

running before other executable [processes](#page-4-2) which depend on their

c*[\(RS\\_Main\\_00049,](#page-15-4) [RS\\_Main\\_00050,](#page-15-6) [RS\\_Main\\_00106,](#page-16-4) [RS\\_Main\\_00460,](#page-17-4) [RS\\_SAF\\_-](#page-19-6)*

*Description:* [Execution Management](#page-5-5) shall support error handling including

startup so that the misconfiguration can be resolved.

15 of 20 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

their functionality can be started.

functionality can be started.

*Type:* valid

*Description:*

*Rationale:*

*Use Case: Supporting Material:*

*[21201\)](#page-19-6)*

*Dependencies:* –

<span id="page-14-0"></span>**4.2.4 Error Handling**

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-15-7)*

–

*Rationale:*

*Use Case:*

*Supporting Material:*

–

<span id="page-14-1"></span>**[RS\_EM\_00150]**{DRAFT} **Error Handling.** d

unrecoverable errors.

[\[RS\\_EM\\_00005\]](#page-8-1) [\[RS\\_EM\\_00010\]](#page-9-0) [\[RS\\_EM\\_00011\]](#page-10-0) [\[RS\\_EM\\_00100\]](#page-10-1)

[\[RS\\_EM\\_00002\]](#page-7-2) [\[RS\\_EM\\_00005\]](#page-8-1) [\[RS\\_EM\\_00008\]](#page-9-1) [\[RS\\_EM\\_00009\]](#page-9-2) [\[RS\\_EM\\_00053\]](#page-12-1) [\[RS\\_EM\\_00113\]](#page-12-2)

[\[RS\\_EM\\_00009\]](#page-9-2) [\[RS\\_EM\\_00150\]](#page-14-1)

[\[RS\\_EM\\_00002\]](#page-7-2) [\[RS\\_EM\\_00009\]](#page-9-2) [\[RS\\_EM\\_00010\]](#page-9-0) [\[RS\\_EM\\_00011\]](#page-10-0) [\[RS\\_EM\\_00100\]](#page-10-1) [\[RS\\_EM\\_00103\]](#page-13-1)

[\[RS\\_EM\\_00008\]](#page-9-1) [\[RS\\_EM\\_00051\]](#page-11-2) [\[RS\\_EM\\_00052\]](#page-11-3) [\[RS\\_EM\\_00103\]](#page-13-1)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_00051\]](#page-11-2)

Support for Diagnostics is handled by [State Management](#page-5-2) and therefore the require-

The following tables reference the requirements specified in [\[6\]](#page-19-9) and links to the fulfill-

Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document. Likewise, an entry of [\[RS\\_EM\\_NA\]](#page-19-10) indicates that the source requirement has been evaluated as "not appli-

<span id="page-15-0"></span>**4.2.5 Support for Diagnostics**

None.

ment of these.

ments are replaced by the ones from [\[5\]](#page-19-8).

<span id="page-15-2"></span>**5 Requirements Tracing**

cable" to [Execution Management](#page-5-5).

<span id="page-15-5"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a

platforms

systems

<span id="page-15-3"></span>**[RS\_Main\_00010]** AUTOSAR shall support the

<span id="page-15-7"></span>**[RS\_Main\_00011]** AUTOSAR shall support the

<span id="page-15-9"></span>**[RS\_Main\_00026]** AUTOSAR shall support high

<span id="page-15-10"></span>**[RS\_Main\_00030]** AUTOSAR shall support

<span id="page-15-4"></span>**[RS\_Main\_00049]** AUTOSAR shall provide an

<span id="page-15-6"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an

<span id="page-15-8"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a

executed SW

control flows

Applications

**Requirement Description Satisfied by**

software platform for high performance computing

development of safety related

development of reliable systems

speed and high bandwidth communication between

development processes for safety related systems

Execution Management for running multiple applications

Execution Framework towards applications to implement concurrent application internal

standardized software interface for communication between

16 of 20 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

<span id="page-15-1"></span>**4.3 Non-Functional Requirements**

[\[RS\\_EM\\_00005\]](#page-8-1) [\[RS\\_EM\\_00008\]](#page-9-1) [\[RS\\_EM\\_00010\]](#page-9-0) [\[RS\\_EM\\_00103\]](#page-13-1)

[\[RS\\_EM\\_00002\]](#page-7-2) [\[RS\\_EM\\_00005\]](#page-8-1) [\[RS\\_EM\\_00008\]](#page-9-1) [\[RS\\_EM\\_00009\]](#page-9-2)

[\[RS\\_EM\\_00014\]](#page-8-0) [\[RS\\_EM\\_00111\]](#page-12-0)

[\[RS\\_EM\\_00002\]](#page-7-2)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_00014\]](#page-8-0)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

**Requirement Description Satisfied by**

for Application Software

with new SWCs without recompiling the platform

independent communication mechanisms for applications

deployment and reallocation of AUTOSAR Application Software

to describe interfaces of the

access to ECU data and

mechanisms to protect

development process

roles and activities

services purposes

diagnostics means during runtime, for production and

mitigation strategies towards

standardized automotive communication protocols

protocols for Intelligent Transportation Systems

17 of 20 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

unified way to describe software systems deployed to Adaptive and / or Classic platforms

intellectual property in a shared

standardized interoperability with non-AUTOSAR software

topologies including gateways

provide a predefinition of typical

to describe a component model

possibility to extend the software

<span id="page-16-0"></span>**[RS\_Main\_00080]** AUTOSAR shall provide means

foundation

<span id="page-16-5"></span>**[RS\_Main\_00140]** AUTOSAR shall provide network

<span id="page-16-1"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-16-7"></span>**[RS\_Main\_00161]** AUTOSAR shall provide a

<span id="page-16-6"></span>**[RS\_Main\_00160]** AUTOSAR shall provide means

<span id="page-16-2"></span>**[RS\_Main\_00170]** AUTOSAR shall provide secure

services

<span id="page-16-9"></span>**[RS\_Main\_00230]** AUTOSAR shall support network

<span id="page-16-10"></span>**[RS\_Main\_00250]** AUTOSAR methodology shall

<span id="page-16-12"></span>**[RS\_Main\_00261]** AUTOSAR shall provide means for calibration

new releases

<span id="page-16-11"></span>**[RS\_Main\_00260]** AUTOSAR shall provide

<span id="page-16-13"></span>**[RS\_Main\_00270]** AUTOSAR shall provide

<span id="page-16-14"></span>**[RS\_Main\_00280]** AUTOSAR shall support

<span id="page-16-15"></span>**[RS\_Main\_00285]** AUTOSAR shall support

<span id="page-16-3"></span>**[RS\_Main\_00180]** AUTOSAR shall provide

<span id="page-16-8"></span>**[RS\_Main\_00190]** AUTOSAR shall support

entire system

<span id="page-16-4"></span>**[RS\_Main\_00106]** AUTOSAR shall provide the

[\[RS\\_EM\\_00002\]](#page-7-2) [\[RS\\_EM\\_00008\]](#page-9-1)

[\[RS\\_EM\\_00005\]](#page-8-1) [\[RS\\_EM\\_00052\]](#page-11-3)

[\[RS\\_EM\\_00002\]](#page-7-2) [\[RS\\_EM\\_00111\]](#page-12-0)

[\[RS\\_EM\\_00050\]](#page-11-1) [\[RS\\_EM\\_00100\]](#page-10-1) [\[RS\\_EM\\_00101\]](#page-13-2) [\[RS\\_EM\\_00103\]](#page-13-1)

[\[RS\\_EM\\_00008\]](#page-9-1) [\[RS\\_EM\\_00010\]](#page-9-0) [\[RS\\_EM\\_00053\]](#page-12-1) [\[RS\\_EM\\_00113\]](#page-12-2)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_00100\]](#page-10-1)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

**Requirement Description Satisfied by**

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

methods to organize mode management on Application, ECU and System level

<span id="page-17-5"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data

groups

groups

<span id="page-17-0"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats

analysis

<span id="page-17-9"></span>**[RS\_Main\_00360]** AUTOSAR shall support variant management

optimization

<span id="page-17-1"></span>**[RS\_Main\_00420]** AUTOSAR shall use established

<span id="page-17-11"></span>**[RS\_Main\_00440]** AUTOSAR shall standardize

<span id="page-17-12"></span>**[RS\_Main\_00445]** AUTOSAR shall standardize

<span id="page-17-4"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize

and SW

<span id="page-17-13"></span>**[RS\_Main\_00480]** AUTOSAR shall support the test

<span id="page-17-14"></span>**[RS\_Main\_00490]** AUTOSAR processes shall be

<span id="page-17-15"></span>**[RS\_Main\_00491]** AUTOSAR shall provide means for logging

<span id="page-17-16"></span>**[RS\_Main\_00500]** AUTOSAR shall provide naming conventions

<span id="page-17-3"></span>**[RS\_Main\_00501]** AUTOSAR shall support

of implementations

compliant to ISO26262

redundancy concepts

18 of 20 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

<span id="page-17-10"></span>**[RS\_Main\_00410]** AUTOSAR shall provide

<span id="page-17-8"></span>**[RS\_Main\_00350]** AUTOSAR specifications shall

<span id="page-17-2"></span>**[RS\_Main\_00340]** AUTOSAR shall support the

design methods

<span id="page-17-7"></span>**[RS\_Main\_00310]** AUTOSAR shall support

<span id="page-17-6"></span>**[RS\_Main\_00301]** AUTOSAR shall specify profiles

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_NA\]](#page-19-10)

[\[RS\\_EM\\_00014\]](#page-8-0) [\[RS\\_EM\\_00111\]](#page-12-0)

**Requirement Description Satisfied by**

application software at runtime.

stages of a software system development in a formal model

onboard communication

language bindings for different programming languages

development of secure systems

service-oriented communication

service-oriented communication

data-oriented communication

standards for wireless off-board

and download of data and

abstract description of the vehicle VFB communications independent of platform

ECU communication

communication

communication

target and onboard

dynamically

<span id="page-18-17"></span>**[RS\_Main\_01007]** AUTOSAR communication shall

<span id="page-18-18"></span>**[RS\_Main\_01008]** AUTOSAR shall provide secure

entities

<span id="page-18-1"></span>**[RS\_Main\_01026]** AUTOSAR shall support tracing

onboard

<span id="page-18-2"></span>**[RS\_Main\_01025]** AUTOSAR shall support

communication paths

assure quality of service on

communication with off-board

debugging of software on the

and profiling on the target and

19 of 20 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

translation between signal-based and

of communication and

<span id="page-18-4"></span>**[RS\_Main\_00503]** AUTOSAR shall support change

description

virtualization

synchronization

<span id="page-18-6"></span>**[RS\_Main\_00510]** AUTOSAR shall support secure

<span id="page-18-8"></span>**[RS\_Main\_00512]** AUTOSAR shall support time

<span id="page-18-0"></span>**[RS\_Main\_00514]** AUTOSAR shall support the

<span id="page-18-3"></span>**[RS\_Main\_00650]** AUTOSAR shall support up -

<span id="page-18-10"></span>**[RS\_Main\_00652]** AUTOSAR shall support the

<span id="page-18-11"></span>**[RS\_Main\_00653]** AUTOSAR shall provide an

<span id="page-18-12"></span>**[RS\_Main\_01001]** AUTOSAR shall support intra

<span id="page-18-13"></span>**[RS\_Main\_01002]** AUTOSAR shall support

<span id="page-18-14"></span>**[RS\_Main\_01003]** AUTOSAR shall support

<span id="page-18-15"></span>**[RS\_Main\_01004]** AUTOSAR shall support

<span id="page-18-16"></span>**[RS\_Main\_01005]** AUTOSAR shall establish

software

<span id="page-18-5"></span>**[RS\_Main\_00507]** AUTOSAR shall reflect the

<span id="page-18-7"></span>**[RS\_Main\_00511]** AUTOSAR shall support

<span id="page-18-9"></span>**[RS\_Main\_00513]** AUTOSAR shall support

[\[RS\\_EM\\_00002\]](#page-7-2) [\[RS\\_EM\\_00009\]](#page-9-2)

[\[RS\\_EM\\_00050\]](#page-11-1) [\[RS\\_EM\\_00053\]](#page-12-1)

[\[RS\\_EM\\_00103\]](#page-13-1)

**Requirement Description Satisfied by**

support fully deterministic execution (time determinism and data determinism) so that higher ASIL levels can be achieved even when using parallel

inherit at least the highest safety integrity level from any process that is running on the platform.

<span id="page-19-10"></span>**[RS\_EM\_NA]**{DRAFT} dThese requirements are not applicable as they are not within the scope of this release.c*[\(RS\\_Main\\_01026,](#page-18-1) [RS\\_Main\\_01025,](#page-18-2) [RS\\_Main\\_00650,](#page-18-3) [RS\\_-](#page-15-9) [Main\\_00026,](#page-15-9) [RS\\_Main\\_00030,](#page-15-10) [RS\\_Main\\_00140,](#page-16-5) [RS\\_Main\\_00160,](#page-16-6) [RS\\_Main\\_00161,](#page-16-7) [RS\\_Main\\_00190,](#page-16-8) [RS\\_Main\\_00230,](#page-16-9) [RS\\_Main\\_00250,](#page-16-10) [RS\\_Main\\_00260,](#page-16-11) [RS\\_Main\\_-](#page-16-12) [00261,](#page-16-12) [RS\\_Main\\_00270,](#page-16-13) [RS\\_Main\\_00280,](#page-16-14) [RS\\_Main\\_00285,](#page-16-15) [RS\\_Main\\_00300,](#page-17-5) [RS\\_-](#page-17-6) [Main\\_00301,](#page-17-6) [RS\\_Main\\_00310,](#page-17-7) [RS\\_Main\\_00350,](#page-17-8) [RS\\_Main\\_00360,](#page-17-9) [RS\\_Main\\_00410,](#page-17-10) [RS\\_Main\\_00440,](#page-17-11) [RS\\_Main\\_00445,](#page-17-12) [RS\\_Main\\_00480,](#page-17-13) [RS\\_Main\\_00490,](#page-17-14) [RS\\_Main\\_-](#page-17-15) [00491,](#page-17-15) [RS\\_Main\\_00500,](#page-17-16) [RS\\_Main\\_00503,](#page-18-4) [RS\\_Main\\_00507,](#page-18-5) [RS\\_Main\\_00510,](#page-18-6) [RS\\_-](#page-18-7) [Main\\_00511,](#page-18-7) [RS\\_Main\\_00512,](#page-18-8) [RS\\_Main\\_00513,](#page-18-9) [RS\\_Main\\_00652,](#page-18-10) [RS\\_Main\\_00653,](#page-18-11) [RS\\_Main\\_01001,](#page-18-12) [RS\\_Main\\_01002,](#page-18-13) [RS\\_Main\\_01003,](#page-18-14) [RS\\_Main\\_01004,](#page-18-15) [RS\\_Main\\_-](#page-18-16)*

20 of 20 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

<span id="page-19-6"></span>**[RS\_SAF\_21201]** Execution Management shall

<span id="page-19-7"></span>**[RS\_SAF\_21202]** Execution Management shall

processing.

<span id="page-19-0"></span>**5.1 Not applicable requirements**

*[01005,](#page-18-16) [RS\\_Main\\_01007,](#page-18-17) [RS\\_Main\\_01008\)](#page-18-18)*

http://www.ietf.org/rfc/rfc2119.txt

<span id="page-19-8"></span>[5] Requirements of State Management AUTOSAR\_RS\_StateManagement

AUTOSAR\_TR\_Glossary

<span id="page-19-5"></span>[4] Specification of Manifest

<span id="page-19-9"></span>[6] Main Requirements

AUTOSAR\_RS\_Main

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-19-3"></span>[2] Key words for use in RFCs to Indicate Requirement Levels

<span id="page-19-1"></span>**6 References**

<span id="page-19-4"></span>[3] Glossary

<span id="page-19-2"></span>[1] Standardization Template