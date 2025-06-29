• Requirements for deterministic execution

• Requirements for deterministic execution

• The right to create child processes can

• Added support for standardized trace

• Minor changes, document clean up

**Document Title** Requirements on Execution

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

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

are removed

points

are set to obsolete

be configured by integrator

• Changed uptraces to RS\_SAF

• Added: RS\_EM\_00151

• Added: RS\_EM\_00015

• Added: RS\_EM\_00150

RS\_EM\_00103

published

5

1 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

• Updated: RS\_EM\_00009 and

• Changed Document Status from Final to

requirements

• Updated: RS\_EM\_00008 and

• Removed: RS\_EM\_00003,

• Added: [\[RS\\_EM\\_00014\]](#page-10-0).

• Removed: RS\_EM\_00006,

RS\_EM\_00004, RS\_EM\_00110 and

RS\_EM\_00007 and RS\_EM\_00012

• Minor changes and document clean up

• Minor changes, document clean up

RS\_EM\_00010

RS\_EM\_00111.

• Initial release

4

2 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-03-29 19-03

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

[1 Scope of Document](#page-5-0) 6

[2 Conventions to be used](#page-6-0) 7

[3 Acronyms and abbreviations](#page-7-0) 8

[4 Requirements Specification](#page-9-0) 10

[5 Requirements Tracing](#page-19-0) 20

[6 References](#page-21-0) 22

[A Change history of AUTOSAR traceable items](#page-22-0) 23

[lease R24-11](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [A.1.1 Added Requirements in R24-11](#page-22-2) . . . . . . . . . . . . . . . . . 23 [A.1.2 Changed Requirements in R24-11](#page-22-3) . . . . . . . . . . . . . . . . 23 [A.1.3 Deleted Requirements in R24-11](#page-23-0) . . . . . . . . . . . . . . . . . 24

[lease R23-11](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [A.2.1 Added Requirements in R23-11](#page-23-2) . . . . . . . . . . . . . . . . . 24 [A.2.2 Changed Requirements in R23-11](#page-23-3) . . . . . . . . . . . . . . . . 24 [A.2.3 Deleted Requirements in R23-11](#page-24-0) . . . . . . . . . . . . . . . . . 25

[lease R22-11](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [A.3.1 Added Requirements in R22-11](#page-24-2) . . . . . . . . . . . . . . . . . 25 [A.3.2 Changed Requirements in R22-11](#page-24-3) . . . . . . . . . . . . . . . . 25 [A.3.3 Deleted Requirements in R22-11](#page-24-4) . . . . . . . . . . . . . . . . . 25

[lease R21-11](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [A.4.1 Added Requirements in R21-11](#page-25-1) . . . . . . . . . . . . . . . . . 26 [A.4.2 Changed Requirements in R21-11](#page-25-2) . . . . . . . . . . . . . . . . 26 [A.4.3 Deleted Requirements in R21-11](#page-25-3) . . . . . . . . . . . . . . . . . 26

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-22-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-23-1)

[A.3 Traceable item history of this document according to AUTOSAR Re-](#page-24-1)

[A.4 Traceable item history of this document according to AUTOSAR Re-](#page-25-0)

4 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

[5.1 Not applicable requirements](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . 21

[4.1 Functional Overview](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Functional Requirements](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2.1 Startup and Shutdown of applications](#page-10-2) . . . . . . . . . . . . . . 11 [4.2.2 Execution](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.2.3 State Management](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.2.4 Error Handling](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.2.5 Support for Diagnostics](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . 18 [4.3 Non-Functional Requirements](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . 19

[2.1 Document Conventions](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2 Requirements Guidelines](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2.1 Requirements status](#page-6-3) . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

[A.5 Traceable item history of this document according to AUTOSAR Re-](#page-25-4)

[A.6 Traceable item history of this document according to AUTOSAR Re-](#page-26-1)

[A.7 Traceable item history of this document according to AUTOSAR Re-](#page-26-5)

[A.8 Traceable item history of this document according to AUTOSAR Re-](#page-27-2)

[A.9 Traceable item history of this document according to AUTOSAR Re-](#page-28-1)

[A.10 Traceable item history of this document according to AUTOSAR Re-](#page-29-0)

[A.11 Traceable item history of this document according to AUTOSAR Re-](#page-30-0)

5 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

[lease R20-11](#page-25-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [A.5.1 Added Requirements in R20-11](#page-25-5) . . . . . . . . . . . . . . . . . 26 [A.5.2 Changed Requirements in R20-11](#page-25-6) . . . . . . . . . . . . . . . . 26 [A.5.3 Deleted Requirements in R20-11](#page-26-0) . . . . . . . . . . . . . . . . . 27

[lease R19-11](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [A.6.1 Added Requirements in 19-11](#page-26-2) . . . . . . . . . . . . . . . . . . 27 [A.6.2 Changed Requirements in 19-11](#page-26-3) . . . . . . . . . . . . . . . . . 27 [A.6.3 Deleted Requirements in 19-11](#page-26-4) . . . . . . . . . . . . . . . . . . 27

[lease 19-03](#page-26-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [A.7.1 Added Requirements in 19-03](#page-26-6) . . . . . . . . . . . . . . . . . . 27 [A.7.2 Changed Requirements in 19-03](#page-27-0) . . . . . . . . . . . . . . . . . 28 [A.7.3 Deleted Requirements in 19-03](#page-27-1) . . . . . . . . . . . . . . . . . . 28

[lease 18-10](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [A.8.1 Added Requirements in 18-10](#page-27-3) . . . . . . . . . . . . . . . . . . 28 [A.8.2 Changed Requirements in 18-10](#page-27-4) . . . . . . . . . . . . . . . . . 28 [A.8.3 Deleted Requirements in 18-10](#page-28-0) . . . . . . . . . . . . . . . . . . 29

[lease 18-03](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [A.9.1 Added Requirements in 18-03](#page-28-2) . . . . . . . . . . . . . . . . . . 29 [A.9.2 Changed Requirements in 18-03](#page-28-3) . . . . . . . . . . . . . . . . . 29 [A.9.3 Deleted Requirements in 18-03](#page-28-4) . . . . . . . . . . . . . . . . . . 29

[lease 17-10](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [A.10.1 Added Requirements in 17-10](#page-29-1) . . . . . . . . . . . . . . . . . . 30 [A.10.2 Changed Requirements in 17-10](#page-29-2) . . . . . . . . . . . . . . . . . 30 [A.10.3 Deleted Requirements in 17-10](#page-29-3) . . . . . . . . . . . . . . . . . . 30

[lease 17-03](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [A.11.1 Added Requirements in 17-03](#page-30-1) . . . . . . . . . . . . . . . . . . 31 [A.11.2 Changed Requirements in 17-03](#page-31-0) . . . . . . . . . . . . . . . . . 32 [A.11.3 Deleted Requirements in 17-03](#page-31-1) . . . . . . . . . . . . . . . . . . 32

This document specifies requirements of the [AUTOSAR Adaptive Platform](#page-7-1) on the [Execution Management](#page-7-2). The motivation is to provide a standardized way to start,

6 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

<span id="page-5-0"></span>**1 Scope of Document**

stop and police applications platform wide.

<span id="page-6-0"></span>**2 Conventions to be used**

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The following requirements are described within this document but not otherwise con-

The functionality described above is subject to modification and will be considered for

7 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

<span id="page-6-1"></span>**2.1 Document Conventions**

<span id="page-6-2"></span>**2.2 Requirements Guidelines**

<span id="page-6-3"></span>**2.2.1 Requirements status**

sidered in this release:

There are no special requirement guidelines for this document.

• [\[RS\\_EM\\_00111\]](#page-14-1) – Identification of Processes

inclusion in a future release of this document.

([\[1\]](#page-21-1)).

Traceability ([\[1\]](#page-21-1)).

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to this Document.

<span id="page-7-5"></span>Modelled Process A Modelled Process is an instance of an [Executable](#page-7-3) to be executed on a

<span id="page-7-10"></span>Execution Dependency Dependencies between [Modelled Processes](#page-7-5) instances can be configured to

<span id="page-7-2"></span>Execution Management The element of the [AUTOSAR Adaptive Platform](#page-7-1) responsible for the ordered

<span id="page-7-8"></span>Function Group State A [Function Group State](#page-7-8) defines a set of [Modelled Processes](#page-7-5) that shall

<span id="page-7-9"></span>MachineFG MachineFG is a [Function Group](#page-7-7) with a predefined name, which is mainly

**Table 3.1: Technical Terms**

The following technical terms used in this document are defined in the corresponding

5

<span id="page-7-3"></span>8 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

<span id="page-7-7"></span>Function Group A [Function Group](#page-7-7) is a set of [Modelled Processes](#page-7-5) which need to be

[Applications](#page-7-6).

given point of time.

<span id="page-7-16"></span>Machine State A state of [Function Group](#page-7-7) named "[MachineFG](#page-7-9)".

Process State Lifecycle state of a [Modelled Process](#page-7-5)

<span id="page-7-12"></span>State Management see [\[2\]](#page-21-2) Requirements of State Management

<span id="page-7-13"></span>Execution Manifest see [\[7\]](#page-21-7) Methodology for Adaptive Platform Machine Manifest see [\[7\]](#page-21-7) Methodology for Adaptive Platform Service Instance Manifest see [\[7\]](#page-21-7) Methodology for Adaptive Platform

<span id="page-7-6"></span><span id="page-7-4"></span><span id="page-7-1"></span>Process see [\[8\]](#page-21-8) AUTOSAR Glossary Adaptive Application see [\[8\]](#page-21-8) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[8\]](#page-21-8) AUTOSAR Glossary Adaptive Platform Foundation see [\[8\]](#page-21-8) AUTOSAR Glossary Manifest see [\[8\]](#page-21-8) AUTOSAR Glossary Executable see [\[8\]](#page-21-8) AUTOSAR Glossary

<span id="page-7-15"></span>Identity and Access Management see [\[3\]](#page-21-3) Requirements of Identity and Access Management Communication Management see [\[4\]](#page-21-4) Software Specification of Communication Management Operating System see [\[5\]](#page-21-5) Requirements Specification of Operating System Interface

<span id="page-7-14"></span><span id="page-7-11"></span>Platform Health Management see [\[6\]](#page-21-6) Specification of Platform Health Management

document mentioned in the table below.

**Abbreviation / Acronym: Description:**

[Machine](#page-8-0) and has a 1:1 association with the ARXML/Meta-Model element Process.This document also uses the term [Process](#page-7-4)(without the "modelled"

startup and shutdown of the [AUTOSAR Adaptive Platform](#page-7-1) and [Adaptive](#page-7-6)

controlled consistently. Depending on the state of the [Function Group](#page-7-7)[,](#page-7-4) [Processes](#page-7-4) (related to the [Modelled Processes](#page-7-5)) are started or terminated. [Modelled Processes](#page-7-5) can belong to more than one [Function Group](#page-7-8) [State](#page-7-8), but at exactly one [Function Group](#page-7-7) (if a [Modelled Process](#page-7-5) were allowed to be running at the same point in time in more than one [Function](#page-7-7) [Group](#page-7-7) then potential contradictions in the logic of the [Function Group](#page-7-7) state transitions could cause errors).[Function Groups](#page-7-7) are sort of general purpose tools used to control [Processes](#page-7-4) of user-level [Adaptive Applications](#page-7-6).

be started during [Function Group State](#page-7-8) transition. Please note that a [Function Groups](#page-7-7) can have only one [Function Group State](#page-7-8) active at any

used to control Machine lifecycle and [Processes](#page-7-4) of platform level application.

prefix) to refer to the OS concept of a running process.

define a sequence for starting and terminating them.

4

**Table 3.2: Reference to Technical Terms**

9 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

<span id="page-8-2"></span><span id="page-8-1"></span><span id="page-8-0"></span>Functional Cluster see [\[8\]](#page-21-8) AUTOSAR Glossary Adaptive Platform Service see [\[8\]](#page-21-8) AUTOSAR Glossary Machine see [\[8\]](#page-21-8) AUTOSAR Glossary Service see [\[8\]](#page-21-8) AUTOSAR Glossary Service Interface see [\[8\]](#page-21-8) AUTOSAR Glossary Service Discovery see [\[8\]](#page-21-8) AUTOSAR Glossary Trusted Platform see [\[8\]](#page-21-8) AUTOSAR Glossary

<span id="page-9-0"></span>**4 Requirements Specification**

ment and application lifecycle management, including:

• [Machine](#page-8-0) startup and shutdown.

• Startup and shutdown of applications.

• Privileges and use of access control

vided through Explanation of Safety Overview [\[9\]](#page-21-9).

tem.

process.

as a single process.

point)

• State management

<span id="page-9-1"></span>**4.1 Functional Overview**

[Management](#page-7-2).

This chapter describes all requirements driving the work to define the [Execution](#page-7-2)

The [AUTOSAR Adaptive Platform](#page-7-1) provides services to influence the lifecycle of applications based on configuration. This document therefore includes requirements that determine the facilities provided by [Execution Management](#page-7-2) to affect the machine-wide startup, shutdown and restart of an application based on configuration.

[Execution Management](#page-7-2) is responsible for all aspects of platform lifecycle manage-

• Required process hierarchy of started services, e.g., init and its child process.

• Provision of process isolation with each instance of an [Executable](#page-7-3) managed

**–** Loading [Executable](#page-7-3) based on a defined [Execution Dependency](#page-7-10).

**–** description and semantics of access control in manifest files

[Execution Management](#page-7-2), [Platform Health Management](#page-7-11) and [State Man](#page-7-12)[agement](#page-7-12) are the main safety relevant functional clusters of the [AUTOSAR Adaptive](#page-7-1) [Platform](#page-7-1). Consequently, their development may require certain processes to be followed - as recommended in ISO26262. A safety argumentation for the [AUTOSAR](#page-7-1) [Adaptive Platform](#page-7-1), describing functional safety measures and use-cases is pro-

10 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

**–** Conditions for the execution of applications

**–** Specific requirements until starting an [Executable](#page-7-3) main function (i.e. entry

**–** [Execution Management](#page-7-2) is the initial ("boot") process of the operating sys-

**–** after booting. The boot process in this case corresponds to machine init

<span id="page-10-1"></span>**4.2 Functional Requirements**

**tion of each Modelled Process.** *Status:* DRAFT

–

*Status:* DRAFT

[Platform](#page-7-1).

–

[Adaptive Platform](#page-7-1).

d

c

d

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

*Dependencies:* –

<span id="page-10-2"></span>**4.2.1 Startup and Shutdown of applications**

[Execution Manifest](#page-7-13).

*Rationale:* Isolation of [Executable](#page-7-3) instances from each other.

*Use Case:* Safety and security related applications require isolation.

*Upstream requirements:* [RS\\_Main\\_00170,](#page-19-7) [RS\\_Main\\_00514,](#page-19-8) [RS\\_Main\\_00180](#page-19-9)

<span id="page-10-0"></span>**[RS\_EM\_00014] Execution Management shall support a Trusted Platform.**

*Use Case:* Verify the integrity and authenticity of software deployed on [AUTOSAR](#page-7-1)

11 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

<span id="page-10-3"></span>**[RS\_EM\_00002] Execution Management shall set-up one process for the execu-**

*Upstream requirements:* [RS\\_Main\\_00010,](#page-19-1) [RS\\_Main\\_00049,](#page-19-2) [RS\\_Main\\_00080,](#page-19-3) [RS\\_Main\\_00320,](#page-19-4) [RS\\_Main\\_00150,](#page-19-5) [RS\\_Main\\_00420,](#page-19-6) [RS\\_SAF\\_10037](#page-20-1)

> For each instance of an [Executable](#page-7-3), [Execution Management](#page-7-2) shall allocate one POSIX process. Furthermore process specific properties (like priority, scheduling policy and access rights) shall be assigned based on the

[Execution Management](#page-7-2) shall ensure that integrity and authenticity are checked for all [Executables](#page-7-3) and their corresponding [Execution](#page-7-2)

[Management](#page-7-2) meta-data (i.e. processed Machine and Execution Manifests), and shall only allow starting [Executables](#page-7-3) that passed validation check.

[Execution Management](#page-7-2) takes over the responsibility from [Operating](#page-7-14) [System](#page-7-14) and/or boot loader for [AUTOSAR Adaptive Platform](#page-7-1) startup and hence for keeping the platform trusted. [Execution Management](#page-7-2) is the only [AUTOSAR Adaptive Platform](#page-7-1) entity allowed to start [Executables](#page-7-3) and therefore responsible for the continuation of trust for the [AUTOSAR Adaptive](#page-7-1)

<span id="page-11-1"></span>**[RS\_EM\_00015] Execution Management shall support integrity and authenticity**

[Execution Management](#page-7-2) shall support configurable integrity and authenticity

monitoring for all [Executables](#page-7-3) and their corresponding [Execution](#page-7-2) [Management](#page-7-2) meta-data (i.e. processed Machine and Execution Manifests).

[Execution Management](#page-7-2) takes over the responsibility from [Operating](#page-7-14) [System](#page-7-14) and/or boot loader for [AUTOSAR Adaptive Platform](#page-7-1) startup and hence for keeping the platform trusted. [Execution Management](#page-7-2) is the only [AUTOSAR Adaptive Platform](#page-7-1) entity allowed to start [Executables](#page-7-3) and therefore responsible for the continuation of trust for the [AUTOSAR Adaptive](#page-7-1) [Platform](#page-7-1). However unsigned SW (or incorrectly signed SW) may at times be used and to allow this, [Execution Management](#page-7-2) should optionally support execution. However the presence of such deployments should be noted.

*Upstream requirements:* [RS\\_Main\\_00170,](#page-19-7) [RS\\_Main\\_00514,](#page-19-8) [RS\\_Main\\_00180](#page-19-9)

*Use Case:* Support deployment of prototype (unsigned) software during system

<span id="page-11-0"></span>**[RS\_EM\_00005] Execution Management shall support the configuration of OS**

*Upstream requirements:* [RS\\_Main\\_00002,](#page-19-10) [RS\\_Main\\_00010,](#page-19-1) [RS\\_Main\\_00106,](#page-19-11) [RS\\_Main\\_00340,](#page-19-12)

*Use Case:* Like cgroups (based on containers which contain one or more processes) and

12 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

Based on the [Execution Manifest](#page-7-13), [Execution Management](#page-7-2) shall allocate OS resources to the [Process](#page-7-4). The allocation shall be possible for

[RS\\_Main\\_00150,](#page-19-5) [RS\\_SAF\\_10008](#page-20-2)

single [Process](#page-7-4) and groups of [Processs](#page-7-4).

**monitoring.**

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c

d

c

*Dependencies:* –

development.

**resource budgets for process and groups of processes.**

*Rationale:* Real-time guarantees shall be defined

ulimit.

–

–

*Status:* DRAFT

d

*Status:* DRAFT

<span id="page-12-0"></span>**[RS\_EM\_00008] Execution Management shall support the binding of all threads**

*Upstream requirements:* [RS\\_Main\\_00010,](#page-19-1) [RS\\_Main\\_00050,](#page-19-13) [RS\\_Main\\_00106,](#page-19-11) [RS\\_Main\\_00320,](#page-19-4) [RS\\_Main\\_00501,](#page-19-14) [RS\\_Main\\_00150,](#page-19-5) [RS\\_SAF\\_10008](#page-20-2)

binding granularity shall be at process level.

between cores available on the [Machine](#page-8-0).

*Rationale:* Mechanism to influence load balancing, reaction times, and latencies.

*Use Case:* <sup>A</sup> [Process](#page-7-4) can be assigned to designated cores to limit thread migration

<span id="page-12-1"></span>**[RS\_EM\_00009] Execution Management shall control the right to create child**

*Upstream requirements:* [RS\\_Main\\_00010,](#page-19-1) [RS\\_Main\\_00011,](#page-19-15) [RS\\_Main\\_00049,](#page-19-2) [RS\\_Main\\_00150,](#page-19-5)

[Execution Management](#page-7-2) is responsible for starting child [Processes](#page-7-4) and shall prevent such child [Processes](#page-7-4) from directly starting other [Processes](#page-7-4),

[Execution Management](#page-7-2) needs full control of starting applications to ensure required isolation of temporal and spatial properties. However, existing software may require rights to create child [Processes](#page-7-4) and it can be unpractical to modify it for use with [AUTOSAR Adaptive Platform](#page-7-1). For this reason, [Execution Management](#page-7-2) allows selected [Processes](#page-7-4) to create child [Processes](#page-7-4), but this must be configured by integrator and is not a right that is

[RS\\_SAF\\_10001,](#page-19-16) [RS\\_SAF\\_10008](#page-20-2)

*Use Case:* Segregation between applications with different safety and/or security

13 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

unless configured otherwise.

granted by default.

properties.

–

[Execution Management](#page-7-2) shall allow the binding of threads to specific set of processor cores based on configuration in the [Execution Manifest](#page-7-13). The

**of a given process to a specified set of processor cores.**

*Status:* DRAFT

–

**process for each process it starts.**

*Status:* DRAFT

d

c

d

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

*Dependencies:* –

<span id="page-13-0"></span>**[RS\_EM\_00010] Execution Management shall support multiple instances of Exe-**

*Upstream requirements:* [RS\\_Main\\_00002,](#page-19-10) [RS\\_Main\\_00049,](#page-19-2) [RS\\_Main\\_00106,](#page-19-11) [RS\\_Main\\_00501](#page-19-14)

*Use Case:* Redundancy of an [Executable](#page-7-3) by parallel execution of two instances.

<span id="page-13-1"></span>**[RS\_EM\_00011] Execution Management shall support self-initiated graceful**

*Description:* [Execution Management](#page-7-2) shall support self-initiated graceful shutdown of

*Use Case:* The process of an [Executable](#page-7-3) instance is finished and shuts down itself.

14 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

[Process](#page-7-5) startup configuration.

*Upstream requirements:* [RS\\_Main\\_00002,](#page-19-10) [RS\\_Main\\_00049](#page-19-2)

initiated by the [Process](#page-7-4) itself.

[Processes](#page-7-4).

–

*Rationale:* Avoid code duplication.

–

It shall be possible to start more than one [Modelled Process](#page-7-5) from a single [Executable](#page-7-3). Instance specific information is described in [Modelled](#page-7-5)

Self-initiated graceful shutdown enables a [Process](#page-7-4) to free allocated dedicated

[Machine](#page-8-0)/vehicle. Self-initiated [Process](#page-7-4) shutdown is, by definition, only be

resources and inform other interacting entities about its shutdown (e.g.

de-registering a service) to create a consistent state within the

**cutables.**

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

**shutdown of processes.**

d

c

d

c

<span id="page-14-2"></span>**[RS\_EM\_00100] Execution Management shall support the ordered startup and**

*Upstream requirements:* [RS\\_Main\\_00002,](#page-19-10) [RS\\_Main\\_00049,](#page-19-2) [RS\\_Main\\_00340,](#page-19-12) [RS\\_Main\\_00460](#page-19-17)

*Description:* [Execution Management](#page-7-2) shall support the ordered startup and shutdown of

*Use Case:* An [Executable](#page-7-3) needs a specific functional cluster to be up and running

<span id="page-14-1"></span>**[RS\_EM\_00111] Execution Management shall assist identification of processes**

[Adaptive Applications](#page-7-6) shall be identifiable, for example by [Identity](#page-7-15) [and Access Management](#page-7-15), during runtime so that access restrictions can be enforced. [Execution Management](#page-7-2) spawns runtime processes based on [Execution Manifest](#page-7-13). [Execution Management](#page-7-2) is qualified to assist [AUTOSAR Adaptive Platform](#page-7-1) software, such as [Identity and Access](#page-7-15)

[Adaptive Applications](#page-7-6) shall be identifiable by [Identity and Access](#page-7-15) [Management](#page-7-15) on the basis of their runtime representation as spawned by

App A requests access on [Service Interface](#page-8-1). [Identity and Access](#page-7-15) [Management](#page-7-15) is able to retrieve runtime information of App A, e.g. POSIX pid or cryptographic token. [Execution Management](#page-7-2) assists [Identity and](#page-7-15) [Access Management](#page-7-15) by resolving this runtime information to the [Adaptive](#page-7-6)

5

15 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

[Management](#page-7-15), by providing information about the link between runtime

*Upstream requirements:* [RS\\_Main\\_00170,](#page-19-7) [RS\\_Main\\_00514,](#page-19-8) [RS\\_Main\\_00420](#page-19-6)

representation and [Modelled Process](#page-7-5).

[Execution Management](#page-7-2).

[Application](#page-7-6).

Ensure that startup and shutdown dependencies between [Executable](#page-7-3) instances are respected, if an execution dependency is specified in the [Execution Manifest](#page-7-13) of an [Executable](#page-7-3) instance. If no execution

dependency is specified between [Executable](#page-7-3) instances, they can be started

[Executable](#page-7-3) instances.

before it can be started.

–

and stopped in an arbitrary order.

**shutdown of processes.**

d

*Rationale:*

*Supporting Material:*

c

d

*Description:*

*Rationale:*

*Use Case:*

*Dependencies:* –

*Dependencies:* –

<span id="page-14-0"></span>**4.2.2 Execution**

**during Machine runtime.**

*Status:* DRAFT

4

<span id="page-15-2"></span>**[RS\_EM\_00152] Execution Management shall support standardized trace points**

*Description:* [Execution Management](#page-7-2) shall support standardized trace points throughout

*Use Case:* Tracing and timing analysis of different applications and [Functional](#page-8-2)

Providing standardized trace points in a [Functional Cluster](#page-8-2) allows comparison of timing in different implementations upon state changes, such as

upon application process creation, initialization, and termination.

<span id="page-15-1"></span>**[RS\_EM\_00101] Execution Management shall support State Management func-**

*Description:* [Execution Management](#page-7-2) shall provide an interface to [State Management](#page-7-12) to request a change in [Function Group State](#page-7-8).

5

16 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

To support the starting and stopping of [Processes](#page-7-4) based on declared

an interface to request [Function Group State](#page-7-8) (including [Machine](#page-7-16) [State](#page-7-16)) changes by the [State Management](#page-7-12) fuctional cluster. In response to state change requests, [Execution Management](#page-7-2) ensures that only the required set of application [Processes](#page-7-4) are running in any given operation conditions and therefore platform resources are saved for relevant [Processes](#page-7-4).

[Function Group State](#page-7-8) dependencies, [Execution Management](#page-7-2) provides

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**tionality.**

*Rationale:*

*Dependencies:* –

d

*Dependencies:* ara::log

<span id="page-15-0"></span>**4.2.3 State Management**

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00460](#page-19-17)

c

d

c

–

**throughout the state transitions.**

*Upstream requirements:* [RS\\_Main\\_01026](#page-19-18)

–

the state transitions.

[Clusters](#page-8-2) behavior.

4

<span id="page-16-0"></span>**[RS\_EM\_00103] Execution Management shall support process lifecycle manage-**

*Upstream requirements:* [RS\\_Main\\_00049,](#page-19-2) [RS\\_Main\\_00050,](#page-19-13) [RS\\_Main\\_00106,](#page-19-11) [RS\\_Main\\_00460](#page-19-17)

their functionality can be started.

functionality can be started.

The lifecycle of a [Process](#page-7-4) consists of its initialization, running and terminating (shutdown) phases. As well as supporting transitions between these phases of the [Process](#page-7-4) lifecycle, [Execution Management](#page-7-2) should ensure that phases, e.g. the startup and shutdown, of [Processes](#page-7-4) can be coordinated between groups of [Processes](#page-7-4) which shall run in the same [Machine State](#page-7-16) or [Function Group State](#page-7-8). Coordination and tracking of lifecycle phases enables [Execution Management](#page-7-2) to ensure that [Executable](#page-7-3)'s [Processes](#page-7-4) are fully established and running before other [Processes](#page-7-4) which depend on

[Management](#page-7-2) to ensure that Executable [Processes](#page-7-4) are fully established and

Coordination and tracking of lifecycle phases enables [Execution](#page-7-2)

running before other executable [Processes](#page-7-4) which depend on their

17 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

*Use Case:* Provide a mechanism to define modes of operation of the [Machine](#page-8-0).

*Supporting Material:*

c

d

**ment.**

*Description:*

*Rationale:*

*Use Case: Supporting Material:*

c

*Dependencies:* –

–

–

<span id="page-17-0"></span>**4.2.4 Error Handling**

d

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

<span id="page-17-2"></span>**[RS\_EM\_00150] Error Handling.** *Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00011](#page-19-15)

unrecoverable errors.

must halt startup.

–

<span id="page-17-1"></span>**4.2.5 Support for Diagnostics**

ments are replaced by the ones from [\[2\]](#page-21-2).

*Description:* [Execution Management](#page-7-2) shall support error handling including

startup so that the misconfiguration can be resolved.

Support for Diagnostics is handled by [State Management](#page-7-12) and therefore the require-

18 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

[Execution Management](#page-7-2) may face conditions where it has no mechanism to recover the system. These situations are typically expected to result from a misconfigured system and therefore a suitable response might be to halt

[Execution Management](#page-7-2) can not start [Platform Health Management](#page-7-11) or [State Management](#page-7-12) and hence the platform as a whole cannot be started, it is not possible to recover from this situation hence [Execution Management](#page-7-2)

<span id="page-18-0"></span>**4.3 Non-Functional Requirements**

*Status:* DRAFT

*Upstream requirements:* [RS\\_SAF\\_10001](#page-19-16)

ASIL C.

–

**platform.**

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

d

<span id="page-18-1"></span>**[RS\_EM\_00151] Execution Management shall be implemented at least according the highest safety integrity level from any process that is supported on the**

*Description:* [Execution Management](#page-7-2) shall be implemented at least according the highest

managed by [Execution Management](#page-7-2) in the system.

19 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

safety integrity level from any [Process](#page-7-4) that is supported on the platform.

all the [Processes](#page-7-4) and therefore needs to be developed and executed

An ASIL C, B and QM application is running on the AUTOSAR Adaptive Platform. Execution Management shall execute the ASIL C, B and the QM application, therefore Execution Management shall be implemented with an

[Execution Management](#page-7-2) manages [Process](#page-7-4) instantiation and termination of

according to the same safety standards as the highest rated safety application

[\[RS\\_EM\\_00005\]](#page-11-0) [\[RS\\_EM\\_00010\]](#page-13-0) [\[RS\\_EM\\_00011\]](#page-13-1)

[\[RS\\_EM\\_00002\]](#page-10-3) [\[RS\\_EM\\_00009\]](#page-12-1) [\[RS\\_EM\\_00010\]](#page-13-0) [\[RS\\_EM\\_00011\]](#page-13-1) [\[RS\\_EM\\_00100\]](#page-14-2) [\[RS\\_EM\\_00103\]](#page-16-0)

[\[RS\\_EM\\_00005\]](#page-11-0) [\[RS\\_EM\\_00008\]](#page-12-0) [\[RS\\_EM\\_00010\]](#page-13-0)

[\[RS\\_EM\\_00002\]](#page-10-3) [\[RS\\_EM\\_00005\]](#page-11-0) [\[RS\\_EM\\_00008\]](#page-12-0)

[\[RS\\_EM\\_00014\]](#page-10-0) [\[RS\\_EM\\_00015\]](#page-11-1) [\[RS\\_EM\\_00111\]](#page-14-1)

[\[RS\\_EM\\_00100\]](#page-14-2) [\[RS\\_EM\\_00101\]](#page-15-1) [\[RS\\_EM\\_00103\]](#page-16-0)

[\[RS\\_EM\\_00008\]](#page-12-0) [\[RS\\_EM\\_00103\]](#page-16-0)

[\[RS\\_EM\\_00002\]](#page-10-3) [\[RS\\_EM\\_00008\]](#page-12-0)

[\[RS\\_EM\\_00005\]](#page-11-0) [\[RS\\_EM\\_00100\]](#page-14-2)

[\[RS\\_EM\\_00002\]](#page-10-3) [\[RS\\_EM\\_00111\]](#page-14-1)

[\[RS\\_EM\\_00008\]](#page-12-0) [\[RS\\_EM\\_00010\]](#page-13-0)

[\[RS\\_EM\\_00009\]](#page-12-1) [\[RS\\_EM\\_00151\]](#page-18-1)

[\[RS\\_EM\\_00152\]](#page-15-2)

[\[RS\\_EM\\_00100\]](#page-14-2)

[\[RS\\_EM\\_00009\]](#page-12-1)

[\[RS\\_EM\\_00103\]](#page-16-0)

[\[RS\\_EM\\_00009\]](#page-12-1)

<span id="page-19-0"></span>**5 Requirements Tracing**

applicable" to [Execution Management](#page-7-2).

<span id="page-19-10"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a software

<span id="page-19-2"></span>**[RS\_Main\_00049]** AUTOSAR shall provide an Execution

<span id="page-19-13"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an Execution

<span id="page-19-11"></span>**[RS\_Main\_00106]** AUTOSAR shall provide the

<span id="page-19-5"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-19-7"></span>**[RS\_Main\_00170]** AUTOSAR shall provide secure

<span id="page-19-4"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats to

analysis

functionality

<span id="page-19-17"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods

<span id="page-19-14"></span>**[RS\_Main\_00501]** AUTOSAR shall support redundancy concepts

<span id="page-19-18"></span>**[RS\_Main\_01026]** AUTOSAR shall support tracing and

<span id="page-19-16"></span>**[RS\_SAF\_10001]** AUTOSAR shall provide mechanisms

<span id="page-19-6"></span>**[RS\_Main\_00420]** AUTOSAR shall use established

<span id="page-19-12"></span>**[RS\_Main\_00340]** AUTOSAR shall support the

applications

internal control flows

platform foundation

**Requirement Description Satisfied by**

platform for high performance computing platforms

Management for running multiple

Framework towards applications to implement concurrent application

possibility to extend the software with new SWCs without recompiling the

<span id="page-19-3"></span>**[RS\_Main\_00080]** Formal Description Language [\[RS\\_EM\\_00002\]](#page-10-3)

deployment and reallocation of AUTOSAR Application Software

access to ECU data and services

specify system development

continuous timing requirement

software standards and consolidate de-facto standards for basic software

to organize mode management on Application, ECU and System level

profiling on the target and onboard

to support safe initialization of software components.

<span id="page-19-8"></span>**[RS\_Main\_00514]** System Security Support [\[RS\\_EM\\_00014\]](#page-10-0) [\[RS\\_EM\\_00015\]](#page-11-1) [\[RS\\_EM\\_00111\]](#page-14-1)

5

20 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

<span id="page-19-9"></span>**[RS\_Main\_00180]** Intellectual Property Protection [\[RS\\_EM\\_00014\]](#page-10-0) [\[RS\\_EM\\_00015\]](#page-11-1)

The following table references the features specified in [\[10\]](#page-21-10) and links to the fulfillments of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document. Likewise, an entry of [\[RS\\_EM\\_NA\]](#page-20-3) indicates that the source requirement has been evaluated as "not

<span id="page-19-1"></span>**[RS\_Main\_00010]** Safety Mechanisms [\[RS\\_EM\\_00002\]](#page-10-3) [\[RS\\_EM\\_00005\]](#page-11-0) [\[RS\\_EM\\_00008\]](#page-12-0)

<span id="page-19-15"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_EM\\_00009\]](#page-12-1) [\[RS\\_EM\\_00150\]](#page-17-2)

[\[RS\\_EM\\_00005\]](#page-11-0) [\[RS\\_EM\\_00008\]](#page-12-0) [\[RS\\_EM\\_00009\]](#page-12-1)

[\[RS\\_EM\\_00002\]](#page-10-3)

RS\_Main\_00190, RS\_Main\_00230, RS\_Main\_00250, RS\_Main\_00260, RS\_Main\_00261, RS\_Main\_00270, RS\_Main\_00280, RS\_Main\_00285, RS\_Main\_00300, RS\_Main\_00301, RS\_Main\_00310, RS\_Main\_00350, RS\_Main\_00360, RS\_Main\_00410, RS\_Main\_00440, RS\_Main\_00445, RS\_Main\_00490, RS\_Main\_00491, RS\_Main\_00500, RS\_Main\_00503, RS\_Main\_00507, RS\_Main\_00510, RS\_Main\_00511, RS\_Main\_00512, RS\_Main\_00653, RS\_Main\_01001, RS\_Main\_01002, RS\_Main\_01003, RS\_Main\_01004, RS\_Main\_01005, RS\_Main\_01007, RS\_Main\_01008

4

**Table 5.1: Requirements Tracing**

*Upstream requirements:* RS\_Main\_01025, RS\_Main\_00650, RS\_Main\_00026, RS\_Main\_00030,

dThese requirements are not applicable as they are not within the scope of this release

21 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

**Requirement Description Satisfied by**

to support safe resource management for the AUTOSAR Adaptive Platform functional-clusters, applications and services and AUTOSAR Classic Platform basic software modules and software

to prevent unintended alteration of

<span id="page-20-2"></span>**[RS\_SAF\_10008]** AUTOSAR shall provide mechanisms

components.

<span id="page-20-1"></span>**[RS\_SAF\_10037]** AUTOSAR shall provide mechanisms

data.

<span id="page-20-0"></span>**5.1 Not applicable requirements**

*Status:* DRAFT

<span id="page-20-3"></span>**[RS\_EM\_NA]**

or this document.c

<span id="page-21-0"></span>**6 References**

<span id="page-21-1"></span>[1] Standardization Template

<span id="page-21-2"></span>[2] Requirements of State Management

AUTOSAR\_AP\_RS\_StateManagement

<span id="page-21-4"></span>[4] Specification of Communication Management

<span id="page-21-5"></span>[5] Requirements on Operating System Interface AUTOSAR\_AP\_RS\_OperatingSystemInterface

<span id="page-21-6"></span>[6] Specification of Platform Health Management

<span id="page-21-7"></span>[7] Methodology for Adaptive Platform AUTOSAR\_AP\_TR\_Methodology

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_EXP\_SafetyOverview

<span id="page-21-9"></span>[9] Explanation of Safety Overview

AUTOSAR\_FO\_RS\_Main

<span id="page-21-8"></span>[8] Glossary

<span id="page-21-10"></span>[10] Main Requirements

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-21-3"></span>[3] Requirements on Identity and Access Management AUTOSAR\_AP\_RS\_IdentityAndAccessManagement

AUTOSAR\_AP\_SWS\_CommunicationManagement

AUTOSAR\_AP\_SWS\_PlatformHealthManagement

22 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

<span id="page-22-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

**TOSAR Release R24-11**

<span id="page-22-3"></span>**A.1.2 Changed Requirements in R24-11**

Modelled Process.

each process it starts.

the state transitions.

processes.

**Number Heading**

[\[RS\\_EM\\_00150\]](#page-17-2) Error Handling.

[\[RS\\_EM\\_00002\]](#page-10-3)

[\[RS\\_EM\\_00005\]](#page-11-0)

[\[RS\\_EM\\_00008\]](#page-12-0)

[\[RS\\_EM\\_00009\]](#page-12-1)

[\[RS\\_EM\\_00011\]](#page-13-1)

[\[RS\\_EM\\_00151\]](#page-18-1)

[\[RS\\_EM\\_00152\]](#page-15-2)

<span id="page-22-2"></span>**A.1.1 Added Requirements in R24-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-22-1"></span>**A.1 Traceable item history of this document according to AU-**

budgets for process and groups of processes.

process to a specified set of processor cores.

[\[RS\\_EM\\_00101\]](#page-15-1) Execution Management shall support State Management functionality. [\[RS\\_EM\\_00103\]](#page-16-0) Execution Management shall support process lifecycle management.

**Table A.1: Changed Requirements in R24-11**

23 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

Execution Management shall set-up one process for the execution of each

Execution Management shall support the configuration of OS resource

Execution Management shall support the binding of all threads of a given

Execution Management shall control the right to create child process for

Execution Management shall support self-initiated graceful shutdown of

Execution Management shall be implemented at least according the highest safety integrity level from any process that is supported on the platform.

Execution Management shall support standardized trace points throughout

<span id="page-23-0"></span>**A.1.3 Deleted Requirements in R24-11**

**TOSAR Release R23-11**

<span id="page-23-3"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-23-2"></span>**A.2.1 Added Requirements in R23-11**

**Number Heading**

**Number Heading**

[\[RS\\_EM\\_00152\]](#page-15-2)

[\[RS\\_EM\\_00008\]](#page-12-0)

[\[RS\\_EM\\_00009\]](#page-12-1)

[\[RS\\_EM\\_00151\]](#page-18-1)

process.

[RS\_EM\_00050] [Execution Management](#page-7-2) shall perform [Machine](#page-8-0)-wide coordination of

external trigger conditions for its activities.

cyclic triggering of its activities.

throughout the state transitions.

each process it starts.

[RS\_EM\_00051] [Execution Management](#page-7-2) shall provide APIs to the process for configuring

[RS\_EM\_00052] [Execution Management](#page-7-2) shall provide APIs to the process for configuring

**Table A.2: Deleted Requirements in R24-11**

<span id="page-23-1"></span>**A.2 Traceable item history of this document according to AU-**

**Table A.3: Added Requirements in R23-11**

process to a specified set of processor cores.

[RS\_EM\_00053] [Execution Management](#page-7-2) shall provide APIs to the process to support deterministic redundant execution of process.

**Table A.4: Changed Requirements in R23-11**

24 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

[Execution Management](#page-7-2) shall support standardized trace points

[Execution Management](#page-7-2) shall support the binding of all threads of a given

[Execution Management](#page-7-2) shall control the right to create child process for

Execution Management shall be implemented at least according the highest safety integrity level from any process that is supported on the platform.

[RS\_EM\_00053] [Execution Management](#page-7-2) shall provide APIs to the process to support deterministic redundant execution of process. [RS\_EM\_00113] [Execution Management](#page-7-2) shall support time-triggered execution.

**Number Heading**

<span id="page-24-0"></span>**A.2.3 Deleted Requirements in R23-11**

**TOSAR Release R22-11**

<span id="page-24-3"></span>**A.3.2 Changed Requirements in R22-11**

process.

<span id="page-24-4"></span>**A.3.3 Deleted Requirements in R22-11**

each [Modelled Process](#page-7-5).

budgets for process and groups of process.

process to a specified set of processor cores. [\[RS\\_EM\\_00009\]](#page-12-1) [Execution Management](#page-7-2) shall ensure it is the sole entity starting process.

[RS\_EM\_00050] [Execution Management](#page-7-2) shall perform [Machine](#page-8-0)-wide coordination of

[RS\_EM\_00053] [Execution Management](#page-7-2) shall provide APIs to the process to support deterministic redundant execution of process. [\[RS\\_EM\\_00103\]](#page-16-0) [Execution Management](#page-7-2) shall support process lifecycle management.

**Table A.6: Changed Requirements in R22-11**

25 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

[RS\_EM\_00113] [Execution Management](#page-7-2) shall support time-triggered execution.

<span id="page-24-2"></span>**A.3.1 Added Requirements in R22-11**

**Number Heading**

**Number Heading**

[\[RS\\_EM\\_00151\]](#page-18-1)

[\[RS\\_EM\\_00002\]](#page-10-3)

[\[RS\\_EM\\_00005\]](#page-11-0)

[\[RS\\_EM\\_00008\]](#page-12-0)

[\[RS\\_EM\\_NA\]](#page-20-3)

none

<span id="page-24-1"></span>**A.3 Traceable item history of this document according to AU-**

**Table A.5: Added Requirements in R22-11**

Execution Management shall be implemented at least according the highest safety integrity level from any process that is supported on the platform.

[Execution Management](#page-7-2) shall set-up one process for the execution of

[Execution Management](#page-7-2) shall support the configuration of OS resource

[Execution Management](#page-7-2) shall support the binding of all threads of a given

none

<span id="page-25-0"></span>**A.4 Traceable item history of this document according to AU-**

[\[RS\\_EM\\_00015\]](#page-11-1) Execution Management shall support integrity and authenticity monitoring **Table A.7: Added Requirements in R21-11**

<span id="page-25-4"></span>**A.5 Traceable item history of this document according to AU-**

**Table A.8: Added Requirements in R20-11**

26 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

[RS\_EM\_00113] Execution Management shall support time-triggered execution

**TOSAR Release R21-11**

<span id="page-25-2"></span>**A.4.2 Changed Requirements in R21-11**

<span id="page-25-3"></span>**A.4.3 Deleted Requirements in R21-11**

**TOSAR Release R20-11**

<span id="page-25-6"></span>**A.5.2 Changed Requirements in R20-11**

<span id="page-25-5"></span>**A.5.1 Added Requirements in R20-11**

**Number Heading**

[\[RS\\_EM\\_00150\]](#page-17-2) Error Handling

<span id="page-25-1"></span>**A.4.1 Added Requirements in R21-11**

**Number Heading**

none

none

none

<span id="page-26-0"></span>**A.5.3 Deleted Requirements in R20-11**

**TOSAR Release R19-11**

<span id="page-26-2"></span>**A.6.1 Added Requirements in 19-11**

<span id="page-26-3"></span>**A.6.2 Changed Requirements in 19-11**

<span id="page-26-4"></span>**A.6.3 Deleted Requirements in 19-11**

**TOSAR Release 19-03**

<span id="page-26-6"></span>**A.7.1 Added Requirements in 19-03**

[\[RS\\_EM\\_00009\]](#page-12-1) Only Execution Management shall start Executables

**Number Heading**

none

none

none

[RS\_EM\_00013] Execution Management shall support configurable recovery actions

**Table A.9: Deleted Requirements in R20-11**

<span id="page-26-1"></span>**A.6 Traceable item history of this document according to AU-**

**Table A.10: Changed Requirements in 19-11**

<span id="page-26-5"></span>**A.7 Traceable item history of this document according to AU-**

27 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

**Number Heading**

The Execution Management shall support the binding of Executable threads

to a specified set of processor cores.

**Table A.11: Changed Requirements in 19-03**

<span id="page-27-2"></span>**A.8 Traceable item history of this document according to AU-**

**Table A.12: Added Requirements in 18-10**

budgets for Executable and groups of Executables

**Table A.13: Changed Requirements in 18-10**

28 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

[RS\_EM\_00013] Execution Management shall support configurable recovery actions

Execution Management shall assist identification of Processes during

The Execution Management shall set-up one process for the execution of

The Execution Management shall support the configuration of OS resource

Execution Management shall support self-initiated graceful shutdown of

The Execution Management shall provide Machine State Management

[\[RS\\_EM\\_00014\]](#page-10-0) Execution Management shall support a Trusted Platform

each Executable instance

Executable instances

functionality

Machine runtime

<span id="page-27-0"></span>**A.7.2 Changed Requirements in 19-03**

<span id="page-27-1"></span>**A.7.3 Deleted Requirements in 19-03**

**TOSAR Release 18-10**

<span id="page-27-4"></span>**A.8.2 Changed Requirements in 18-10**

<span id="page-27-3"></span>**A.8.1 Added Requirements in 18-10**

**Number Heading**

**Number Heading**

[\[RS\\_EM\\_00111\]](#page-14-1)

[\[RS\\_EM\\_00002\]](#page-10-3)

[\[RS\\_EM\\_00005\]](#page-11-0)

[\[RS\\_EM\\_00011\]](#page-13-1)

[\[RS\\_EM\\_00101\]](#page-15-1)

**Number Heading**

[\[RS\\_EM\\_00008\]](#page-12-0)

none

<span id="page-28-0"></span>**A.8.3 Deleted Requirements in 18-10**

**TOSAR Release 18-03**

<span id="page-28-3"></span>**A.9.2 Changed Requirements in 18-03**

<span id="page-28-4"></span>**A.9.3 Deleted Requirements in 18-03**

**Number Heading**

[\[RS\\_EM\\_00009\]](#page-12-1) Only Execution Management shall start Executables

functionality

<span id="page-28-2"></span>**A.9.1 Added Requirements in 18-03**

**Number Heading**

**Number Heading**

[\[RS\\_EM\\_00151\]](#page-18-1)

[\[RS\\_EM\\_00101\]](#page-15-1)

[RS\_EM\_00006]

[RS\_EM\_00003] The Execution Management shall support the checking of the integrity of

authorization of Executables at startup of Executable **Table A.14: Deleted Requirements in 18-10**

<span id="page-28-1"></span>**A.9 Traceable item history of this document according to AU-**

**Table A.15: Added Requirements in 18-03**

[\[RS\\_EM\\_00103\]](#page-16-0) Execution Management shall support application lifecycle management

**Table A.16: Changed Requirements in 18-03**

5

29 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

[RS\_EM\_00110] Execution Management shall support diagnostic reset cause

during installation and run-time

Execution Management shall be implemented at least according the highest safety integrity level from any process that is supported on the platform.

The Execution Management shall provide Machine State Management

The Execution Management shall support the analysis of available and required OS resource budgets for Executables and groups of Executables

Executables at startup of Executable [RS\_EM\_00004] The Execution Management shall support the authentication and

**Number Heading**

4

[RS\_EM\_00007] The Execution Management shall support of the allocation of dedicated resources for the Executable (e.g GPU)

[RS\_EM\_00012] Application Manifest shall support unambiguous identification of Executable

**Table A.17: Deleted Requirements in 18-03**

<span id="page-29-0"></span>**A.10 Traceable item history of this document according to AU-**

[RS\_EM\_00053] The Execution Management shall provide functions to support redundant

**Table A.18: Added Requirements in 17-10**

execution of Executables

[RS\_EM\_00001] The Execution Management shall load Executables

[\[RS\\_EM\\_00103\]](#page-16-0) Execution Management shall support application lifecycle management

**Table A.19: Deleted Requirements in 17-10**

30 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

[RS\_EM\_00110] Execution Management shall support diagnostic reset cause

**Number Heading**

instances

**TOSAR Release 17-10**

<span id="page-29-1"></span>**A.10.1 Added Requirements in 17-10**

<span id="page-29-2"></span>**A.10.2 Changed Requirements in 17-10**

<span id="page-29-3"></span>**A.10.3 Deleted Requirements in 17-10**

**Number Heading**

**Number Heading**

none

<span id="page-30-0"></span>**A.11 Traceable item history of this document according to AU-**

[RS\_EM\_00003] The Execution Management shall support the checking of the integrity of

authorization of Executables at startup of Executable

budgets for Executable and groups of Executables

[RS\_EM\_00007] The Execution Management shall support of the allocation of dedicated resources for the Executable (e.g GPU)

[RS\_EM\_00012] Application Manifest shall support unambiguous identification of Executable

[RS\_EM\_00013] Execution Management shall support configurable recovery actions

[RS\_EM\_00050] The Execution Management shall do a system-wide coordination of

[RS\_EM\_00051] The Execution Management shall provide functions to the Executable for configuring external trigger conditions for its activities

[RS\_EM\_00052] The Execution Management shall provide functions to the Executable for configuring cyclic triggering of its activities

[\[RS\\_EM\\_00103\]](#page-16-0) Execution Management shall support application lifecycle management

**Table A.20: Added Requirements in 17-03**

31 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

Executables at startup of Executable [RS\_EM\_00004] The Execution Management shall support the authentication and

during installation and run-time

[\[RS\\_EM\\_00009\]](#page-12-1) Only Execution Management shall start Executables

Executable instances

Executables

instances

activities.

functionality

of Executables

to a specified set of processor cores.

The Execution Management shall set-up one process for the execution of

The Execution Management shall support the configuration of OS resource

The Execution Management shall support the binding of Executable threads

The Execution Management shall support multiple instantiation of

Execution Management shall support self-initiated graceful shutdown of

The Execution Management shall support the ordered startup and shutdown

The Execution Management shall provide Machine State Management

The Execution Management shall support the analysis of available and required OS resource budgets for Executables and groups of Executables

[RS\_EM\_00001] The Execution Management shall load Executables

each Executable instance

**TOSAR Release 17-03**

<span id="page-30-1"></span>**A.11.1 Added Requirements in 17-03**

**Number Heading**

[\[RS\\_EM\\_00002\]](#page-10-3)

[\[RS\\_EM\\_00005\]](#page-11-0)

[RS\_EM\_00006]

[\[RS\\_EM\\_00008\]](#page-12-0)

[\[RS\\_EM\\_00010\]](#page-13-0)

[\[RS\\_EM\\_00011\]](#page-13-1)

[\[RS\\_EM\\_00100\]](#page-14-2)

[\[RS\\_EM\\_00101\]](#page-15-1)

<span id="page-31-0"></span>**A.11.2 Changed Requirements in 17-03**

<span id="page-31-1"></span>**A.11.3 Deleted Requirements in 17-03**

32 of 32 Document ID 720: AUTOSAR\_AP\_RS\_ExecutionManagement

none

none