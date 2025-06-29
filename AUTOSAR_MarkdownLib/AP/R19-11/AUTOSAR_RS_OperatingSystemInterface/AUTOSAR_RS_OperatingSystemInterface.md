• Updated document structure • Changed Document Status from

• Removed: RS\_OSI\_00102 and

• Added: [\[RS\\_OSI\\_00207\]](#page-9-0),

• Removed: RS\_OSI\_00101,

• Added: [\[RS\\_OSI\\_00103\]](#page-6-0).

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

RS\_OSI\_00200 and RS\_OSI\_00205.

• Minor changes, document clean up

Final to published

• Added: use case for [\[RS\\_OSI\\_00201\]](#page-7-0) and [\[RS\\_OSI\\_00202\]](#page-8-0)

RS\_OSI\_00105

[\[RS\\_OSI\\_00208\]](#page-10-0).

• Initial release

— AUTOSAR CONFIDENTIAL —

**Document Title** Requirements on Operating

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

1 of 15

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 718

System Interface

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 15

writing from the publisher.

[1 Scope of This Document](#page-3-0) 4

[2 Conventions to be Used](#page-3-1) 4

[3 Acronyms and Abbreviations](#page-4-0) 5

[4 Requirements Specification](#page-4-1) 5

[5 Requirements Tracing](#page-10-2) 11

[6 References](#page-14-0) 15

— AUTOSAR CONFIDENTIAL —

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

[4.1 Functional Overview](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [4.2 Functional Requirements](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [4.2.1 Assumption of Use](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . 6 [4.2.2 General Requirements](#page-5-2) . . . . . . . . . . . . . . . . . . . . . 6 [4.2.3 Operating System Requirements](#page-7-1) . . . . . . . . . . . . . . . . 8 [4.3 Non-Functional Requirements](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . 11

[2.1 Requirements Guidelines](#page-3-2) . . . . . . . . . . . . . . . . . . . . . . . . . 4 [2.1.1 Requirements Quality](#page-3-3) . . . . . . . . . . . . . . . . . . . . . . 4 [2.1.2 Requirements Identification](#page-3-4) . . . . . . . . . . . . . . . . . . . 4 [2.1.3 Requirements Status](#page-3-5) . . . . . . . . . . . . . . . . . . . . . . 4

**Table of Contents**

3 of 15

<span id="page-3-0"></span>**1 Scope of This Document**

<span id="page-3-1"></span>**2 Conventions to be Used**

<span id="page-3-2"></span>**2.1 Requirements Guidelines**

<span id="page-3-4"></span>**2.1.2 Requirements Identification**

<span id="page-3-5"></span>**2.1.3 Requirements Status**

sidered in this release:

• [\[RS\\_OSI\\_00204\]](#page-8-1)

• [\[RS\\_OSI\\_00208\]](#page-10-0)

4 of 15

<span id="page-3-3"></span>**2.1.1 Requirements Quality**

[Platform](#page-4-3).

Traceability.

for Traceability.

This document specifies the requirements of [AUTOSAR Adaptive Platform](#page-4-3) on the [Operating System](#page-4-4) that is part of the Foundation in the [AUTOSAR Adaptive](#page-4-3)

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-14-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-14-1), chapter Support

<span id="page-3-6"></span>**[RS\_OSI\_NA]**{DRAFT} dThese requirements are not applicable as they are not within the scope of this release.c*[\(RS\\_Main\\_00026,](#page-11-0) [RS\\_Main\\_00030,](#page-11-1) [RS\\_Main\\_00080,](#page-11-2) [RS\\_-](#page-11-3) [Main\\_00140,](#page-11-3) [RS\\_Main\\_00160,](#page-11-4) [RS\\_Main\\_00161,](#page-11-5) [RS\\_Main\\_00180,](#page-11-6) [RS\\_Main\\_00190,](#page-11-7) [RS\\_Main\\_00230,](#page-11-8) [RS\\_Main\\_00250,](#page-12-0) [RS\\_Main\\_00260,](#page-12-1) [RS\\_Main\\_00261,](#page-12-2) [RS\\_Main\\_-](#page-12-3) [00270,](#page-12-3) [RS\\_Main\\_00280,](#page-12-4) [RS\\_Main\\_00300,](#page-12-5) [RS\\_Main\\_00301,](#page-12-6) [RS\\_Main\\_00310,](#page-12-7) [RS\\_-](#page-12-8) [Main\\_00320,](#page-12-8) [RS\\_Main\\_00350,](#page-12-9) [RS\\_Main\\_00360,](#page-12-10) [RS\\_Main\\_00440,](#page-12-11) [RS\\_Main\\_00445,](#page-13-0) [RS\\_Main\\_00480,](#page-13-1) [RS\\_Main\\_00490,](#page-13-2) [RS\\_Main\\_00491,](#page-13-3) [RS\\_Main\\_00500,](#page-13-4) [RS\\_Main\\_-](#page-13-5) [00501,](#page-13-5) [RS\\_Main\\_00507,](#page-13-6) [RS\\_Main\\_00510,](#page-13-7) [RS\\_Main\\_00511,](#page-13-8) [RS\\_Main\\_00650,](#page-13-9) [RS\\_-](#page-13-10) [Main\\_01001,](#page-13-10) [RS\\_Main\\_01002,](#page-13-11) [RS\\_Main\\_01003,](#page-13-12) [RS\\_Main\\_01004,](#page-13-13) [RS\\_Main\\_01005,](#page-13-14)*

The following requirements are described within this document but not otherwise con-

— AUTOSAR CONFIDENTIAL —

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

*[RS\\_Main\\_01007,](#page-13-15) [RS\\_Main\\_01008,](#page-14-2) [RS\\_Main\\_01025,](#page-14-3) [RS\\_Main\\_01026\)](#page-14-4)*

The functionality described above is subject to modification and will be considered for

<span id="page-4-12"></span>Operating System Interface A [Functional Cluster](#page-4-5) within the [Adaptive Platform](#page-4-6)

<span id="page-4-11"></span><span id="page-4-10"></span>Execution Management A [Functional Cluster](#page-4-5) within the [Adaptive Platform](#page-4-6)

<span id="page-4-4"></span>Operating System Software responsible for managing [Processes](#page-4-7) on a [Machine](#page-4-8)

The [Operating System](#page-4-4) is responsible for run-time resource management (including time) for all [Applications](#page-4-9) on and within the [AUTOSAR Adaptive Platform](#page-4-3). This includes not only the [Adaptive Applications](#page-4-10) that run on top of ARA provided by [AUTOSAR Adaptive Platform](#page-4-3), but also the [Functional Clusters](#page-4-5) that constitute the platform, which are also implemented as [Applications](#page-4-9). The OS functions in cooperation with [Execution Management](#page-4-11) which is responsible for platform initial-

Note that this [Operating System Interface](#page-4-12) (OSI) requirement specification contains two different categories. The first category contains the requirements that are directly needed by the [Adaptive Applications](#page-4-10). The other category contains the ones that are needed by the [AUTOSAR Adaptive Platform](#page-4-3) to realize implementation of [Functional Clusters](#page-4-5), especially the required mechanisms are difficult or inefficient to be implemented by other software entity than the OS. The most notable such [Functional Cluster](#page-4-5) requiring the various OS mechanisms is [Execution](#page-4-11)

— AUTOSAR CONFIDENTIAL —

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

and for providing an interface to hardware resources.

[Foundation](#page-4-6).

[Foundation](#page-4-6).

inclusion in a future release of this document.

**Abbreviation / Acronym: Description:**

<span id="page-4-0"></span>**3 Acronyms and Abbreviations**

<span id="page-4-6"></span><span id="page-4-3"></span>AUTOSAR Adaptive Platform see [\[2\]](#page-14-5) AUTOSAR Glossary Adaptive Platform Foundation see [\[2\]](#page-14-5) AUTOSAR Glossary Adaptive Application see [\[2\]](#page-14-5) AUTOSAR Glossary

<span id="page-4-9"></span>Application see [\[2\]](#page-14-5) AUTOSAR Glossary

<span id="page-4-8"></span><span id="page-4-7"></span><span id="page-4-5"></span>Machine see [\[2\]](#page-14-5) AUTOSAR Glossary Process see [\[2\]](#page-14-5) AUTOSAR Glossary Functional Cluster see [\[2\]](#page-14-5) AUTOSAR Glossary

ization and the start-up / shut-down of [Applications](#page-4-9).

<span id="page-4-1"></span>**4 Requirements Specification**

<span id="page-4-2"></span>**4.1 Functional Overview**

[Management](#page-4-11).

5 of 15

This chapter describes all requirements driving the work to define the [Operating](#page-4-4)

This section describes execution environment of the [AUTOSAR Adaptive Platform](#page-4-3) that is directly or indirectly used to run the [Applications](#page-4-9). This execution environment is not requirements to the [AUTOSAR Adaptive Platform](#page-4-3) in the strict sense, but rather assumptions on properties of [Application](#page-4-9) running on the [AUTOSAR](#page-4-3) [Adaptive Platform](#page-4-3). These assumptions are used to motivate the further requirements, and provide hints for [Application](#page-4-9) developers to check if their use cases are covered in this specification document and which specific requirements are derived

The [Operating System](#page-4-4) section defines requirements on the [Operating System](#page-4-4)

This section describes APIs that should be exposed to processes on the [AUTOSAR](#page-4-3) [Adaptive Platform](#page-4-3) that closely relates to the [Operating System](#page-4-4) functionality. Some libraries in the system may be considered by a Developer to be part of the [Operating System](#page-4-4) without strictly-speaking belonging to it, for example the C++ runtime libraries. For the purpose of this section, the [Operating System](#page-4-4) kernel and

<span id="page-5-3"></span>**[RS\_OSI\_00100] The Operating System Interface provided to processes shall**

*Description:* The foundation of the [Operating System](#page-4-4) provided to the process shall be

5

— AUTOSAR CONFIDENTIAL —

The defined functionality of the POSIX profile PSE51 defined by IEEE1003.13 [\[3\]](#page-14-6) is provided by various off-the-shelf operating systems. The PSE51 profile is intended for embedded systems, with a single multi-threaded process, no file system, no user and group support and only selected options from more general IEEE1003.1 [\[4\]](#page-14-7), which is the well-known POSIX standard. PSE51 offers functions for basic synchronized I/O, high-resolution timer, signals, 5

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

POSIX-compliant as defined by PSE51.

that processes can consider fulfilled in order to achieve their function.

<span id="page-5-0"></span>**4.2 Functional Requirements**

[Systems](#page-4-4) functionality.

from those use cases.

<span id="page-5-2"></span>**4.2.2 General Requirements**

its libraries are considered to be a single entity.

**provide a PSE51-compliant API.** d

*Type:* valid

*Rationale:*

6 of 15

<span id="page-5-1"></span>**4.2.1 Assumption of Use**

4

<span id="page-6-2"></span>**[RS\_OSI\_00102]**{DRAFT} **The Operating System Interface shall support time-**

*Description:* The [Operating System](#page-4-4) shall facilitate time-triggered periodic execution.

need to contain at least external timers, but are not limited to.

<span id="page-6-1"></span>**[RS\_OSI\_00104] The Operating System Interface shall support the reaction on**

— AUTOSAR CONFIDENTIAL —

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

Algorithms in processes can be time-triggered. The OS needs to provide mechanisms to allow the time-triggered execution of applications. The triggers

Processes are written in C++ and interfaces are expected to conform to C++11. Note that the POSIX API consists of C functions which can be invoked from a

sufficient.

IEEE1003.13 [\[3\]](#page-14-6) and IEEE1003.1 [\[4\]](#page-14-7)

c*[\(RS\\_Main\\_00002,](#page-10-3) [RS\\_Main\\_00050,](#page-11-9) [RS\\_Main\\_00150,](#page-11-10) [RS\\_Main\\_00420\)](#page-12-12)*

<span id="page-6-0"></span>**[RS\_OSI\_00103] The Operating System Interface shall support C++.** d

*Description:* The [Operating System](#page-4-4) interface shall support C++11.

*Use Case:* Application portability.

–

C++ program.

–

**process-external stimuli from devices.** d

*Dependencies:* –

**triggered execution.** d

*Type:* draft

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00340\)](#page-12-13)*

*Type:* valid

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00513\)](#page-13-16)*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

7 of 15

4 semaphores, shared memory and threads. As the envisioned [Application](#page-4-9) software components will not require to fork new processes themselves, and only need limited direct access to files, the PSE51 profile is thought to be

*Description:* The [Operating System](#page-4-4) shall enable processes to react on external stimuli

c*[\(RS\\_Main\\_00050,](#page-11-9) [RS\\_Main\\_00060,](#page-11-11) [RS\\_Main\\_00460,](#page-13-17) [RS\\_Main\\_00160\)](#page-11-4)*

<span id="page-7-2"></span>**[RS\_OSI\_00105] The Operating System Interface shall support the start of [Exe-](#page-4-11)**

*Description:* The [Operating System](#page-4-4) shall provide means to start the [Execution](#page-4-11) [Management](#page-4-11) functional cluster as first process.

*Rationale:* [Execution Management](#page-4-11) is responsible for startup and shutdown of all processes of the [AUTOSAR Adaptive Platform](#page-4-3).

<span id="page-7-0"></span>**[RS\_OSI\_00201] The Operating System shall provide mechanisms for system**

*Description:* The [Operating System](#page-4-4) shall provide mechanisms to configure memory budgeting for each process or for groups of processes.

budgeting for each process or for groups of process.

5

— AUTOSAR CONFIDENTIAL —

*Use Case:* security - protection against DoS attacks - resource starvation types.

In order to ensure resource availability in the context of a multi-process system, the system integrator/architect may require a set of tools to configure memory

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

[Application](#page-4-9) will react on reception of functional data, signals and timers from the platform. Certain computations shall be executed in reaction on these

*Type:* valid

*Dependencies:* – *Use Case:* –

**[cution Management](#page-4-11).** d

*Type:* valid

*Dependencies:* – *Use Case:* –

**memory budgeting.** d

*Type:* valid

*Dependencies:* –

*Rationale:*

8 of 15

*Supporting Material:*

*Rationale:*

*Supporting Material:*

from devices.

–

–

c*[\(RS\\_Main\\_00049,](#page-11-12) [RS\\_Main\\_00460\)](#page-13-17)*

<span id="page-7-1"></span>**4.2.3 Operating System Requirements**

application-external stimuli.

4

c*[\(RS\\_Main\\_00002,](#page-10-3) [RS\\_Main\\_00010,](#page-10-4) [RS\\_Main\\_00011,](#page-10-5) [RS\\_Main\\_00012,](#page-10-6) [RS\\_Main\\_-](#page-11-13)*

**[RS\_OSI\_00202] The Operating System shall provide mechanisms for CPU time**

*Description:* The [Operating System](#page-4-4) shall provide mechanisms to configure resource

allocated for each process or for groups of processes.

c*[\(RS\\_Main\\_00002,](#page-10-3) [RS\\_Main\\_00010,](#page-10-4) [RS\\_Main\\_00011,](#page-10-5) [RS\\_Main\\_00012,](#page-10-6) [RS\\_Main\\_-](#page-11-13)*

**[RS\_OSI\_00203] The Operating System should provide mechanisms for binding**

*Description:* The [Operating System](#page-4-4) should provide mechanisms for binding individual processes or groups of processes to CPU cores.

c*[\(RS\\_Main\\_00002,](#page-10-3) [RS\\_Main\\_00010,](#page-10-4) [RS\\_Main\\_00011,](#page-10-5) [RS\\_Main\\_00012,](#page-10-6) [RS\\_Main\\_-](#page-11-9)*

**[RS\_OSI\_00204]**{DRAFT} **The Operating System shall support authorized operating system object access for the software entities which are allowed to do so.**

— AUTOSAR CONFIDENTIAL —

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

*Use Case:* security - protection against DoS attacks - resource starvation types.

budgeting in terms of CPU time for each process or group of processes.

In order to ensure schedulability in the context of a multi-process system, the system integrator/architect may require a set of tools to configure CPU time

In order to ensure correct task schedulability, the system integrator may require a set of tools to configure the CPU affinity of processes. In a multi-core system, it may be relevant to ensure some process can only run on some CPU cores, to allow other less- or differently-restricted processes to concurrently progress.

*Supporting Material:*

**budgeting.** d

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

d

9 of 15

*Type:* valid

*Dependencies:* –

–

–

–

<span id="page-8-1"></span>*[00050,](#page-11-9) [RS\\_Main\\_00106,](#page-11-13) [RS\\_Main\\_00514\)](#page-13-18)*

**processes to CPU cores.** d

*Type:* valid

*Dependencies:* – *Use Case:* –

<span id="page-8-2"></span>*[00106,](#page-11-13) [RS\\_Main\\_00150,](#page-11-10) [RS\\_Main\\_00514\)](#page-13-18)*

<span id="page-8-0"></span>*[00106,](#page-11-13) [RS\\_Main\\_00150,](#page-11-10) [RS\\_Main\\_00514\)](#page-13-18)*

*Description:* The [Operating System](#page-4-4) shall provide access rights and permissions

to the process-specific data stored persistently.

mechanisms to achieve secure data access and data exchange.

**[RS\_OSI\_00206] The Operating System shall provide multi-process support for**

*Description:* The [Operating System](#page-4-4) shall provide mechanisms to let multiple processes

<span id="page-9-0"></span>**[RS\_OSI\_00207] The [Operating System](#page-4-4) shall provide the capability to share**

another process without explicit data sharing.

Each process may have a different robustness, safety and security level. As a consequence, an incorrect memory access from one process execution shall not result in a corruption of memory in another process, unless the data area is explicitly shared. In addition, a process may not access or read data from

The [Operating System](#page-4-4) shall provide mechanisms to run the same code and

To allow more efficient memory usage both in runtime memory and non-volatile storage, as well as making platform updates faster, applications may be linked against shared code and data objects. Using shared objects is not intended however to be mandatory for use by the [AUTOSAR Adaptive Platform](#page-4-3), as

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

associated data copy in multiple processes by using a shared object mechanism, where data is either read-only or a process-private copy.

security, safety or other constraints may require not to use this feature.

5

— AUTOSAR CONFIDENTIAL —

The [Operating System](#page-4-4) consists of a collection of hardware and software objects, e.g. pipes, files. Safety or/and Security related requirements may be imposed to grant special access rights and permissions in order to avoid unauthorized access to communication channels or to ensure exclusive access

*Type:* draft

*Dependencies:* – *Use Case:* –

–

–

**code and data in an implicit manner.** d

**isolation of applications.** d

*Type:* valid

*Dependencies:* – *Use Case:* –

*Type:* valid

<span id="page-9-1"></span>c*[\(RS\\_Main\\_00010,](#page-10-4) [RS\\_Main\\_00170,](#page-11-14) [RS\\_Main\\_00514\)](#page-13-18)*

run isolated from each other.

c*[\(RS\\_Main\\_00010,](#page-10-4) [RS\\_Main\\_00049,](#page-11-12) [RS\\_Main\\_00106\)](#page-11-13)*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

10 of 15

[\[RS\\_OSI\\_00100\]](#page-5-3) [\[RS\\_OSI\\_00201\]](#page-7-0) [\[RS\\_OSI\\_00202\]](#page-8-0) [\[RS\\_OSI\\_00203\]](#page-8-2)

[\[RS\\_OSI\\_00201\]](#page-7-0) [\[RS\\_OSI\\_00202\]](#page-8-0) [\[RS\\_OSI\\_00203\]](#page-8-2) [\[RS\\_OSI\\_00204\]](#page-8-1) [\[RS\\_OSI\\_00206\]](#page-9-1) [\[RS\\_OSI\\_00208\]](#page-10-0)

[\[RS\\_OSI\\_00201\]](#page-7-0) [\[RS\\_OSI\\_00202\]](#page-8-0)

[\[RS\\_OSI\\_00201\]](#page-7-0) [\[RS\\_OSI\\_00202\]](#page-8-0)

[\[RS\\_OSI\\_00203\]](#page-8-2)

[\[RS\\_OSI\\_00203\]](#page-8-2)

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

4

<span id="page-10-0"></span>**[RS\_OSI\_00208]**{DRAFT} **The [Operating System](#page-4-4) shall only allow processes to**

*Rationale:* A process with full access to the Platform could cause significant damage.

The [Operating System](#page-4-4) shall ensure that either a process does not access operating system functionality via a system call at all, or the system call has to

This requirement was visible before 18-10 Specification Release as

The following tables reference the requirements specified in [\[5\]](#page-14-8) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

— AUTOSAR CONFIDENTIAL —

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

software platform for high performance computing

development of safety related

development of reliable systems

software platform to support the development of highly available

*Dependencies:* – *Use Case:* –

–

**access required functionality.** d

c*[\(RS\\_Main\\_00010,](#page-10-4) [RS\\_Main\\_00514\)](#page-13-18)*

<span id="page-10-2"></span>**5 Requirements Tracing**

<span id="page-10-1"></span>**4.3 Non-Functional Requirements**

<span id="page-10-3"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a

platforms

systems

systems

<span id="page-10-4"></span>**[RS\_Main\_00010]** AUTOSAR shall support the

<span id="page-10-5"></span>**[RS\_Main\_00011]** AUTOSAR shall support the

<span id="page-10-6"></span>**[RS\_Main\_00012]** AUTOSAR shall provide a

*Type:* draft

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00410,](#page-12-14) [RS\\_Main\\_00150,](#page-11-10) [RS\\_Main\\_00503\)](#page-13-19)*

be authorized.

[RS\_SEC\_05009].

*Supporting Material:*

*Description:*

*Supporting Material:*

11 of 15

[\[RS\\_OSI\\_00105\]](#page-7-2) [\[RS\\_OSI\\_00206\]](#page-9-1)

[\[RS\\_OSI\\_00100\]](#page-5-3) [\[RS\\_OSI\\_00104\]](#page-6-1)

[\[RS\\_OSI\\_00201\]](#page-7-0) [\[RS\\_OSI\\_00202\]](#page-8-0) [\[RS\\_OSI\\_00203\]](#page-8-2) [\[RS\\_OSI\\_00206\]](#page-9-1)

[\[RS\\_OSI\\_00100\]](#page-5-3) [\[RS\\_OSI\\_00201\]](#page-7-0) [\[RS\\_OSI\\_00202\]](#page-8-0) [\[RS\\_OSI\\_00207\]](#page-9-0)

[\[RS\\_OSI\\_00104\]](#page-6-1) [\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_00203\]](#page-8-2)

[\[RS\\_OSI\\_00104\]](#page-6-1)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_00204\]](#page-8-1)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

<span id="page-11-0"></span>**[RS\_Main\_00026]** AUTOSAR shall support high

<span id="page-11-1"></span>**[RS\_Main\_00030]** AUTOSAR shall support

<span id="page-11-12"></span>**[RS\_Main\_00049]** AUTOSAR shall provide an

<span id="page-11-9"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an

<span id="page-11-11"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a

executed SW

control flows

Applications

<span id="page-11-2"></span>**[RS\_Main\_00080]** AUTOSAR shall provide means

foundation

<span id="page-11-3"></span>**[RS\_Main\_00140]** AUTOSAR shall provide network

<span id="page-11-10"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-11-5"></span>**[RS\_Main\_00161]** AUTOSAR shall provide a

<span id="page-11-4"></span>**[RS\_Main\_00160]** AUTOSAR shall provide means

<span id="page-11-14"></span>**[RS\_Main\_00170]** AUTOSAR shall provide secure

services

<span id="page-11-8"></span>**[RS\_Main\_00230]** AUTOSAR shall support network

<span id="page-11-6"></span>**[RS\_Main\_00180]** AUTOSAR shall provide

<span id="page-11-7"></span>**[RS\_Main\_00190]** AUTOSAR shall support

12 of 15

entire system

<span id="page-11-13"></span>**[RS\_Main\_00106]** AUTOSAR shall provide the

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

topologies including gateways

— AUTOSAR CONFIDENTIAL —

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_00207\]](#page-9-0)

[\[RS\\_OSI\\_00100\]](#page-5-3)

[\[RS\\_OSI\\_NA\]](#page-3-6)

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

[\[RS\\_OSI\\_00102\]](#page-6-2)

<span id="page-12-0"></span>**[RS\_Main\_00250]** AUTOSAR methodology shall

<span id="page-12-2"></span>**[RS\_Main\_00261]** AUTOSAR shall provide means for calibration

new releases

<span id="page-12-1"></span>**[RS\_Main\_00260]** AUTOSAR shall provide

<span id="page-12-3"></span>**[RS\_Main\_00270]** AUTOSAR shall provide

<span id="page-12-4"></span>**[RS\_Main\_00280]** AUTOSAR shall support

<span id="page-12-5"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data

groups

groups

<span id="page-12-8"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats

analysis

<span id="page-12-10"></span>**[RS\_Main\_00360]** AUTOSAR shall support variant management

optimization

<span id="page-12-12"></span>**[RS\_Main\_00420]** AUTOSAR shall use established

<span id="page-12-11"></span>**[RS\_Main\_00440]** AUTOSAR shall standardize

13 of 15

<span id="page-12-14"></span>**[RS\_Main\_00410]** AUTOSAR shall provide

<span id="page-12-9"></span>**[RS\_Main\_00350]** AUTOSAR specifications shall

<span id="page-12-13"></span>**[RS\_Main\_00340]** AUTOSAR shall support the

design methods

<span id="page-12-7"></span>**[RS\_Main\_00310]** AUTOSAR shall support

<span id="page-12-6"></span>**[RS\_Main\_00301]** AUTOSAR shall specify profiles

provide a predefinition of typical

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

be analyzable and support according methods to

safety related properties

specifications for routines commonly used by Application Software to support sharing and

software standards and

consolidate de-facto standards for basic software functionality

access to non-volatile memory

— AUTOSAR CONFIDENTIAL —

standardized automotive communication protocols

[\[RS\\_OSI\\_00104\]](#page-6-1) [\[RS\\_OSI\\_00105\]](#page-7-2)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_00103\]](#page-6-0)

[\[RS\\_OSI\\_00208\]](#page-10-0)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

[\[RS\\_OSI\\_00201\]](#page-7-0) [\[RS\\_OSI\\_00202\]](#page-8-0) [\[RS\\_OSI\\_00203\]](#page-8-2) [\[RS\\_OSI\\_00204\]](#page-8-1)

[\[RS\\_OSI\\_00207\]](#page-9-0)

<span id="page-13-0"></span>**[RS\_Main\_00445]** AUTOSAR shall standardize

<span id="page-13-17"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize

and SW

<span id="page-13-1"></span>**[RS\_Main\_00480]** AUTOSAR shall support the test

<span id="page-13-2"></span>**[RS\_Main\_00490]** AUTOSAR processes shall be

<span id="page-13-3"></span>**[RS\_Main\_00491]** AUTOSAR shall provide means for logging

<span id="page-13-4"></span>**[RS\_Main\_00500]** AUTOSAR shall provide naming conventions

<span id="page-13-19"></span>**[RS\_Main\_00503]** AUTOSAR shall support change

description

virtualization

<span id="page-13-7"></span>**[RS\_Main\_00510]** AUTOSAR shall support secure

<span id="page-13-5"></span>**[RS\_Main\_00501]** AUTOSAR shall support

<span id="page-13-6"></span>**[RS\_Main\_00507]** AUTOSAR shall reflect the

<span id="page-13-8"></span>**[RS\_Main\_00511]** AUTOSAR shall support

<span id="page-13-16"></span>**[RS\_Main\_00513]** AUTOSAR shall support

<span id="page-13-18"></span>**[RS\_Main\_00514]** AUTOSAR shall support the

<span id="page-13-9"></span>**[RS\_Main\_00650]** AUTOSAR shall support up -

software

<span id="page-13-10"></span>**[RS\_Main\_01001]** AUTOSAR shall support intra

<span id="page-13-11"></span>**[RS\_Main\_01002]** AUTOSAR shall support

<span id="page-13-12"></span>**[RS\_Main\_01003]** AUTOSAR shall support

<span id="page-13-13"></span>**[RS\_Main\_01004]** AUTOSAR shall support

<span id="page-13-14"></span>**[RS\_Main\_01005]** AUTOSAR shall establish

14 of 15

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

dynamically

communication

<span id="page-13-15"></span>**[RS\_Main\_01007]** AUTOSAR communication shall

communication paths

assure quality of service on

— AUTOSAR CONFIDENTIAL —

access to crypto-specific HW

methods to organize mode management on Application, ECU and System level

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

[\[RS\\_OSI\\_NA\]](#page-3-6)

<span id="page-14-2"></span>**[RS\_Main\_01008]** AUTOSAR shall provide secure

entities

<span id="page-14-4"></span>**[RS\_Main\_01026]** AUTOSAR shall support tracing

onboard

AUTOSAR\_TPS\_StandardizationTemplate

(POSIX(R)) Base Specifications, Issue 7

<http://pubs.opengroup.org/onlinepubs/9699919799/>

<span id="page-14-3"></span>**[RS\_Main\_01025]** AUTOSAR shall support

<span id="page-14-0"></span>**6 References**

<span id="page-14-5"></span>[2] Glossary

15 of 15

<span id="page-14-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-14-8"></span>[5] Main Requirements

AUTOSAR\_RS\_Main

communication with off-board

debugging of software on the

and profiling on the target and

<span id="page-14-6"></span>[3] IEEE Standard for Information Technology- Standardized Application Environment

<span id="page-14-7"></span>[4] Standard for Information Technology–Portable Operating System Interface

— AUTOSAR CONFIDENTIAL —

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

Profile (AEP)-POSIX Realtime and Embedded Application Support <https://standards.ieee.org/findstds/standard/1003.13-2003.html>

target and onboard