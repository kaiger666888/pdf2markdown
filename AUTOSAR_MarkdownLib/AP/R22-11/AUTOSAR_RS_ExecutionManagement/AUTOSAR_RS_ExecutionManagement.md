**Document Title** Requirements on Execution

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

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

• Added: RS\_EM\_00151

• Added: RS\_EM\_00015

• Added: RS\_EM\_00150

RS\_EM\_00103

RS\_EM\_00010

RS\_EM\_00111.

up

1 of 23 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

Final to published

• Updated: RS\_EM\_00009 and

• Updated: RS\_EM\_00008 and

• Removed: RS\_EM\_00003,

• Added: [\[RS\\_EM\\_00014\]](#page-10-0).

• Removed: RS\_EM\_00006,

RS\_EM\_00004, RS\_EM\_00110 and

RS\_EM\_00007 and RS\_EM\_00012 • Minor changes and document clean

• Changed Document Status from

requirements

• Changed uptraces to RS\_SAF

• Minor changes, document clean up

• Initial release

2 of 23 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

2017-10-27 17-10

2017-03-31 17-03

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 23 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of this document](#page-4-0) 5

[2 Conventions to be used](#page-5-0) 6

[3 Acronyms and abbreviations](#page-7-0) 8

[4 Requirements Specification](#page-9-0) 10

[5 Requirements Tracing](#page-18-0) 19

[6 References](#page-22-0) 23

4 of 23 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

[5.1 Not applicable requirements](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . 22

[4.1 Functional Overview](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Functional Requirements](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2.1 Startup and Shutdown of Applications](#page-10-2) . . . . . . . . . . . . . 11 [4.2.2 Execution](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2.3 State Management](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . 17 [4.2.4 Error Handling](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.2.5 Support for Diagnostics](#page-17-1) . . . . . . . . . . . . . . . . . . . . . 18 [4.3 Non-Functional Requirements](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . 18

[2.1 Requirements Guidelines](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.1.1 Requirements quality](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . 6 [2.1.2 Requirements identification](#page-5-3) . . . . . . . . . . . . . . . . . . . 6 [2.1.3 Requirements status](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

<span id="page-4-0"></span>**1 Scope of this document**

police applications platform wide.

This document specifies requirements of the AUTOSAR Adaptive Platform on the Execution Management. The motivation is to provide a standardized way to start, stop and

5 of 23 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

<span id="page-5-0"></span>**2 Conventions to be used**

<span id="page-5-1"></span>**2.1 Requirements Guidelines**

<span id="page-5-3"></span>**2.1.2 Requirements identification**

document are to be interpreted as follows.

<span id="page-5-2"></span>**2.1.1 Requirements quality**

force of these words.

the specification.

different course.

this label.

Traceability.

for Traceability.

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-22-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-22-1), chapter Support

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

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular market-

6 of 23 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

place requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

The following requirements are described within this document but not otherwise con-

The functionality described above is subject to modification and will be considered for

7 of 23 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

another vendor may omit the same item.

• [\[RS\\_EM\\_00111\]](#page-15-0) – Identification of Processes

inclusion in a future release of this document.

provides.)

<span id="page-6-0"></span>**2.1.3 Requirements status**

sidered in this release:

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

**Term Description**

<span id="page-7-1"></span>process

<span id="page-7-6"></span>Execution Management

<span id="page-7-8"></span>Identity and Access Manage-

<span id="page-7-5"></span>State Management

ment (IAM)

<span id="page-7-3"></span>Function Group

<span id="page-7-4"></span>Function Group State

<span id="page-7-9"></span>Machine State

All technical terms used throughout this document – except the ones listed here – can

A [process](#page-7-1) refers to the OS concept of a running process. **Attention:** [process](#page-7-1) is **not equal** to [Modelled Process](#page-7-2) (see below). Hence each [Modelled Process](#page-7-2) has at some time a related (OS) process but a process may not always have a related

ured to define a sequence for starting and terminating them.

[tive Platform](#page-8-2) and [Adaptive Applications](#page-8-3).

are active on the platform at any given time.

The element of the [AUTOSAR Adaptive Platform](#page-8-2) responsible for the ordered startup and shutdown of the [AUTOSAR Adap-](#page-8-2)

The element defining modes of operation for [AUTOSAR Adap](#page-8-2)[tive Platform](#page-8-2). It allows flexible definition of functions which

A [Adaptive Platform Service](#page-8-4) within the [AUTOSAR Adap-](#page-8-2)

A [Function Group](#page-7-3) is a set of coherent [Modelled Pro](#page-7-2)[cesses](#page-7-2), which need to be controlled consistently. Depending on the state of the [Function Group](#page-7-3), [processes](#page-7-1) (related to

[processes](#page-7-1) can belong to more than one [Function Group](#page-7-4)

"MachineFG" is a [Function Group](#page-7-3) with a predefined name, which is mainly used to control [Machine](#page-8-1) lifecycle and [pro](#page-7-1)[cesses](#page-7-1) of platform level [Applications](#page-8-5). Other [Function](#page-7-3) [Groups](#page-7-3) are sort of general purpose tools used (for example) to

The element of [State Management](#page-7-5) that characterizes the current status of a set of (functionally coherent) user-level [Appli-](#page-8-5)

The set of [Function Groups](#page-7-3) and their [Function Group](#page-7-4) [States](#page-7-4) is machine specific and are configured in [Machine](#page-8-6)

A state of [Function Group](#page-7-3) "MachineFG" with some predefined states (Startup/Shutdown/Restart). This can term can refer to the current state ("The Machine State is ..."), to a specific state ("In Machine State Startup ..."), or to a set of states ("In Machine

are reproducible, assuming a given initial internal state.

the [Modelled Processes](#page-7-2)) are started or terminated.

[State](#page-7-4) (but at exactly one [Function Group](#page-7-3)).

control [processes](#page-7-1) of user level [Applications](#page-8-5).

be found in the official [\[2\]](#page-22-2) AUTOSAR Glossary or [\[3\]](#page-22-3) TPS Manifest Specification.

[Modelled Process](#page-7-2).

[tive Platform](#page-8-2)

[cations](#page-8-5).

[Manifest](#page-8-6).

a given deadline.

Full Determinism Combination of Time and Data Determinism.

[Foundation](#page-8-8)

States Startup or Shutdown ..."). Time Determinism The results of a calculation are guaranteed to be available before

Data Determinism The results of a calculation only depend on the input data and

Communication Management <sup>A</sup> [Functional Cluster](#page-8-7) within the [Adaptive Platform](#page-8-8)

8 of 23 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

<span id="page-7-2"></span>Modelled Process A Modelled Process is an instance of an [Executable](#page-8-0) to be executed on a [Machine](#page-8-1).

<span id="page-7-7"></span>Execution Dependency Dependencies between [Executable](#page-8-0) instances can be config-

[Manifest](#page-8-9) file to configure execution of an [Adaptive Appli](#page-8-3)[cation](#page-8-3). An [Execution Manifest](#page-8-10) is created at integration time and deployed onto a [Machine](#page-8-1) together with the [Exe](#page-8-0)[cutable](#page-8-0) to which it is attached. It supports the integration of the [Executable](#page-8-0) code and describes the configuration properties (startup parameters, resource group assignment etc.) of each

[Manifest](#page-8-9) file to configure a [Machine](#page-8-1). The [Machine Man](#page-8-6)[ifest](#page-8-6) holds all configuration information which cannot be as-

[Adaptive Application](#page-8-3) interface to [Execution Manage](#page-7-6)[ment](#page-7-6) to support control of the process-internal cycle, a deterministic worker pool, activation time stamps and random numbers.

An execution platform supporting a continuous chain of trust from boot through to application supporting authentication (that all code executed is from the claimed source) and integrity validation (that prevents tampered code/data from being executed).

[process](#page-7-1), i.e. started instance of that [Executable](#page-8-0).

and for providing an interface to hardware resources.

by [Adaptive Applications](#page-8-3) running in the group.

signed to a specific [Executable](#page-8-0) or [process](#page-7-1).

<span id="page-8-12"></span>Operating System Software responsible for managing [processes](#page-7-1) on a [Machine](#page-8-1)

ResourceGroup Configuration element to enable restrictions on resources uses

ExecutionClient [Adaptive Application](#page-8-3) interface to [Execution Manage-](#page-7-6)

Platform Health Management <sup>A</sup> [Functional Cluster](#page-8-7) within the [Adaptive Platform](#page-8-8)

Recovery Action Actions defined by the integrator to control [Adaptive Appli](#page-8-3)[cation](#page-8-3) error recovery.

Service Instance Manifest [Manifest](#page-8-9) file to configure [Service](#page-8-11) usage of an [Adaptive](#page-8-3)

**Table 3.1: Technical Terms**

The following technical terms used throughout this document are defined in the official [\[2\]](#page-22-2) AUTOSAR Glossary or [\[3\]](#page-22-3) TPS Manifest Specification – they are repeated here for

**Table 3.2: Glossary-defined Technical Terms**

<span id="page-8-13"></span><span id="page-8-11"></span>9 of 23 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

[ment](#page-7-6).

Process State Lifecycle state of a [Modelled Process](#page-7-2)

[Foundation](#page-8-8)

[Application](#page-8-3).

<span id="page-8-10"></span>Execution Manifest

<span id="page-8-6"></span>Machine Manifest

DeterministicClient

Trusted Platform

tracing purposes.

**Term Description**

<span id="page-8-9"></span><span id="page-8-8"></span><span id="page-8-7"></span><span id="page-8-5"></span><span id="page-8-4"></span><span id="page-8-3"></span><span id="page-8-2"></span><span id="page-8-1"></span><span id="page-8-0"></span>Adaptive Application see [\[2\]](#page-22-2) AUTOSAR Glossary Application see [\[2\]](#page-22-2) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[2\]](#page-22-2) AUTOSAR Glossary Adaptive Platform Foundation see [\[2\]](#page-22-2) AUTOSAR Glossary Manifest see [\[2\]](#page-22-2) AUTOSAR Glossary Executable see [\[2\]](#page-22-2) AUTOSAR Glossary Functional Cluster see [\[2\]](#page-22-2) AUTOSAR Glossary Adaptive Platform Service see [\[2\]](#page-22-2) AUTOSAR Glossary Machine see [\[2\]](#page-22-2) AUTOSAR Glossary Service see [\[2\]](#page-22-2) AUTOSAR Glossary Service Interface see [\[2\]](#page-22-2) AUTOSAR Glossary Service Discovery see [\[2\]](#page-22-2) AUTOSAR Glossary

<span id="page-9-0"></span>**4 Requirements Specification**

ment and application lifecycle management, including:

• Startup and shutdown of [Applications](#page-8-5).

• Privileges and use of access control

through Explanation of Safety Overview [\[4\]](#page-22-4).

• [Machine](#page-8-1) startup and shutdown.

tem.

process.

as a single process.

point)

• State management

The AUTOSAR Adaptive Platform provides services to influence the lifecycle of [Applications](#page-8-5) based on configuration. This document therefore includes requirements that determine the facilities provided by [Execution Management](#page-7-6) to affect the machine-wide startup, shutdown and restart of an [Application](#page-8-5) based on configura-

[Execution Management](#page-7-6) is responsible for all aspects of platform lifecycle manage-

• Required process hierarchy of started services, e.g., init and its child process.

• Provision of process isolation with each instance of an [Executable](#page-8-0) managed

**–** Loading [Executable](#page-8-0) based on a defined [Execution Dependency](#page-7-7).

**–** description and semantics of access control in manifest files

EM, PHM and SM are the main safety relevant functional clusters of the AUTOSAR Adaptive Platform. Consequently, their development may require certain processes to be followed - as recommended in ISO26262. A safety argumentation for the AUTOSAR Adaptive Platform, describing functional safety measures and use-cases is provided

10 of 23 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

**–** Conditions for the execution of [Applications](#page-8-5)

**–** Specific requirements until starting an [Executable](#page-8-0) main function (i.e. entry

**–** [Execution Management](#page-7-6) is the initial ("boot") process of the operating sys-

**–** after booting. The boot process in this case corresponds to machine init

<span id="page-9-1"></span>**4.1 Functional Overview**

tion.

<span id="page-10-1"></span>**4.2 Functional Requirements**

<span id="page-10-2"></span>**4.2.1 Startup and Shutdown of Applications**

**the execution of each [Modelled Process](#page-7-2).** d

[Execution Manifest](#page-8-10).

*Rationale:* Isolation of [Executable](#page-8-0) instances from each other.

*Use Case:* Safety and security related [Applications](#page-8-5) require isolation.

[agement](#page-7-6) functionality.

*Description:*

*Supporting Material:*

**form.** d

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

–

*[00150,](#page-18-4) [RS\\_Main\\_00420,](#page-19-1) [RS\\_SAF\\_10037\)](#page-21-1)*

[Platform](#page-8-2).

–

[Adaptive Platform](#page-8-2).

c*[\(RS\\_Main\\_00170,](#page-18-5) [RS\\_Main\\_00514,](#page-20-0) [RS\\_Main\\_00180\)](#page-18-6)*

This section describes all requirements driving the work to define [Execution Man-](#page-7-6)

<span id="page-10-3"></span>**[RS\_EM\_00002]**{DRAFT} **[Execution Management](#page-7-6) shall set-up one process for**

c*[\(RS\\_Main\\_00010,](#page-18-1) [RS\\_Main\\_00049,](#page-18-2) [RS\\_Main\\_00080,](#page-18-3) [RS\\_Main\\_00320,](#page-19-0) [RS\\_Main\\_-](#page-18-4)*

<span id="page-10-0"></span>**[RS\_EM\_00014]**{DRAFT} **[Execution Management](#page-7-6) shall support a Trusted Plat-**

*Use Case:* Verify the integrity and authenticity of software deployed on [AUTOSAR](#page-8-2)

11 of 23 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

[Execution Management](#page-7-6) shall ensure that integrity and authenticity are checked for all [Executables](#page-8-0) and their corresponding [Execution](#page-7-6)

[Management](#page-7-6) meta-data (i.e. processed Machine and Execution Manifests), and shall only allow starting [Executables](#page-8-0) that passed validation check.

[Execution Management](#page-7-6) takes over the responsibility from [Operating](#page-8-12) [System](#page-8-12) and/or boot loader for [AUTOSAR Adaptive Platform](#page-8-2) startup and hence for keeping the platform trusted. [Execution Management](#page-7-6) is the only [AUTOSAR Adaptive Platform](#page-8-2) entity allowed to start [Executables](#page-8-0) and therefore responsible for the continuation of trust for the [AUTOSAR Adaptive](#page-8-2)

For each instance of an [Executable](#page-8-0), [Execution Management](#page-7-6) shall allocate one POSIX process. Furthermore process specific properties (like priority, scheduling policy and access rights) shall be assigned based on the

<span id="page-11-2"></span>**[RS\_EM\_00015]**{DRAFT}**[Execution Management](#page-7-6) shall support integrity and au-**

*Use Case:* Support deployment of prototype (unsigned) software during system

**tion of OS resource budgets for [process](#page-7-1) and groups of [processes](#page-7-1).** d

single [process](#page-7-1) and groups of [processs](#page-7-1).

<span id="page-11-0"></span>**[RS\_EM\_00005]**{DRAFT} **[Execution Management](#page-7-6) shall support the configura-**

*Use Case:* Like cgroups (based on containers which contain one or more processes) and

c*[\(RS\\_Main\\_00002,](#page-18-7) [RS\\_Main\\_00010,](#page-18-1) [RS\\_Main\\_00106,](#page-18-8) [RS\\_Main\\_00340,](#page-19-2) [RS\\_Main\\_-](#page-18-4)*

<span id="page-11-1"></span>**[RS\_EM\_00008]**{DRAFT} **[Execution Management](#page-7-6) shall support the binding of**

[Execution Management](#page-7-6) shall allow the binding of threads to specific set of processor cores based on configuration in the [Execution Manifest](#page-8-10). The

**all threads of a given process to a specified set of processor cores.** d

binding granularity shall be at process level.

*Rationale:* Mechanism to influence load balancing, reaction times, and latencies.

*Use Case:* Assign two parallel threads to two processor cores to achieve true parallelism. 5

12 of 23 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

Based on the [Execution Manifest](#page-8-10), [Execution Management](#page-7-6) shall allocate OS resources to the [process](#page-7-1). The allocation shall be possible for

[Execution Management](#page-7-6) shall support configurable integrity and authenticity

monitoring for all [Executables](#page-8-0) and their corresponding [Execution](#page-7-6) [Management](#page-7-6) meta-data (i.e. processed Machine and Execution Manifests).

[Execution Management](#page-7-6) takes over the responsibility from [Operating](#page-8-12) [System](#page-8-12) and/or boot loader for [AUTOSAR Adaptive Platform](#page-8-2) startup and hence for keeping the platform trusted. [Execution Management](#page-7-6) is the only [AUTOSAR Adaptive Platform](#page-8-2) entity allowed to start [Executables](#page-8-0) and therefore responsible for the continuation of trust for the [AUTOSAR Adaptive](#page-8-2) [Platform](#page-8-2). However unsigned SW (or incorrectly signed SW) may at times be used and to allow this, [Execution Management](#page-7-6) should optionally support execution. However the presence of such deployments should be noted.

**thenticity monitoring.** d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* –

*Dependencies:* –

*[00150,](#page-18-4) [RS\\_SAF\\_10008\)](#page-21-2)*

*Dependencies:* –

development.

c*[\(RS\\_Main\\_00170,](#page-18-5) [RS\\_Main\\_00514,](#page-20-0) [RS\\_Main\\_00180\)](#page-18-6)*

*Rationale:* Real-time guarantees shall be defined

ulimit.

–

–

4

c*[\(RS\\_Main\\_00010,](#page-18-1) [RS\\_Main\\_00050,](#page-18-9) [RS\\_Main\\_00106,](#page-18-8) [RS\\_Main\\_00320,](#page-19-0) [RS\\_Main\\_-](#page-20-1)*

<span id="page-12-2"></span>**[RS\_EM\_00009]**{DRAFT} **[Execution Management](#page-7-6) shall ensure it is the sole en-**

shall prevent such child [processes](#page-7-1) from directly starting other processes.

required isolation of temporal and spatial properties. Only [Execution](#page-7-6)

[Execution Management](#page-7-6) needs full control of starting applications to ensure

It shall be possible to start more than one [Modelled Process](#page-7-2) from a single [Executable](#page-8-0). Instance specific information is described in [Modelled](#page-7-2)

Self-initiated graceful shutdown enables a [process](#page-7-1) to free allocated dedicated

[Machine](#page-8-1)/vehicle. Self-initiated [process](#page-7-1) shutdown is, by definition, only be

resources and inform other interacting entities about its shutdown (e.g.

de-registering a service) to create a consistent state within the

5

13 of 23 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

*Description:* [Execution Management](#page-7-6) is responsible for starting child [processes](#page-7-1) and

*Use Case:* Segregation between applications with different safety and/or security

c*[\(RS\\_Main\\_00010,](#page-18-1) [RS\\_Main\\_00011,](#page-18-10) [RS\\_Main\\_00049,](#page-18-2) [RS\\_Main\\_00150,](#page-18-4) [RS\\_SAF\\_-](#page-20-2)*

<span id="page-12-0"></span>**[RS\_EM\_00010] [Execution Management](#page-7-6) shall support multiple instances of**

*Use Case:* Redundancy of an [Executable](#page-8-0) by parallel execution of two instances.

<span id="page-12-1"></span>**[RS\_EM\_00011] [Execution Management](#page-7-6) shall support self-initiated graceful**

*Description:* [Execution Management](#page-7-6) shall support self-initiated graceful shutdown of

c*[\(RS\\_Main\\_00002,](#page-18-7) [RS\\_Main\\_00049,](#page-18-2) [RS\\_Main\\_00106,](#page-18-8) [RS\\_Main\\_00501\)](#page-20-1)*

[Management](#page-7-6) shall start [processes](#page-7-1).

[Process](#page-7-2) startup configuration.

initiated by the [process](#page-7-1) itself.

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*[10001,](#page-20-2) [RS\\_SAF\\_10008\)](#page-21-2)*

**[Executables](#page-8-0).** d

*Dependencies:* –

*Description:*

*Supporting Material:*

*Rationale:*

–

**tity starting [processes](#page-7-1).** d

*[00501,](#page-20-1) [RS\\_Main\\_00150,](#page-18-4) [RS\\_SAF\\_10008\)](#page-21-2)*

properties.

–

*Rationale:* Avoid code duplication.

–

[processes](#page-7-1).

**shutdown of [processes](#page-7-1).** d

4

<span id="page-13-1"></span>**[RS\_EM\_00100] [Execution Management](#page-7-6) shall support the ordered startup and**

*Description:* [Execution Management](#page-7-6) shall support the ordered startup and shutdown of

*Use Case:* An [Executable](#page-8-0) needs a specific functional cluster to be up and running

<span id="page-13-2"></span>**[RS\_EM\_00050]**{DRAFT} **[Execution Management](#page-7-6) shall perform [Machine](#page-8-1)-wide**

*Description:* [Execution Management](#page-7-6) shall provide an API for a [process](#page-7-1) to register its activities for being able to coordinate their execution.

necessary [Machine](#page-8-1)-wide view for the coordination.

14 of 23 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

Usage of computation resources within the running [processes](#page-7-1) shall be managed in the [Machine](#page-8-1) to ensure that activities can be coordinated across [processes](#page-7-1). Registration enables [Execution Management](#page-7-6) to form the

c*[\(RS\\_Main\\_00002,](#page-18-7) [RS\\_Main\\_00049,](#page-18-2) [RS\\_Main\\_00340,](#page-19-2) [RS\\_Main\\_00460\)](#page-19-3)*

*Rationale:* Coordinated scheduling of activities across [Executables](#page-8-0).

Ensure that startup and shutdown dependencies between [Executable](#page-8-0) instances are respected, if an execution dependency is specified in the [Execution Manifest](#page-8-10) of an [Executable](#page-8-0) instance. If no execution

dependency is specified between [Executable](#page-8-0) instances, they can be started

*Use Case:* The process of an [Executable](#page-8-0) instance is finished and shuts down itself.

*Dependencies:* –

–

c*[\(RS\\_Main\\_00002,](#page-18-7) [RS\\_Main\\_00049\)](#page-18-2)*

–

**coordination of [processes](#page-7-1).** d

–

c*[\(RS\\_Main\\_00460,](#page-19-3) [RS\\_SAF\\_10008\)](#page-21-2)*

[Executable](#page-8-0) instances.

before it can be started.

and stopped in an arbitrary order.

**shutdown of [processes](#page-7-1).** d

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

<span id="page-13-0"></span>**4.2.2 Execution**

*Dependencies:* –

*Use Case:*

*Supporting Material:*

<span id="page-14-1"></span>**[RS\_EM\_00051]**{DRAFT} **[Execution Management](#page-7-6) shall provide APIs to the [pro-](#page-7-1)**

*Description:* [Execution Management](#page-7-6) shall provide an API for configuring the trigger

*Rationale:* [Execution Management](#page-7-6) shall have the information when to schedule the

<span id="page-14-2"></span>**[RS\_EM\_00052]**{DRAFT} **[Execution Management](#page-7-6) shall provide APIs to the [pro-](#page-7-1)**

*Description:* [Execution Management](#page-7-6) shall provide an API for configuring the cyclic

*Rationale:* [Execution Management](#page-7-6) shall have the information when to schedule the

<span id="page-14-0"></span>**[RS\_EM\_00053]**{DRAFT} **[Execution Management](#page-7-6) shall provide APIs to the [pro-](#page-7-1)**

High ASIL systems require safety mechanism like software lockstep to be implemented on non-automotive grade microprocessors. The redundant

execution shall guarantee deterministic, i.e. reproducible results.

15 of 23 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

**[cess](#page-7-1) to support deterministic redundant execution of [processes](#page-7-1).** d

*Use Case:* Redundant execution of activities to implement software lockstep

redundant execution of [processes](#page-7-1).

*Description:* [Execution Management](#page-7-6) shall provide APIs to support deterministic

**[cess](#page-7-1) for configuring external trigger conditions for its activities.** d

conditions of registered activities.

**[cess](#page-7-1) for configuring cyclic triggering of its activities.** d

triggering of registered activities.

*Use Case:* Execution on data receipt, sequencing of activity execution.

activities.

activities.

*Use Case:* Cyclic execution of activities

–

c*[\(RS\\_Main\\_00050,](#page-18-9) [RS\\_Main\\_00340\)](#page-19-2)*

–

c*[\(RS\\_Main\\_00010,](#page-18-1) [RS\\_Main\\_00501,](#page-20-1) [RS\\_SAF\\_10028\)](#page-21-3)*

–

c*[\(RS\\_Main\\_00050,](#page-18-9) [RS\\_Main\\_00060\)](#page-18-11)*

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Supporting Material:*

<span id="page-15-1"></span>**[RS\_EM\_00113]**{DRAFT} **[Execution Management](#page-7-6) shall support time-triggered**

need to contain at least external timers, but are not limited to.

<span id="page-15-0"></span>**[RS\_EM\_00111]**{DRAFT} **[Execution Management](#page-7-6) shall assist identification of**

16 of 23 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

Algorithms in processes can be time-triggered. The OS needs to provide mechanisms to allow the time-triggered execution of applications. The triggers

[Adaptive Applications](#page-8-3) shall be identifiable, for example by [Identity](#page-7-8) [and Access Management](#page-7-8), during runtime so that access restrictions can be enforced. [Execution Management](#page-7-6) spawns runtime processes based on [Execution Manifest](#page-8-10). [Execution Management](#page-7-6) is qualified to assist [AUTOSAR Adaptive Platform](#page-8-2) software, such as [Identity and Access](#page-7-8)

[Adaptive Applications](#page-8-3) shall be identifiable by [Identity and Access](#page-7-8) [Management](#page-7-8) on the basis of their runtime representation as spawned by

App A requests access on [Service Interface](#page-8-13). [Identity and Access](#page-7-8) [Management](#page-7-8) is able to retrieve runtime information of App A, e.g. POSIX pid or cryptographic token. [Execution Management](#page-7-6) assists [Identity and](#page-7-8) [Access Management](#page-7-8) by resolving this runtime information to the [Adaptive](#page-8-3)

[Management](#page-7-8), by providing information about the link between runtime

*Description:* [Execution Management](#page-7-6) shall facilitate time-triggered periodic execution.

*Use Case:* Redundant execution of activities to implement software lockstep

representation and [Modelled Process](#page-7-2).

[Execution Management](#page-7-6).

[Application](#page-8-3).

c*[\(RS\\_Main\\_00170,](#page-18-5) [RS\\_Main\\_00514,](#page-20-0) [RS\\_Main\\_00420\)](#page-19-1)*

–

**execution.** d

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

–

**[processes](#page-7-1) during [Machine](#page-8-1) runtime.** d

c*[\(RS\\_Main\\_00010,](#page-18-1) [RS\\_Main\\_00501,](#page-20-1) [RS\\_SAF\\_10028\)](#page-21-3)*

<span id="page-16-2"></span>**[RS\_EM\_00101]**{DRAFT} **[Execution Management](#page-7-6) shall support [State Man-](#page-7-5)**

*Description:* [Execution Management](#page-7-6) shall provide an interface to [State Management](#page-7-5) to request a change in [Function Group State](#page-7-4).

*Use Case:* Provide a mechanism to define modes of operation of the [Machine](#page-8-1).

their functionality can be started.

functionality can be started.

<span id="page-16-1"></span>**[RS\_EM\_00103] [Execution Management](#page-7-6) shall support [process](#page-7-1) lifecycle man-**

Coordination and tracking of lifecycle phases enables [Execution](#page-7-6)

running before other executable [processes](#page-7-1) which depend on their

c*[\(RS\\_Main\\_00049,](#page-18-2) [RS\\_Main\\_00050,](#page-18-9) [RS\\_Main\\_00106,](#page-18-8) [RS\\_Main\\_00460,](#page-19-3) [RS\\_EM\\_-](#page-17-3)*

17 of 23 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

To support the starting and stopping of [processes](#page-7-1) based on declared

an interface to request [Function Group State](#page-7-4) (including [Machine](#page-7-9) [State](#page-7-9)) changes by the [State Management](#page-7-5) fuctional cluster. In response to state change requests, [Execution Management](#page-7-6) ensures that only the required set of [Application](#page-8-5) [processes](#page-7-1) are running in any given operation conditions and therefore platform resources are saved for relevant [processes](#page-7-1).

[Function Group State](#page-7-4) dependencies, [Execution Management](#page-7-6) provides

The lifecycle of a [process](#page-7-1) consists of its initialization, running and terminating (shutdown) phases. As well as supporting transitions between these phases of the [process](#page-7-1) lifecycle, [Execution Management](#page-7-6) should ensure that phases, e.g. the startup and shutdown, of [processes](#page-7-1) can be coordinated between groups of [processes](#page-7-1) which shall run in the same [Machine State](#page-7-9) or [Function Group State](#page-7-4). Coordination and tracking of lifecycle phases enables [Execution Management](#page-7-6) to ensure that [Executable](#page-8-0)'s [processes](#page-7-1) are fully established and running before other [processes](#page-7-1) which depend on

[Management](#page-7-6) to ensure that Executable [processes](#page-7-1) are fully established and

<span id="page-16-0"></span>**4.2.3 State Management**

**[agement](#page-7-5) functionality.** d

*Rationale:*

*Supporting Material:*

**agement.** d

*Description:*

*Rationale:*

*Use Case: Supporting Material:*

*[00151\)](#page-17-3)*

*Dependencies:* –

–

*Dependencies:* –

c*[\(RS\\_Main\\_00460\)](#page-19-3)*

–

<span id="page-17-0"></span>**4.2.4 Error Handling**

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-18-10)*

**on the platform.** d

*Rationale:*

*Use Case:*

*Supporting Material:*

*AppliesTo:* AP *Dependencies:* EM

c*[\(RS\\_SAF\\_10001\)](#page-20-2)*

–

<span id="page-17-4"></span>**[RS\_EM\_00150]**{DRAFT} **Error Handling.** d

–

<span id="page-17-1"></span>**4.2.5 Support for Diagnostics**

ments are replaced by the ones from [\[5\]](#page-22-5).

<span id="page-17-2"></span>**4.3 Non-Functional Requirements**

implemented with an ASIL C.

unrecoverable errors.

*Description:* [Execution Management](#page-7-6) shall support error handling including

startup so that the misconfiguration can be resolved.

Support for Diagnostics is handled by [State Management](#page-7-5) and therefore the require-

<span id="page-17-3"></span>**[RS\_EM\_00151]**{DRAFT} **Execution Management shall be implemented at least according the highest safety integrity level from any process that is supported**

*Description:* Execution Management shall be implemented at least according the highest

safety integrity level from any process that is supported on the platform.

execute the ASIL C, B and the QM application, therefore EM shall be

18 of 23 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

EM manages process instantiation and termination of all the processes and therefore needs to be developed and executed according to the same safety standards as the highest rated safety application managed by EM in the system

An ASIL C, B and QM Application is running on the adaptive Platform. EM shall

[Execution Management](#page-7-6) may face conditions where it has no mechanism to recover the system. These situations are typically expected to result from a misconfigured system and therefore a suitable response might be to halt

[Execution Management](#page-7-6) can not start PHM or [State Management](#page-7-5) and hence the platform as a whole cannot be started, it is not possible to recover from this situation hence [Execution Management](#page-7-6) must halt startup.

[\[RS\\_EM\\_00103\]](#page-16-1)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_00051\]](#page-14-1)

[\[RS\\_EM\\_00111\]](#page-15-0)

[\[RS\\_EM\\_00005\]](#page-11-0) [\[RS\\_EM\\_00010\]](#page-12-0) [\[RS\\_EM\\_00011\]](#page-12-1) [\[RS\\_EM\\_00100\]](#page-13-1)

[\[RS\\_EM\\_00008\]](#page-11-1) [\[RS\\_EM\\_00009\]](#page-12-2) [\[RS\\_EM\\_00053\]](#page-14-0) [\[RS\\_EM\\_00113\]](#page-15-1)

[\[RS\\_EM\\_00009\]](#page-12-2) [\[RS\\_EM\\_00150\]](#page-17-4)

[\[RS\\_EM\\_00002\]](#page-10-3) [\[RS\\_EM\\_00009\]](#page-12-2) [\[RS\\_EM\\_00010\]](#page-12-0) [\[RS\\_EM\\_00011\]](#page-12-1) [\[RS\\_EM\\_00100\]](#page-13-1) [\[RS\\_EM\\_00103\]](#page-16-1)

[\[RS\\_EM\\_00008\]](#page-11-1) [\[RS\\_EM\\_00051\]](#page-14-1) [\[RS\\_EM\\_00052\]](#page-14-2) [\[RS\\_EM\\_00103\]](#page-16-1)

[\[RS\\_EM\\_00005\]](#page-11-0) [\[RS\\_EM\\_00008\]](#page-11-1) [\[RS\\_EM\\_00010\]](#page-12-0) [\[RS\\_EM\\_00103\]](#page-16-1)

[\[RS\\_EM\\_00002\]](#page-10-3) [\[RS\\_EM\\_00005\]](#page-11-0) [\[RS\\_EM\\_00008\]](#page-11-1) [\[RS\\_EM\\_00009\]](#page-12-2)

[\[RS\\_EM\\_00014\]](#page-10-0) [\[RS\\_EM\\_00015\]](#page-11-2)

<span id="page-18-0"></span>**5 Requirements Tracing**

cable" to [Execution Management](#page-7-6).

**Requirement Description Satisfied by**

from any process that is supported on the platform.

software platform for high performance computing

speed and high bandwidth communication between

<span id="page-18-13"></span>**[RS\_Main\_00030]** Safety Related Process Support [\[RS\\_EM\\_NA\]](#page-21-4)

Execution Management for running multiple applications

Execution Framework towards applications to implement concurrent application internal

Communication Interface

with new SWCs without recompiling the platform

access to ECU data and

<span id="page-18-3"></span>**[RS\_Main\_00080]** Formal Description Language [\[RS\\_EM\\_00002\]](#page-10-3)

possibility to extend the software

deployment and reallocation of AUTOSAR Application Software

<span id="page-18-6"></span>**[RS\_Main\_00180]** Intellectual Property Protection [\[RS\\_EM\\_00014\]](#page-10-0) [\[RS\\_EM\\_00015\]](#page-11-2)

19 of 23 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

implemented at least according the highest safety integrity level

<span id="page-18-1"></span>**[RS\_Main\_00010]** Safety Mechanisms [\[RS\\_EM\\_00002\]](#page-10-3) [\[RS\\_EM\\_00005\]](#page-11-0)

**[RS\_EM\_00151]** Execution Management shall be

platforms

Systems

executed SW

control flows

<span id="page-18-12"></span>**[RS\_Main\_00026]** AUTOSAR shall support high

<span id="page-18-2"></span>**[RS\_Main\_00049]** AUTOSAR shall provide an

<span id="page-18-9"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an

<span id="page-18-11"></span>**[RS\_Main\_00060]** Standardized Application

<span id="page-18-8"></span>**[RS\_Main\_00106]** AUTOSAR shall provide the

<span id="page-18-4"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-18-5"></span>**[RS\_Main\_00170]** AUTOSAR shall provide secure

services

foundation

<span id="page-18-7"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a

<span id="page-18-10"></span>**[RS\_Main\_00011]** Mechanisms for Reliable

ment of these.

The following tables reference the requirements specified in [\[6\]](#page-22-6) and links to the fulfill-

Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document. Likewise, an entry of [\[RS\\_EM\\_NA\]](#page-21-4) indicates that the source requirement has been evaluated as "not appli-

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_00100\]](#page-13-1)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_00002\]](#page-10-3) [\[RS\\_EM\\_00008\]](#page-11-1)

[\[RS\\_EM\\_00005\]](#page-11-0) [\[RS\\_EM\\_00052\]](#page-14-2)

[\[RS\\_EM\\_00002\]](#page-10-3) [\[RS\\_EM\\_00111\]](#page-15-0)

[\[RS\\_EM\\_00050\]](#page-13-2) [\[RS\\_EM\\_00100\]](#page-13-1) [\[RS\\_EM\\_00101\]](#page-16-2) [\[RS\\_EM\\_00103\]](#page-16-1)

**Requirement Description Satisfied by**

<span id="page-19-5"></span>**[RS\_Main\_00230]** Network Technology Support [\[RS\\_EM\\_NA\]](#page-21-4)

<span id="page-19-7"></span>**[RS\_Main\_00260]** Runtime Diagnostics Means [\[RS\\_EM\\_NA\]](#page-21-4)

<span id="page-19-9"></span>**[RS\_Main\_00270]** Backward Compatibility [\[RS\\_EM\\_NA\]](#page-21-4)

Communication Protocols

exchange formats to support work-share in large inter and intra company development

for data exchange to support work-share in large inter- and intra-company development

hierarchical Application Software

to specify system development

continuous timing requirement

<span id="page-19-16"></span>**[RS\_Main\_00360]** Variant Management Support [\[RS\\_EM\\_NA\]](#page-21-4)

specifications for routines commonly used by Application Software to support sharing and

software standards and

consolidate de-facto standards for basic software functionality

access to non-volatile memory

access to crypto-specific HW

methods to organize mode management on Application, ECU and System level

20 of 23 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

protocols for Intelligent Transportation Systems

roles and activities

provide a predefinition of typical

<span id="page-19-4"></span>**[RS\_Main\_00190]** Non-AUTOSAR Software

Integration

<span id="page-19-6"></span>**[RS\_Main\_00250]** AUTOSAR methodology shall

<span id="page-19-8"></span>**[RS\_Main\_00261]** AUTOSAR shall provide means for calibration

<span id="page-19-10"></span>**[RS\_Main\_00280]** Standardized Automotive

<span id="page-19-11"></span>**[RS\_Main\_00285]** AUTOSAR shall support

<span id="page-19-12"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data

groups

groups

<span id="page-19-0"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats

analysis

Architecture

optimization

<span id="page-19-1"></span>**[RS\_Main\_00420]** AUTOSAR shall use established

<span id="page-19-18"></span>**[RS\_Main\_00440]** AUTOSAR shall standardize

<span id="page-19-19"></span>**[RS\_Main\_00445]** AUTOSAR shall standardize

<span id="page-19-3"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize

and SW

<span id="page-19-2"></span>**[RS\_Main\_00340]** AUTOSAR shall support the

<span id="page-19-15"></span>**[RS\_Main\_00350]** Documented Software

<span id="page-19-17"></span>**[RS\_Main\_00410]** AUTOSAR shall provide

design methods

<span id="page-19-14"></span>**[RS\_Main\_00310]** AUTOSAR shall support

<span id="page-19-13"></span>**[RS\_Main\_00301]** AUTOSAR shall specify profiles

[\[RS\\_EM\\_00008\]](#page-11-1) [\[RS\\_EM\\_00010\]](#page-12-0) [\[RS\\_EM\\_00053\]](#page-14-0) [\[RS\\_EM\\_00113\]](#page-15-1)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_00111\]](#page-15-0)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_NA\]](#page-21-4)

[\[RS\\_EM\\_00009\]](#page-12-2) [\[RS\\_EM\\_00151\]](#page-17-3)

**Requirement Description Satisfied by**

compliant to ISO26262

redundancy concepts

of communication and

<span id="page-20-11"></span>**[RS\_Main\_00510]** Secure Onboard Communication [\[RS\\_EM\\_NA\]](#page-21-4)

and download of data and

<span id="page-20-14"></span>**[RS\_Main\_00653]** Means for Functional Modeling [\[RS\\_EM\\_NA\]](#page-21-4)

service-oriented communication

data-oriented communication

standards for wireless off-board

application software at runtime.

<span id="page-20-0"></span>**[RS\_Main\_00514]** System Security Support [\[RS\\_EM\\_00014\]](#page-10-0) [\[RS\\_EM\\_00015\]](#page-11-2)

<span id="page-20-7"></span>**[RS\_Main\_00491]** Function Monitoring [\[RS\\_EM\\_NA\]](#page-21-4)

<span id="page-20-6"></span>**[RS\_Main\_00490]** AUTOSAR processes shall be

<span id="page-20-8"></span>**[RS\_Main\_00500]** AUTOSAR shall provide naming conventions

<span id="page-20-9"></span>**[RS\_Main\_00503]** AUTOSAR shall support change

virtualization

synchronization

<span id="page-20-1"></span>**[RS\_Main\_00501]** AUTOSAR shall support

<span id="page-20-10"></span>**[RS\_Main\_00507]** Development Collaboration Support

<span id="page-20-12"></span>**[RS\_Main\_00511]** AUTOSAR shall support

<span id="page-20-13"></span>**[RS\_Main\_00512]** AUTOSAR shall support time

<span id="page-20-5"></span>**[RS\_Main\_00650]** AUTOSAR shall support up -

<span id="page-20-15"></span>**[RS\_Main\_01001]** Intra ECU Communication Support

<span id="page-20-16"></span>**[RS\_Main\_01002]** AUTOSAR shall support

<span id="page-20-17"></span>**[RS\_Main\_01003]** AUTOSAR shall support

<span id="page-20-18"></span>**[RS\_Main\_01004]** AUTOSAR shall support

<span id="page-20-19"></span>**[RS\_Main\_01005]** AUTOSAR shall establish

communication

communication

target and onboard

dynamically

<span id="page-20-20"></span>**[RS\_Main\_01007]** AUTOSAR communication shall

<span id="page-20-21"></span>**[RS\_Main\_01008]** AUTOSAR shall provide secure

entities

<span id="page-20-3"></span>**[RS\_Main\_01026]** AUTOSAR shall support tracing

onboard

components.

<span id="page-20-4"></span>**[RS\_Main\_01025]** AUTOSAR shall support

<span id="page-20-2"></span>**[RS\_SAF\_10001]** AUTOSAR shall provide

communication paths

assure quality of service on

communication with off-board

debugging of software on the

and profiling on the target and

mechanisms to support safe initialization of software

21 of 23 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

software

[\[RS\\_EM\\_00005\]](#page-11-0) [\[RS\\_EM\\_00008\]](#page-11-1) [\[RS\\_EM\\_00009\]](#page-12-2) [\[RS\\_EM\\_00050\]](#page-13-2)

[\[RS\\_EM\\_00053\]](#page-14-0) [\[RS\\_EM\\_00113\]](#page-15-1)

[\[RS\\_EM\\_00002\]](#page-10-3)

**Requirement Description Satisfied by**

modules and software

mechanisms to support dependable scheduling of AUTOSAR Adaptive Platform functional-clusters, applications and services and AUTOSAR Classic Platform basic software

modules and software

mechanisms to prevent unintended alteration of data.

<span id="page-21-4"></span>**[RS\_EM\_NA]**{DRAFT} dThese requirements are not applicable as they are not within the scope of this release.c*[\(RS\\_Main\\_01026,](#page-20-3) [RS\\_Main\\_01025,](#page-20-4) [RS\\_Main\\_00650,](#page-20-5) [RS\\_-](#page-18-12) [Main\\_00026,](#page-18-12) [RS\\_Main\\_00030,](#page-18-13) [RS\\_Main\\_00190,](#page-19-4) [RS\\_Main\\_00230,](#page-19-5) [RS\\_Main\\_00250,](#page-19-6) [RS\\_Main\\_00260,](#page-19-7) [RS\\_Main\\_00261,](#page-19-8) [RS\\_Main\\_00270,](#page-19-9) [RS\\_Main\\_00280,](#page-19-10) [RS\\_Main\\_-](#page-19-11) [00285,](#page-19-11) [RS\\_Main\\_00300,](#page-19-12) [RS\\_Main\\_00301,](#page-19-13) [RS\\_Main\\_00310,](#page-19-14) [RS\\_Main\\_00350,](#page-19-15) [RS\\_-](#page-19-16) [Main\\_00360,](#page-19-16) [RS\\_Main\\_00410,](#page-19-17) [RS\\_Main\\_00440,](#page-19-18) [RS\\_Main\\_00445,](#page-19-19) [RS\\_Main\\_00490,](#page-20-6) [RS\\_Main\\_00491,](#page-20-7) [RS\\_Main\\_00500,](#page-20-8) [RS\\_Main\\_00503,](#page-20-9) [RS\\_Main\\_00507,](#page-20-10) [RS\\_Main\\_-](#page-20-11) [00510,](#page-20-11) [RS\\_Main\\_00511,](#page-20-12) [RS\\_Main\\_00512,](#page-20-13) [RS\\_Main\\_00653,](#page-20-14) [RS\\_Main\\_01001,](#page-20-15) [RS\\_-](#page-20-16) [Main\\_01002,](#page-20-16) [RS\\_Main\\_01003,](#page-20-17) [RS\\_Main\\_01004,](#page-20-18) [RS\\_Main\\_01005,](#page-20-19) [RS\\_Main\\_01007,](#page-20-20)*

22 of 23 Document ID 720: AUTOSAR\_RS\_ExecutionManagement

components.

components.

mechanisms to support safe resource management for the AUTOSAR Adaptive Platform functional-clusters, applications and services and AUTOSAR Classic Platform basic software

<span id="page-21-2"></span>**[RS\_SAF\_10008]** AUTOSAR shall provide

<span id="page-21-3"></span>**[RS\_SAF\_10028]** AUTOSAR shall provide

<span id="page-21-1"></span>**[RS\_SAF\_10037]** AUTOSAR shall provide

<span id="page-21-0"></span>**5.1 Not applicable requirements**

*[RS\\_Main\\_01008\)](#page-20-21)*

<span id="page-22-0"></span>**6 References**

<span id="page-22-2"></span>[2] Glossary

<span id="page-22-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-22-4"></span>[4] Explanation of Safety Overview

AUTOSAR\_EXP\_SafetyOverview

<span id="page-22-5"></span>[5] Requirements of State Management AUTOSAR\_RS\_StateManagement

<span id="page-22-3"></span>[3] Specification of Manifest

<span id="page-22-6"></span>[6] Main Requirements

AUTOSAR\_RS\_Main

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_ManifestSpecification

23 of 23 Document ID 720: AUTOSAR\_RS\_ExecutionManagement