• Removed 'draft' state from Specification

• Correction of API syntax ([ArtiVersionInfoType](#page-17-0),

[CallingContext](#page-19-0))

• Minor editorial changes

• Initial release

System Tracing Interface

**Document Title** Technical Report on Operating

**Document Change History**

1 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

Items

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1083

Interface

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Interface

[1 Introduction](#page-4-0) 5

[2 Definition of terms and acronyms](#page-5-0) 6

[3 Related Documentation](#page-6-0) 7

[4 Functional Specification](#page-7-0) 8

[5 API Specification](#page-17-1) 18

[A Change History](#page-29-0) 30

3 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

[R24-11](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [A.1.1 Added Specification Items in R24-11](#page-29-2) . . . . . . . . . . . . . . . 30 [A.1.2 Changed Specification Items in R24-11](#page-29-3) . . . . . . . . . . . . . 30 [A.1.3 Deleted Specification Items in R24-11](#page-30-0) . . . . . . . . . . . . . . 31

[A.1 Change History of this document according to AUTOSAR Release](#page-29-1)

[5.1 Type Definitions](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.1.1 ArtiVersionInfoType](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.1.2 CallingContext](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.2 Callback Notifications](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.2.1 ArtiTaskSwitch](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.2.2 ArtiTaskWait](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.2.3 ArtiTaskRelease](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.2.4 ArtiTaskPreempt](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.2.5 ArtiTaskExit](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [5.2.6 ArtiTaskCreate](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [5.2.7 ArtiTaskRename](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [5.2.8 ArtiTaskInfo](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [5.2.9 ArtiProcessSwitch](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [5.2.10 ArtiProcessCreate](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [5.2.11 ArtiProcessDestroy](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . 26 [5.2.12 ArtiProcessRename](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . 26 [5.2.13 ArtiProcessInfo](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [5.2.14 ArtiVersionInfo](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [5.2.15 ArtiInit](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [5.2.16 ArtiCleanup](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29

[4.1 ARTI Tracing Interface](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.1.1 OS/ARTI Adapter](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . 8

> [4.1.1.1 Adapter Management](#page-9-0) . . . . . . . . . . . . . . . . . . 10 [4.1.1.2 Task Interface](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.1.3 Process Interface](#page-14-0) . . . . . . . . . . . . . . . . . . . . . 15

[1.1 Objectives](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Scope](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

[2.1 Acronyms and abbreviations](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . 6

**Contents**

Interface

[A.2 Change History of this document according to AUTOSAR Release](#page-30-1)

4 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

[R23-11](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [A.2.1 Added Specification Items in R23-11](#page-30-2) . . . . . . . . . . . . . . . 31 [A.2.2 Changed Specification Items in R23-11](#page-31-0) . . . . . . . . . . . . . 32 [A.2.3 Deleted Specification Items in R23-11](#page-31-1) . . . . . . . . . . . . . . 32

Interface

This technical report provides additional information to the Operating System Tracing

The goal is to provide an API that can be used at a very low level to trace tasks and processes. It is at a very low level to have no or minimal impact on the runtime behavior of the application. The recorded information is used to determine timing information of

Based on the timing information, the timing requirements, such as CPU time, deadlines, accuracy of periodicity can be analyzed. In addition, time consumption can be broken down to specific parts of the application, and timing dependencies and locks

This report is related to the operating system of the adaptive platform. The API is used by stack and trace tool vendors. It is not intended to be used by an application

The API is intended to be used at driver level of the operating system. Processes and tasks cannot be traced at application level or middleware level because this would

5 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

<span id="page-4-0"></span>**1 Introduction**

<span id="page-4-1"></span>**1.1 Objectives**

the software.

can be shown.

<span id="page-4-2"></span>**1.2 Scope**

engineer.

Interface of the AUTOSAR Standard.

influence the runtime behavior of the system.

Interface

<span id="page-5-0"></span>**2 Definition of terms and acronyms**

<span id="page-5-1"></span>**2.1 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

<span id="page-5-10"></span><span id="page-5-3"></span><span id="page-5-2"></span>Adaptive Application see [\[1\]](#page-6-1) AUTOSAR Glossary ARTI see [\[1\]](#page-6-1) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[1\]](#page-6-1) AUTOSAR Glossary Executable see [\[1\]](#page-6-1) AUTOSAR Glossary

<span id="page-5-6"></span><span id="page-5-4"></span>Machine see [\[1\]](#page-6-1) AUTOSAR Glossary Manifest see [\[1\]](#page-6-1) AUTOSAR Glossary

<span id="page-5-12"></span><span id="page-5-8"></span>Process see [\[1\]](#page-6-1) AUTOSAR Glossary Task see [\[1\]](#page-6-1) AUTOSAR Glossary

<span id="page-5-11"></span><span id="page-5-7"></span>Execution Management [\[2\]](#page-6-2) The element of the [AUTOSAR Adaptive Platform](#page-5-2) responsible for the ordered

started instance of that [Executable](#page-5-7).

<span id="page-5-9"></span>Modelled Process A [Modelled Process](#page-5-9) is an instance of an [Executable](#page-5-7) to be executed on a

Operating System Software responsible for managing [Processes](#page-5-8) on a [Machine](#page-5-6) and for providing an interface to hardware resources.

In case of POSIX a task is called thread. **Table 2.1: Acronyms and abbreviations used in the scope of this Document**

6 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

<span id="page-5-5"></span>Execution Manifest [Manifest](#page-5-4) file to configure execution of an [Adaptive Application](#page-5-3). An

[Applications](#page-5-3).

startup and shutdown of the [AUTOSAR Adaptive Platform](#page-5-2) and [Adaptive](#page-5-3)

[Execution Manifest](#page-5-5) is created at integration time and deployed onto a [Machine](#page-5-6) together with the [Executable](#page-5-7) to which it is attached. It supports the integration of the [Executable](#page-5-7) code and describes the configuration properties (startup parameters, resource group assignment etc.) of each [Process](#page-5-8), i.e.

[Machine](#page-5-6) and has a 1:1 association with the ARXML/Meta-Model element Process. This document also uses the term process (without the "modelled"

prefix) to refer to the OS concept of a running process.

Interface

<span id="page-6-0"></span>**3 Related Documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-6-2"></span>[2] Specification of Execution Management

AUTOSAR\_AP\_SWS\_ExecutionManagement

7 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

<span id="page-6-1"></span>[1] Glossary

Interface

<span id="page-7-3"></span>ARTI OS/ARTI API (light weight C API)

<span id="page-7-0"></span>**4 Functional Specification**

OS/ARTI Adapter

and shall be provided by the tracing tool vendor.

nothing (in case of a macro) or call an empty function.

OS/ARTI Driver

The so-called "OS/ARTI Adapter" provides the trace points at OS level. It is used to understand, verify and visualize the timing behavior of the OS. The [ARTI](#page-5-10) trace hooks

[Figure](#page-7-3) [4.1](#page-7-3) illustrates the Layout of the OS/ARTI driver containing the OS/ARTI Adapter.

**Figure 4.1: Layout of the OS/ARTI Driver**

The implementation of the [ARTI](#page-5-10) hooks themselves depends on the tracing mechanism

The [ARTI](#page-5-10) hook interface is designed to be usable as a C macro expansion or as a C function. If no tracing mechanism is available, the [ARTI](#page-5-10) hooks may be expanded to

The [ARTI](#page-5-10) interface follows the two-level approach of AUTOSAR, where a "task" is a schedulable unit (in OSes often called "thread"), and a "process" is a mandatory

8 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

environment holding several tasks. An example system is shown in [Figure](#page-8-0) [4.2.](#page-8-0)

Operating System Trace Tool

themselves form a standardized interface that is specified by the API below.

<span id="page-7-1"></span>**4.1 ARTI Tracing Interface**

<span id="page-7-2"></span>**4.1.1 OS/ARTI Adapter**

POSIX/OS

Interface

Task 1

Task 2 Task 4 Task 6 Task 7

Task 3

Task 5

Task 8 Task 9

Task 10

OS

create Process

create Process

create Process

create Process

An [ARTI](#page-5-10) interface carries some of these parameters:

interrupts are disabled,

dling.

rupts,

the hook

interrupts

Process 1

Process 3

Process 5

Process 10

<span id="page-8-0"></span>**Figure 4.2: Example of Process - Task/Thread Model**

• callingContext: type [CallingContext](#page-19-0) represents the current interrupt han-

**–** kInterruptsDisabled indicates that the hook gets called in a context where

**–** kInterruptsMayBeDisabled indicates that the called hook may disable inter-

**–** kInterruptsMayNotBeDisabled indicates that the called hook cannot disable

• coreId: type uint32\_t, specifies the ID of the core where the event happens

• taskId: type uint32\_t, specifies the task ID of the task belonging to the hook

9 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

• processId: type uint32\_t, specifies the process ID of the process belonging to

create Thread

create Thread

create Thread

create Thread

Interface

Both taskId and processId are IDs representing a task or a process within the OS- /ARTI API. A taskId or processId is used by [ARTI](#page-5-10) over a tracing run and is derived from the OS internal task or process ID. The derivation is a not specified implementation detail and should closely match the OS internal ID. The meaning of these IDs can be derived from the task/process name given by [ArtiTaskInfo](#page-23-2)/[ArtiProcessInfo](#page-26-2) or [ArtiTaskRename](#page-23-3)/[ArtiProcessRename](#page-25-2). The processId can be mapped by a trace tool to [AUTOSAR Adaptive Platform](#page-5-2) [Modelled Processes](#page-5-9) using the [Ex](#page-5-5)[ecution Manifest](#page-5-5) when also ExecutionManagerProccessStateChangeMsg mes-

dIf [ARTI](#page-5-10) is used then the OS/ARTI Adapter shall call [ArtiVersionInfo](#page-26-3) when the

• The parameter [callingContext](#page-26-4) shall be set to the [CallingContext](#page-19-0) which

• The parameter [versionInfoPtr](#page-26-5) shall be set to the [ArtiVersionInfoType](#page-17-0)

The OS/ARTI Adapter shall call this function just before [ArtiInit](#page-27-1) is called. It is used to assure the compatibility of the OS and the ARTI-driver whereby the apiVersion of the OS and the returned apiVersion of the ARTI-driver must be equal for further using these hooks. When this function is called, versionInfoPtr is filled with the OS related values. The versionInfoPtr->apiVersion is filled by the OS with the highest supported version of the OS. The driver returns a pointer to a filled [ArtiVersionInfoType](#page-17-0) with the values of the ARTI-driver. The returned apiVersion should be adapted to the version of the OS if possible. If this is not possible, then the highest supported version

• OS apiVersion is higher than ARTI-driver apiVersion, then the OS checks whether this is also supported. In this case it calls [ArtiVersionInfo](#page-26-3) again with an adapted major version. If it is not supported then there is a mismatch and tracing

• OS apiVersion is lower than ARTI-driver apiVersion, then tracing is not possible.

10 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

sages of the [Execution Management](#page-5-11) are traced.

The following interfaces are used for managing the OS/ARTI Adapter.

It is used to confirm the version of API between OS and ARTI-driver.c

of the driver is filled. When the apiVersion of OS and ARTI-driver are

• identical, then tracing is possible and can start with [ArtiInit](#page-27-1)

<span id="page-9-0"></span>**4.1.1.1 Adapter Management**

provided by the OS.

can not happen.

<span id="page-9-1"></span>**[TR\_OSTI\_00001] ARTI Version Info** *Upstream requirements:* RS\_OSI\_00210

OS/ARTI Adapter is started in the system.

represents the current interrupt handling.

Interface

[ArtiVersionInfo](#page-26-3) is called once or twice. The ARTI-driver knows whether trace is

dIf [ARTI](#page-5-10) is used then the OS/ARTI Adapter shall call [ArtiInit](#page-27-1) right after the version

dIf [ARTI](#page-5-10) is used then the OS/ARTI Adapter shall call [ArtiCleanup](#page-28-1) when the OS/ARTI

The term [Task](#page-5-12) applies to the object as defined in the AUTOSAR Glossary: "A Task is the smallest schedulable unit managed by the OS. The OS decides when which task

<span id="page-10-1"></span>**Figure 4.3: Minimal state machine of a task**

11 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

The trace events of a task shall follow the state machine in [Figure](#page-10-1) [4.3.](#page-10-1)

• The parameter [callingContext](#page-28-2) shall be set to the [CallingContext](#page-19-0) which

• The parameter [callingContext](#page-27-2) shall be set to the [CallingContext](#page-19-0) which

possible when ARTI-driver returned the same apiVersion that it got from the OS.

<span id="page-10-2"></span>**[TR\_OSTI\_00002] ARTI Initialisation** *Upstream requirements:* RS\_OSI\_00210

represents the current interrupt handling.

represents the current interrupt handling.

It may be used to initialize the trace driver implementing the adapter.c

of API is being confirmed.

Adapter is stopped.

<span id="page-10-0"></span>**4.1.1.2 Task Interface**

can run on the CPU of the ECU."

c

<span id="page-10-3"></span>**[TR\_OSTI\_00003] ARTI Cleanup**

*Upstream requirements:* RS\_OSI\_00210

Interface

The minimal state machine for a single task has the states:

**Ready** The task is ready and can be scheduled for running.

object. The task can not be scheduled for running.

**Waiting** The task is waiting for an event, semaphore, a different thread or different OS

For an OS that does not support or differentiate between Ready state and Waiting state, the [ARTI](#page-5-10) trace hooks for tracing switches between Ready and Running shall be

dIf [ARTI](#page-5-10) is enabled then the OS/ARTI Adapter shall call [ArtiTaskSwitch](#page-19-4) whenever

• The parameter [callingContext](#page-19-5) shall be set to the [CallingContext](#page-19-0) which

• The parameter [coreId](#page-19-6) shall be set to the coreId the current task is scheduled

• The parameter [nextId](#page-19-7) shall be set to the operating system specific task ID of

On a single CPU there can be only one task in running state. The other tasks have to be terminated or have to be in waiting or ready state. This implies that at a task switch the previous task that was running left the running state and the OS/ARTI Adapter called the related API [ArtiTaskWait](#page-20-2), [ArtiTaskPreempt](#page-21-1) or [ArtiTaskExit](#page-22-2) before.

dIf [ARTI](#page-5-10) is enabled then the OS/ARTI Adapter should call [ArtiTaskWait](#page-20-2) whenever

• The parameter [coreId](#page-20-4) shall be set to the coreId the task is scheduled on.

• The parameter [callingContext](#page-20-3) shall be set to the [CallingContext](#page-19-0) which

• The parameter [taskId](#page-20-5) shall be set to the operating system specific task ID of

12 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

mandatory, and [ARTI](#page-5-10) trace hooks for switching to Waiting state are optional.

**Running** The task is being executed.

Hooks to be called on events related to tasks:

*Upstream requirements:* RS\_OSI\_00210

an OS task enters the running state.

on.

c

the next task.

<span id="page-11-0"></span>**[TR\_OSTI\_00004] ARTI Task Switch Notification**

represents the current interrupt handling.

<span id="page-11-1"></span>**[TR\_OSTI\_00005] ARTI Task Wait Notification**

represents the current interrupt handling.

*Upstream requirements:* RS\_OSI\_00210

an OS task is entering waiting state.

the task.

c

Interface

<span id="page-12-0"></span>**[TR\_OSTI\_00006] ARTI Task Release Notification**

ever an OS task state changes from waiting to ready.

represents the current interrupt handling.

<span id="page-12-1"></span>**[TR\_OSTI\_00007] ARTI Task Preempt Notification**

ever an OS task state changes from running to ready.

represents the current interrupt handling.

<span id="page-12-2"></span>**[TR\_OSTI\_00008] ARTI Task Exit Notification**

represents the current interrupt handling.

*Upstream requirements:* RS\_OSI\_00210

dIf [ARTI](#page-5-10) is enabled then the OS/ARTI Adapter should call [ArtiTaskRelease](#page-20-6) when-

• The parameter [coreId](#page-20-8) shall be set to the coreId the task is scheduled on.

• The parameter [callingContext](#page-20-7) shall be set to the [CallingContext](#page-19-0) which

• The parameter [taskId](#page-21-2) shall be set to the operating system specific task ID of

dIf [ARTI](#page-5-10) is enabled then the OS/ARTI Adapter should call [ArtiTaskPreempt](#page-21-1) when-

• The parameter [coreId](#page-21-4) shall be set to the coreId the task is scheduled on.

• The parameter [callingContext](#page-21-3) shall be set to the [CallingContext](#page-19-0) which

• The parameter [taskId](#page-21-5) shall be set to the operating system specific task ID of

dIf [ARTI](#page-5-10) is enabled then the OS/ARTI Adapter shall call [ArtiTaskExit](#page-22-2) whenever an

• The parameter [coreId](#page-22-4) shall be set to the coreId the task is scheduled on.

• The parameter [callingContext](#page-22-3) shall be set to the [CallingContext](#page-19-0) which

• The parameter [taskId](#page-22-5) shall be set to the operating system specific task ID of

13 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

*Upstream requirements:* RS\_OSI\_00210

*Upstream requirements:* RS\_OSI\_00210

the task.

the task.

OS task terminates.

the task.

c

c

c

Interface

<span id="page-13-0"></span>**[TR\_OSTI\_00009] ARTI Task Creation Notification**

represents the current interrupt handling.

ID of the process that is the parent of the task.

<span id="page-13-1"></span>**[TR\_OSTI\_00010] ARTI Task Renaming Notification**

represents the current interrupt handling.

<span id="page-13-2"></span>**[TR\_OSTI\_00011] ARTI Task Information Notification**

represents the current interrupt handling.

ID of the process that is the parent of the task.

dIf [ARTI](#page-5-10) is enabled then the OS/ARTI Adapter shall call [ArtiTaskCreate](#page-22-6) whenever

• The parameter [coreId](#page-22-8) shall be set to the coreId the task is scheduled on.

• The parameter [callingContext](#page-22-7) shall be set to the [CallingContext](#page-19-0) which

• The parameter [processId](#page-22-9) shall be set to the operating system specific process

• The parameter [taskId](#page-22-10) shall be set to the operating system specific task ID of

dIf [ARTI](#page-5-10) is enabled then the OS/ARTI Adapter should call [ArtiTaskRename](#page-23-3) when-

• The parameter [callingContext](#page-23-4) shall be set to the [CallingContext](#page-19-0) which

• The parameter [taskId](#page-23-5) shall be set to the operating system specific task ID of

• The parameter [taskName](#page-23-6) shall be set to the operating system specific task

dIf [ARTI](#page-5-10) is enabled then the OS/ARTI Adapter shall call [ArtiTaskInfo](#page-23-2) for each

• The parameter [callingContext](#page-23-7) shall be set to the [CallingContext](#page-19-0) which

• The parameter [taskId](#page-23-8) shall be set to the operating system specific task ID of

• The parameter [processId](#page-23-9) shall be set to the operating system specific process

14 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

existing task directly after calling [ArtiInit](#page-27-1) or whenever tracing is started.

*Upstream requirements:* RS\_OSI\_00210

the task that is being created.

*Upstream requirements:* RS\_OSI\_00210

ever an OS task is named or renamed.

the task.

name.

the task.

Additional interfaces to tasks:

*Upstream requirements:* RS\_OSI\_00210

an OS task is created.

c

c

Interface

• The parameter [taskName](#page-23-10) shall be set to the operating system specific task

This function provides information about task name and parent process. This will build

The term [Process](#page-5-8) applies to the object as defined in the AUTOSAR Glossary: "An executable unit managed by an operating system scheduler that has its own name space and resources (including memory) protected against the use by other processes."

dIf [ARTI](#page-5-10) is enabled then the OS/ARTI Adapter should call [ArtiProcessSwitch](#page-24-2)

• The parameter [callingContext](#page-24-3) shall be set to the [CallingContext](#page-19-0) which

• The parameter [coreId](#page-24-4) shall be set to the coreId the current process is scheduled

• The parameter [nextId](#page-24-5) shall be set to the operating system specific process ID

dIf [ARTI](#page-5-10) is enabled then the OS/ARTI Adapter shall call [ArtiProcessCreate](#page-24-6) when-

• The parameter [callingContext](#page-24-7) shall be set to the [CallingContext](#page-19-0) which

• The parameter [coreId](#page-24-8) shall be set to the coreId the process is scheduled on.

• The parameter [processId](#page-24-9) shall be set to the operating system specific process

• If there is a parent process then the parameter [parentId](#page-24-10) shall be set to the operating system specific process ID of the process that is the parent of the process created otherwise it shall be set to the operating system specific process

15 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

name.

on.

c

up the initial task list.c

<span id="page-14-0"></span>**4.1.1.3 Process Interface**

Hooks to be called on events related to processes:

*Upstream requirements:* RS\_OSI\_00210

of the next process.

ever an OS process is created.

ID that is created.

*Upstream requirements:* RS\_OSI\_00210

whenever an OS process switch happens.

<span id="page-14-1"></span>**[TR\_OSTI\_00012] ARTI Process Switch Notification**

represents the current interrupt handling.

<span id="page-14-2"></span>**[TR\_OSTI\_00013] ARTI Process Creation Notification**

represents the current interrupt handling.

ID of the process that is being created.

Interface

c

c

c

<span id="page-15-0"></span>**[TR\_OSTI\_00014] ARTI Process Destroy Notification**

represents the current interrupt handling.

<span id="page-15-1"></span>**[TR\_OSTI\_00015] ARTI Process Renaming Notification**

dIf [ARTI](#page-5-10) is enabled then the OS/ARTI Adapter shall call [ArtiProcessDestroy](#page-25-3)

• The parameter [callingContext](#page-25-4) shall be set to the [CallingContext](#page-19-0) which

• The parameter [coreId](#page-25-5) shall be set to the coreId the process is scheduled on.

dIf [ARTI](#page-5-10) is enabled then the OS/ARTI Adapter should call [ArtiProcessRename](#page-25-2)

• The parameter [callingContext](#page-25-7) shall be set to the [CallingContext](#page-19-0) which

• The parameter [processId](#page-25-8) shall be set to the operating system specific process

• The parameter [processName](#page-25-9) shall be set to the operating system specific pro-

dIf [ARTI](#page-5-10) is enabled then the OS/ARTI Adapter should call [ArtiProcessInfo](#page-26-2) for each

• The parameter [callingContext](#page-26-6) shall be set to the [CallingContext](#page-19-0) which

• The parameter [processId](#page-26-7) shall be set to the operating system specific process

• The parameter [parentId](#page-26-8) shall be set to the operating system specific process

16 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

existing process directly after calling [ArtiInit](#page-27-1) or whenever tracing is started.

• The parameter [processId](#page-25-6) shall be set to the operating system specific process

*Upstream requirements:* RS\_OSI\_00210

whenever an OS process ends.

ID of the process.

ID of the process.

Additional interfaces to processes:

*Upstream requirements:* RS\_OSI\_00210

ID of the process.

ID of the parent process.

cess name.

*Upstream requirements:* RS\_OSI\_00210

whenever an OS process is named or renamed.

represents the current interrupt handling.

<span id="page-15-2"></span>**[TR\_OSTI\_00016] ARTI Process Information Notification**

represents the current interrupt handling.

Interface

• The parameter [processName](#page-26-9) shall be set to the operating system specific pro-

This function provides information about process name and parent process. This will

17 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

cess name.

build up the initial process list.c

Interface

<span id="page-17-1"></span>**5 API Specification**

<span id="page-17-2"></span>**5.1 Type Definitions**

<span id="page-17-3"></span>**5.1.1 ArtiVersionInfoType**

*Kind:* struct

d

c

d

c

d

*Upstream requirements:* RS\_OSI\_00210

*Header file:* #include "ara/log/osarti.h" *Forwarding header file:* #include "ara/log/log\_fwd.h"

*Upstream requirements:* RS\_OSI\_00210

*Header file:* #include "ara/log/osarti.h"

*Syntax:* uint32\_t apiVersion; *Description:* The version of the API.

*Upstream requirements:* RS\_OSI\_00210

*Header file:* #include "ara/log/osarti.h"

*Kind:* variable

*Symbol:* buildVersion *Type:* uint32\_t

release.

*Kind:* variable

*Symbol:* apiVersion *Type:* uint32\_t

<span id="page-17-0"></span>*Symbol:* ArtiVersionInfoType

<span id="page-17-4"></span>**[TR\_OSTI\_00516] Definition of API class ArtiVersionInfoType**

*Syntax:* typedef struct {...} ArtiVersionInfoType;

*Description:* Holds information about the ARTI version supported by the OS and the ARTI-driver.

<span id="page-17-5"></span>**[TR\_OSTI\_00518] Definition of API variable ArtiVersionInfoType::apiVersion**

<span id="page-17-6"></span>**[TR\_OSTI\_00519] Definition of API variable ArtiVersionInfoType::buildVersion**

5

18 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

As an input parameter, it specifies the requested version of the API. As an output parameter, it indicates the supported version of the ARTI-driver. Set to 0x01 for the current AUTOSAR

Interface

4

<span id="page-18-1"></span>**[TR\_OSTI\_00521] Definition of API variable ArtiVersionInfoType::productName**

<span id="page-18-0"></span>**[TR\_OSTI\_00520] Definition of API variable ArtiVersionInfoType::vendorName**

output parameter, it is the name of the ARTI driver vendor.

19 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

This is an informal parameter. As an input parameter, it is the build version of the OS part of the driver or the OS build version. As an output parameter, it is the build version of the ARTI driver.

This is an informal parameter. As an input parameter, it is the name of the OS. As an output

This is an informal parameter. As an input parameter, it is the name of the OS vendor. As an

*Syntax:* uint32\_t buildVersion; *Description:* The version of the driver.

*Upstream requirements:* RS\_OSI\_00210

*Header file:* #include "ara/log/osarti.h"

*Upstream requirements:* RS\_OSI\_00210

*Header file:* #include "ara/log/osarti.h"

*Syntax:* const char\* vendorName;

*Kind:* variable

*Symbol:* vendorName *Type:* const char \*

*Description:* The vendor name.

*Syntax:* const char\* productName;

*Description:* The product name of the implementation.

parameter, it is the name of the ARTI driver.

*Kind:* variable

*Symbol:* productName *Type:* const char \*

c

d

c

d

c

Interface

<span id="page-19-0"></span>kInterruptsDisabled= 0 Indicates that the hook is called in a context where interrupts are

Indicates that the called hook may disable interrupts.

Indicates that the called hook cannot disable interrupts.

disabled.

<span id="page-19-1"></span>**5.1.2 CallingContext**

d

*Values:*

c

d

*Upstream requirements:* RS\_OSI\_00210

*Header file:* #include "ara/log/osarti.h" *Forwarding header file:* #include "ara/log/log\_fwd.h"

*Kind:* enumeration

*Symbol:* CallingContext

<span id="page-19-2"></span>**5.2 Callback Notifications**

*Upstream requirements:* RS\_OSI\_00210

*Header file:* #include "ara/log/osarti.h"

<span id="page-19-3"></span>**5.2.1 ArtiTaskSwitch**

*Kind:* function

*Return value:* None *Thread Safety:* reentrant

*Parameters (in):*

*Underlying type:* --

<span id="page-19-9"></span>**[TR\_OSTI\_00515] Definition of API enum CallingContext**

*Syntax:* typedef enum {...} CallingContext;

kInterruptsMayBe Disabled= 1

This is a list of functions provided for other modules.

kInterruptsMayNotBe Disabled= 2

*Description:* Specifies whether interrupts are disabled or can be disabled.

<span id="page-19-8"></span>**[TR\_OSTI\_00502] Definition of API function ArtiTaskSwitch**

<span id="page-19-4"></span>uint32\_t nextId);

*Syntax:* void ArtiTaskSwitch [\(CallingContext](#page-19-0) callingContext, uint32\_t coreId,

<span id="page-19-6"></span>coreId The ID of the core that switches the task.

5

20 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

<span id="page-19-7"></span>nextId The ID of the task that enters the running state.

<span id="page-19-5"></span>callingContext Specifies whether interrupts are disabled or can be disabled.

Interface

4

*Syntax:* void ArtiTaskWait [\(CallingContext](#page-19-0) callingContext, uint32\_t coreId,

<span id="page-20-3"></span>callingContext Specifies whether interrupts are disabled or can be disabled.

<span id="page-20-4"></span>coreId The ID of the core on which the task is running.

<span id="page-20-5"></span>taskId The ID of the task that is entering the wait state.

The OS/ARTI Adapter should call this hook when a task is entering the wait state.

The OS/ARTI Adapter should call this hook when a task enters the running state. This implies that the previous task on this core, which was in the running state, enters the ready state

*Description:* Notifies the tracer about a task switch.

c

d

c

d

<span id="page-20-0"></span>**5.2.2 ArtiTaskWait**

*Kind:* function

*Return value:* None *Thread Safety:* reentrant

<span id="page-20-1"></span>**5.2.3 ArtiTaskRelease**

*Kind:* function

*Upstream requirements:* RS\_OSI\_00210

*Header file:* #include "ara/log/osarti.h"

*Parameters (in):*

*Upstream requirements:* RS\_OSI\_00210

*Header file:* #include "ara/log/osarti.h"

(preemption).

<span id="page-20-9"></span>**[TR\_OSTI\_00503] Definition of API function ArtiTaskWait**

<span id="page-20-2"></span>uint32\_t taskId);

*Description:* Notifies the tracer that a task is entering the wait state.

<span id="page-20-10"></span>**[TR\_OSTI\_00504] Definition of API function ArtiTaskRelease**

<span id="page-20-7"></span><span id="page-20-6"></span>uint32\_t taskId);

*Syntax:* void ArtiTaskRelease [\(CallingContext](#page-19-0) callingContext, uint32\_t coreId,

21 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

<span id="page-20-8"></span>coreId The ID of the core on which the task is running. 5

*Parameters (in):* callingContext Specifies whether interrupts are disabled or can be disabled.

Interface

4

*Syntax:* void ArtiTaskPreempt [\(CallingContext](#page-19-0) callingContext, uint32\_t coreId,

*Description:* Notifies the tracer that a task is leaving the running state and entering the ready state.

22 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

<span id="page-21-3"></span>callingContext Specifies whether interrupts are disabled or can be disabled.

The OS/ARTI Adapter should call this hook when a task is leaving the running state and entering

<span id="page-21-4"></span>coreId The ID of the core on which the task is running.

<span id="page-21-5"></span>taskId The ID of the task that is leaving the running state.

*Description:* Notifies the tracer that a task is leaving the wait state and entering the ready state.

<span id="page-21-6"></span>**[TR\_OSTI\_00505] Definition of API function ArtiTaskPreempt**

<span id="page-21-1"></span>uint32\_t taskId);

the ready state.

the ready state.

*Return value:* None *Thread Safety:* reentrant

<span id="page-21-0"></span>**5.2.4 ArtiTaskPreempt**

*Kind:* function

*Return value:* None *Thread Safety:* reentrant

*Parameters (in):*

*Upstream requirements:* RS\_OSI\_00210

*Header file:* #include "ara/log/osarti.h"

c

d

c

<span id="page-21-2"></span>taskId The ID of the task that is leaving the wait state.

The OS/ARTI Adapter should call this hook when a task is leaving the wait state and entering

Interface

<span id="page-22-0"></span>**5.2.5 ArtiTaskExit**

*Kind:* function

*Return value:* None *Thread Safety:* reentrant

<span id="page-22-1"></span>**5.2.6 ArtiTaskCreate**

*Kind:* function

*Return value:* None *Thread Safety:* reentrant

*Parameters (in):*

*Parameters (in):*

d

c

d

c

*Upstream requirements:* RS\_OSI\_00210

*Header file:* #include "ara/log/osarti.h"

*Description:* Notifies the tracer about a task exit.

*Upstream requirements:* RS\_OSI\_00210

*Header file:* #include "ara/log/osarti.h"

*Description:* Notifies the tracer about the creation of a task.

<span id="page-22-11"></span>**[TR\_OSTI\_00506] Definition of API function ArtiTaskExit**

<span id="page-22-2"></span>uint32\_t taskId);

<span id="page-22-12"></span>**[TR\_OSTI\_00507] Definition of API function ArtiTaskCreate**

*Syntax:* void ArtiTaskExit [\(CallingContext](#page-19-0) callingContext, uint32\_t coreId,

<span id="page-22-5"></span>taskId The ID of the task that is exiting.

<span id="page-22-4"></span>coreId The ID of the core where the task is exiting.

The OS/ARTI Adapter should call this hook when a task is terminated.

*Syntax:* void ArtiTaskCreate [\(CallingContext](#page-19-0) callingContext, uint32\_t coreId,

<span id="page-22-9"></span><span id="page-22-8"></span>coreId The ID of the core that creates the task. processId The ID of the process creating the new task.

<span id="page-22-10"></span>taskId The ID of the task that is being created.

23 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

<span id="page-22-7"></span>callingContext Specifies whether interrupts are disabled or can be disabled.

The OS/ARTI Adapter should call this at the time when the OS creates a new task.

<span id="page-22-6"></span>uint32\_t processId, uint32\_t taskId);

<span id="page-22-3"></span>callingContext Specifies whether interrupts are disabled or can be disabled.

Interface

<span id="page-23-0"></span>**5.2.7 ArtiTaskRename**

*Kind:* function

*Return value:* None *Thread Safety:* reentrant

<span id="page-23-1"></span>**5.2.8 ArtiTaskInfo**

*Kind:* function

*Return value:* None *Thread Safety:* reentrant

*Parameters (in):*

*Parameters (in):*

d

c

d

c

*Upstream requirements:* RS\_OSI\_00210

*Header file:* #include "ara/log/osarti.h"

*Description:* Provides a name for a task.

*Upstream requirements:* RS\_OSI\_00210

*Header file:* #include "ara/log/osarti.h"

*Description:* Provides information about an existing task.

<span id="page-23-11"></span>**[TR\_OSTI\_00508] Definition of API function ArtiTaskRename**

const char \*taskName);

<span id="page-23-12"></span>**[TR\_OSTI\_00509] Definition of API function ArtiTaskInfo**

*Syntax:* void ArtiTaskRename [\(CallingContext](#page-19-0) callingContext, uint32\_t taskId,

This function allows users to identify a specific task by its name.

*Syntax:* void ArtiTaskInfo [\(CallingContext](#page-19-0) callingContext, uint32\_t taskId, uint32\_t processId, const char \*taskName);

tracing is started. This will build up the initial task list.

<span id="page-23-7"></span><span id="page-23-2"></span>callingContext Specifies whether interrupts are disabled or can be disabled.

<span id="page-23-10"></span>taskName The name of the task. The string has to be null-terminated.

This function provides information about the task name and parent process. The OS/ARTI Adapter should call this function for each existing task directly after calling ArtiInit(), or whenever

<span id="page-23-8"></span>taskId The ID of the task for which information is provided.

<span id="page-23-9"></span>processId The ID of the process that owns this task.

24 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

<span id="page-23-5"></span>taskId The ID of the task that is being renamed.

<span id="page-23-3"></span>null-terminated.

The OS/ARTI Adapter should call this function to provide a task name for a taskId.

<span id="page-23-4"></span>callingContext Specifies whether interrupts are disabled or can be disabled.

<span id="page-23-6"></span>taskName The name that has to be assigned to the task. The string has to be

Interface

<span id="page-24-0"></span>**5.2.9 ArtiProcessSwitch**

*Kind:* function

*Return value:* None *Thread Safety:* reentrant

<span id="page-24-1"></span>**5.2.10 ArtiProcessCreate**

*Kind:* function

*Return value:* None *Thread Safety:* reentrant

*Parameters (in):*

*Upstream requirements:* RS\_OSI\_00210

*Header file:* #include "ara/log/osarti.h"

*Description:* Notifies the tracer about the creation of a process.

*Parameters (in):*

d

c

d

c

*Upstream requirements:* RS\_OSI\_00210

*Header file:* #include "ara/log/osarti.h"

<span id="page-24-11"></span>**[TR\_OSTI\_00510] Definition of API function ArtiProcessSwitch**

<span id="page-24-2"></span>Id, uint32\_t nextId);

information can be derived from a task switch.

<span id="page-24-12"></span>**[TR\_OSTI\_00511] Definition of API function ArtiProcessCreate**

*Description:* Notifies the tracer about a process switch.

*Syntax:* void ArtiProcessSwitch [\(CallingContext](#page-19-0) callingContext, uint32\_t core

<span id="page-24-4"></span>coreId The ID of the core that switches the process.

The OS/ARTI Adapter should call this hook when a process is switched.

*Syntax:* void ArtiProcessCreate [\(CallingContext](#page-19-0) callingContext, uint32\_t core Id, uint32\_t processId, uint32\_t parentId);

> <span id="page-24-9"></span><span id="page-24-8"></span>coreId The ID of the core that creates the process. processId The ID of the process that is being created.

25 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

<span id="page-24-6"></span>parentId is not used.

<span id="page-24-7"></span>callingContext Specifies whether interrupts are disabled or can be disabled.

<span id="page-24-10"></span>parentId Optional ID of the parent process. If parentId == processId, then

The OS/ARTI Adapter should call this at the time when the OS creates a new process.

<span id="page-24-5"></span>nextId The ID of the process that gets the CPU resources.

<span id="page-24-3"></span>callingContext Specifies whether interrupts are disabled or can be disabled.

This hook is called when the CPU resources are switched to another process. Usually, this

Interface

<span id="page-25-0"></span>**5.2.11 ArtiProcessDestroy**

*Kind:* function

*Return value:* None *Thread Safety:* reentrant

<span id="page-25-1"></span>**5.2.12 ArtiProcessRename**

*Kind:* function

*Return value:* None *Thread Safety:* reentrant

*Parameters (in):*

*Upstream requirements:* RS\_OSI\_00210

*Header file:* #include "ara/log/osarti.h"

*Description:* Provides a name for a process.

*Parameters (in):*

d

c

d

c

*Upstream requirements:* RS\_OSI\_00210

*Header file:* #include "ara/log/osarti.h"

<span id="page-25-10"></span>**[TR\_OSTI\_00512] Definition of API function ArtiProcessDestroy**

<span id="page-25-3"></span>Id, uint32\_t processId);

*Description:* Notifies the tracer about the destruction of a process.

<span id="page-25-11"></span>**[TR\_OSTI\_00513] Definition of API function ArtiProcessRename**

*Syntax:* void ArtiProcessRename [\(CallingContext](#page-19-0) callingContext, uint32\_t processId, const char \*processName);

This name is needed to identify a certain process by the user.

<span id="page-25-7"></span>callingContext Specifies whether interrupts are disabled or can be disabled.

<span id="page-25-9"></span>processName The name that has to be assigned to the process. The string has to

<span id="page-25-8"></span>processId The ID of the process that is being renamed.

<span id="page-25-2"></span>be null-terminated.

The OS/ARTI Adapter should call this function to provide a process name.

26 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

*Syntax:* void ArtiProcessDestroy [\(CallingContext](#page-19-0) callingContext, uint32\_t core

<span id="page-25-6"></span>processId The ID of the process that is to be destroyed.

The OS/ARTI Adapter should call this hook when the process is destroyed.

<span id="page-25-5"></span><span id="page-25-4"></span>callingContext Specifies whether interrupts are disabled or can be disabled. coreId The ID of the core that destroys the memory context.

Interface

<span id="page-26-0"></span>**5.2.13 ArtiProcessInfo**

*Kind:* function

*Return value:* None *Thread Safety:* reentrant

<span id="page-26-1"></span>**5.2.14 ArtiVersionInfo**

*Kind:* function

*Upstream requirements:* RS\_OSI\_00210

*Header file:* #include "ara/log/osarti.h"

*Return value:* ArtiVersionInfoType

*Thread Safety:* reentrant

const \*const

*Parameters (in):*

d

c

d

*Upstream requirements:* RS\_OSI\_00210

*Header file:* #include "ara/log/osarti.h"

*Description:* Provides information about an existing process.

<span id="page-26-11"></span>**[TR\_OSTI\_00517] Definition of API function ArtiVersionInfo**

<span id="page-26-10"></span>**[TR\_OSTI\_00514] Definition of API function ArtiProcessInfo**

*Syntax:* void ArtiProcessInfo [\(CallingContext](#page-19-0) callingContext, uint32\_t process Id, uint32\_t parentId, const char \*processName);

whenever tracing is started. This will build up the initial process list.

*Syntax:* ArtiVersionInfoType const \*const ArtiVersionInfo [\(CallingContext](#page-19-0)

*Parameters (in):* callingContext Specifies whether interrupts are disabled or can be disabled.

<span id="page-26-3"></span>5

27 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

<span id="page-26-4"></span>callingContext, ArtiVersionInfoType const \*const versionInfoPtr);

<span id="page-26-5"></span>versionInfoPtr Constant pointer to a constant [ArtiVersionInfoType](#page-17-0) holding the values of the operating system.

the the values of the ARTI-driver.

Constant pointer to a constant [ArtiVersionInfoType](#page-17-0) holding

<span id="page-26-8"></span>parentId The ID of the parent process.

<span id="page-26-7"></span><span id="page-26-6"></span>callingContext Specifies whether interrupts are disabled or can be disabled. processId The ID of the process for which information is provided.

<span id="page-26-9"></span>processName The name of the process. The string has to be null-terminated.

This function provides information about the process name and parent process. The OS/ARTI Adapter should call this function for each existing process directly after calling ArtiInit(), or

<span id="page-26-2"></span>Interface

4

The OS/ARTI Adapter should call this function just before [ArtiInit](#page-27-1) is called.

Ptr->apiVersion is filled by the OS with the highest supported version of the OS. The driver returns a pointer to a filled [ArtiVersionInfoType](#page-17-0) with the values of the ARTI-driver. The returned apiVersion should be adapted to the version of the OS if possible. If

this is not possible, then the highest supported version of the driver is filled.

is not supported, then there is a mismatch and tracing cannot happen.

• Identical, then tracing is possible and can start with [ArtiInit](#page-27-1).

the ARTI-driver returns the same apiVersion that it got from the OS.

When the apiVersion of the OS and the ARTI-driver are:

It is used to assure the compatibility of the OS and the ARTI-driver. The apiVersion of the OS and the returned apiVersion of the ARTI-driver must be equal for further using these hooks. When this function is called, versionInfoPtr is filled with the OS-related values. The versionInfo

• OS apiVersion is higher than the ARTI-driver apiVersion, then the OS checks whether this is also supported. In this case, it calls ArtiVersionInfo again with an adapted major version. If it

ArtiVersionInfo is called once or twice. The ARTI-driver knows whether tracing is possible when

<span id="page-27-2"></span><span id="page-27-1"></span>The OS/ARTI Adapter should call this function when it is started in the system. It may be used to

• OS apiVersion is lower than the ARTI-driver apiVersion, then tracing is not possible.

*Description:* Assures compatibility between the OS and the ARTI-driver.

<span id="page-27-3"></span>**[TR\_OSTI\_00500] Definition of API function ArtiInit**

*Syntax:* void ArtiInit [\(CallingContext](#page-19-0) callingContext);

*Parameters (in):* callingContext Specifies whether interrupts are disabled or can be disabled.

28 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

initialize the trace driver implementing the adapter.

*Upstream requirements:* RS\_OSI\_00210

*Header file:* #include "ara/log/osarti.h"

*Description:* Initializes the OS/ARTI Adapter.

*Kind:* function

*Return value:* None *Thread Safety:* reentrant

c

d

c

<span id="page-27-0"></span>**5.2.15 ArtiInit**

Interface

<span id="page-28-0"></span>**5.2.16 ArtiCleanup**

*Kind:* function

*Return value:* None *Thread Safety:* reentrant

d

c

*Upstream requirements:* RS\_OSI\_00210

*Header file:* #include "ara/log/osarti.h"

*Description:* Cleans up the OS/ARTI Adapter.

<span id="page-28-3"></span>**[TR\_OSTI\_00501] Definition of API function ArtiCleanup**

*Syntax:* void ArtiCleanup [\(CallingContext](#page-19-0) callingContext);

memory or flush pending messages.

*Parameters (in):* callingContext Specifies whether interrupts are disabled or can be disabled.

29 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

<span id="page-28-2"></span>The OS/ARTI Adapter should call this function when it is stopped. It may be used to free local

<span id="page-28-1"></span>Interface

<span id="page-29-1"></span>**A.1 Change History of this document according to AUTOSAR Re-**

<span id="page-29-0"></span>**A Change History**

**lease R24-11**

**Number Heading**

[\[TR\\_OSTI\\_00001\]](#page-9-1) ARTI Version Info [\[TR\\_OSTI\\_00002\]](#page-10-2) ARTI Initialisation [\[TR\\_OSTI\\_00003\]](#page-10-3) ARTI Cleanup

none

<span id="page-29-2"></span>**A.1.1 Added Specification Items in R24-11**

<span id="page-29-3"></span>**A.1.2 Changed Specification Items in R24-11**

[\[TR\\_OSTI\\_00004\]](#page-11-0) ARTI Task Switch Notification [\[TR\\_OSTI\\_00005\]](#page-11-1) ARTI Task Wait Notification [\[TR\\_OSTI\\_00006\]](#page-12-0) ARTI Task Release Notification [\[TR\\_OSTI\\_00007\]](#page-12-1) ARTI Task Preempt Notification [\[TR\\_OSTI\\_00008\]](#page-12-2) ARTI Task Exit Notification [\[TR\\_OSTI\\_00009\]](#page-13-0) ARTI Task Creation Notification [\[TR\\_OSTI\\_00010\]](#page-13-1) ARTI Task Renaming Notification [\[TR\\_OSTI\\_00011\]](#page-13-2) ARTI Task Information Notification [\[TR\\_OSTI\\_00012\]](#page-14-1) ARTI Process Switch Notification [\[TR\\_OSTI\\_00013\]](#page-14-2) ARTI Process Creation Notification [\[TR\\_OSTI\\_00014\]](#page-15-0) ARTI Process Destroy Notification [\[TR\\_OSTI\\_00015\]](#page-15-1) ARTI Process Renaming Notification [\[TR\\_OSTI\\_00016\]](#page-15-2) ARTI Process Information Notification

[\[TR\\_OSTI\\_00500\]](#page-27-3) Definition of API function ArtiInit [\[TR\\_OSTI\\_00501\]](#page-28-3) Definition of API function ArtiCleanup [\[TR\\_OSTI\\_00502\]](#page-19-8) Definition of API function ArtiTaskSwitch [\[TR\\_OSTI\\_00503\]](#page-20-9) Definition of API function ArtiTaskWait [\[TR\\_OSTI\\_00504\]](#page-20-10) Definition of API function ArtiTaskRelease [\[TR\\_OSTI\\_00505\]](#page-21-6) Definition of API function ArtiTaskPreempt [\[TR\\_OSTI\\_00506\]](#page-22-11) Definition of API function ArtiTaskExit [\[TR\\_OSTI\\_00507\]](#page-22-12) Definition of API function ArtiTaskCreate [\[TR\\_OSTI\\_00508\]](#page-23-11) Definition of API function ArtiTaskRename [\[TR\\_OSTI\\_00509\]](#page-23-12) Definition of API function ArtiTaskInfo

[\[TR\\_OSTI\\_00510\]](#page-24-11) Definition of API function ArtiProcessSwitch

5

30 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

Interface

4

**Table A.1: Changed Specification Items in R24-11**

<span id="page-30-1"></span>**A.2 Change History of this document according to AUTOSAR Re-**

5

31 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

[\[TR\\_OSTI\\_00511\]](#page-24-12) Definition of API function ArtiProcessCreate [\[TR\\_OSTI\\_00512\]](#page-25-10) Definition of API function ArtiProcessDestroy [\[TR\\_OSTI\\_00513\]](#page-25-11) Definition of API function ArtiProcessRename [\[TR\\_OSTI\\_00514\]](#page-26-10) Definition of API function ArtiProcessInfo [\[TR\\_OSTI\\_00515\]](#page-19-9) Definition of API enum CallingContext [\[TR\\_OSTI\\_00516\]](#page-17-4) Definition of API class ArtiVersionInfoType [\[TR\\_OSTI\\_00517\]](#page-26-11) Definition of API function ArtiVersionInfo

<span id="page-30-0"></span>**A.1.3 Deleted Specification Items in R24-11**

<span id="page-30-2"></span>**A.2.1 Added Specification Items in R23-11**

[\[TR\\_OSTI\\_00004\]](#page-11-0) ARTI Task Switch Notification [\[TR\\_OSTI\\_00005\]](#page-11-1) ARTI Task Wait Notification [\[TR\\_OSTI\\_00006\]](#page-12-0) ARTI Task Release Notification [\[TR\\_OSTI\\_00007\]](#page-12-1) ARTI Task Preempt Notification [\[TR\\_OSTI\\_00008\]](#page-12-2) ARTI Task Exit Notification [\[TR\\_OSTI\\_00009\]](#page-13-0) ARTI Task Creation Notification [\[TR\\_OSTI\\_00010\]](#page-13-1) ARTI Task Renaming Notification [\[TR\\_OSTI\\_00011\]](#page-13-2) ARTI Task Information Notification [\[TR\\_OSTI\\_00012\]](#page-14-1) ARTI Process Switch Notification

**lease R23-11**

**Number Heading**

[\[TR\\_OSTI\\_00001\]](#page-9-1) ARTI Version Info [\[TR\\_OSTI\\_00002\]](#page-10-2) ARTI Initialisation [\[TR\\_OSTI\\_00003\]](#page-10-3) ARTI Cleanup

none

[\[TR\\_OSTI\\_00518\]](#page-17-5) Definition of API variable ArtiVersionInfoType::apiVersion [\[TR\\_OSTI\\_00519\]](#page-17-6) Definition of API variable ArtiVersionInfoType::buildVersion [\[TR\\_OSTI\\_00520\]](#page-18-0) Definition of API variable ArtiVersionInfoType::vendorName [\[TR\\_OSTI\\_00521\]](#page-18-1) Definition of API variable ArtiVersionInfoType::productName

**Number Heading**

Interface

4

**Number Heading**

[\[TR\\_OSTI\\_00013\]](#page-14-2) ARTI Process Creation Notification [\[TR\\_OSTI\\_00014\]](#page-15-0) ARTI Process Destroy Notification [\[TR\\_OSTI\\_00015\]](#page-15-1) ARTI Process Renaming Notification [\[TR\\_OSTI\\_00016\]](#page-15-2) ARTI Process Information Notification

[\[TR\\_OSTI\\_00500\]](#page-27-3) Definition of API function ArtiInit [\[TR\\_OSTI\\_00501\]](#page-28-3) Definition of API function ArtiCleanup [\[TR\\_OSTI\\_00502\]](#page-19-8) Definition of API function ArtiTaskSwitch [\[TR\\_OSTI\\_00503\]](#page-20-9) Definition of API function ArtiTaskWait [\[TR\\_OSTI\\_00504\]](#page-20-10) Definition of API function ArtiTaskRelease [\[TR\\_OSTI\\_00505\]](#page-21-6) Definition of API function ArtiTaskPreempt [\[TR\\_OSTI\\_00506\]](#page-22-11) Definition of API function ArtiTaskExit [\[TR\\_OSTI\\_00507\]](#page-22-12) Definition of API function ArtiTaskCreate [\[TR\\_OSTI\\_00508\]](#page-23-11) Definition of API function ArtiTaskRename [\[TR\\_OSTI\\_00509\]](#page-23-12) Definition of API function ArtiTaskInfo

[\[TR\\_OSTI\\_00510\]](#page-24-11) Definition of API function ArtiProcessSwitch [\[TR\\_OSTI\\_00511\]](#page-24-12) Definition of API function ArtiProcessCreate [\[TR\\_OSTI\\_00512\]](#page-25-10) Definition of API function ArtiProcessDestroy [\[TR\\_OSTI\\_00513\]](#page-25-11) Definition of API function ArtiProcessRename [\[TR\\_OSTI\\_00514\]](#page-26-10) Definition of API function ArtiProcessInfo [\[TR\\_OSTI\\_00515\]](#page-19-9) Definition of API enum CallingContext [\[TR\\_OSTI\\_00516\]](#page-17-4) Definition of API class ArtiVersionInfoType [\[TR\\_OSTI\\_00517\]](#page-26-11) Definition of API function ArtiVersionInfo

<span id="page-31-0"></span>**A.2.2 Changed Specification Items in R23-11**

<span id="page-31-1"></span>**A.2.3 Deleted Specification Items in R23-11**

none

none

[\[TR\\_OSTI\\_00518\]](#page-17-5) Definition of API variable ArtiVersionInfoType::apiVersion [\[TR\\_OSTI\\_00519\]](#page-17-6) Definition of API variable ArtiVersionInfoType::buildVersion [\[TR\\_OSTI\\_00520\]](#page-18-0) Definition of API variable ArtiVersionInfoType::vendorName [\[TR\\_OSTI\\_00521\]](#page-18-1) Definition of API variable ArtiVersionInfoType::productName

**Table A.2: Added Specification Items in R23-11**

32 of 32 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

Interface