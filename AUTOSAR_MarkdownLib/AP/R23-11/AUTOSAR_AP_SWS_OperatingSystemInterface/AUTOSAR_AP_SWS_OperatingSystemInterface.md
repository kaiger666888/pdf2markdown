• Added ARTI tracing interface and related

Log messages.

• No content changes

• Uptrace update

• Uptrace update

description

• Clarified Execution Management

• Removed undefined mention of

• Added description of startup and

allow calling getenv() from C++

• Document template upgrade.

• Clarified that [Operating System](#page-6-0) must

• Changed Document Status from Final to

Unrecoverable State

shutdown of OSI.

constructors.

published.

5

1 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

**Document Title** Specification of Operating

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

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

**Document Identification No** 719

System Interface

**Document Change History**

• Clarified that PSE51 following POSIX-1003.1-2003 is the currently-targeted version.

• Added Shared object support

• Add Resource Control

• Minor changes

• Initial release

• Minor changes in tracing, clean up

• Minor changes, document clean up

4

2 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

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

3 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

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

[8 API Specification](#page-23-0) 24

[9 Service Interfaces](#page-29-0) 30

4 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

[9.1 Type definitions](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [9.2 Provided Service Interfaces](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [9.3 Required Service Interfaces](#page-29-3) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [9.4 Application Errors](#page-29-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[8.1 C++ language binding](#page-23-1) Operating System . . . . . . . . . . . . . . . . 24

[8.1.1 Application Interface C \(POSIX PSE51\)](#page-23-2) . . . . . . . . . . . . . 24 [8.1.2 Application Interface C++11](#page-24-0) . . . . . . . . . . . . . . . . . . . 25 [8.2 API Common Data Types](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.3 API Reference](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.4 Log and Trace Messages](#page-24-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25

[3.1 Input Documents & Related Standards and Norms](#page-7-1) . . . . . . . . . . . . 8 [3.2 Further applicable specification](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Known Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 Provided Interfaces](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.2 Required Interfaces](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[6.1 Non-applicable requirements](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . 12

[7.1 Functional Cluster Lifecycle](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.1 Operating System Overview](#page-13-2) . . . . . . . . . . . . . . . . . . . 14 [7.1.2 Process Handling](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.3 Scheduling Policies](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.4 Time Triggered Execution](#page-15-1) . . . . . . . . . . . . . . . . . . . . . 16 [7.1.5 Device Support](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.1.6 Resource control](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2 Startup](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.3 Shutdown](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.4 ARTI Tracing Interface](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.4.1 Task Interface](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.4.2 Process Interface](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . 22

**Contents**

[A Appendix](#page-30-0) 31

[B History of Constraints and Specification Items](#page-31-0) 32

[B.1 Constraint and Specification Item History of this document according](#page-31-1)

[B.2 Constraint and Specification Item History of this document according](#page-32-2)

[B.3 Constraint and Specification Item History of this document according](#page-33-3)

[B.4 Constraint and Specification Item History of this document according](#page-33-4)

5 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

[A.1 Mentioned Manifest Elements](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . 31 [A.2 Interfaces to other Functional Clusters \(informative\)](#page-30-2) . . . . . . . . . . . . 31

[to AUTOSAR Release R23-11](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . 32 [B.1.1 Added Specification Items in R23-11](#page-31-2) . . . . . . . . . . . . . . . 32 [B.1.2 Changed Specification Items in R23-11](#page-32-0) . . . . . . . . . . . . . 33 [B.1.3 Deleted Specification Items in R23-11](#page-32-1) . . . . . . . . . . . . . . 33

[to AUTOSAR Release R22-11](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . 33 [B.2.1 Added Advisories in R22-11](#page-32-3) . . . . . . . . . . . . . . . . . . . 33 [B.2.2 Changed Advisories in R22-11](#page-32-4) . . . . . . . . . . . . . . . . . . 33 [B.2.3 Deleted Advisories in R22-11](#page-32-5) . . . . . . . . . . . . . . . . . . . 33 [B.2.4 Added Specification Items in R22-11](#page-32-6) . . . . . . . . . . . . . . . 33 [B.2.5 Changed Specification Items in R22-11](#page-32-7) . . . . . . . . . . . . . 33 [B.2.6 Deleted Specification Items in R22-11](#page-32-8) . . . . . . . . . . . . . . 33 [B.2.7 Added Constraints in R22-11](#page-33-0) . . . . . . . . . . . . . . . . . . . 34 [B.2.8 Changed Constraints in R22-11](#page-33-1) . . . . . . . . . . . . . . . . . 34 [B.2.9 Deleted Constraints in R22-11](#page-33-2) . . . . . . . . . . . . . . . . . . 34

[to AUTOSAR Release R21-11](#page-33-3) . . . . . . . . . . . . . . . . . . . . . . . . 34

[to AUTOSAR Release R19-11](#page-33-4) . . . . . . . . . . . . . . . . . . . . . . . . 34 [B.4.1 Added Specification Items in R19-11](#page-33-5) . . . . . . . . . . . . . . . 34 [B.4.2 Changed Specification Items in R19-11](#page-33-6) . . . . . . . . . . . . . 34 [B.4.3 Deleted Specification Items in R19-11](#page-33-7) . . . . . . . . . . . . . . 34 [B.4.4 Added Constraints in R19-11](#page-33-8) . . . . . . . . . . . . . . . . . . . 34 [B.4.5 Changed Constraints in R19-11](#page-34-0) . . . . . . . . . . . . . . . . . 35 [B.4.6 Deleted Constraints in R19-11](#page-34-1) . . . . . . . . . . . . . . . . . . 35

<span id="page-5-0"></span>**1 Introduction and Functional Overview**

the [AUTOSAR Adaptive Platform](#page-6-2).

interface for use by Adaptive Applications.

This document is the software specification of the Operating System Interface within

[AUTOSAR Adaptive Platform](#page-6-2) does not specify a new Operating System for highly performant microcontrollers. Rather, it defines an execution context and programming

Note that this Operating System Interface (OSI) specification contains application interfaces that are part of ARA, the standard application interface of [Adaptive Ap](#page-6-3)[plication](#page-6-3). The OS itself may very well provide other interfaces, such as creating processes, that are required by [Execution Management](#page-6-4) to start an [Application](#page-6-5). However, the interfaces providing such functionality, among others, are not available

The OSI provides both C and C++ interfaces. In case of a C program, the application's main source code business logic include C function calls defined in the POSIX standard, namely PSE51 defined in IEEE1003.13 [\[1\]](#page-7-3). During compilation, the compiler determines which C library from the platform's operating system provides these C functions and the application's [Executable](#page-6-6) must be linked against at runtime. In case of a C++ program, application software component's source code includes function calls

6 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

as part of ARA and it is defined to be platform implementation dependent.

defined in the C++ Standard and its Standard C++ Library.

<span id="page-6-1"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to the Operating

<span id="page-6-7"></span>Operating System Interface A [Functional Cluster](#page-6-8) within the [Adaptive Platform](#page-6-9)

<span id="page-6-4"></span><span id="page-6-3"></span>Execution Management The element of the [AUTOSAR Adaptive Platform](#page-6-2) responsi-

<span id="page-6-0"></span>Operating System Software responsible for managing [Processes](#page-6-10) on a [Machine](#page-6-11)

<span id="page-6-12"></span>Initial Process A process with management rights, e.g. to determine exit status,

<span id="page-6-14"></span><span id="page-6-8"></span>Task In case of POSIX a Task is called thread or pthread. see [\[2\]](#page-7-4)

7 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

AUTOSAR Glossary

ble for the ordered startup and shutdown of the [AUTOSAR Adap-](#page-6-2)

for all processes within the [AUTOSAR Adaptive Platform](#page-6-2).

[tive Platform](#page-6-2) and [Adaptive Applications](#page-6-3).

and for providing an interface to hardware resources.

System Interface that are not included in the [\[2\]](#page-7-4) AUTOSAR Glossary.

[Foundation](#page-6-9)

OSI [Operating System Interface](#page-6-7)

<span id="page-6-9"></span><span id="page-6-2"></span>AUTOSAR Adaptive Platform see [\[2\]](#page-7-4) AUTOSAR Glossary Adaptive Platform Foundation see [\[2\]](#page-7-4) AUTOSAR Glossary Adaptive Application see [\[2\]](#page-7-4) AUTOSAR Glossary

<span id="page-6-5"></span>Application see [\[2\]](#page-7-4) AUTOSAR Glossary

<span id="page-6-10"></span>Process see [\[2\]](#page-7-4) AUTOSAR Glossary

<span id="page-6-15"></span><span id="page-6-11"></span><span id="page-6-6"></span>Foundation see [\[2\]](#page-7-4) AUTOSAR Glossary Machine see [\[2\]](#page-7-4) AUTOSAR Glossary Executable see [\[2\]](#page-7-4) AUTOSAR Glossary Functional Cluster see [\[2\]](#page-7-4) AUTOSAR Glossary

<span id="page-6-13"></span>ARTI see [\[2\]](#page-7-4) AUTOSAR Glossary

<span id="page-7-0"></span>**3 Related Documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-7-2"></span>**3.2 Further applicable specification**

<span id="page-7-6"></span>[4] Requirements on Operating System Interface AUTOSAR\_AP\_RS\_OperatingSystemInterface

<span id="page-7-4"></span>[2] Glossary

None.

<span id="page-7-1"></span>**3.1 Input Documents & Related Standards and Norms**

<span id="page-7-5"></span>[3] Explanation of Adaptive Platform Software Architecture

Profile (AEP)-POSIX Realtime and Embedded Application Support <https://standards.ieee.org/findstds/standard/1003.13-2003.html>

<span id="page-7-3"></span>[1] IEEE Standard for Information Technology- Standardized Application Environment

8 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

<span id="page-8-0"></span>**4 Constraints and assumptions**

This chapter lists known limitations of this software specification. The intent is to not only provide a specification of the current state of the [Operating System](#page-6-0) interface but also an indication how the [AUTOSAR Adaptive Platform](#page-6-2) will evolve in future

The following functionality is mentioned within this document but is not fully specified

9 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

• The currently known limitations are the requirements which are listed within

<span id="page-8-1"></span>**4.1 Known Limitations**

releases.

in this release:

Chapter [6.1.](#page-11-1)

<span id="page-9-0"></span>**5 Dependencies to Functional Clusters**

terface.

**ters**

Adaptive Platform.

OperatingSystem Interface

<span id="page-9-3"></span>*Interface Functional Cluster Purpose*

provided in [\[3\]](#page-7-5).

<span id="page-9-1"></span>**5.1 Provided Interfaces**

This chapter provides an overview of the dependencies to other Functional Clusters in the AUTOSAR Adaptive Platform. Section [5.1](#page-9-1) ["Provided Interfaces"](#page-9-1) lists the interfaces provided by Operating System Interface to other Functional Clusters. Section [5.2](#page-10-0) ["Required Interfaces"](#page-10-0) lists the interfaces required by Operating System In-

A detailed technical architecture documentation of the AUTOSAR Adaptive Platform is

«aapFunctionalCluster» Operating System Interface

<span id="page-9-2"></span>**Figure 5.1: Interfaces provided by Operating System Interface to other Functional Clus-**

Figure [5.1](#page-9-2) shows the interfaces provided by Operating System Interface to other Functional Clusters within the AUTOSAR Adaptive Platform. [Table](#page-9-3) [5.1](#page-9-3) provides a complete list of interfaces provided to other Functional Clusters within the AUTOSAR

**Table 5.1: Interfaces provided to other Functional Clusters**

10 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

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

Figure [5.2](#page-10-1) shows the interfaces required by Operating System Interface. [Table](#page-10-2) [5.2](#page-10-2) provides a complete list of required interfaces from other Functional Clusters within

**Table 5.2: Interfaces required from other Functional Clusters**

11 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

<span id="page-10-0"></span>**5.2 Required Interfaces**

the AUTOSAR Adaptive Platform.

No required interfaces

<span id="page-10-2"></span>*Functional Cluster Interface Purpose*

[\[SWS\\_OSI\\_01001\]](#page-23-3) [\[SWS\\_OSI\\_01002\]](#page-24-4)

[\[SWS\\_OSI\\_01001\]](#page-23-3) [\[SWS\\_OSI\\_01002\]](#page-24-4) [\[SWS\\_OSI\\_01003\]](#page-15-2) [\[SWS\\_OSI\\_01006\]](#page-13-4)

[\[SWS\\_OSI\\_01002\]](#page-24-4) [\[SWS\\_OSI\\_01015\]](#page-24-5)

[\[SWS\\_OSI\\_02000\]](#page-16-2) [\[SWS\\_OSI\\_02001\]](#page-16-3)

[\[SWS\\_OSI\\_02000\]](#page-16-2) [\[SWS\\_OSI\\_02002\]](#page-17-1)

[\[SWS\\_OSI\\_01006\]](#page-13-4) [\[SWS\\_OSI\\_01012\]](#page-13-6)

[\[SWS\\_OSI\\_01006\]](#page-13-4) [\[SWS\\_OSI\\_01008\]](#page-13-7) [\[SWS\\_OSI\\_01009\]](#page-14-0) [\[SWS\\_OSI\\_01010\]](#page-14-1) [\[SWS\\_OSI\\_01013\]](#page-14-2) [\[SWS\\_OSI\\_01014\]](#page-14-3)

[\[SWS\\_OSI\\_02003\]](#page-24-6) [\[SWS\\_OSI\\_02004\]](#page-25-0) [\[SWS\\_OSI\\_02005\]](#page-25-1) [\[SWS\\_OSI\\_02006\]](#page-25-2) [\[SWS\\_OSI\\_02007\]](#page-26-0) [\[SWS\\_OSI\\_02008\]](#page-26-1) [\[SWS\\_OSI\\_02009\]](#page-26-2) [\[SWS\\_OSI\\_02010\]](#page-26-3) [\[SWS\\_OSI\\_02011\]](#page-27-0) [\[SWS\\_OSI\\_02012\]](#page-27-1) [\[SWS\\_OSI\\_02013\]](#page-27-2) [\[SWS\\_OSI\\_02014\]](#page-28-0) [\[SWS\\_OSI\\_02015\]](#page-28-1) [\[SWS\\_OSI\\_10100\]](#page-19-0) [\[SWS\\_OSI\\_10102\]](#page-20-1) [\[SWS\\_OSI\\_10103\]](#page-21-1) [\[SWS\\_OSI\\_10104\]](#page-21-2) [\[SWS\\_OSI\\_10105\]](#page-21-3) [\[SWS\\_OSI\\_10106\]](#page-21-4) [\[SWS\\_OSI\\_10107\]](#page-21-5) [\[SWS\\_OSI\\_10108\]](#page-21-6) [\[SWS\\_OSI\\_10110\]](#page-21-7) [\[SWS\\_OSI\\_10111\]](#page-21-8) [\[SWS\\_OSI\\_10112\]](#page-21-9)

[\[SWS\\_OSI\\_01002\]](#page-24-4)

[\[SWS\\_OSI\\_01001\]](#page-23-3)

[\[SWS\\_OSI\\_01040\]](#page-13-5)

[\[SWS\\_OSI\\_01013\]](#page-14-2)

[\[SWS\\_OSI\\_10113\]](#page-22-0)

**Table 6.1: RequirementsTracing**

**[SWS\_OSI\_NA]**{DRAFT} dThese requirements are not applicable as they are not within the scope of this release.c*(RS\_OSI\_00204, RS\_OSI\_00208, RS\_AP\_00115,*

12 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

<span id="page-11-0"></span>**6 Requirements Tracability**

<span id="page-11-11"></span>**[RS\_AP\_00111]** The AUTOSAR Adaptive Platform

<span id="page-11-13"></span>**[RS\_AP\_00114]** C++ interface shall be compatible with C++14.

<span id="page-11-3"></span>**[RS\_OSI\_00100]** The Operating System Interface

<span id="page-11-12"></span>**[RS\_OSI\_00103]** The Operating System Interface shall support C++.

<span id="page-11-10"></span>**[RS\_OSI\_00104]** The Operating System Interface shall

<span id="page-11-2"></span>**[RS\_OSI\_00105]** The Operating System Interface shall

<span id="page-11-7"></span>**[RS\_OSI\_00201]** The Operating System shall provide

<span id="page-11-8"></span>**[RS\_OSI\_00202]** The Operating System shall provide

<span id="page-11-5"></span>**[RS\_OSI\_00206]** The Operating System shall provide

<span id="page-11-6"></span>**[RS\_OSI\_00207]** The Operating System shall

<span id="page-11-9"></span>**[RS\_OSI\_00211]** The Operating System shall

<span id="page-11-1"></span>**6.1 Non-applicable requirements**

applications.

<span id="page-11-4"></span>**[RS\_OSI\_00203]** The Operating System should

budgeting.

Management.

**Requirement Description Satisfied by**

PSE51-compliant API.

support the reaction on

shall support source code portability for AUTOSAR Adaptive applications.

provided to processes shall provide a

process-external stimuli from devices.

support the start of Execution

mechanisms for system memory

provide mechanisms for binding processes to CPU cores.

mechanisms for CPU time budgeting.

multi-process support for isolation of

provide the capability to share code and data in an implicit manner.

provide a mechanism to export low-level scheduling and trace information to applications.

of these.

The following table references the features specified in [\[4\]](#page-7-6) and links to the fulfillments

*RS\_AP\_00116, RS\_AP\_00119, RS\_AP\_00120, RS\_AP\_00121, RS\_AP\_00122, RS\_- AP\_00124, RS\_AP\_00125, RS\_AP\_00127, RS\_AP\_00128, RS\_AP\_00129, RS\_AP\_- 00130, RS\_AP\_00132, RS\_AP\_00133, RS\_AP\_00134, RS\_AP\_00135, RS\_AP\_- 00136, RS\_AP\_00137, RS\_AP\_00138, RS\_AP\_00139, RS\_AP\_00140, RS\_AP\_- 00141, RS\_AP\_00142, RS\_AP\_00143, RS\_AP\_00144, RS\_AP\_00145, RS\_AP\_- 00146, RS\_AP\_00147, RS\_AP\_00148, RS\_AP\_00149, RS\_AP\_00150, RS\_AP\_- 00151, RS\_AP\_00152, , RS\_AP\_00153, RS\_AP\_00154, RS\_AP\_00155, RS\_AP\_-*

13 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

*00156, RS\_OSI\_NA, RS\_OSI\_00209)*

<span id="page-13-0"></span>**7 Functional specification**

<span id="page-13-1"></span>**7.1 Functional Cluster Lifecycle**

The real-time [Operating System](#page-6-0) in an embedded automotive ECU offers the foundation for dynamic behavior of the software applications. It manages the scheduling of processes and events, the data exchange and synchronization between different processes and provides features for monitoring and error handling. This chapter describes requirements addressed to the [Operating System](#page-6-0). [Applications](#page-6-5), in particular [Adaptive Applications](#page-6-3) may not have the system rights to fully use or configure

<span id="page-13-5"></span>**[SWS\_OSI\_01040] Start Execution Management as Initial Process.** dThe [Oper](#page-6-0)[ating System](#page-6-0) shall allow starting the [Execution Management](#page-6-4) as the [Initial](#page-6-12)

<span id="page-13-4"></span>**[SWS\_OSI\_01006] Multi-Threading Support** dThe [Operating System](#page-6-0) shall allow running multiple execution contexts (threads) such that the process can execute multi-

On multi-core platforms, multiple threads permitted by [\[SWS\\_OSI\\_01006\]](#page-13-4) may execute concurrently on different cores. All the threads belong to some process, so it is possible that multiple threads in the same process may execute on multiple cores concurrently. Additionally, [Execution Management](#page-6-4) requires the ability to bind a specific [Process](#page-6-10)

<span id="page-13-6"></span>**[SWS\_OSI\_01012] Specification of Core Affinity** dThe [Operating System](#page-6-0) shall

• A main() function as the entry point of the first execution thread of the process.

• A local memory context (address space), providing local, non-shared memory,

• Some level of memory protection, such that incorrect or invalid memory accesses

• Operating System descriptors permitting access to OS managed resources.

<span id="page-13-7"></span>**[SWS\_OSI\_01008] Multi-Process Support** dThe [Operating System](#page-6-0) shall support

14 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

provide mechanisms for binding processes to CPU cores.c*[\(RS\\_OSI\\_00203\)](#page-11-4)*

that includes at least the code, data and heap of the process.

[Process](#page-6-12) of the [AUTOSAR Adaptive Platform](#page-6-2).c*[\(RS\\_OSI\\_00105\)](#page-11-2)*

ple code flows.c*[\(RS\\_OSI\\_00100,](#page-11-3) [RS\\_OSI\\_00203,](#page-11-4) [RS\\_OSI\\_00206\)](#page-11-5)*

to a core as part of resource management [SWS\_EM\_02104].

are detected by the underlying Operating System.

In general, a process provides at least the following:

multiple processes.c*[\(RS\\_OSI\\_00206\)](#page-11-5)*

<span id="page-13-2"></span>**7.1.1 Operating System Overview**

these aspects directly.

<span id="page-13-3"></span>**7.1.2 Process Handling**

<span id="page-14-0"></span>**[SWS\_OSI\_01009] Multi-Process Isolation** dThe [Operating System](#page-6-0) shall isolate each process from one another such that an incorrect or invalid memory access is

<span id="page-14-3"></span>**[SWS\_OSI\_01014] Multi-Process Creation Capability Restriction** dThe [Operat](#page-6-0)[ing System](#page-6-0) shall allow configuring a process to be forbidden from creating other

<span id="page-14-1"></span>**[SWS\_OSI\_01010] Virtual Memory** d[Operating System](#page-6-0) shall execute each pro-

Each process has its own logical address space where the code and data are located. The address may or may not correspond to their underlying physical address space as the process's address space is virtualized. In particular, multiple instances of the same [Executable](#page-6-6) running in different logical address spaces may share the physical address for its code and read-only data, as they are read-only, to save some physical memory. The rewritable data, on the other hand, need to be separate, so they are

Shared objects (also sometimes called DLLs) usually consist of code and data usable from multiple processes simultaneously. When multiple processes use a shared object, code and read-only data of the shared object is usually mapped in each process but present only once in system memory, while shared data may be duplicated immediately

• *Implicit loading*: at build time, an [Executable](#page-6-6) may be linked against a shared object ; later on, at load time, the [Operating System](#page-6-0) and its loading framework enable the mapping and use of the shared object code and data in the process of the application. This is mainly used for space saving and ease of deploying fixes in shared code, but sometimes also for licensing reasons. The process itself does not require any specific capability or knowledge of this shared library existence to

• *Explicit loading*: at run time, the [Process](#page-6-10) requests the [Operating System](#page-6-0) and its loading framework to open and load a shared object on the target, and to let it resolve symbol names and load its code and data. This is usually done for plugin mechanisms where all plugins expose the same shared symbols. The [Exe](#page-6-6)[cutable](#page-6-6) itself has no knowledge of the plugins at link time, and typically uses the dlopen()/dlsym()/dlclose() to enable using the plugin-style loaded shared

<span id="page-14-2"></span>**[SWS\_OSI\_01013] Implicit shared object support** dThe [Operating System](#page-6-0) shall allow the use of Implicit loading of shared objects for [Executables](#page-6-6).c*[\(RS\\_OSI\\_00207,](#page-11-6)*

Note that for safety, security or other reasons, an [Executable](#page-6-6) may be built fully

15 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

statically-linked, and therefore not use the capability to use shared objects.

detected by the [Operating System](#page-6-0).c*[\(RS\\_OSI\\_00206\)](#page-11-5)*

cess in a dedicated address space.c*[\(RS\\_OSI\\_00206\)](#page-11-5)*

processes.c*[\(RS\\_OSI\\_00206\)](#page-11-5)*

mapped to different physical addresses.

or when needed (Copy-on-Write, or CoW).

make use of it.

object.

*[RS\\_OSI\\_00206\)](#page-11-5)*

Shared objects can be used in mainly two ways:

The Operating System Scheduler is designed to keep all system resources busy allowing multiple software control flows to share the CPU cores in an effective manner. The main goals of the scheduling mechanisms may be one or more from the following:

• Maximizing responsiveness by minimizing the time between job activation and

• Maximizing fairness in terms of ensuring appropriate CPU time according with

• Assuring a timelined and ordered activation of jobs according to some policy-

dependent job execution eligibility (e.g. priority, deadline, tardiness, etc).

In real life these goals are often in conflict, implementing the scheduling mechanisms

<span id="page-15-2"></span>**[SWS\_OSI\_01003] Default Scheduling Policies** dThe [AUTOSAR Adaptive Plat](#page-6-2)[form](#page-6-2) [Operating System](#page-6-0) shall support the following scheduling policies defined in the IEEE1003.1 POSIX standard: SCHED\_OTHER, SCHED\_FIFO, SCHED\_RR.c

In order to overcome the above mentioned conflicts and to achieve portability between different platforms, the [AUTOSAR Adaptive Platform](#page-6-2) [Operating System](#page-6-0) pro-

Since the above mentioned default scheduling policies may not guarantee proper execution for all real-time scenarios, the [Adaptive Application](#page-6-3) vendor may provide additional scheduling policies to fulfill any execution requirement. For example, additional non-POSIX scheduling policies like SCHED\_DEADLINE (Earliest Deadline First

POSIX PSE51 provides a means to do time-based periodic processing, using the timer API (e.g. timer\_settime()) along with POSIX signals. However, signals are sometimes discouraged for safety-critical applications, because they disrupt the execution

16 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

vides the following scheduling policies categorized in two groups:

algorithm) could be introduced to satisfy hard real-time requirements.

• Maximizing throughput in terms of amount of work done per time unit.

<span id="page-15-0"></span>**7.1.3 Scheduling Policies**

actual begin of data processing.

priority and workload of each job.

is therefore always a compromise.

• Fair Scheduling Policies

**–** SCHED\_OTHER

**–** SCHED\_FIFO

<span id="page-15-1"></span>**7.1.4 Time Triggered Execution**

flow.

**–** SCHED\_RR

• Real-time Scheduling Policies

*[\(RS\\_OSI\\_00100\)](#page-11-3)*

Using C++, std::future::wait\_until() can be used to realize periodic processing. The TimeSync specification may also be used along with std::future to provide event generation. However, both of these APIs only allow single-shot, relative alarms,

While correct behavior is expected from each application, intentional or unintentional misbehavior must be contained for system stability. Simultaneously, some level of dynamic behavior must be allowed. From a feature perspective, applications can be assembled in groups such that they can follow a similar usage pattern, sharing memory,

<span id="page-16-2"></span>**[SWS\_OSI\_02000] [ResourceGroup](#page-30-3) minimum requirement** dThe [Operating](#page-6-0) [System](#page-6-0) shall support the configuration of at least 8 groups of processes in the sys-

Depending on the [Operating System](#page-6-0), the number of usable [ResourceGroup](#page-30-3)s may vary. Furthermore, when OS-level-virtualized containers are used, some [Operating](#page-6-0) [Systems](#page-6-0) may additionally constrain the number of usable [ResourceGroup](#page-30-3)s, with an

<span id="page-16-3"></span>**[SWS\_OSI\_02001] Memory [ResourceGroup](#page-30-3)s** dThe [Operating System](#page-6-0) shall support a mechanism to define groups of processes that may dynamically allocate memory

• System memory that is used by the [Operating System](#page-6-0) for holding the kernel resources allocated to the process (e.g. thread control block, semaphore, page

• Implicitly loaded shared objects between processes of the same group

17 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

and efficient, low-overhead requires recurring and/or absolute alarms.

The OSI shall support device access as defined in POSIX PSE51.

Therefore, these APIs may be extended in the future.

<span id="page-16-0"></span>**7.1.5 Device Support**

<span id="page-16-1"></span>**7.1.6 Resource control**

CPU time, and in general resources.

tem.c*[\(RS\\_OSI\\_00201,](#page-11-7) [RS\\_OSI\\_00202\)](#page-11-8)*

extreme of just 1 available [ResourceGroup](#page-30-3).

from a configuration-defined limit.c*[\(RS\\_OSI\\_00201\)](#page-11-7)*

• Modifiable Data from the [Executable](#page-6-6)

table entries for MMU mapping, etc)

• Heap

The memory taken in consideration for the limit covers:

• Code and read-only Data from the [Executable](#page-6-6)

• Memory used for thread stack for each thread of the process

• Shared memory between processes of the same group

Because memory accounting may differ between [Operating Systems](#page-6-0), some elements can be considered inside or outside the memory usage limit of the process

• Implicitly loaded shared objects between processes of different groups

<span id="page-17-1"></span>**[SWS\_OSI\_02002] CPU [ResourceGroup](#page-30-3)s** dThe [Operating System](#page-6-0) shall support a mechanism to define groups of processes that may use a maximum configured

Because scheduling is done in very different ways depending on the [Operating](#page-6-0) [System](#page-6-0), the specific algorithm for scheduling as well as limiting the CPU usage is

• Fixed-periodic enablement of processes over a fixed range of time, in a manner

• Processes use time from a quota of time allocated to the group. If no time remains, no thread from the processes in the expired group can be scheduled. Each period, the quota is replenished to allow more time to be used and corre-

• Processes accumulate time usage. Each period or each context switch, time usage accumulated over a certain count of past periods is calculated. Processes of each group that used time over a threshold are disabled, and processes of

Most notably, on some [Operating Systems](#page-6-0), idle time, which by definition is not requested to be used by any process group, may be distributed to any process, including those belonging to a group that is considered to be using time over the defined limit. This is a worthy optimization, but is currently not considered in the specification as a

The startup steps of an [Operating System](#page-6-0) have to be executed in an implementation-specific way. These steps include starting any [Operating System](#page-6-0)related middleware, including device-drivers and services handling low-level middle-

As an important remark, it is expected that [Execution Management](#page-6-4) will be started early on during the system boot, ideally as the first process, in order to allow booting all the required [Processes](#page-6-10). However, depending on the [Operating System](#page-6-0), other system services and supporting middleware may be started before or in parallel. An

18 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

group, in an implementation-specific manner:

• Memory-mapped files

not described here.

requirement.

<span id="page-17-0"></span>**7.2 Startup**

• Shared memory between processes of different groups

amount of CPU time over a defined period of time.c*[\(RS\\_OSI\\_00202\)](#page-11-8)*

Example valid group scheduling schemes include (but not limited to):

each group that used time under a threshold are enabled.

similar to what the ARINC 653 standard defines.

sponding threads to be scheduled again.

ware, as well as starting [Execution Management](#page-6-4).

example may be a filesystem service, if the [Operating System](#page-6-0) has one that is not

Similarly, shutdown steps for an [Operating System](#page-6-0) are implementation-specific. They may include flushing some middleware buffers, shutting down some peripherals,

The [ARTI](#page-6-13) Tracing Interface is used to understand, verify and visualize the timing behavior of the OS. It is used to collect information about tasks and processes of the

The [ARTI](#page-6-13) interface follows the two-level approach of AUTOSAR, where a "task" is a schedulable unit (in POSIX and C++ called "thread"), and a "process" is a mandatory

Process 1

Process 3

Process 5

Process 10

**Figure 7.1: Process - Task/Thread Model**

The OS provides the information of processes and tasks in different ways. It can implement trace buffers that contain kernel internal information, it could provide propritary hooks within the kernel with internal information or it could provide modeled messages

19 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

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

part of its kernel.

<span id="page-18-0"></span>**7.3 Shutdown**

OS.

out of the box.

<span id="page-18-1"></span>**7.4 ARTI Tracing Interface**

These different variants of the OS specific information need to be sent using modeled

For example, for Operating Systems that are using trace buffers with internal information, there could be a separate application. Here such application or daemon is called "OS/ara::log Adapter". The [Figure](#page-19-1) [7.2](#page-19-1) ["Example layout of the OS/ara::log Adapter"](#page-19-1) shows how it integrates in the AUTOSAR framework. The OS/ara::log Adapter reads OS specific trace buffers, translates the information to modeled messages and sends

ara::log

<span id="page-19-1"></span>**Figure 7.2: Example layout of the OS/ara::log Adapter**

Sending the modeled messages can also be delegated to a different functional cluster. This can be helpfull when sending these messages would be the only active part of the

The initial state of existing processes and tasks when the tracing is started is logged using the OsProcessInfo and OsTaskInfo message. This initial state assures that task ids and process ids can be correctly interpreted and can be assigned to executables.

<span id="page-19-0"></span>**[SWS\_OSI\_10100]**{DRAFT} **Log OS tracing started** dWhenever the [Operating](#page-6-7)

• log a modeled message of type [OsProcessInfo](#page-25-3) for each process currently

• log a modeled message of type [OsTaskInfo](#page-26-4) for each task currently available.

While the concepts of process and task are very common in most memory-partitioning OSes, there are still very significant variations on how these concepts are concretely

20 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

[System Interface](#page-6-7) starts the tracing of processes and tasks, it shall

messages to the ara::log API. This can be implemented in different ways.

ara::log API

Log- and Trace

them to the ara::log API.

POSIX/OS

available.

c*[\(RS\\_OSI\\_00211\)](#page-11-9)*

OSI

Application Level (AA)

System Level (FC)

OS/ara::log Adapter

[Operating System Interface](#page-6-7).

AUTOSAR AP R23-11

DLT

Console

File

Trace Tool

ARTI (light weight C API)

ara::log/ARTI API (TraceArti)

implemented. As a consequence, the order of declaration of creation, destruction and modification of each resource logged in the output is voluntarily weakly defined. The only requirement is that the log describes a coherent view of the system. Tooling must

The term [Task](#page-6-14) applies to the object as defined in the AUTOSAR Glossary: "A Task is the smallest schedulable unit managed by the OS. The OS decides when which task

<span id="page-20-2"></span>**Figure 7.3: minimal state machine of a task**

**Waiting** the task is waiting for an event, semaphore, a different thread or different OS

For an OS that does not support or differentiate between Ready state and Waiting state, the [ARTI](#page-6-13) trace events for tracing switches between Ready and Running shall be

<span id="page-20-1"></span>**[SWS\_OSI\_10102]**{DRAFT} **Log Task Schedule Notification** dIf tracing is desired then whenever an OS task is scheduled and is entering the running state, the [Operat](#page-6-7)[ing System Interface](#page-6-7) shall log a modeled message of type [OsTaskSchedule](#page-28-2).c

21 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

mandatory, and [ARTI](#page-6-13) trace events for switching to Waiting state are optional.

be tolerant to the variety of ordering while decoding the information.

The trace events of a task shall follow the state machine in figure [7.3.](#page-20-2)

The minimal state machine for a single task has the states:

**Ready** the task is ready and can be scheduled for running

object. The task can not be scheduled for running.

**Running** the task is being executed

*[\(RS\\_OSI\\_00211\)](#page-11-9)*

The trace points that are related to tasks are:

<span id="page-20-0"></span>**7.4.1 Task Interface**

can run on the CPU of the ECU."

<span id="page-21-1"></span>**[SWS\_OSI\_10103]**{DRAFT} **Log Task Wait Notification** dIf tracing is desired then whenever an OS task enters the wait state, the [Operating System Interface](#page-6-7)

<span id="page-21-2"></span>**[SWS\_OSI\_10104]**{DRAFT} **Log Task Release Notification** dIf tracing is desired then whenever an OS task is released, the [Operating System Interface](#page-6-7) shall log a

<span id="page-21-3"></span>**[SWS\_OSI\_10105]**{DRAFT}**Log Task Preempt Notification** dIf tracing is desired then whenever an OS task is preempted, the [Operating System Interface](#page-6-7) shall log a

<span id="page-21-4"></span>**[SWS\_OSI\_10106]**{DRAFT} **Log Task Exit Notification** dIf tracing is desired then whenever an OS task exits, the [Operating System Interface](#page-6-7) shall log a modeled

<span id="page-21-5"></span>**[SWS\_OSI\_10107]**{DRAFT} **Log Task Creation Notification** dIf tracing is desired then whenever an OS task is created, the [Operating System Interface](#page-6-7) shall log

<span id="page-21-6"></span>**[SWS\_OSI\_10108]**{DRAFT} **Log Task Renaming Notification** dIf tracing is desired then whenever an OS task is renamed, the [Operating System Interface](#page-6-7) shall

The timestamp parameter shall cover the time when the event occured. This assures the most accurate time that is possible. The format of the timestamp is the natural

The term [Process](#page-6-10) applies to the object as defined in the AUTOSAR Glossary: "An executable unit managed by an operating system scheduler that has its own name space and resources (including memory) protected against the use by other processes."

<span id="page-21-7"></span>**[SWS\_OSI\_10110]**{DRAFT} **Log Process Switch Notification** dIf tracing is desired then whenever an OS process is switched, the [Operating System Interface](#page-6-7)

<span id="page-21-8"></span>**[SWS\_OSI\_10111]**{DRAFT} **Log Process Creation Notification** dIf tracing is desired then whenever an OS process is created, the [Operating System Interface](#page-6-7) shall

<span id="page-21-9"></span>**[SWS\_OSI\_10112]**{DRAFT} **Log Process Ending Notification** dIf tracing is desired then whenever an OS process ends, the [Operating System Interface](#page-6-7) shall log

22 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

shall log a modeled message of type [OsProcessSwitch](#page-26-7).c*[\(RS\\_OSI\\_00211\)](#page-11-9)*

log a modeled message of type [OsProcessCreate](#page-24-7).c*[\(RS\\_OSI\\_00211\)](#page-11-9)*

a modeled message of type [OsProcessDestroy](#page-25-4).c*[\(RS\\_OSI\\_00211\)](#page-11-9)*

shall log a modeled message of type [OsTaskWait](#page-28-3).c*[\(RS\\_OSI\\_00211\)](#page-11-9)*

modeled message of type [OsTaskRelease](#page-27-3).c*[\(RS\\_OSI\\_00211\)](#page-11-9)*

modeled message of type [OsTaskPreempt](#page-27-4).c*[\(RS\\_OSI\\_00211\)](#page-11-9)*

a modeled message of type [OsTaskCreate](#page-26-6).c*[\(RS\\_OSI\\_00211\)](#page-11-9)*

log a modeled message of type [OsTaskRename](#page-27-5).c*[\(RS\\_OSI\\_00211\)](#page-11-9)*

message of type [OsTaskTerminate](#page-26-5).c*[\(RS\\_OSI\\_00211\)](#page-11-9)*

The trace points that are related to processes are:

format of the OS.

<span id="page-21-0"></span>**7.4.2 Process Interface**

<span id="page-22-0"></span>**[SWS\_OSI\_10113]**{DRAFT} **Log Process Renaming Notification** dIf tracing is desired then whenever an OS process is renamed, the [Operating System Inter](#page-6-7)[face](#page-6-7) shall log a modeled message of type [OsProcessRename](#page-25-5).c*[\(RS\\_OSI\\_00211\)](#page-11-9)*

The timestamp parameter shall cover the time when the event occured. This assures the most accurate time that is possible. The format of the timestamp is the natural

23 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

format of the OS.

The [AUTOSAR Adaptive Platform](#page-6-2) does not specify a new Operating System for highly performant microcontrollers. Rather, it defines an execution context and pro-

<span id="page-23-3"></span>**[SWS\_OSI\_01001] POSIX PSE51 Interface** dThe OSI shall provide OS functionality with POSIX PSE51 interface, according to the 1003.13-2003 specification.c*[\(RS\\_OSI\\_-](#page-11-3)*

There are several [Operating Systems](#page-6-0) on the market, e.g. Linux, that provide POSIX compliant interfaces. However [Applications](#page-6-5) are required to use a more restricted API to the [Operating Systems](#page-6-0) as compared to the platform services and foundation. In particular, the starting assumption is that an [Adaptive Application](#page-6-3) may use PSE51 as OS interface whereas platform-specific [Application](#page-6-5) may use full

The implementation of platform [Foundation](#page-6-15) and platform services functionality may use non-PSE51 APIs, even OS specific ones. The use of specific APIs will be left open to the implementer of the [AUTOSAR Adaptive Platform](#page-6-2) and is not standardized.

In case of a C program, the applications main source code business logic includes C function calls defined in the POSIX standard. During compilation, the compiler determines which C library from the platforms [Operating System](#page-6-0) provides these C functions and the applications executable must be linked against at runtime. This [Op](#page-6-0)[erating System](#page-6-0) provided C library can implement the POSIX-compliant C function

• The provided C library implements the behavior as part of the library. Then, the execution of this C function causes no further invocation of the [Operating](#page-6-0)

• The provided C library implements the behavior through a suitable system call of the [Operating System](#page-6-0) kernel. In many cases, the function name and behavior of the [Operating System](#page-6-0) kernel system call match very closely to the [Operating System](#page-6-0) provided C library and to the POSIX-specified function definitions. For example, in the case of typical Linux distributions, these functions are provided by glibc library, and by default, the gcc compiler links the glibc

24 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

gramming interface for use by [Adaptive Applications](#page-6-3).

<span id="page-23-1"></span>**8.1 C++ language binding [Operating System](#page-6-0)**

Note that PSE51 requires C99 as specified in the standard.

<span id="page-23-2"></span>**8.1.1 Application Interface C (POSIX PSE51)**

*[00100,](#page-11-3) [RS\\_OSI\\_00104,](#page-11-10) [RS\\_AP\\_00111\)](#page-11-11)*

[System](#page-6-0) with a system call.

library dynamically.

POSIX.

in two ways:

<span id="page-23-0"></span>**8 API Specification**

<span id="page-24-5"></span>**[SWS\_OSI\_01015] Availability of environment variables** dThe POSIX function getenv() should return valid values as soon as non-[Operating System](#page-6-0)-provided functionality can be called, and specifically from within C++ static initializer code.c*[\(RS\\_-](#page-11-12)*

<span id="page-24-4"></span>**[SWS\_OSI\_01002] Use of C++ Language** dThe OSI shall provide OS functionality with C++11 Standard Library for [Applications](#page-6-5) written in C++.c*[\(RS\\_OSI\\_00100,](#page-11-3) [RS\\_-](#page-11-12)*

In case of a C++ program, application software components source code can include function calls defined in the C++11 Standard and its Standard C++ Library. The C++ Standards defines C++ Standard Library (http://en.cppreference.com/w/cpp), and it includes Thread support library, Input/output library and others that provide most of PSE51 functionalites through these C++ interfaces. Some PSE51 functions, such as setting thread scheduling policies, are not available yet through these C++ Standard Library and C++ applications need to use PSE51 C interface in conjunction with these

In case of Linux and the gcc C++ compiler (g++), the compiler links the libstdc++ library, which provides the defined Standard C++ library functions. The libstdc++ library itself depends on the glibc library, i.e., the libstdc++ implementation includes

There are no additional data types specific to the [AUTOSAR Adaptive Platform](#page-6-2) defined in this document. Please refer to the SWS\_AdaptiveCore document for base

5

25 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

*[OSI\\_00103\)](#page-11-12)*

C++ libraries.

function calls to the glibc library.

<span id="page-24-2"></span>**8.3 API Reference**

*Dlt-Message* OsProcessCreate

*MessageId* 0x8000e000

*MessageType*

*Info*

<span id="page-24-1"></span>**8.2 API Common Data Types**

<span id="page-24-3"></span>**8.4 Log and Trace Messages**

[AUTOSAR Adaptive Platform](#page-6-2) definitions.

*Description* Notify the tracer about the creation of a process.

<span id="page-24-7"></span>DLT\_TRACE\_STATE

<span id="page-24-6"></span>**[SWS\_OSI\_02003]**{DRAFT} **LogMessage OsProcessCreate** d

<span id="page-24-0"></span>**8.1.2 Application Interface C++11**

*[OSI\\_00103,](#page-11-12) [RS\\_AP\\_00111,](#page-11-11) [RS\\_AP\\_00114\)](#page-11-13)*

uint32 NoUnit

4 *Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

26 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

TimeStamp Time when the event occurred. uint64 NoUnit ProcessId Id of the process. uint32 NoUnit ProcessName New name of the process. Utf8BaseType NoUnit

ProcessId Id of the process. uint32 NoUnit ParentId Id of the parent process. uint32 NoUnit

TimeStamp Time when the event occurred. uint64 NoUnit CoreId Id of the core. uint32 NoUnit ProcessId Id of the process that is being destroyed. uint32 NoUnit

TimeStamp Time when the event occurred. uint64 NoUnit CoreId Id of the core. uint32 NoUnit ProcessId Id of the process that is being created. uint32 NoUnit

created. If there is no parent process then it is identical to the

<span id="page-25-0"></span>**[SWS\_OSI\_02004]**{DRAFT} **LogMessage OsProcessDestroy** d

<span id="page-25-1"></span>**[SWS\_OSI\_02005]**{DRAFT} **LogMessage OsProcessInfo** d

<span id="page-25-2"></span>**[SWS\_OSI\_02006]**{DRAFT} **LogMessage OsProcessRename** d

ParentId Id of the parent process that is the parent of the process

process beeing created.

*Description* Notify the tracer about the destruction of a process.

<span id="page-25-4"></span>DLT\_TRACE\_STATE

*Description* Provide information of an existing process

<span id="page-25-3"></span>DLT\_TRACE\_STATE

c*[\(RS\\_OSI\\_00211\)](#page-11-9)*

*MessageType*

c*[\(RS\\_OSI\\_00211\)](#page-11-9)*

*MessageType*

*MessageType*

c*[\(RS\\_OSI\\_00211\)](#page-11-9)*

*Info*

c*[\(RS\\_OSI\\_00211\)](#page-11-9)*

*Dlt-Message* OsProcessRename

*MessageId* 0x8000e003

*Description* Provide a name for a process.

<span id="page-25-5"></span>DLT\_TRACE\_STATE

*Info*

*Dlt-Message* OsProcessInfo

*MessageId* 0x8000e002

*Info*

*Dlt-Message* OsProcessDestroy

*MessageId* 0x8000e001

<span id="page-26-0"></span>**[SWS\_OSI\_02007]**{DRAFT} **LogMessage OsProcessSwitch** d

<span id="page-26-1"></span>**[SWS\_OSI\_02008]**{DRAFT} **LogMessage OsTaskCreate** d

<span id="page-26-2"></span>**[SWS\_OSI\_02009]**{DRAFT} **LogMessage OsTaskTerminate** d

<span id="page-26-3"></span>**[SWS\_OSI\_02010]**{DRAFT} **LogMessage OsTaskInfo** d

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

5

27 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

TimeStamp Time when the event occurred. uint64 NoUnit CoreId Id of the core. uint32 NoUnit TaskId Id of the task that exits. uint32 NoUnit

TimeStamp Time when the event occurred. uint64 NoUnit CoreId Id of the core. uint32 NoUnit ProcessId Id of process the task is in. uint32 NoUnit TaskId Id of the task that is created. uint32 NoUnit

TimeStamp Time when the event occurred. uint64 NoUnit CoreId Id of the core. uint32 NoUnit NextProcessId Id of the process. uint32 NoUnit

*Description* Notify the tracer about the switch of a process.

<span id="page-26-7"></span>DLT\_TRACE\_STATE

*Description* Notify the tracer about the creation of a task.

<span id="page-26-6"></span>DLT\_TRACE\_STATE

*Description* Notify the tracer about the exit of a task.

<span id="page-26-5"></span>DLT\_TRACE\_STATE

*Description* Provide information of an existing task

<span id="page-26-4"></span>DLT\_TRACE\_STATE

*Dlt-Message* OsProcessSwitch

*MessageId* 0x8000e004

*MessageType*

c*[\(RS\\_OSI\\_00211\)](#page-11-9)*

*MessageType*

c*[\(RS\\_OSI\\_00211\)](#page-11-9)*

*MessageType*

c*[\(RS\\_OSI\\_00211\)](#page-11-9)*

*MessageType*

*Info*

*Dlt-Message* OsTaskInfo

*MessageId* 0x8000e007

*Info*

*Dlt-Message* OsTaskTerminate

*MessageId* 0x8000e006

*Info*

*Dlt-Message* OsTaskCreate

*MessageId* 0x8000e005

*Info*

uint32 NoUnit

4 *Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

28 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

TimeStamp Time when the event occurred. uint64 NoUnit TaskId Id of the task. uint32 NoUnit TaskName New name of the task. Utf8BaseType NoUnit

TimeStamp Time when the event occurred. uint64 NoUnit CoreId Id of the core. uint32 NoUnit TaskId Id of the task that is leaving the wait state. uint32 NoUnit

TimeStamp Time when the event occurred. uint64 NoUnit CoreId Id of the core. uint32 NoUnit

TaskId Id of the task. uint32 NoUnit ProcessId Id of the parent process. uint32 NoUnit TaskName New name of the task. Utf8BaseType NoUnit

<span id="page-27-0"></span>**[SWS\_OSI\_02011]**{DRAFT} **LogMessage OsTaskPreempt** d

*Description* Notify the tracer that a task is leaving running state

TaskId Id of the task that is leaving the running state and enters the

*Description* Notify the tracer that a task is leaving the wait state

<span id="page-27-3"></span>DLT\_TRACE\_STATE

<span id="page-27-1"></span>**[SWS\_OSI\_02012]**{DRAFT} **LogMessage OsTaskRelease** d

<span id="page-27-2"></span>**[SWS\_OSI\_02013]**{DRAFT} **LogMessage OsTaskRename** d

<span id="page-27-4"></span>DLT\_TRACE\_STATE

ready state.

c*[\(RS\\_OSI\\_00211\)](#page-11-9)*

*MessageType*

c*[\(RS\\_OSI\\_00211\)](#page-11-9)*

*MessageType*

c*[\(RS\\_OSI\\_00211\)](#page-11-9)*

*MessageType*

c*[\(RS\\_OSI\\_00211\)](#page-11-9)*

*Info*

*Dlt-Message* OsTaskRename

*MessageId* 0x8000e00a

*Description* Provide a name for a task.

<span id="page-27-5"></span>DLT\_TRACE\_STATE

*Info*

*Dlt-Message* OsTaskRelease

*MessageId* 0x8000e009

*Info*

*Dlt-Message* OsTaskPreempt

*MessageId* 0x8000e008

<span id="page-28-0"></span>**[SWS\_OSI\_02014]**{DRAFT} **LogMessage OsTaskSchedule** d

<span id="page-28-1"></span>**[SWS\_OSI\_02015]**{DRAFT} **LogMessage OsTaskWait** d

*Description* Notify the tracer that a task is entering the wait state.

<span id="page-28-3"></span>DLT\_TRACE\_STATE

*Description* Notify the tracer about that the task is scheduled and is entering the running state.

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

29 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

TimeStamp Time when the event occurred. uint64 NoUnit CoreId Id of the core. uint32 NoUnit TaskId Id of the task that is entering the wait state. uint32 NoUnit

TimeStamp Time when the event occurred. uint64 NoUnit CoreId Id of the core. uint32 NoUnit NextTaskId Id of the task that starts running. uint32 NoUnit

*Dlt-Message* OsTaskSchedule

<span id="page-28-2"></span>DLT\_TRACE\_STATE

*MessageId* 0x8000e00b

*MessageType*

c*[\(RS\\_OSI\\_00211\)](#page-11-9)*

*MessageType*

c*[\(RS\\_OSI\\_00211\)](#page-11-9)*

*Info*

*Dlt-Message* OsTaskWait

*MessageId* 0x8000e00c

*Info*

[Operating System](#page-6-0) does not define any [AUTOSAR Adaptive Platform](#page-6-2) Service

[Operating System](#page-6-0) does not define any [AUTOSAR Adaptive Platform](#page-6-2) Service

[Operating System](#page-6-0) does not define any [AUTOSAR Adaptive Platform](#page-6-2) Service

[Operating System](#page-6-0) does not require any [AUTOSAR Adaptive Platform](#page-6-2) Service

[Operating System](#page-6-0) provides error reporting through its C/C++ Application Interface.

30 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

<span id="page-29-0"></span>**9 Service Interfaces**

<span id="page-29-1"></span>**9.1 Type definitions**

Interface type definitions.

<span id="page-29-2"></span>**9.2 Provided Service Interfaces**

<span id="page-29-3"></span>**9.3 Required Service Interfaces**

<span id="page-29-4"></span>**9.4 Application Errors**

Interface.

Interface.

Interface.

<span id="page-30-0"></span>**A Appendix**

meta-model semantics.

*Class* **ResourceGroup**

<span id="page-30-3"></span>Implementation

*Aggregated by* OsModuleInstantiation.resourceGroup

APIs to implement their functionality.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

memUsage PositiveInteger 0..1 attr Memory limit in bytes.

*Attribute Type Mult. Kind Note*

<span id="page-30-1"></span>**A.1 Mentioned Manifest Elements**

This section contains the Manifest Elements mentioned in this documentation. It also contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained directly in the scope of describing specific

*Note* This meta-class represents a resource group that limits the resource usage of a collection of processes.

**Table A.1: ResourceGroup**

Other [Functional Clusters](#page-6-8) use the standard C/C++ as well as POSIX APIs to provide their public APIs. They may additionally use [Operating System](#page-6-0)-specific

31 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

capacity on the machine.

cpuUsage PositiveInteger 0..1 attr CPU resource limit in percentage of the total CPU

<span id="page-30-2"></span>**A.2 Interfaces to other Functional Clusters (informative)**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::AdaptiveModule

<span id="page-31-0"></span>**B History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**according to AUTOSAR Release R23-11**

<span id="page-31-2"></span>**B.1.1 Added Specification Items in R23-11**

[\[SWS\\_OSI\\_02003\]](#page-24-6) LogMessage OsProcessCreate [\[SWS\\_OSI\\_02004\]](#page-25-0) LogMessage OsProcessDestroy [\[SWS\\_OSI\\_02005\]](#page-25-1) LogMessage OsProcessInfo [\[SWS\\_OSI\\_02006\]](#page-25-2) LogMessage OsProcessRename [\[SWS\\_OSI\\_02007\]](#page-26-0) LogMessage OsProcessSwitch [\[SWS\\_OSI\\_02008\]](#page-26-1) LogMessage OsTaskCreate [\[SWS\\_OSI\\_02009\]](#page-26-2) LogMessage OsTaskTerminate

[\[SWS\\_OSI\\_02010\]](#page-26-3) LogMessage OsTaskInfo [\[SWS\\_OSI\\_02011\]](#page-27-0) LogMessage OsTaskPreempt [\[SWS\\_OSI\\_02012\]](#page-27-1) LogMessage OsTaskRelease [\[SWS\\_OSI\\_02013\]](#page-27-2) LogMessage OsTaskRename [\[SWS\\_OSI\\_02014\]](#page-28-0) LogMessage OsTaskSchedule [\[SWS\\_OSI\\_02015\]](#page-28-1) LogMessage OsTaskWait [\[SWS\\_OSI\\_10100\]](#page-19-0) Log OS tracing started

[\[SWS\\_OSI\\_10102\]](#page-20-1) Log Task Schedule Notification [\[SWS\\_OSI\\_10103\]](#page-21-1) Log Task Wait Notification [\[SWS\\_OSI\\_10104\]](#page-21-2) Log Task Release Notification [\[SWS\\_OSI\\_10105\]](#page-21-3) Log Task Preempt Notification [\[SWS\\_OSI\\_10106\]](#page-21-4) Log Task Exit Notification [\[SWS\\_OSI\\_10107\]](#page-21-5) Log Task Creation Notification [\[SWS\\_OSI\\_10108\]](#page-21-6) Log Task Renaming Notification [\[SWS\\_OSI\\_10110\]](#page-21-7) Log Process Switch Notification [\[SWS\\_OSI\\_10111\]](#page-21-8) Log Process Creation Notification [\[SWS\\_OSI\\_10112\]](#page-21-9) Log Process Ending Notification [\[SWS\\_OSI\\_10113\]](#page-22-0) Log Process Renaming Notification

**Number Heading**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-31-1"></span>**B.1 Constraint and Specification Item History of this document**

**Table B.1: Added Specification Items in R23-11**

32 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

<span id="page-32-0"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-32-1"></span>**B.1.3 Deleted Specification Items in R23-11**

<span id="page-32-3"></span>**B.2.1 Added Advisories in R22-11**

<span id="page-32-4"></span>**B.2.2 Changed Advisories in R22-11**

<span id="page-32-5"></span>**B.2.3 Deleted Advisories in R22-11**

<span id="page-32-6"></span>**B.2.4 Added Specification Items in R22-11**

<span id="page-32-7"></span>**B.2.5 Changed Specification Items in R22-11**

<span id="page-32-8"></span>**B.2.6 Deleted Specification Items in R22-11**

<span id="page-32-2"></span>**B.2 Constraint and Specification Item History of this document**

33 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

**according to AUTOSAR Release R22-11**

none

none

none

none

none

none

none

none

<span id="page-33-0"></span>**B.2.7 Added Constraints in R22-11**

<span id="page-33-1"></span>**B.2.8 Changed Constraints in R22-11**

<span id="page-33-2"></span>**B.2.9 Deleted Constraints in R22-11**

<span id="page-33-3"></span>**B.3 Constraint and Specification Item History of this document**

<span id="page-33-4"></span>**B.4 Constraint and Specification Item History of this document**

34 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

**according to AUTOSAR Release R21-11**

**according to AUTOSAR Release R19-11**

<span id="page-33-5"></span>**B.4.1 Added Specification Items in R19-11**

<span id="page-33-6"></span>**B.4.2 Changed Specification Items in R19-11**

<span id="page-33-7"></span>**B.4.3 Deleted Specification Items in R19-11**

<span id="page-33-8"></span>**B.4.4 Added Constraints in R19-11**

none

none

none

none

none

none

none

none

<span id="page-34-0"></span>**B.4.5 Changed Constraints in R19-11**

<span id="page-34-1"></span>**B.4.6 Deleted Constraints in R19-11**

35 of 35 Document ID 719: AUTOSAR\_AP\_SWS\_OperatingSystemInterface

none

none