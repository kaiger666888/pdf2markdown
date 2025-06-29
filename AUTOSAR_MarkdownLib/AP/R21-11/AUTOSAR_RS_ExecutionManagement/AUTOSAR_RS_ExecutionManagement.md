**Document Title** Requirements on Execution

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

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

• Added: RS\_EM\_00015

• Added: RS\_EM\_00150

RS\_EM\_00103

RS\_EM\_00010

RS\_EM\_00111.

up

1 of 21 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

Final to published

• Updated: RS\_EM\_00009 and

• Updated: RS\_EM\_00008 and

• Removed: RS\_EM\_00003,

• Added: [\[RS\\_EM\\_00014\]](#page-9-0).

• Removed: RS\_EM\_00006,

RS\_EM\_00004, RS\_EM\_00110 and

RS\_EM\_00007 and RS\_EM\_00012 • Minor changes and document clean

• Minor changes, document clean up

• Changed Document Status from

• Initial release

2 of 21 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

2017-03-31 17-03

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 21 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of this document](#page-4-0) 5

[2 Conventions to be used](#page-4-1) 5

[3 Acronyms and abbreviations](#page-5-1) 6

[4 Requirements Specification](#page-7-0) 8

[5 Requirements Tracing](#page-16-1) 17

[6 References](#page-19-1) 20

4 of 21 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

[5.1 Not applicable requirements](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . 20

[4.1 Functional Overview](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Functional Requirements](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.1 Startup and Shutdown of Applications](#page-8-1) . . . . . . . . . . . . . 9 [4.2.2 Execution](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2.3 State Management](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . 15 [4.2.4 Error Handling](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.2.5 Support for Diagnostics](#page-15-1) . . . . . . . . . . . . . . . . . . . . . 16 [4.3 Non-Functional Requirements](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . 17

[2.1 Requirements Guidelines](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . 5 [2.1.1 Requirements quality](#page-4-3) . . . . . . . . . . . . . . . . . . . . . . 5 [2.1.2 Requirements identification](#page-4-4) . . . . . . . . . . . . . . . . . . . 5 [2.1.3 Requirements status](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . 6

**Table of Contents**

<span id="page-4-0"></span>**1 Scope of this document**

<span id="page-4-1"></span>**2 Conventions to be used**

<span id="page-4-2"></span>**2.1 Requirements Guidelines**

<span id="page-4-4"></span>**2.1.2 Requirements identification**

document are to be interpreted as follows.

<span id="page-4-3"></span>**2.1.1 Requirements quality**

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

an absolute requirement of the specification.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

5 of 21 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

The following requirements are described within this document but not otherwise con-

The functionality described above is subject to modification and will be considered for

All technical terms used throughout this document – except the ones listed here – can

A [process](#page-5-2) refers to the OS concept of a running process. **Attention:** [process](#page-5-2) is **not equal** to [Modelled Process](#page-5-3) (see below). Hence each [Modelled Process](#page-5-3) has at some time a related (OS) process but a process may not always have a related

ured to define a sequence for starting and terminating them.

[tive Platform](#page-7-4) and [Adaptive Applications](#page-7-5).

The element of the [AUTOSAR Adaptive Platform](#page-7-4) responsible for the ordered startup and shutdown of the [AUTOSAR Adap-](#page-7-4)

be found in the official [\[2\]](#page-19-3) AUTOSAR Glossary or [\[3\]](#page-19-4) TPS Manifest Specification.

[Modelled Process](#page-5-3).

<span id="page-5-3"></span>Modelled Process A Modelled Process is an instance of an [Executable](#page-7-2) to be executed on a [Machine](#page-7-3).

<span id="page-5-5"></span>Execution Dependency Dependencies between [Executable](#page-7-2) instances can be config-

6 of 21 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

this label.

provides.)

<span id="page-5-2"></span>process

<span id="page-5-4"></span>Execution Management

<span id="page-5-0"></span>**2.1.3 Requirements status**

sidered in this release:

another vendor may omit the same item.

• [\[RS\\_EM\\_00111\]](#page-13-0) – Identification of Processes

inclusion in a future release of this document.

**Term Description**

<span id="page-5-1"></span>**3 Acronyms and abbreviations**

The element defining modes of operation for [AUTOSAR Adap](#page-7-4)[tive Platform](#page-7-4). It allows flexible definition of functions which

A [Adaptive Platform Service](#page-7-6) within the [AUTOSAR Adap-](#page-7-4)

A [Function Group](#page-6-0) is a set of coherent [Modelled Pro](#page-5-3)[cesses](#page-5-3), which need to be controlled consistently. Depending on the state of the [Function Group](#page-6-0), [processes](#page-5-2) (related to

[processes](#page-5-2) can belong to more than one [Function Group](#page-6-1)

"MachineFG" is a [Function Group](#page-6-0) with a predefined name, which is mainly used to control [Machine](#page-7-3) lifecycle and [pro](#page-5-2)[cesses](#page-5-2) of platform level [Applications](#page-7-7). Other [Function](#page-6-0) [Groups](#page-6-0) are sort of general purpose tools used (for example) to

The element of [State Management](#page-6-2) that characterizes the current status of a set of (functionally coherent) user-level [Appli-](#page-7-7)

The set of [Function Groups](#page-6-0) and their [Function Group](#page-6-1) [States](#page-6-1) is machine specific and are configured in [Machine](#page-6-3)

A state of [Function Group](#page-6-0) "MachineFG" with some predefined states (Startup/Shutdown/Restart). This can term can refer to the current state ("The Machine State is ..."), to a specific state ("In Machine State Startup ..."), or to a set of states ("In Machine

[Manifest](#page-7-10) file to configure execution of an [Adaptive Appli](#page-7-5)[cation](#page-7-5). An [Execution Manifest](#page-6-4) is created at integration time and deployed onto a [Machine](#page-7-3) together with the [Exe](#page-7-2)[cutable](#page-7-2) to which it is attached. It supports the integration of the [Executable](#page-7-2) code and describes the configuration properties (startup parameters, resource group assignment etc.) of each

[Manifest](#page-7-10) file to configure a [Machine](#page-7-3). The [Machine Man](#page-6-3)[ifest](#page-6-3) holds all configuration information which cannot be as-

[Adaptive Application](#page-7-5) interface to [Execution Manage](#page-5-4)[ment](#page-5-4) to support control of the process-internal cycle, a deterministic worker pool, activation time stamps and random numbers.

are reproducible, assuming a given initial internal state.

[process](#page-5-2), i.e. started instance of that [Executable](#page-7-2).

and for providing an interface to hardware resources.

by [Adaptive Applications](#page-7-5) running in the group.

signed to a specific [Executable](#page-7-2) or [process](#page-5-2).

the [Modelled Processes](#page-5-3)) are started or terminated.

[State](#page-6-1) (but at exactly one [Function Group](#page-6-0)).

control [processes](#page-5-2) of user level [Applications](#page-7-7).

are active on the platform at any given time.

[tive Platform](#page-7-4)

[cations](#page-7-7).

[Manifest](#page-6-3).

a given deadline.

Full Determinism Combination of Time and Data Determinism.

[ment](#page-5-4).

[Foundation](#page-7-9)

States Startup or Shutdown ..."). Time Determinism The results of a calculation are guaranteed to be available before

Data Determinism The results of a calculation only depend on the input data and

Communication Management <sup>A</sup> [Functional Cluster](#page-7-8) within the [Adaptive Platform](#page-7-9)

<span id="page-6-5"></span>Operating System Software responsible for managing [processes](#page-5-2) on a [Machine](#page-7-3)

ResourceGroup Configuration element to enable restrictions on resources uses

ExecutionClient [Adaptive Application](#page-7-5) interface to [Execution Manage-](#page-5-4)

7 of 21 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

<span id="page-6-2"></span>State Management

ment (IAM)

<span id="page-6-0"></span>Function Group

<span id="page-6-1"></span>Function Group State

<span id="page-6-7"></span>Machine State

<span id="page-6-4"></span>Execution Manifest

<span id="page-6-3"></span>Machine Manifest

DeterministicClient

<span id="page-6-6"></span>Identity and Access Manage-

An execution platform supporting a continuous chain of trust from boot through to application supporting authentication (that all code executed is from the claimed source) and integrity validation (that prevents tampered code/data from being executed).

Platform Health Management <sup>A</sup> [Functional Cluster](#page-7-8) within the [Adaptive Platform](#page-7-9)

Recovery Action Actions defined by the integrator to control [Adaptive Appli](#page-7-5)[cation](#page-7-5) error recovery.

Service Instance Manifest [Manifest](#page-7-10) file to configure [Service](#page-7-11) usage of an [Adaptive](#page-7-5)

**Table 3.1: Technical Terms**

The following technical terms used throughout this document are defined in the official [\[2\]](#page-19-3) AUTOSAR Glossary or [\[3\]](#page-19-4) TPS Manifest Specification – they are repeated here for

**Table 3.2: Glossary-defined Technical Terms**

The AUTOSAR Adaptive Platform provides services to influence the lifecycle of [Applications](#page-7-7) based on configuration. This document therefore includes requirements that determine the facilities provided by [Execution Management](#page-5-4) to affect the machine-wide startup, shutdown and restart of an [Application](#page-7-7) based on configura-

[Execution Management](#page-5-4) is responsible for all aspects of platform lifecycle manage-

8 of 21 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

[Foundation](#page-7-9)

[Application](#page-7-5).

Process State Lifecycle state of a [Modelled Process](#page-5-3)

Trusted Platform

tracing purposes.

**Term Description**

<span id="page-7-12"></span><span id="page-7-11"></span><span id="page-7-0"></span>**4 Requirements Specification**

ment and application lifecycle management, including:

• [Machine](#page-7-3) startup and shutdown.

<span id="page-7-1"></span>**4.1 Functional Overview**

tion.

<span id="page-7-10"></span><span id="page-7-9"></span><span id="page-7-8"></span><span id="page-7-7"></span><span id="page-7-6"></span><span id="page-7-5"></span><span id="page-7-4"></span><span id="page-7-3"></span><span id="page-7-2"></span>Adaptive Application see [\[2\]](#page-19-3) AUTOSAR Glossary Application see [\[2\]](#page-19-3) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[2\]](#page-19-3) AUTOSAR Glossary Adaptive Platform Foundation see [\[2\]](#page-19-3) AUTOSAR Glossary Manifest see [\[2\]](#page-19-3) AUTOSAR Glossary Executable see [\[2\]](#page-19-3) AUTOSAR Glossary Functional Cluster see [\[2\]](#page-19-3) AUTOSAR Glossary Adaptive Platform Service see [\[2\]](#page-19-3) AUTOSAR Glossary Machine see [\[2\]](#page-19-3) AUTOSAR Glossary Service see [\[2\]](#page-19-3) AUTOSAR Glossary Service Interface see [\[2\]](#page-19-3) AUTOSAR Glossary Service Discovery see [\[2\]](#page-19-3) AUTOSAR Glossary

**–** [Execution Management](#page-5-4) is the initial ("boot") process of the operating sys-

**–** after booting. The boot process in this case corresponds to machine init

• Required process hierarchy of started services, e.g., init and its child process.

• Provision of process isolation with each instance of an [Executable](#page-7-2) managed

**–** Loading [Executable](#page-7-2) based on a defined [Execution Dependency](#page-5-5).

**–** description and semantics of access control in manifest files

EM, PHM and SM are the main safety relevant functional clusters of the AUTOSAR Adaptive Platform. Consequently, their development may require certain processes to be followed - as recommended in ISO26262 and, for instance [RS\_SAF\_21201] [\[4\]](#page-19-5). A safety argumentation for the AUTOSAR Adaptive Platform, describing functional safety measures and use-cases is provided through Explanation of Safety Overview [\[5\]](#page-20-0).

This section describes all requirements driving the work to define [Execution Man-](#page-5-4)

<span id="page-8-2"></span>**[RS\_EM\_00002]**{DRAFT} **[Execution Management](#page-5-4) shall set-up one process for**

5

9 of 21 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

For each instance of an [Executable](#page-7-2), [Execution Management](#page-5-4) shall allocate one POSIX process. Furthermore process specific properties (like priority, scheduling policy and access rights) shall be assigned based on the

**–** Conditions for the execution of [Applications](#page-7-7)

**–** Specific requirements until starting an [Executable](#page-7-2) main function (i.e. entry

tem.

process.

as a single process.

point)

• State management

• Startup and shutdown of [Applications](#page-7-7).

• Privileges and use of access control

<span id="page-8-0"></span>**4.2 Functional Requirements**

<span id="page-8-1"></span>**4.2.1 Startup and Shutdown of Applications**

**the execution of each [Modelled Process](#page-5-3).** d

[Execution Manifest](#page-6-4).

*Rationale:* Isolation of [Executable](#page-7-2) instances from each other.

[agement](#page-5-4) functionality.

*Description:*

4

c*[\(RS\\_Main\\_00010,](#page-16-2) [RS\\_Main\\_00049,](#page-16-3) [RS\\_Main\\_00080,](#page-16-4) [RS\\_Main\\_00320,](#page-17-0) [RS\\_Main\\_-](#page-16-5)*

<span id="page-9-0"></span>**[RS\_EM\_00014]**{DRAFT} **[Execution Management](#page-5-4) shall support a Trusted Plat-**

*Use Case:* Verify the integrity and authenticity of software deployed on [AUTOSAR](#page-7-4)

*Use Case:* Support deployment of prototype (unsigned) software during system

5

10 of 21 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

<span id="page-9-1"></span>**[RS\_EM\_00015]**{DRAFT} **[Execution Management](#page-5-4) shall support integrity and**

[Execution Management](#page-5-4) shall support configurable integrity and authenticity

monitoring for all [Executables](#page-7-2) and their corresponding [Execution](#page-5-4) [Management](#page-5-4) meta-data (i.e. processed Machine and Execution Manifests).

[Execution Management](#page-5-4) takes over the responsibility from [Operating](#page-6-5) [System](#page-6-5) and/or boot loader for [AUTOSAR Adaptive Platform](#page-7-4) startup and hence for keeping the platform trusted. [Execution Management](#page-5-4) is the only [AUTOSAR Adaptive Platform](#page-7-4) entity allowed to start [Executables](#page-7-2) and therefore responsible for the continuation of trust for the [AUTOSAR Adaptive](#page-7-4) [Platform](#page-7-4). However unsigned SW (or incorrectly signed SW) may at times be used and to allow this, [Execution Management](#page-5-4) should optionally support execution. However the presence of such deployments should be noted.

[Execution Management](#page-5-4) shall ensure that integrity and authenticity are checked for all [Executables](#page-7-2) and their corresponding [Execution](#page-5-4)

[Management](#page-5-4) meta-data (i.e. processed Machine and Execution Manifests), and shall only allow starting [Executables](#page-7-2) that passed validation check.

[Execution Management](#page-5-4) takes over the responsibility from [Operating](#page-6-5) [System](#page-6-5) and/or boot loader for [AUTOSAR Adaptive Platform](#page-7-4) startup and hence for keeping the platform trusted. [Execution Management](#page-5-4) is the only [AUTOSAR Adaptive Platform](#page-7-4) entity allowed to start [Executables](#page-7-2) and therefore responsible for the continuation of trust for the [AUTOSAR Adaptive](#page-7-4)

*Use Case:* Safety and security related [Applications](#page-7-7) require isolation.

*Dependencies:* –

–

*[00150,](#page-16-5) [RS\\_Main\\_00420,](#page-17-1) [RS\\_SAF\\_21201\)](#page-19-6)*

[Platform](#page-7-4).

–

**authenticity monitoring.** d

[Adaptive Platform](#page-7-4).

c*[\(RS\\_Main\\_00170,](#page-17-2) [RS\\_Main\\_00514,](#page-18-0) [RS\\_Main\\_00180\)](#page-17-3)*

development.

*Supporting Material:*

**form.** d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Dependencies:* –

*Dependencies:* –

4

<span id="page-10-0"></span>**[RS\_EM\_00005]**{DRAFT} **[Execution Management](#page-5-4) shall support the configura-**

*Use Case:* Like cgroups (based on containers which contain one or more processes) and

c*[\(RS\\_Main\\_00002,](#page-16-6) [RS\\_Main\\_00010,](#page-16-2) [RS\\_Main\\_00106,](#page-16-7) [RS\\_Main\\_00340,](#page-17-4) [RS\\_Main\\_-](#page-16-5)*

<span id="page-10-1"></span>**[RS\_EM\_00008]**{DRAFT} **[Execution Management](#page-5-4) shall support the binding of**

[Execution Management](#page-5-4) shall allow the binding of threads to specific set of processor cores based on configuration in the [Execution Manifest](#page-6-4). The

**all threads of a given process to a specified set of processor cores.** d

binding granularity shall be at process level.

*Rationale:* Mechanism to influence load balancing, reaction times, and latencies.

*Use Case:* Assign two parallel threads to two processor cores to achieve true parallelism.

c*[\(RS\\_Main\\_00010,](#page-16-2) [RS\\_Main\\_00050,](#page-16-8) [RS\\_Main\\_00106,](#page-16-7) [RS\\_Main\\_00320,](#page-17-0) [RS\\_Main\\_-](#page-18-1)*

<span id="page-10-2"></span>**[RS\_EM\_00009]**{DRAFT} **[Execution Management](#page-5-4) shall ensure it is the sole en-**

shall prevent such child [processes](#page-5-2) from directly starting other processes.

required isolation of temporal and spatial properties. Only [Execution](#page-5-4)

[Execution Management](#page-5-4) needs full control of starting applications to ensure

*Description:* [Execution Management](#page-5-4) is responsible for starting child [processes](#page-5-2) and

5

11 of 21 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

[Management](#page-5-4) shall start [processes](#page-5-2).

Based on the [Execution Manifest](#page-6-4), [Execution Management](#page-5-4) shall allocate OS resources to the [process](#page-5-2). The allocation shall be possible for

**tion of OS resource budgets for [process](#page-5-2) and groups of [processes](#page-5-2).** d

single [process](#page-5-2) and groups of [processs](#page-5-2).

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:*

*Dependencies:* –

*[00501,](#page-18-1) [RS\\_Main\\_00150\)](#page-16-5)*

**tity starting [processes](#page-5-2).** d

*[00150\)](#page-16-5)*

*Dependencies:* –

–

c*[\(RS\\_Main\\_00170,](#page-17-2) [RS\\_Main\\_00514,](#page-18-0) [RS\\_Main\\_00180\)](#page-17-3)*

*Rationale:* Real-time guarantees shall be defined

ulimit.

–

–

4

c*[\(RS\\_Main\\_00010,](#page-16-2) [RS\\_Main\\_00011,](#page-16-9) [RS\\_Main\\_00049,](#page-16-3) [RS\\_Main\\_00150,](#page-16-5) [RS\\_SAF\\_-](#page-19-6)*

<span id="page-11-0"></span>**[RS\_EM\_00010] [Execution Management](#page-5-4) shall support multiple instances of**

*Use Case:* Redundancy of an [Executable](#page-7-2) by parallel execution of two instances.

c*[\(RS\\_Main\\_00002,](#page-16-6) [RS\\_Main\\_00049,](#page-16-3) [RS\\_Main\\_00106,](#page-16-7) [RS\\_Main\\_00501\)](#page-18-1)*

<span id="page-11-1"></span>**[RS\_EM\_00011] [Execution Management](#page-5-4) shall support self-initiated graceful**

*Description:* [Execution Management](#page-5-4) shall support self-initiated graceful shutdown of

*Use Case:* The process of an [Executable](#page-7-2) instance is finished and shuts down itself.

<span id="page-11-2"></span>**[RS\_EM\_00100] [Execution Management](#page-5-4) shall support the ordered startup and**

12 of 21 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

[Process](#page-5-3) startup configuration.

initiated by the [process](#page-5-2) itself.

It shall be possible to start more than one [Modelled Process](#page-5-3) from a single [Executable](#page-7-2). Instance specific information is described in [Modelled](#page-5-3)

Self-initiated graceful shutdown enables a [process](#page-5-2) to free allocated dedicated

[Machine](#page-7-3)/vehicle. Self-initiated [process](#page-5-2) shutdown is, by definition, only be

resources and inform other interacting entities about its shutdown (e.g.

de-registering a service) to create a consistent state within the

*Use Case:* Segregation between applications with different safety and/or security

*Dependencies:* –

*Supporting Material:*

**[Executables](#page-7-2).** d

*Dependencies:* –

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*[21201\)](#page-19-6)*

properties.

–

*Rationale:* Avoid code duplication.

–

–

c*[\(RS\\_Main\\_00002,](#page-16-6) [RS\\_Main\\_00049\)](#page-16-3)*

**shutdown of [processes](#page-5-2).** d

[processes](#page-5-2).

**shutdown of [processes](#page-5-2).** d

*Description:* [Execution Management](#page-5-4) shall support the ordered startup and shutdown of

*Use Case:* An [Executable](#page-7-2) needs a specific functional cluster to be up and running

<span id="page-12-2"></span>**[RS\_EM\_00050]**{DRAFT} **[Execution Management](#page-5-4) shall perform [Machine](#page-7-3)-wide**

*Description:* [Execution Management](#page-5-4) shall provide an API for a [process](#page-5-2) to register its activities for being able to coordinate their execution.

necessary [Machine](#page-7-3)-wide view for the coordination.

<span id="page-12-1"></span>**[RS\_EM\_00051]**{DRAFT} **[Execution Management](#page-5-4) shall provide APIs to the**

*Description:* [Execution Management](#page-5-4) shall provide an API for configuring the trigger

*Rationale:* [Execution Management](#page-5-4) shall have the information when to schedule the

13 of 21 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

**[process](#page-5-2) for configuring external trigger conditions for its activities.** d

conditions of registered activities.

*Use Case:* Execution on data receipt, sequencing of activity execution.

Usage of computation resources within the running [processes](#page-5-2) shall be managed in the [Machine](#page-7-3) to ensure that activities can be coordinated across [processes](#page-5-2). Registration enables [Execution Management](#page-5-4) to form the

c*[\(RS\\_Main\\_00002,](#page-16-6) [RS\\_Main\\_00049,](#page-16-3) [RS\\_Main\\_00340,](#page-17-4) [RS\\_Main\\_00460\)](#page-18-2)*

*Rationale:* Coordinated scheduling of activities across [Executables](#page-7-2).

Ensure that startup and shutdown dependencies between [Executable](#page-7-2) instances are respected, if an execution dependency is specified in the [Execution Manifest](#page-6-4) of an [Executable](#page-7-2) instance. If no execution

dependency is specified between [Executable](#page-7-2) instances, they can be started

[Executable](#page-7-2) instances.

before it can be started.

–

**coordination of [processes](#page-5-2).** d

–

c*[\(RS\\_Main\\_00460,](#page-18-2) [RS\\_SAF\\_21202\)](#page-19-7)*

activities.

–

and stopped in an arbitrary order.

*Rationale:*

*Supporting Material:*

*Dependencies:* –

<span id="page-12-0"></span>**4.2.2 Execution**

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00050,](#page-16-8) [RS\\_Main\\_00060\)](#page-16-10)*

activities.

*Use Case:* Cyclic execution of activities

–

c*[\(RS\\_Main\\_00050,](#page-16-8) [RS\\_Main\\_00340\)](#page-17-4)*

–

–

c*[\(RS\\_Main\\_00010,](#page-16-2) [RS\\_Main\\_00501\)](#page-18-1)*

**[processes](#page-5-2) during [Machine](#page-7-3) runtime.** d

c*[\(RS\\_Main\\_00010,](#page-16-2) [RS\\_Main\\_00501,](#page-18-1) [RS\\_SAF\\_21202\)](#page-19-7)*

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**execution.** d

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

<span id="page-13-3"></span>**[RS\_EM\_00052]**{DRAFT} **[Execution Management](#page-5-4) shall provide APIs to the**

*Description:* [Execution Management](#page-5-4) shall provide an API for configuring the cyclic

*Rationale:* [Execution Management](#page-5-4) shall have the information when to schedule the

<span id="page-13-1"></span>**[RS\_EM\_00053]**{DRAFT} **[Execution Management](#page-5-4) shall provide APIs to the**

High ASIL systems require safety mechanism like software lockstep to be implemented on non-automotive grade microprocessors. The redundant

execution shall guarantee deterministic, i.e. reproducible results.

<span id="page-13-2"></span>**[RS\_EM\_00113]**{DRAFT} **[Execution Management](#page-5-4) shall support time-triggered**

need to contain at least external timers, but are not limited to.

<span id="page-13-0"></span>**[RS\_EM\_00111]**{DRAFT} **[Execution Management](#page-5-4) shall assist identification of**

14 of 21 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

Algorithms in processes can be time-triggered. The OS needs to provide mechanisms to allow the time-triggered execution of applications. The triggers

*Description:* [Execution Management](#page-5-4) shall facilitate time-triggered periodic execution.

*Use Case:* Redundant execution of activities to implement software lockstep

**[process](#page-5-2) to support deterministic redundant execution of [processes](#page-5-2).** d

*Description:* [Execution Management](#page-5-4) shall provide APIs to support deterministic

*Use Case:* Redundant execution of activities to implement software lockstep

redundant execution of [processes](#page-5-2).

**[process](#page-5-2) for configuring cyclic triggering of its activities.** d

triggering of registered activities.

[Adaptive Applications](#page-7-5) shall be identifiable, for example by [Identity](#page-6-6) [and Access Management](#page-6-6), during runtime so that access restrictions can be enforced. [Execution Management](#page-5-4) spawns runtime processes based on [Execution Manifest](#page-6-4). [Execution Management](#page-5-4) is qualified to assist [AUTOSAR Adaptive Platform](#page-7-4) software, such as [Identity and Access](#page-6-6)

[Adaptive Applications](#page-7-5) shall be identifiable by [Identity and Access](#page-6-6) [Management](#page-6-6) on the basis of their runtime representation as spawned by

App A requests access on [Service Interface](#page-7-12). [Identity and Access](#page-6-6) [Management](#page-6-6) is able to retrieve runtime information of App A, e.g. POSIX pid or cryptographic token. [Execution Management](#page-5-4) assists [Identity and](#page-6-6) [Access Management](#page-6-6) by resolving this runtime information to the [Adaptive](#page-7-5)

<span id="page-14-2"></span>**[RS\_EM\_00101]**{DRAFT} **[Execution Management](#page-5-4) shall support [State Man-](#page-6-2)**

*Description:* [Execution Management](#page-5-4) shall provide an interface to [State Management](#page-6-2) to request a change in [Function Group State](#page-6-1).

*Use Case:* Provide a mechanism to define modes of operation of the [Machine](#page-7-3).

<span id="page-14-1"></span>**[RS\_EM\_00103] [Execution Management](#page-5-4) shall support [process](#page-5-2) lifecycle man-**

15 of 21 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

To support the starting and stopping of [processes](#page-5-2) based on declared

an interface to request [Function Group State](#page-6-1) (including [Machine](#page-6-7) [State](#page-6-7)) changes by the [State Management](#page-6-2) fuctional cluster. In response to state change requests, [Execution Management](#page-5-4) ensures that only the required set of [Application](#page-7-7) [processes](#page-5-2) are running in any given operation conditions and therefore platform resources are saved for relevant [processes](#page-5-2).

[Function Group State](#page-6-1) dependencies, [Execution Management](#page-5-4) provides

[Management](#page-6-6), by providing information about the link between runtime

representation and [Modelled Process](#page-5-3).

[Execution Management](#page-5-4).

[Application](#page-7-5).

c*[\(RS\\_Main\\_00170,](#page-17-2) [RS\\_Main\\_00514,](#page-18-0) [RS\\_Main\\_00420\)](#page-17-1)*

–

<span id="page-14-0"></span>**4.2.3 State Management**

**[agement](#page-6-2) functionality.** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**agement.** d

*Dependencies:* –

c*[\(RS\\_Main\\_00460\)](#page-18-2)*

–

*Dependencies:* –

The lifecycle of a [process](#page-5-2) consists of its initialization, running and terminating (shutdown) phases. As well as supporting transitions between these phases of the [process](#page-5-2) lifecycle, [Execution Management](#page-5-4) should ensure that phases, e.g. the startup and shutdown, of [processes](#page-5-2) can be coordinated between groups of [processes](#page-5-2) which shall run in the same [Machine State](#page-6-7) or [Function Group State](#page-6-1). Coordination and tracking of lifecycle phases enables [Execution Management](#page-5-4) to ensure that [Executable](#page-7-2)'s [processes](#page-5-2) are fully established and running before other [processes](#page-5-2) which depend on

[Management](#page-5-4) to ensure that Executable [processes](#page-5-2) are fully established and

[Execution Management](#page-5-4) may face conditions where it has no mechanism to recover the system. These situations are typically expected to result from a misconfigured system and therefore a suitable response might be to halt

[Execution Management](#page-5-4) can not start PHM or [State Management](#page-6-2) and hence the platform as a whole cannot be started, it is not possible to recover from this situation hence [Execution Management](#page-5-4) must halt startup.

Coordination and tracking of lifecycle phases enables [Execution](#page-5-4)

running before other executable [processes](#page-5-2) which depend on their

c*[\(RS\\_Main\\_00049,](#page-16-3) [RS\\_Main\\_00050,](#page-16-8) [RS\\_Main\\_00106,](#page-16-7) [RS\\_Main\\_00460,](#page-18-2) [RS\\_SAF\\_-](#page-19-6)*

*Description:* [Execution Management](#page-5-4) shall support error handling including

startup so that the misconfiguration can be resolved.

Support for Diagnostics is handled by [State Management](#page-6-2) and therefore the require-

16 of 21 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

their functionality can be started.

functionality can be started.

*Description:*

*Rationale:*

*Use Case: Supporting Material:*

*[21201\)](#page-19-6)*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-16-9)*

*Dependencies:* –

<span id="page-15-0"></span>**4.2.4 Error Handling**

–

<span id="page-15-2"></span>**[RS\_EM\_00150]**{DRAFT} **Error Handling.** d

–

<span id="page-15-1"></span>**4.2.5 Support for Diagnostics**

ments are replaced by the ones from [\[6\]](#page-20-1).

unrecoverable errors.

[\[RS\\_EM\\_00005\]](#page-10-0) [\[RS\\_EM\\_00010\]](#page-11-0) [\[RS\\_EM\\_00011\]](#page-11-1) [\[RS\\_EM\\_00100\]](#page-11-2)

[\[RS\\_EM\\_00008\]](#page-10-1) [\[RS\\_EM\\_00009\]](#page-10-2) [\[RS\\_EM\\_00053\]](#page-13-1) [\[RS\\_EM\\_00113\]](#page-13-2)

[\[RS\\_EM\\_00009\]](#page-10-2) [\[RS\\_EM\\_00150\]](#page-15-2)

[\[RS\\_EM\\_00002\]](#page-8-2) [\[RS\\_EM\\_00009\]](#page-10-2) [\[RS\\_EM\\_00010\]](#page-11-0) [\[RS\\_EM\\_00011\]](#page-11-1) [\[RS\\_EM\\_00100\]](#page-11-2) [\[RS\\_EM\\_00103\]](#page-14-1)

[\[RS\\_EM\\_00008\]](#page-10-1) [\[RS\\_EM\\_00051\]](#page-12-1) [\[RS\\_EM\\_00052\]](#page-13-3) [\[RS\\_EM\\_00103\]](#page-14-1)

[\[RS\\_EM\\_00005\]](#page-10-0) [\[RS\\_EM\\_00008\]](#page-10-1) [\[RS\\_EM\\_00010\]](#page-11-0) [\[RS\\_EM\\_00103\]](#page-14-1)

[\[RS\\_EM\\_00002\]](#page-8-2) [\[RS\\_EM\\_00005\]](#page-10-0) [\[RS\\_EM\\_00008\]](#page-10-1) [\[RS\\_EM\\_00009\]](#page-10-2)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_00051\]](#page-12-1)

[\[RS\\_EM\\_NA\]](#page-19-8)

<span id="page-16-0"></span>**4.3 Non-Functional Requirements**

The following tables reference the requirements specified in [\[7\]](#page-20-2) and links to the fulfill-

Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document. Likewise, an entry of [\[RS\\_EM\\_NA\]](#page-19-8) indicates that the source requirement has been evaluated as "not appli-

<span id="page-16-2"></span>**[RS\_Main\_00010]** Safety Mechanisms [\[RS\\_EM\\_00002\]](#page-8-2) [\[RS\\_EM\\_00005\]](#page-10-0)

<span id="page-16-1"></span>**5 Requirements Tracing**

cable" to [Execution Management](#page-5-4).

<span id="page-16-6"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a

<span id="page-16-9"></span>**[RS\_Main\_00011]** Mechanisms for Reliable

platforms

Systems

executed SW

control flows

<span id="page-16-11"></span>**[RS\_Main\_00026]** AUTOSAR shall support high

<span id="page-16-3"></span>**[RS\_Main\_00049]** AUTOSAR shall provide an

<span id="page-16-8"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an

<span id="page-16-10"></span>**[RS\_Main\_00060]** Standardized Application

<span id="page-16-7"></span>**[RS\_Main\_00106]** AUTOSAR shall provide the

foundation

<span id="page-16-13"></span>**[RS\_Main\_00140]** AUTOSAR shall provide network

<span id="page-16-5"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

**Requirement Description Satisfied by**

software platform for high performance computing

speed and high bandwidth communication between

<span id="page-16-12"></span>**[RS\_Main\_00030]** Safety Related Process Support [\[RS\\_EM\\_NA\]](#page-19-8)

Execution Management for running multiple applications

Execution Framework towards applications to implement concurrent application internal

Communication Interface

with new SWCs without recompiling the platform

<span id="page-16-4"></span>**[RS\_Main\_00080]** Formal Description Language [\[RS\\_EM\\_00002\]](#page-8-2)

independent communication mechanisms for applications

deployment and reallocation of AUTOSAR Application Software

17 of 21 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

possibility to extend the software

None.

ment of these.

[\[RS\\_EM\\_00014\]](#page-9-0) [\[RS\\_EM\\_00015\]](#page-9-1)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_00111\]](#page-13-0)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_00100\]](#page-11-2)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_00002\]](#page-8-2) [\[RS\\_EM\\_00008\]](#page-10-1)

[\[RS\\_EM\\_00005\]](#page-10-0) [\[RS\\_EM\\_00052\]](#page-13-3)

[\[RS\\_EM\\_00002\]](#page-8-2) [\[RS\\_EM\\_00111\]](#page-13-0)

<span id="page-17-5"></span>**Requirement Description Satisfied by [RS\_Main\_00160]** Interface Modeling [\[RS\\_EM\\_NA\]](#page-19-8)

access to ECU data and

<span id="page-17-8"></span>**[RS\_Main\_00230]** Network Technology Support [\[RS\\_EM\\_NA\]](#page-19-8)

<span id="page-17-10"></span>**[RS\_Main\_00260]** Runtime Diagnostics Means [\[RS\\_EM\\_NA\]](#page-19-8)

<span id="page-17-12"></span>**[RS\_Main\_00270]** Migration Strategies [\[RS\\_EM\\_NA\]](#page-19-8)

Communication Protocols

exchange formats to support work-share in large inter and intra company development

for data exchange to support work-share in large inter- and intra-company development

hierarchical Application Software

to specify system development

continuous timing requirement

<span id="page-17-19"></span>**[RS\_Main\_00360]** Variant Management Support [\[RS\\_EM\\_NA\]](#page-19-8)

specifications for routines commonly used by Application Software to support sharing and

software standards and

consolidate de-facto standards for basic software functionality

access to non-volatile memory

18 of 21 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

protocols for Intelligent Transportation Systems

roles and activities

provide a predefinition of typical

<span id="page-17-3"></span>**[RS\_Main\_00180]** Intellectual Property Protection [\[RS\\_EM\\_00014\]](#page-9-0) [\[RS\\_EM\\_00015\]](#page-9-1)

<span id="page-17-6"></span>**[RS\_Main\_00161]** Unified Abstract Application Modeling

<span id="page-17-2"></span>**[RS\_Main\_00170]** AUTOSAR shall provide secure

services

Integration

<span id="page-17-9"></span>**[RS\_Main\_00250]** AUTOSAR methodology shall

<span id="page-17-11"></span>**[RS\_Main\_00261]** AUTOSAR shall provide means for calibration

<span id="page-17-13"></span>**[RS\_Main\_00280]** Standardized Automotive

<span id="page-17-14"></span>**[RS\_Main\_00285]** AUTOSAR shall support

<span id="page-17-15"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data

groups

groups

<span id="page-17-0"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats

analysis

Architecture

optimization

<span id="page-17-1"></span>**[RS\_Main\_00420]** AUTOSAR shall use established

<span id="page-17-21"></span>**[RS\_Main\_00440]** AUTOSAR shall standardize

<span id="page-17-4"></span>**[RS\_Main\_00340]** AUTOSAR shall support the

<span id="page-17-18"></span>**[RS\_Main\_00350]** Documented Software

<span id="page-17-20"></span>**[RS\_Main\_00410]** AUTOSAR shall provide

design methods

<span id="page-17-17"></span>**[RS\_Main\_00310]** AUTOSAR shall support

<span id="page-17-16"></span>**[RS\_Main\_00301]** AUTOSAR shall specify profiles

<span id="page-17-7"></span>**[RS\_Main\_00190]** Non-AUTOSAR Software

[\[RS\\_EM\\_00050\]](#page-12-2) [\[RS\\_EM\\_00100\]](#page-11-2) [\[RS\\_EM\\_00101\]](#page-14-2) [\[RS\\_EM\\_00103\]](#page-14-1)

[\[RS\\_EM\\_00008\]](#page-10-1) [\[RS\\_EM\\_00010\]](#page-11-0) [\[RS\\_EM\\_00053\]](#page-13-1) [\[RS\\_EM\\_00113\]](#page-13-2)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_00111\]](#page-13-0)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_NA\]](#page-19-8)

**Requirement Description Satisfied by**

access to crypto-specific HW

methods to organize mode management on Application, ECU and System level

<span id="page-18-4"></span>**[RS\_Main\_00445]** AUTOSAR shall standardize

<span id="page-18-2"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize

and SW

<span id="page-18-5"></span>**[RS\_Main\_00480]** AUTOSAR shall support the test

<span id="page-18-6"></span>**[RS\_Main\_00490]** AUTOSAR processes shall be

<span id="page-18-8"></span>**[RS\_Main\_00500]** AUTOSAR shall provide naming conventions

<span id="page-18-9"></span>**[RS\_Main\_00503]** AUTOSAR shall support change

virtualization

synchronization

<span id="page-18-1"></span>**[RS\_Main\_00501]** AUTOSAR shall support

<span id="page-18-10"></span>**[RS\_Main\_00507]** Development Collaboration Support

<span id="page-18-12"></span>**[RS\_Main\_00511]** AUTOSAR shall support

<span id="page-18-14"></span>**[RS\_Main\_00513]** AUTOSAR shall support

<span id="page-18-13"></span>**[RS\_Main\_00512]** AUTOSAR shall support time

<span id="page-18-3"></span>**[RS\_Main\_00650]** AUTOSAR shall support up -

<span id="page-18-16"></span>**[RS\_Main\_01001]** Intra ECU Communication Support

<span id="page-18-17"></span>**[RS\_Main\_01002]** AUTOSAR shall support

<span id="page-18-18"></span>**[RS\_Main\_01003]** AUTOSAR shall support

<span id="page-18-19"></span>**[RS\_Main\_01004]** AUTOSAR shall support

<span id="page-18-20"></span>**[RS\_Main\_01005]** AUTOSAR shall establish

communication

communication

dynamically

<span id="page-18-21"></span>**[RS\_Main\_01007]** AUTOSAR communication shall

<span id="page-18-22"></span>**[RS\_Main\_01008]** AUTOSAR shall provide secure

entities

communication paths

assure quality of service on

communication with off-board

19 of 21 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

software

of implementations

compliant to ISO26262

redundancy concepts

of communication and

<span id="page-18-11"></span>**[RS\_Main\_00510]** Secure Onboard Communication [\[RS\\_EM\\_NA\]](#page-19-8)

application software at runtime.

language bindings for different programming languages

and download of data and

<span id="page-18-15"></span>**[RS\_Main\_00653]** Means for Functional Modeling [\[RS\\_EM\\_NA\]](#page-19-8)

service-oriented communication

data-oriented communication

standards for wireless off-board

<span id="page-18-0"></span>**[RS\_Main\_00514]** System Security Support [\[RS\\_EM\\_00014\]](#page-9-0) [\[RS\\_EM\\_00015\]](#page-9-1)

<span id="page-18-7"></span>**[RS\_Main\_00491]** Function Monitoring [\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_00002\]](#page-8-2) [\[RS\\_EM\\_00009\]](#page-10-2)

[\[RS\\_EM\\_00050\]](#page-12-2) [\[RS\\_EM\\_00053\]](#page-13-1)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_NA\]](#page-19-8)

[\[RS\\_EM\\_00103\]](#page-14-1)

**Requirement Description Satisfied by**

target and onboard

debugging of software on the

and profiling on the target and

implemented at least according the highest safety integrity level

<span id="page-19-8"></span>**[RS\_EM\_NA]**{DRAFT} dThese requirements are not applicable as they are not within the scope of this release.c*[\(RS\\_Main\\_01026,](#page-19-9) [RS\\_Main\\_01025,](#page-19-10) [RS\\_Main\\_00650,](#page-18-3) [RS\\_-](#page-16-11) [Main\\_00026,](#page-16-11) [RS\\_Main\\_00030,](#page-16-12) [RS\\_Main\\_00140,](#page-16-13) [RS\\_Main\\_00160,](#page-17-5) [RS\\_Main\\_00161,](#page-17-6) [RS\\_Main\\_00190,](#page-17-7) [RS\\_Main\\_00230,](#page-17-8) [RS\\_Main\\_00250,](#page-17-9) [RS\\_Main\\_00260,](#page-17-10) [RS\\_Main\\_-](#page-17-11) [00261,](#page-17-11) [RS\\_Main\\_00270,](#page-17-12) [RS\\_Main\\_00280,](#page-17-13) [RS\\_Main\\_00285,](#page-17-14) [RS\\_Main\\_00300,](#page-17-15) [RS\\_-](#page-17-16) [Main\\_00301,](#page-17-16) [RS\\_Main\\_00310,](#page-17-17) [RS\\_Main\\_00350,](#page-17-18) [RS\\_Main\\_00360,](#page-17-19) [RS\\_Main\\_00410,](#page-17-20) [RS\\_Main\\_00440,](#page-17-21) [RS\\_Main\\_00445,](#page-18-4) [RS\\_Main\\_00480,](#page-18-5) [RS\\_Main\\_00490,](#page-18-6) [RS\\_Main\\_-](#page-18-7) [00491,](#page-18-7) [RS\\_Main\\_00500,](#page-18-8) [RS\\_Main\\_00503,](#page-18-9) [RS\\_Main\\_00507,](#page-18-10) [RS\\_Main\\_00510,](#page-18-11) [RS\\_-](#page-18-12) [Main\\_00511,](#page-18-12) [RS\\_Main\\_00512,](#page-18-13) [RS\\_Main\\_00513,](#page-18-14) [RS\\_Main\\_00653,](#page-18-15) [RS\\_Main\\_01001,](#page-18-16) [RS\\_Main\\_01002,](#page-18-17) [RS\\_Main\\_01003,](#page-18-18) [RS\\_Main\\_01004,](#page-18-19) [RS\\_Main\\_01005,](#page-18-20) [RS\\_Main\\_-](#page-18-21)*

<span id="page-19-5"></span>[4] Safety Requirements for AUTOSAR Adaptive Platform and AUTOSAR Classic

20 of 21 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

from any process that is supported on the platform.

support fully deterministic execution (time determinism and data determinism) so that higher ASIL levels can be achieved even when using parallel

<span id="page-19-10"></span>**[RS\_Main\_01025]** AUTOSAR shall support

<span id="page-19-9"></span>**[RS\_Main\_01026]** AUTOSAR shall support tracing

onboard

<span id="page-19-6"></span>**[RS\_SAF\_21201]** Execution Management shall be

<span id="page-19-7"></span>**[RS\_SAF\_21202]** Execution Management shall

processing.

<span id="page-19-0"></span>**5.1 Not applicable requirements**

*[01007,](#page-18-21) [RS\\_Main\\_01008\)](#page-18-22)*

<span id="page-19-1"></span>**6 References**

<span id="page-19-3"></span>[2] Glossary

Platform

<span id="page-19-2"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-19-4"></span>[3] Specification of Manifest

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_ManifestSpecification

AUTOSAR\_RS\_Safety

<span id="page-20-2"></span>[7] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-20-0"></span>[5] Explanation of Safety Overview

AUTOSAR\_EXP\_SafetyOverview

<span id="page-20-1"></span>[6] Requirements of State Management AUTOSAR\_RS\_StateManagement

21 of 21 Document ID 720: AUTOSAR\_RS\_ExecutionManagement