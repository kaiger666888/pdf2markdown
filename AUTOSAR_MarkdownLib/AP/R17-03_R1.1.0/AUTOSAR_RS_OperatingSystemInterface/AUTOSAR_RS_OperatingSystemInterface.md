**Document Title** Requirements on Operating

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 718

**Document Status** Final

**Part of Standard Release** 17-03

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

[1 Scope of this document](#page-3-0) 4

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Constraints and assumptions](#page-6-0) 7

[4 Functional overview](#page-7-0) 8

[5 Requirements Tracing](#page-8-0) 9

[6 Requirements specification](#page-9-0) 10

[7 References](#page-14-0) 15

— AUTOSAR CONFIDENTIAL —

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

[6.1 Assumption of Use](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [6.2 General Requirements](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [6.3 Operating System Functionality Requirements](#page-11-0) . . . . . . . . . . . . . . 12

[3.1 Limitations](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [3.2 Applicability to car domains](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . 7

[1.1 Document Conventions](#page-4-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Table of Contents**

3 of 15

<span id="page-3-0"></span>**1 Scope of this document**

tem that are contained in the platform.

4 of 15

This document specifies the requirements of Adaptive Platform on the Operating Sys-

— AUTOSAR CONFIDENTIAL —

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

<span id="page-4-0"></span>**1.1 Document Conventions**

([\[1\]](#page-14-1)).

5 of 15

Traceability ([\[1\]](#page-14-1)).

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

included in the [\[2,](#page-14-2) AUTOSAR glossary].

6 of 15

There are no acronyms and abbreviations relevant within this document that are not

— AUTOSAR CONFIDENTIAL —

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

<span id="page-6-0"></span>**3 Constraints and assumptions**

quirement specification will evolve future releases.

inclusion in a future release of this document.

<span id="page-6-2"></span>**3.2 Applicability to car domains**

This chapter lists known limitations of Operating System Interface in terms of unimplemented requirements. The intent is to not only provide an indication how the re-

The following requirements are described within this document but not otherwise con-

The functionality described above is subject to modification and will be considered for

— AUTOSAR CONFIDENTIAL —

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

<span id="page-6-1"></span>**3.1 Limitations**

sidered in this release:

• [\[RS\\_OSI\\_00201\]](#page-11-1)

• [\[RS\\_OSI\\_00202\]](#page-11-2)

• [\[RS\\_OSI\\_00203\]](#page-12-0)

• [\[RS\\_OSI\\_00204\]](#page-12-1)

No restrictions to applicability.

7 of 15

The Operating System is responsible for run-time resource management (including time) for all Applications on and within the Adaptive Platform. This includes not only the Adaptive Applications that run on top of ARA provided by Adaptive Platform, but also the Functional Clusters that constitute the platform, which are also implemented as Applicaitons. The OS functions in cooperation with Execution Management which is responsible for platform initialization and the

Note that this Operating System Interface (OSI) requirement specification contains two different categories. The first category contains the requirements that are directly needed by the Adaptive Applications. The other category contains the ones that are needed by the Adaptive Platform to realize implementation of Functional Clusters, especially the required mechanisms are difficult or inefficient to be implemented by other software entity than the OS. The most notable such Functional

— AUTOSAR CONFIDENTIAL —

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

Cluster requiring the various OS mechanisms is Execution Management.

<span id="page-7-0"></span>**4 Functional overview**

start-up / shut-down of Applications.

8 of 15

The following table references the features specified in [\[3\]](#page-14-3) and links to the fulfillments

**Feature Description Satisfied by**

Management for running multiple applications

towards applications to implement concurrent

interface for communication between Applications

the software with new SWCs without recompiling

high performance computing platforms

<span id="page-8-3"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a software platform for

<span id="page-8-11"></span>**[RS\_Main\_00010]** AUTOSAR shall support the development of safety

<span id="page-8-5"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an Execution Framework

<span id="page-8-1"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized software

<span id="page-8-10"></span>**[RS\_Main\_00106]** AUTOSAR shall provide the possibility to extend

the platform foundation

<span id="page-8-9"></span>**[RS\_Main\_00200]** AUTOSAR specifications shall allow resource efficient implementations

<span id="page-8-6"></span>**[RS\_Main\_00340]** AUTOSAR shall support the observance of timing

<span id="page-8-2"></span>**[RS\_Main\_00400]** AUTOSAR shall provide a layered software

<span id="page-8-7"></span>**[RS\_Main\_00450]** AUTOSAR shall standardize access to general

<span id="page-8-8"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods to organize

mode management on Application, ECU and

— AUTOSAR CONFIDENTIAL —

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

requirements

architecture

purpose I/O

System level

application internal control flows.

related systems.

<span id="page-8-4"></span>**[RS\_Main\_00049]** AUTOSAR shall provide an Execution

<span id="page-8-0"></span>**5 Requirements Tracing**

of these.

9 of 15

AUTOSAR AP Release 17-03

[\[RS\\_OSI\\_00101\]](#page-9-3) [\[RS\\_OSI\\_00200\]](#page-11-3) [\[RS\\_OSI\\_00201\]](#page-11-1) [\[RS\\_OSI\\_00202\]](#page-11-2) [\[RS\\_OSI\\_00203\]](#page-12-0)

[\[RS\\_OSI\\_00204\]](#page-12-1) [\[RS\\_OSI\\_00206\]](#page-13-0)

[\[RS\\_OSI\\_00101\]](#page-9-3) [\[RS\\_OSI\\_00105\]](#page-10-0) [\[RS\\_OSI\\_00206\]](#page-13-0)

[\[RS\\_OSI\\_00101\]](#page-9-3) [\[RS\\_OSI\\_00104\]](#page-10-1) [\[RS\\_OSI\\_00200\]](#page-11-3) [\[RS\\_OSI\\_00203\]](#page-12-0) [\[RS\\_OSI\\_00204\]](#page-12-1) [\[RS\\_OSI\\_00205\]](#page-12-2)

[\[RS\\_OSI\\_00100\]](#page-9-4) [\[RS\\_OSI\\_00104\]](#page-10-1)

[\[RS\\_OSI\\_00201\]](#page-11-1) [\[RS\\_OSI\\_00202\]](#page-11-2) [\[RS\\_OSI\\_00203\]](#page-12-0) [\[RS\\_OSI\\_00206\]](#page-13-0)

[\[RS\\_OSI\\_00200\]](#page-11-3) [\[RS\\_OSI\\_00201\]](#page-11-1) [\[RS\\_OSI\\_00202\]](#page-11-2) [\[RS\\_OSI\\_00203\]](#page-12-0)

[\[RS\\_OSI\\_00102\]](#page-10-2) [\[RS\\_OSI\\_00205\]](#page-12-2)

[\[RS\\_OSI\\_00100\]](#page-9-4)

[\[RS\\_OSI\\_00104\]](#page-10-1)

[\[RS\\_OSI\\_00104\]](#page-10-1) [\[RS\\_OSI\\_00105\]](#page-10-0)

<span id="page-9-0"></span>**6 Requirements specification**

tem's functionality.

<span id="page-9-1"></span>**6.1 Assumption of Use**

ments are derived from those use cases.

<span id="page-9-2"></span>**6.2 General Requirements**

*Type:* draft

*Rationale:*

*Supporting*

10 of 15

*Dependencies:* –

*Type:* draft

<span id="page-9-4"></span>**[RS\_OSI\_00100] Operating System Interface** d

sufficient.

*Material:* IEEE1003.13 [\[4\]](#page-14-4) and IEEE1003.1 [\[5\]](#page-14-5)

<span id="page-9-3"></span>**[RS\_OSI\_00101] Multi-threaded Execution** d

Application.

*Use Case:* Application portability.

c*[\(RS\\_Main\\_00060,](#page-8-1) [RS\\_Main\\_00400\)](#page-8-2)*

This chapter describes all requirements driving the work to define the operating sys-

This section describes application use cases that will run on the AUTOSAR Adaptive Platform. These use cases are not requirements to the AUTOSAR Adaptive Platform in the strict sense, but rather assumptions on properties of Application running on the AUTOSAR Adaptive Platform. These assumptions are used to motivate the further requirements, and provide hints for application developers to check if their use cases are covered in this specification document and which specific require-

The Operating System section defines requirements on the Operating System that

*Description:* The foundation of the Operating System provided to the Application shall be POSIX-compliant as defined by PSE51.

*Description:* The Operating System shall enable execution of multi-threaded

— AUTOSAR CONFIDENTIAL —

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

The defined functionality of the POSIX profile PSE51 defined by IEEE1003.13 [\[4\]](#page-14-4) is provided by various off-the-shelf operating systems. The PSE51 profile is intended for embedded systems, with a single multi-threaded process, no file system, no user and group support and only selected options from more general IEEE1003.1 [\[5\]](#page-14-5), which is the well-know POSIX standard. PSE51 offers

functions for basic synchronized I/O, high-resolution timer, signals, semaphores, shared memory and threads. As the envisioned application software components will not require to fork new processes themselves, and only need limited direct access to files, the PSE51 profile is thought to be

applications can consider fulfilled in order to achieve their function.

Application can be multi-threaded. To maximize usage of high-performance multi-core CPUs and to obtain the application's computation results within the required time bounds, applications will parallelize their computations, and dynamically allocate their computations to multiple cores by using threads.

Application can be time-triggered. The OS needs to provide mechanisms to allow the time-triggered execution of applications. The triggers, need to contain

Application will react on reception of functional data, signals and timers from the platform. Certain computations shall be executed in reaction on these

*Rationale:*

*Supporting*

*Rationale:*

*Supporting*

*Rationale:*

*Supporting*

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00340\)](#page-8-6)*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

11 of 15

c*[\(RS\\_Main\\_00002,](#page-8-3) [RS\\_Main\\_00049,](#page-8-4) [RS\\_Main\\_00050\)](#page-8-5)*

stimuli from devices.

<span id="page-10-0"></span>**[RS\_OSI\_00105] Start of Execution Management** d

application-external stimuli.

*Description:* The Operating System shall facilitate time-triggered Application

<span id="page-10-1"></span>**[RS\_OSI\_00104] Reaction on Application-external Stimuli from devices** d

c*[\(RS\\_Main\\_00050,](#page-8-5) [RS\\_Main\\_00450,](#page-8-7) [RS\\_Main\\_00060,](#page-8-1) [RS\\_Main\\_00460\)](#page-8-8)*

Applications of the Adaptive Platform.

*Description:* The Operating System shall provide means to start the Execution Management functional cluster as first process. *Rationale:* Execution Management is responsible for startup and shutdown of all

— AUTOSAR CONFIDENTIAL —

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

*Description:* The Operating System shall enable Application to react on external

at least external timers, but not limited to.

<span id="page-10-2"></span>**[RS\_OSI\_00102] Time-Triggered Execution** d

execution.

*Supporting*

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

**memory budgeting.** d

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

**time budgeting.** d

*Description:*

12 of 15

*Type:* draft

*Description:*

*Supporting*

*Rationale:*

*Supporting*

c*[\(RS\\_Main\\_00049,](#page-8-4) [RS\\_Main\\_00460\)](#page-8-8)*

<span id="page-11-0"></span>**6.3 Operating System Functionality Requirements**

**time scheduling strategies on thread level within a process.** d

guarantee bounded jitter.

c*[\(RS\\_Main\\_00002,](#page-8-3) [RS\\_Main\\_00050,](#page-8-5) [RS\\_Main\\_00200\)](#page-8-9)*

Applications.

c*[\(RS\\_Main\\_00002,](#page-8-3) [RS\\_Main\\_00106,](#page-8-10) [RS\\_Main\\_00200\)](#page-8-9)*

Applications.

<span id="page-11-3"></span>**[RS\_OSI\_00200] The Operating System shall support common best-effort real-**

jitter on execution dispatch to time critical applications. *Rationale:* Threads within a process shall be schedulable within specific time slice to a

<span id="page-11-1"></span>**[RS\_OSI\_00201] The Operating System shall provide mechanisms for system**

<span id="page-11-2"></span>**[RS\_OSI\_00202] The Operating System shall provide mechanisms for CPU**

— AUTOSAR CONFIDENTIAL —

The Operating System shall provide mechanisms to configure resource

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

budgeting in terms of CPU time for each Application or group of

budgeting for each Application or for groups of Applications.

In order to ensure resource availability in the context of multithreaded application, the system integrator/architect may require a set of tools to configure memory budgeting for each Application or for groups of

*Description:* The Operating System shall provide mechanisms to configure memory

The Operating System shall support common best-effort real-time

scheduling strategies on thread level within a process to guarantee a bounded

In order ensure schedulability in the context of multithreded application, the system integrator/architect may require a set of tools to configure CPU time

allocated for each Application or for groups of Applications

<span id="page-12-0"></span>**[RS\_OSI\_00203] The Operating System should provide mechanisms for bind-**

*Description:* The Operating System should provide mechanisms for binding individual processes or groups of processes to CPU cores.

a set of tools to configure the CPU affinity.

c*[\(RS\\_Main\\_00002,](#page-8-3) [RS\\_Main\\_00050,](#page-8-5) [RS\\_Main\\_00106,](#page-8-10) [RS\\_Main\\_00200\)](#page-8-9)*

*Description:* The Operating System shall provide access rights and permissions

to the application specific data stored persistently.

<span id="page-12-2"></span>**[RS\_OSI\_00205] The Operating System shall provide optimized mechanisms**

*Description:* The Operating System shall provide mechanisms to let Applications do

— AUTOSAR CONFIDENTIAL —

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

time-based recurring processing.

*Rationale:* In order to ensure correct task schedulability, the system integrator may require

<span id="page-12-1"></span>**[RS\_OSI\_00204] The Operating System shall support authorized operating system object access for the software entities which are allowed to do so.** d

mechanisms to achieve secure data access and data exchange.

The Operating System consist of a collection of hardware and software objects, e.g. pipes, files. Safety or/and Security related requirements may be imposed to grant special access rights and permissions in order to avoid unauthorized access to communication channels or to ensure exclusive access

*Rationale:*

*Supporting*

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

c*[\(RS\\_Main\\_00010,](#page-8-11) [RS\\_Main\\_00050\)](#page-8-5)*

**for running periodic, time-based loops.** d

*Supporting*

*Rationale:*

*Supporting*

13 of 15

**ing processes to CPU cores.** d

c*[\(RS\\_Main\\_00002,](#page-8-3) [RS\\_Main\\_00106,](#page-8-10) [RS\\_Main\\_00200\)](#page-8-9)*

Several actions in an embedded device relate to periodic time-based processing. While POSIX includes an API do trigger a timer in a recurring manner, its use relies on signals, and is not optimized for simpler processing loops. OS-specific extensions may further allow this feature to have a lower

impact on the system scheduling than POSIX signals.

<span id="page-13-0"></span>**[RS\_OSI\_00206] The Operating System shall provide multi-process support**

— AUTOSAR CONFIDENTIAL —

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

Each process that participates in an Application may have a different level of robustness, safety and security level. As a consequence, an incorrect memory access from one Application execution shall not result in a corruption of memory in another Application, unless the data area is explicitly shared. In addition, a process may not access or read data from

*Description:* The Operating System shall provide mechanisms to let multiple Applications run isolated from each other.

another process without explicit data sharing.

c*[\(RS\\_Main\\_00010,](#page-8-11) [RS\\_Main\\_00049,](#page-8-4) [RS\\_Main\\_00106\)](#page-8-10)*

*Rationale:*

*Supporting*

*Rationale:*

*Supporting*

14 of 15

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00050,](#page-8-5) [RS\\_Main\\_00340\)](#page-8-6)*

**for isolation of applications.** d

<span id="page-14-0"></span>**7 References**

<span id="page-14-2"></span>[2] Glossary

15 of 15

<span id="page-14-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_Features

<span id="page-14-3"></span>[3] Requirements on AUTOSAR Features

(POSIX(R)) Base Specifications, Issue 7

[6] Requirements on Execution Management AUTOSAR\_RS\_ExecutionManagement

[7] Requirements on Communication Management AUTOSAR\_RS\_CommunicationManagement

<http://pubs.opengroup.org/onlinepubs/9699919799/>

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-14-4"></span>[4] IEEE Standard for Information Technology- Standardized Application Environment

<span id="page-14-5"></span>[5] Standard for Information Technology–Portable Operating System Interface

— AUTOSAR CONFIDENTIAL —

Document ID 718: AUTOSAR\_RS\_OperatingSystemInterface

Profile (AEP)-POSIX Realtime and Embedded Application Support <https://standards.ieee.org/findstds/standard/1003.13-2003.html>