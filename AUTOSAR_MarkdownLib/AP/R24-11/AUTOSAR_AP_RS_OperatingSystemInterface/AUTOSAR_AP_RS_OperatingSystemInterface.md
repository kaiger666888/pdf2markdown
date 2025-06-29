• Minor changes, document clean up

[\[RS\\_OSI\\_00202\]](#page-10-1), [\[RS\\_OSI\\_00203\]](#page-11-0), [\[RS\\_OSI\\_00206\]](#page-12-0) to point to appropriate

[\[RS\\_OSI\\_00211\]](#page-14-1) about tracing support.

• Changed [\[RS\\_OSI\\_00103\]](#page-8-0) to point to

• Uptrace to AUTOSAR\_FO\_RS\_Safety

• Moved time-triggered execution to AU-TOSAR\_AP\_RS\_ExecutionManagement

• Changed Document Status from Final to

• Clarified Execution Management

• Updated document structure

• Changed [\[RS\\_OSI\\_00201\]](#page-10-0),

AUTOSAR\_FO\_RS\_Safety

• Added [\[RS\\_OSI\\_00210\]](#page-14-0),

[\[RS\\_Main\\_00060\]](#page-15-0)

document

description

published

5

1 of 22 Document ID 718: AUTOSAR\_AP\_RS\_OperatingSystemInterface

• Added [\[RS\\_OSI\\_00209\]](#page-13-0)

requirements.

**Document Title** Requirements on Operating

**Document Change History**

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

**Document Identification No** 718

System Interface

• Added: use case for [\[RS\\_OSI\\_00201\]](#page-10-0)

RS\_OSI\_00200 and RS\_OSI\_00205.

• Minor changes, document clean up

• Removed: RS\_OSI\_00102 and

and [\[RS\\_OSI\\_00202\]](#page-10-1)

• Added: [\[RS\\_OSI\\_00207\]](#page-12-1),

• Removed: RS\_OSI\_00101,

• Added: [\[RS\\_OSI\\_00103\]](#page-8-0).

RS\_OSI\_00105

[\[RS\\_OSI\\_00208\]](#page-13-1).

• Initial release

4

2 of 22 Document ID 718: AUTOSAR\_AP\_RS\_OperatingSystemInterface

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

3 of 22 Document ID 718: AUTOSAR\_AP\_RS\_OperatingSystemInterface

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 Conventions to be used](#page-5-0) 6

[3 Acronyms and abbreviations](#page-6-0) 7

[4 Requirements Specification](#page-7-0) 8

[5 Requirements Tracing](#page-15-1) 16

[6 References](#page-17-0) 18

[A Change history of AUTOSAR traceable items](#page-18-0) 19

[lease R24-11](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [A.1.1 Added Requirements in R24-11](#page-18-2) . . . . . . . . . . . . . . . . . 19 [A.1.2 Changed Requirements in R24-11](#page-18-3) . . . . . . . . . . . . . . . . 19 [A.1.3 Deleted Requirements in R24-11](#page-19-0) . . . . . . . . . . . . . . . . . 20

[lease R23-11](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [A.2.1 Added Requirements in R23-11](#page-19-2) . . . . . . . . . . . . . . . . . 20 [A.2.2 Changed Requirements in R23-11](#page-19-3) . . . . . . . . . . . . . . . . 20 [A.2.3 Deleted Requirements in R23-11](#page-19-4) . . . . . . . . . . . . . . . . . 20

[lease R22-11](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [A.3.1 Added Advisories in R22-11](#page-20-1) . . . . . . . . . . . . . . . . . . . 21 [A.3.2 Changed Advisories in R22-11](#page-20-2) . . . . . . . . . . . . . . . . . . 21 [A.3.3 Deleted Advisories in R22-11](#page-20-3) . . . . . . . . . . . . . . . . . . . 21 [A.3.4 Added Constraints in R22-11](#page-20-4) . . . . . . . . . . . . . . . . . . . 21 [A.3.5 Changed Constraints in R22-11](#page-20-5) . . . . . . . . . . . . . . . . . 21 [A.3.6 Deleted Constraints in R22-11](#page-20-6) . . . . . . . . . . . . . . . . . . 21 [A.3.7 Added Requirements in R22-11](#page-20-7) . . . . . . . . . . . . . . . . . 21 [A.3.8 Changed Requirements in R22-11](#page-21-0) . . . . . . . . . . . . . . . . 22 [A.3.9 Deleted Requirements in R22-11](#page-21-1) . . . . . . . . . . . . . . . . . 22

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-18-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-19-1)

[A.3 Traceable item history of this document according to AUTOSAR Re-](#page-20-0)

4 of 22 Document ID 718: AUTOSAR\_AP\_RS\_OperatingSystemInterface

[5.1 Not applicable requirements](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . 17

[4.1 Functional Overview](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Functional Requirements](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2.1 Assumption of Use](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2.2 General Requirements](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.3 Operating System Requirements](#page-10-2) . . . . . . . . . . . . . . . . . 11 [4.3 Non-Functional Requirements](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . 15

[2.1 Document Conventions](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Requirements Guidelines](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2.1 Requirements status](#page-5-3) . . . . . . . . . . . . . . . . . . . . . . . . 6

**Contents**

This document specifies the requirements of [AUTOSAR Adaptive Platform](#page-6-1) on the [Operating System](#page-6-2) that is part of the Foundation in the [AUTOSAR Adaptive](#page-6-1)

5 of 22 Document ID 718: AUTOSAR\_AP\_RS\_OperatingSystemInterface

<span id="page-4-0"></span>**1 Scope of Document**

[Platform](#page-6-1).

<span id="page-5-0"></span>**2 Conventions to be used**

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The following requirements are described within this document but not otherwise con-

The functionality described above is subject to modification and will be considered for

6 of 22 Document ID 718: AUTOSAR\_AP\_RS\_OperatingSystemInterface

<span id="page-5-1"></span>**2.1 Document Conventions**

<span id="page-5-2"></span>**2.2 Requirements Guidelines**

inclusion in a future release of this document.

<span id="page-5-3"></span>**2.2.1 Requirements status**

sidered in this release:

• [\[RS\\_OSI\\_00204\]](#page-11-1)

• [\[RS\\_OSI\\_00208\]](#page-13-1)

• [\[RS\\_OSI\\_00209\]](#page-13-0)

([\[1\]](#page-17-1)).

Traceability ([\[1\]](#page-17-1)).

<span id="page-6-0"></span>**3 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

document mentioned in the table below.

**Abbreviation / Acronym: Description:**

<span id="page-6-10"></span><span id="page-6-6"></span><span id="page-6-5"></span><span id="page-6-1"></span>Adaptive Application see [\[3\]](#page-17-3) AUTOSAR Glossary ARTI see [\[3\]](#page-17-3) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[3\]](#page-17-3) AUTOSAR Glossary Functional Cluster see [\[3\]](#page-17-3) AUTOSAR Glossary Machine see [\[3\]](#page-17-3) AUTOSAR Glossary Process see [\[3\]](#page-17-3) AUTOSAR Glossary

<span id="page-6-7"></span>Execution Management see [\[2\]](#page-17-2) Requirements on Execution Management

The glossary below includes acronyms and abbreviations relevant to this Document.

<span id="page-6-8"></span><span id="page-6-2"></span>Operating System Software responsible for managing [Processes](#page-6-3) on a [Machine](#page-6-4) and for providing an interface to hardware resources. Operating System Interface (OSI) The [Functional Cluster](#page-6-5) within the [AUTOSAR Adaptive Platform](#page-6-1) which

**Table 3.1: Technical Terms**

The following technical terms used in this document are defined in the corresponding

<span id="page-6-9"></span><span id="page-6-4"></span><span id="page-6-3"></span>Task In case of POSIX a Task is called thread or pthread. see [\[3\]](#page-17-3) AUTOSAR Glossary **Table 3.2: Reference to Technical Terms**

7 of 22 Document ID 718: AUTOSAR\_AP\_RS\_OperatingSystemInterface

specifies the [Operating System](#page-6-2) interface used by [Adaptive](#page-6-6) [Applications](#page-6-6) and by the [AUTOSAR Adaptive Platform](#page-6-1) itself.

<span id="page-7-0"></span>**4 Requirements Specification**

[tem](#page-6-2) mechanisms is [Execution Management](#page-6-7).

requirements are derived from those use cases.

<span id="page-7-2"></span>**4.2 Functional Requirements**

<span id="page-7-3"></span>**4.2.1 Assumption of Use**

for the [AUTOSAR Adaptive Platform](#page-6-1).

<span id="page-7-1"></span>**4.1 Functional Overview**

This chapter describes all requirements for the selection of the [Operating System](#page-6-2)

The [Operating System](#page-6-2) is responsible for run-time resource management (including time) for all applications on and within the [AUTOSAR Adaptive Platform](#page-6-1). This includes not only the [Adaptive Applications](#page-6-6) that run on top of ARA provided by [AUTOSAR Adaptive Platform](#page-6-1), but also the [Functional Clusters](#page-6-5) that constitute the platform, which are also implemented as applications. The [Operating Sys](#page-6-2)[tem](#page-6-2) functions in cooperation with [Execution Management](#page-6-7) which is responsible for

Note that this [Operating System Interface](#page-6-8) requirement specification contains two different categories. The first category contains the requirements that are directly needed by the [Adaptive Applications](#page-6-6). The other category contains the ones that are needed by the [AUTOSAR Adaptive Platform](#page-6-1) to realize implementation of [Functional Clusters](#page-6-5), especially the required mechanisms are difficult or inefficient to be implemented by other software entity than the [Operating System](#page-6-2). The most notable such [Functional Cluster](#page-6-5) requiring the various [Operating Sys-](#page-6-2)

This section describes execution environment of the [AUTOSAR Adaptive Platform](#page-6-1) that is directly or indirectly used to run the [Adaptive Applications](#page-6-6). This execution environment is not requirements to the [AUTOSAR Adaptive Platform](#page-6-1) in the strict sense, but rather assumptions on properties of [Adaptive Application](#page-6-6) running on the [AUTOSAR Adaptive Platform](#page-6-1). These assumptions are used to motivate the further requirements, and provide hints for [Adaptive Application](#page-6-6) developers to check if their use cases are covered in this specification document and which specific

The [Operating System](#page-6-2) section defines requirements on the [Operating System](#page-6-2)

8 of 22 Document ID 718: AUTOSAR\_AP\_RS\_OperatingSystemInterface

that [Processes](#page-6-3) can consider fulfilled in order to achieve their function.

platform initialization and the start-up / shut-down of applications.

This section describes APIs that should be exposed to [Processes](#page-6-3) on the [AUTOSAR](#page-6-1) [Adaptive Platform](#page-6-1) that closely relates to the [Operating System](#page-6-2) functionality. Some libraries in the system may be considered by a Developer to be part of the [Operating System](#page-6-2) without strictly-speaking belonging to it, for example the C++ runtime libraries. For the purpose of this section, the [Operating System](#page-6-2) kernel and

*Upstream requirements:* [RS\\_Main\\_00002,](#page-15-2) [RS\\_Main\\_00050,](#page-15-3) [RS\\_Main\\_00150,](#page-15-4) [RS\\_Main\\_00420](#page-15-5)

[Application](#page-6-6) [Processes](#page-6-3) shall be POSIX-compliant as defined by PSE51.

The defined functionality of the POSIX profile PSE51 defined by IEEE1003.13 [\[4\]](#page-17-4) is provided by various off-the-shelf [Operating Systems](#page-6-2). The PSE51 profile is intended for embedded systems, with a single multi-threaded

[Process](#page-6-3), no file system, no user and group support and only selected options from more general IEEE1003.1 [\[5\]](#page-17-5), which is the well-known POSIX standard. PSE51 offers functions for basic synchronized I/O, high-resolution timer, signals, semaphores, shared memory and threads. As the envisioned [Adaptive Application](#page-6-6) software components will not require to fork new [Processes](#page-6-3) themselves, and only need limited direct access to files. Hence for [Adaptive Applications](#page-6-6) the PSE51 profile is thought to be sufficient.

[Processes](#page-6-3) are written in C++ and interfaces are expected to conform to C++11. Note that the POSIX API consists of C functions which can be invoked

9 of 22 Document ID 718: AUTOSAR\_AP\_RS\_OperatingSystemInterface

*Description:* The foundation of the [Operating System](#page-6-2) provided to [Adaptive](#page-6-6)

IEEE1003.13 [\[4\]](#page-17-4) and IEEE1003.1 [\[5\]](#page-17-5)

<span id="page-8-0"></span>**[RS\_OSI\_00103] The Operating System Interface shall support C++.**

*Description:* The [Operating System](#page-6-2) interface shall support C++11.

from a C++ program.

<span id="page-8-1"></span>**4.2.2 General Requirements**

d

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

c

d

c

*Dependencies:* –

*Use Case:* Application portability.

*Upstream requirements:* [RS\\_Main\\_00060](#page-15-0)

–

its libraries are considered to be a single entity.

<span id="page-8-2"></span>**[RS\_OSI\_00100] POSIX PSE51 Compliance**

<span id="page-9-1"></span>**[RS\_OSI\_00104] The Operating System Interface shall support the reaction on**

*Description:* The [Operating System](#page-6-2) shall enable [Processes](#page-6-3) to react on external stimuli

<span id="page-9-0"></span>**[RS\_OSI\_00105] The Operating System Interface shall support the start of Exe-**

*Description:* The [Operating System](#page-6-2) shall provide means to start the [Execution](#page-6-7) [Management](#page-6-7) [Functional Cluster](#page-6-5) as first [Process](#page-6-3).

*Rationale:* [Execution Management](#page-6-7) is responsible for startup and shutdown of all [Processes](#page-6-3) of the [AUTOSAR Adaptive Platform](#page-6-1).

10 of 22 Document ID 718: AUTOSAR\_AP\_RS\_OperatingSystemInterface

[Adaptive Application](#page-6-6) will react on reception of functional data, signals and timers from the platform. Certain computations shall be executed in

*Upstream requirements:* [RS\\_Main\\_00050,](#page-15-3) [RS\\_Main\\_00060,](#page-15-0) [RS\\_Main\\_00460](#page-15-6)

reaction on these application-external stimuli.

**Process-external stimuli from devices.**

–

–

from devices.

*Upstream requirements:* [RS\\_Main\\_00049,](#page-15-7) [RS\\_Main\\_00460](#page-15-6)

d

c

d

c

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

**cution Management.**

*Dependencies:* – *Use Case:* –

*Supporting Material:*

<span id="page-10-2"></span>**4.2.3 Operating System Requirements**

**memory budgeting.**

d

c

d

c

*Rationale:*

*Supporting Material:*

**budgeting.**

*Rationale:*

*Supporting Material:*

*Dependencies:* –

–

*Dependencies:* –

–

<span id="page-10-0"></span>**[RS\_OSI\_00201] The Operating System shall provide mechanisms for system**

*Upstream requirements:* [RS\\_Main\\_00002,](#page-15-2) [RS\\_Main\\_00010,](#page-15-8) [RS\\_Main\\_00011,](#page-15-9) [RS\\_Main\\_00012,](#page-15-10)

*Description:* The [Operating System](#page-6-2) shall provide mechanisms to configure memory budgeting for each [Process](#page-6-3) or for groups of [Processes](#page-6-3).

*Use Case:* security - protection against DoS attacks - resource starvation types.

[RS\\_Main\\_00106,](#page-15-11) [RS\\_Main\\_00150,](#page-15-4) [RS\\_Main\\_00514,](#page-15-12) [RS\\_SAF\\_10008](#page-16-1)

[RS\\_Main\\_00106,](#page-15-11) [RS\\_Main\\_00150,](#page-15-4) [RS\\_Main\\_00514,](#page-15-12) [RS\\_SAF\\_10008](#page-16-1)

budgeting in terms of CPU time for each [Process](#page-6-3) or group of [Processes](#page-6-3).

In order to ensure schedulability in the context of a multi-[Process](#page-6-3) system, the system integrator/architect may require a set of tools to configure CPU time

In order to ensure resource availability in the context of a multi-[Process](#page-6-3) system, the system integrator/architect may require a set of tools to configure

memory budgeting for each [Process](#page-6-3) or for groups of [Processes](#page-6-3).

<span id="page-10-1"></span>**[RS\_OSI\_00202] The Operating System shall provide mechanisms for CPU time**

*Upstream requirements:* [RS\\_Main\\_00002,](#page-15-2) [RS\\_Main\\_00010,](#page-15-8) [RS\\_Main\\_00011,](#page-15-9) [RS\\_Main\\_00012,](#page-15-10)

*Description:* The [Operating System](#page-6-2) shall provide mechanisms to configure resource

allocated for each [Process](#page-6-3) or for groups of [Processes](#page-6-3).

11 of 22 Document ID 718: AUTOSAR\_AP\_RS\_OperatingSystemInterface

*Use Case:* security - protection against DoS attacks - resource starvation types.

<span id="page-11-0"></span>**[RS\_OSI\_00203] The Operating System should provide mechanisms for binding**

*Upstream requirements:* [RS\\_Main\\_00002,](#page-15-2) [RS\\_Main\\_00010,](#page-15-8) [RS\\_Main\\_00011,](#page-15-9) [RS\\_Main\\_00012,](#page-15-10)

*Description:* The [Operating System](#page-6-2) should provide mechanisms for binding individual [Process](#page-6-3) or groups of [Processes](#page-6-3) to CPU cores.

<span id="page-11-1"></span>**[RS\_OSI\_00204] The Operating System shall support authorized operating sys-**

mechanisms to achieve secure data access and data exchange.

12 of 22 Document ID 718: AUTOSAR\_AP\_RS\_OperatingSystemInterface

The [Operating System](#page-6-2) consists of a collection of hardware and software objects, e.g. pipes, files. Safety or/and Security related requirements may be imposed to grant special access rights and permissions in order to avoid unauthorized access to communication channels or to ensure exclusive access

**tem object access for the software entities which are allowed to do so.**

*Description:* The [Operating System](#page-6-2) shall provide access rights and permissions

to the [Process](#page-6-3)-specific data stored persistently.

*Upstream requirements:* [RS\\_Main\\_00010,](#page-15-8) [RS\\_Main\\_00170,](#page-15-13) [RS\\_Main\\_00514](#page-15-12)

concurrently progress.

[RS\\_Main\\_00050,](#page-15-3) [RS\\_Main\\_00106,](#page-15-11) [RS\\_Main\\_00514,](#page-15-12) [RS\\_SAF\\_10008](#page-16-1)

In order to ensure correct [Task](#page-6-9) schedulability, the system integrator may require a set of tools to configure the CPU affinity of [Processes](#page-6-3). In a

multi-core system, it may be relevant to ensure some [Processes](#page-6-3) can only run on some CPU cores, to allow other less- or differently-restricted [Processes](#page-6-3) to

**Processes to CPU cores.**

d

c

d

c

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

–

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

–

*Status:* DRAFT

<span id="page-12-0"></span>**[RS\_OSI\_00206] The Operating System shall provide multi-Process support for**

*Upstream requirements:* [RS\\_Main\\_00010,](#page-15-8) [RS\\_Main\\_00049,](#page-15-7) [RS\\_Main\\_00106,](#page-15-11) [RS\\_SAF\\_10008,](#page-16-1)

<span id="page-12-1"></span>**[RS\_OSI\_00207] The Operating System shall provide the capability to share code**

Each [Process](#page-6-3) may have a different robustness, safety and security level. As a consequence, an incorrect memory access from one [Process](#page-6-3) execution shall not result in a corruption of memory in another [Process](#page-6-3), unless the data area is explicitly shared. In addition, a [Process](#page-6-3) may not access or read data from

The [Operating System](#page-6-2) shall provide mechanisms to run the same code and

To allow more efficient memory usage both in runtime memory and non-volatile storage, as well as making platform updates faster, applications may be linked against shared code and data objects. Using shared objects is not intended however to be mandatory for use by the [AUTOSAR Adaptive Platform](#page-6-1), as

associated data copy in multiple [Processes](#page-6-3) by using a shared object mechanism, where data is either read-only or a [Process](#page-6-3)-private copy.

security, safety or other constraints may require not to use this feature.

13 of 22 Document ID 718: AUTOSAR\_AP\_RS\_OperatingSystemInterface

*Description:* The [Operating System](#page-6-2) shall provide mechanisms to let multiple [Processes](#page-6-3) run isolated from each other.

another [Process](#page-6-3) without explicit data sharing.

*Upstream requirements:* [RS\\_Main\\_00410,](#page-15-14) [RS\\_Main\\_00150,](#page-15-4) [RS\\_Main\\_00503](#page-15-15)

[RS\\_SAF\\_10037](#page-16-2)

**isolation of applications.**

d

c

d

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

–

**and data in an implicit manner.**

–

<span id="page-13-1"></span>**[RS\_OSI\_00208] The Operating System shall allow Processes to access only**

*Rationale:* A [Process](#page-6-3) with full access to the Platform could cause significant damage.

This requirement was visible before 18-10 Specification Release as

<span id="page-13-0"></span>**[RS\_OSI\_00209] The Operating System shall support error handling including**

*Description:* The [Operating System](#page-6-2) shall support error handling including unrecoverable

situation hence The [Operating System](#page-6-2) shall halt startup.

14 of 22 Document ID 718: AUTOSAR\_AP\_RS\_OperatingSystemInterface

This requirement was visible before 18-10 Specification Release as

The [Operating System](#page-6-2) may face conditions where has no mechanism to recover the system. These situations are typically expected to result from a misconfigured system and therefore a suitable response might be to halt startup so that the misconfiguration can be resolved outside of the [Operating](#page-6-2)

The [Operating System](#page-6-2) can not start [Execution Management](#page-6-7) and hence the platform as a whole cannot be started - it is not possible to recover from this

The [Operating System](#page-6-2) shall ensure that either a [Process](#page-6-3) does not access [Operating System](#page-6-2) functionality via a system call at all, or the system call

**required functionality.**

d

c

d

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

*Description:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

**unrecoverable errors.**

*Status:* DRAFT

errors.

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00010,](#page-15-8) [RS\\_Main\\_00514](#page-15-12)

has to be authorized.

RS\_SEC\_05009.

*Upstream requirements:* [RS\\_Main\\_00010,](#page-15-8) [RS\\_Main\\_00514](#page-15-12)

[System](#page-6-2) context.

RS\_SEC\_05009.

<span id="page-14-0"></span>**[RS\_OSI\_00210] The Operating System shall provide a mechanism to observe**

*Description:* The [Operating System](#page-6-2) shall provide a mechanism to observe scheduling of

*Use Case:* In order to support [Operating System](#page-6-2) awareness of tracing solutions, they

<span id="page-14-1"></span>**[RS\_OSI\_00211] The Operating System shall provide a mechanism to export low-**

15 of 22 Document ID 718: AUTOSAR\_AP\_RS\_OperatingSystemInterface

*Description:* The [Operating System](#page-6-2) shall provide a mechanism to export low-level scheduling and trace information to applications.

*Use Case:* Provide additional [Operating System](#page-6-2) information in ara::log.

It is mandatory to detect shortage in CPU resources and identify causing [Tasks](#page-6-9) and [Processes](#page-6-3). For this the CPU load has to be observable. To identify tasks and [Processes](#page-6-3) that influences this CPU load the start, stop and switching of [Tasks](#page-6-9) and [Processes](#page-6-3) shall be observable, typically through

require an interface to receive this information from the [Operating System](#page-6-2) .

Similar to observing the scheduling of CPU time and its exporting through hooks, the same type of information can be provided to ara::log, if exported by

CPU time to [Tasks](#page-6-9), [Processes](#page-6-3), etc.

additional [ARTI](#page-6-10)- hooks.

**level scheduling and trace information to applications.**

the [Operating System](#page-6-2) .

<span id="page-14-2"></span>**4.3 Non-Functional Requirements**

**scheduling of CPU time to Task, Process**

*Upstream requirements:* [RS\\_Main\\_01026](#page-15-16)

*Upstream requirements:* [RS\\_Main\\_01026](#page-15-16)

d

c

d

c

*Rationale:*

No content.

*Dependencies:* –

*Rationale:*

*Dependencies:* –

[\[RS\\_OSI\\_00100\]](#page-8-2) [\[RS\\_OSI\\_00201\]](#page-10-0) [\[RS\\_OSI\\_00202\]](#page-10-1)

[\[RS\\_OSI\\_00204\]](#page-11-1) [\[RS\\_OSI\\_00206\]](#page-12-0) [\[RS\\_OSI\\_00208\]](#page-13-1)

[\[RS\\_OSI\\_00100\]](#page-8-2) [\[RS\\_OSI\\_00104\]](#page-9-1) [\[RS\\_OSI\\_00203\]](#page-11-0)

[\[RS\\_OSI\\_00201\]](#page-10-0) [\[RS\\_OSI\\_00202\]](#page-10-1) [\[RS\\_OSI\\_00203\]](#page-11-0)

[\[RS\\_OSI\\_00100\]](#page-8-2) [\[RS\\_OSI\\_00201\]](#page-10-0) [\[RS\\_OSI\\_00202\]](#page-10-1)

[\[RS\\_OSI\\_00204\]](#page-11-1) [\[RS\\_OSI\\_00208\]](#page-13-1) [\[RS\\_OSI\\_00209\]](#page-13-0)

[\[RS\\_OSI\\_00203\]](#page-11-0)

[\[RS\\_OSI\\_00209\]](#page-13-0)

[\[RS\\_OSI\\_00206\]](#page-12-0)

[\[RS\\_OSI\\_00207\]](#page-12-1)

[\[RS\\_OSI\\_00204\]](#page-11-1)

[\[RS\\_OSI\\_00207\]](#page-12-1)

[\[RS\\_OSI\\_00100\]](#page-8-2)

[\[RS\\_OSI\\_00207\]](#page-12-1)

[\[RS\\_OSI\\_00104\]](#page-9-1) [\[RS\\_OSI\\_00105\]](#page-9-0)

[\[RS\\_OSI\\_00210\]](#page-14-0) [\[RS\\_OSI\\_00211\]](#page-14-1)

[\[RS\\_OSI\\_00105\]](#page-9-0) [\[RS\\_OSI\\_00206\]](#page-12-0)

[\[RS\\_OSI\\_00103\]](#page-8-0) [\[RS\\_OSI\\_00104\]](#page-9-1)

The following table references the features specified in [\[6\]](#page-17-6) and links to the fulfillments of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document. Likewise, an entry of [\[RS\\_OSI\\_NA\]](#page-16-3) indicates that the source requirement has been evaluated as "not

<span id="page-15-8"></span>**[RS\_Main\_00010]** Safety Mechanisms [\[RS\\_OSI\\_00201\]](#page-10-0) [\[RS\\_OSI\\_00202\]](#page-10-1) [\[RS\\_OSI\\_00203\]](#page-11-0)

<span id="page-15-10"></span><span id="page-15-9"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_OSI\\_00201\]](#page-10-0) [\[RS\\_OSI\\_00202\]](#page-10-1) [\[RS\\_OSI\\_00203\]](#page-11-0) **[RS\_Main\_00012]** Highly Available Systems Support [\[RS\\_OSI\\_00201\]](#page-10-0) [\[RS\\_OSI\\_00202\]](#page-10-1) [\[RS\\_OSI\\_00203\]](#page-11-0)

<span id="page-15-1"></span>**5 Requirements Tracing**

applicable" to the [Operating System Interface](#page-6-8).

<span id="page-15-2"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a software

<span id="page-15-7"></span>**[RS\_Main\_00049]** AUTOSAR shall provide an Execution

<span id="page-15-3"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an Execution

<span id="page-15-0"></span>**[RS\_Main\_00060]** Standardized Application

<span id="page-15-11"></span>**[RS\_Main\_00106]** AUTOSAR shall provide the

<span id="page-15-4"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-15-13"></span>**[RS\_Main\_00170]** AUTOSAR shall provide secure

<span id="page-15-5"></span>**[RS\_Main\_00420]** AUTOSAR shall use established

functionality

<span id="page-15-6"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods

<span id="page-15-15"></span>**[RS\_Main\_00503]** AUTOSAR shall support change of

<span id="page-15-16"></span>**[RS\_Main\_01026]** AUTOSAR shall support tracing and

<span id="page-15-14"></span>**[RS\_Main\_00410]** AUTOSAR shall provide

applications

internal control flows

platform foundation

Communication Interface

**Requirement Description Satisfied by**

platform for high performance computing platforms

Management for running multiple

Framework towards applications to implement concurrent application

possibility to extend the software with new SWCs without recompiling the

deployment and reallocation of AUTOSAR Application Software

access to ECU data and services

specifications for routines commonly used by Application Software to support sharing and optimization

software standards and consolidate de-facto standards for basic software

to organize mode management on Application, ECU and System level

communication and application

profiling on the target and onboard

<span id="page-15-12"></span>**[RS\_Main\_00514]** System Security Support [\[RS\\_OSI\\_00201\]](#page-10-0) [\[RS\\_OSI\\_00202\]](#page-10-1) [\[RS\\_OSI\\_00203\]](#page-11-0)

5

16 of 22 Document ID 718: AUTOSAR\_AP\_RS\_OperatingSystemInterface

software at runtime.

[\[RS\\_OSI\\_00201\]](#page-10-0) [\[RS\\_OSI\\_00202\]](#page-10-1) [\[RS\\_OSI\\_00203\]](#page-11-0)

[\[RS\\_OSI\\_00206\]](#page-12-0)

[\[RS\\_OSI\\_00206\]](#page-12-0)

RS\_Main\_00190, RS\_Main\_00230, RS\_Main\_00250, RS\_Main\_00260, RS\_Main\_00261, RS\_Main\_00270, RS\_Main\_00280, RS\_Main\_00300, RS\_Main\_00301, RS\_Main\_00310, RS\_Main\_00320, RS\_Main\_00340, RS\_Main\_00350, RS\_Main\_00360, RS\_Main\_00440, RS\_Main\_00445, RS\_Main\_00490, RS\_Main\_00491, RS\_Main\_00500, RS\_Main\_00501, RS\_Main\_00507, RS\_Main\_00510, RS\_Main\_00511, RS\_Main\_00650, RS\_Main\_00653, RS\_Main\_01001, RS\_Main\_01002, RS\_Main\_01003, RS\_Main\_01004, RS\_Main\_01005, RS\_Main\_01007, RS\_Main\_01008,

4

**Table 5.1: Requirements Tracing**

*Upstream requirements:* RS\_Main\_00026, RS\_Main\_00030, RS\_Main\_00080, RS\_Main\_00180,

dThese requirements are not applicable as they are not within the scope of this release

17 of 22 Document ID 718: AUTOSAR\_AP\_RS\_OperatingSystemInterface

**Requirement Description Satisfied by**

to support safe resource management for the AUTOSAR Adaptive Platform functional-clusters, applications and services and AUTOSAR Classic Platform basic software modules and software

to prevent unintended alteration of

RS\_Main\_01025

<span id="page-16-1"></span>**[RS\_SAF\_10008]** AUTOSAR shall provide mechanisms

components.

<span id="page-16-2"></span>**[RS\_SAF\_10037]** AUTOSAR shall provide mechanisms

data.

<span id="page-16-0"></span>**5.1 Not applicable requirements**

*Status:* DRAFT

<span id="page-16-3"></span>**[RS\_OSI\_NA]**

or this document.c

<span id="page-17-0"></span>**6 References**

<span id="page-17-3"></span>[3] Glossary

<span id="page-17-6"></span>[6] Main Requirements

AUTOSAR\_FO\_RS\_Main

<span id="page-17-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-17-4"></span>[4] IEEE Standard for Information Technology- Standardized Application Environment

<span id="page-17-5"></span>[5] Standard for Information Technology–Portable Operating System Interface

18 of 22 Document ID 718: AUTOSAR\_AP\_RS\_OperatingSystemInterface

Profile (AEP)-POSIX Realtime and Embedded Application Support <https://standards.ieee.org/findstds/standard/1003.13-2003.html>

AUTOSAR\_AP\_RS\_ExecutionManagement

(POSIX(R)) Base Specifications, Issue 7

<http://pubs.opengroup.org/onlinepubs/9699919799/>

<span id="page-17-2"></span>[2] Requirements on Execution Management

AUTOSAR\_FO\_TR\_Glossary

<span id="page-18-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

**TOSAR Release R24-11**

<span id="page-18-3"></span>**A.1.2 Changed Requirements in R24-11**

[\[RS\\_OSI\\_00100\]](#page-8-2) POSIX PSE51 Compliance

[\[RS\\_OSI\\_00103\]](#page-8-0) The Operating System Interface shall support C++.

Management.

budgeting.

CPU cores.

applications.

functionality.

errors.

an implicit manner.

CPU time to Task, Process

Process-external stimuli from devices.

[\[RS\\_OSI\\_00202\]](#page-10-1) The Operating System shall provide mechanisms for CPU time budgeting.

5

19 of 22 Document ID 718: AUTOSAR\_AP\_RS\_OperatingSystemInterface

**Number Heading**

[\[RS\\_OSI\\_00104\]](#page-9-1)

[\[RS\\_OSI\\_00105\]](#page-9-0)

[\[RS\\_OSI\\_00201\]](#page-10-0)

[\[RS\\_OSI\\_00203\]](#page-11-0)

[\[RS\\_OSI\\_00204\]](#page-11-1)

[\[RS\\_OSI\\_00206\]](#page-12-0)

[\[RS\\_OSI\\_00207\]](#page-12-1)

[\[RS\\_OSI\\_00208\]](#page-13-1)

[\[RS\\_OSI\\_00209\]](#page-13-0)

[\[RS\\_OSI\\_00210\]](#page-14-0)

<span id="page-18-2"></span>**A.1.1 Added Requirements in R24-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-18-1"></span>**A.1 Traceable item history of this document according to AU-**

The Operating System Interface shall support the reaction on

The Operating System Interface shall support the start of Execution

The Operating System shall provide mechanisms for system memory

The Operating System should provide mechanisms for binding Processes to

The Operating System shall support authorized operating system object

The Operating System shall provide multi-Process support for isolation of

The Operating System shall allow Processes to access only required

The Operating System shall provide the capability to share code and data in

The Operating System shall support error handling including unrecoverable

The Operating System shall provide a mechanism to observe scheduling of

access for the software entities which are allowed to do so.

4

scheduling and trace information to applications. **Table A.1: Changed Requirements in R24-11**

<span id="page-19-1"></span>**A.2 Traceable item history of this document according to AU-**

scheduling and trace information to applications. **Table A.2: Added Requirements in R23-11**

[\[RS\\_OSI\\_00202\]](#page-10-1) The Operating System shall provide mechanisms for CPU time budgeting.

**Table A.3: Changed Requirements in R23-11**

20 of 22 Document ID 718: AUTOSAR\_AP\_RS\_OperatingSystemInterface

of CPU time to tasks, processes.

The Operating System shall provide a mechanism to export low-level

The [Operating System](#page-6-2) shall provide a mechanism to observe scheduling

The [Operating System](#page-6-2) shall provide a mechanism to export low-level

The Operating System shall provide mechanisms for system memory

The Operating System should provide mechanisms for binding processes to

The Operating System shall provide multi-process support for isolation of

**Number Heading**

<span id="page-19-0"></span>**A.1.3 Deleted Requirements in R24-11**

**TOSAR Release R23-11**

<span id="page-19-3"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-19-4"></span>**A.2.3 Deleted Requirements in R23-11**

budgeting.

CPU cores.

applications.

<span id="page-19-2"></span>**A.2.1 Added Requirements in R23-11**

**Number Heading**

**Number Heading**

[\[RS\\_OSI\\_00210\]](#page-14-0)

[\[RS\\_OSI\\_00211\]](#page-14-1)

[\[RS\\_OSI\\_00201\]](#page-10-0)

[\[RS\\_OSI\\_00203\]](#page-11-0)

[\[RS\\_OSI\\_00206\]](#page-12-0)

none

[\[RS\\_OSI\\_00211\]](#page-14-1)

none

<span id="page-20-0"></span>**A.3 Traceable item history of this document according to AU-**

21 of 22 Document ID 718: AUTOSAR\_AP\_RS\_OperatingSystemInterface

**TOSAR Release R22-11**

<span id="page-20-1"></span>**A.3.1 Added Advisories in R22-11**

<span id="page-20-2"></span>**A.3.2 Changed Advisories in R22-11**

<span id="page-20-3"></span>**A.3.3 Deleted Advisories in R22-11**

<span id="page-20-4"></span>**A.3.4 Added Constraints in R22-11**

<span id="page-20-5"></span>**A.3.5 Changed Constraints in R22-11**

<span id="page-20-6"></span>**A.3.6 Deleted Constraints in R22-11**

<span id="page-20-7"></span>**A.3.7 Added Requirements in R22-11**

none

none

none

none

none

none

none

<span id="page-21-0"></span>**A.3.8 Changed Requirements in R22-11**

<span id="page-21-1"></span>**A.3.9 Deleted Requirements in R22-11**

[\[RS\\_OSI\\_00103\]](#page-8-0) The Operating System Interface shall support C++.

process-external stimuli from devices.

The Operating System Interface shall support the reaction on

**Table A.4: Changed Requirements in R22-11**

22 of 22 Document ID 718: AUTOSAR\_AP\_RS\_OperatingSystemInterface

**Number Heading**

[\[RS\\_OSI\\_00104\]](#page-9-1)

[\[RS\\_OSI\\_NA\]](#page-16-3)

none