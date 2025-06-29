• Added description of startup and

• Document template upgrade. • Changed Document Status from

• Clarified that PSE51 following POSIX-1003.1-2003 is the currently-targeted version.

• Added Shared object support

• Minor changes in tracing, clean up

• Minor changes, document clean up

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

• Clarified that [Operating System](#page-5-0) must allow calling getenv() from C++

shutdown of OSI.

Final to published.

• Add Resource Control

• Minor changes

• Initial release

— AUTOSAR CONFIDENTIAL —

constructors.

**Document Title** Specification of Operating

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

1 of 21

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 719

System Interface

**Document Change History**

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 21

writing from the publisher.

[1 Introduction and Functional Overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-1) 6

[3 Related Documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-7-0) 8

[5 Dependencies to Functional Clusters](#page-8-0) 9

[6 Requirements Tracability](#page-9-0) 10

[7 Functional specification](#page-11-0) 12

[8 API Specification](#page-17-0) 18

[9 Service Interfaces](#page-19-0) 20

[A Appendix](#page-20-0) 21

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

[A.1 Mentioned Manifest Elements](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . 21 [A.2 Interfaces to other Functional Clusters \(informative\)](#page-20-2) . . . . . . . . . . . 21

[9.1 Type definitions](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [9.2 Provided Service Interfaces](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . 20 [9.3 Required Service Interfaces](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . 20 [9.4 Application Errors](#page-19-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[8.1 C++ language binding](#page-17-1) Operating System . . . . . . . . . . . . . . . 18

[8.1.1 Application Interface C \(POSIX PSE51\)](#page-17-2) . . . . . . . . . . . . 18 [8.1.2 Application Interface C++11](#page-18-0) . . . . . . . . . . . . . . . . . . 19 [8.2 API Common Data Types](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.3 API Reference](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

[3.1 Input Documents & Related Standards and Norms](#page-6-1) . . . . . . . . . . . 7 [3.2 Further applicable specification](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 Known Limitations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[5.1 Protocol layer dependencies](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . 9

[6.1 Non-applicable requirements](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . 11

[7.1 Functional Cluster Lifecycle](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.1.1 Operating System Overview](#page-11-2) . . . . . . . . . . . . . . . . . . 12 [7.1.2 Process Handling](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.1.3 Scheduling Policies](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.4 Time Triggered Execution](#page-13-1) . . . . . . . . . . . . . . . . . . . . 14 [7.1.5 Device Support](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.6 Resource control](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2 Startup](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.3 Shutdown](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

**Table of Contents**

3 of 21

[A.3 Specification Item History of this document compared to AUTOSAR](#page-20-3)

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

4 of 21

[R19-03.](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [A.3.1 Added Traceables in R19-11](#page-20-4) . . . . . . . . . . . . . . . . . . 21 [A.3.2 Changed Traceables in R19-11](#page-20-5) . . . . . . . . . . . . . . . . . 21 [A.3.3 Deleted Traceables in R19-11](#page-20-6) . . . . . . . . . . . . . . . . . 21

<span id="page-4-0"></span>**1 Introduction and Functional Overview**

the [AUTOSAR Adaptive Platform](#page-5-2).

interface for use by Adaptive Applications.

5 of 21

This document is the software specification of the Operating System Interface within

[AUTOSAR Adaptive Platform](#page-5-2) does not specify a new Operating System for highly performant microcontrollers. Rather, it defines an execution context and programming

Note that this Operating System Interface (OSI) specification contains application interfaces that are part of ARA, the standard application interface of [Adaptive Ap](#page-5-3)[plication](#page-5-3). The OS itself may very well provide other interfaces, such as creating processes, that are required by [Execution Management](#page-5-4) to start an [Application](#page-5-5). However, the interfaces providing such functionality, among others, are not available

The OSI provides both C and C++ interfaces. In case of a C program, the application's main source code business logic include C function calls defined in the POSIX standard, namely PSE51 defined in IEEE1003.13 [\[1\]](#page-6-3). During compilation, the compiler determines which C library from the platform's operating system provides these C functions and the application's [Executable](#page-5-6) must be linked against at runtime. In case of a C++ program, application software component's source code includes function calls

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

as part of ARA and it is defined to be platform implementation dependent.

defined in the C++ Standard and its Standard C++ Library.

<span id="page-5-1"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to the Operating

<span id="page-5-7"></span>Operating System Interface A [Functional Cluster](#page-5-8) within the [Adaptive Platform](#page-5-9)

<span id="page-5-4"></span><span id="page-5-3"></span>Execution Management A [Functional Cluster](#page-5-8) within the [Adaptive Platform](#page-5-9)

<span id="page-5-0"></span>Operating System Software responsible for managing [Processes](#page-5-10) on a [Machine](#page-5-11)

<span id="page-5-12"></span>Initial Process A process with management rights, e.g. to determine exit status,

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

and for providing an interface to hardware resources.

for all processes within the [AUTOSAR Adaptive Platform](#page-5-2).

System Interface that are not included in the [\[2\]](#page-6-4) AUTOSAR Glossary.

[Foundation](#page-5-9)

[Foundation](#page-5-9)

OSI [Operating System Interface](#page-5-7)

<span id="page-5-9"></span><span id="page-5-2"></span>AUTOSAR Adaptive Platform see [\[2\]](#page-6-4) AUTOSAR Glossary Adaptive Platform Foundation see [\[2\]](#page-6-4) AUTOSAR Glossary Adaptive Application see [\[2\]](#page-6-4) AUTOSAR Glossary

<span id="page-5-5"></span>Application see [\[2\]](#page-6-4) AUTOSAR Glossary

<span id="page-5-10"></span>Process see [\[2\]](#page-6-4) AUTOSAR Glossary

<span id="page-5-13"></span><span id="page-5-11"></span><span id="page-5-8"></span><span id="page-5-6"></span>Foundation see [\[2\]](#page-6-4) AUTOSAR Glossary Machine see [\[2\]](#page-6-4) AUTOSAR Glossary Process see [\[2\]](#page-6-4) AUTOSAR Glossary Executable see [\[2\]](#page-6-4) AUTOSAR Glossary Functional Cluster see [\[2\]](#page-6-4) AUTOSAR Glossary

6 of 21

<span id="page-6-0"></span>**3 Related Documentation**

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_General

<span id="page-6-5"></span>[3] General Specification of Adaptive Platform

<span id="page-6-2"></span>**3.2 Further applicable specification**

<span id="page-6-6"></span>[4] Requirements on Operating System Interface AUTOSAR\_RS\_OperatingSystemInterface

<span id="page-6-4"></span>[2] Glossary

[terface](#page-5-7).

7 of 21

<span id="page-6-1"></span>**3.1 Input Documents & Related Standards and Norms**

Profile (AEP)-POSIX Realtime and Embedded Application Support <https://standards.ieee.org/findstds/standard/1003.13-2003.html>

<span id="page-6-3"></span>[1] IEEE Standard for Information Technology- Standardized Application Environment

AUTOSAR provides a general specification [\[3\]](#page-6-5) which is also applicable for [Operat](#page-5-7)[ing System Interface](#page-5-7). The specification SWS General shall be considered as additional and required specification for implementation of [Operating System In-](#page-5-7)

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

<span id="page-7-0"></span>**4 Constraints and assumptions**

This chapter lists known limitations of this software specification. The intent is to not only provide a specification of the current state of the [Operating System](#page-5-0) interface but also an indication how the [AUTOSAR Adaptive Platform](#page-5-2) will evolve in future

The following functionality is mentioned within this document but is not fully specified

• The currently known limitations are the requirements which are listed within

• There is currently no sufficient API providing periodic time-based processing to

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

fulfill [\[RS\\_OSI\\_00102\]](#page-10-1). This will be defined in a future release.

<span id="page-7-1"></span>**4.1 Known Limitations**

releases.

8 of 21

in this release:

Chapter [6.1.](#page-10-0)

<span id="page-8-0"></span>**5 Dependencies to Functional Clusters**

<span id="page-8-1"></span>**5.1 Protocol layer dependencies**

TCP/IP) may be introduced in the future.

9 of 21

There are no dependencies to other [AUTOSAR Adaptive Platform](#page-5-2) standard modules. Any underlying modules required by OS such as bootloader, BSP (Board Support Package), HAL (Hardware Abstraction Layer), BIOS (Basic Input/Output System), and

There are no protocol layer dependencies, although low-level protocol support (e.g.

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

etc., are specific to the [Operating System](#page-5-0) and voluntarily not standardized.

<span id="page-9-0"></span>**6 Requirements Tracability**

of these.

10 of 21

The following table references the features specified in [\[4\]](#page-6-6) and links to the fulfillments

**Feature Description Satisfied by**

source code portability for AUTOSAR Adaptive

<span id="page-9-25"></span><span id="page-9-6"></span><span id="page-9-5"></span><span id="page-9-4"></span><span id="page-9-3"></span><span id="page-9-2"></span><span id="page-9-1"></span>**[RS\_AP\_00113]** No description [\[SWS\\_OSI\\_NA\]](#page-10-2) **[RS\_AP\_00114]** C++ interface shall be compatible with C++11. [\[SWS\\_OSI\\_01002\]](#page-18-3) **[RS\_AP\_00115]** Namespaces. [\[SWS\\_OSI\\_NA\]](#page-10-2) **[RS\_AP\_00116]** Header file name. [\[SWS\\_OSI\\_NA\]](#page-10-2) **[RS\_AP\_00119]** Return values / application errors. [\[SWS\\_OSI\\_NA\]](#page-10-2) **[RS\_AP\_00120]** Method and Function names. [\[SWS\\_OSI\\_NA\]](#page-10-2) **[RS\_AP\_00121]** Parameter names. [\[SWS\\_OSI\\_NA\]](#page-10-2) **[RS\_AP\_00122]** Type names. [\[SWS\\_OSI\\_NA\]](#page-10-2) **[RS\_AP\_00124]** Variable names. [\[SWS\\_OSI\\_NA\]](#page-10-2) **[RS\_AP\_00125]** Enumerator and constant names. [\[SWS\\_OSI\\_NA\]](#page-10-2) **[RS\_AP\_00127]** Usage of ara::core types. [\[SWS\\_OSI\\_NA\]](#page-10-2) **[RS\_AP\_00128]** Error reporting. [\[SWS\\_OSI\\_NA\]](#page-10-2)

designed to allow implementation without dynamic

<span id="page-9-22"></span>**[RS\_AP\_00131]** No description [\[SWS\\_OSI\\_01001\]](#page-17-3)

<span id="page-9-18"></span><span id="page-9-17"></span><span id="page-9-16"></span><span id="page-9-15"></span><span id="page-9-14"></span>**[RS\_AP\_00132]** noexcept behavior of API functions [\[SWS\\_OSI\\_NA\]](#page-10-2) **[RS\_AP\_00133]** noexcept behavior of move and swap operations [\[SWS\\_OSI\\_NA\]](#page-10-2) **[RS\_AP\_00134]** noexcept behavior of class destructors [\[SWS\\_OSI\\_NA\]](#page-10-2) **[RS\_AP\_00135]** Avoidance of shared ownership. [\[SWS\\_OSI\\_NA\]](#page-10-2) **[RS\_AP\_00136]** Usage of string types. [\[SWS\\_OSI\\_NA\]](#page-10-2) **[RS\_AP\_00137]** Connecting run-time interface with model. [\[SWS\\_OSI\\_NA\]](#page-10-2) **[RS\_AP\_00138]** Return type of asynchronous function calls. [\[SWS\\_OSI\\_NA\]](#page-10-2) **[RS\_AP\_00139]** Return type of synchronous function calls. [\[SWS\\_OSI\\_NA\]](#page-10-2)

processes shall provide a PSE51-compliant API.

— AUTOSAR CONFIDENTIAL —

<span id="page-9-24"></span>**[RS\_AP\_00111]** The AUTOSAR Adaptive Platform shall support

<span id="page-9-12"></span><span id="page-9-11"></span><span id="page-9-10"></span><span id="page-9-9"></span><span id="page-9-8"></span><span id="page-9-7"></span>**[RS\_AP\_00129]** Public types defined by functional clusters shall be

<span id="page-9-13"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform shall represent a rich

and modern programming environment.

memory allocation.

<span id="page-9-23"></span><span id="page-9-21"></span><span id="page-9-20"></span><span id="page-9-19"></span>**[RS\_OSI\_00100]** The Operating System Interface provided to

applications.

AUTOSAR AP R19-11

[\[SWS\\_OSI\\_01001\]](#page-17-3) [\[SWS\\_OSI\\_01002\]](#page-18-3)

[\[SWS\\_OSI\\_NA\]](#page-10-2)

[\[SWS\\_OSI\\_NA\]](#page-10-2)

[\[SWS\\_OSI\\_01002\]](#page-18-3) [\[SWS\\_OSI\\_01003\]](#page-13-2) [\[SWS\\_OSI\\_01006\]](#page-11-4) [\[SWS\\_OSI\\_01008\]](#page-11-5) [\[SWS\\_OSI\\_01009\]](#page-11-6) [\[SWS\\_OSI\\_01010\]](#page-12-0) [\[SWS\\_OSI\\_01012\]](#page-11-7) [\[SWS\\_OSI\\_01013\]](#page-12-1) [\[SWS\\_OSI\\_01014\]](#page-12-2) [\[SWS\\_OSI\\_01040\]](#page-11-8) [\[SWS\\_OSI\\_02000\]](#page-14-2) [\[SWS\\_OSI\\_02001\]](#page-14-3) [\[SWS\\_OSI\\_02002\]](#page-15-1)

[\[SWS\\_OSI\\_01001\]](#page-17-3) [\[SWS\\_OSI\\_01002\]](#page-18-3) [\[SWS\\_OSI\\_01003\]](#page-13-2) [\[SWS\\_OSI\\_01006\]](#page-11-4)

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

<span id="page-10-1"></span>**[RS\_OSI\_00102]** The Operating System Interface shall support time-triggered execution.

<span id="page-10-12"></span>**[RS\_OSI\_00104]** The Operating System Interface shall support the

<span id="page-10-5"></span>**[RS\_OSI\_00105]** The Operating System Interface shall support the

<span id="page-10-9"></span>**[RS\_OSI\_00201]** The Operating System shall provide mechanisms for system memory budgeting.

<span id="page-10-10"></span>**[RS\_OSI\_00202]** The Operating System shall provide mechanisms for CPU time budgeting.

<span id="page-10-3"></span>**[RS\_OSI\_00204]** The Operating System shall support authorized

<span id="page-10-7"></span>**[RS\_OSI\_00206]** The Operating System shall provide multi-process

<span id="page-10-8"></span>**[RS\_OSI\_00207]** The [Operating System](#page-5-0) shall provide the

<span id="page-10-4"></span>**[RS\_OSI\_00208]** The [Operating System](#page-5-0) shall only allow

manner.

<span id="page-10-0"></span>**6.1 Non-applicable requirements**

*[00139\)](#page-9-21)*

11 of 21

<span id="page-10-6"></span>**[RS\_OSI\_00203]** The Operating System should provide

start of [Execution Management](#page-5-4).

entities which are allowed to do so.

support for isolation of applications.

<span id="page-10-13"></span>**[RS\_OSI\_00103]** The Operating System Interface shall support C++. [\[SWS\\_OSI\\_01002\]](#page-18-3)

reaction on process-external stimuli from devices.

mechanisms for binding processes to CPU cores.

operating system object access for the software

capability to share code and data in an implicit

<span id="page-10-11"></span>**[RS\_SEC\_05006]** No description [\[SWS\\_OSI\\_02001\]](#page-14-3)

<span id="page-10-2"></span>**[SWS\_OSI\_NA]**{DRAFT} dThese requirements are not applicable as they are not within the scope of this release.c*[\(RS\\_OSI\\_00102,](#page-10-1) [RS\\_OSI\\_00204,](#page-10-3) [RS\\_OSI\\_00208,](#page-10-4) [RS\\_AP\\_00113,](#page-9-1) [RS\\_AP\\_00115,](#page-9-2) [RS\\_AP\\_00116,](#page-9-3) [RS\\_AP\\_00119,](#page-9-4) [RS\\_AP\\_00120,](#page-9-5) [RS\\_-](#page-9-6) [AP\\_00121,](#page-9-6) [RS\\_AP\\_00122,](#page-9-7) [RS\\_AP\\_00124,](#page-9-8) [RS\\_AP\\_00125,](#page-9-9) [RS\\_AP\\_00127,](#page-9-10) [RS\\_-](#page-9-11) [AP\\_00128,](#page-9-11) [RS\\_AP\\_00129,](#page-9-12) [RS\\_AP\\_00130,](#page-9-13) [RS\\_AP\\_00132,](#page-9-14) [RS\\_AP\\_00133,](#page-9-15) [RS\\_-](#page-9-16) [AP\\_00134,](#page-9-16) [RS\\_AP\\_00135,](#page-9-17) [RS\\_AP\\_00136,](#page-9-18) [RS\\_AP\\_00137,](#page-9-19) [RS\\_AP\\_00138,](#page-9-20) [RS\\_AP\\_-](#page-9-21)*

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

processes to access required functionality.

AUTOSAR AP R19-11

[\[SWS\\_OSI\\_NA\]](#page-10-2)

[\[SWS\\_OSI\\_01015\]](#page-17-4)

[\[SWS\\_OSI\\_01001\]](#page-17-3)

[\[SWS\\_OSI\\_01040\]](#page-11-8)

[\[SWS\\_OSI\\_02000\]](#page-14-2) [\[SWS\\_OSI\\_02001\]](#page-14-3)

[\[SWS\\_OSI\\_02000\]](#page-14-2) [\[SWS\\_OSI\\_02002\]](#page-15-1)

[\[SWS\\_OSI\\_01006\]](#page-11-4) [\[SWS\\_OSI\\_01012\]](#page-11-7)

[\[SWS\\_OSI\\_01006\]](#page-11-4) [\[SWS\\_OSI\\_01008\]](#page-11-5) [\[SWS\\_OSI\\_01009\]](#page-11-6) [\[SWS\\_OSI\\_01010\]](#page-12-0) [\[SWS\\_OSI\\_01013\]](#page-12-1) [\[SWS\\_OSI\\_01014\]](#page-12-2)

[\[SWS\\_OSI\\_01013\]](#page-12-1)

[\[SWS\\_OSI\\_NA\]](#page-10-2)

[\[SWS\\_OSI\\_NA\]](#page-10-2)

<span id="page-11-0"></span>**7 Functional specification**

<span id="page-11-1"></span>**7.1 Functional Cluster Lifecycle**

The real-time [Operating System](#page-5-0) in an embedded automotive ECU offers the foundation for dynamic behavior of the software applications. It manages the scheduling of processes and events, the data exchange and synchronization between different processes and provides features for monitoring and error handling. This chapter describes requirements addressed to the [Operating System](#page-5-0). [Applications](#page-5-5), in particular [Adaptive Applications](#page-5-3) may not have the system rights to fully use or configure

<span id="page-11-8"></span>**[SWS\_OSI\_01040] Start Execution Management as Initial Process.** dThe [Oper](#page-5-0)[ating System](#page-5-0) shall allow starting the [Execution Management](#page-5-4) as the [Initial](#page-5-12) [Process](#page-5-12) of the [AUTOSAR Adaptive Platform](#page-5-2).c*[\(RS\\_AP\\_00131,](#page-9-22) [RS\\_OSI\\_00105\)](#page-10-5)*

<span id="page-11-4"></span>**[SWS\_OSI\_01006] Multi-Threading Support** dThe [Operating System](#page-5-0) shall allow running multiple execution contexts (threads) such that the process can execute multiple code flows.c*[\(RS\\_AP\\_00131,](#page-9-22) [RS\\_OSI\\_00100,](#page-9-23) [RS\\_OSI\\_00203,](#page-10-6) [RS\\_OSI\\_00206\)](#page-10-7)*

On multi-core platforms, multiple threads permitted by [\[SWS\\_OSI\\_01006\]](#page-11-4) may execute concurrently on different cores. All the threads belong to some process, so it is possible that multiple threads in the same process may execute on multiple cores concurrently. Additionally, [Execution Management](#page-5-4) requires the ability to bind a specific [Process](#page-5-10)

**[SWS\_OSI\_01012] Specification of Core Affinity** dThe [Operating System](#page-5-0) shall provide mechanisms for binding processes to CPU cores.c*[\(RS\\_AP\\_00131,](#page-9-22) [RS\\_OSI\\_-](#page-10-6)*

• A main() function as the entry point of the first execution thread of the process.

• A local memory context (address space), providing local, non-shared memory,

• Some level of memory protection, such that incorrect or invalid memory accesses

• Operating System descriptors permitting access to OS managed resources.

<span id="page-11-5"></span>**[SWS\_OSI\_01008] Multi-Process Support** dThe [Operating System](#page-5-0) shall support

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

that includes at least the code, data and heap of the process.

are detected by the underlying Operating System.

<span id="page-11-6"></span>multiple processes.c*[\(RS\\_AP\\_00131,](#page-9-22) [RS\\_OSI\\_00206\)](#page-10-7)*

<span id="page-11-7"></span>to a core as part of resource management [SWS\_EM\_02104].

In general, a process provides at least the following:

<span id="page-11-2"></span>**7.1.1 Operating System Overview**

these aspects directly.

*[00203\)](#page-10-6)*

12 of 21

<span id="page-11-3"></span>**7.1.2 Process Handling**

**[SWS\_OSI\_01009] Multi-Process Isolation** dThe [Operating System](#page-5-0) shall isolate each process from one another such that an incorrect or invalid memory access is

<span id="page-12-2"></span>**[SWS\_OSI\_01014] Multi-Process Creation Capability Restriction** dThe [Operat](#page-5-0)[ing System](#page-5-0) shall allow configuring a process to be forbidden from creating other

<span id="page-12-0"></span>**[SWS\_OSI\_01010] Virtual Memory** d[Operating System](#page-5-0) shall execute each pro-

Each process has its own logical address space where the code and data are located. The address may or may not correspond to their underlying physical address space as the process's address space is virtualized. In particular, multiple instances of the same [Executable](#page-5-6) running in different logical address spaces may share the physical address for its code and read-only data, as they are read-only, to save some physical memory. The rewritable data, on the other hand, need to be separate, so they are

Shared objects (also sometimes called DLLs) usually consist of code and data usable from multiple processes simultaneously. When multiple processes use a shared object, code and read-only data of the shared object is usually mapped in each process but present only once in system memory, while shared data may be duplicated immediately

• *Implicit loading*: at build time, an [Executable](#page-5-6) may be linked against a shared object ; later on, at load time, the [Operating System](#page-5-0) and its loading framework enable the mapping and use of the shared object code and data in the process of the application. This is mainly used for space saving and ease of deploying fixes in shared code, but sometimes also for licensing reasons. The process itself does not require any specific capability or knowledge of this shared library existence to

• *Explicit loading*: at run time, the [Process](#page-5-10) requests the [Operating System](#page-5-0) and its loading framework to open and load a shared object on the target, and to let it resolve symbol names and load its code and data. This is usually done for plugin mechanisms where all plugins expose the same shared symbols. The [Exe](#page-5-6)[cutable](#page-5-6) itself has no knowledge of the plugins at link time, and typically uses the dlopen()/dlsym()/dlclose() to enable using the plugin-style loaded shared

<span id="page-12-1"></span>**[SWS\_OSI\_01013] Implicit shared object support** dThe [Operating System](#page-5-0) shall allow the use of Implicit loading of shared objects for [Executables](#page-5-6).c*[\(RS\\_AP\\_00131,](#page-9-22)*

Note that for safety, security or other reasons, an [Executable](#page-5-6) may be built fully

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

statically-linked, and therefore not use the capability to use shared objects.

detected by the [Operating System](#page-5-0).c*[\(RS\\_AP\\_00131,](#page-9-22) [RS\\_OSI\\_00206\)](#page-10-7)*

cess in a dedicated address space.c*[\(RS\\_AP\\_00131,](#page-9-22) [RS\\_OSI\\_00206\)](#page-10-7)*

processes.c*[\(RS\\_AP\\_00131,](#page-9-22) [RS\\_OSI\\_00206\)](#page-10-7)*

mapped to different physical addresses.

or when needed (Copy-on-Write, or CoW).

make use of it.

object.

13 of 21

*[RS\\_OSI\\_00207,](#page-10-8) [RS\\_OSI\\_00206\)](#page-10-7)*

Shared objects can be used in mainly two ways:

The Operating System Scheduler is designed to keep all system resources busy allowing multiple software control flows to share the CPU cores in an effective manner. The main goals of the scheduling mechanisms may be one or more from the following:

• Maximizing responsiveness by minimizing the time between job activation and

• Maximizing fairness in terms of ensuring appropriate CPU time according with

• Assuring a timelined and ordered activation of jobs according to some policy-

dependent job execution eligibility (e.g. priority, deadline, tardiness, etc).

In real life these goals are often in conflict, implementing the scheduling mechanisms

**[SWS\_OSI\_01003] Default Scheduling Policies** dThe [AUTOSAR Adaptive Plat](#page-5-2)[form](#page-5-2) [Operating System](#page-5-0) shall support the following scheduling policies defined in the IEEE1003.1 POSIX standard: SCHED\_OTHER, SCHED\_FIFO, SCHED\_RR.c

In order to overcome the above mentioned conflicts and to achieve portability between different platforms, the [AUTOSAR Adaptive Platform](#page-5-2) [Operating System](#page-5-0) pro-

Since the above mentioned default scheduling policies may not guarantee proper execution for all real-time scenarios, the [Adaptive Application](#page-5-3) vendor may provide additional scheduling policies to fulfill any execution requirement. For example, additional non-POSIX scheduling policies like SCHED\_DEADLINE (Earliest Deadline First

POSIX PSE51 provides a means to do time-based periodic processing, using the timer API (e.g. timer\_settime()) along with POSIX signals. However, signals are sometimes discouraged for safety-critical applications, because they disrupt the execution

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

vides the following scheduling policies categorized in two groups:

algorithm) could be introduced to satisfy hard real-time requirements.

• Maximizing throughput in terms of amount of work done per time unit.

<span id="page-13-0"></span>**7.1.3 Scheduling Policies**

actual begin of data processing.

priority and workload of each job.

<span id="page-13-2"></span>is therefore always a compromise.

*[\(RS\\_AP\\_00131,](#page-9-22) [RS\\_OSI\\_00100\)](#page-9-23)*

• Fair Scheduling Policies

**–** SCHED\_OTHER

**–** SCHED\_FIFO

<span id="page-13-1"></span>**7.1.4 Time Triggered Execution**

flow.

14 of 21

**–** SCHED\_RR

• Real-time Scheduling Policies

Using C++, std::future::wait\_until() can be used to realize periodic processing. The TimeSync specification may also be used along with std::future to provide event generation. However, both of these APIs only allow single-shot, relative alarms,

While correct behavior is expected from each application, intentional or unintentional misbehavior must be contained for system stability. Simultaneously, some level of dynamic behavior must be allowed. From a feature perspective, applications can be assembled in groups such that they can follow a similar usage pattern, sharing memory,

**[SWS\_OSI\_02000] Resource Group minimum requirement** dThe [Operating](#page-5-0) [System](#page-5-0) shall support the configuration of at least 8 groups of processes in the sys-

Depending on the [Operating System](#page-5-0), the number of usable Resource Groups may vary. Furthermore, when OS-level-virtualized containers are used, some [Operating](#page-5-0) [Systems](#page-5-0) may additionally constrain the number of usable Resource Groups, with an

**[SWS\_OSI\_02001] Memory Resource Groups** dThe [Operating System](#page-5-0) shall support a mechanism to define groups of processes that may dynamically allocate memory from a configuration-defined limit.c*[\(RS\\_AP\\_00131,](#page-9-22) [RS\\_OSI\\_00201,](#page-10-9) [RS\\_SEC\\_05006\)](#page-10-11)*

• System memory that is used by the [Operating System](#page-5-0) for holding the kernel resources allocated to the process (e.g. thread control block, semaphore, page

• Implicitly loaded shared objects between processes of the same group

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

and efficient, low-overhead requires recurring and/or absolute alarms.

The OSI shall support device access as defined in POSIX PSE51.

Therefore, these APIs may be extended in the future.

tem.c*[\(RS\\_AP\\_00131,](#page-9-22) [RS\\_OSI\\_00201,](#page-10-9) [RS\\_OSI\\_00202\)](#page-10-10)*

The memory taken in consideration for the limit covers:

• Modifiable Data from the [Executable](#page-5-6)

table entries for MMU mapping, etc)

• Heap

15 of 21

• Code and read-only Data from the [Executable](#page-5-6)

• Memory used for thread stack for each thread of the process

• Shared memory between processes of the same group

<span id="page-14-0"></span>**7.1.5 Device Support**

<span id="page-14-1"></span>**7.1.6 Resource control**

<span id="page-14-2"></span>CPU time, and in general resources.

<span id="page-14-3"></span>extreme of just 1 available Resource Group.

Because memory accounting may differ between [Operating Systems](#page-5-0), some elements can be considered inside or outside the memory usage limit of the process

• Implicitly loaded shared objects between processes of different groups

<span id="page-15-1"></span>**[SWS\_OSI\_02002] CPU Resource Groups** dThe [Operating System](#page-5-0) shall support a mechanism to define groups of processes that may use a maximum configured amount of CPU time over a defined period of time.c*[\(RS\\_AP\\_00131,](#page-9-22) [RS\\_OSI\\_00202\)](#page-10-10)*

Because scheduling is done in very different ways depending on the [Operating](#page-5-0) [System](#page-5-0), the specific algorithm for scheduling as well as limiting the CPU usage is

• Fixed-periodic enablement of processes over a fixed range of time, in a manner

• Processes use time from a quota of time allocated to the group. If no time remains, no thread from the processes in the expired group can be scheduled. Each period, the quota is replenished to allow more time to be used and corre-

• Processes accumulate time usage. Each period or each context switch, time usage accumulated over a certain count of past periods is calculated. Processes of each group that used time over a threshold are disabled, and processes of

Most notably, on some [Operating Systems](#page-5-0), idle time, which by definition is not requested to be used by any process group, may be distributed to any process, including those belonging to a group that is considered to be using time over the defined limit. This is a worthy optimization, but is currently not considered in the specification as a

The startup steps of an [Operating System](#page-5-0) have to be executed in an implementation-specific way. These steps include starting any [Operating System](#page-5-0)related middleware, including device-drivers and services handling low-level middle-

As an important remark, it is expected that [Execution Management](#page-5-4) will be started early on during the system boot, ideally as the first process, in order to allow booting all the required [Processes](#page-5-10). However, depending on the [Operating System](#page-5-0), other system services and supporting middleware may be started before or in parallel. An

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

group, in an implementation-specific manner:

• Memory-mapped files

not described here.

requirement.

<span id="page-15-0"></span>**7.2 Startup**

16 of 21

• Shared memory between processes of different groups

Example valid group scheduling schemes include (but not limited to):

each group that used time under a threshold are enabled.

similar to what the ARINC 653 standard defines.

sponding threads to be scheduled again.

ware, as well as starting [Execution Management](#page-5-4).

example may be a filesystem service, if the [Operating System](#page-5-0) has one that is not

Similarly, shutdown steps for an [Operating System](#page-5-0) are implementation-specific. They may include flushing some middleware buffers, shutting down some peripherals, and optionally turn off the entire system, depending on the system configuration. Reasons for shutting down may include a trigger from [Execution Management](#page-5-4) and

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

part of its kernel.

<span id="page-16-0"></span>**7.3 Shutdown**

17 of 21

reaching an Unrecoverable State.

The [AUTOSAR Adaptive Platform](#page-5-2) does not specify a new Operating System for highly performant microcontrollers. Rather, it defines an execution context and pro-

<span id="page-17-3"></span>**[SWS\_OSI\_01001] POSIX PSE51 Interface** dThe OSI shall provide OS functionality with POSIX PSE51 interface, according to the 1003.13-2003 specification.c*[\(RS\\_AP\\_-](#page-9-22)*

There are several [Operating Systems](#page-5-0) on the market, e.g. Linux, that provide POSIX compliant interfaces. However [Applications](#page-5-5) are required to use a more restricted API to the [Operating Systems](#page-5-0) as compared to the platform services and foundation. In particular, the starting assumption is that an [Adaptive Application](#page-5-3) may use PSE51 as OS interface whereas platform-specific [Application](#page-5-5) may use full

The implementation of platform [Foundation](#page-5-13) and platform services functionality may use non-PSE51 APIs, even OS specific ones. The use of specific APIs will be left open to the implementer of the [AUTOSAR Adaptive Platform](#page-5-2) and is not standardized.

In case of a C program, the applications main source code business logic includes C function calls defined in the POSIX standard. During compilation, the compiler determines which C library from the platforms [Operating System](#page-5-0) provides these C functions and the applications executable must be linked against at runtime. This [Op](#page-5-0)[erating System](#page-5-0) provided C library can implement the POSIX-compliant C function

• The provided C library implements the behavior as part of the library. Then, the execution of this C function causes no further invocation of the [Operating](#page-5-0)

• The provided C library implements the behavior through a suitable system call of the [Operating System](#page-5-0) kernel. In many cases, the function name and behavior of the [Operating System](#page-5-0) kernel system call match very closely to the [Operating System](#page-5-0) provided C library and to the POSIX-specified function definitions. For example, in the case of typical Linux distributions, these functions are provided by glibc library, and by default, the gcc compiler links the glibc

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

gramming interface for use by [Adaptive Applications](#page-5-3).

<span id="page-17-1"></span>**8.1 C++ language binding [Operating System](#page-5-0)**

*[00131,](#page-9-22) [RS\\_OSI\\_00100,](#page-9-23) [RS\\_OSI\\_00104,](#page-10-12) [RS\\_AP\\_00111\)](#page-9-24)*

Note that PSE51 requires C99 as specified in the standard.

<span id="page-17-2"></span>**8.1.1 Application Interface C (POSIX PSE51)**

<span id="page-17-0"></span>**8 API Specification**

POSIX.

in two ways:

18 of 21

[System](#page-5-0) with a system call.

<span id="page-17-4"></span>library dynamically.

**[SWS\_OSI\_01015] Availability of environment variables** dThe POSIX function getenv() should return valid values as soon as non-[Operating System](#page-5-0)-provided functionality can be called, and specifically from within C++ static initializer code.c*[\(RS\\_-](#page-10-13)*

<span id="page-18-3"></span>**[SWS\_OSI\_01002] Use of C++ Language** dThe OSI shall provide OS functionality with C++11 Standard Library for [Applications](#page-5-5) written in C++.c*[\(RS\\_AP\\_00131,](#page-9-22)*

In case of a C++ program, application software components source code can include function calls defined in the C++11 Standard and its Standard C++ Library. The C++ Standards defines C++ Standard Library (http://en.cppreference.com/w/cpp), and it includes Thread support library, Input/output library and others that provide most of PSE51 functionalites through these C++ interfaces. Some PSE51 functions, such as setting thread scheduling policies, are not available yet through these C++ Standard Library and C++ applications need to use PSE51 C interface in conjunction with these

In case of Linux and the gcc C++ compiler (g++), the compiler links the libstdc++ library, which provides the defined Standard C++ library functions. The libstdc++ library itself depends on the glibc library, i.e., the libstdc++ implementation includes

There are no additional data types specific to the [AUTOSAR Adaptive Platform](#page-5-2) defined in this document. Please refer to the SWS\_CoreTypes document for base

There are no additional APIs specific to the [AUTOSAR Adaptive Platform](#page-5-2) defined in this document. Please refer to the SWS\_CoreTypes document for base [AUTOSAR](#page-5-2)

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

*[RS\\_OSI\\_00100,](#page-9-23) [RS\\_OSI\\_00103,](#page-10-13) [RS\\_AP\\_00111,](#page-9-24) [RS\\_AP\\_00114\)](#page-9-25)*

*[OSI\\_00103\)](#page-10-13)*

C++ libraries.

function calls to the glibc library.

<span id="page-18-2"></span>**8.3 API Reference**

19 of 21

[Adaptive Platform](#page-5-2) definitions.

<span id="page-18-1"></span>**8.2 API Common Data Types**

[AUTOSAR Adaptive Platform](#page-5-2) definitions.

<span id="page-18-0"></span>**8.1.2 Application Interface C++11**

[Operating System](#page-5-0) does not define any AdaptivePlatform Service Interface.

[Operating System](#page-5-0) does not define any AdaptivePlatform Service Interface type

[Operating System](#page-5-0) does not define any AdaptivePlatform Service Interface.

[Operating System](#page-5-0) does not require any AdaptivePlatform Service Interface.

[Operating System](#page-5-0) provides error reporting through its C/C++ Application Interface.

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

<span id="page-19-0"></span>**9 Service Interfaces**

<span id="page-19-1"></span>**9.1 Type definitions**

<span id="page-19-2"></span>**9.2 Provided Service Interfaces**

<span id="page-19-3"></span>**9.3 Required Service Interfaces**

<span id="page-19-4"></span>**9.4 Application Errors**

definitions.

20 of 21

<span id="page-20-0"></span>**A Appendix**

<span id="page-20-1"></span>**A.1 Mentioned Manifest Elements**

APIs to implement their functionality.

**AUTOSAR R19-03.**

<span id="page-20-4"></span>**A.3.1 Added Traceables in R19-11**

<span id="page-20-5"></span>**A.3.2 Changed Traceables in R19-11**

<span id="page-20-6"></span>**A.3.3 Deleted Traceables in R19-11**

none

none

none

21 of 21

This section contains the Manifest Elements mentioned in this documentation.

Other [Functional Clusters](#page-5-8) use the standard C/C++ as well as POSIX APIs to provide their public APIs. They may additionally use [Operating System](#page-5-0)-specific

<span id="page-20-3"></span>**A.3 Specification Item History of this document compared to**

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

<span id="page-20-2"></span>**A.2 Interfaces to other Functional Clusters (informative)**