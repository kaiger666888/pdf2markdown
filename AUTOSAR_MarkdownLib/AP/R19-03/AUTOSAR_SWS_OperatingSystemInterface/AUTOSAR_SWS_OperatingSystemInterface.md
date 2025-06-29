• Clarified that PSE51 following POSIX-1003.1-2003 is the currently-targeted version.

• Added Shared object support

• Add Resource Control

• Minor changes

• Initial release

— AUTOSAR CONFIDENTIAL —

• Minor changes in tracing, clean up

• Minor changes, document clean up

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

**Document Title** Specification of Operating

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 719

**Document Status** Final

**Part of Standard Release** 19-03

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

1 of 18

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

2 of 18

writing from the publisher.

[1 Introduction and Functional Overview](#page-3-0) 4

[2 Acronyms and Abbreviations](#page-4-0) 5

[3 Related Documentation](#page-5-0) 6

[4 Constraints and assumptions](#page-6-0) 7

[5 Dependencies to other modules](#page-7-0) 8

[6 Requirements Tracing](#page-8-0) 9

[7 Functional specification](#page-10-0) 11

[A Not applicable requirements](#page-17-0) 18

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

[7.1 Operating System Specification](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . 11 [7.1.1 Operating System Overview](#page-10-2) . . . . . . . . . . . . . . . . . . 11 [7.1.2 Process Handling](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . 11 [7.1.3 Scheduling Policies](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.4 Time Triggered Execution](#page-13-0) . . . . . . . . . . . . . . . . . . . . 14 [7.1.5 Device Support](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.6 Resource control](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2 API Specification](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2.1 Application Interface C \(POSIX PSE51\)](#page-15-1) . . . . . . . . . . . . 16 [7.2.2 Application Interface C++11](#page-16-0) . . . . . . . . . . . . . . . . . . 17

[3.1 Input Documents & Related Standards and Norms](#page-5-1) . . . . . . . . . . . 6 [3.2 Related specification](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

[4.1 Limitations](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Applicability To Car Domains](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . 7

**Table of Contents**

3 of 18

<span id="page-3-0"></span>**1 Introduction and Functional Overview**

the [AUTOSAR Adaptive Platform](#page-4-1).

interface for use by Adaptive Applications.

4 of 18

This document is the software specification of the Operating System Interface within

[AUTOSAR Adaptive Platform](#page-4-1) does not specify a new Operating System for highly performant microcontrollers. Rather, it defines an execution context and programming

Note that this Operating System Interface (OSI) specification contains application interfaces that are part of ARA, the standard application interface of [Adaptive Ap](#page-4-2)[plication](#page-4-2). The OS itself may very well provide other interfaces, such as creating processes, that are required by [Execution Management](#page-4-3) to start an [Application](#page-4-4). However, the interfaces providing such functionality, among others, are not available

The OSI provides both C and C++ interfaces. In case of a C program, the application's main source code business logic include C function calls defined in the POSIX standard, namely PSE51 defined in IEEE1003.13 [\[1\]](#page-5-3). During compilation, the compiler determines which C library from the platform's operating system provides these C functions and the application's [Executable](#page-4-5) must be linked against at runtime. In case of a C++ program, application software component's source code includes function calls

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

as part of ARA and it is defined to be platform implementation dependent.

defined in the C++ Standard and its Standard C++ Library.

<span id="page-4-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to the Operating

<span id="page-4-6"></span>Operating System Interface A [Functional Cluster](#page-4-7) within the [Adaptive Platform](#page-4-8)

<span id="page-4-3"></span><span id="page-4-2"></span>Execution Management A [Functional Cluster](#page-4-7) within the [Adaptive Platform](#page-4-8)

<span id="page-4-11"></span>Operating System Software responsible for managing [Processes](#page-4-9) on a [Machine](#page-4-10)

<span id="page-4-12"></span>Initial Process A process with management rights, e.g. to determine exit status,

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

and for providing an interface to hardware resources.

for all processes within the [AUTOSAR Adaptive Platform](#page-4-1).

System Interface that are not included in the [\[2\]](#page-5-4) AUTOSAR Glossary.

[Foundation](#page-4-8)

[Foundation](#page-4-8)

OSI [Operating System Interface](#page-4-6)

<span id="page-4-8"></span><span id="page-4-1"></span>AUTOSAR Adaptive Platform see [\[2\]](#page-5-4) AUTOSAR Glossary Adaptive Platform Foundation see [\[2\]](#page-5-4) AUTOSAR Glossary Adaptive Application see [\[2\]](#page-5-4) AUTOSAR Glossary

<span id="page-4-4"></span>Application see [\[2\]](#page-5-4) AUTOSAR Glossary

<span id="page-4-9"></span>Process see [\[2\]](#page-5-4) AUTOSAR Glossary

<span id="page-4-13"></span><span id="page-4-10"></span><span id="page-4-7"></span><span id="page-4-5"></span>Foundation see [\[2\]](#page-5-4) AUTOSAR Glossary Machine see [\[2\]](#page-5-4) AUTOSAR Glossary Process see [\[2\]](#page-5-4) AUTOSAR Glossary Executable see [\[2\]](#page-5-4) AUTOSAR Glossary Functional Cluster see [\[2\]](#page-5-4) AUTOSAR Glossary

5 of 18

<span id="page-5-0"></span>**3 Related Documentation**

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_General

<span id="page-5-2"></span>**3.2 Related specification**

<span id="page-5-5"></span>[3] General Specification of Adaptive Platform

<span id="page-5-6"></span>[4] Requirements on Operating System Interface AUTOSAR\_RS\_OperatingSystemInterface

<span id="page-5-4"></span>[2] Glossary

6 of 18

<span id="page-5-1"></span>**3.1 Input Documents & Related Standards and Norms**

Profile (AEP)-POSIX Realtime and Embedded Application Support <https://standards.ieee.org/findstds/standard/1003.13-2003.html>

<span id="page-5-3"></span>[1] IEEE Standard for Information Technology- Standardized Application Environment

AUTOSAR provides a general specification [\[3\]](#page-5-5) which is also applicable for [Execution](#page-4-3) [Management](#page-4-3). The specification SWS General shall be considered as additional and

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

required specification for implementation of [Execution Management](#page-4-3).

<span id="page-6-0"></span>**4 Constraints and assumptions**

This chapter lists known limitations of this software specification. The intent is to not only provide a specification of the current state of the [Operating System](#page-4-11) interface but also an indication how the [AUTOSAR Adaptive Platform](#page-4-1) will evolve in future

The following functionality is mentioned within this document but is not fully specified

• The currently known limitations are the requirements in [\[4\]](#page-5-6) which are listed within

• There is currently no sufficient API providing periodic time-based processing to

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

fulfill [\[RS\\_OSI\\_00102\]](#page-8-1). This will be defined in a future release.

<span id="page-6-1"></span>**4.1 Limitations**

releases.

7 of 18

in this release:

Appendix [A.](#page-17-0)

No restrictions to applicability.

<span id="page-6-2"></span>**4.2 Applicability To Car Domains**

<span id="page-7-0"></span>**5 Dependencies to other modules**

etc., are specific to the OS hence not standardized.

8 of 18

There are no dependencies to other [AUTOSAR Adaptive Platform](#page-4-1) standard modules. Any underlying modules required by OS such as bootloader, BSP (Board Support Package), HAL (Hardware Abstraction Layer), BIOS (Basic Input/Output System), and

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

The following table references the features specified in [\[4\]](#page-5-6) and links to the fulfillments

**Feature Description Satisfied by**

source code portability for AUTOSAR Adaptive

<span id="page-8-13"></span><span id="page-8-12"></span><span id="page-8-11"></span><span id="page-8-10"></span><span id="page-8-9"></span><span id="page-8-7"></span>**[RS\_AP\_00114]** C++ interface shall be compatible with C++11. [\[SWS\\_OSI\\_01002\]](#page-16-1) **[RS\_AP\_00115]** Namespaces. [\[SWS\\_OSI\\_NA\]](#page-17-1) **[RS\_AP\_00116]** Header file name. [\[SWS\\_OSI\\_NA\]](#page-17-1) **[RS\_AP\_00119]** Return values / application errors. [\[SWS\\_OSI\\_NA\]](#page-17-1) **[RS\_AP\_00120]** Method and Function names. [\[SWS\\_OSI\\_NA\]](#page-17-1) **[RS\_AP\_00121]** Parameter names. [\[SWS\\_OSI\\_NA\]](#page-17-1) **[RS\_AP\_00122]** Type names. [\[SWS\\_OSI\\_NA\]](#page-17-1) **[RS\_AP\_00124]** Variable names. [\[SWS\\_OSI\\_NA\]](#page-17-1) **[RS\_AP\_00125]** Enumerator and constant names. [\[SWS\\_OSI\\_NA\]](#page-17-1) **[RS\_AP\_00127]** Usage of ara::core types. [\[SWS\\_OSI\\_NA\]](#page-17-1) **[RS\_AP\_00128]** Use of exceptions in API. [\[SWS\\_OSI\\_NA\]](#page-17-1)

designed to allow implementation without dynamic

<span id="page-8-2"></span>**[RS\_AP\_00131]** Use of verbal forms to express requirement levels. [\[SWS\\_OSI\\_01001\]](#page-15-2)

<span id="page-8-22"></span><span id="page-8-21"></span>**[RS\_AP\_00132]** Usage of noexcept keyword. [\[SWS\\_OSI\\_NA\]](#page-17-1) **[RS\_AP\_00134]** Library destructors shall be tagged with noexcept. [\[SWS\\_OSI\\_NA\]](#page-17-1)

processes shall provide a PSE51-compliant API.

<span id="page-8-6"></span>**[RS\_OSI\_00103]** The Operating System Interface shall support C++. [\[SWS\\_OSI\\_01002\]](#page-16-1)

reaction on process-external stimuli from devices.

— AUTOSAR CONFIDENTIAL —

<span id="page-8-5"></span>**[RS\_AP\_00111]** The AUTOSAR Adaptive Platform shall support

<span id="page-8-8"></span>**[RS\_AP\_00113]** API specification shall comply with selected coding

<span id="page-8-20"></span><span id="page-8-19"></span><span id="page-8-18"></span><span id="page-8-16"></span><span id="page-8-15"></span><span id="page-8-14"></span>**[RS\_AP\_00129]** Public types defined by functional clusters shall be

<span id="page-8-17"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform shall represent a rich

and modern programming environment.

memory allocation.

<span id="page-8-3"></span>**[RS\_OSI\_00100]** The Operating System Interface provided to

<span id="page-8-1"></span>**[RS\_OSI\_00102]** The Operating System Interface shall support time-triggered execution.

<span id="page-8-4"></span>**[RS\_OSI\_00104]** The Operating System Interface shall support the

applications.

guidelines.

<span id="page-8-0"></span>**6 Requirements Tracing**

of these.

9 of 18

AUTOSAR AP Release 19-03

[\[SWS\\_OSI\\_01001\]](#page-15-2) [\[SWS\\_OSI\\_01002\]](#page-16-1)

[\[SWS\\_OSI\\_NA\]](#page-17-1)

[\[SWS\\_OSI\\_NA\]](#page-17-1)

[\[SWS\\_OSI\\_NA\]](#page-17-1)

[\[SWS\\_OSI\\_01002\]](#page-16-1) [\[SWS\\_OSI\\_01003\]](#page-12-1) [\[SWS\\_OSI\\_01006\]](#page-10-4) [\[SWS\\_OSI\\_01008\]](#page-10-5) [\[SWS\\_OSI\\_01009\]](#page-11-0) [\[SWS\\_OSI\\_01010\]](#page-11-1) [\[SWS\\_OSI\\_01012\]](#page-10-6) [\[SWS\\_OSI\\_01013\]](#page-11-2) [\[SWS\\_OSI\\_01014\]](#page-11-3) [\[SWS\\_OSI\\_01040\]](#page-10-7) [\[SWS\\_OSI\\_02000\]](#page-13-3) [\[SWS\\_OSI\\_02001\]](#page-13-4) [\[SWS\\_OSI\\_02002\]](#page-14-0)

[\[SWS\\_OSI\\_01001\]](#page-15-2) [\[SWS\\_OSI\\_01002\]](#page-16-1) [\[SWS\\_OSI\\_01003\]](#page-12-1) [\[SWS\\_OSI\\_01006\]](#page-10-4)

[\[SWS\\_OSI\\_NA\]](#page-17-1)

[\[SWS\\_OSI\\_01001\]](#page-15-2)

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

<span id="page-9-0"></span>**[RS\_OSI\_00105]** The Operating System Interface shall support the

<span id="page-9-4"></span>**[RS\_OSI\_00201]** The Operating System shall provide mechanisms for system memory budgeting.

<span id="page-9-5"></span>**[RS\_OSI\_00202]** The Operating System shall provide mechanisms for CPU time budgeting.

<span id="page-9-7"></span>**[RS\_OSI\_00204]** The Operating System shall support authorized

<span id="page-9-2"></span>**[RS\_OSI\_00206]** The Operating System shall provide multi-process

<span id="page-9-3"></span>**[RS\_OSI\_00207]** The [Operating System](#page-4-11) shall provide the

<span id="page-9-8"></span>**[RS\_OSI\_00208]** The [Operating System](#page-4-11) shall only allow

manner.

10 of 18

<span id="page-9-1"></span>**[RS\_OSI\_00203]** The Operating System should provide

start of [Execution Management](#page-4-3) .

entities which are allowed to do so.

support for isolation of applications.

mechanisms for binding processes to CPU cores.

operating system object access for the software

capability to share code and data in an implicit

<span id="page-9-6"></span>**[RS\_SEC\_05006]** No description [\[SWS\\_OSI\\_02001\]](#page-13-4)

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

processes to access required functionality.

AUTOSAR AP Release 19-03

[\[SWS\\_OSI\\_01040\]](#page-10-7)

[\[SWS\\_OSI\\_02000\]](#page-13-3) [\[SWS\\_OSI\\_02001\]](#page-13-4)

[\[SWS\\_OSI\\_02000\]](#page-13-3) [\[SWS\\_OSI\\_02002\]](#page-14-0)

[\[SWS\\_OSI\\_01006\]](#page-10-4) [\[SWS\\_OSI\\_01012\]](#page-10-6)

[\[SWS\\_OSI\\_01006\]](#page-10-4) [\[SWS\\_OSI\\_01008\]](#page-10-5) [\[SWS\\_OSI\\_01009\]](#page-11-0) [\[SWS\\_OSI\\_01010\]](#page-11-1) [\[SWS\\_OSI\\_01013\]](#page-11-2) [\[SWS\\_OSI\\_01014\]](#page-11-3)

[\[SWS\\_OSI\\_01013\]](#page-11-2)

[\[SWS\\_OSI\\_NA\]](#page-17-1)

[\[SWS\\_OSI\\_NA\]](#page-17-1)

<span id="page-10-0"></span>**7 Functional specification**

<span id="page-10-2"></span>**7.1.1 Operating System Overview**

these aspects directly.

*[RS\\_OSI\\_00105\)](#page-9-0)*

*[RS\\_OSI\\_00206\)](#page-9-2)*

*[RS\\_OSI\\_00203\)](#page-9-1)*

11 of 18

<span id="page-10-3"></span>**7.1.2 Process Handling**

<span id="page-10-1"></span>**7.1 Operating System Specification**

The real-time [Operating System](#page-4-11) in an embedded automotive ECU offers the foundation for dynamic behavior of the software applications. It manages the scheduling of processes and events, the data exchange and synchronization between different processes and provides features for monitoring and error handling. This chapter describes requirements addressed to the [Operating System](#page-4-11). [Applications](#page-4-4), in particular [Adaptive Applications](#page-4-2) may not have the system rights to fully use or configure

<span id="page-10-7"></span>**[SWS\_OSI\_01040]**{DRAFT} **Start Execution Management as Initial Process.** d The [Operating System](#page-4-11) shall allow starting the [Execution Management](#page-4-3) as the [Initial Process](#page-4-12) of the [AUTOSAR Adaptive Platform](#page-4-1). c*[\(RS\\_AP\\_00131,](#page-8-2)*

<span id="page-10-4"></span>**[SWS\_OSI\_01006]**{DRAFT} **Multi-Threading Support** d The [Operating System](#page-4-11) shall allow running multiple execution contexts (threads) such that the process can execute multiple code flows. c*[\(RS\\_AP\\_00131,](#page-8-2) [RS\\_OSI\\_00100,](#page-8-3) [RS\\_OSI\\_00203,](#page-9-1)*

On multi-core platforms, multiple threads permitted by [\[SWS\\_OSI\\_01006\]](#page-10-4) may execute concurrently on different cores. All the threads belong to some process, so it is possible that multiple threads in the same process may execute on multiple cores concurrently. Additionally, [Execution Management](#page-4-3) requires the ability to bind a specific [Process](#page-4-9)

<span id="page-10-6"></span>**[SWS\_OSI\_01012]**{DRAFT} **Specification of Core Affinity** d The [Operating Sys](#page-4-11)[tem](#page-4-11) shall provide mechanisms for binding processes to CPU cores. c*[\(RS\\_AP\\_00131,](#page-8-2)*

• A main() function as the entry point of the first execution thread of the process.

• A local memory context (address space), providing local, non-shared memory,

• Some level of memory protection, such that incorrect or invalid memory accesses

<span id="page-10-5"></span>• Operating System descriptors permitting access to OS managed resources.

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

that includes at least the code, data and heap of the process.

are detected by the underlying Operating System.

to a core as part of resource management [SWS\_EM\_02104].

In general, a process provides at least the following:

**[SWS\_OSI\_01008]**{DRAFT} **Multi-Process Support** d The [Operating System](#page-4-11)

<span id="page-11-0"></span>**[SWS\_OSI\_01009]**{DRAFT} **Multi-Process Isolation** d The [Operating System](#page-4-11) shall isolate each process from one another such that an incorrect or invalid memory access is detected by the [Operating System](#page-4-11). c*[\(RS\\_AP\\_00131,](#page-8-2) [RS\\_OSI\\_00206\)](#page-9-2)*

<span id="page-11-3"></span>**[SWS\_OSI\_01014]**{DRAFT} **Multi-Process Creation Capability Restriction** d The [Operating System](#page-4-11) shall allow configuring a process to be forbidden from creating

<span id="page-11-1"></span>**[SWS\_OSI\_01010]**{DRAFT} **Virtual Memory** d [Operating System](#page-4-11) shall execute

Each process has its own logical address space where the code and data are located. The address may or may not correspond to their underlying physical address space as the process's address space is virtualized. In particular, multiple instances of the same [Executable](#page-4-5) running in different logical address spaces may share the physical address for its code and read-only data, as they are read-only, to save some physical memory. The rewritable data, on the other hand, need to be separate, so they are

Shared objects (also sometimes called DLLs) usually consist of code and data usable from multiple processes simultaneously. When multiple processes use a shared object, code and read-only data is usually mapped in each process but present only once in system memory, while shared data may be duplicated immediately or when needed

• *Implicit loading*: at build time, an [Executable](#page-4-5) may be linked against a shared object ; later on, at load time, the [Operating System](#page-4-11) and its loading framework enable the mapping and use of the shared object code and data in the process of the application. This is mainly used for space saving and ease of deploying fixes in shared code, but sometimes also for licensing reasons. The process itself does not require any specific capability or knowledge of this shared library existence to

• *Explicit loading*: at run time, the [Process](#page-4-9) requests the [Operating System](#page-4-11) and its loading framework to open and load a shared object on the target, and to let it resolve symbol names and load its code and data. This is usually done for plugin mechanisms where all plugins expose the same shared symbols. The [Exe](#page-4-5)[cutable](#page-4-5) itself has no knowledge of the plugins at link time, and typically uses the dlopen()/dlsym()/dlclose() to enable using the plugin-style loaded shared

<span id="page-11-2"></span>**[SWS\_OSI\_01013]**{DRAFT} **Implicit shared object support** d The [Operating](#page-4-11) [System](#page-4-11) shall allow the use of Implicit loading of shared objects for [Executables](#page-4-5).

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

each process in a dedicated address space. c*[\(RS\\_AP\\_00131,](#page-8-2) [RS\\_OSI\\_00206\)](#page-9-2)*

shall support multiple processes. c*[\(RS\\_AP\\_00131,](#page-8-2) [RS\\_OSI\\_00206\)](#page-9-2)*

other processes. c*[\(RS\\_AP\\_00131,](#page-8-2) [RS\\_OSI\\_00206\)](#page-9-2)*

mapped to different physical addresses.

Shared objects can be used in mainly two ways:

c*[\(RS\\_AP\\_00131,](#page-8-2) [RS\\_OSI\\_00207,](#page-9-3) [RS\\_OSI\\_00206\)](#page-9-2)*

(Copy-on-Write, or CoW).

make use of it.

object.

12 of 18

Note that for safety, security or other reasons, an [Executable](#page-4-5) may be built fully

The Operating System Scheduler is designed to keep all system resources busy allowing multiple software control flows to share the CPU cores in an effective manner. The main goals of the scheduling mechanisms may be one or more from the following:

• Maximizing responsiveness by minimizing the time between job activation and

• Maximizing fairness in terms of ensuring appropriate CPU time according with

• Assuring a timelined and ordered activation of jobs according to some policy-

dependent job execution eligibility (e.g. priority, deadline, tardiness, etc).

In real life these goals are often in conflict, implementing the scheduling mechanisms

**[SWS\_OSI\_01003]**{DRAFT} **Default Scheduling Policies** d The [AUTOSAR Adap](#page-4-1)[tive Platform](#page-4-1) [Operating System](#page-4-11) shall support the following scheduling policies defined in the IEEE1003.1 POSIX standard: SCHED\_OTHER, SCHED\_FIFO,

In order to overcome the above mentioned conflicts and to achieve portability between different platforms, the [AUTOSAR Adaptive Platform](#page-4-1) [Operating System](#page-4-11) pro-

Since the above mentioned default scheduling policies may not guarantee proper execution for all real-time scenarios, the [Adaptive Application](#page-4-2) vendor may provide additional scheduling policies to fulfill any execution requirement. For example, additional non-POSIX scheduling policies like SCHED\_DEADLINE (Earliest Deadline First

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

• Maximizing throughput in terms of amount of work done per time unit.

statically-linked, and therefore not use the capability to use shared objects.

<span id="page-12-0"></span>**7.1.3 Scheduling Policies**

actual begin of data processing.

priority and workload of each job.

SCHED\_RR. c*[\(RS\\_AP\\_00131,](#page-8-2) [RS\\_OSI\\_00100\)](#page-8-3)*

vides the following scheduling policies categorized in two groups:

algorithm) could be introduced to satisfy hard real-time requirements.

<span id="page-12-1"></span>is therefore always a compromise.

• Fair Scheduling Policies

**–** SCHED\_OTHER

**–** SCHED\_FIFO

**–** SCHED\_RR

13 of 18

• Real-time Scheduling Policies

POSIX PSE51 provides a means to do time-based periodic processing, using the timer API (e.g. timer\_settime()) along with POSIX signals. However, signals are sometimes discouraged for safety-critical applications, because they disrupt the execution

Using C++, std::future::wait\_until() can be used to realize periodic processing. The TimeSync specification may also be used along with std::future to provide event generation. However, both of these APIs only allow single-shot, relative alarms,

While correct behavior is expected from each application, intentional or unintentional misbehavior must be contained for system stability. Simultaneously, some level of dynamic behavior must be allowed. From a feature perspective, applications can be assembled in groups such that they can follow a similar usage pattern, sharing memory,

<span id="page-13-3"></span>**[SWS\_OSI\_02000]**{DRAFT} **Resource Group minimum requirement** d The [Oper](#page-4-11)[ating System](#page-4-11) shall support the configuration of at least 8 groups of processes in the

Depending on the [Operating System](#page-4-11), the number of usable Resource Groups may vary. Furthermore, when OS-level-virtualized containers are used, some [Operating](#page-4-11) [Systems](#page-4-11) may additionally constrain the number of usable Resource Groups, with an

**[SWS\_OSI\_02001]**{DRAFT} **Memory Resource Groups** d The [Operating Sys](#page-4-11)[tem](#page-4-11) shall support a mechanism to define groups of processes that may dynamically allocate memory from a configuration-defined limit. c*[\(RS\\_AP\\_00131,](#page-8-2) [RS\\_OSI\\_00201,](#page-9-4)*

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

and efficient, low-overhead requires recurring and/or absolute alarms.

The OSI shall support device access as defined in POSIX PSE51.

system. c*[\(RS\\_AP\\_00131,](#page-8-2) [RS\\_OSI\\_00201,](#page-9-4) [RS\\_OSI\\_00202\)](#page-9-5)*

The memory taken in consideration for the limit covers:

• Modifiable Data from the [Executable](#page-4-5)

• Code and read-only Data from the [Executable](#page-4-5)

• Memory used for thread stack for each thread of the process

Therefore, these APIs may be extended in the future.

<span id="page-13-0"></span>**7.1.4 Time Triggered Execution**

<span id="page-13-1"></span>**7.1.5 Device Support**

<span id="page-13-2"></span>**7.1.6 Resource control**

*[RS\\_SEC\\_05006\)](#page-9-6)*

14 of 18

CPU time, and in general resources.

<span id="page-13-4"></span>extreme of just 1 available Resource Group.

flow.

• System memory that is used by the [Operating System](#page-4-11) for holding the kernel resources allocated to the process (e.g. thread control block, semaphore, page

• Implicitly loaded shared objects between processes of the same group

• Implicitly loaded shared objects between processes of different groups

<span id="page-14-0"></span>**[SWS\_OSI\_02002]**{DRAFT} **CPU Resource Groups** d The [Operating System](#page-4-11) shall support a mechanism to define groups of processes that may use a maximum configured amount of CPU time over a defined period of time. c*[\(RS\\_AP\\_00131,](#page-8-2)*

Because scheduling is done in very different ways depending on the [Operating](#page-4-11) [System](#page-4-11), the specific algorithm for scheduling as well as limiting the CPU usage is

• Fixed-periodic enablement of processes over a fixed range of time, in a manner

• Processes use time from a quota of time allocated to the group. If no time remains, no thread from the processes in the expired group can be scheduled. Each period, the quota is replenished to allow more time to be used and corre-

• Processes accumulate time usage. Each period or each context switch, time usage accumulated over a certain count of past periods is calculated. Processes of each group that used time over a threshold are disabled, and processes of

Most notably, on some [Operating Systems](#page-4-11), idle time, which by definition is not requested to be used by any process group, may be distributed to any process, including those belonging to a group that is considered to be using time over the defined limit. This is a worthy optimization, but is currently not considered in the specification as a

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

Because memory accounting may differ between [Operating Systems](#page-4-11), some elements can be considered inside or outside the memory usage limit of the process

• Heap

table entries for MMU mapping, etc)

group, in an implementation-specific manner:

• Memory-mapped files

*[RS\\_OSI\\_00202\)](#page-9-5)*

not described here.

requirement.

15 of 18

• Shared memory between processes of the same group

• Shared memory between processes of different groups

Example valid group scheduling schemes include (but not limited to):

each group that used time under a threshold are enabled.

similar to what the ARINC 653 standard defines.

sponding threads to be scheduled again.

The [AUTOSAR Adaptive Platform](#page-4-1) does not specify a new Operating System for highly performant microcontrollers. Rather, it defines an execution context and pro-

<span id="page-15-2"></span>**[SWS\_OSI\_01001]**{DRAFT} **POSIX PSE51 Interface** d The OSI shall provide OS functionality with POSIX PSE51 interface, according to the 1003.13-2003 specifica-

There are several [Operating Systems](#page-4-11) on the market, e.g. Linux, that provide POSIX compliant interfaces. However [Applications](#page-4-4) are required to use a more restricted API to the [Operating Systems](#page-4-11) as compared to the platform services and foundation. In particular, the starting assumption is that an [Adaptive Application](#page-4-2) may use PSE51 as OS interface whereas platform-specific [Application](#page-4-4) may use full

The implementation of platform [Foundation](#page-4-13) and platform services functionality may use non-PSE51 APIs, even OS specific ones. The use of specific APIs will be left open to the implementer of the [AUTOSAR Adaptive Platform](#page-4-1) and is not standardized.

In case of a C program, the applications main source code business logic includes C function calls defined in the POSIX standard. During compilation, the compiler determines which C library from the platforms [Operating System](#page-4-11) provides these C functions and the applications executable must be linked against at runtime. This [Op](#page-4-11)[erating System](#page-4-11) provided C library can implement the POSIX-compliant C function

• The provided C library implements the behavior as part of the library. Then, the execution of this C function causes no further invocation of the [Operating](#page-4-11)

• The provided C library implements the behavior through a suitable system call of the [Operating System](#page-4-11) kernel. In many cases, the function name and behavior of the [Operating System](#page-4-11) kernel system call match very closely to the [Operating System](#page-4-11) provided C library and to the POSIX-specified function definitions. For example, in the case of typical Linux distributions, these functions are provided by glibc library, and by default, the gcc compiler links the glibc

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

tion. c*[\(RS\\_AP\\_00131,](#page-8-2) [RS\\_OSI\\_00100,](#page-8-3) [RS\\_OSI\\_00104,](#page-8-4) [RS\\_AP\\_00111\)](#page-8-5)*

gramming interface for use by [Adaptive Applications](#page-4-2).

Note that PSE51 requires C99 as specified in the standard.

<span id="page-15-1"></span>**7.2.1 Application Interface C (POSIX PSE51)**

<span id="page-15-0"></span>**7.2 API Specification**

POSIX.

in two ways:

16 of 18

[System](#page-4-11) with a system call.

library dynamically.

<span id="page-16-1"></span>**[SWS\_OSI\_01002]**{DRAFT} **Use of C++ Language** d The OSI shall provide OS functionality with C++11 Standard Library for [Applications](#page-4-4) written in C++. c *[\(RS\\_AP\\_00131,](#page-8-2) [RS\\_OSI\\_00100,](#page-8-3) [RS\\_OSI\\_00103,](#page-8-6) [RS\\_AP\\_00111,](#page-8-5) [RS\\_AP\\_00114\)](#page-8-7)*

In case of a C++ program, application software components source code can include function calls defined in the C++11 Standard and its Standard C++ Library. The C++ Standards defines C++ Standard Library (http://en.cppreference.com/w/cpp), and it includes Thread support library, Input/output library and others that provide most of PSE51 functionalites through these C++ interfaces. Some PSE51 functions, such as setting thread scheduling policies, are not available yet through these C++ Standard Library and C++ applications need to use PSE51 C interface in conjunction with these

In case of Linux and the gcc C++ compiler (g++), the compiler links the libstdc++ library, which provides the defined Standard C++ library functions. The libstdc++ library itself depends on the glibc library, i.e., the libstdc++ implementation includes

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface

<span id="page-16-0"></span>**7.2.2 Application Interface C++11**

C++ libraries.

17 of 18

function calls to the glibc library.

<span id="page-17-0"></span>**A Not applicable requirements**

18 of 18

<span id="page-17-1"></span>**[SWS\_OSI\_NA]**{DRAFT} d These requirements are not applicable as they are not within the scope of this release. c*[\(RS\\_OSI\\_00102,](#page-8-1) [RS\\_OSI\\_00204,](#page-9-7) [RS\\_AP\\_00113,](#page-8-8) [RS\\_AP\\_00115,](#page-8-9) [RS\\_AP\\_00116,](#page-8-10) [RS\\_AP\\_00119,](#page-8-11) [RS\\_AP\\_00120,](#page-8-12) [RS\\_AP\\_00121,](#page-8-13) [RS\\_AP\\_00122,](#page-8-14) [RS\\_AP\\_00124,](#page-8-15) [RS\\_AP\\_00125,](#page-8-16) [RS\\_AP\\_00130,](#page-8-17) [RS\\_AP\\_00127,](#page-8-18) [RS\\_AP\\_00128,](#page-8-19) [RS\\_AP\\_00129,](#page-8-20) [RS\\_OSI\\_00208,](#page-9-8) [RS\\_AP\\_00132,](#page-8-21) [RS\\_AP\\_00134\)](#page-8-22)*

— AUTOSAR CONFIDENTIAL —

Document ID 719: AUTOSAR\_SWS\_OperatingSystemInterface