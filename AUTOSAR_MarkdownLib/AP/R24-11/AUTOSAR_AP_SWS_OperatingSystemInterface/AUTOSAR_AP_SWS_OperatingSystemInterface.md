• Extended ARTI tracing interface and

• Minor changes, document clean up

• Clarified Execution Management

• Removed undefined mention of

Unrecoverable State

• Added ARTI tracing interface and related

related Log messages.

Log messages.

• No content changes

• Uptrace update

• Uptrace update

description

5

1 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

<span id="page-0-0"></span>**Document Title** Specification of Operating

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 719

System Interface

**Document Change History**

• Clarified that [Operating System](#page-6-0) must

• Changed Document Status from Final to

• Added description of startup and

allow calling getenv() from C++

• Document template upgrade.

• Clarified that PSE51 following POSIX-1003.1-2003 is the currently-targeted version.

• Added Shared object support

• Add Resource Control

• Minor changes

• Initial release

2 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

• Minor changes in tracing, clean up

• Minor changes, document clean up

shutdown of OSI.

constructors.

published.

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and Functional Overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-6-1) 7

[3 Related Documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-8-0) 9

[5 Dependencies to Functional Clusters](#page-9-0) 10

[6 Requirements Tracability](#page-11-0) 12

[7 Functional specification](#page-13-0) 14

[8 API Specification](#page-24-0) 25

[A Appendix](#page-32-0) 33

[B Change history of AUTOSAR traceable items](#page-33-0) 34

4 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

[A.1 Mentioned Manifest Elements](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . 33 [A.2 Interfaces to other Functional Clusters \(informative\)](#page-32-2) . . . . . . . . . . . . 33

[8.1 C++ language binding Operating System](#page-24-1) . . . . . . . . . . . . . . . . . . 25 [8.1.1 Application Interface C \(POSIX PSE51\)](#page-24-2) . . . . . . . . . . . . . 25 [8.1.2 Application Interface C++11](#page-25-0) . . . . . . . . . . . . . . . . . . . 26 [8.2 API Reference](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3 Log and Trace Messages](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

[3.1 Input Documents & Related Standards and Norms](#page-7-1) . . . . . . . . . . . . 8 [3.2 Further applicable specification](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Known Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 Provided Interfaces](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.2 Required Interfaces](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[6.1 Non-applicable requirements](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . 13

[7.1 Functional Cluster Lifecycle](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.1 Operating System Overview](#page-13-2) . . . . . . . . . . . . . . . . . . . 14 [7.1.2 Process Handling](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.3 Scheduling Policies](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.4 Time Triggered Execution](#page-16-0) . . . . . . . . . . . . . . . . . . . . . 17 [7.1.5 Device Support](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.1.6 Resource control](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2 Startup](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.3 Shutdown](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.4 ARTI Tracing Interface](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.4.1 Task Interface](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.4.2 Process Interface](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . 24

**Contents**

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-33-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-34-1)

[B.3 Traceable item history of this document according to AUTOSAR Re-](#page-35-2)

[B.4 Traceable item history of this document according to AUTOSAR Re-](#page-36-5)

5 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

[lease R24-11](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [B.1.1 Added Specification Items in R24-11](#page-33-2) . . . . . . . . . . . . . . . 34 [B.1.2 Changed Specification Items in R24-11](#page-33-3) . . . . . . . . . . . . . 34 [B.1.3 Deleted Specification Items in R24-11](#page-34-0) . . . . . . . . . . . . . . 35

[lease R23-11](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [B.2.1 Added Specification Items in R23-11](#page-34-2) . . . . . . . . . . . . . . . 35 [B.2.2 Changed Specification Items in R23-11](#page-35-0) . . . . . . . . . . . . . 36 [B.2.3 Deleted Specification Items in R23-11](#page-35-1) . . . . . . . . . . . . . . 36

[lease R22-11](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [B.3.1 Added Advisories in R22-11](#page-35-3) . . . . . . . . . . . . . . . . . . . 36 [B.3.2 Changed Advisories in R22-11](#page-35-4) . . . . . . . . . . . . . . . . . . 36 [B.3.3 Deleted Advisories in R22-11](#page-35-5) . . . . . . . . . . . . . . . . . . . 36 [B.3.4 Added Specification Items in R22-11](#page-35-6) . . . . . . . . . . . . . . . 36 [B.3.5 Changed Specification Items in R22-11](#page-36-0) . . . . . . . . . . . . . 37 [B.3.6 Deleted Specification Items in R22-11](#page-36-1) . . . . . . . . . . . . . . 37 [B.3.7 Added Constraints in R22-11](#page-36-2) . . . . . . . . . . . . . . . . . . . 37 [B.3.8 Changed Constraints in R22-11](#page-36-3) . . . . . . . . . . . . . . . . . 37 [B.3.9 Deleted Constraints in R22-11](#page-36-4) . . . . . . . . . . . . . . . . . . 37

[lease R19-11](#page-36-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [B.4.1 Added Specification Items in R19-11](#page-36-6) . . . . . . . . . . . . . . . 37 [B.4.2 Changed Specification Items in R19-11](#page-36-7) . . . . . . . . . . . . . 37 [B.4.3 Deleted Specification Items in R19-11](#page-36-8) . . . . . . . . . . . . . . 37 [B.4.4 Added Constraints in R19-11](#page-37-0) . . . . . . . . . . . . . . . . . . . 38 [B.4.5 Changed Constraints in R19-11](#page-37-1) . . . . . . . . . . . . . . . . . 38 [B.4.6 Deleted Constraints in R19-11](#page-37-2) . . . . . . . . . . . . . . . . . . 38

<span id="page-5-0"></span>**1 Introduction and Functional Overview**

gramming interface for use by [Adaptive Applications](#page-6-4).

within the [AUTOSAR Adaptive Platform](#page-6-3).

This document is the software specification of the [Operating System Interface](#page-6-2)

[AUTOSAR Adaptive Platform](#page-6-3) does not specify a new [Operating System](#page-6-0) for highly performant microcontrollers. Rather, it defines an execution context and pro-

Note that this [Operating System Interface](#page-6-2) specification contains application interfaces that are part of ARA, the standard application interface of [Adaptive Ap](#page-6-4)[plication](#page-6-4). The OS itself may very well provide other interfaces, such as creating processes, that are required by [Execution Management](#page-6-5) to start an [Adaptive Ap](#page-6-4)[plication](#page-6-4). However, the interfaces providing such functionality, among others, are not available as part of ARA and it is defined to be platform implementation dependent.

The [Operating System Interface](#page-6-2) provides both C and C++ interfaces. In case of a C program, the application's main source code business logic include C function calls defined in the POSIX standard, namely PSE51 defined in IEEE1003.13 [\[1\]](#page-7-3). During compilation, the compiler determines which C library from the platform's [Operating](#page-6-0) [System](#page-6-0) provides these C functions and the application's [Executable](#page-6-6) must be linked against at runtime. In case of a C++ program, application software component's source code includes function calls defined in the C++ Standard and its Standard C++ Library.

6 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

for all processes within the [AUTOSAR Adaptive Platform](#page-6-3).

and for providing an interface to hardware resources.

<span id="page-6-1"></span>**2 Acronyms and Abbreviations**

**Term Description**

document mentioned in the table below.

**Term Description**

<span id="page-6-13"></span><span id="page-6-6"></span><span id="page-6-4"></span><span id="page-6-3"></span>Adaptive Application see [\[4\]](#page-7-6) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[4\]](#page-7-6) AUTOSAR Glossary Executable see [\[4\]](#page-7-6) AUTOSAR Glossary Foundation see [\[4\]](#page-7-6) AUTOSAR Glossary Functional Cluster see [\[4\]](#page-7-6) AUTOSAR Glossary Machine see [\[4\]](#page-7-6) AUTOSAR Glossary Process see [\[4\]](#page-7-6) AUTOSAR Glossary

<span id="page-6-11"></span>ARTI see [\[4\]](#page-7-6) AUTOSAR Glossary

The glossary below includes acronyms and abbreviations relevant to this document.

<span id="page-6-10"></span>Initial Process A process with management rights, e.g. to determine exit status,

<span id="page-6-0"></span>Operating System Software responsible for managing [Processes](#page-6-7) on a [Machine](#page-6-8)

**Table 2.1: Technical Terms**

The following technical terms used in this document are defined in the corresponding

<span id="page-6-2"></span>Operating System Interface see [\[2\]](#page-7-4) Requirements on Operating System Interface

<span id="page-6-12"></span><span id="page-6-9"></span><span id="page-6-8"></span><span id="page-6-7"></span>Task In case of POSIX a Task is called thread or pthread.

see [\[4\]](#page-7-6) AUTOSAR Glossary

**Table 2.2: Reference to Technical Terms**

7 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

<span id="page-6-5"></span>Execution Management see [\[3\]](#page-7-5) Requirements on Execution Management

<span id="page-7-0"></span>**3 Related Documentation**

<span id="page-7-4"></span>[2] Requirements on Operating System Interface AUTOSAR\_AP\_RS\_OperatingSystemInterface

AUTOSAR\_AP\_RS\_ExecutionManagement

<span id="page-7-7"></span>[5] Explanation of Adaptive Platform Software Architecture

<span id="page-7-5"></span>[3] Requirements on Execution Management

AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-7-2"></span>**3.2 Further applicable specification**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-7-6"></span>[4] Glossary

None.

<span id="page-7-1"></span>**3.1 Input Documents & Related Standards and Norms**

Profile (AEP)-POSIX Realtime and Embedded Application Support <https://standards.ieee.org/findstds/standard/1003.13-2003.html>

<span id="page-7-3"></span>[1] IEEE Standard for Information Technology- Standardized Application Environment

8 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

<span id="page-8-0"></span>**4 Constraints and assumptions**

These Requirements are not yet part of this specification.

This chapter lists known limitations of this software specification. The intent is to not only provide a specification of the current state of the [Operating System Inter](#page-6-2)[face](#page-6-2) but also an indication how the [AUTOSAR Adaptive Platform](#page-6-3) will evolve in

9 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

<span id="page-8-1"></span>**4.1 Known Limitations**

• [RS\_OSI\_00204]

• [RS\_OSI\_00208]

• [RS\_OSI\_00209]

future releases.

<span id="page-9-0"></span>**5 Dependencies to Functional Clusters**

[System Interface](#page-6-2).

[form](#page-6-3) is provided in [\[5\]](#page-7-7).

**ters**

OperatingSystem Interface

<span id="page-9-1"></span>**5.1 Provided Interfaces**

within the [AUTOSAR Adaptive Platform](#page-6-3).

*Interface Functional Cluster Purpose*

This chapter provides an overview of the dependencies to other [Functional Clus](#page-6-9)[ters](#page-6-9) in the [AUTOSAR Adaptive Platform](#page-6-3). Section [5.1](#page-9-1) ["Provided Interfaces"](#page-9-1) lists the interfaces provided by [Operating System Interface](#page-6-2) to other Functional Clusters. Section [5.2](#page-10-0) ["Required Interfaces"](#page-10-0) lists the interfaces required by [Operating](#page-6-2)

A detailed technical architecture documentation of the [AUTOSAR Adaptive Plat-](#page-6-3)

«aapFunctionalCluster» Operating System Interface

<span id="page-9-2"></span>**Figure 5.1: Interfaces provided by Operating System Interface to other Functional Clus-**

Figure [5.1](#page-9-2) shows the interfaces provided by [Operating System Interface](#page-6-2) to other [Functional Clusters](#page-6-9) within the [AUTOSAR Adaptive Platform](#page-6-3). [Table](#page-0-0) [5.1](#page-0-0) provides a complete list of interfaces provided to other [Functional Clusters](#page-6-9)

**Table 5.1: Interfaces provided to other Functional Clusters**

10 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

Communication Management Communication Management should use this interface

implementation.

to create and control Threads used by the

«aapAPI,aapNativeInterface» OperatingSystemInterface

«use»

«aapFunctionalCluster» Communication Management

daemon-based

«aapFunctionalCluster» Operating System Interface

«aapInternal» Single-Process POSIX API

«use»

Operating System

<span id="page-10-1"></span>**Figure 5.2: Interfaces required by Operating System Interface**

Figure [5.2](#page-10-1) shows the interfaces required by [Operating System Interface](#page-6-2). [Table](#page-0-0) [5.2](#page-0-0) provides a complete list of required interfaces from other [Functional Clusters](#page-6-9)

**Table 5.2: Interfaces required from other Functional Clusters**

11 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

<span id="page-10-0"></span>**5.2 Required Interfaces**

within the [AUTOSAR Adaptive Platform](#page-6-3).

No required interfaces

*Functional Cluster Interface Purpose*

<span id="page-11-0"></span>**6 Requirements Tracability**

<span id="page-11-12"></span>**[RS\_AP\_00114]** C++ interface shall be compatible with C++14

<span id="page-11-11"></span>**[RS\_OSI\_00103]** The Operating System Interface shall support C++.

<span id="page-11-9"></span>**[RS\_OSI\_00104]** The Operating System Interface shall

devices.

<span id="page-11-1"></span>**[RS\_OSI\_00105]** The Operating System Interface shall

<span id="page-11-6"></span>**[RS\_OSI\_00201]** The Operating System shall provide

<span id="page-11-7"></span>**[RS\_OSI\_00202]** The Operating System shall provide

<span id="page-11-4"></span>**[RS\_OSI\_00206]** The Operating System shall provide

<span id="page-11-5"></span>**[RS\_OSI\_00207]** The Operating System shall provide

<span id="page-11-8"></span>**[RS\_OSI\_00211]** The Operating System shall provide a

applications.

applications.

in an implicit manner.

<span id="page-11-3"></span>**[RS\_OSI\_00203]** The Operating System should

budgeting.

Management.

**Requirement Description Satisfied by**

support the reaction on Process-external stimuli from

support the start of Execution

mechanisms for system memory

provide mechanisms for binding Processes to CPU cores.

mechanisms for CPU time budgeting.

multi-Process support for isolation of

the capability to share code and data

mechanism to export low-level scheduling and trace information to

of these.

The following table references the features specified in [\[2\]](#page-7-4) and links to the fulfillments

[\[SWS\\_OSI\\_01002\]](#page-25-1)

[\[SWS\\_OSI\\_01001\]](#page-24-3)

[\[SWS\\_OSI\\_01040\]](#page-13-5)

[\[SWS\\_OSI\\_01013\]](#page-15-1)

[\[SWS\\_OSI\\_10113\]](#page-23-4)

**Table 6.1: Requirements Tracing**

12 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

[\[SWS\\_OSI\\_01003\]](#page-16-2) [\[SWS\\_OSI\\_01006\]](#page-13-4)

[\[SWS\\_OSI\\_01002\]](#page-25-1) [\[SWS\\_OSI\\_01015\]](#page-25-2)

[\[SWS\\_OSI\\_02000\]](#page-17-1) [\[SWS\\_OSI\\_02001\]](#page-17-2)

[\[SWS\\_OSI\\_02000\]](#page-17-1) [\[SWS\\_OSI\\_02002\]](#page-18-1)

[\[SWS\\_OSI\\_01006\]](#page-13-4) [\[SWS\\_OSI\\_01012\]](#page-13-6)

[\[SWS\\_OSI\\_01006\]](#page-13-4) [\[SWS\\_OSI\\_01008\]](#page-14-0) [\[SWS\\_OSI\\_01009\]](#page-14-1) [\[SWS\\_OSI\\_01010\]](#page-14-2) [\[SWS\\_OSI\\_01013\]](#page-15-1) [\[SWS\\_OSI\\_01014\]](#page-14-3)

[\[SWS\\_OSI\\_02003\]](#page-26-2) [\[SWS\\_OSI\\_02004\]](#page-26-3) [\[SWS\\_OSI\\_02005\]](#page-27-0) [\[SWS\\_OSI\\_02006\]](#page-27-1) [\[SWS\\_OSI\\_02007\]](#page-27-2) [\[SWS\\_OSI\\_02008\]](#page-28-0) [\[SWS\\_OSI\\_02009\]](#page-28-1) [\[SWS\\_OSI\\_02010\]](#page-29-0) [\[SWS\\_OSI\\_02011\]](#page-29-1) [\[SWS\\_OSI\\_02012\]](#page-29-2) [\[SWS\\_OSI\\_02013\]](#page-30-0) [\[SWS\\_OSI\\_02014\]](#page-30-1) [\[SWS\\_OSI\\_02015\]](#page-31-0) [\[SWS\\_OSI\\_10100\]](#page-20-0) [\[SWS\\_OSI\\_10102\]](#page-22-0) [\[SWS\\_OSI\\_10103\]](#page-22-1) [\[SWS\\_OSI\\_10104\]](#page-22-2) [\[SWS\\_OSI\\_10105\]](#page-22-3) [\[SWS\\_OSI\\_10106\]](#page-22-4) [\[SWS\\_OSI\\_10107\]](#page-22-5) [\[SWS\\_OSI\\_10108\]](#page-22-6) [\[SWS\\_OSI\\_10110\]](#page-23-1) [\[SWS\\_OSI\\_10111\]](#page-23-2) [\[SWS\\_OSI\\_10112\]](#page-23-3)

<span id="page-11-10"></span>**[RS\_AP\_00111]** Source Code Portability Support [\[SWS\\_OSI\\_01001\]](#page-24-3) [\[SWS\\_OSI\\_01002\]](#page-25-1)

<span id="page-11-2"></span>**[RS\_OSI\_00100]** POSIX PSE51 Compliance [\[SWS\\_OSI\\_01001\]](#page-24-3) [\[SWS\\_OSI\\_01002\]](#page-25-1)

<span id="page-12-0"></span>**6.1 Non-applicable requirements**

*Upstream requirements:* RS\_AP\_00115, RS\_AP\_00116, RS\_AP\_00119, RS\_AP\_00120, RS\_-

dThese requirements are not applicable as they are not within the scope of this re-

13 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

00210, RS\_OSI\_NA

AP\_00121, RS\_AP\_00122, RS\_AP\_00124, RS\_AP\_00125, RS\_AP\_- 00127, RS\_AP\_00128, RS\_AP\_00129, RS\_AP\_00130, RS\_AP\_00134, RS\_AP\_00135, RS\_AP\_00136, RS\_AP\_00137, RS\_AP\_00138, RS\_- AP\_00139, RS\_AP\_00140, RS\_AP\_00141, RS\_AP\_00142, RS\_AP\_- 00143, RS\_AP\_00144, RS\_AP\_00145, RS\_AP\_00146, RS\_AP\_00147, RS\_AP\_00148, RS\_AP\_00149, RS\_AP\_00150, RS\_AP\_00151, RS\_- AP\_00153, RS\_AP\_00154, RS\_AP\_00155, RS\_AP\_00156, RS\_OSI\_-

**[SWS\_OSI\_NA]**

lease.c

<span id="page-13-0"></span>**7 Functional specification**

<span id="page-13-1"></span>**7.1 Functional Cluster Lifecycle**

The real-time [Operating System](#page-6-0) in an embedded automotive ECU offers the foundation for dynamic behavior of the software applications. It manages the scheduling of processes and events, the data exchange and synchronization between different processes and provides features for monitoring and error handling. This chapter describes requirements addressed to the [Operating System](#page-6-0). Applications, in particular [Adaptive Applications](#page-6-4) may not have the system rights to fully use or configure

dThe [Operating System](#page-6-0) shall allow starting the [Execution Management](#page-6-5) as the

dThe [Operating System](#page-6-0) shall allow running multiple execution contexts (threads)

On multi-core platforms, multiple threads permitted by [\[SWS\\_OSI\\_01006\]](#page-13-4) may execute concurrently on different cores. All the threads belong to some process, so it is possible that multiple threads in the same process may execute on multiple cores concurrently. Additionally, [Execution Management](#page-6-5) requires the ability to bind a specific [Process](#page-6-7)

dThe [Operating System](#page-6-0) shall provide mechanisms for binding processes to CPU

• A main() function as the entry point of the first execution thread of the process.

14 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

<span id="page-13-5"></span>**[SWS\_OSI\_01040] Start Execution Management as Initial Process.**

[Initial Process](#page-6-10) of the [AUTOSAR Adaptive Platform](#page-6-3).c

*Upstream requirements:* [RS\\_OSI\\_00100,](#page-11-2) [RS\\_OSI\\_00203,](#page-11-3) [RS\\_OSI\\_00206](#page-11-4)

<span id="page-13-2"></span>**7.1.1 Operating System Overview**

these aspects directly.

<span id="page-13-3"></span>**7.1.2 Process Handling**

*Upstream requirements:* [RS\\_OSI\\_00105](#page-11-1)

<span id="page-13-4"></span>**[SWS\_OSI\_01006] Multi-Threading Support**

such that the process can execute multiple code flows.c

to a core as part of resource management [SWS\_EM\_02104].

<span id="page-13-6"></span>**[SWS\_OSI\_01012] Specification of Core Affinity**

In general, a process provides at least the following:

*Upstream requirements:* [RS\\_OSI\\_00203](#page-11-3)

cores.c

• A local memory context (address space), providing local, non-shared memory,

• Some level of memory protection, such that incorrect or invalid memory accesses

• [Operating System](#page-6-0) descriptors permitting access to OS managed resources.

dThe [Operating System](#page-6-0) shall isolate each process from one another such that an

dThe [Operating System](#page-6-0) shall allow configuring a process to be forbidden from cre-

d[Operating System](#page-6-0) shall execute each process in a dedicated address space.c

Each process has its own logical address space where the code and data are located. The address may or may not correspond to their underlying physical address space as the process's address space is virtualized. In particular, multiple instances of the same [Executable](#page-6-6) running in different logical address spaces may share the physical address for its code and read-only data, as they are read-only, to save some physical memory. The rewritable data, on the other hand, need to be separate, so they are

Shared objects (also sometimes called DLLs) usually consist of code and data usable from multiple processes simultaneously. When multiple processes use a shared object, code and read-only data of the shared object is usually mapped in each process but present only once in system memory, while shared data may be duplicated immediately

• *Implicit loading*: at build time, an [Executable](#page-6-6) may be linked against a shared object ; later on, at load time, the [Operating System](#page-6-0) and its loading framework

15 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

incorrect or invalid memory access is detected by the [Operating System](#page-6-0).c

<span id="page-14-3"></span>**[SWS\_OSI\_01014] Multi-Process Creation Capability Restriction**

that includes at least the code, data and heap of the process.

are detected by the underlying [Operating System](#page-6-0).

dThe [Operating System](#page-6-0) shall support multiple processes.c

<span id="page-14-0"></span>**[SWS\_OSI\_01008] Multi-Process Support**

<span id="page-14-1"></span>**[SWS\_OSI\_01009] Multi-Process Isolation**

*Upstream requirements:* [RS\\_OSI\\_00206](#page-11-4)

*Upstream requirements:* [RS\\_OSI\\_00206](#page-11-4)

*Upstream requirements:* [RS\\_OSI\\_00206](#page-11-4)

<span id="page-14-2"></span>**[SWS\_OSI\_01010] Virtual Memory** *Upstream requirements:* [RS\\_OSI\\_00206](#page-11-4)

mapped to different physical addresses.

or when needed (Copy-on-Write, or CoW).

Shared objects can be used in mainly two ways:

ating other processes.c

enable the mapping and use of the shared object code and data in the process of the [Adaptive Application](#page-6-4). This is mainly used for space saving and ease of deploying fixes in shared code, but sometimes also for licensing reasons. The process itself does not require any specific capability or knowledge of this shared

• *Explicit loading*: at run time, the [Process](#page-6-7) requests the [Operating System](#page-6-0) and its loading framework to open and load a shared object on the target, and to let it resolve symbol names and load its code and data. This is usually done for plugin mechanisms where all plugins expose the same shared symbols. The [Exe](#page-6-6)[cutable](#page-6-6) itself has no knowledge of the plugins at link time, and typically uses the dlopen()/dlsym()/dlclose() to enable using the plugin-style loaded shared

dThe [Operating System](#page-6-0) shall allow the use of Implicit loading of shared objects for

Note that for safety, security or other reasons, an [Executable](#page-6-6) may be built fully

The [Operating System](#page-6-0) Scheduler is designed to keep all system resources busy allowing multiple software control flows to share the CPU cores in an effective manner. The main goals of the scheduling mechanisms may be one or more from the following:

• Maximizing responsiveness by minimizing the time between job activation and

• Maximizing fairness in terms of ensuring appropriate CPU time according with

• Assuring a timelined and ordered activation of jobs according to some policy-

dependent job execution eligibility (e.g. priority, deadline, tardiness, etc).

In real life these goals are often in conflict, implementing the scheduling mechanisms

16 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

• Maximizing throughput in terms of amount of work done per time unit.

statically-linked, and therefore not use the capability to use shared objects.

library existence to make use of it.

<span id="page-15-1"></span>**[SWS\_OSI\_01013] Implicit shared object support** *Upstream requirements:* [RS\\_OSI\\_00207,](#page-11-5) [RS\\_OSI\\_00206](#page-11-4)

object.

[Executables](#page-6-6).c

<span id="page-15-0"></span>**7.1.3 Scheduling Policies**

actual begin of data processing.

priority and workload of each job.

is therefore always a compromise.

<span id="page-16-2"></span>**[SWS\_OSI\_01003] Default Scheduling Policies**

dThe [AUTOSAR Adaptive Platform](#page-6-3) [Operating System](#page-6-0) shall support the following scheduling policies defined in the IEEE1003.1 POSIX standard: SCHED\_OTHER,

In order to overcome the above mentioned conflicts and to achieve portability between different platforms, the [AUTOSAR Adaptive Platform](#page-6-3) [Operating System](#page-6-0) pro-

Since the above mentioned default scheduling policies may not guarantee proper execution for all real-time scenarios, the [Adaptive Application](#page-6-4) vendor may provide additional scheduling policies to fulfill any execution requirement. For example, additional non-POSIX scheduling policies like SCHED\_DEADLINE (Earliest Deadline First

POSIX PSE51 provides a means to do time-based periodic processing, using the timer API (e.g. timer\_settime()) along with POSIX signals. However, signals are sometimes discouraged for safety-critical applications, because they disrupt the execution

Using C++, std::future::wait\_until() can be used to realize periodic processing. The TimeSync specification may also be used along with std::future to provide event generation. However, both of these APIs only allow single-shot, relative alarms,

The [Operating System Interface](#page-6-2) shall support device access as defined in

17 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

vides the following scheduling policies categorized in two groups:

algorithm) could be introduced to satisfy hard real-time requirements.

and efficient, low-overhead requires recurring and/or absolute alarms.

Therefore, these APIs may be extended in the future.

*Upstream requirements:* [RS\\_OSI\\_00100](#page-11-2)

SCHED\_FIFO, SCHED\_RR.c

• Fair Scheduling Policies

**–** SCHED\_OTHER

**–** SCHED\_FIFO

<span id="page-16-0"></span>**7.1.4 Time Triggered Execution**

<span id="page-16-1"></span>**7.1.5 Device Support**

POSIX PSE51.

flow.

**–** SCHED\_RR

• Real-time Scheduling Policies

While correct behavior is expected from each application, intentional or unintentional misbehavior must be contained for system stability. Simultaneously, some level of dynamic behavior must be allowed. From a feature perspective, applications can be assembled in groups such that they can follow a similar usage pattern, sharing memory,

dThe [Operating System](#page-6-0) shall support the configuration of at least 8 groups of pro-

Depending on the [Operating System](#page-6-0), the number of usable [ResourceGroup](#page-32-3)s may vary. Furthermore, when OS-level-virtualized containers are used, some [Operating](#page-6-0) [Systems](#page-6-0) may additionally constrain the number of usable [ResourceGroup](#page-32-3)s, with an

dThe [Operating System](#page-6-0) shall support a mechanism to define groups of processes

• System memory that is used by the [Operating System](#page-6-0) for holding the kernel resources allocated to the process (e.g. thread control block, semaphore, page

• Implicitly loaded shared objects between processes of the same group

Because memory accounting may differ between [Operating Systems](#page-6-0), some elements can be considered inside or outside the memory usage limit of the process

18 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

that may dynamically allocate memory from a configuration-defined limit.c

• Memory used for thread stack for each thread of the process

• Shared memory between processes of the same group

• Shared memory between processes of different groups

<span id="page-17-0"></span>**7.1.6 Resource control**

cesses in the system.c

• Heap

CPU time, and in general resources.

<span id="page-17-1"></span>**[SWS\_OSI\_02000] ResourceGroup minimum requirement**

*Upstream requirements:* [RS\\_OSI\\_00201,](#page-11-6) [RS\\_OSI\\_00202](#page-11-7)

extreme of just 1 available [ResourceGroup](#page-32-3).

<span id="page-17-2"></span>**[SWS\_OSI\_02001] Memory ResourceGroups**

• Modifiable Data from the [Executable](#page-6-6)

table entries for MMU mapping, etc)

group, in an implementation-specific manner:

• Memory-mapped files

The memory taken in consideration for the limit covers:

• Code and read-only Data from the [Executable](#page-6-6)

*Upstream requirements:* [RS\\_OSI\\_00201](#page-11-6)

• Implicitly loaded shared objects between processes of different groups

dThe [Operating System](#page-6-0) shall support a mechanism to define groups of processes that may use a maximum configured amount of CPU time over a defined period of

Because scheduling is done in very different ways depending on the [Operating](#page-6-0) [System](#page-6-0), the specific algorithm for scheduling as well as limiting the CPU usage is

• Fixed-periodic enablement of processes over a fixed range of time, in a manner

• Processes use time from a quota of time allocated to the group. If no time remains, no thread from the processes in the expired group can be scheduled. Each period, the quota is replenished to allow more time to be used and corre-

• Processes accumulate time usage. Each period or each context switch, time usage accumulated over a certain count of past periods is calculated. Processes of each group that used time over a threshold are disabled, and processes of

Most notably, on some [Operating Systems](#page-6-0), idle time, which by definition is not requested to be used by any process group, may be distributed to any process, including those belonging to a group that is considered to be using time over the defined limit. This is a worthy optimization, but is currently not considered in the specification as a

The startup steps of an [Operating System](#page-6-0) have to be executed in an implementation-specific way. These steps include starting any [Operating System](#page-6-0)related middleware, including device-drivers and services handling low-level middle-

As an important remark, it is expected that [Execution Management](#page-6-5) will be started early on during the system boot, ideally as the first process, in order to allow booting all the required [Processes](#page-6-7). However, depending on the [Operating System](#page-6-0), other system services and supporting middleware may be started before or in parallel. An example may be a filesystem service, if the [Operating System](#page-6-0) has one that is not

19 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

Example valid group scheduling schemes include (but not limited to):

each group that used time under a threshold are enabled.

similar to what the ARINC 653 standard defines.

sponding threads to be scheduled again.

ware, as well as starting [Execution Management](#page-6-5).

<span id="page-18-1"></span>**[SWS\_OSI\_02002] CPU ResourceGroups**

*Upstream requirements:* [RS\\_OSI\\_00202](#page-11-7)

time.c

not described here.

requirement.

<span id="page-18-0"></span>**7.2 Startup**

part of its kernel.

Similarly, shutdown steps for an [Operating System](#page-6-0) are implementation-specific. They may include flushing some middleware buffers, shutting down some peripherals,

The [ARTI](#page-6-11) Tracing Interface is used to understand, verify and visualize the timing behavior of the OS. It is used to collect information about tasks and processes of the

The [ARTI](#page-6-11) interface follows the two-level approach of AUTOSAR, where a "task" is a schedulable unit (in POSIX and C++ called "thread"), and a "process" is a mandatory

Process 1

Process 3

Process 5

Process 10

**Figure 7.1: Process - Task/Thread Model**

The OS provides the information of processes and tasks in different ways. It can implement trace buffers that contain kernel internal information, it could provide propritary hooks within the kernel with internal information or it could provide modeled messages

These different variants of the OS specific information need to be sent using modeled

20 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

messages to the ara::log API. This can be implemented in different ways.

create Thread

create Thread

create Thread

create Thread

Task 1

Task 2 Task 4 Task 6 Task 7

Task 3

Task 5

Task 8 Task 9

Task 10

environment holding several tasks. A system may look like this:

create Process

create Process

create Process

create Process

OS

and optionally turn off the entire system, depending on the system configuration.

<span id="page-19-0"></span>**7.3 Shutdown**

OS.

out of the box.

<span id="page-19-1"></span>**7.4 ARTI Tracing Interface**

ARTI (light weight C API)

ara::log/ARTI API (TraceArti)

For example, for [Operating Systems](#page-6-0) that are using trace buffers with internal information, there could be a separate application. Here such application or daemon is called "OS/ara::log Adapter". The [Figure](#page-20-1) [7.2](#page-20-1) ["Example layout of the OS/ara::log](#page-20-1) [Adapter"](#page-20-1) shows how it integrates in the AUTOSAR framework. The OS/ara::log Adapter reads OS specific trace buffers, translates the information to modeled messages and

ara::log

<span id="page-20-1"></span>**Figure 7.2: Example layout of the OS/ara::log Adapter**

Sending the modeled messages can also be delegated to a different [Functional](#page-6-9) [Cluster](#page-6-9). This can be helpfull when sending these messages would be the only active

The initial state of existing processes and tasks when the tracing is started is logged using the OsProcessInfo and OsTaskInfo message. This initial state assures that task ids and process ids can be correctly interpreted and can be assigned to [Executables](#page-6-6).

dWhenever the [Operating System Interface](#page-6-2) starts the tracing of processes and

• log a modeled message of type [OsProcessInfo](#page-27-3) for each process currently

• log a modeled message of type [OsTaskInfo](#page-29-3) for each task currently available.

21 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

ara::log API

Log- and Trace

sends them to the ara::log API.

POSIX/OS

tasks, it shall

c

available.

OSI

Application Level (AA)

System Level (FC)

OS/ara::log Adapter

part of the [Operating System Interface](#page-6-2).

<span id="page-20-0"></span>**[SWS\_OSI\_10100] Log OS tracing started**

*Upstream requirements:* [RS\\_OSI\\_00211](#page-11-8)

AUTOSAR AP R24-11

DLT

Console

File

Trace Tool

While the concepts of process and task are very common in most memory-partitioning OSes, there are still very significant variations on how these concepts are concretely implemented. As a consequence, the order of declaration of creation, destruction and modification of each resource logged in the output is voluntarily weakly defined. The only requirement is that the log describes a coherent view of the system. Tooling must

The term [Task](#page-6-12) applies to the object as defined in the AUTOSAR Glossary: "A Task is the smallest schedulable unit managed by the OS. The OS decides when which task

<span id="page-21-1"></span>**Figure 7.3: minimal state machine of a task**

**Waiting** the task is waiting for an event, semaphore, a different thread or different OS

For an OS that does not support or differentiate between Ready state and Waiting state, the [ARTI](#page-6-11) trace events for tracing switches between Ready and Running shall be

22 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

mandatory, and [ARTI](#page-6-11) trace events for switching to Waiting state are optional.

The minimal state machine for a single task has the states:

**Ready** the task is ready and can be scheduled for running

object. The task can not be scheduled for running.

**Running** the task is being executed

The trace points that are related to tasks are:

be tolerant to the variety of ordering while decoding the information.

The trace events of a task shall follow the state machine in Figure [7.3.](#page-21-1)

<span id="page-21-0"></span>**7.4.1 Task Interface**

can run on the CPU of the ECU."

<span id="page-22-0"></span>**[SWS\_OSI\_10102] Log Task Schedule Notification**

<span id="page-22-1"></span>**[SWS\_OSI\_10103] Log Task Wait Notification**

<span id="page-22-2"></span>**[SWS\_OSI\_10104] Log Task Release Notification**

<span id="page-22-3"></span>**[SWS\_OSI\_10105] Log Task Preempt Notification**

<span id="page-22-4"></span>**[SWS\_OSI\_10106] Log Task Exit Notification**

<span id="page-22-5"></span>**[SWS\_OSI\_10107] Log Task Creation Notification**

<span id="page-22-6"></span>**[SWS\_OSI\_10108] Log Task Renaming Notification**

dIf tracing is desired then whenever an OS task is scheduled and is entering the running state, the [Operating System Interface](#page-6-2) shall log a modeled message of type

dIf tracing is desired then whenever an OS task enters the wait state, the [Operating](#page-6-2)

dIf tracing is desired then whenever an OS task is released, the [Operating System](#page-6-2)

dIf tracing is desired then whenever an OS task is preempted, the [Operating Sys-](#page-6-2)

dIf tracing is desired then whenever an OS task exits, the [Operating System In-](#page-6-2)

dIf tracing is desired then whenever an OS task is created, the [Operating System](#page-6-2)

dIf tracing is desired then whenever an OS task is renamed, the [Operating System](#page-6-2)

The timestamp parameter shall cover the time when the event occured. This assures the most accurate time that is possible. The format of the timestamp is the natural

23 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

[tem Interface](#page-6-2) shall log a modeled message of type [OsTaskPreempt](#page-29-5).c

[terface](#page-6-2) shall log a modeled message of type [OsTaskTerminate](#page-28-2).c

[Interface](#page-6-2) shall log a modeled message of type [OsTaskCreate](#page-28-3).c

[Interface](#page-6-2) shall log a modeled message of type [OsTaskRename](#page-30-3).c

[System Interface](#page-6-2) shall log a modeled message of type [OsTaskWait](#page-31-1).c

[Interface](#page-6-2) shall log a modeled message of type [OsTaskRelease](#page-29-4).c

*Upstream requirements:* [RS\\_OSI\\_00211](#page-11-8)

*Upstream requirements:* [RS\\_OSI\\_00211](#page-11-8)

*Upstream requirements:* [RS\\_OSI\\_00211](#page-11-8)

*Upstream requirements:* [RS\\_OSI\\_00211](#page-11-8)

*Upstream requirements:* [RS\\_OSI\\_00211](#page-11-8)

*Upstream requirements:* [RS\\_OSI\\_00211](#page-11-8)

*Upstream requirements:* [RS\\_OSI\\_00211](#page-11-8)

format of the OS.

[OsTaskSchedule](#page-30-2).c

The term [Process](#page-6-7) applies to the object as defined in the AUTOSAR Glossary: "An [Executable](#page-6-6) unit managed by an [Operating System](#page-6-0) scheduler that has its own name space and resources (including memory) protected against the use by other

dIf tracing is desired then whenever an OS process is switched, the [Operating Sys-](#page-6-2)

dIf tracing is desired then whenever an OS process is created, the [Operating Sys-](#page-6-2)

dIf tracing is desired then whenever an OS process ends, the [Operating System](#page-6-2)

dIf tracing is desired then whenever an OS process is renamed, the [Operating Sys-](#page-6-2)

The timestamp parameter shall cover the time when the event occured. This assures the most accurate time that is possible. The format of the timestamp is the natural

24 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

[tem Interface](#page-6-2) shall log a modeled message of type [OsProcessRename](#page-27-5).c

[tem Interface](#page-6-2) shall log a modeled message of type [OsProcessSwitch](#page-27-4).c

[tem Interface](#page-6-2) shall log a modeled message of type [OsProcessCreate](#page-26-4).c

[Interface](#page-6-2) shall log a modeled message of type [OsProcessDestroy](#page-26-5).c

<span id="page-23-0"></span>**7.4.2 Process Interface**

The trace points that are related to processes are:

*Upstream requirements:* [RS\\_OSI\\_00211](#page-11-8)

*Upstream requirements:* [RS\\_OSI\\_00211](#page-11-8)

*Upstream requirements:* [RS\\_OSI\\_00211](#page-11-8)

*Upstream requirements:* [RS\\_OSI\\_00211](#page-11-8)

format of the OS.

<span id="page-23-1"></span>**[SWS\_OSI\_10110] Log Process Switch Notification**

<span id="page-23-2"></span>**[SWS\_OSI\_10111] Log Process Creation Notification**

<span id="page-23-3"></span>**[SWS\_OSI\_10112] Log Process Ending Notification**

<span id="page-23-4"></span>**[SWS\_OSI\_10113] Log Process Renaming Notification**

processes."

The [AUTOSAR Adaptive Platform](#page-6-3) does not specify a new [Operating System](#page-6-0) for highly performant microcontrollers. Rather, it defines an execution context and

dThe [Operating System Interface](#page-6-2) shall provide OS functionality with POSIX

There are several [Operating Systems](#page-6-0) on the market, e.g. Linux, that provide POSIX compliant interfaces. However [Adaptive Applications](#page-6-4) are required to use a more restricted API to the [Operating Systems](#page-6-0) as compared to the platform services and [Foundation](#page-6-13). In particular, the starting assumption is that an [Adaptive Applica](#page-6-4)[tion](#page-6-4) may use PSE51 as OS interface whereas platform-specific applications may use

The implementation of platform [Foundation](#page-6-13) and platform services functionality may use non-PSE51 APIs, even OS specific ones. The use of specific APIs will be left open to the implementer of the [AUTOSAR Adaptive Platform](#page-6-3) and is not standardized.

In case of a C program, the applications main source code business logic includes C function calls defined in the POSIX standard. During compilation, the compiler determines which C library from the platforms [Operating System](#page-6-0) provides these C functions and the applications [Executable](#page-6-6) must be linked against at runtime. This [Operating System](#page-6-0) provided C library can implement the POSIX-compliant C func-

• The provided C library implements the behavior as part of the library. Then, the execution of this C function causes no further invocation of the [Operating](#page-6-0)

• The provided C library implements the behavior through a suitable system call of the [Operating System](#page-6-0) kernel. In many cases, the function name and behavior of the [Operating System](#page-6-0) kernel system call match very closely to the [Operating System](#page-6-0) provided C library and to the POSIX-specified function definitions. For example, in the case of typical Linux distributions, these functions

25 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

programming interface for use by [Adaptive Applications](#page-6-4).

*Upstream requirements:* [RS\\_OSI\\_00100,](#page-11-2) [RS\\_OSI\\_00104,](#page-11-9) [RS\\_AP\\_00111](#page-11-10)

PSE51 interface, according to the 1003.13-2003 specification.c

Note that PSE51 requires C99 as specified in the standard.

<span id="page-24-1"></span>**8.1 C++ language binding Operating System**

<span id="page-24-2"></span>**8.1.1 Application Interface C (POSIX PSE51)**

<span id="page-24-3"></span>**[SWS\_OSI\_01001] POSIX PSE51 Interface**

full POSIX.

tion in two ways:

[System](#page-6-0) with a system call.

<span id="page-24-0"></span>**8 API Specification**

are provided by glibc library, and by default, the gcc compiler links the glibc

dThe POSIX function getenv() should return valid values as soon as non-[Operating](#page-6-0) [System](#page-6-0)-provided functionality can be called, and specifically from within C++ static

*Upstream requirements:* [RS\\_OSI\\_00100,](#page-11-2) [RS\\_OSI\\_00103,](#page-11-11) [RS\\_AP\\_00111,](#page-11-10) [RS\\_AP\\_00114](#page-11-12)

Standard Library for [Adaptive Applications](#page-6-4) written in C++.c

dThe [Operating System Interface](#page-6-2) shall provide OS functionality with C++11

In case of a C++ program, application software components source code can include function calls defined in the C++11 Standard and its Standard C++ Library. The C++ Standards defines C++ Standard Library (http://en.cppreference.com/w/cpp), and it includes Thread support library, Input/output library and others that provide most of PSE51 functionalites through these C++ interfaces. Some PSE51 functions, such as setting thread scheduling policies, are not available yet through these C++ Standard Library and [Adaptive Applications](#page-6-4) (implemented in C++) need to use PSE51 C

In case of Linux and the gcc C++ compiler (g++), the compiler links the libstdc++ library, which provides the defined Standard C++ library functions. The libstdc++ library itself depends on the glibc library, i.e., the libstdc++ implementation includes

26 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

library dynamically.

initializer code.c

*Upstream requirements:* [RS\\_OSI\\_00103](#page-11-11)

<span id="page-25-0"></span>**8.1.2 Application Interface C++11**

<span id="page-25-1"></span>**[SWS\_OSI\_01002] Use of C++ Language**

interface in conjunction with these C++ libraries.

function calls to the glibc library.

<span id="page-25-2"></span>**[SWS\_OSI\_01015] Availability of environment variables**

uint32 [1] NoUnit

<span id="page-26-0"></span>**8.2 API Reference**

<span id="page-26-1"></span>**8.3 Log and Trace Messages**

*Upstream requirements:* [RS\\_OSI\\_00211](#page-11-8)

*Status:* DRAFT

*Dlt-Message* OsProcessCreate

*Status:* DRAFT

*Dlt-Message* OsProcessDestroy

*MessageId* 0x8000e001

*MessageType*

*Info*

c

*Upstream requirements:* [RS\\_OSI\\_00211](#page-11-8)

*MessageId* 0x8000e000

*MessageType*

*Info*

c

d

d

<span id="page-26-2"></span>**[SWS\_OSI\_02003] LogMessage OsProcessCreate**

*Description* Notify the tracer about the creation of a process.

ParentId Id of the parent process that is the parent of the

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

27 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

TimeStamp Time when the event occurred. uint64 [1] NoUnit CoreId Id of the core uint32 [1] NoUnit ProcessId Id of the process that is being destroyed. uint32 [1] NoUnit

TimeStamp Time when the event occurred. uint64 [1] NoUnit CoreId Id of the core uint32 [1] NoUnit ProcessId Id of the process that is being created. uint32 [1] NoUnit

process created. If there is no parent process then it

is identical to the process beeing created.

<span id="page-26-3"></span>**[SWS\_OSI\_02004] LogMessage OsProcessDestroy**

*Description* Notify the tracer about the destruction of a process.

<span id="page-26-5"></span>DLT\_TRACE\_STATE

<span id="page-26-4"></span>DLT\_TRACE\_STATE

<span id="page-27-0"></span>**[SWS\_OSI\_02005] LogMessage OsProcessInfo**

*Status:* DRAFT

*Dlt-Message* OsProcessInfo

*MessageId* 0x8000e002

*Status:* DRAFT

*Dlt-Message* OsProcessRename

*Status:* DRAFT

*Dlt-Message* OsProcessSwitch

*MessageId* 0x8000e004

*Upstream requirements:* [RS\\_OSI\\_00211](#page-11-8)

*MessageId* 0x8000e003

*MessageType*

*Info*

c

d

*Upstream requirements:* [RS\\_OSI\\_00211](#page-11-8)

*Description* Provide a name for a process.

<span id="page-27-5"></span>DLT\_TRACE\_STATE

*MessageType*

*Info*

c

d

d

*Upstream requirements:* [RS\\_OSI\\_00211](#page-11-8)

*Description* Provide information of an existing process

<span id="page-27-3"></span>DLT\_TRACE\_STATE

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

<span id="page-27-4"></span>5

28 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

TimeStamp Time when the event occurred. uint64 [1] NoUnit ProcessId Id of the process uint32 [1] NoUnit

ProcessName New name of the process. uint8 [32, encoding

<span id="page-27-2"></span>**[SWS\_OSI\_02007] LogMessage OsProcessSwitch**

*Description* Notify the tracer about the switch of a process.

UTF-8]

UTF-8]

ProcessId Id of the process uint32 [1] NoUnit ParentId Id of the parent process uint32 [1] NoUnit

ProcessName Name of the process that is specified by ProcessId. uint8 [32, encoding

<span id="page-27-1"></span>**[SWS\_OSI\_02006] LogMessage OsProcessRename**

AUTOSAR AP R24-11

NoUnit

NoUnit

4

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

29 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

TimeStamp Time when the event occurred. uint64 [1] NoUnit CoreId Id of the core uint32 [1] NoUnit TaskId Id of the task that exits uint32 [1] NoUnit

TimeStamp Time when the event occurred. uint64 [1] NoUnit CoreId Id of the core uint32 [1] NoUnit ProcessId Id of process the task is in uint32 [1] NoUnit TaskId Id of the task that is created uint32 [1] NoUnit

TimeStamp Time when the event occurred. uint64 [1] NoUnit CoreId Id of the core uint32 [1] NoUnit NextProcessId Id of the process uint32 [1] NoUnit

*MessageType*

DLT\_TRACE\_STATE

<span id="page-28-0"></span>**[SWS\_OSI\_02008] LogMessage OsTaskCreate**

*Description* Notify the tracer about the creation of a task.

<span id="page-28-3"></span>DLT\_TRACE\_STATE

<span id="page-28-1"></span>**[SWS\_OSI\_02009] LogMessage OsTaskTerminate**

*Status:* DRAFT

*Dlt-Message* OsTaskCreate

*MessageId* 0x8000e005

*Status:* DRAFT

*Dlt-Message* OsTaskTerminate

*MessageId* 0x8000e006

*MessageType*

*Info*

c

*Upstream requirements:* [RS\\_OSI\\_00211](#page-11-8)

*Description* Notify the tracer about the exit of a task.

<span id="page-28-2"></span>DLT\_TRACE\_STATE

*MessageType*

*Info*

c

d

*Upstream requirements:* [RS\\_OSI\\_00211](#page-11-8)

*Info*

c

d

<span id="page-29-0"></span>**[SWS\_OSI\_02010] LogMessage OsTaskInfo**

*Status:* DRAFT

*Dlt-Message* OsTaskInfo

*MessageId* 0x8000e007

*Status:* DRAFT

*Dlt-Message* OsTaskPreempt

*Status:* DRAFT

*Dlt-Message* OsTaskRelease

*MessageId* 0x8000e009

*Upstream requirements:* [RS\\_OSI\\_00211](#page-11-8)

*MessageId* 0x8000e008

*MessageType*

*Info*

c

d

*Upstream requirements:* [RS\\_OSI\\_00211](#page-11-8)

*MessageType*

*Info*

c

d

d

*Upstream requirements:* [RS\\_OSI\\_00211](#page-11-8)

*Description* Provide information of an existing task

<span id="page-29-3"></span>DLT\_TRACE\_STATE

<span id="page-29-1"></span>**[SWS\_OSI\_02011] LogMessage OsTaskPreempt**

*Description* Notify the tracer that a task is leaving running state

TaskId Id of the task that is leaving the running state and enters the ready state.

<span id="page-29-2"></span>**[SWS\_OSI\_02012] LogMessage OsTaskRelease**

*Description* Notify the tracer that a task is leaving the wait state

<span id="page-29-5"></span>DLT\_TRACE\_STATE

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

<span id="page-29-4"></span>5

30 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

TimeStamp Time when the event occurred uint64 [1] NoUnit CoreId Id of the core uint32 [1] NoUnit

UTF-8]

uint32 [1] NoUnit

TaskId Id of the task uint32 [1] NoUnit ProcessId Id of the parent process uint32 [1] NoUnit

TaskName New name of the task uint8 [32, encoding

AUTOSAR AP R24-11

NoUnit

4

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

UTF-8]

TimeStamp Time when the event occurred. uint64 [1] NoUnit TaskId Id of the task uint32 [1] NoUnit

TaskName New name of the task uint8 [32, encoding

*Description* Notify the tracer about that the task is scheduled and is entering the running state.

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

31 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

TimeStamp Time when the event occurred. uint64 [1] NoUnit CoreId Id of the core uint32 [1] NoUnit NextTaskId Id of the task that starts running. uint32 [1] NoUnit

TimeStamp Time when the event occurred. uint64 [1] NoUnit CoreId Id of the core uint32 [1] NoUnit TaskId Id of the task that is leaving the wait state. uint32 [1] NoUnit

*MessageType*

DLT\_TRACE\_STATE

<span id="page-30-0"></span>**[SWS\_OSI\_02013] LogMessage OsTaskRename**

*Status:* DRAFT

*Dlt-Message* OsTaskRename

*MessageId* 0x8000e00a

*MessageType*

*Info*

c

d

*Description* Provide a name for a task

*Status:* DRAFT

*Dlt-Message* OsTaskSchedule

*MessageId* 0x8000e00b

*MessageType*

*Info*

c

*Upstream requirements:* [RS\\_OSI\\_00211](#page-11-8)

<span id="page-30-2"></span>DLT\_TRACE\_STATE

<span id="page-30-3"></span>DLT\_TRACE\_STATE

<span id="page-30-1"></span>**[SWS\_OSI\_02014] LogMessage OsTaskSchedule**

*Upstream requirements:* [RS\\_OSI\\_00211](#page-11-8)

*Info*

c

d

AUTOSAR AP R24-11

NoUnit

<span id="page-31-0"></span>**[SWS\_OSI\_02015] LogMessage OsTaskWait**

*Description* Notify the tracer that a task is entering the wait state.

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

32 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

TimeStamp Time when the event occurred. uint64 NoUnit CoreId Id of the core uint32 NoUnit TaskId Id of the task that is entering the wait state. uint32 NoUnit

<span id="page-31-1"></span>DLT\_TRACE\_STATE

*Status:* DRAFT

*Dlt-Message* OsTaskWait

*MessageId* 0x8000e00c

*MessageType*

*Info*

c

d

*Upstream requirements:* [RS\\_OSI\\_00211](#page-11-8)

<span id="page-32-0"></span>**A Appendix**

meta-model semantics.

*Class* **ResourceGroup**

<span id="page-32-3"></span>Implementation

*Aggregated by* OsModuleInstantiation.resourceGroup

APIs to implement their functionality.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

memUsage PositiveInteger 0..1 attr Memory limit in bytes.

*Attribute Type Mult. Kind Note*

<span id="page-32-1"></span>**A.1 Mentioned Manifest Elements**

This section contains the Manifest Elements mentioned in this documentation. It also contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained directly in the scope of describing specific

*Note* This meta-class represents a resource group that limits the resource usage of a collection of processes.

**Table A.1: ResourceGroup**

Other [Functional Clusters](#page-6-9) use the standard C/C++ as well as POSIX APIs to provide their public APIs. They may additionally use [Operating System](#page-6-0)-specific

33 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

capacity on the machine.

cpuUsage PositiveInteger 0..1 attr CPU resource limit in percentage of the total CPU

<span id="page-32-2"></span>**A.2 Interfaces to other Functional Clusters (informative)**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::AdaptiveModule

<span id="page-33-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

none

**AUTOSAR Release R24-11**

<span id="page-33-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-33-3"></span>**B.1.2 Changed Specification Items in R24-11**

[\[SWS\\_OSI\\_02003\]](#page-26-2) LogMessage OsProcessCreate [\[SWS\\_OSI\\_02004\]](#page-26-3) LogMessage OsProcessDestroy [\[SWS\\_OSI\\_02005\]](#page-27-0) LogMessage OsProcessInfo [\[SWS\\_OSI\\_02006\]](#page-27-1) LogMessage OsProcessRename [\[SWS\\_OSI\\_02007\]](#page-27-2) LogMessage OsProcessSwitch [\[SWS\\_OSI\\_02008\]](#page-28-0) LogMessage OsTaskCreate [\[SWS\\_OSI\\_02009\]](#page-28-1) LogMessage OsTaskTerminate

[\[SWS\\_OSI\\_01001\]](#page-24-3) POSIX PSE51 Interface [\[SWS\\_OSI\\_01002\]](#page-25-1) Use of C++ Language

[\[SWS\\_OSI\\_02010\]](#page-29-0) LogMessage OsTaskInfo [\[SWS\\_OSI\\_02011\]](#page-29-1) LogMessage OsTaskPreempt [\[SWS\\_OSI\\_02012\]](#page-29-2) LogMessage OsTaskRelease [\[SWS\\_OSI\\_02013\]](#page-30-0) LogMessage OsTaskRename [\[SWS\\_OSI\\_02014\]](#page-30-1) LogMessage OsTaskSchedule [\[SWS\\_OSI\\_02015\]](#page-31-0) LogMessage OsTaskWait [\[SWS\\_OSI\\_10100\]](#page-20-0) Log OS tracing started

[\[SWS\\_OSI\\_10102\]](#page-22-0) Log Task Schedule Notification [\[SWS\\_OSI\\_10103\]](#page-22-1) Log Task Wait Notification [\[SWS\\_OSI\\_10104\]](#page-22-2) Log Task Release Notification [\[SWS\\_OSI\\_10105\]](#page-22-3) Log Task Preempt Notification [\[SWS\\_OSI\\_10106\]](#page-22-4) Log Task Exit Notification [\[SWS\\_OSI\\_10107\]](#page-22-5) Log Task Creation Notification

**Number Heading**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-33-1"></span>**B.1 Traceable item history of this document according to**

5

34 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

4

**Table B.1: Changed Specification Items in R24-11**

<span id="page-34-1"></span>**B.2 Traceable item history of this document according to**

5

35 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

**Number Heading**

none

[\[SWS\\_OSI\\_10108\]](#page-22-6) Log Task Renaming Notification [\[SWS\\_OSI\\_10110\]](#page-23-1) Log Process Switch Notification [\[SWS\\_OSI\\_10111\]](#page-23-2) Log Process Creation Notification [\[SWS\\_OSI\\_10112\]](#page-23-3) Log Process Ending Notification [\[SWS\\_OSI\\_10113\]](#page-23-4) Log Process Renaming Notification

<span id="page-34-0"></span>**B.1.3 Deleted Specification Items in R24-11**

**AUTOSAR Release R23-11**

<span id="page-34-2"></span>**B.2.1 Added Specification Items in R23-11**

[\[SWS\\_OSI\\_02003\]](#page-26-2) LogMessage OsProcessCreate [\[SWS\\_OSI\\_02004\]](#page-26-3) LogMessage OsProcessDestroy [\[SWS\\_OSI\\_02005\]](#page-27-0) LogMessage OsProcessInfo [\[SWS\\_OSI\\_02006\]](#page-27-1) LogMessage OsProcessRename [\[SWS\\_OSI\\_02007\]](#page-27-2) LogMessage OsProcessSwitch [\[SWS\\_OSI\\_02008\]](#page-28-0) LogMessage OsTaskCreate [\[SWS\\_OSI\\_02009\]](#page-28-1) LogMessage OsTaskTerminate

[\[SWS\\_OSI\\_02010\]](#page-29-0) LogMessage OsTaskInfo [\[SWS\\_OSI\\_02011\]](#page-29-1) LogMessage OsTaskPreempt [\[SWS\\_OSI\\_02012\]](#page-29-2) LogMessage OsTaskRelease [\[SWS\\_OSI\\_02013\]](#page-30-0) LogMessage OsTaskRename [\[SWS\\_OSI\\_02014\]](#page-30-1) LogMessage OsTaskSchedule [\[SWS\\_OSI\\_02015\]](#page-31-0) LogMessage OsTaskWait [\[SWS\\_OSI\\_10100\]](#page-20-0) Log OS tracing started

[\[SWS\\_OSI\\_10102\]](#page-22-0) Log Task Schedule Notification [\[SWS\\_OSI\\_10103\]](#page-22-1) Log Task Wait Notification [\[SWS\\_OSI\\_10104\]](#page-22-2) Log Task Release Notification [\[SWS\\_OSI\\_10105\]](#page-22-3) Log Task Preempt Notification

**Number Heading**

4

**Table B.2: Added Specification Items in R23-11**

<span id="page-35-2"></span>**B.3 Traceable item history of this document according to**

36 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

**Number Heading**

none

none

none

none

none

none

[\[SWS\\_OSI\\_10106\]](#page-22-4) Log Task Exit Notification [\[SWS\\_OSI\\_10107\]](#page-22-5) Log Task Creation Notification [\[SWS\\_OSI\\_10108\]](#page-22-6) Log Task Renaming Notification [\[SWS\\_OSI\\_10110\]](#page-23-1) Log Process Switch Notification [\[SWS\\_OSI\\_10111\]](#page-23-2) Log Process Creation Notification [\[SWS\\_OSI\\_10112\]](#page-23-3) Log Process Ending Notification [\[SWS\\_OSI\\_10113\]](#page-23-4) Log Process Renaming Notification

<span id="page-35-0"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-35-1"></span>**B.2.3 Deleted Specification Items in R23-11**

**AUTOSAR Release R22-11**

<span id="page-35-3"></span>**B.3.1 Added Advisories in R22-11**

<span id="page-35-4"></span>**B.3.2 Changed Advisories in R22-11**

<span id="page-35-5"></span>**B.3.3 Deleted Advisories in R22-11**

<span id="page-35-6"></span>**B.3.4 Added Specification Items in R22-11**

<span id="page-36-0"></span>**B.3.5 Changed Specification Items in R22-11**

<span id="page-36-1"></span>**B.3.6 Deleted Specification Items in R22-11**

<span id="page-36-2"></span>**B.3.7 Added Constraints in R22-11**

<span id="page-36-3"></span>**B.3.8 Changed Constraints in R22-11**

<span id="page-36-4"></span>**B.3.9 Deleted Constraints in R22-11**

**AUTOSAR Release R19-11**

<span id="page-36-6"></span>**B.4.1 Added Specification Items in R19-11**

<span id="page-36-7"></span>**B.4.2 Changed Specification Items in R19-11**

<span id="page-36-8"></span>**B.4.3 Deleted Specification Items in R19-11**

<span id="page-36-5"></span>**B.4 Traceable item history of this document according to**

37 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

none

none

none

none

none

none

none

none

<span id="page-37-0"></span>**B.4.4 Added Constraints in R19-11**

<span id="page-37-1"></span>**B.4.5 Changed Constraints in R19-11**

<span id="page-37-2"></span>**B.4.6 Deleted Constraints in R19-11**

38 of 38 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

none

none

none