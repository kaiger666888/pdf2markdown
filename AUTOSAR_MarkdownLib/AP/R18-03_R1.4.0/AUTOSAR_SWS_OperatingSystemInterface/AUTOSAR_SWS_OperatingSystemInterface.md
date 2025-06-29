**Document Title** Specification of Operating

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 719

**Document Status** Final

**Part of Standard Release** 18-03

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

1 of 15

System Interface

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

• Minor changes

• Initial release

• Minor changes, document clean up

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

2 of 15

writing from the publisher.

[1 Introduction and functional overview](#page-3-0) 4

[2 Acronyms and Abbreviations](#page-4-0) 5

[3 Related documentation](#page-5-0) 6

[4 Constraints and assumptions](#page-6-0) 7

[5 Dependencies to other modules](#page-7-0) 8

[6 Requirements Tracing](#page-8-0) 9

[7 Functional specification](#page-9-0) 10

[A Not applicable requirements](#page-14-0) 15

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

[7.1 Operating System Specification](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . 10 [7.1.1 Operating System Overview](#page-9-2) . . . . . . . . . . . . . . . . . . 10 [7.1.2 Process Handling](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . 10 [7.1.3 Scheduling Policies](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . 11 [7.1.4 Time triggered execution](#page-11-0) . . . . . . . . . . . . . . . . . . . . 12 [7.1.5 Device support](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.2 API specification](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.2.1 Application Interface C \(POSIX PSE51\)](#page-12-1) . . . . . . . . . . . . 13 [7.2.2 Application Interface C++11](#page-13-0) . . . . . . . . . . . . . . . . . . 14

[3.1 Input documents & related standards and norms](#page-5-1) . . . . . . . . . . . . 6

[4.1 Limitations](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Applicability to car domains](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . 7

**Table of Contents**

3 of 15

<span id="page-3-0"></span>**1 Introduction and functional overview**

the Adaptive Platform.

use by Adaptive Applications.

4 of 15

This document is the software specification of the Operating System Interface within

Adaptive Platform does not specify a new Operating System for highly performant microcontrollers. Rather, it defines an execution context and programming interface for

Note that this Operating System Interface (OSI) specification contains application interfaces that are part of ARA, the standard application interface of Adaptive Application. The OS itself may very well provide other interfaces, such as creating processes, that are required by Execution Management to start an Application. However, the interfaces providing such functionality, among others, are not available

The OSI provides both C and C++ interfaces. In case of a C program, the application's main source code business logic include C function calls defined in the POSIX standard, namely PSE51 defined in IEEE1003.13 [\[1\]](#page-5-2). During compilation, the compiler determines which C library from the platform's operating system provides these C functions and the application's executable must be linked against at runtime. In case of a C++ program, application software component's source code includes function calls

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

as part of ARA and it is defined to be platform implementation dependent.

defined in the C++ Standard and its Standard C++ Library.

<span id="page-4-0"></span>**2 Acronyms and Abbreviations**

OSI Operating System Interface

**Abbreviation / Acronym: Description:**

5 of 15

The glossary below includes acronyms and abbreviations relevant to the Operating

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

System Interface that are not included in the [\[2,](#page-5-3) AUTOSAR glossary].

<span id="page-5-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-5-4"></span>[3] Requirements on Operating System Interface AUTOSAR\_RS\_OperatingSystemInterface

<span id="page-5-3"></span>[2] Glossary

6 of 15

<span id="page-5-1"></span>**3.1 Input documents & related standards and norms**

Profile (AEP)-POSIX Realtime and Embedded Application Support <https://standards.ieee.org/findstds/standard/1003.13-2003.html>

<span id="page-5-2"></span>[1] IEEE Standard for Information Technology- Standardized Application Environment

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

<span id="page-6-0"></span>**4 Constraints and assumptions**

This chapter lists known limitations of this software specification. The intent is to not only provide a specification of the current state of the Operating System interface but also an indication how the Adaptive Platform will evolve in future releases.

The following functionality is mentioned within this document but is not fully specified

• The currently known limitations are the requirements in [\[3\]](#page-5-4) which are listed within

• There is currently no API to provide periodic time-based processing based on

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

POSIX APIs. This will be defined in a future release.

<span id="page-6-2"></span>**4.2 Applicability to car domains**

No restrictions to applicability.

<span id="page-6-1"></span>**4.1 Limitations**

in this release:

7 of 15

Appendix [A.](#page-14-0)

<span id="page-7-0"></span>**5 Dependencies to other modules**

are specific to the OS hence not standardized.

8 of 15

There are no dependencies to other Adaptive Platform standard modules. Any underlying modules required by OS such as bootloader, BSP (Board Support Package), HAL (Hardware Abstraction Layer), BIOS (Basic Input/Output System), and etc.,

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

The following table references the features specified in [\[3\]](#page-5-4) and links to the fulfillments

**Feature Description Satisfied by**

Applications shall provide a PSE51-compliant

<span id="page-8-4"></span>**[RS\_OSI\_00101]** No description [\[SWS\\_OSI\\_01003\]](#page-10-1)

<span id="page-8-10"></span>**[RS\_OSI\_00103]** The Operating System Interface shall support C++ [\[SWS\\_OSI\\_01002\]](#page-13-1)

<span id="page-8-8"></span>**[RS\_OSI\_00200]** No description [\[SWS\\_OSI\\_01001\]](#page-12-2)

mechanisms for binding processes to CPU cores.

operating system object access for the software

<span id="page-8-9"></span>**[RS\_OSI\_00205]** No description [\[SWS\\_OSI\\_01001\]](#page-12-2)

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

reaction on Application -external stimuli from

<span id="page-8-7"></span>**[RS\_OSI\_00100]** The Operating System Interface provided to

<span id="page-8-5"></span>**[RS\_OSI\_00102]** The Operating System Interface shall support time-triggered execution.

<span id="page-8-6"></span>**[RS\_OSI\_00104]** The Operating System Interface shall support the

<span id="page-8-1"></span>**[RS\_OSI\_00105]** The Operating System Interface shall support the

<span id="page-8-11"></span>**[RS\_OSI\_00201]** The Operating System shall provide mechanisms for system memory budgeting.

<span id="page-8-12"></span>**[RS\_OSI\_00202]** The Operating System shall provide mechanisms for CPU time budgeting.

<span id="page-8-13"></span>**[RS\_OSI\_00204]** The Operating System shall support authorized

<span id="page-8-2"></span>**[RS\_OSI\_00206]** The Operating System shall provide multi-process

entities which are allowed to do so.

support for isolation of applications.

<span id="page-8-3"></span>**[RS\_OSI\_00203]** The Operating System should provide

start of Execution Management .

<span id="page-8-0"></span>**6 Requirements Tracing**

API.

devices.

of these.

9 of 15

AUTOSAR AP Release 18-03

[\[SWS\\_OSI\\_01001\]](#page-12-2) [\[SWS\\_OSI\\_01002\]](#page-13-1)

[\[SWS\\_OSI\\_01007\]](#page-11-2)

[\[SWS\\_OSI\\_01011\]](#page-11-3)

[\[SWS\\_OSI\\_01040\]](#page-9-4)

[\[SWS\\_OSI\\_NA\]](#page-14-1)

[\[SWS\\_OSI\\_NA\]](#page-14-1)

[\[SWS\\_OSI\\_NA\]](#page-14-1)

[\[SWS\\_OSI\\_01012\]](#page-9-5)

[\[SWS\\_OSI\\_01006\]](#page-9-6) [\[SWS\\_OSI\\_01008\]](#page-9-7) [\[SWS\\_OSI\\_01009\]](#page-9-8) [\[SWS\\_OSI\\_01010\]](#page-10-2)

<span id="page-9-0"></span>**7 Functional specification**

<span id="page-9-2"></span>**7.1.1 Operating System Overview**

<span id="page-9-3"></span>**7.1.2 Process Handling**

ple code flows. c*[\(RS\\_OSI\\_00206\)](#page-8-2)*

tion

10 of 15

<span id="page-9-1"></span>**7.1 Operating System Specification**

cesses and provides features for monitoring and error handling.

<span id="page-9-6"></span>executed as the *init* process, shall be used. c*[\(RS\\_OSI\\_00105\)](#page-8-1)*

to a core as part of resource management [SWS\_EM\_02104].

are detected by the underlying Operating System.

ing System shall support multiple processes. c*[\(RS\\_OSI\\_00206\)](#page-8-2)*

In general, a process provides at least the following:

The real-time Operating System in an embedded automotive ECU offers the foundation for dynamic behavior of the software applications. It manages the scheduling of processes and events, the data exchange and synchronization between different pro-

<span id="page-9-4"></span>**[SWS\_OSI\_01040] Start Execution Management as** *init* **process.** d Based on the Operating System used, the mechanisms allowing Execution Management to be

**[SWS\_OSI\_01006] Multi-Threading Support** d The Operating System shall allow running multiple execution contexts (threads) such that the application can execute multi-

On multi-core platforms, multiple threads permitted by [\[SWS\\_OSI\\_01006\]](#page-9-6) may execute concurrently on different cores. All the threads belong to some process, so it is possible that multiple threads in the same process may execute on multiple cores concurrently. Additionally, Execution Management requires the ability to bind a specific Process

<span id="page-9-5"></span>**[SWS\_OSI\_01012] Specification of Core Affinity** d The Operating System should

• A main() function as the entry point of the first execution thread of the applica-

• A local memory context (address space), providing local, non-shared memory,

• Some level of memory protection, such that incorrect or invalid memory accesses

• Operating System descriptors permitting access to OS managed resources.

<span id="page-9-7"></span>**[SWS\_OSI\_01008] Multi-Process Support** d The Adaptive Platform Operat-

<span id="page-9-8"></span>**[SWS\_OSI\_01009] Multi-Process Isolation** d The Adaptive Platform Operating System shall isolate each process from one another such that an incorrect or

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

provide mechanisms for binding Processs to CPU cores. c*[\(RS\\_OSI\\_00203\)](#page-8-3)*

that includes at least the code, data and heap of the application.

invalid access is detected by the Adaptive Platform Operating System. c

**[SWS\_OSI\_01010] Virtual Memory** d Each process running on the Adaptive Platform Operating System shall be executed in a dedicated address space. c

Each process has its own logical address space where the code and data are located. The address may or may not correspond to their underlying physical address space as the process's address space is virtualized. In particular, multiple instances of the same executable running in different logical address spaces may share the physical address for its code and read-only data, as they are read-only, to save some physical memory. The rewritable data, on the other hand, need to be separate, so they are mapped to

The Operating System Scheduler is designed to keep all system resources busy allowing multiple software entities to share the CPU cores in an effective manner. The main

• Maximizing responsiveness by minimizing the time between job activation and

• Maximizing fairness in terms of ensuring appropriate CPU time according with

In real life these goals are often in conflict, implementing the scheduling mechanisms

**[SWS\_OSI\_01003] Default Scheduling Policies** d The Adaptive Platform Operating System shall support the following scheduling policies defined in the IEEE1003.1 POSIX standard: SCHED\_OTHER, SCHED\_FIFO, SCHED\_RR. c

In order to overcome the above mentioned conflicts and to achieve portability between different platforms, the Adaptive Platform Operating System provides the fol-

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

goals of the scheduling mechanisms may be one or more from the following:

• Maximizing throughput in terms of amount of work done per time unit.

<span id="page-10-2"></span>*[\(RS\\_OSI\\_00206\)](#page-8-2)*

*[\(RS\\_OSI\\_00206\)](#page-8-2)*

different physical addresses.

<span id="page-10-0"></span>**7.1.3 Scheduling Policies**

actual begin of data processing.

priority and workload of each job.

lowing scheduling policies categorized in two groups:

<span id="page-10-1"></span>is therefore always a compromise.

• Fair Scheduling Policies

**–** SCHED\_OTHER

**–** SCHED\_FIFO

**–** SCHED\_RR

11 of 15

• Real-time Scheduling Policies

*[\(RS\\_OSI\\_00101\)](#page-8-4)*

Since the above mentioned default scheduling policies may not guarantee proper execution for all real-time scenarios, the Adaptive Application vendor may provide additional scheduling policies to fulfill any execution requirement. For example, additional non-POSIX scheduling policies like SCHED\_DEADLINE (Earliest Deadline First

<span id="page-11-2"></span>**[SWS\_OSI\_01007] Time triggered execution** d The OSI shall support time triggered execution of Applications using POSIX timers, signals and other synchronization

<span id="page-11-3"></span>**[SWS\_OSI\_01011] Device support** d The OSI shall support device access as defined

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

algorithm) could be introduced to satisfy hard real-time requirements.

primitives as defined in POSIX PSE51. c*[\(RS\\_OSI\\_00102\)](#page-8-5)*

<span id="page-11-0"></span>**7.1.4 Time triggered execution**

in POSIX PSE51. c*[\(RS\\_OSI\\_00104\)](#page-8-6)*

<span id="page-11-1"></span>**7.1.5 Device support**

12 of 15

The Adaptive Platform does not specify a new Operating System for highly performant microcontrollers. Rather, it defines an execution context and programming

<span id="page-12-2"></span>**[SWS\_OSI\_01001] Use of C Language** d The OSI shall provide OS functionality with POSIX PSE51 interface for Applications written in C. c*[\(RS\\_OSI\\_00100,](#page-8-7)*

There are several Operating Systems on the market, e.g. Linux, that provide POSIX compliant interfaces. However Applications are required to use a more restricted API to the Operating Systems as compared to the platform services and foundation. In particular, the starting assumption is that an Adaptive Application may use PSE51 as OS interface whereas platform-specific Application may use full

The implementation of platform Foundation and platform services functionality may use non-PSE51 APIs, even OS specific ones. The use of specific APIs will be left open

In case of a C program, the applications main source code business logic includes C function calls defined in the POSIX standard. During compilation, the compiler determines which C library from the platforms Operating System provides these C functions and the applications executable must be linked against at runtime. This Operating System provided C library can implement the POSIX-compliant C function

• The provided C library implements the behavior as part of the library. Then, the execution of this C function causes no further invocation of the Operating

• The provided C library implements the behavior through a suitable system call of the Operating System kernel. In many cases, the function name and behavior of the Operating System kernel system call match very closely to the Operating System provided C library and to the POSIX-specified function definitions. For example, in the case of typical Linux distributions, these functions are provided by glibc library, and by default, the gcc compiler links the glibc

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

to the implementer of the Adaptive Platform and is not standardized.

<span id="page-12-0"></span>**7.2 API specification**

*[RS\\_OSI\\_00200,](#page-8-8) [RS\\_OSI\\_00205\)](#page-8-9)*

System with a system call.

library dynamically.

POSIX.

in two ways:

13 of 15

interface for use by Adaptive Applications.

<span id="page-12-1"></span>**7.2.1 Application Interface C (POSIX PSE51)**

Note that PSE51 requires C99 as specified in the standard.

<span id="page-13-1"></span>**[SWS\_OSI\_01002] Use of C++ Language** d The OSI shall provide OS functionality with C++11 Standard Library for Applications written in C++. c*[\(RS\\_OSI\\_00100,](#page-8-7)*

In case of a C++ program, application software components source code can include function calls defined in the C++11 Standard and its Standard C++ Library. The C++ Standards defines C++ Standard Library (http://en.cppreference.com/w/cpp), and it includes Thread support library, Input/output library and others that provide most of PSE51 functionalites through these C++ interfaces. Some PSE51 functions, such as setting thread scheduling policies, are not available yet through these C++ Standard Library and C++ applications need to use PSE51 C interface in conjunction with these

In case of Linux and the gcc C++ compiler (g++), the compiler links the libstdc++ library, which provides the defined Standard C++ library functions. The libstdc++ library itself depends on the glibc library, i.e., the libstdc++ implementation includes

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

<span id="page-13-0"></span>**7.2.2 Application Interface C++11**

*[RS\\_OSI\\_00103\)](#page-8-10)*

C++ libraries.

14 of 15

function calls to the glibc library.

<span id="page-14-0"></span>**A Not applicable requirements**

15 of 15

<span id="page-14-1"></span>**[SWS\_OSI\_NA]** d These requirements are not applicable as they are not within the

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

scope of this release. c*[\(RS\\_OSI\\_00201,](#page-8-11) [RS\\_OSI\\_00202,](#page-8-12) [RS\\_OSI\\_00204\)](#page-8-13)*