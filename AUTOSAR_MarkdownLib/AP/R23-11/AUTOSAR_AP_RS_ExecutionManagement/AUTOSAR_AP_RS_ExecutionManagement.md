• Requirements for deterministic execution

• The right to create child processes can

• Added support for standardized trace

are set to obsolete

points

be configured by integrator

• Changed uptraces to RS\_SAF

• Added: RS\_EM\_00151

• Added: RS\_EM\_00015

• Added: RS\_EM\_00150

RS\_EM\_00103

RS\_EM\_00010

published

5

1 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

• Updated: RS\_EM\_00009 and

• Updated: RS\_EM\_00008 and

• Changed Document Status from Final to

requirements

**Document Title** Requirements on Execution

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 720

Management

**Document Change History**

RS\_EM\_00004, RS\_EM\_00110 and

RS\_EM\_00007 and RS\_EM\_00012

• Minor changes and document clean up

• Minor changes, document clean up

• Removed: RS\_EM\_00003,

• Added: [\[RS\\_EM\\_00014\]](#page-11-0).

• Removed: RS\_EM\_00006,

RS\_EM\_00111.

• Initial release

4

2 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of this document](#page-5-0) 6

[2 Conventions to be used](#page-6-0) 7

[3 Acronyms and abbreviations](#page-8-0) 9

[4 Requirements Specification](#page-10-0) 11

[5 Requirements Tracing](#page-20-0) 21

[6 References](#page-22-0) 23

[7 History of Constraints and Specification Items](#page-23-0) 24

[to AUTOSAR Release 17-03](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.1.1 Added Requirements in 17-03](#page-23-2) . . . . . . . . . . . . . . . . . . 24 [7.1.2 Changed Requirements in 17-03](#page-24-0) . . . . . . . . . . . . . . . . . 25 [7.1.3 Deleted Requirements in 17-03](#page-24-1) . . . . . . . . . . . . . . . . . . 25

[to AUTOSAR Release 17-10](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.2.1 Added Requirements in 17-10](#page-24-3) . . . . . . . . . . . . . . . . . . 25 [7.2.2 Changed Requirements in 17-10](#page-24-4) . . . . . . . . . . . . . . . . . 25 [7.2.3 Deleted Requirements in 17-10](#page-25-0) . . . . . . . . . . . . . . . . . . 26

[to AUTOSAR Release 18-03](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.3.1 Added Requirements in 18-03](#page-25-2) . . . . . . . . . . . . . . . . . . 26 [7.3.2 Changed Requirements in 18-03](#page-25-3) . . . . . . . . . . . . . . . . . 26 [7.3.3 Deleted Requirements in 18-03](#page-25-4) . . . . . . . . . . . . . . . . . . 26

[to AUTOSAR Release 18-10](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.4.1 Added Requirements in 18-10](#page-26-1) . . . . . . . . . . . . . . . . . . 27 [7.4.2 Changed Requirements in 18-10](#page-26-2) . . . . . . . . . . . . . . . . . 27

[7.1 Constraint and Specification Item History of this document according](#page-23-1)

[7.2 Constraint and Specification Item History of this document according](#page-24-2)

[7.3 Constraint and Specification Item History of this document according](#page-25-1)

[7.4 Constraint and Specification Item History of this document according](#page-26-0)

4 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

[5.1 Not applicable requirements](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . 22

[4.1 Functional Overview](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Functional Requirements](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1 Startup and Shutdown of Applications](#page-11-2) . . . . . . . . . . . . . . 12 [4.2.2 Execution](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.2.3 State Management](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.2.4 Error Handling](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [4.2.5 Support for Diagnostics](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . 19 [4.3 Non-Functional Requirements](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . 20

[2.1 Requirements Guidelines](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.1.1 Requirements quality](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . 7 [2.1.2 Requirements identification](#page-6-3) . . . . . . . . . . . . . . . . . . . . 7 [2.1.3 Requirements status](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

[7.4.3 Deleted Requirements in 18-10](#page-27-0) . . . . . . . . . . . . . . . . . . 28

[to AUTOSAR Release 19-03](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.5.1 Added Requirements in 19-03](#page-27-2) . . . . . . . . . . . . . . . . . . 28 [7.5.2 Changed Requirements in 19-03](#page-27-3) . . . . . . . . . . . . . . . . . 28 [7.5.3 Deleted Requirements in 19-03](#page-27-4) . . . . . . . . . . . . . . . . . . 28

[to AUTOSAR Release R19-11](#page-27-5) . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.6.1 Added Requirements in 19-11](#page-27-6) . . . . . . . . . . . . . . . . . . 28 [7.6.2 Changed Requirements in 19-11](#page-28-0) . . . . . . . . . . . . . . . . . 29 [7.6.3 Deleted Requirements in 19-11](#page-28-1) . . . . . . . . . . . . . . . . . . 29

[to AUTOSAR Release R20-11](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.7.1 Added Requirements in R20-11](#page-28-3) . . . . . . . . . . . . . . . . . 29 [7.7.2 Changed Requirements in R20-11](#page-28-4) . . . . . . . . . . . . . . . . 29 [7.7.3 Deleted Requirements in R20-11](#page-28-5) . . . . . . . . . . . . . . . . . 29

[to AUTOSAR Release R21-11](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.8.1 Added Requirements in R21-11](#page-29-1) . . . . . . . . . . . . . . . . . 30 [7.8.2 Changed Requirements in R21-11](#page-29-2) . . . . . . . . . . . . . . . . 30 [7.8.3 Deleted Requirements in R21-11](#page-29-3) . . . . . . . . . . . . . . . . . 30

[to AUTOSAR Release R22-11](#page-29-4) . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.9.1 Added Requirements in R22-11](#page-29-5) . . . . . . . . . . . . . . . . . 30 [7.9.2 Changed Requirements in R22-11](#page-29-6) . . . . . . . . . . . . . . . . 30 [7.9.3 Deleted Requirements in R22-11](#page-30-0) . . . . . . . . . . . . . . . . . 31

[to AUTOSAR Release R23-11](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.10.1 Added Requirements in R23-11](#page-30-2) . . . . . . . . . . . . . . . . . 31 [7.10.2 Changed Requirements in R23-11](#page-30-3) . . . . . . . . . . . . . . . . 31 [7.10.3 Deleted Requirements in R23-11](#page-31-0) . . . . . . . . . . . . . . . . . 32

[7.5 Constraint and Specification Item History of this document according](#page-27-1)

[7.6 Constraint and Specification Item History of this document according](#page-27-5)

[7.7 Constraint and Specification Item History of this document according](#page-28-2)

[7.8 Constraint and Specification Item History of this document according](#page-29-0)

[7.9 Constraint and Specification Item History of this document according](#page-29-4)

[7.10 Constraint and Specification Item History of this document according](#page-30-1)

5 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

<span id="page-5-0"></span>**1 Scope of this document**

police applications platform wide.

This document specifies requirements of the AUTOSAR Adaptive Platform on the Execution Management. The motivation is to provide a standardized way to start, stop and

6 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

<span id="page-6-0"></span>**2 Conventions to be used**

<span id="page-6-1"></span>**2.1 Requirements Guidelines**

<span id="page-6-3"></span>**2.1.2 Requirements identification**

document are to be interpreted as follows.

<span id="page-6-2"></span>**2.1.1 Requirements quality**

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

7 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

place requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

The following requirements are described within this document but not otherwise con-

The functionality described above is subject to modification and will be considered for

8 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

another vendor may omit the same item.

• [\[RS\\_EM\\_00111\]](#page-16-0) – Identification of Processes

inclusion in a future release of this document.

provides.)

<span id="page-7-0"></span>**2.1.3 Requirements status**

sidered in this release:

<span id="page-8-0"></span>**3 Acronyms and abbreviations**

**Term Description**

<span id="page-8-1"></span>process

<span id="page-8-6"></span>Execution Management

<span id="page-8-8"></span>Identity and Access Manage-

<span id="page-8-5"></span>State Management

ment (IAM)

<span id="page-8-3"></span>Function Group

<span id="page-8-4"></span>Function Group State

<span id="page-8-9"></span>Machine State

All technical terms used throughout this document – except the ones listed here – can

A [process](#page-8-1) refers to the OS concept of a running process. **Attention:** [process](#page-8-1) is **not equal** to [Modelled Process](#page-8-2) (see below). Hence each [Modelled Process](#page-8-2) has at some time a related (OS) process but a process may not always have a related

ured to define a sequence for starting and terminating them.

[tive Platform](#page-9-2) and [Adaptive Applications](#page-9-3).

are active on the platform at any given time.

The element of the [AUTOSAR Adaptive Platform](#page-9-2) responsible for the ordered startup and shutdown of the [AUTOSAR Adap-](#page-9-2)

The element defining modes of operation for [AUTOSAR Adap](#page-9-2)[tive Platform](#page-9-2). It allows flexible definition of functions which

A [Adaptive Platform Service](#page-9-4) within the [AUTOSAR Adap-](#page-9-2)

A [Function Group](#page-8-3) is a set of coherent [Modelled Pro](#page-8-2)[cesses](#page-8-2), which need to be controlled consistently. Depending on the state of the [Function Group](#page-8-3), [processes](#page-8-1) (related to

[processes](#page-8-1) can belong to more than one [Function Group](#page-8-4)

"MachineFG" is a [Function Group](#page-8-3) with a predefined name, which is mainly used to control [Machine](#page-9-1) lifecycle and [pro](#page-8-1)[cesses](#page-8-1) of platform level [Applications](#page-9-5). Other [Function](#page-8-3) [Groups](#page-8-3) are sort of general purpose tools used (for example) to

The element of [State Management](#page-8-5) that characterizes the current status of a set of (functionally coherent) user-level [Appli-](#page-9-5)

The set of [Function Groups](#page-8-3) and their [Function Group](#page-8-4) [States](#page-8-4) is machine specific and are configured in [Machine](#page-9-6)

A state of [Function Group](#page-8-3) "MachineFG" with some predefined states (Startup/Shutdown/Restart). This can term can refer to the current state ("The Machine State is ..."), to a specific state ("In Machine State Startup ..."), or to a set of states ("In Machine

are reproducible, assuming a given initial internal state.

the [Modelled Processes](#page-8-2)) are started or terminated.

[State](#page-8-4) (but at exactly one [Function Group](#page-8-3)).

control [processes](#page-8-1) of user level [Applications](#page-9-5).

be found in the official [\[2\]](#page-22-2) AUTOSAR Glossary or [\[3\]](#page-22-3) TPS Manifest Specification.

[Modelled Process](#page-8-2).

[tive Platform](#page-9-2)

[cations](#page-9-5).

[Manifest](#page-9-6).

a given deadline.

Full Determinism Combination of Time and Data Determinism.

[Foundation](#page-9-8)

States Startup or Shutdown ..."). Time Determinism The results of a calculation are guaranteed to be available before

Data Determinism The results of a calculation only depend on the input data and

Communication Management <sup>A</sup> [Functional Cluster](#page-9-7) within the [Adaptive Platform](#page-9-8)

9 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

<span id="page-8-2"></span>Modelled Process A Modelled Process is an instance of an [Executable](#page-9-0) to be executed on a [Machine](#page-9-1).

<span id="page-8-7"></span>Execution Dependency Dependencies between [Executable](#page-9-0) instances can be config-

[Manifest](#page-9-9) file to configure execution of an [Adaptive Appli](#page-9-3)[cation](#page-9-3). An [Execution Manifest](#page-9-10) is created at integration time and deployed onto a [Machine](#page-9-1) together with the [Exe](#page-9-0)[cutable](#page-9-0) to which it is attached. It supports the integration of the [Executable](#page-9-0) code and describes the configuration properties (startup parameters, resource group assignment etc.) of each

[Manifest](#page-9-9) file to configure a [Machine](#page-9-1). The [Machine Man](#page-9-6)[ifest](#page-9-6) holds all configuration information which cannot be as-

[Adaptive Application](#page-9-3) interface to [Execution Manage](#page-8-6)[ment](#page-8-6) to support control of the process-internal cycle, a deterministic worker pool, activation time stamps and random numbers.

An execution platform supporting a continuous chain of trust from boot through to application supporting authentication (that all code executed is from the claimed source) and integrity validation (that prevents tampered code/data from being executed).

[process](#page-8-1), i.e. started instance of that [Executable](#page-9-0).

and for providing an interface to hardware resources.

by [Adaptive Applications](#page-9-3) running in the group.

signed to a specific [Executable](#page-9-0) or [process](#page-8-1).

<span id="page-9-12"></span>Operating System Software responsible for managing [processes](#page-8-1) on a [Machine](#page-9-1)

ResourceGroup Configuration element to enable restrictions on resources uses

ExecutionClient [Adaptive Application](#page-9-3) interface to [Execution Manage-](#page-8-6)

Platform Health Management <sup>A</sup> [Functional Cluster](#page-9-7) within the [Adaptive Platform](#page-9-8)

Service Instance Manifest [Manifest](#page-9-9) file to configure [Service](#page-9-11) usage of an [Adaptive](#page-9-3)

**Table 3.1: Technical Terms**

The following technical terms used throughout this document are defined in the official [\[2\]](#page-22-2) AUTOSAR Glossary or [\[3\]](#page-22-3) TPS Manifest Specification – they are repeated here for

**Table 3.2: Glossary-defined Technical Terms**

<span id="page-9-13"></span>10 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

[ment](#page-8-6).

Process State Lifecycle state of a [Modelled Process](#page-8-2)

[Foundation](#page-9-8)

[Application](#page-9-3).

<span id="page-9-10"></span>Execution Manifest

<span id="page-9-6"></span>Machine Manifest

DeterministicClient

Trusted Platform

tracing purposes.

**Term Description**

<span id="page-9-11"></span><span id="page-9-9"></span><span id="page-9-8"></span><span id="page-9-7"></span><span id="page-9-5"></span><span id="page-9-4"></span><span id="page-9-3"></span><span id="page-9-2"></span><span id="page-9-1"></span><span id="page-9-0"></span>Adaptive Application see [\[2\]](#page-22-2) AUTOSAR Glossary Application see [\[2\]](#page-22-2) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[2\]](#page-22-2) AUTOSAR Glossary Adaptive Platform Foundation see [\[2\]](#page-22-2) AUTOSAR Glossary Manifest see [\[2\]](#page-22-2) AUTOSAR Glossary Executable see [\[2\]](#page-22-2) AUTOSAR Glossary Functional Cluster see [\[2\]](#page-22-2) AUTOSAR Glossary Adaptive Platform Service see [\[2\]](#page-22-2) AUTOSAR Glossary Machine see [\[2\]](#page-22-2) AUTOSAR Glossary Service see [\[2\]](#page-22-2) AUTOSAR Glossary Service Interface see [\[2\]](#page-22-2) AUTOSAR Glossary Service Discovery see [\[2\]](#page-22-2) AUTOSAR Glossary

<span id="page-10-0"></span>**4 Requirements Specification**

ment and application lifecycle management, including:

• Startup and shutdown of [Applications](#page-9-5).

• Privileges and use of access control

through Explanation of Safety Overview [\[4\]](#page-22-4).

• [Machine](#page-9-1) startup and shutdown.

tem.

process.

as a single process.

point)

• State management

The AUTOSAR Adaptive Platform provides services to influence the lifecycle of [Applications](#page-9-5) based on configuration. This document therefore includes requirements that determine the facilities provided by [Execution Management](#page-8-6) to affect the machine-wide startup, shutdown and restart of an [Application](#page-9-5) based on configura-

[Execution Management](#page-8-6) is responsible for all aspects of platform lifecycle manage-

• Required process hierarchy of started services, e.g., init and its child process.

• Provision of process isolation with each instance of an [Executable](#page-9-0) managed

**–** Loading [Executable](#page-9-0) based on a defined [Execution Dependency](#page-8-7).

**–** description and semantics of access control in manifest files

EM, PHM and SM are the main safety relevant functional clusters of the AUTOSAR Adaptive Platform. Consequently, their development may require certain processes to be followed - as recommended in ISO26262. A safety argumentation for the AUTOSAR Adaptive Platform, describing functional safety measures and use-cases is provided

11 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

**–** Conditions for the execution of [Applications](#page-9-5)

**–** Specific requirements until starting an [Executable](#page-9-0) main function (i.e. entry

**–** [Execution Management](#page-8-6) is the initial ("boot") process of the operating sys-

**–** after booting. The boot process in this case corresponds to machine init

<span id="page-10-1"></span>**4.1 Functional Overview**

tion.

<span id="page-11-1"></span>**4.2 Functional Requirements**

<span id="page-11-2"></span>**4.2.1 Startup and Shutdown of Applications**

**the execution of each [Modelled Process](#page-8-2).** d

[Execution Manifest](#page-9-10).

*Rationale:* Isolation of [Executable](#page-9-0) instances from each other.

*Use Case:* Safety and security related [Applications](#page-9-5) require isolation.

[agement](#page-8-6) functionality.

*Description:*

*Supporting Material:*

**form.** d

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

–

*[00150,](#page-20-5) [RS\\_Main\\_00420,](#page-20-6) [RS\\_SAF\\_10037\)](#page-21-1)*

[Platform](#page-9-2).

–

[Adaptive Platform](#page-9-2).

c*[\(RS\\_Main\\_00170,](#page-20-7) [RS\\_Main\\_00514,](#page-20-8) [RS\\_Main\\_00180\)](#page-20-9)*

This section describes all requirements driving the work to define [Execution Man-](#page-8-6)

<span id="page-11-3"></span>**[RS\_EM\_00002]**{DRAFT} **[Execution Management](#page-8-6) shall set-up one process for**

c*[\(RS\\_Main\\_00010,](#page-20-1) [RS\\_Main\\_00049,](#page-20-2) [RS\\_Main\\_00080,](#page-20-3) [RS\\_Main\\_00320,](#page-20-4) [RS\\_Main\\_-](#page-20-5)*

<span id="page-11-0"></span>**[RS\_EM\_00014]**{DRAFT} **[Execution Management](#page-8-6) shall support a Trusted Plat-**

*Use Case:* Verify the integrity and authenticity of software deployed on [AUTOSAR](#page-9-2)

12 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

[Execution Management](#page-8-6) shall ensure that integrity and authenticity are checked for all [Executables](#page-9-0) and their corresponding [Execution](#page-8-6)

[Management](#page-8-6) meta-data (i.e. processed Machine and Execution Manifests), and shall only allow starting [Executables](#page-9-0) that passed validation check.

[Execution Management](#page-8-6) takes over the responsibility from [Operating](#page-9-12) [System](#page-9-12) and/or boot loader for [AUTOSAR Adaptive Platform](#page-9-2) startup and hence for keeping the platform trusted. [Execution Management](#page-8-6) is the only [AUTOSAR Adaptive Platform](#page-9-2) entity allowed to start [Executables](#page-9-0) and therefore responsible for the continuation of trust for the [AUTOSAR Adaptive](#page-9-2)

For each instance of an [Executable](#page-9-0), [Execution Management](#page-8-6) shall allocate one POSIX process. Furthermore process specific properties (like priority, scheduling policy and access rights) shall be assigned based on the

<span id="page-12-2"></span>**[RS\_EM\_00015]**{DRAFT}**[Execution Management](#page-8-6) shall support integrity and au-**

*Use Case:* Support deployment of prototype (unsigned) software during system

**tion of OS resource budgets for [process](#page-8-1) and groups of [processes](#page-8-1).** d

single [process](#page-8-1) and groups of [processs](#page-8-1).

<span id="page-12-0"></span>**[RS\_EM\_00005]**{DRAFT} **[Execution Management](#page-8-6) shall support the configura-**

*Use Case:* Like cgroups (based on containers which contain one or more processes) and

c*[\(RS\\_Main\\_00002,](#page-20-10) [RS\\_Main\\_00010,](#page-20-1) [RS\\_Main\\_00106,](#page-20-11) [RS\\_Main\\_00340,](#page-20-12) [RS\\_Main\\_-](#page-20-5)*

<span id="page-12-1"></span>**[RS\_EM\_00008]**{DRAFT} **[Execution Management](#page-8-6) shall support the binding of**

[Execution Management](#page-8-6) shall allow the binding of threads to specific set of processor cores based on configuration in the [Execution Manifest](#page-9-10). The

**all threads of a given process to a specified set of processor cores.** d

binding granularity shall be at process level.

between cores available on the [Machine](#page-9-1).

*Rationale:* Mechanism to influence load balancing, reaction times, and latencies.

*Use Case:* <sup>A</sup> [process](#page-8-1) can be assigned to designated cores to limit thread migration

5

13 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

Based on the [Execution Manifest](#page-9-10), [Execution Management](#page-8-6) shall allocate OS resources to the [process](#page-8-1). The allocation shall be possible for

[Execution Management](#page-8-6) shall support configurable integrity and authenticity

monitoring for all [Executables](#page-9-0) and their corresponding [Execution](#page-8-6) [Management](#page-8-6) meta-data (i.e. processed Machine and Execution Manifests).

[Execution Management](#page-8-6) takes over the responsibility from [Operating](#page-9-12) [System](#page-9-12) and/or boot loader for [AUTOSAR Adaptive Platform](#page-9-2) startup and hence for keeping the platform trusted. [Execution Management](#page-8-6) is the only [AUTOSAR Adaptive Platform](#page-9-2) entity allowed to start [Executables](#page-9-0) and therefore responsible for the continuation of trust for the [AUTOSAR Adaptive](#page-9-2) [Platform](#page-9-2). However unsigned SW (or incorrectly signed SW) may at times be used and to allow this, [Execution Management](#page-8-6) should optionally support execution. However the presence of such deployments should be noted.

**thenticity monitoring.** d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* –

*Dependencies:* –

*[00150,](#page-20-5) [RS\\_SAF\\_10008\)](#page-21-2)*

*Dependencies:* –

development.

c*[\(RS\\_Main\\_00170,](#page-20-7) [RS\\_Main\\_00514,](#page-20-8) [RS\\_Main\\_00180\)](#page-20-9)*

*Rationale:* Real-time guarantees shall be defined

ulimit.

–

–

4

c*[\(RS\\_Main\\_00010,](#page-20-1) [RS\\_Main\\_00050,](#page-20-13) [RS\\_Main\\_00106,](#page-20-11) [RS\\_Main\\_00320,](#page-20-4) [RS\\_Main\\_-](#page-20-14)*

<span id="page-13-1"></span>**[RS\_EM\_00009]**{DRAFT} **[Execution Management](#page-8-6) shall control the right to cre-**

*Use Case:* Segregation between applications with different safety and/or security

c*[\(RS\\_Main\\_00010,](#page-20-1) [RS\\_Main\\_00011,](#page-20-15) [RS\\_Main\\_00049,](#page-20-2) [RS\\_Main\\_00150,](#page-20-5) [RS\\_SAF\\_-](#page-21-3)*

<span id="page-13-0"></span>**[RS\_EM\_00010] [Execution Management](#page-8-6) shall support multiple instances of**

*Use Case:* Redundancy of an [Executable](#page-9-0) by parallel execution of two instances.

14 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

c*[\(RS\\_Main\\_00002,](#page-20-10) [RS\\_Main\\_00049,](#page-20-2) [RS\\_Main\\_00106,](#page-20-11) [RS\\_Main\\_00501\)](#page-20-14)*

It shall be possible to start more than one [Modelled Process](#page-8-2) from a single [Executable](#page-9-0). Instance specific information is described in [Modelled](#page-8-2)

[Execution Management](#page-8-6) is responsible for starting child [processes](#page-8-1) and shall prevent such child [processes](#page-8-1) from directly starting other [processes](#page-8-1),

[Execution Management](#page-8-6) needs full control of starting applications to ensure required isolation of temporal and spatial properties. However, existing software may require rights to create child [processes](#page-8-1) and it can be unpractical to modify it for use with [AUTOSAR Adaptive Platform](#page-9-2). For this reason, [Execution Management](#page-8-6) allows selected [processes](#page-8-1) to create child [processes](#page-8-1), but this must be configured by integrator and is not a right that is

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*[10001,](#page-21-3) [RS\\_SAF\\_10008\)](#page-21-2)*

**[Executables](#page-9-0).** d

*Dependencies:* –

*Description:*

*Supporting Material:*

–

*[00501,](#page-20-14) [RS\\_Main\\_00150,](#page-20-5) [RS\\_SAF\\_10008\)](#page-21-2)*

**ate child [processes](#page-8-1) for each [process](#page-8-1) it starts.** d

granted by default.

properties.

–

*Rationale:* Avoid code duplication.

–

unless configured otherwise.

[Process](#page-8-2) startup configuration.

<span id="page-14-1"></span>**[RS\_EM\_00011] [Execution Management](#page-8-6) shall support self-initiated graceful**

Self-initiated graceful shutdown enables a [process](#page-8-1) to free allocated dedicated

[Machine](#page-9-1)/vehicle. Self-initiated [process](#page-8-1) shutdown is, by definition, only be

resources and inform other interacting entities about its shutdown (e.g.

de-registering a service) to create a consistent state within the

*Description:* [Execution Management](#page-8-6) shall support self-initiated graceful shutdown of

*Use Case:* The process of an [Executable](#page-9-0) instance is finished and shuts down itself.

<span id="page-14-2"></span>**[RS\_EM\_00100] [Execution Management](#page-8-6) shall support the ordered startup and**

*Description:* [Execution Management](#page-8-6) shall support the ordered startup and shutdown of

*Use Case:* An [Executable](#page-9-0) needs a specific functional cluster to be up and running

<span id="page-14-3"></span>**[RS\_EM\_00050]**{DRAFT} **[Execution Management](#page-8-6) shall perform [Machine](#page-9-1)-wide**

*Description:* [Execution Management](#page-8-6) shall provide an API for a [process](#page-8-1) to register its activities for being able to coordinate their execution.

5

15 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

c*[\(RS\\_Main\\_00002,](#page-20-10) [RS\\_Main\\_00049,](#page-20-2) [RS\\_Main\\_00340,](#page-20-12) [RS\\_Main\\_00460\)](#page-20-16)*

*Rationale:* Coordinated scheduling of activities across [Executables](#page-9-0).

Ensure that startup and shutdown dependencies between [Executable](#page-9-0) instances are respected, if an execution dependency is specified in the [Execution Manifest](#page-9-10) of an [Executable](#page-9-0) instance. If no execution

dependency is specified between [Executable](#page-9-0) instances, they can be started

**shutdown of [processes](#page-8-1).** d

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

<span id="page-14-0"></span>**4.2.2 Execution**

*Dependencies:* –

*Dependencies:* –

[processes](#page-8-1).

–

c*[\(RS\\_Main\\_00002,](#page-20-10) [RS\\_Main\\_00049\)](#page-20-2)*

–

**coordination of [processes](#page-8-1).** d

**shutdown of [processes](#page-8-1).** d

initiated by the [process](#page-8-1) itself.

[Executable](#page-9-0) instances.

before it can be started.

and stopped in an arbitrary order.

4

<span id="page-15-1"></span>**[RS\_EM\_00051]**{DRAFT} **[Execution Management](#page-8-6) shall provide APIs to the [pro-](#page-8-1)**

*Description:* [Execution Management](#page-8-6) shall provide an API for configuring the trigger

*Rationale:* [Execution Management](#page-8-6) shall have the information when to schedule the

<span id="page-15-2"></span>**[RS\_EM\_00052]**{DRAFT} **[Execution Management](#page-8-6) shall provide APIs to the [pro-](#page-8-1)**

*Description:* [Execution Management](#page-8-6) shall provide an API for configuring the cyclic

*Rationale:* [Execution Management](#page-8-6) shall have the information when to schedule the

<span id="page-15-0"></span>**[RS\_EM\_00053]**{OBSOLETE} **[Execution Management](#page-8-6) shall provide APIs to the**

High ASIL systems require safety mechanism like software lockstep to be implemented on non-automotive grade microprocessors. The redundant

execution shall guarantee deterministic, i.e. reproducible results.

5

16 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

**[process](#page-8-1) to support deterministic redundant execution of [processes](#page-8-1).** d

*Description:* [Execution Management](#page-8-6) shall provide APIs to support deterministic

*Use Case:* Redundant execution of activities to implement software lockstep

redundant execution of [processes](#page-8-1).

necessary [Machine](#page-9-1)-wide view for the coordination.

**[cess](#page-8-1) for configuring external trigger conditions for its activities.** d

conditions of registered activities.

**[cess](#page-8-1) for configuring cyclic triggering of its activities.** d

triggering of registered activities.

*Use Case:* Execution on data receipt, sequencing of activity execution.

Usage of computation resources within the running [processes](#page-8-1) shall be managed in the [Machine](#page-9-1) to ensure that activities can be coordinated across [processes](#page-8-1). Registration enables [Execution Management](#page-8-6) to form the

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Dependencies:* –

*Supporting Material:*

–

c*[\(RS\\_Main\\_00460,](#page-20-16) [RS\\_SAF\\_10008\)](#page-21-2)*

activities.

activities.

*Use Case:* Cyclic execution of activities

–

c*[\(RS\\_Main\\_00050,](#page-20-13) [RS\\_Main\\_00340\)](#page-20-12)*

–

c*[\(RS\\_Main\\_00050,](#page-20-13) [RS\\_Main\\_00060\)](#page-20-17)*

4

<span id="page-16-1"></span>**[RS\_EM\_00113]**{DRAFT} **[Execution Management](#page-8-6) shall support time-triggered**

need to contain at least external timers, but are not limited to.

<span id="page-16-0"></span>**[RS\_EM\_00111]**{DRAFT} **[Execution Management](#page-8-6) shall assist identification of**

17 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

Algorithms in processes can be time-triggered. The OS needs to provide mechanisms to allow the time-triggered execution of applications. The triggers

[Adaptive Applications](#page-9-3) shall be identifiable, for example by [Identity](#page-8-8) [and Access Management](#page-8-8), during runtime so that access restrictions can be enforced. [Execution Management](#page-8-6) spawns runtime processes based on [Execution Manifest](#page-9-10). [Execution Management](#page-8-6) is qualified to assist [AUTOSAR Adaptive Platform](#page-9-2) software, such as [Identity and Access](#page-8-8)

[Adaptive Applications](#page-9-3) shall be identifiable by [Identity and Access](#page-8-8) [Management](#page-8-8) on the basis of their runtime representation as spawned by

App A requests access on [Service Interface](#page-9-13). [Identity and Access](#page-8-8) [Management](#page-8-8) is able to retrieve runtime information of App A, e.g. POSIX pid or cryptographic token. [Execution Management](#page-8-6) assists [Identity and](#page-8-8) [Access Management](#page-8-8) by resolving this runtime information to the [Adaptive](#page-9-3)

[Management](#page-8-8), by providing information about the link between runtime

*Description:* [Execution Management](#page-8-6) shall facilitate time-triggered periodic execution.

*Use Case:* Redundant execution of activities to implement software lockstep

representation and [Modelled Process](#page-8-2).

[Execution Management](#page-8-6).

[Application](#page-9-3).

c*[\(RS\\_Main\\_00170,](#page-20-7) [RS\\_Main\\_00514,](#page-20-8) [RS\\_Main\\_00420\)](#page-20-6)*

–

*Supporting Material:*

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

–

**[processes](#page-8-1) during [Machine](#page-9-1) runtime.** d

c*[\(RS\\_Main\\_00010,](#page-20-1) [RS\\_Main\\_00501,](#page-20-14) [RS\\_SAF\\_10028\)](#page-21-4)*

c*[\(RS\\_Main\\_00010,](#page-20-1) [RS\\_Main\\_00501,](#page-20-14) [RS\\_SAF\\_10028\)](#page-21-4)*

<span id="page-17-2"></span>**[RS\_EM\_00152]**{DRAFT} **[Execution Management](#page-8-6) shall support standardized**

*Description:* [Execution Management](#page-8-6) shall support standardized trace points throughout

*Use Case:* Tracing and timing analysis of different [Applications](#page-9-5) and [Functional](#page-9-7)

<span id="page-17-1"></span>**[RS\_EM\_00101]**{DRAFT} **[Execution Management](#page-8-6) shall support [State Man-](#page-8-5)**

*Description:* [Execution Management](#page-8-6) shall provide an interface to [State Management](#page-8-5) to request a change in [Function Group State](#page-8-4).

*Use Case:* Provide a mechanism to define modes of operation of the [Machine](#page-9-1).

18 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

To support the starting and stopping of [processes](#page-8-1) based on declared

an interface to request [Function Group State](#page-8-4) (including [Machine](#page-8-9) [State](#page-8-9)) changes by the [State Management](#page-8-5) fuctional cluster. In response to state change requests, [Execution Management](#page-8-6) ensures that only the required set of [Application](#page-9-5) [processes](#page-8-1) are running in any given operation conditions and therefore platform resources are saved for relevant [processes](#page-8-1).

[Function Group State](#page-8-4) dependencies, [Execution Management](#page-8-6) provides

Providing standardized trace points in a [Functional Cluster](#page-9-7) allows comparison of timing in different implementations upon state changes, such as

upon application process creation, initialization, and termination.

**trace points throughout the state transitions.** d

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00460\)](#page-20-16)*

–

c*[\(RS\\_Main\\_01026\)](#page-20-18)*

*Dependencies:* ara::log

<span id="page-17-0"></span>**4.2.3 State Management**

**[agement](#page-8-5) functionality.** d

–

the state transitions.

[Clusters](#page-9-7) behavior.

<span id="page-18-3"></span>**[RS\_EM\_00103] [Execution Management](#page-8-6) shall support [process](#page-8-1) lifecycle man-**

Coordination and tracking of lifecycle phases enables [Execution](#page-8-6)

running before other executable [processes](#page-8-1) which depend on their

their functionality can be started.

c*[\(RS\\_Main\\_00049,](#page-20-2) [RS\\_Main\\_00050,](#page-20-13) [RS\\_Main\\_00106,](#page-20-11) [RS\\_Main\\_00460\)](#page-20-16)*

*Description:* [Execution Management](#page-8-6) shall support error handling including

startup so that the misconfiguration can be resolved.

Support for Diagnostics is handled by [State Management](#page-8-5) and therefore the require-

19 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

functionality can be started.

The lifecycle of a [process](#page-8-1) consists of its initialization, running and terminating (shutdown) phases. As well as supporting transitions between these phases of the [process](#page-8-1) lifecycle, [Execution Management](#page-8-6) should ensure that phases, e.g. the startup and shutdown, of [processes](#page-8-1) can be coordinated between groups of [processes](#page-8-1) which shall run in the same [Machine State](#page-8-9) or [Function Group State](#page-8-4). Coordination and tracking of lifecycle phases enables [Execution Management](#page-8-6) to ensure that [Executable](#page-9-0)'s [processes](#page-8-1) are fully established and running before other [processes](#page-8-1) which depend on

[Management](#page-8-6) to ensure that Executable [processes](#page-8-1) are fully established and

[Execution Management](#page-8-6) may face conditions where it has no mechanism to recover the system. These situations are typically expected to result from a misconfigured system and therefore a suitable response might be to halt

[Execution Management](#page-8-6) can not start PHM or [State Management](#page-8-5) and hence the platform as a whole cannot be started, it is not possible to recover from this situation hence [Execution Management](#page-8-6) must halt startup.

**agement.** d

*Description:*

*Rationale:*

*Use Case: Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-20-15)*

*Dependencies:* –

<span id="page-18-0"></span>**4.2.4 Error Handling**

–

<span id="page-18-2"></span>**[RS\_EM\_00150]**{DRAFT} **Error Handling.** d

–

<span id="page-18-1"></span>**4.2.5 Support for Diagnostics**

ments are replaced by the ones from [\[5\]](#page-22-5).

unrecoverable errors.

<span id="page-19-0"></span>**4.3 Non-Functional Requirements**

ASIL C.

–

**on the platform.** d

*Rationale:*

*Use Case:*

*Supporting Material:*

*AppliesTo:* AP *Dependencies:* EM

c*[\(RS\\_SAF\\_10001\)](#page-21-3)*

<span id="page-19-1"></span>**[RS\_EM\_00151]**{DRAFT} **Execution Management shall be implemented at least according the highest safety integrity level from any process that is supported**

*Description:* [Execution Management](#page-8-6) shall be implemented at least according the highest

managed by [Execution Management](#page-8-6) in the system.

20 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

safety integrity level from any [process](#page-8-1) that is supported on the platform.

all the [processes](#page-8-1) and therefore needs to be developed and executed

An ASIL C, B and QM Application is running on the AUTOSAR Adaptive Platform. Execution Management shall execute the ASIL C, B and the QM application, therefore Execution Management shall be implemented with an

[Execution Management](#page-8-6) manages [process](#page-8-1) instantiation and termination of

according to the same safety standards as the highest rated safety application

[\[RS\\_EM\\_00005\]](#page-12-0) [\[RS\\_EM\\_00010\]](#page-13-0) [\[RS\\_EM\\_00011\]](#page-14-1)

[\[RS\\_EM\\_00009\]](#page-13-1) [\[RS\\_EM\\_00053\]](#page-15-0) [\[RS\\_EM\\_00113\]](#page-16-1)

[\[RS\\_EM\\_00002\]](#page-11-3) [\[RS\\_EM\\_00009\]](#page-13-1) [\[RS\\_EM\\_00010\]](#page-13-0) [\[RS\\_EM\\_00011\]](#page-14-1) [\[RS\\_EM\\_00100\]](#page-14-2) [\[RS\\_EM\\_00103\]](#page-18-3)

[\[RS\\_EM\\_00008\]](#page-12-1) [\[RS\\_EM\\_00051\]](#page-15-1) [\[RS\\_EM\\_00052\]](#page-15-2)

[\[RS\\_EM\\_00005\]](#page-12-0) [\[RS\\_EM\\_00008\]](#page-12-1) [\[RS\\_EM\\_00010\]](#page-13-0)

[\[RS\\_EM\\_00002\]](#page-11-3) [\[RS\\_EM\\_00005\]](#page-12-0) [\[RS\\_EM\\_00008\]](#page-12-1)

[\[RS\\_EM\\_00014\]](#page-11-0) [\[RS\\_EM\\_00015\]](#page-12-2) [\[RS\\_EM\\_00111\]](#page-16-0)

[\[RS\\_EM\\_00005\]](#page-12-0) [\[RS\\_EM\\_00052\]](#page-15-2) [\[RS\\_EM\\_00100\]](#page-14-2)

[\[RS\\_EM\\_00050\]](#page-14-3) [\[RS\\_EM\\_00100\]](#page-14-2) [\[RS\\_EM\\_00101\]](#page-17-1)

[\[RS\\_EM\\_00008\]](#page-12-1) [\[RS\\_EM\\_00010\]](#page-13-0) [\[RS\\_EM\\_00053\]](#page-15-0)

[\[RS\\_EM\\_00002\]](#page-11-3) [\[RS\\_EM\\_00008\]](#page-12-1)

[\[RS\\_EM\\_00002\]](#page-11-3) [\[RS\\_EM\\_00111\]](#page-16-0)

[\[RS\\_EM\\_00100\]](#page-14-2)

[\[RS\\_EM\\_00103\]](#page-18-3)

[\[RS\\_EM\\_00051\]](#page-15-1)

[\[RS\\_EM\\_00103\]](#page-18-3)

[\[RS\\_EM\\_00009\]](#page-13-1)

[\[RS\\_EM\\_00103\]](#page-18-3)

[\[RS\\_EM\\_00113\]](#page-16-1)

[\[RS\\_EM\\_00152\]](#page-17-2)

<span id="page-20-0"></span>**5 Requirements Tracing**

cable" to [Execution Management](#page-8-6).

<span id="page-20-10"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a software

<span id="page-20-2"></span>**[RS\_Main\_00049]** AUTOSAR shall provide an Execution

<span id="page-20-13"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an Execution

<span id="page-20-17"></span>**[RS\_Main\_00060]** Standardized Application

<span id="page-20-11"></span>**[RS\_Main\_00106]** AUTOSAR shall provide the

<span id="page-20-5"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-20-7"></span>**[RS\_Main\_00170]** AUTOSAR shall provide secure

<span id="page-20-4"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats to

analysis

functionality

<span id="page-20-16"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods

<span id="page-20-14"></span>**[RS\_Main\_00501]** AUTOSAR shall support redundancy concepts

<span id="page-20-18"></span>**[RS\_Main\_01026]** AUTOSAR shall support tracing and

<span id="page-20-6"></span>**[RS\_Main\_00420]** AUTOSAR shall use established

<span id="page-20-12"></span>**[RS\_Main\_00340]** AUTOSAR shall support the

applications

internal control flows

platform foundation

Communication Interface

<span id="page-20-3"></span>**[RS\_Main\_00080]** Formal Description Language [\[RS\\_EM\\_00002\]](#page-11-3)

deployment and reallocation of AUTOSAR Application Software

access to ECU data and services

specify system development

continuous timing requirement

software standards and consolidate de-facto standards for basic software

to organize mode management on Application, ECU and System level

profiling on the target and onboard

<span id="page-20-8"></span>**[RS\_Main\_00514]** System Security Support [\[RS\\_EM\\_00014\]](#page-11-0) [\[RS\\_EM\\_00015\]](#page-12-2) [\[RS\\_EM\\_00111\]](#page-16-0)

5

21 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

<span id="page-20-9"></span>**[RS\_Main\_00180]** Intellectual Property Protection [\[RS\\_EM\\_00014\]](#page-11-0) [\[RS\\_EM\\_00015\]](#page-12-2)

possibility to extend the software with new SWCs without recompiling the

**Requirement Description Satisfied by**

platform for high performance computing platforms

Management for running multiple

Framework towards applications to implement concurrent application

ment of these.

The following tables reference the requirements specified in [\[6\]](#page-22-6) and links to the fulfill-

Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document. Likewise, an entry of [\[RS\\_EM\\_NA\]](#page-21-5) indicates that the source requirement has been evaluated as "not appli-

<span id="page-20-1"></span>**[RS\_Main\_00010]** Safety Mechanisms [\[RS\\_EM\\_00002\]](#page-11-3) [\[RS\\_EM\\_00005\]](#page-12-0) [\[RS\\_EM\\_00008\]](#page-12-1)

<span id="page-20-15"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_EM\\_00009\]](#page-13-1) [\[RS\\_EM\\_00150\]](#page-18-2)

[\[RS\\_EM\\_00005\]](#page-12-0) [\[RS\\_EM\\_00008\]](#page-12-1) [\[RS\\_EM\\_00009\]](#page-13-1)

[\[RS\\_EM\\_00009\]](#page-13-1) [\[RS\\_EM\\_00151\]](#page-19-1)

[\[RS\\_EM\\_00053\]](#page-15-0) [\[RS\\_EM\\_00113\]](#page-16-1)

[\[RS\\_EM\\_00050\]](#page-14-3)

[\[RS\\_EM\\_00002\]](#page-11-3)

4

**Table 5.1: RequirementsTracing**

<span id="page-21-5"></span>**[RS\_EM\_NA]**{DRAFT} dThese requirements are not applicable as they are not within the scope of this release.c*(RS\_Main\_01025, RS\_Main\_00650, RS\_Main\_00026, RS\_- Main\_00030, RS\_Main\_00190, RS\_Main\_00230, RS\_Main\_00250, RS\_Main\_00260, RS\_Main\_00261, RS\_Main\_00270, RS\_Main\_00280, RS\_Main\_00285, RS\_Main\_- 00300, RS\_Main\_00301, RS\_Main\_00310, RS\_Main\_00350, RS\_Main\_00360, RS\_- Main\_00410, RS\_Main\_00440, RS\_Main\_00445, RS\_Main\_00490, RS\_Main\_00491, RS\_Main\_00500, RS\_Main\_00503, RS\_Main\_00507, RS\_Main\_00510, RS\_Main\_- 00511, RS\_Main\_00512, RS\_Main\_00653, RS\_Main\_01001, RS\_Main\_01002, RS\_- Main\_01003, RS\_Main\_01004, RS\_Main\_01005, RS\_Main\_01007, RS\_Main\_01008)*

22 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

**Requirement Description Satisfied by**

to support safe resource management for the AUTOSAR Adaptive Platform functional-clusters, applications and services and AUTOSAR Classic Platform basic software modules and software

software components.

to support safe initialization of software components.

to support dependable scheduling of AUTOSAR Adaptive Platform functional-clusters, applications and services and AUTOSAR Classic Platform basic software modules and

to prevent unintended alteration of

<span id="page-21-3"></span>**[RS\_SAF\_10001]** AUTOSAR shall provide mechanisms

<span id="page-21-2"></span>**[RS\_SAF\_10008]** AUTOSAR shall provide mechanisms

components.

<span id="page-21-4"></span>**[RS\_SAF\_10028]** AUTOSAR shall provide mechanisms

<span id="page-21-1"></span>**[RS\_SAF\_10037]** AUTOSAR shall provide mechanisms

data.

<span id="page-21-0"></span>**5.1 Not applicable requirements**

<span id="page-22-0"></span>**6 References**

<span id="page-22-2"></span>[2] Glossary

<span id="page-22-1"></span>[1] Standardization Template

<span id="page-22-3"></span>[3] Specification of Manifest

<span id="page-22-6"></span>[6] Main Requirements

AUTOSAR\_FO\_TR\_Glossary

<span id="page-22-4"></span>[4] Explanation of Safety Overview

AUTOSAR\_FO\_RS\_Main

AUTOSAR\_FO\_TPS\_StandardizationTemplate

AUTOSAR\_AP\_TPS\_ManifestSpecification

AUTOSAR\_FO\_EXP\_SafetyOverview

AUTOSAR\_AP\_RS\_StateManagement

23 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

<span id="page-22-5"></span>[5] Requirements of State Management

<span id="page-23-0"></span>**7 History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

[RS\_EM\_00001] The Execution Management shall load Executables

each Executable instance

**cording to AUTOSAR Release 17-03**

<span id="page-23-2"></span>**7.1.1 Added Requirements in 17-03**

**Number Heading**

[\[RS\\_EM\\_00002\]](#page-11-3)

[\[RS\\_EM\\_00005\]](#page-12-0)

[RS\_EM\_00006]

[\[RS\\_EM\\_00008\]](#page-12-1)

[\[RS\\_EM\\_00010\]](#page-13-0)

[\[RS\\_EM\\_00011\]](#page-14-1)

[\[RS\\_EM\\_00100\]](#page-14-2)

[\[RS\\_EM\\_00050\]](#page-14-3)

[\[RS\\_EM\\_00051\]](#page-15-1)

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-23-1"></span>**7.1 Constraint and Specification Item History of this document ac-**

[RS\_EM\_00003] The Execution Management shall support the checking of the integrity of

authorization of Executables at startup of Executable

budgets for Executable and groups of Executables

[RS\_EM\_00007] The Execution Management shall support of the allocation of dedicated resources for the Executable (e.g GPU)

[RS\_EM\_00012] Application Manifest shall support unambiguous identification of Executable

configuring external trigger conditions for its activities 5

24 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

[RS\_EM\_00013] Execution Management shall support configurable recovery actions

Executables at startup of Executable [RS\_EM\_00004] The Execution Management shall support the authentication and

during installation and run-time

[\[RS\\_EM\\_00009\]](#page-13-1) Only Execution Management shall start Executables

Executable instances

Executables

instances

activities.

of Executables

to a specified set of processor cores.

The Execution Management shall set-up one process for the execution of

The Execution Management shall support the configuration of OS resource

The Execution Management shall support the binding of Executable threads

The Execution Management shall support multiple instantiation of

Execution Management shall support self-initiated graceful shutdown of

The Execution Management shall support the ordered startup and shutdown

The Execution Management shall do a system-wide coordination of

The Execution Management shall provide functions to the Executable for

The Execution Management shall support the analysis of available and required OS resource budgets for Executables and groups of Executables

4

configuring cyclic triggering of its activities

[\[RS\\_EM\\_00103\]](#page-18-3) Execution Management shall support application lifecycle management

**Table 7.1: Added Requirements in 17-03**

<span id="page-24-2"></span>**7.2 Constraint and Specification Item History of this document ac-**

**Table 7.2: Added Requirements in 17-10**

25 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

The Execution Management shall provide functions to support redundant

functionality

**cording to AUTOSAR Release 17-10**

execution of Executables

[RS\_EM\_00110] Execution Management shall support diagnostic reset cause

<span id="page-24-0"></span>**7.1.2 Changed Requirements in 17-03**

<span id="page-24-1"></span>**7.1.3 Deleted Requirements in 17-03**

<span id="page-24-3"></span>**7.2.1 Added Requirements in 17-10**

<span id="page-24-4"></span>**7.2.2 Changed Requirements in 17-10**

**Number Heading**

[\[RS\\_EM\\_00053\]](#page-15-0)

none

The Execution Management shall provide functions to the Executable for

The Execution Management shall provide Machine State Management

**Number Heading**

[\[RS\\_EM\\_00052\]](#page-15-2)

[\[RS\\_EM\\_00101\]](#page-17-1)

none

none

<span id="page-25-0"></span>**7.2.3 Deleted Requirements in 17-10**

<span id="page-25-2"></span>**7.3.1 Added Requirements in 18-03**

<span id="page-25-3"></span>**7.3.2 Changed Requirements in 18-03**

<span id="page-25-4"></span>**7.3.3 Deleted Requirements in 18-03**

**Number Heading**

**Number Heading**

**Number Heading**

[\[RS\\_EM\\_00151\]](#page-19-1)

[\[RS\\_EM\\_00101\]](#page-17-1)

[RS\_EM\_00006]

[RS\_EM\_00001] The Execution Management shall load Executables

**cording to AUTOSAR Release 18-03**

[\[RS\\_EM\\_00009\]](#page-13-1) Only Execution Management shall start Executables

functionality

[\[RS\\_EM\\_00103\]](#page-18-3) Execution Management shall support application lifecycle management

**Table 7.3: Deleted Requirements in 17-10**

<span id="page-25-1"></span>**7.3 Constraint and Specification Item History of this document ac-**

**Table 7.4: Added Requirements in 18-03**

[\[RS\\_EM\\_00103\]](#page-18-3) Execution Management shall support application lifecycle management

**Table 7.5: Changed Requirements in 18-03**

5

26 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

[RS\_EM\_00110] Execution Management shall support diagnostic reset cause

during installation and run-time

Execution Management shall be implemented at least according the highest safety integrity level from any process that is supported on the platform.

The Execution Management shall provide Machine State Management

The Execution Management shall support the analysis of available and required OS resource budgets for Executables and groups of Executables

**Number Heading**

4

[RS\_EM\_00007] The Execution Management shall support of the allocation of dedicated resources for the Executable (e.g GPU)

[RS\_EM\_00012] Application Manifest shall support unambiguous identification of Executable

**Table 7.6: Deleted Requirements in 18-03**

<span id="page-26-0"></span>**7.4 Constraint and Specification Item History of this document ac-**

**Table 7.7: Added Requirements in 18-10**

budgets for Executable and groups of Executables

**Table 7.8: Changed Requirements in 18-10**

27 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

[RS\_EM\_00013] Execution Management shall support configurable recovery actions

Execution Management shall assist identification of Processes during

The Execution Management shall set-up one process for the execution of

The Execution Management shall support the configuration of OS resource

Execution Management shall support self-initiated graceful shutdown of

The Execution Management shall provide Machine State Management

**Number Heading**

instances

**cording to AUTOSAR Release 18-10**

Machine runtime

[\[RS\\_EM\\_00014\]](#page-11-0) Execution Management shall support a Trusted Platform

each Executable instance

Executable instances

functionality

<span id="page-26-1"></span>**7.4.1 Added Requirements in 18-10**

<span id="page-26-2"></span>**7.4.2 Changed Requirements in 18-10**

**Number Heading**

**Number Heading**

[\[RS\\_EM\\_00111\]](#page-16-0)

[\[RS\\_EM\\_00002\]](#page-11-3)

[\[RS\\_EM\\_00005\]](#page-12-0)

[\[RS\\_EM\\_00011\]](#page-14-1)

[\[RS\\_EM\\_00101\]](#page-17-1)

<span id="page-27-0"></span>**7.4.3 Deleted Requirements in 18-10**

<span id="page-27-2"></span>**7.5.1 Added Requirements in 19-03**

<span id="page-27-3"></span>**7.5.2 Changed Requirements in 19-03**

<span id="page-27-4"></span>**7.5.3 Deleted Requirements in 19-03**

<span id="page-27-6"></span>**7.6.1 Added Requirements in 19-11**

**Number Heading**

[\[RS\\_EM\\_00008\]](#page-12-1)

none

none

none

[RS\_EM\_00003] The Execution Management shall support the checking of the integrity of

authorization of Executables at startup of Executable **Table 7.9: Deleted Requirements in 18-10**

<span id="page-27-1"></span>**7.5 Constraint and Specification Item History of this document ac-**

The Execution Management shall support the binding of Executable threads

Executables at startup of Executable [RS\_EM\_00004] The Execution Management shall support the authentication and

to a specified set of processor cores.

**Table 7.10: Changed Requirements in 19-03**

<span id="page-27-5"></span>**7.6 Constraint and Specification Item History of this document ac-**

28 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

**cording to AUTOSAR Release R19-11**

**cording to AUTOSAR Release 19-03**

**Number Heading**

<span id="page-28-0"></span>**7.6.2 Changed Requirements in 19-11**

<span id="page-28-1"></span>**7.6.3 Deleted Requirements in 19-11**

<span id="page-28-3"></span>**7.7.1 Added Requirements in R20-11**

<span id="page-28-4"></span>**7.7.2 Changed Requirements in R20-11**

<span id="page-28-5"></span>**7.7.3 Deleted Requirements in R20-11**

**Number Heading**

**Number Heading**

[\[RS\\_EM\\_00150\]](#page-18-2) Error Handling

[\[RS\\_EM\\_00009\]](#page-13-1) Only Execution Management shall start Executables

**cording to AUTOSAR Release R20-11**

**Table 7.11: Changed Requirements in 19-11**

<span id="page-28-2"></span>**7.7 Constraint and Specification Item History of this document ac-**

**Table 7.12: Added Requirements in R20-11**

[\[RS\\_EM\\_00113\]](#page-16-1) Execution Management shall support time-triggered execution

[RS\_EM\_00013] Execution Management shall support configurable recovery actions

**Table 7.13: Deleted Requirements in R20-11**

29 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

**Number Heading**

none

none

<span id="page-29-0"></span>**7.8 Constraint and Specification Item History of this document ac-**

[\[RS\\_EM\\_00015\]](#page-12-2) Execution Management shall support integrity and authenticity monitoring **Table 7.14: Added Requirements in R21-11**

<span id="page-29-4"></span>**7.9 Constraint and Specification Item History of this document ac-**

**Table 7.15: Added Requirements in R22-11**

budgets for [process](#page-8-1) and groups of [processes](#page-8-1). 5

30 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

Execution Management shall be implemented at least according the highest safety integrity level from any process that is supported on the platform.

[Execution Management](#page-8-6) shall set-up one process for the execution of

[Execution Management](#page-8-6) shall support the configuration of OS resource

**cording to AUTOSAR Release R21-11**

**cording to AUTOSAR Release R22-11**

each [Modelled Process](#page-8-2).

<span id="page-29-1"></span>**7.8.1 Added Requirements in R21-11**

<span id="page-29-2"></span>**7.8.2 Changed Requirements in R21-11**

<span id="page-29-3"></span>**7.8.3 Deleted Requirements in R21-11**

<span id="page-29-5"></span>**7.9.1 Added Requirements in R22-11**

<span id="page-29-6"></span>**7.9.2 Changed Requirements in R22-11**

**Number Heading**

**Number Heading**

[\[RS\\_EM\\_00151\]](#page-19-1)

[\[RS\\_EM\\_00002\]](#page-11-3)

[\[RS\\_EM\\_00005\]](#page-12-0)

**Number Heading**

none

none

4

process to a specified set of processor cores.

deterministic redundant execution of [processes](#page-8-1). [\[RS\\_EM\\_00103\]](#page-18-3) [Execution Management](#page-8-6) shall support [process](#page-8-1) lifecycle management.

**Table 7.16: Changed Requirements in R22-11**

<span id="page-30-1"></span>**7.10 Constraint and Specification Item History of this document**

**Table 7.17: Added Requirements in R23-11**

process to a specified set of processor cores.

5

31 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

[Execution Management](#page-8-6) shall support standardized trace points

[Execution Management](#page-8-6) shall support the binding of all threads of a given

[Execution Management](#page-8-6) shall control the right to create child [processes](#page-8-1)

**according to AUTOSAR Release R23-11**

throughout the state transitions.

for each [process](#page-8-1) it starts.

[\[RS\\_EM\\_00113\]](#page-16-1) [Execution Management](#page-8-6) shall support time-triggered execution.

[Execution Management](#page-8-6) shall support the binding of all threads of a given

[Execution Management](#page-8-6) shall ensure it is the sole entity starting

[Execution Management](#page-8-6) shall perform [Machine](#page-9-1)-wide coordination of

[Execution Management](#page-8-6) shall provide APIs to the [process](#page-8-1) to support

**Number Heading**

[processes](#page-8-1).

[processes](#page-8-1).

<span id="page-30-0"></span>**7.9.3 Deleted Requirements in R22-11**

<span id="page-30-2"></span>**7.10.1 Added Requirements in R23-11**

<span id="page-30-3"></span>**7.10.2 Changed Requirements in R23-11**

**Number Heading**

**Number Heading**

[\[RS\\_EM\\_00152\]](#page-17-2)

[\[RS\\_EM\\_00008\]](#page-12-1)

[\[RS\\_EM\\_00009\]](#page-13-1)

[\[RS\\_EM\\_00008\]](#page-12-1)

[\[RS\\_EM\\_00009\]](#page-13-1)

[\[RS\\_EM\\_00050\]](#page-14-3)

[\[RS\\_EM\\_00053\]](#page-15-0)

[\[RS\\_EM\\_NA\]](#page-21-5)

none

4

deterministic redundant execution of [processes](#page-8-1).

**Table 7.18: Changed Requirements in R23-11**

32 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

[Execution Management](#page-8-6) shall provide APIs to the [process](#page-8-1) to support

Execution Management shall be implemented at least according the highest safety integrity level from any process that is supported on the platform.

**Number Heading**

<span id="page-31-0"></span>**7.10.3 Deleted Requirements in R23-11**

[\[RS\\_EM\\_00053\]](#page-15-0)

[\[RS\\_EM\\_00151\]](#page-19-1)

none