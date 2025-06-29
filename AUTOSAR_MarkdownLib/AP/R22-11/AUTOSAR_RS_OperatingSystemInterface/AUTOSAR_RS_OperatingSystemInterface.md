• Changed [\[RS\\_OSI\\_00103\]](#page-8-0) to point

• Uptrace to RS\_Safety[\[1\]](#page-17-0) document • Clarified Execution Management

• Moved time-triggered execution to RS\_ExecutionManagement[\[2\]](#page-17-1)

• Updated document structure • Changed Document Status from

• Removed: RS\_OSI\_00102 and

• Added: [\[RS\\_OSI\\_00207\]](#page-11-0),

• Removed: RS\_OSI\_00101,

• Added: [\[RS\\_OSI\\_00103\]](#page-8-0).

RS\_OSI\_00200 and RS\_OSI\_00205.

Final to published

• Added: use case for [\[RS\\_OSI\\_00201\]](#page-9-0) and [\[RS\\_OSI\\_00202\]](#page-10-0)

RS\_OSI\_00105

[\[RS\\_OSI\\_00208\]](#page-11-1).

to [\[RS\\_Main\\_00060\]](#page-13-0)

• Added [\[RS\\_OSI\\_00209\]](#page-12-0)

description

**Document Title** Requirements on Operating

**Document Change History**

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

1 of 18 Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

**Document Identification No** 718

System Interface

• Minor changes, document clean up

• Initial release

2 of 18 Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

2017-10-27 17-10

2017-03-31 17-03

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 18 Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of This Document](#page-4-0) 5

[2 Conventions to be Used](#page-5-0) 6

[3 Acronyms and Abbreviations](#page-6-0) 7

[4 Requirements Specification](#page-7-0) 8

[5 Requirements Tracing](#page-13-1) 14

[6 References](#page-17-2) 18

4 of 18 Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

[4.1 Functional Overview](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Functional Requirements](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2.1 Assumption of Use](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2.2 General Requirements](#page-8-1) . . . . . . . . . . . . . . . . . . . . . 9 [4.2.3 Operating System Requirements](#page-9-1) . . . . . . . . . . . . . . . . 10 [4.3 Non-Functional Requirements](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . 13

[2.1 Requirements Guidelines](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.1.1 Requirements Quality](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . 6 [2.1.2 Requirements Identification](#page-5-3) . . . . . . . . . . . . . . . . . . . 6 [2.1.3 Requirements Status](#page-5-4) . . . . . . . . . . . . . . . . . . . . . . 6

**Contents**

<span id="page-4-0"></span>**1 Scope of This Document**

[Platform](#page-6-1).

This document specifies the requirements of [AUTOSAR Adaptive Platform](#page-6-1) on the [Operating System](#page-6-2) that is part of the Foundation in the [AUTOSAR Adaptive](#page-6-1)

5 of 18 Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

<span id="page-5-0"></span>**2 Conventions to be Used**

<span id="page-5-1"></span>**2.1 Requirements Guidelines**

<span id="page-5-2"></span>**2.1.1 Requirements Quality**

*[RS\\_Main\\_01025,](#page-15-14) [RS\\_Main\\_01026\)](#page-15-15)*

<span id="page-5-3"></span>**2.1.2 Requirements Identification**

inclusion in a future release of this document.

<span id="page-5-4"></span>**2.1.3 Requirements Status**

sidered in this release:

• [\[RS\\_OSI\\_00204\]](#page-10-1)

• [\[RS\\_OSI\\_00208\]](#page-11-1)

Traceability.

for Traceability.

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[3\]](#page-17-3), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[3\]](#page-17-3), chapter Support

<span id="page-5-5"></span>**[RS\_OSI\_NA]**{DRAFT} dThese requirements are not applicable as they are not within the scope of this release.c*[\(RS\\_Main\\_00026,](#page-13-2) [RS\\_Main\\_00030,](#page-13-3) [RS\\_Main\\_00080,](#page-13-4) [RS\\_-](#page-13-5) [Main\\_00180,](#page-13-5) [RS\\_Main\\_00190,](#page-13-6) [RS\\_Main\\_00230,](#page-13-7) [RS\\_Main\\_00250,](#page-14-0) [RS\\_Main\\_00260,](#page-14-1) [RS\\_Main\\_00261,](#page-14-2) [RS\\_Main\\_00270,](#page-14-3) [RS\\_Main\\_00280,](#page-14-4) [RS\\_Main\\_00300,](#page-14-5) [RS\\_Main\\_-](#page-14-6) [00301,](#page-14-6) [RS\\_Main\\_00310,](#page-14-7) [RS\\_Main\\_00320,](#page-14-8) [RS\\_Main\\_00340,](#page-14-9) [RS\\_Main\\_00350,](#page-14-10) [RS\\_-](#page-14-11) [Main\\_00360,](#page-14-11) [RS\\_Main\\_00440,](#page-14-12) [RS\\_Main\\_00445,](#page-14-13) [RS\\_Main\\_00490,](#page-14-14) [RS\\_Main\\_00491,](#page-14-15) [RS\\_Main\\_00500,](#page-15-0) [RS\\_Main\\_00501,](#page-15-1) [RS\\_Main\\_00507,](#page-15-2) [RS\\_Main\\_00510,](#page-15-3) [RS\\_Main\\_-](#page-15-4) [00511,](#page-15-4) [RS\\_Main\\_00650,](#page-15-5) [RS\\_Main\\_00653,](#page-15-6) [RS\\_Main\\_01001,](#page-15-7) [RS\\_Main\\_01002,](#page-15-8) [RS\\_-](#page-15-9) [Main\\_01003,](#page-15-9) [RS\\_Main\\_01004,](#page-15-10) [RS\\_Main\\_01005,](#page-15-11) [RS\\_Main\\_01007,](#page-15-12) [RS\\_Main\\_01008,](#page-15-13)*

The following requirements are described within this document but not otherwise con-

The functionality described above is subject to modification and will be considered for

6 of 18 Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

ble for the ordered startup and shutdown of the [AUTOSAR Adap-](#page-6-1)

[tive Platform](#page-6-1) and [Adaptive Applications](#page-6-5).

and for providing an interface to hardware resources.

<span id="page-6-0"></span>**3 Acronyms and Abbreviations**

<span id="page-6-4"></span><span id="page-6-1"></span>AUTOSAR Adaptive Platform see [\[4\]](#page-17-4) AUTOSAR Glossary Adaptive Platform Foundation see [\[4\]](#page-17-4) AUTOSAR Glossary Adaptive Application see [\[4\]](#page-17-4) AUTOSAR Glossary

<span id="page-6-8"></span>Application see [\[4\]](#page-17-4) AUTOSAR Glossary

<span id="page-6-7"></span><span id="page-6-6"></span><span id="page-6-3"></span>Machine see [\[4\]](#page-17-4) AUTOSAR Glossary Process see [\[4\]](#page-17-4) AUTOSAR Glossary Functional Cluster see [\[4\]](#page-17-4) AUTOSAR Glossary

<span id="page-6-10"></span>Operating System Interface A [Functional Cluster](#page-6-3) within the [Adaptive Platform](#page-6-4)

<span id="page-6-9"></span><span id="page-6-5"></span>Execution Management The element of the [AUTOSAR Adaptive Platform](#page-6-1) responsi-

<span id="page-6-2"></span>Operating System Software responsible for managing [Processes](#page-6-6) on a [Machine](#page-6-7)

7 of 18 Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

[Foundation](#page-6-4).

**Abbreviation / Acronym: Description:**

<span id="page-7-0"></span>**4 Requirements Specification**

ization and the start-up / shut-down of [Applications](#page-6-8).

The [Operating System](#page-6-2) is responsible for run-time resource management (including time) for all [Applications](#page-6-8) on and within the [AUTOSAR Adaptive Platform](#page-6-1). This includes not only the [Adaptive Applications](#page-6-5) that run on top of ARA provided by [AUTOSAR Adaptive Platform](#page-6-1), but also the [Functional Clusters](#page-6-3) that constitute the platform, which are also implemented as [Applications](#page-6-8). The OS functions in cooperation with [Execution Management](#page-6-9) which is responsible for platform initial-

Note that this [Operating System Interface](#page-6-10) (OSI) requirement specification contains two different categories. The first category contains the requirements that are directly needed by the [Adaptive Applications](#page-6-5). The other category contains the ones that are needed by the [AUTOSAR Adaptive Platform](#page-6-1) to realize implementation of [Functional Clusters](#page-6-3), especially the required mechanisms are difficult or inefficient to be implemented by other software entity than the OS. The most notable such [Functional Cluster](#page-6-3) requiring the various OS mechanisms is [Execution](#page-6-9)

This chapter describes all requirements driving the work to define the [Operating](#page-6-2)

This section describes execution environment of the [AUTOSAR Adaptive Platform](#page-6-1) that is directly or indirectly used to run the [Applications](#page-6-8). This execution environment is not requirements to the [AUTOSAR Adaptive Platform](#page-6-1) in the strict sense, but rather assumptions on properties of [Application](#page-6-8) running on the [AUTOSAR](#page-6-1) [Adaptive Platform](#page-6-1). These assumptions are used to motivate the further requirements, and provide hints for [Application](#page-6-8) developers to check if their use cases are covered in this specification document and which specific requirements are derived

The [Operating System](#page-6-2) section defines requirements on the [Operating System](#page-6-2)

8 of 18 Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

that processes can consider fulfilled in order to achieve their function.

<span id="page-7-1"></span>**4.1 Functional Overview**

<span id="page-7-2"></span>**4.2 Functional Requirements**

[Management](#page-6-9).

[Systems](#page-6-2) functionality.

from those use cases.

<span id="page-7-3"></span>**4.2.1 Assumption of Use**

This section describes APIs that should be exposed to processes on the [AUTOSAR](#page-6-1) [Adaptive Platform](#page-6-1) that closely relates to the [Operating System](#page-6-2) functionality. Some libraries in the system may be considered by a Developer to be part of the [Operating System](#page-6-2) without strictly-speaking belonging to it, for example the C++ runtime libraries. For the purpose of this section, the [Operating System](#page-6-2) kernel and

<span id="page-8-2"></span>**[RS\_OSI\_00100] The Operating System Interface provided to processes shall**

*Description:* The foundation of the [Operating System](#page-6-2) provided to the process shall be

The defined functionality of the POSIX profile PSE51 defined by IEEE1003.13 [\[5\]](#page-17-5) is provided by various off-the-shelf operating systems. The PSE51 profile is intended for embedded systems, with a single multi-threaded process, no file system, no user and group support and only selected options from more general IEEE1003.1 [\[6\]](#page-17-6), which is the well-known POSIX standard. PSE51 offers functions for basic synchronized I/O, high-resolution timer, signals, semaphores, shared memory and threads. As the envisioned [Application](#page-6-8) software components will not require to fork new processes themselves, and only need limited direct access to files, the PSE51 profile is thought to be

Processes are written in C++ and interfaces are expected to conform to C++11. Note that the POSIX API consists of C functions which can be invoked from a

POSIX-compliant as defined by PSE51.

IEEE1003.13 [\[5\]](#page-17-5) and IEEE1003.1 [\[6\]](#page-17-6)

*Description:* The [Operating System](#page-6-2) interface shall support C++11.

c*[\(RS\\_Main\\_00002,](#page-13-8) [RS\\_Main\\_00050,](#page-13-9) [RS\\_Main\\_00150,](#page-13-10) [RS\\_Main\\_00420\)](#page-14-16)*

<span id="page-8-0"></span>**[RS\_OSI\_00103] The Operating System Interface shall support C++.** d

9 of 18 Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

<span id="page-8-1"></span>**4.2.2 General Requirements**

its libraries are considered to be a single entity.

sufficient.

C++ program.

–

*Use Case:* Application portability.

**provide a PSE51-compliant API.** d

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00060\)](#page-13-0)*

*Dependencies:* –

<span id="page-9-3"></span>**[RS\_OSI\_00104] The Operating System Interface shall support the reaction on**

*Description:* The [Operating System](#page-6-2) shall enable processes to react on external stimuli

<span id="page-9-2"></span>**[RS\_OSI\_00105] The Operating System Interface shall support the start of [Exe-](#page-6-9)**

<span id="page-9-0"></span>**[RS\_OSI\_00201] The Operating System shall provide mechanisms for system**

In order to ensure resource availability in the context of a multi-process system, the system integrator/architect may require a set of tools to configure memory

*Description:* The [Operating System](#page-6-2) shall provide mechanisms to configure memory budgeting for each process or for groups of processes.

budgeting for each process or for groups of process.

c*[\(RS\\_Main\\_00002,](#page-13-8) [RS\\_Main\\_00010,](#page-13-12) [RS\\_Main\\_00011,](#page-13-13) [RS\\_Main\\_00012,](#page-13-14) [RS\\_Main\\_-](#page-13-15)*

10 of 18 Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

*Use Case:* security - protection against DoS attacks - resource starvation types.

*[00106,](#page-13-15) [RS\\_Main\\_00150,](#page-13-10) [RS\\_Main\\_00514,](#page-15-16) [RS\\_SAF\\_21402\)](#page-16-0)*

*Description:* The [Operating System](#page-6-2) shall provide means to start the [Execution](#page-6-9) [Management](#page-6-9) functional cluster as first process.

*Rationale:* [Execution Management](#page-6-9) is responsible for startup and shutdown of all processes of the [AUTOSAR Adaptive Platform](#page-6-1).

[Application](#page-6-8) will react on reception of functional data, signals and timers from the platform. Certain computations shall be executed in reaction on these

**process-external stimuli from devices.** d

–

–

c*[\(RS\\_Main\\_00049,](#page-13-11) [RS\\_Main\\_00460\)](#page-14-17)*

–

<span id="page-9-1"></span>**4.2.3 Operating System Requirements**

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

**[cution Management](#page-6-9).** d

*Dependencies:* – *Use Case:* –

**memory budgeting.** d

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

from devices.

application-external stimuli.

c*[\(RS\\_Main\\_00050,](#page-13-9) [RS\\_Main\\_00060,](#page-13-0) [RS\\_Main\\_00460\)](#page-14-17)*

<span id="page-10-0"></span>**[RS\_OSI\_00202] The Operating System shall provide mechanisms for CPU time**

budgeting in terms of CPU time for each process or group of processes.

In order to ensure schedulability in the context of a multi-process system, the system integrator/architect may require a set of tools to configure CPU time

In order to ensure correct task schedulability, the system integrator may require a set of tools to configure the CPU affinity of processes. In a multi-core system, it may be relevant to ensure some process can only run on some CPU cores, to allow other less- or differently-restricted processes to concurrently progress.

*Description:* The [Operating System](#page-6-2) shall provide mechanisms to configure resource

allocated for each process or for groups of processes.

c*[\(RS\\_Main\\_00002,](#page-13-8) [RS\\_Main\\_00010,](#page-13-12) [RS\\_Main\\_00011,](#page-13-13) [RS\\_Main\\_00012,](#page-13-14) [RS\\_Main\\_-](#page-13-15)*

<span id="page-10-2"></span>**[RS\_OSI\_00203] The Operating System should provide mechanisms for binding**

*Description:* The [Operating System](#page-6-2) should provide mechanisms for binding individual processes or groups of processes to CPU cores.

c*[\(RS\\_Main\\_00002,](#page-13-8) [RS\\_Main\\_00010,](#page-13-12) [RS\\_Main\\_00011,](#page-13-13) [RS\\_Main\\_00012,](#page-13-14) [RS\\_Main\\_-](#page-13-9)*

<span id="page-10-1"></span>**[RS\_OSI\_00204]**{DRAFT} **The Operating System shall support authorized operating system object access for the software entities which are allowed to do so.**

mechanisms to achieve secure data access and data exchange.

11 of 18 Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

The [Operating System](#page-6-2) consists of a collection of hardware and software objects, e.g. pipes, files. Safety or/and Security related requirements may be imposed to grant special access rights and permissions in order to avoid unauthorized access to communication channels or to ensure exclusive access

*Description:* The [Operating System](#page-6-2) shall provide access rights and permissions

to the process-specific data stored persistently.

*Use Case:* security - protection against DoS attacks - resource starvation types.

*[00106,](#page-13-15) [RS\\_Main\\_00150,](#page-13-10) [RS\\_Main\\_00514,](#page-15-16) [RS\\_SAF\\_21401\)](#page-15-17)*

**budgeting.** d

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

d

*Dependencies:* – *Use Case:* –

*Dependencies:* –

–

–

–

c*[\(RS\\_Main\\_00010,](#page-13-12) [RS\\_Main\\_00170,](#page-13-16) [RS\\_Main\\_00514\)](#page-15-16)*

*[00050,](#page-13-9) [RS\\_Main\\_00106,](#page-13-15) [RS\\_Main\\_00514\)](#page-15-16)*

**processes to CPU cores.** d

<span id="page-11-2"></span>**[RS\_OSI\_00206] The Operating System shall provide multi-process support for**

*Description:* The [Operating System](#page-6-2) shall provide mechanisms to let multiple processes

another process without explicit data sharing.

c*[\(RS\\_Main\\_00010,](#page-13-12) [RS\\_Main\\_00049,](#page-13-11) [RS\\_Main\\_00106,](#page-13-15) [RS\\_SAF\\_21403\)](#page-16-1)*

<span id="page-11-0"></span>**[RS\_OSI\_00207] The [Operating System](#page-6-2) shall provide the capability to share**

Each process may have a different robustness, safety and security level. As a consequence, an incorrect memory access from one process execution shall not result in a corruption of memory in another process, unless the data area is explicitly shared. In addition, a process may not access or read data from

The [Operating System](#page-6-2) shall provide mechanisms to run the same code and

To allow more efficient memory usage both in runtime memory and non-volatile storage, as well as making platform updates faster, applications may be linked against shared code and data objects. Using shared objects is not intended however to be mandatory for use by the [AUTOSAR Adaptive Platform](#page-6-1), as

The [Operating System](#page-6-2) shall ensure that either a process does not access operating system functionality via a system call at all, or the system call has to

This requirement was visible before 18-10 Specification Release as

12 of 18 Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

associated data copy in multiple processes by using a shared object mechanism, where data is either read-only or a process-private copy.

security, safety or other constraints may require not to use this feature.

<span id="page-11-1"></span>**[RS\_OSI\_00208]**{DRAFT} **The [Operating System](#page-6-2) shall only allow processes to**

*Rationale:* A process with full access to the Platform could cause significant damage.

run isolated from each other.

**isolation of applications.** d

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

–

**code and data in an implicit manner.** d

–

**access required functionality.** d

c*[\(RS\\_Main\\_00010,](#page-13-12) [RS\\_Main\\_00514\)](#page-15-16)*

c*[\(RS\\_Main\\_00410,](#page-14-18) [RS\\_Main\\_00150,](#page-13-10) [RS\\_Main\\_00503\)](#page-15-18)*

be authorized.

[RS\_SEC\_05009].

<span id="page-12-0"></span>**[RS\_OSI\_00209]**{DRAFT} **The [Operating System](#page-6-2) shall support error handling**

*Description:* The [Operating System](#page-6-2) shall support error handling including unrecoverable

the system. These situations are typically expected to result from a misconfigured system and therefore a suitable response might be to halt startup so that the misconfiguration can be resolved outside of the OS context.

This requirement was visible before 18-10 Specification Release as

13 of 18 Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

The operating system may face conditions where has no mechanism to recover

The Operating System can not start EM and hence the platform as a whole cannot be started - it is not possible to recover from this situation hence The

**including unrecoverable errors.** d

*Rationale:*

*Use Case:*

*Supporting Material:*

No content.

*Dependencies:* –

errors.

OS shall halt startup.

[RS\_SEC\_05009].

c*[\(RS\\_Main\\_00010,](#page-13-12) [RS\\_Main\\_00514\)](#page-15-16)*

<span id="page-12-1"></span>**4.3 Non-Functional Requirements**

[\[RS\\_OSI\\_00100\]](#page-8-2) [\[RS\\_OSI\\_00201\]](#page-9-0) [\[RS\\_OSI\\_00202\]](#page-10-0) [\[RS\\_OSI\\_00203\]](#page-10-2)

[\[RS\\_OSI\\_00203\]](#page-10-2) [\[RS\\_OSI\\_00204\]](#page-10-1) [\[RS\\_OSI\\_00206\]](#page-11-2) [\[RS\\_OSI\\_00208\]](#page-11-1)

[\[RS\\_OSI\\_00201\]](#page-9-0) [\[RS\\_OSI\\_00202\]](#page-10-0)

[\[RS\\_OSI\\_00201\]](#page-9-0) [\[RS\\_OSI\\_00202\]](#page-10-0)

[\[RS\\_OSI\\_00105\]](#page-9-2) [\[RS\\_OSI\\_00206\]](#page-11-2)

[\[RS\\_OSI\\_00100\]](#page-8-2) [\[RS\\_OSI\\_00104\]](#page-9-3)

[\[RS\\_OSI\\_00103\]](#page-8-0) [\[RS\\_OSI\\_00104\]](#page-9-3)

[\[RS\\_OSI\\_00201\]](#page-9-0) [\[RS\\_OSI\\_00202\]](#page-10-0) [\[RS\\_OSI\\_00203\]](#page-10-2) [\[RS\\_OSI\\_00206\]](#page-11-2)

[\[RS\\_OSI\\_00100\]](#page-8-2) [\[RS\\_OSI\\_00201\]](#page-9-0) [\[RS\\_OSI\\_00202\]](#page-10-0) [\[RS\\_OSI\\_00207\]](#page-11-0)

[\[RS\\_OSI\\_00209\]](#page-12-0)

[\[RS\\_OSI\\_00203\]](#page-10-2)

[\[RS\\_OSI\\_00203\]](#page-10-2)

[\[RS\\_OSI\\_00203\]](#page-10-2)

[\[RS\\_OSI\\_00204\]](#page-10-1)

[\[RS\\_OSI\\_NA\]](#page-5-5)

[\[RS\\_OSI\\_NA\]](#page-5-5)

The following tables reference the requirements specified in [\[7\]](#page-17-7) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

<span id="page-13-12"></span>**[RS\_Main\_00010]** Safety Mechanisms [\[RS\\_OSI\\_00201\]](#page-9-0) [\[RS\\_OSI\\_00202\]](#page-10-0)

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

software platform for high performance computing

speed and high bandwidth communication between

<span id="page-13-3"></span>**[RS\_Main\_00030]** Safety Related Process Support [\[RS\\_OSI\\_NA\]](#page-5-5)

Execution Management for running multiple applications

Execution Framework towards applications to implement concurrent application internal

Communication Interface

<span id="page-13-4"></span>**[RS\_Main\_00080]** Formal Description Language [\[RS\\_OSI\\_NA\]](#page-5-5)

with new SWCs without recompiling the platform

access to ECU data and

<span id="page-13-5"></span>**[RS\_Main\_00180]** Intellectual Property Protection [\[RS\\_OSI\\_NA\]](#page-5-5)

<span id="page-13-7"></span>**[RS\_Main\_00230]** Network Technology Support [\[RS\\_OSI\\_NA\]](#page-5-5)

14 of 18 Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

possibility to extend the software

deployment and reallocation of AUTOSAR Application Software

<span id="page-13-1"></span>**5 Requirements Tracing**

<span id="page-13-8"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a

<span id="page-13-13"></span>**[RS\_Main\_00011]** Mechanisms for Reliable

<span id="page-13-14"></span>**[RS\_Main\_00012]** Highly Available Systems Support

<span id="page-13-2"></span>**[RS\_Main\_00026]** AUTOSAR shall support high

<span id="page-13-11"></span>**[RS\_Main\_00049]** AUTOSAR shall provide an

<span id="page-13-9"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an

<span id="page-13-0"></span>**[RS\_Main\_00060]** Standardized Application

<span id="page-13-15"></span>**[RS\_Main\_00106]** AUTOSAR shall provide the

<span id="page-13-10"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-13-16"></span>**[RS\_Main\_00170]** AUTOSAR shall provide secure

services

Integration

<span id="page-13-6"></span>**[RS\_Main\_00190]** Non-AUTOSAR Software

foundation

executed SW

control flows

platforms

Systems

[\[RS\\_OSI\\_NA\]](#page-5-5)

[\[RS\\_OSI\\_NA\]](#page-5-5)

[\[RS\\_OSI\\_NA\]](#page-5-5)

[\[RS\\_OSI\\_NA\]](#page-5-5)

[\[RS\\_OSI\\_NA\]](#page-5-5)

[\[RS\\_OSI\\_NA\]](#page-5-5)

[\[RS\\_OSI\\_NA\]](#page-5-5)

[\[RS\\_OSI\\_NA\]](#page-5-5)

[\[RS\\_OSI\\_NA\]](#page-5-5)

[\[RS\\_OSI\\_00207\]](#page-11-0)

[\[RS\\_OSI\\_00100\]](#page-8-2)

[\[RS\\_OSI\\_NA\]](#page-5-5)

[\[RS\\_OSI\\_NA\]](#page-5-5)

[\[RS\\_OSI\\_NA\]](#page-5-5)

[\[RS\\_OSI\\_00104\]](#page-9-3) [\[RS\\_OSI\\_00105\]](#page-9-2)

**Requirement Description Satisfied by**

<span id="page-14-1"></span>**[RS\_Main\_00260]** Runtime Diagnostics Means [\[RS\\_OSI\\_NA\]](#page-5-5)

<span id="page-14-3"></span>**[RS\_Main\_00270]** Backward Compatibility [\[RS\\_OSI\\_NA\]](#page-5-5)

Communication Protocols

exchange formats to support work-share in large inter and intra company development

for data exchange to support work-share in large inter- and intra-company development

hierarchical Application Software

to specify system development

continuous timing requirement

<span id="page-14-11"></span>**[RS\_Main\_00360]** Variant Management Support [\[RS\\_OSI\\_NA\]](#page-5-5)

specifications for routines commonly used by Application Software to support sharing and

software standards and

consolidate de-facto standards for basic software functionality

access to non-volatile memory

access to crypto-specific HW

methods to organize mode management on Application, ECU and System level

compliant to ISO26262

<span id="page-14-15"></span>**[RS\_Main\_00491]** Function Monitoring [\[RS\\_OSI\\_NA\]](#page-5-5)

15 of 18 Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

roles and activities

provide a predefinition of typical

<span id="page-14-0"></span>**[RS\_Main\_00250]** AUTOSAR methodology shall

<span id="page-14-2"></span>**[RS\_Main\_00261]** AUTOSAR shall provide means for calibration

<span id="page-14-4"></span>**[RS\_Main\_00280]** Standardized Automotive

<span id="page-14-5"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data

groups

groups

<span id="page-14-8"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats

analysis

Architecture

optimization

<span id="page-14-16"></span>**[RS\_Main\_00420]** AUTOSAR shall use established

<span id="page-14-12"></span>**[RS\_Main\_00440]** AUTOSAR shall standardize

<span id="page-14-13"></span>**[RS\_Main\_00445]** AUTOSAR shall standardize

<span id="page-14-17"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize

<span id="page-14-14"></span>**[RS\_Main\_00490]** AUTOSAR processes shall be

and SW

<span id="page-14-9"></span>**[RS\_Main\_00340]** AUTOSAR shall support the

<span id="page-14-10"></span>**[RS\_Main\_00350]** Documented Software

<span id="page-14-18"></span>**[RS\_Main\_00410]** AUTOSAR shall provide

design methods

<span id="page-14-7"></span>**[RS\_Main\_00310]** AUTOSAR shall support

<span id="page-14-6"></span>**[RS\_Main\_00301]** AUTOSAR shall specify profiles

[\[RS\\_OSI\\_NA\]](#page-5-5)

[\[RS\\_OSI\\_NA\]](#page-5-5)

[\[RS\\_OSI\\_NA\]](#page-5-5)

[\[RS\\_OSI\\_NA\]](#page-5-5)

[\[RS\\_OSI\\_NA\]](#page-5-5)

[\[RS\\_OSI\\_NA\]](#page-5-5)

[\[RS\\_OSI\\_NA\]](#page-5-5)

[\[RS\\_OSI\\_NA\]](#page-5-5)

[\[RS\\_OSI\\_NA\]](#page-5-5)

[\[RS\\_OSI\\_NA\]](#page-5-5)

[\[RS\\_OSI\\_NA\]](#page-5-5)

[\[RS\\_OSI\\_NA\]](#page-5-5)

[\[RS\\_OSI\\_NA\]](#page-5-5)

[\[RS\\_OSI\\_NA\]](#page-5-5)

[\[RS\\_OSI\\_00202\]](#page-10-0)

[\[RS\\_OSI\\_00203\]](#page-10-2) [\[RS\\_OSI\\_00204\]](#page-10-1) [\[RS\\_OSI\\_00208\]](#page-11-1) [\[RS\\_OSI\\_00209\]](#page-12-0)

[\[RS\\_OSI\\_00207\]](#page-11-0)

**Requirement Description Satisfied by**

redundancy concepts

of communication and

application software at runtime.

<span id="page-15-16"></span>**[RS\_Main\_00514]** System Security Support [\[RS\\_OSI\\_00201\]](#page-9-0) [\[RS\\_OSI\\_00202\]](#page-10-0)

<span id="page-15-3"></span>**[RS\_Main\_00510]** Secure Onboard Communication [\[RS\\_OSI\\_NA\]](#page-5-5)

and download of data and

<span id="page-15-6"></span>**[RS\_Main\_00653]** Means for Functional Modeling [\[RS\\_OSI\\_NA\]](#page-5-5)

service-oriented communication

data-oriented communication

standards for wireless off-board

<span id="page-15-0"></span>**[RS\_Main\_00500]** AUTOSAR shall provide naming conventions

<span id="page-15-18"></span>**[RS\_Main\_00503]** AUTOSAR shall support change

virtualization

<span id="page-15-1"></span>**[RS\_Main\_00501]** AUTOSAR shall support

<span id="page-15-2"></span>**[RS\_Main\_00507]** Development Collaboration Support

<span id="page-15-4"></span>**[RS\_Main\_00511]** AUTOSAR shall support

<span id="page-15-5"></span>**[RS\_Main\_00650]** AUTOSAR shall support up -

<span id="page-15-7"></span>**[RS\_Main\_01001]** Intra ECU Communication Support

<span id="page-15-8"></span>**[RS\_Main\_01002]** AUTOSAR shall support

<span id="page-15-9"></span>**[RS\_Main\_01003]** AUTOSAR shall support

<span id="page-15-10"></span>**[RS\_Main\_01004]** AUTOSAR shall support

<span id="page-15-11"></span>**[RS\_Main\_01005]** AUTOSAR shall establish

communication

dynamically

communication

target and onboard

<span id="page-15-12"></span>**[RS\_Main\_01007]** AUTOSAR communication shall

<span id="page-15-13"></span>**[RS\_Main\_01008]** AUTOSAR shall provide secure

entities

<span id="page-15-15"></span>**[RS\_Main\_01026]** AUTOSAR shall support tracing

onboard

<span id="page-15-14"></span>**[RS\_Main\_01025]** AUTOSAR shall support

<span id="page-15-17"></span>**[RS\_SAF\_21401]** The OS shall support a

communication paths

assure quality of service on

communication with off-board

debugging of software on the

and profiling on the target and

16 of 18 Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

mechanism that prevents starvation of applications or processes on the basis of CPU usage (under the respect of available resources).

software

[\[RS\\_OSI\\_00201\]](#page-9-0)

[\[RS\\_OSI\\_00206\]](#page-11-2)

**Requirement Description Satisfied by**

that only allowed memory accesses are made.

17 of 18 Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

reservation for memory in the interval [min,max]. If max is not specified it shall be considered

<span id="page-16-0"></span>**[RS\_SAF\_21402]** The OS shall support resource

<span id="page-16-1"></span>**[RS\_SAF\_21403]** Operating System shall ensure

as unlimited.

<span id="page-17-0"></span>[1] Safety Requirements for AUTOSAR Adaptive Platform and AUTOSAR Classic

<span id="page-17-5"></span>[5] IEEE Standard for Information Technology- Standardized Application Environment

<span id="page-17-6"></span>[6] Standard for Information Technology–Portable Operating System Interface

18 of 18 Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

Profile (AEP)-POSIX Realtime and Embedded Application Support <https://standards.ieee.org/findstds/standard/1003.13-2003.html>

<span id="page-17-2"></span>**6 References**

AUTOSAR\_RS\_Safety

<span id="page-17-3"></span>[3] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-17-7"></span>[7] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-17-1"></span>[2] Requirements on Execution Management AUTOSAR\_RS\_ExecutionManagement

AUTOSAR\_TPS\_StandardizationTemplate

(POSIX(R)) Base Specifications, Issue 7

<http://pubs.opengroup.org/onlinepubs/9699919799/>

Platform

<span id="page-17-4"></span>[4] Glossary