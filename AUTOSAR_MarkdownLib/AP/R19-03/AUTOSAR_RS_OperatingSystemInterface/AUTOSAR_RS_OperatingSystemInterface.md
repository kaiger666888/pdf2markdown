**Document Title** Requirements on Operating

**Document Change History**

• Added: use case for [\[RS\\_OSI\\_00201\]](#page-7-0) and [\[RS\\_OSI\\_00202\]](#page-7-1)

RS\_OSI\_00105

[\[RS\\_OSI\\_00208\]](#page-9-1).

• Initial release

— AUTOSAR CONFIDENTIAL —

• Removed: RS\_OSI\_00102 and

• Added: [\[RS\\_OSI\\_00207\]](#page-9-0),

• Removed: RS\_OSI\_00101,

• Added: [\[RS\\_OSI\\_00103\]](#page-6-0).

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

RS\_OSI\_00200 and RS\_OSI\_00205.

• Minor changes, document clean up

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 718

**Document Status** Final

**Part of Standard Release** 19-03

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

1 of 15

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

[3 Acronyms and Abbreviations](#page-3-2) 4

[4 Requirements Specification](#page-4-1) 5

[5 Requirements Tracing](#page-10-0) 11

[6 References](#page-14-0) 15

— AUTOSAR CONFIDENTIAL —

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

[5.1 Not Applicable Requirements](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . 14

[4.1 Functional Overview](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [4.2 Functional Requirements](#page-4-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [4.2.1 Assumption of Use](#page-4-4) . . . . . . . . . . . . . . . . . . . . . . . . 5 [4.2.2 General Requirements](#page-5-0) . . . . . . . . . . . . . . . . . . . . . 6 [4.2.3 Operating System Requirements](#page-7-2) . . . . . . . . . . . . . . . . 8

[3.1 Constraints and Assumptions](#page-3-3) . . . . . . . . . . . . . . . . . . . . . . . 4 [3.1.1 Limitations](#page-3-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 [3.1.2 Applicability to Car Domains](#page-4-0) . . . . . . . . . . . . . . . . . . 5

**Table of Contents**

3 of 15

<span id="page-3-0"></span>**1 Scope of This Document**

<span id="page-3-1"></span>**2 Conventions to be Used**

<span id="page-3-2"></span>**3 Acronyms and Abbreviations**

<span id="page-3-8"></span><span id="page-3-5"></span>AUTOSAR Adaptive Platform see [\[2\]](#page-14-2) AUTOSAR Glossary Adaptive Platform Foundation see [\[2\]](#page-14-2) AUTOSAR Glossary Adaptive Application see [\[2\]](#page-14-2) AUTOSAR Glossary

<span id="page-3-12"></span>Application see [\[2\]](#page-14-2) AUTOSAR Glossary

<span id="page-3-10"></span><span id="page-3-9"></span><span id="page-3-7"></span>Machine see [\[2\]](#page-14-2) AUTOSAR Glossary Process see [\[2\]](#page-14-2) AUTOSAR Glossary Functional Cluster see [\[2\]](#page-14-2) AUTOSAR Glossary

<span id="page-3-3"></span>**3.1 Constraints and Assumptions**

ment specification will evolve future releases.

<span id="page-3-4"></span>**3.1.1 Limitations**

sidered in this release:

4 of 15

**Abbreviation / Acronym: Description:**

[Platform](#page-3-5).

Traceability.

for Traceability.

This document specifies the requirements of [AUTOSAR Adaptive Platform](#page-3-5) on the [Operating System](#page-3-6) that is part of the Foundation in the [AUTOSAR Adaptive](#page-3-5)

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-14-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-14-1), chapter Support

<span id="page-3-11"></span>Operating System Interface A [Functional Cluster](#page-3-7) within the [Adaptive Platform](#page-3-8)

<span id="page-3-14"></span><span id="page-3-13"></span>Execution Management A [Functional Cluster](#page-3-7) within the [Adaptive Platform](#page-3-8)

<span id="page-3-6"></span>Operating System Software responsible for managing [Processes](#page-3-9) on a [Machine](#page-3-10)

This chapter lists known limitations of [Operating System Interface](#page-3-11) in terms of unimplemented requirements. The intent is to provide an indication how the require-

The following requirements are described within this document but not otherwise con-

— AUTOSAR CONFIDENTIAL —

and for providing an interface to hardware resources.

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

[Foundation](#page-3-8).

[Foundation](#page-3-8).

The functionality described above is subject to modification and will be considered for

The [Operating System](#page-3-6) is responsible for run-time resource management (including time) for all [Applications](#page-3-12) on and within the [AUTOSAR Adaptive Platform](#page-3-5). This includes not only the [Adaptive Applications](#page-3-13) that run on top of ARA provided by [AUTOSAR Adaptive Platform](#page-3-5), but also the [Functional Clusters](#page-3-7) that constitute the platform, which are also implemented as [Applications](#page-3-12). The OS functions in cooperation with [Execution Management](#page-3-14) which is responsible for platform initial-

Note that this [Operating System Interface](#page-3-11) (OSI) requirement specification contains two different categories. The first category contains the requirements that are directly needed by the [Adaptive Applications](#page-3-13). The other category contains the ones that are needed by the [AUTOSAR Adaptive Platform](#page-3-5) to realize implementation of [Functional Clusters](#page-3-7), especially the required mechanisms are difficult or inefficient to be implemented by other software entity than the OS. The most notable such [Functional Cluster](#page-3-7) requiring the various OS mechanisms is [Execution](#page-3-14)

This chapter describes all requirements driving the work to define the [Operating](#page-3-6)

This section describes execution environment of the [AUTOSAR Adaptive Platform](#page-3-5) that is directly or indirectly used to run the [Applications](#page-3-12). This execution environment is not requirements to the [AUTOSAR Adaptive Platform](#page-3-5) in the strict sense,

— AUTOSAR CONFIDENTIAL —

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

• [\[RS\\_OSI\\_00204\]](#page-8-0)

• [\[RS\\_OSI\\_00208\]](#page-9-1)

inclusion in a future release of this document.

<span id="page-4-1"></span>**4 Requirements Specification**

ization and the start-up / shut-down of [Applications](#page-3-12).

<span id="page-4-0"></span>**3.1.2 Applicability to Car Domains**

No restrictions to applicability.

<span id="page-4-2"></span>**4.1 Functional Overview**

<span id="page-4-3"></span>**4.2 Functional Requirements**

[Management](#page-3-14).

5 of 15

[Systems](#page-3-6) functionality.

<span id="page-4-4"></span>**4.2.1 Assumption of Use**

but rather assumptions on properties of [Application](#page-3-12) running on the [AUTOSAR](#page-3-5) [Adaptive Platform](#page-3-5). These assumptions are used to motivate the further requirements, and provide hints for [Application](#page-3-12) developers to check if their use cases are covered in this specification document and which specific requirements are derived

The [Operating System](#page-3-6) section defines requirements on the [Operating System](#page-3-6)

This section describes APIs that should be exposed to processes on the [AUTOSAR](#page-3-5) [Adaptive Platform](#page-3-5) that closely relates to the [Operating System](#page-3-6) functionality. Some libraries in the system may be considered by a Developer to be part of the [Operating System](#page-3-6) without strictly-speaking belonging to it, for example the C++ runtime libraries. For the purpose of this section, the [Operating System](#page-3-6) kernel and

**[RS\_OSI\_00100] The Operating System Interface provided to processes shall**

*Description:* The foundation of the [Operating System](#page-3-6) provided to the process shall be

The defined functionality of the POSIX profile PSE51 defined by IEEE1003.13 [\[3\]](#page-14-3) is provided by various off-the-shelf operating systems. The PSE51 profile is intended for embedded systems, with a single multi-threaded process, no file system, no user and group support and only selected options from more general IEEE1003.1 [\[4\]](#page-14-4), which is the well-known POSIX standard. PSE51 offers functions for basic synchronized I/O, high-resolution timer, signals, semaphores, shared memory and threads. As the envisioned [Application](#page-3-12) software components will not require to fork new processes themselves, and only need limited direct access to files, the PSE51 profile is thought to be

POSIX-compliant as defined by PSE51.

IEEE1003.13 [\[3\]](#page-14-3) and IEEE1003.1 [\[4\]](#page-14-4)

<span id="page-5-2"></span>c*[\(RS\\_Main\\_00002,](#page-10-1) [RS\\_Main\\_00050,](#page-10-2) [RS\\_Main\\_00150,](#page-11-0) [RS\\_Main\\_00420\)](#page-12-0)*

**[RS\_OSI\_00102] The Operating System Interface shall support time-triggered ex-**

— AUTOSAR CONFIDENTIAL —

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

that processes can consider fulfilled in order to achieve their function.

from those use cases.

<span id="page-5-0"></span>**4.2.2 General Requirements**

<span id="page-5-1"></span>its libraries are considered to be a single entity.

sufficient.

*Use Case:* Application portability.

**provide a PSE51-compliant API.** d

*Type:* draft

*Rationale:*

*Supporting Material:*

**ecution.** d

6 of 15

*Dependencies:* –

*Description:* The [Operating System](#page-3-6) shall facilitate time-triggered periodic execution.

<span id="page-6-0"></span>**[RS\_OSI\_00103] The Operating System Interface shall support C++.** d

*Description:* The [Operating System](#page-3-6) interface shall support C++11.

C++ program.

–

**process-external stimuli from devices.** d

–

from devices.

application-external stimuli.

c*[\(RS\\_Main\\_00050,](#page-10-2) [RS\\_Main\\_00060,](#page-10-3) [RS\\_Main\\_00460\)](#page-12-2)*

need to contain at least external timers, but are not limited to.

<span id="page-6-2"></span>**[RS\_OSI\_00104] The Operating System Interface shall support the reaction on**

*Description:* The [Operating System](#page-3-6) shall enable processes to react on external stimuli

<span id="page-6-1"></span>**[RS\_OSI\_00105] The Operating System Interface shall support the start of [Exe-](#page-3-14)**

— AUTOSAR CONFIDENTIAL —

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

[Application](#page-3-12) will react on reception of functional data, signals and timers from the platform. Certain computations shall be executed in reaction on these

Algorithms in processes can be time-triggered. The OS needs to provide mechanisms to allow the time-triggered execution of applications. The triggers

Processes are written in C++ and interfaces are expected to conform to C++11. Note that the POSIX API consists of C functions which can be invoked from a

*Type:* draft

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00340\)](#page-12-1)*

*Type:* draft

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00513\)](#page-13-1)*

*Type:* draft

*Dependencies:* – *Use Case:* –

**[cution Management](#page-3-14).** d

–

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

7 of 15

*Description:* The [Operating System](#page-3-6) shall provide means to start the [Execution](#page-3-14) [Management](#page-3-14) functional cluster as first process.

*Rationale:* [Execution Management](#page-3-14) is responsible for startup and shutdown of all processes of the [AUTOSAR Adaptive Platform](#page-3-5).

<span id="page-7-0"></span>**[RS\_OSI\_00201] The Operating System shall provide mechanisms for system**

*Description:* The [Operating System](#page-3-6) shall provide mechanisms to configure memory budgeting for each process or for groups of processes.

budgeting for each process or for groups of process.

c*[\(RS\\_Main\\_00002,](#page-10-1) [RS\\_Main\\_00010,](#page-10-5) [RS\\_Main\\_00011,](#page-10-6) [RS\\_Main\\_00012,](#page-10-7)*

**[RS\_OSI\_00202] The Operating System shall provide mechanisms for CPU time**

*Description:* The [Operating System](#page-3-6) shall provide mechanisms to configure resource

allocated for each process or for groups of processes.

5

— AUTOSAR CONFIDENTIAL —

budgeting in terms of CPU time for each process or group of processes.

In order to ensure schedulability in the context of a multi-process system, the system integrator/architect may require a set of tools to configure CPU time

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

*Use Case:* security - protection against DoS attacks - resource starvation types.

In order to ensure resource availability in the context of a multi-process system, the system integrator/architect may require a set of tools to configure memory

*Type:* draft

*Dependencies:* – *Use Case:* –

**memory budgeting.** d

*Type:* draft

*Dependencies:* –

*Rationale:*

*Supporting Material:*

**budgeting.** d

*Rationale:*

8 of 15

*Type:* draft

*Dependencies:* –

–

c*[\(RS\\_Main\\_00049,](#page-10-4) [RS\\_Main\\_00460\)](#page-12-2)*

–

<span id="page-7-1"></span>*[RS\\_Main\\_00106,](#page-11-1) [RS\\_Main\\_00150,](#page-11-0) [RS\\_Main\\_00514\)](#page-13-2)*

<span id="page-7-2"></span>**4.2.3 Operating System Requirements**

*Supporting Material:*

4

c*[\(RS\\_Main\\_00002,](#page-10-1) [RS\\_Main\\_00010,](#page-10-5) [RS\\_Main\\_00011,](#page-10-6) [RS\\_Main\\_00012,](#page-10-7)*

**[RS\_OSI\_00203] The Operating System should provide mechanisms for binding**

*Description:* The [Operating System](#page-3-6) should provide mechanisms for binding individual processes or groups of processes to CPU cores.

c*[\(RS\\_Main\\_00002,](#page-10-1) [RS\\_Main\\_00010,](#page-10-5) [RS\\_Main\\_00011,](#page-10-6) [RS\\_Main\\_00012,](#page-10-7)*

**[RS\_OSI\_00204] The Operating System shall support authorized operating sys-**

mechanisms to achieve secure data access and data exchange.

<span id="page-8-2"></span>**[RS\_OSI\_00206] The Operating System shall provide multi-process support for**

— AUTOSAR CONFIDENTIAL —

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

The [Operating System](#page-3-6) consists of a collection of hardware and software objects, e.g. pipes, files. Safety or/and Security related requirements may be imposed to grant special access rights and permissions in order to avoid unauthorized access to communication channels or to ensure exclusive access

**tem object access for the software entities which are allowed to do so.** d

*Description:* The [Operating System](#page-3-6) shall provide access rights and permissions

to the process-specific data stored persistently.

In order to ensure correct task schedulability, the system integrator may require a set of tools to configure the CPU affinity of processes. In a multi-core system, it may be relevant to ensure some process can only run on some CPU cores, to allow other less- or differently-restricted processes to concurrently progress.

*Use Case:* security - protection against DoS attacks - resource starvation types.

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

9 of 15

–

–

**processes to CPU cores.** d

*Type:* draft

*Dependencies:* – *Use Case:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

–

**isolation of applications.** d

<span id="page-8-1"></span>*[RS\\_Main\\_00106,](#page-11-1) [RS\\_Main\\_00150,](#page-11-0) [RS\\_Main\\_00514\)](#page-13-2)*

<span id="page-8-0"></span>*[RS\\_Main\\_00050,](#page-10-2) [RS\\_Main\\_00106,](#page-11-1) [RS\\_Main\\_00514\)](#page-13-2)*

c*[\(RS\\_Main\\_00010,](#page-10-5) [RS\\_Main\\_00170,](#page-11-2) [RS\\_Main\\_00514\)](#page-13-2)*

*Description:* The [Operating System](#page-3-6) shall provide mechanisms to let multiple processes

<span id="page-9-0"></span>**[RS\_OSI\_00207] The [Operating System](#page-3-6) shall provide the capability to share**

another process without explicit data sharing.

c*[\(RS\\_Main\\_00200,](#page-11-3) [RS\\_Main\\_00410,](#page-12-3) [RS\\_Main\\_00150,](#page-11-0) [RS\\_Main\\_00503\)](#page-12-4)*

<span id="page-9-1"></span>**[RS\_OSI\_00208] The [Operating System](#page-3-6) shall only allow processes to access**

*Rationale:* A process with full access to the Platform could cause significant damage.

5

— AUTOSAR CONFIDENTIAL —

Each process may have a different robustness, safety and security level. As a consequence, an incorrect memory access from one process execution shall not result in a corruption of memory in another process, unless the data area is explicitly shared. In addition, a process may not access or read data from

The [Operating System](#page-3-6) shall provide mechanisms to run the same code and

To allow more efficient memory usage both in runtime memory and non-volatile storage, as well as making platform updates faster, applications may be linked against shared code and data objects. Using shared objects is not intended however to be mandatory for use by the [AUTOSAR Adaptive Platform](#page-3-5), as

The [Operating System](#page-3-6) shall ensure that either a process does not access operating system functionality via a system call at all, or the system call has to

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

associated data copy in multiple processes by using a shared object mechanism, where data is either read-only or a process-private copy.

security, safety or other constraints may require not to use this feature.

run isolated from each other.

c*[\(RS\\_Main\\_00010,](#page-10-5) [RS\\_Main\\_00049,](#page-10-4) [RS\\_Main\\_00106\)](#page-11-1)*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

**required functionality.** d

*Type:* draft

*Dependencies:* – *Use Case:* –

–

**code and data in an implicit manner.** d

–

be authorized.

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

10 of 15

[\[RS\\_OSI\\_00100\]](#page-5-1) [\[RS\\_OSI\\_00201\]](#page-7-0) [\[RS\\_OSI\\_00202\]](#page-7-1) [\[RS\\_OSI\\_00203\]](#page-8-1)

[\[RS\\_OSI\\_00201\]](#page-7-0) [\[RS\\_OSI\\_00202\]](#page-7-1) [\[RS\\_OSI\\_00203\]](#page-8-1) [\[RS\\_OSI\\_00204\]](#page-8-0) [\[RS\\_OSI\\_00206\]](#page-8-2) [\[RS\\_OSI\\_00208\]](#page-9-1)

[\[RS\\_OSI\\_00201\]](#page-7-0) [\[RS\\_OSI\\_00202\]](#page-7-1)

[\[RS\\_OSI\\_00201\]](#page-7-0) [\[RS\\_OSI\\_00202\]](#page-7-1)

[\[RS\\_OSI\\_00105\]](#page-6-1) [\[RS\\_OSI\\_00206\]](#page-8-2)

[\[RS\\_OSI\\_00100\]](#page-5-1) [\[RS\\_OSI\\_00104\]](#page-6-2)

[\[RS\\_OSI\\_00203\]](#page-8-1)

[\[RS\\_OSI\\_00203\]](#page-8-1)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_00203\]](#page-8-1)

[\[RS\\_OSI\\_00104\]](#page-6-2)

[\[RS\\_OSI\\_NA\]](#page-13-3)

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

4

The following tables reference the requirements specified in [\[5\]](#page-14-5) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

software platform for high performance computing

development of safety related

development of reliable systems

software platform to support the development of highly available

speed and high bandwidth communication between

development processes for safety related systems

Execution Management for running multiple applications

Execution Framework towards applications to implement concurrent application internal

standardized software interface for communication between

to describe a component model

— AUTOSAR CONFIDENTIAL —

for Application Software

[RS\_SEC\_05009].

c*[\(RS\\_Main\\_00010,](#page-10-5) [RS\\_Main\\_00514\)](#page-13-2)*

<span id="page-10-0"></span>**5 Requirements Tracing**

<span id="page-10-1"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a

platforms

systems

systems

executed SW

control flows

Applications

<span id="page-10-10"></span>**[RS\_Main\_00080]** AUTOSAR shall provide means

<span id="page-10-8"></span>**[RS\_Main\_00026]** AUTOSAR shall support high

<span id="page-10-9"></span>**[RS\_Main\_00030]** AUTOSAR shall support

<span id="page-10-4"></span>**[RS\_Main\_00049]** AUTOSAR shall provide an

<span id="page-10-2"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an

<span id="page-10-3"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a

11 of 15

<span id="page-10-5"></span>**[RS\_Main\_00010]** AUTOSAR shall support the

<span id="page-10-6"></span>**[RS\_Main\_00011]** AUTOSAR shall support the

<span id="page-10-7"></span>**[RS\_Main\_00012]** AUTOSAR shall provide a

This requirement was visible before 18-10 Specification Release as

*Supporting Material:*

[\[RS\\_OSI\\_00201\]](#page-7-0) [\[RS\\_OSI\\_00202\]](#page-7-1) [\[RS\\_OSI\\_00203\]](#page-8-1) [\[RS\\_OSI\\_00206\]](#page-8-2)

[\[RS\\_OSI\\_00100\]](#page-5-1) [\[RS\\_OSI\\_00201\]](#page-7-0) [\[RS\\_OSI\\_00202\]](#page-7-1) [\[RS\\_OSI\\_00207\]](#page-9-0)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_00204\]](#page-8-0)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_00207\]](#page-9-0)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

**Requirement Description Satisfied by**

with new SWCs without recompiling the platform

independent communication mechanisms for applications

deployment and reallocation of AUTOSAR Application Software

to describe interfaces of the

access to ECU data and

mechanisms to protect

development process

allow resource efficient implementations

roles and activities

services purposes

diagnostics means during runtime, for production and

mitigation strategies towards

exchange formats to support work-share in large inter and intra company development

— AUTOSAR CONFIDENTIAL —

standardized automotive communication protocols

unified way to describe software systems deployed to Adaptive and / or Classic platforms

intellectual property in a shared

standardized interoperability with non-AUTOSAR software

topologies including gateways

provide a predefinition of typical

possibility to extend the software

<span id="page-11-1"></span>**[RS\_Main\_00106]** AUTOSAR shall provide the

foundation

<span id="page-11-4"></span>**[RS\_Main\_00140]** AUTOSAR shall provide network

<span id="page-11-0"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-11-6"></span>**[RS\_Main\_00161]** AUTOSAR shall provide a

<span id="page-11-5"></span>**[RS\_Main\_00160]** AUTOSAR shall provide means

<span id="page-11-2"></span>**[RS\_Main\_00170]** AUTOSAR shall provide secure

services

<span id="page-11-7"></span>**[RS\_Main\_00180]** AUTOSAR shall provide

<span id="page-11-8"></span>**[RS\_Main\_00190]** AUTOSAR shall support

<span id="page-11-3"></span>**[RS\_Main\_00200]** AUTOSAR specifications shall

<span id="page-11-9"></span>**[RS\_Main\_00230]** AUTOSAR shall support network

<span id="page-11-10"></span>**[RS\_Main\_00250]** AUTOSAR methodology shall

<span id="page-11-12"></span>**[RS\_Main\_00261]** AUTOSAR shall provide means for calibration

new releases

<span id="page-11-11"></span>**[RS\_Main\_00260]** AUTOSAR shall provide

<span id="page-11-13"></span>**[RS\_Main\_00270]** AUTOSAR shall provide

<span id="page-11-14"></span>**[RS\_Main\_00280]** AUTOSAR shall support

<span id="page-11-15"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data

groups

12 of 15

entire system

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_00207\]](#page-9-0)

[\[RS\\_OSI\\_00100\]](#page-5-1)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_00207\]](#page-9-0)

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

[\[RS\\_OSI\\_00104\]](#page-6-2) [\[RS\\_OSI\\_00105\]](#page-6-1)

[\[RS\\_OSI\\_00102\]](#page-5-2)

**Requirement Description Satisfied by**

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

<span id="page-12-5"></span>**[RS\_Main\_00301]** AUTOSAR shall specify profiles

groups

<span id="page-12-7"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats

analysis

<span id="page-12-9"></span>**[RS\_Main\_00360]** AUTOSAR shall support variant management

optimization

<span id="page-12-0"></span>**[RS\_Main\_00420]** AUTOSAR shall use established

<span id="page-12-10"></span>**[RS\_Main\_00440]** AUTOSAR shall standardize

<span id="page-12-11"></span>**[RS\_Main\_00445]** AUTOSAR shall standardize

<span id="page-12-2"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize

and SW

<span id="page-12-12"></span>**[RS\_Main\_00480]** AUTOSAR shall support the test

<span id="page-12-13"></span>**[RS\_Main\_00490]** AUTOSAR processes shall be

<span id="page-12-14"></span>**[RS\_Main\_00491]** AUTOSAR shall provide means for logging

<span id="page-12-15"></span>**[RS\_Main\_00500]** AUTOSAR shall provide naming conventions

<span id="page-12-4"></span>**[RS\_Main\_00503]** AUTOSAR shall support change

<span id="page-12-16"></span>**[RS\_Main\_00501]** AUTOSAR shall support

13 of 15

of implementations

compliant to ISO26262

redundancy concepts

of communication and

application software at runtime.

— AUTOSAR CONFIDENTIAL —

<span id="page-12-3"></span>**[RS\_Main\_00410]** AUTOSAR shall provide

<span id="page-12-8"></span>**[RS\_Main\_00350]** AUTOSAR specifications shall

<span id="page-12-1"></span>**[RS\_Main\_00340]** AUTOSAR shall support the

design methods

<span id="page-12-6"></span>**[RS\_Main\_00310]** AUTOSAR shall support

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_00103\]](#page-6-0)

[\[RS\\_OSI\\_00208\]](#page-9-1)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

[\[RS\\_OSI\\_NA\]](#page-13-3)

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

[\[RS\\_OSI\\_00201\]](#page-7-0) [\[RS\\_OSI\\_00202\]](#page-7-1) [\[RS\\_OSI\\_00203\]](#page-8-1) [\[RS\\_OSI\\_00204\]](#page-8-0)

**Requirement Description Satisfied by**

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

target and onboard

<span id="page-13-13"></span>**[RS\_Main\_01007]** AUTOSAR communication shall

<span id="page-13-14"></span>**[RS\_Main\_01008]** AUTOSAR shall provide secure

entities

<span id="page-13-16"></span>**[RS\_Main\_01026]** AUTOSAR shall support tracing

onboard

<span id="page-13-0"></span>**5.1 Not Applicable Requirements**

14 of 15

<span id="page-13-15"></span>**[RS\_Main\_01025]** AUTOSAR shall support

communication paths

assure quality of service on

communication with off-board

debugging of software on the

and profiling on the target and

<span id="page-13-3"></span>**[RS\_OSI\_NA]** d These requirements are not applicable as they are not within the scope of this release. c*[\(RS\\_Main\\_00026,](#page-10-8) [RS\\_Main\\_00030,](#page-10-9) [RS\\_Main\\_00080,](#page-10-10) [RS\\_Main\\_00140,](#page-11-4) [RS\\_Main\\_00160,](#page-11-5) [RS\\_Main\\_00161,](#page-11-6) [RS\\_Main\\_00180,](#page-11-7) [RS\\_Main\\_00190,](#page-11-8) [RS\\_Main\\_00230,](#page-11-9) [RS\\_Main\\_00250,](#page-11-10) [RS\\_Main\\_00260,](#page-11-11) [RS\\_Main\\_00261,](#page-11-12) [RS\\_Main\\_00270,](#page-11-13) [RS\\_Main\\_00280,](#page-11-14) [RS\\_Main\\_00300,](#page-11-15)*

— AUTOSAR CONFIDENTIAL —

stages of a software system development in a formal model

<span id="page-13-4"></span>**[RS\_Main\_00507]** AUTOSAR shall reflect the

<span id="page-13-6"></span>**[RS\_Main\_00511]** AUTOSAR shall support

<span id="page-13-1"></span>**[RS\_Main\_00513]** AUTOSAR shall support

<span id="page-13-2"></span>**[RS\_Main\_00514]** AUTOSAR shall support the

<span id="page-13-7"></span>**[RS\_Main\_00650]** AUTOSAR shall support up -

software

<span id="page-13-8"></span>**[RS\_Main\_01001]** AUTOSAR shall support intra

<span id="page-13-9"></span>**[RS\_Main\_01002]** AUTOSAR shall support

<span id="page-13-10"></span>**[RS\_Main\_01003]** AUTOSAR shall support

<span id="page-13-11"></span>**[RS\_Main\_01004]** AUTOSAR shall support

<span id="page-13-12"></span>**[RS\_Main\_01005]** AUTOSAR shall establish

description

virtualization

<span id="page-13-5"></span>**[RS\_Main\_00510]** AUTOSAR shall support secure

*[RS\\_Main\\_00301,](#page-12-5) [RS\\_Main\\_00310,](#page-12-6) [RS\\_Main\\_00320,](#page-12-7) [RS\\_Main\\_00350,](#page-12-8) [RS\\_Main\\_00360,](#page-12-9) [RS\\_Main\\_00440,](#page-12-10) [RS\\_Main\\_00445,](#page-12-11) [RS\\_Main\\_00480,](#page-12-12) [RS\\_Main\\_00490,](#page-12-13) [RS\\_Main\\_00491,](#page-12-14) [RS\\_Main\\_00500,](#page-12-15) [RS\\_Main\\_00501,](#page-12-16) [RS\\_Main\\_00507,](#page-13-4) [RS\\_Main\\_00510,](#page-13-5) [RS\\_Main\\_00511,](#page-13-6) [RS\\_Main\\_00650,](#page-13-7) [RS\\_Main\\_01001,](#page-13-8) [RS\\_Main\\_01002,](#page-13-9) [RS\\_Main\\_01003,](#page-13-10) [RS\\_Main\\_01004,](#page-13-11) [RS\\_Main\\_01005,](#page-13-12) [RS\\_Main\\_01007,](#page-13-13) [RS\\_Main\\_01008,](#page-13-14) [RS\\_Main\\_01025,](#page-13-15)*

<span id="page-14-3"></span>[3] IEEE Standard for Information Technology- Standardized Application Environment

<span id="page-14-4"></span>[4] Standard for Information Technology–Portable Operating System Interface

— AUTOSAR CONFIDENTIAL —

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

Profile (AEP)-POSIX Realtime and Embedded Application Support <https://standards.ieee.org/findstds/standard/1003.13-2003.html>

*[RS\\_Main\\_01026\)](#page-13-16)*

<span id="page-14-2"></span>[2] Glossary

15 of 15

<span id="page-14-0"></span>**6 References**

<span id="page-14-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-14-5"></span>[5] Main Requirements

AUTOSAR\_RS\_Main

AUTOSAR\_TPS\_StandardizationTemplate

(POSIX(R)) Base Specifications, Issue 7

<http://pubs.opengroup.org/onlinepubs/9699919799/>