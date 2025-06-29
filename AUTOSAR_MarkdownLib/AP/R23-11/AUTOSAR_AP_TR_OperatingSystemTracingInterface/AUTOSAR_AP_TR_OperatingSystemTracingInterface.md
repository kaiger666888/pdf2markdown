System Tracing Interface

• Initial release

**Document Title** Technical Report on Operating

**Document Change History**

1 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1083

Interface

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Interface

[1 Introduction](#page-3-0) 4

[2 Definition of terms and acronyms](#page-4-0) 5

[3 Related Documentation](#page-5-0) 6

[4 Functional Specification](#page-6-0) 7

[5 API Specification](#page-15-0) 16

[A Change History](#page-26-0) 27

3 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

[R23-11](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [A.1.1 Added Specification Items in R23-11](#page-26-2) . . . . . . . . . . . . . . . 27 [A.1.2 Changed Specification Items in R23-11](#page-27-0) . . . . . . . . . . . . . 28 [A.1.3 Deleted Specification Items in R23-11](#page-27-1) . . . . . . . . . . . . . . 28

[A.1 Change History of this document according to AUTOSAR Release](#page-26-1)

[5.1 Type Definitions](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.1.1 ArtiVersionInfoType](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.1.2 CallingContext](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.2 Callback Notifications](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.2.1 ArtiTaskSwitch](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.2.2 ArtiTaskWait](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.2.3 ArtiTaskRelease](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.2.4 ArtiTaskPreempt](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.2.5 ArtiTaskExit](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.2.6 ArtiTaskCreate](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.2.7 ArtiTaskRename](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.2.8 ArtiTaskInfo](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.2.9 ArtiProcessSwitch](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.2.10 ArtiProcessCreate](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.2.11 ArtiProcessDestroy](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . 23 [5.2.12 ArtiProcessRename](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . 23 [5.2.13 ArtiProcessInfo](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [5.2.14 ArtiVersionInfo](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [5.2.15 ArtiInit](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [5.2.16 ArtiCleanup](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25

[4.1 ARTI Tracing Interface](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.1.1 OS/ARTI Adapter](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.1.1.1 Adapter Management](#page-8-0) . . . . . . . . . . . . . . . . . . 9 [4.1.1.2 Task Interface](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . 10 [4.1.1.3 Process Interface](#page-12-0) . . . . . . . . . . . . . . . . . . . . . 13

[1.1 Objectives](#page-3-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 [1.2 Scope](#page-3-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4

[2.1 Acronyms and abbreviations](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Contents**

Interface

This technical report provides additional information to the Operating System Tracing

The goal is to provide an API that can be used at a very low level to trace tasks and processes. It is at a very low level to have no or minimal impact on the runtime behavior of the application. The recorded information is used to determine timing information of

Based on the timing information, the timing requirements, such as CPU time, deadlines, accuracy of periodicity can be analyzed. In addition, time consumption can be broken down to specific parts of the application, and timing dependencies and locks

This report is related to the operating system of the adaptive platform. The API is used by stack and trace tool vendors. It is not intended to be used by an application

The API is intended to be used at driver level of the operating system. Processes and tasks cannot be traced at application level or middleware level because this would

4 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

<span id="page-3-0"></span>**1 Introduction**

<span id="page-3-1"></span>**1.1 Objectives**

the software.

can be shown.

<span id="page-3-2"></span>**1.2 Scope**

engineer.

Interface of the AUTOSAR Standard.

influence the runtime behavior of the system.

Interface

<span id="page-4-0"></span>**2 Definition of terms and acronyms**

<span id="page-4-1"></span>**2.1 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

<span id="page-4-10"></span><span id="page-4-3"></span><span id="page-4-2"></span>Adaptive Application see [\[1\]](#page-5-1) AUTOSAR Glossary ARTI see [\[1\]](#page-5-1) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[1\]](#page-5-1) AUTOSAR Glossary Executable see [\[1\]](#page-5-1) AUTOSAR Glossary

<span id="page-4-6"></span><span id="page-4-4"></span>Machine see [\[1\]](#page-5-1) AUTOSAR Glossary Manifest see [\[1\]](#page-5-1) AUTOSAR Glossary

<span id="page-4-12"></span><span id="page-4-8"></span>Process see [\[1\]](#page-5-1) AUTOSAR Glossary Task see [\[1\]](#page-5-1) AUTOSAR Glossary

<span id="page-4-11"></span><span id="page-4-7"></span>Execution Management [\[2\]](#page-5-2) The element of the [AUTOSAR Adaptive Platform](#page-4-2) responsible for the ordered

started instance of that [Executable](#page-4-7).

<span id="page-4-9"></span>Modelled Process A [Modelled Process](#page-4-9) is an instance of an [Executable](#page-4-7) to be executed on a

Operating System Software responsible for managing [Processes](#page-4-8) on a [Machine](#page-4-6) and for providing an interface to hardware resources.

In case of POSIX a task is called thread. **Table 2.1: Acronyms and abbreviations used in the scope of this Document**

5 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

<span id="page-4-5"></span>Execution Manifest [Manifest](#page-4-4) file to configure execution of an [Adaptive Application](#page-4-3). An

[Applications](#page-4-3).

startup and shutdown of the [AUTOSAR Adaptive Platform](#page-4-2) and [Adaptive](#page-4-3)

[Execution Manifest](#page-4-5) is created at integration time and deployed onto a [Machine](#page-4-6) together with the [Executable](#page-4-7) to which it is attached. It supports the integration of the [Executable](#page-4-7) code and describes the configuration properties (startup parameters, resource group assignment etc.) of each [Process](#page-4-8), i.e.

[Machine](#page-4-6) and has a 1:1 association with the ARXML/Meta-Model element Process. This document also uses the term process (without the "modelled"

prefix) to refer to the OS concept of a running process.

Interface

<span id="page-5-0"></span>**3 Related Documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-5-2"></span>[2] Specification of Execution Management

AUTOSAR\_AP\_SWS\_ExecutionManagement

6 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

<span id="page-5-1"></span>[1] Glossary

Interface

<span id="page-6-3"></span>ARTI OS/ARTI API (light weight C API)

<span id="page-6-0"></span>**4 Functional Specification**

OS/ARTI Adapter

and shall be provided by the tracing tool vendor.

nothing (in case of a macro) or call an empty function.

OS/ARTI Driver

The so-called "OS/ARTI Adapter" provides the trace points at OS level. It is used to understand, verify and visualize the timing behavior of the OS. The [ARTI](#page-4-10) trace hooks

[Figure](#page-6-3) [4.1](#page-6-3) illustrates the Layout of the OS/ARTI driver containing the OS/ARTI Adapter.

**Figure 4.1: Layout of the OS/ARTI Driver**

The implementation of the [ARTI](#page-4-10) hooks themselves depends on the tracing mechanism

The [ARTI](#page-4-10) hook interface is designed to be usable as a C macro expansion or as a C function. If no tracing mechanism is available, the [ARTI](#page-4-10) hooks may be expanded to

The [ARTI](#page-4-10) interface follows the two-level approach of AUTOSAR, where a "task" is a schedulable unit (in OSes often called "thread"), and a "process" is a mandatory

7 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

environment holding several tasks. An example system is shown in [Figure](#page-7-0) [4.2.](#page-7-0)

Operating System Trace Tool

themselves form a standardized interface that is specified by the API below.

<span id="page-6-1"></span>**4.1 ARTI Tracing Interface**

<span id="page-6-2"></span>**4.1.1 OS/ARTI Adapter**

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

An [ARTI](#page-4-10) interface carries some of these parameters:

interrupts are disabled,

dling.

rupts,

the hook

interrupts

Process 1

Process 3

Process 5

Process 10

<span id="page-7-0"></span>**Figure 4.2: Example of Process - Task/Thread Model**

• callingContext: type [CallingContext](#page-16-1) represents the current interrupt han-

**–** kInterruptsDisabled indicates that the hook gets called in a context where

**–** kInterruptsMayBeDisabled indicates that the called hook may disable inter-

**–** kInterruptsMayNotBeDisabled indicates that the called hook cannot disable

• coreId: type uint32\_t, specifies the ID of the core where the event happens

• taskId: type uint32\_t, specifies the task ID of the task belonging to the hook

8 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

• processId: type uint32\_t, specifies the process ID of the process belonging to

create Thread

create Thread

create Thread

create Thread

Interface

Both taskId and processId are IDs representing a task or a process within the OS- /ARTI API. A taskId or processId is used by [ARTI](#page-4-10) over a tracing run and is derived from the OS internal task or process ID. The derivation is a not specified implementation detail and should closely match the OS internal ID. The meaning of these IDs can be derived from the task/process name given by [ArtiTaskInfo](#page-20-2)/[ArtiProcessInfo](#page-23-2) or [ArtiTaskRename](#page-20-3)/[ArtiProcessRename](#page-22-2). The processId can be mapped by a trace tool to [AUTOSAR Adaptive Platform](#page-4-2) [Modelled Processes](#page-4-9) using the [Ex](#page-4-5)[ecution Manifest](#page-4-5) when also ExecutionManagerProccessStateChangeMsg mes-

<span id="page-8-1"></span>**[TR\_OSTI\_00001]**{DRAFT} **ARTI Version Info** dIf [ARTI](#page-4-10) is used then the OS/ARTI Adapter shall call [ArtiVersionInfo](#page-23-3) when the OS/ARTI Adapter is started in the

• The parameter [callingContext](#page-23-4) shall be set to the [CallingContext](#page-16-1) which

• The parameter [versionInfoPtr](#page-23-5) shall be set to the [ArtiVersionInfoType](#page-15-3)

It is used to confirm the version of API between OS and ARTI-driver.c*(RS\_OSI\_00210)*

The OS/ARTI Adapter shall call this function just before [ArtiInit](#page-24-2) is called. It is used to assure the compatibility of the OS and the ARTI-driver whereby the apiVersion of the OS and the returned apiVersion of the ARTI-driver must be equal for further using these hooks. When this function is called, versionInfoPtr is filled with the OS related values. The versionInfoPtr->apiVersion is filled by the OS with the highest supported version of the OS. The driver returns a pointer to a filled [ArtiVersionInfoType](#page-15-3) with the values of the ARTI-driver. The returned apiVersion should be adapted to the version of the OS if possible. If this is not possible, then the highest supported version

• OS apiVersion is higher than ARTI-driver apiVersion, then the OS checks whether this is also supported. In this case it calls [ArtiVersionInfo](#page-23-3) again with an adapted major version. If it is not supported then there is a mismatch and tracing

• OS apiVersion is lower than ARTI-driver apiVersion, then tracing is not possible.

[ArtiVersionInfo](#page-23-3) is called once or twice. The ARTI-driver knows whether trace is

9 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

possible when ARTI-driver returned the same apiVersion that it got from the OS.

sages of the [Execution Management](#page-4-11) are traced.

represents the current interrupt handling.

The following interfaces are used for managing the OS/ARTI Adapter.

of the driver is filled. When the apiVersion of OS and ARTI-driver are

• identical, then tracing is possible and can start with [ArtiInit](#page-24-2)

<span id="page-8-0"></span>**4.1.1.1 Adapter Management**

provided by the OS.

can not happen.

system.

Interface

<span id="page-9-2"></span>**[TR\_OSTI\_00002]**{DRAFT} **ARTI Initialisation** dIf [ARTI](#page-4-10) is used then the OS/ARTI

It may be used to initialize the trace driver implementing the adapter.c*(RS\_OSI\_00210)*

<span id="page-9-3"></span>**[TR\_OSTI\_00003]**{DRAFT} **ARTI Cleanup** dIf [ARTI](#page-4-10) is used then the OS/ARTI Adapter

The term [Task](#page-4-12) applies to the object as defined in the AUTOSAR Glossary: "A Task is the smallest schedulable unit managed by the OS. The OS decides when which task

<span id="page-9-1"></span>**Figure 4.3: Minimal state machine of a task**

**Waiting** The task is waiting for an event, semaphore, a different thread or different OS

10 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

The minimal state machine for a single task has the states:

**Ready** The task is ready and can be scheduled for running.

object. The task can not be scheduled for running.

**Running** The task is being executed.

The trace events of a task shall follow the state machine in [Figure](#page-9-1) [4.3.](#page-9-1)

• The parameter [callingContext](#page-24-5) shall be set to the [CallingContext](#page-16-1) which

• The parameter [callingContext](#page-24-3) shall be set to the [CallingContext](#page-16-1) which

Adapter shall call [ArtiInit](#page-24-2) right after the version of API is being confirmed.

represents the current interrupt handling.

represents the current interrupt handling.

c*(RS\_OSI\_00210)*

<span id="page-9-0"></span>**4.1.1.2 Task Interface**

can run on the CPU of the ECU."

shall call [ArtiCleanup](#page-24-4) when the OS/ARTI Adapter is stopped.

Interface

For an OS that does not support or differentiate between Ready state and Waiting state, the [ARTI](#page-4-10) trace hooks for tracing switches between Ready and Running shall be

<span id="page-10-0"></span>**[TR\_OSTI\_00004]**{DRAFT} **ARTI Task Switch Notification** dIf [ARTI](#page-4-10) is enabled then the OS/ARTI Adapter shall call [ArtiTaskSwitch](#page-17-3) whenever an OS task enters the

• The parameter [callingContext](#page-17-4) shall be set to the [CallingContext](#page-16-1) which

• The parameter [coreId](#page-17-5) shall be set to the coreId the current task is scheduled

• The parameter [nextId](#page-17-6) shall be set to the operating system specific task ID of

On a single CPU there can be only one task in running state. The other tasks have to be terminated or have to be in waiting or ready state. This implies that at a task switch the previous task that was running left the running state and the OS/ARTI Adapter called the related API [ArtiTaskWait](#page-17-7), [ArtiTaskPreempt](#page-18-2) or [ArtiTaskExit](#page-19-2) before.

<span id="page-10-1"></span>**[TR\_OSTI\_00005]**{DRAFT} **ARTI Task Wait Notification** dIf [ARTI](#page-4-10) is enabled then the OS/ARTI Adapter should call [ArtiTaskWait](#page-17-7) whenever an OS task is entering waiting

• The parameter [callingContext](#page-17-8) shall be set to the [CallingContext](#page-16-1) which

• The parameter [taskId](#page-17-10) shall be set to the operating system specific task ID of

<span id="page-10-2"></span>**[TR\_OSTI\_00006]**{DRAFT} **ARTI Task Release Notification** dIf [ARTI](#page-4-10) is enabled then the OS/ARTI Adapter should call [ArtiTaskRelease](#page-18-3) whenever an OS task state

• The parameter [callingContext](#page-18-4) shall be set to the [CallingContext](#page-16-1) which

• The parameter [taskId](#page-18-6) shall be set to the operating system specific task ID of

11 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

• The parameter [coreId](#page-18-5) shall be set to the coreId the task is scheduled on.

• The parameter [coreId](#page-17-9) shall be set to the coreId the task is scheduled on.

mandatory, and [ARTI](#page-4-10) trace hooks for switching to Waiting state are optional.

Hooks to be called on events related to tasks:

represents the current interrupt handling.

represents the current interrupt handling.

represents the current interrupt handling.

running state.

on.

the next task.

c*(RS\_OSI\_00210)*

the task.

c*(RS\_OSI\_00210)*

the task.

c*(RS\_OSI\_00210)*

changes from waiting to ready.

state.

Interface

<span id="page-11-0"></span>**[TR\_OSTI\_00007]**{DRAFT} **ARTI Task Preempt Notification** dIf [ARTI](#page-4-10) is enabled then the OS/ARTI Adapter should call [ArtiTaskPreempt](#page-18-2) whenever an OS task state

• The parameter [callingContext](#page-18-7) shall be set to the [CallingContext](#page-16-1) which

• The parameter [taskId](#page-18-9) shall be set to the operating system specific task ID of

<span id="page-11-1"></span>**[TR\_OSTI\_00008]**{DRAFT} **ARTI Task Exit Notification** dIf [ARTI](#page-4-10) is enabled then the

• The parameter [coreId](#page-19-4) shall be set to the coreId the task is scheduled on.

• The parameter [callingContext](#page-19-3) shall be set to the [CallingContext](#page-16-1) which

• The parameter [taskId](#page-19-5) shall be set to the operating system specific task ID of

<span id="page-11-2"></span>**[TR\_OSTI\_00009]**{DRAFT} **ARTI Task Creation Notification** dIf [ARTI](#page-4-10) is enabled then the OS/ARTI Adapter shall call [ArtiTaskCreate](#page-19-6) whenever an OS task is created.

• The parameter [coreId](#page-19-8) shall be set to the coreId the task is scheduled on.

• The parameter [callingContext](#page-19-7) shall be set to the [CallingContext](#page-16-1) which

• The parameter [processId](#page-19-9) shall be set to the operating system specific process

• The parameter [taskId](#page-19-10) shall be set to the operating system specific task ID of

<span id="page-11-3"></span>**[TR\_OSTI\_00010]**{DRAFT} **ARTI Task Renaming Notification** dIf [ARTI](#page-4-10) is enabled then the OS/ARTI Adapter should call [ArtiTaskRename](#page-20-3) whenever an OS task is

• The parameter [callingContext](#page-20-4) shall be set to the [CallingContext](#page-16-1) which

• The parameter [taskId](#page-20-5) shall be set to the operating system specific task ID of

• The parameter [taskName](#page-20-6) shall be set to the operating system specific task

12 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

OS/ARTI Adapter shall call [ArtiTaskExit](#page-19-2) whenever an OS task terminates.

• The parameter [coreId](#page-18-8) shall be set to the coreId the task is scheduled on.

changes from running to ready.

the task.

c*(RS\_OSI\_00210)*

the task.

c*(RS\_OSI\_00210)*

c*(RS\_OSI\_00210)*

named or renamed.

the task.

name.

represents the current interrupt handling.

represents the current interrupt handling.

represents the current interrupt handling.

represents the current interrupt handling.

the task that is being created.

ID of the process that is the parent of the task.

Interface

<span id="page-12-1"></span>**[TR\_OSTI\_00011]**{DRAFT} **ARTI Task Information Notification** dIf [ARTI](#page-4-10) is enabled then the OS/ARTI Adapter shall call [ArtiTaskInfo](#page-20-2) for each existing task directly after

• The parameter [callingContext](#page-20-7) shall be set to the [CallingContext](#page-16-1) which

• The parameter [taskId](#page-20-8) shall be set to the operating system specific task ID of

• The parameter [processId](#page-20-9) shall be set to the operating system specific process

• The parameter [taskName](#page-20-10) shall be set to the operating system specific task

This function provides information about task name and parent process. This will build

The term [Process](#page-4-8) applies to the object as defined in the AUTOSAR Glossary: "An executable unit managed by an operating system scheduler that has its own name space and resources (including memory) protected against the use by other processes."

<span id="page-12-2"></span>**[TR\_OSTI\_00012]**{DRAFT} **ARTI Process Switch Notification** dIf [ARTI](#page-4-10) is enabled then the OS/ARTI Adapter should call [ArtiProcessSwitch](#page-21-2) whenever an OS process

• The parameter [callingContext](#page-21-3) shall be set to the [CallingContext](#page-16-1) which

• The parameter [coreId](#page-21-4) shall be set to the coreId the current process is scheduled

• The parameter [nextId](#page-21-5) shall be set to the operating system specific process ID

<span id="page-12-3"></span>**[TR\_OSTI\_00013]**{DRAFT} **ARTI Process Creation Notification** dIf [ARTI](#page-4-10) is enabled then the OS/ARTI Adapter shall call [ArtiProcessCreate](#page-21-6) whenever an OS process

• The parameter [callingContext](#page-21-7) shall be set to the [CallingContext](#page-16-1) which

13 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

c*(RS\_OSI\_00210)*

the task.

name.

switch happens.

on.

c*(RS\_OSI\_00210)*

is created.

of the next process.

Additional interfaces to tasks:

calling [ArtiInit](#page-24-2) or whenever tracing is started.

up the initial task list.c*(RS\_OSI\_00210)*

Hooks to be called on events related to processes:

represents the current interrupt handling.

represents the current interrupt handling.

<span id="page-12-0"></span>**4.1.1.3 Process Interface**

represents the current interrupt handling.

ID of the process that is the parent of the task.

Interface

• The parameter [coreId](#page-21-8) shall be set to the coreId the process is scheduled on.

ID of the process that is being created.

represents the current interrupt handling.

represents the current interrupt handling.

represents the current interrupt handling.

ID that is created.

ID of the process.

process is named or renamed.

ID of the process.

Additional interfaces to processes:

ID of the process.

cess name.

c*(RS\_OSI\_00210)*

c*(RS\_OSI\_00210)*

c*(RS\_OSI\_00210)*

ends.

• The parameter [processId](#page-21-9) shall be set to the operating system specific process

• If there is a parent process then the parameter [parentId](#page-21-10) shall be set to the operating system specific process ID of the process that is the parent of the process created otherwise it shall be set to the operating system specific process

<span id="page-13-0"></span>**[TR\_OSTI\_00014]**{DRAFT} **ARTI Process Destroy Notification** dIf [ARTI](#page-4-10) is enabled then the OS/ARTI Adapter shall call [ArtiProcessDestroy](#page-22-3) whenever an OS process

• The parameter [callingContext](#page-22-4) shall be set to the [CallingContext](#page-16-1) which

• The parameter [coreId](#page-22-5) shall be set to the coreId the process is scheduled on.

<span id="page-13-1"></span>**[TR\_OSTI\_00015]**{DRAFT} **ARTI Process Renaming Notification** dIf [ARTI](#page-4-10) is enabled then the OS/ARTI Adapter should call [ArtiProcessRename](#page-22-2) whenever an OS

• The parameter [callingContext](#page-22-7) shall be set to the [CallingContext](#page-16-1) which

• The parameter [processId](#page-22-8) shall be set to the operating system specific process

• The parameter [processName](#page-22-9) shall be set to the operating system specific pro-

<span id="page-13-2"></span>**[TR\_OSTI\_00016]**{DRAFT} **ARTI Process Information Notification** dIf [ARTI](#page-4-10) is enabled then the OS/ARTI Adapter should call [ArtiProcessInfo](#page-23-2) for each existing pro-

• The parameter [callingContext](#page-23-6) shall be set to the [CallingContext](#page-16-1) which

• The parameter [processId](#page-23-7) shall be set to the operating system specific process

14 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

cess directly after calling [ArtiInit](#page-24-2) or whenever tracing is started.

• The parameter [processId](#page-22-6) shall be set to the operating system specific process

Interface

• The parameter [parentId](#page-23-8) shall be set to the operating system specific process

• The parameter [processName](#page-23-9) shall be set to the operating system specific pro-

This function provides information about process name and parent process. This will

15 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

ID of the parent process.

build up the initial process list.c*(RS\_OSI\_00210)*

cess name.

Interface

<span id="page-15-0"></span>**5 API Specification**

<span id="page-15-1"></span>**5.1 Type Definitions**

<span id="page-15-2"></span>**5.1.1 ArtiVersionInfoType**

*Kind:* struct

*Kind:* variable *Symbol:* apiVersion *Type:* uint32\_t

c*(RS\_OSI\_00210)*

c*(RS\_OSI\_00210)*

c*(RS\_OSI\_00210)*

*Kind:* variable *Symbol:* buildVersion *Type:* uint32\_t

**Version** d

**sion** d

<span id="page-15-3"></span>*Symbol:* ArtiVersionInfoType

*Header file:* #include "ara/log/osarti.h"

*Syntax:* uint32\_t apiVersion; *Header file:* #include "ara/log/osarti.h" *Description:* the version of the API

*Syntax:* uint32\_t buildVersion; *Header file:* #include "ara/log/osarti.h" *Description:* the version of the driver

*Syntax:* struct ArtiVersionInfoType {...};

<span id="page-15-4"></span>**[TR\_OSTI\_00516]**{DRAFT} **Definition of API class ArtiVersionInfoType** d

*Description:* Hold information of the ARTI version supported by OS and by the ARTI-driver.

supported version of the ARTI-driver.

<span id="page-15-5"></span>**[TR\_OSTI\_00518]**{DRAFT} **Definition of API variable ArtiVersionInfoType::apiVer-**

<span id="page-15-6"></span>**[TR\_OSTI\_00519]**{DRAFT} **Definition of API variable ArtiVersionInfoType::build**

16 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

As input parameter it covers the requested version of the API. As output parameter it holds the

This is an informal parameter. As input parameter it is the build version of the OS part of the driver or the OS build version. As output parameter it is the build version of the ARTI driver.

Interface

<span id="page-16-4"></span>**[TR\_OSTI\_00521]**{DRAFT} **Definition of API variable ArtiVersionInfo**

<span id="page-16-3"></span>**[TR\_OSTI\_00520]**{DRAFT} **Definition of API variable ArtiVersionInfoType::vendor**

output parameter it is the name of the vendor of the ARTI driver.

disabled

17 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

<span id="page-16-2"></span>**[TR\_OSTI\_00515]**{DRAFT} **Definition of API enum CallingContext** d

This is an informal parameter. As input parameter it is the name of the OS. As output parameter

This is an informal parameter. As input parameter it is the name of the vendor of the OS. As

<span id="page-16-1"></span>kInterruptsDisabled= 0 indicating that the hook gets called in a context where interrupts are

indicating that the called hook may disable interrupts

indicating the called hook can not disable interrupts

**Type::productName** d

c*(RS\_OSI\_00210)*

c*(RS\_OSI\_00210)*

<span id="page-16-0"></span>**5.1.2 CallingContext**

*Underlying type:* –

c*(RS\_OSI\_00210)*

*Values:*

*Kind:* enumeration *Symbol:* CallingContext

*Syntax:* enum class CallingContext {...};

kInterruptsMayBe Disabled= 1

*Header file:* #include "ara/log/osarti.h"

kInterruptsMayNotBe Disabled= 2

*Description:* specifies whether interrupts are disabled or can be disabled

*Kind:* variable *Symbol:* vendorName

*Type:* const char \*

*Description:* the vendor name

*Syntax:* const char\* vendorName; *Header file:* #include "ara/log/osarti.h"

**Name** d

*Kind:* variable *Symbol:* productName

*Type:* const char \*

*Syntax:* const char\* productName; *Header file:* #include "ara/log/osarti.h"

*Description:* the product name of the implementation

it is the name of the ARTI driver.

Interface

<span id="page-17-0"></span>**5.2 Callback Notifications**

<span id="page-17-1"></span>**5.2.1 ArtiTaskSwitch**

*Kind:* function

*Return value:* None *Thread Safety:* re-entrant

c*(RS\_OSI\_00210)*

<span id="page-17-2"></span>**5.2.2 ArtiTaskWait**

*Parameters (in):*

*Kind:* function

*Return value:* None *Thread Safety:* re-entrant

c*(RS\_OSI\_00210)*

*Header file:* #include "ara/log/osarti.h"

*Header file:* #include "ara/log/osarti.h"

*Description:* Notify the tracer about a switch of a task.

*Parameters (in):*

This is a list of functions provided for other modules.

uint32\_t nextId);

<span id="page-17-11"></span>**[TR\_OSTI\_00502]**{DRAFT} **Definition of API function ArtiTaskSwitch** d

*Symbol:* ArtiTaskSwitch(CallingContext callingContext, uint32\_t coreId, uint32\_t nextId)

<span id="page-17-12"></span>**[TR\_OSTI\_00503]**{DRAFT} **Definition of API function ArtiTaskWait** d

*Symbol:* ArtiTaskWait(CallingContext callingContext, uint32\_t coreId, uint32\_t taskId)

<span id="page-17-7"></span>uint32\_t taskId);

*Description:* Notify the tracer that a task is entering the wait state.

*Syntax:* void ArtiTaskWait [\(CallingContext](#page-16-1) callingContext, uint32\_t coreId,

<span id="page-17-10"></span>taskId id of the task that is entering wait state.

18 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

*Syntax:* void ArtiTaskSwitch [\(CallingContext](#page-16-1) callingContext, uint32\_t coreId,

<span id="page-17-5"></span>coreId id of the core that switches the task

<span id="page-17-6"></span>nextId id of the task that enters the running state

<span id="page-17-4"></span>callingContext specifies whether interrupts are disabled or can be disabled.

The OS/ARTI Adapter shall call this hook when a task enters the running state. This implies that the previous task of this core that is in running state enters the ready state (preemption).

<span id="page-17-8"></span>callingContext specifies whether interrupts are disabled or can be disabled.

<span id="page-17-9"></span>coreId coreId of the core that puts the task into wait state.

The OS/ARTI Adapter should call this hook when a task is entering the wait state.

<span id="page-17-3"></span>Interface

<span id="page-18-0"></span>**5.2.3 ArtiTaskRelease**

*Kind:* function

*Return value:* None *Thread Safety:* re-entrant

<span id="page-18-1"></span>**5.2.4 ArtiTaskPreempt**

*Kind:* function

*Return value:* None *Thread Safety:* re-entrant

c*(RS\_OSI\_00210)*

*Header file:* #include "ara/log/osarti.h"

c*(RS\_OSI\_00210)*

*Parameters (in):*

*Header file:* #include "ara/log/osarti.h"

*Parameters (in):*

<span id="page-18-10"></span>**[TR\_OSTI\_00504]**{DRAFT} **Definition of API function ArtiTaskRelease** d

*Symbol:* ArtiTaskRelease(CallingContext callingContext, uint32\_t coreId, uint32\_t taskId)

*Description:* Notify the tracer that a task is leaving the wait state and entering the ready state.

<span id="page-18-11"></span>**[TR\_OSTI\_00505]**{DRAFT} **Definition of API function ArtiTaskPreempt** d

*Symbol:* ArtiTaskPreempt(CallingContext callingContext, uint32\_t coreId, uint32\_t taskId)

*Description:* Notify the tracer that a task is leaving running state and entering ready state.

*Syntax:* void ArtiTaskPreempt [\(CallingContext](#page-16-1) callingContext, uint32\_t coreId,

<span id="page-18-8"></span>coreId id of the core that preempts the task

19 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

<span id="page-18-9"></span>taskId id of the task that is leaving the running state.

uint32\_t taskId);

the ready state.

<span id="page-18-2"></span>uint32\_t taskId);

the ready state.

*Syntax:* void ArtiTaskRelease [\(CallingContext](#page-16-1) callingContext, uint32\_t coreId,

<span id="page-18-6"></span>taskId id of the task that is leaving the wait state.

<span id="page-18-5"></span>coreId coreId of the core that releases the task.

<span id="page-18-4"></span>callingContext specifies whether interrupts are disabled or can be disabled.

The OS/ARTI Adapter should call this hook when a task is leaving the wait state and entering

<span id="page-18-7"></span>callingContext specifies whether interrupts are disabled or can be disabled.

The OS/ARTI Adapter should call this hook when a task is leaving the running state and entering

<span id="page-18-3"></span>Interface

<span id="page-19-0"></span>**5.2.5 ArtiTaskExit**

*Parameters (in):*

*Kind:* function

*Return value:* None *Thread Safety:* re-entrant

c*(RS\_OSI\_00210)*

*Parameters (in):*

<span id="page-19-1"></span>**5.2.6 ArtiTaskCreate**

*Kind:* function

*Return value:* None *Thread Safety:* re-entrant

c*(RS\_OSI\_00210)*

*Header file:* #include "ara/log/osarti.h"

<span id="page-19-6"></span>Id)

*Header file:* #include "ara/log/osarti.h"

*Description:* Notify the tracer about the creation of a task.

*Description:* Notify the tracer about an exit of a task.

<span id="page-19-11"></span>**[TR\_OSTI\_00506]**{DRAFT} **Definition of API function ArtiTaskExit** d

*Symbol:* ArtiTaskExit(CallingContext callingContext, uint32\_t coreId, uint32\_t taskId)

uint32\_t taskId);

*Syntax:* void ArtiTaskExit [\(CallingContext](#page-16-1) callingContext, uint32\_t coreId,

<span id="page-19-4"></span>coreId id of the core that exits the task

The OS/ARTI Adapter shall call this hook when a task is terminated.

*Symbol:* ArtiTaskCreate(CallingContext callingContext, uint32\_t coreId, uint32\_t processId, uint32\_t task

<span id="page-19-7"></span>callingContext specifies whether interrupts are disabled or can be disabled.

The OS/ARTI Adapter shall call this at the time when the OS creates a new task.

*Syntax:* void ArtiTaskCreate [\(CallingContext](#page-16-1) callingContext, uint32\_t coreId,

<span id="page-19-9"></span><span id="page-19-8"></span>coreId id of the core that creates the task processId id of the process creating the new task

<span id="page-19-10"></span>taskId id of the task that is beeing created

20 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

<span id="page-19-5"></span>taskId id of the task that exits

<span id="page-19-12"></span>**[TR\_OSTI\_00507]**{DRAFT} **Definition of API function ArtiTaskCreate** d

uint32\_t processId, uint32\_t taskId);

<span id="page-19-3"></span>callingContext specifies whether interrupts are disabled or can be disabled.

<span id="page-19-2"></span>Interface

<span id="page-20-0"></span>**5.2.7 ArtiTaskRename**

*Kind:* function

*Return value:* None *Thread Safety:* re-entrant

c*(RS\_OSI\_00210)*

<span id="page-20-1"></span>**5.2.8 ArtiTaskInfo**

*Parameters (in):*

*Kind:* function

*Return value:* None *Thread Safety:* re-entrant

c*(RS\_OSI\_00210)*

*Header file:* #include "ara/log/osarti.h"

*Description:* Provide information of an existing task.

<span id="page-20-2"></span>Name)

*Header file:* #include "ara/log/osarti.h" *Description:* Provide a name for a task.

*Parameters (in):*

<span id="page-20-11"></span>**[TR\_OSTI\_00508]**{DRAFT} **Definition of API function ArtiTaskRename** d

const char \*taskName);

*Symbol:* ArtiTaskRename(CallingContext callingContext, uint32\_t taskId, const char \*taskName) *Syntax:* void ArtiTaskRename [\(CallingContext](#page-16-1) callingContext, uint32\_t taskId,

This name is needed to identify a certain task by the user.

<span id="page-20-12"></span>**[TR\_OSTI\_00509]**{DRAFT} **Definition of API function ArtiTaskInfo** d

is started. This will build up the initial task list.

*Symbol:* ArtiTaskInfo(CallingContext callingContext, uint32\_t taskId, uint32\_t processId, const char \*task

<span id="page-20-8"></span>taskId id of the task for which information is provided

<span id="page-20-10"></span>taskName is the task name. The size should not exceed 8 bytes.

<span id="page-20-7"></span>callingContext specifies whether interrupts are disabled or can be disabled.

This function provides information about task name and parent process. The OS/ARTI Adapter should call this function for each existing task directly after calling ArtiInit(), or whenever tracing

*Syntax:* void ArtiTaskInfo [\(CallingContext](#page-16-1) callingContext, uint32\_t taskId, uint32\_t processId, const char \*taskName);

<span id="page-20-9"></span>processId id of the process that owns this task

21 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

<span id="page-20-5"></span>taskId id of the task that is beeing renamed

exceed 8 bytes.

The OS/ARTI Adapter should call this function to provide a task name for a taskId.

<span id="page-20-4"></span>callingContext specifies whether interrupts are disabled or can be disabled.

<span id="page-20-6"></span>taskName is the name that has to be assigned to the task The size should not

<span id="page-20-3"></span>Interface

<span id="page-21-0"></span>**5.2.9 ArtiProcessSwitch**

*Kind:* function

*Return value:* None *Thread Safety:* re-entrant

c*(RS\_OSI\_00210)*

*Parameters (in):*

<span id="page-21-1"></span>**5.2.10 ArtiProcessCreate**

*Kind:* function

*Return value:* None *Thread Safety:* re-entrant

c*(RS\_OSI\_00210)*

*Header file:* #include "ara/log/osarti.h"

*Description:* Notify the tracer about the creation of a process.

*Header file:* #include "ara/log/osarti.h"

*Description:* Notify the tracer about a switch of a process.

<span id="page-21-6"></span>parentId)

*Parameters (in):*

<span id="page-21-11"></span>**[TR\_OSTI\_00510]**{DRAFT} **Definition of API function ArtiProcessSwitch** d

*Symbol:* ArtiProcessSwitch(CallingContext callingContext, uint32\_t coreId, uint32\_t nextId)

Id, uint32\_t nextId);

*Syntax:* void ArtiProcessSwitch [\(CallingContext](#page-16-1) callingContext, uint32\_t core

Usually this information can be derived from a task switch.

<span id="page-21-12"></span>**[TR\_OSTI\_00511]**{DRAFT} **Definition of API function ArtiProcessCreate** d

*Symbol:* ArtiProcessCreate(CallingContext callingContext, uint32\_t coreId, uint32\_t processId, uint32\_t

*Syntax:* void ArtiProcessCreate [\(CallingContext](#page-16-1) callingContext, uint32\_t core Id, uint32\_t processId, uint32\_t parentId);

> <span id="page-21-9"></span><span id="page-21-8"></span>coreId id of the core that creates the process processId id of the process that is being created

22 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

parentId is not used.

The OS/ARTI Adapter shall call this at the time when the OS creates a new process.

<span id="page-21-4"></span>coreId id of the core that switches the process

<span id="page-21-5"></span>nextId id of the process that gets the CPU resources

The OS/ARTI Adapter should call this hook when a process is switched.

<span id="page-21-3"></span>callingContext specifies whether interrupts are disabled or can be disabled.

In particular, this hook is called when the CPU resources are switched to another process.

<span id="page-21-7"></span>callingContext specifies whether interrupts are disabled or can be disabled.

<span id="page-21-10"></span>parentId optional id of the parent process, when parentId == processId then

<span id="page-21-2"></span>Interface

<span id="page-22-0"></span>**5.2.11 ArtiProcessDestroy**

*Kind:* function

*Return value:* None *Thread Safety:* re-entrant

<span id="page-22-1"></span>**5.2.12 ArtiProcessRename**

*Kind:* function

*Return value:* None *Thread Safety:* re-entrant

c*(RS\_OSI\_00210)*

c*(RS\_OSI\_00210)*

*Parameters (in):*

*Header file:* #include "ara/log/osarti.h"

<span id="page-22-2"></span>Name)

*Header file:* #include "ara/log/osarti.h" *Description:* Provide a name for a process.

*Parameters (in):*

<span id="page-22-10"></span>**[TR\_OSTI\_00512]**{DRAFT} **Definition of API function ArtiProcessDestroy** d

*Symbol:* ArtiProcessDestroy(CallingContext callingContext, uint32\_t coreId, uint32\_t processId) *Syntax:* void ArtiProcessDestroy [\(CallingContext](#page-16-1) callingContext, uint32\_t core

<span id="page-22-4"></span>callingContext specifies whether interrupts are disabled or can be disabled.

<span id="page-22-5"></span>coreId id of the core that destroys the memory context

<span id="page-22-6"></span>processId id of the process that is to be destroyed

The OS/ARTI Adapter shall call this hook when the process is destroyed.

<span id="page-22-11"></span>**[TR\_OSTI\_00513]**{DRAFT} **Definition of API function ArtiProcessRename** d

*Syntax:* void ArtiProcessRename [\(CallingContext](#page-16-1) callingContext, uint32\_t processId, const char \*processName);

*Symbol:* ArtiProcessRename(CallingContext callingContext, uint32\_t processId, const char \*process

<span id="page-22-8"></span>processId id of the process that is beeing renamed

This name is needed to identify a certain process by the user.

not exceed 8 bytes.

The OS/ARTI Adapter should call this function to provide a process name.

23 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

<span id="page-22-7"></span>callingContext specifies whether interrupts are disabled or can be disabled.

<span id="page-22-9"></span>processName is the name that has to be assigned to the process The size should

Id, uint32\_t processId);

*Description:* Notify the tracer about a destruction of a process.

<span id="page-22-3"></span>Interface

<span id="page-23-0"></span>**5.2.13 ArtiProcessInfo**

*Kind:* function

*Return value:* None *Thread Safety:* re-entrant

c*(RS\_OSI\_00210)*

<span id="page-23-1"></span>**5.2.14 ArtiVersionInfo**

*Kind:* function

*Return value:* ArtiVersionInfoType

*Header file:* #include "ara/log/osarti.h"

*Thread Safety:* re-entrant

const \*const

*Header file:* #include "ara/log/osarti.h"

*Parameters (in):*

<span id="page-23-2"></span>\*processName)

*Description:* Provide information of an existing process.

<span id="page-23-10"></span>**[TR\_OSTI\_00514]**{DRAFT} **Definition of API function ArtiProcessInfo** d

<span id="page-23-8"></span>parentId id of the parent process

<span id="page-23-11"></span>**[TR\_OSTI\_00517]**{DRAFT} **Definition of API function ArtiVersionInfo** d

*Symbol:* ArtiProcessInfo(CallingContext callingContext, uint32\_t processId, uint32\_t parentId, const char

*Syntax:* void ArtiProcessInfo [\(CallingContext](#page-16-1) callingContext, uint32\_t process Id, uint32\_t parentId, const char \*processName);

whenever tracing is started. This will build up the initial process list.

*Symbol:* ArtiVersionInfo(CallingContext callingContext, ArtiVersionInfoType const \*const versionInfoPtr) *Syntax:* [ArtiVersionInfoType](#page-15-3) const\* const ArtiVersionInfo [\(CallingContext](#page-16-1)

5

24 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

*Parameters (in):* callingContext specifies whether interrupts are disabled or can be disabled.

<span id="page-23-6"></span>callingContext specifies whether interrupts are disabled or can be disabled.

<span id="page-23-9"></span>processName is the process name.The size should not exceed 8 bytes.

This function provides information about process name and parent process. The OS/ARTI Adapter should call this function for each existing process directly after calling ArtiInit(), or

<span id="page-23-4"></span>callingContext, [ArtiVersionInfoType](#page-15-3) const \*const versionInfoPtr);

<span id="page-23-3"></span>of the operating system.

values of the ARTI-driver.

<span id="page-23-5"></span>versionInfoPtr constant pointer to a constant ArtiVersionInfoType, hold the values

constant pointer to a constant ArtiVersionInfoType that holds the

<span id="page-23-7"></span>processId id of the process for which information is provided

Interface

4

• identical, then tracing is possible and can start with ArtiInit()

supported then there is a mismatch and tracing can not happen.

ARTI-driver returned the same apiVersion that it got from the OS.

*Parameters (in):* callingContext specifies whether interrupts are disabled or can be disabled.

initialize the trace driver implementing the adapter.

<span id="page-24-7"></span>**[TR\_OSTI\_00501]**{DRAFT} **Definition of API function ArtiCleanup** d

*Parameters (in):* callingContext specifies whether interrupts are disabled or can be disabled.

<span id="page-24-5"></span><span id="page-24-4"></span>5

25 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

*Syntax:* void ArtiCleanup [\(CallingContext](#page-16-1) callingContext);

<span id="page-24-6"></span>**[TR\_OSTI\_00500]**{DRAFT} **Definition of API function ArtiInit** d

*Syntax:* void ArtiInit [\(CallingContext](#page-16-1) callingContext);

• OS apiVersion is lower than ARTI-driver apiVersion, then tracing is not possible.

The OS/ARTI Adapter shall call this function just before ArtiInit() is called. It is used to assure the compatibility of the OS and the ARTI-driver whereby the apiVersion of the OS and the returned apiVersion of the ARTI-driver must be equal for futher using these hooks. When this function is called versionInfoPtr is filled with the OS related values. The versionInfoPtr->api Version is filled by the OS with the highest supported version of the OS. The driver returns a pointer to a filled ArtiVersionInfoType with the values of the ARTI-driver. The returned apiVersion should be adapted to the version of the OS if possible. If this is not possible, then the highest supported version of the driver is filled. When the apiVersion of OS and ARTI-driver are

• OS apiVersion is higher than ARTI-driver apiVersion, then the OS checks whether this is also supported. In this case it calls ArtiVersionInfo again with an adapted major version. If it is not

ArtiVersionInfo is called once or twice. The ARTI-driver knows whether trace is possible when

<span id="page-24-3"></span><span id="page-24-2"></span>The OS/ARTI Adapter shall call this function when it is started in the system. It may be used to

*Description:* Assure compatibility of OS and ARTI-driver.

c*(RS\_OSI\_00210)*

<span id="page-24-0"></span>**5.2.15 ArtiInit**

*Kind:* function

*Return value:* None *Thread Safety:* re-entrant

c*(RS\_OSI\_00210)*

<span id="page-24-1"></span>**5.2.16 ArtiCleanup**

*Kind:* function

*Return value:* None *Thread Safety:* re-entrant

*Symbol:* ArtiInit(CallingContext callingContext)

*Symbol:* ArtiCleanup(CallingContext callingContext)

*Header file:* #include "ara/log/osarti.h" *Description:* Initialize the OS/ARTI Adapter. Interface

4

26 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

memory or flush pending messages.

The OS/ARTI Adapter shall call this function when it is stopped. It may be used to free local

*Header file:* #include "ara/log/osarti.h" *Description:* Cleanup the OS/ARTI Adapter.

c*(RS\_OSI\_00210)*

Interface

<span id="page-26-1"></span>**A.1 Change History of this document according to AUTOSAR Re-**

<span id="page-26-0"></span>**A Change History**

**lease R23-11**

**Number Heading**

[\[TR\\_OSTI\\_00001\]](#page-8-1) ARTI Version Info [\[TR\\_OSTI\\_00002\]](#page-9-2) ARTI Initialisation [\[TR\\_OSTI\\_00003\]](#page-9-3) ARTI Cleanup

<span id="page-26-2"></span>**A.1.1 Added Specification Items in R23-11**

[\[TR\\_OSTI\\_00004\]](#page-10-0) ARTI Task Switch Notification [\[TR\\_OSTI\\_00005\]](#page-10-1) ARTI Task Wait Notification [\[TR\\_OSTI\\_00006\]](#page-10-2) ARTI Task Release Notification [\[TR\\_OSTI\\_00007\]](#page-11-0) ARTI Task Preempt Notification [\[TR\\_OSTI\\_00008\]](#page-11-1) ARTI Task Exit Notification [\[TR\\_OSTI\\_00009\]](#page-11-2) ARTI Task Creation Notification [\[TR\\_OSTI\\_00010\]](#page-11-3) ARTI Task Renaming Notification [\[TR\\_OSTI\\_00011\]](#page-12-1) ARTI Task Information Notification [\[TR\\_OSTI\\_00012\]](#page-12-2) ARTI Process Switch Notification [\[TR\\_OSTI\\_00013\]](#page-12-3) ARTI Process Creation Notification [\[TR\\_OSTI\\_00014\]](#page-13-0) ARTI Process Destroy Notification [\[TR\\_OSTI\\_00015\]](#page-13-1) ARTI Process Renaming Notification [\[TR\\_OSTI\\_00016\]](#page-13-2) ARTI Process Information Notification

[\[TR\\_OSTI\\_00500\]](#page-24-6) Definition of API function ArtiInit [\[TR\\_OSTI\\_00501\]](#page-24-7) Definition of API function ArtiCleanup [\[TR\\_OSTI\\_00502\]](#page-17-11) Definition of API function ArtiTaskSwitch [\[TR\\_OSTI\\_00503\]](#page-17-12) Definition of API function ArtiTaskWait [\[TR\\_OSTI\\_00504\]](#page-18-10) Definition of API function ArtiTaskRelease [\[TR\\_OSTI\\_00505\]](#page-18-11) Definition of API function ArtiTaskPreempt [\[TR\\_OSTI\\_00506\]](#page-19-11) Definition of API function ArtiTaskExit [\[TR\\_OSTI\\_00507\]](#page-19-12) Definition of API function ArtiTaskCreate [\[TR\\_OSTI\\_00508\]](#page-20-11) Definition of API function ArtiTaskRename [\[TR\\_OSTI\\_00509\]](#page-20-12) Definition of API function ArtiTaskInfo

[\[TR\\_OSTI\\_00510\]](#page-21-11) Definition of API function ArtiProcessSwitch [\[TR\\_OSTI\\_00511\]](#page-21-12) Definition of API function ArtiProcessCreate [\[TR\\_OSTI\\_00512\]](#page-22-10) Definition of API function ArtiProcessDestroy [\[TR\\_OSTI\\_00513\]](#page-22-11) Definition of API function ArtiProcessRename [\[TR\\_OSTI\\_00514\]](#page-23-10) Definition of API function ArtiProcessInfo [\[TR\\_OSTI\\_00515\]](#page-16-2) Definition of API enum CallingContext

5

27 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

Interface

4

**Table A.1: Added Specification Items in R23-11**

28 of 28 Document ID 1083: AUTOSAR\_AP\_TR\_OperatingSystemTracingInterface

**Number Heading**

none

none

[\[TR\\_OSTI\\_00516\]](#page-15-4) Definition of API class ArtiVersionInfoType [\[TR\\_OSTI\\_00517\]](#page-23-11) Definition of API function ArtiVersionInfo

<span id="page-27-0"></span>**A.1.2 Changed Specification Items in R23-11**

<span id="page-27-1"></span>**A.1.3 Deleted Specification Items in R23-11**

[\[TR\\_OSTI\\_00518\]](#page-15-5) Definition of API variable ArtiVersionInfoType::apiVersion [\[TR\\_OSTI\\_00519\]](#page-15-6) Definition of API variable ArtiVersionInfoType::buildVersion [\[TR\\_OSTI\\_00520\]](#page-16-3) Definition of API variable ArtiVersionInfoType::vendorName [\[TR\\_OSTI\\_00521\]](#page-16-4) Definition of API variable ArtiVersionInfoType::productName Interface