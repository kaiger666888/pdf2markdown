Updates to ARTI description and

Ioc: correction regarding N:M

Minor correction / clarification /

Minor correction / clarification /

Changed Document Status from

New asynchronous services

Editorial changes / clarifications

Added new API for peripheral

Added new API for interrupt

Minor updates/clarification of

minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

 Enhanced memory mapping for IOC Some type improvements for multi-

configuration

communication

editorial changes

editorial changes

Final to published

ARTI support (DRAFT)

core

access

handling

descriptions Editorial changes

Various updates for ARTI

1 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**Document Change History**

**Document Title** Specification of Operating

System

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

2020-11-30 R20-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 34

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

Allow calls to ControlIdle from all

 Add support for AsilQmProtection Minor updates/clarification of

 Changed multiplicity of attributes in IocSender/ReceiverProperties

E\_OS\_NESTING\_DEADLOCK

Minor updates/clarification of

Minor updates/clarification of

2 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**Document Change History**

cores

descriptions Editorial changes

descriptions Editorial changes

descriptions Editorial changes

Clarification on

Update of table 2

descriptions Editorial changes

documentation

clarifications

OS Architecture"

declarations")

rewording

 Corrected multiplicity of ECUC\_Os\_00393

Minor updates/clarification of

Removed chapter(s) on change

Add support for ECU degradation

description to a formal format

 Included Multi-Core support from former "Specification of Multi-Core

 Clarification in 7.8.1 (meaning of "do nothing") and 7.1.2.1 ("OSEK

Changed service interface

Several minor changes and

Minor changes as typos and

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Administration

Administration

Administration

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

Extension of services (Chapter 12)

Applications in possible (Chapter8)

removed "OsAppModeId" Parameter

OsAppModeContainer to OsAlarm,

OsTask and OsScheduleTable

Added "OsScheduleTableDuration"

parameter to configuration

Changed methods for timing

Moved configuration from OIL to

synchronization and schedule tables

States in OS- Applications

 Legal disclaimer revised Chapter 10.4 revised

Legal Disclaimer revised

specification chapter

protection

extended

synchron

Added support for

further explanations Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

AUTOSAR XML

Clarrified description for

Document meta information

Small layout adaptations made

SoftwareFreeRunningTimer (SWFRT) incl. 2 new APIs

Added API to start a schedule table

Misc. Corrections, Clarification and

Active termination of other OS-

Changes in OS configuration:

from OsAppModeContainer added optional references from

3 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

2010-02-02 3.1.4 AUTOSAR

2009-02-04 3.1.2 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

 Document structure adapted to common Release 2.0 SWS

 Major changes in chapter 10 Structure of document changed

Other changes see chapter 14

Template.

Initial Release

partly

4 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

5 of 342 Document ID 34: AUTOSAR\_SWS\_OS

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

12.6 Migration from OIL to XML [.........................................................................335](#page-334-0) 12.7 [Migrating RES\\_SCHEDULER in AUTOSAR OS](#page-335-0) .......................................336 12.8 Debug support [............................................................................................336](#page-335-1) 12.9 [Integration hints for peripheral protection...................................................337](#page-336-0) 12.10 Termination of OSApplications [...............................................................338](#page-337-0)

13 [AUTOSAR Service implemented by the OS..................................................340](#page-339-0)

14 [Outlook on Memory Protection Configuration................................................341](#page-340-0)

15 Not applicable requirements [..........................................................................342](#page-341-0)

14.1 [Configuration Approach..............................................................................341](#page-340-1)

13.1 Scope of this Chapter [.................................................................................340](#page-339-1) 13.1.1 [Package...............................................................................................340](#page-339-2) 13.2 Overview [.....................................................................................................340](#page-339-3) 13.3 [Specification of the Ports and Port Interfaces](#page-339-4) ............................................340

12 of 342 Document ID 34: AUTOSAR\_SWS\_OS

13 of 342 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-12-0"></span>**1 Introduction and functional overview**

AUTOSAR OS, here are the basic features: the OS

provides a priority-based scheduling policy

is amenable to reasoning of real-time performance

This document describes extensions to, and restrictions of [\[16\].](#page-19-4)

 provides protective functions (memory, timing etc.) at run-time is hostable on low-end controllers and without external resources

is configured and scaled statically

Layer (OSAL).

document.

This document describes the essential requirements on the AUTOSAR Operating System to satisfy the top-level requirements presented in the AUTOSAR SRS [\[2\].](#page-18-2)

In general, operating systems can be split up in different groups according to their characteristics, e.g. statically configured vs. dynamically managed. To classify the

This feature set defines the type of OS commonly used in the current generation of automotive ECUs, except for Telematic/Infotainment systems. It is assumed that Telematic/Infotainment systems will continue to use proprietary Oss under the AUTOSAR framework (e.g. Windows CE, VxWorks, QNX, etc.). In the case where AUTOSAR components are needed to run on these proprietary Oss, the interfaces defined in this document should be provided as an Operating System Abstraction

This document uses the industry standard [\[16\]](#page-19-4) (ISO 17356-3) as the basis for the AUTOSAR OS. The reader should be familiar with this standard before reading this

14 of 342 Document ID 34: AUTOSAR\_SWS\_OS

Deadline The time at which a Task/Category 2 ISR must reach a certain point during its

Delay The number of ticks between two adjacent expiry points on a schedule table.

Access Right An indication that an object (e.g. Task, ISR, hook function) of an OS-Application

Counter An operating system object that registers a count in ticks. There are two types of

hardware".

services or (set of) OS objects.

activation. See [Figure 2.1](#page-17-0)

has the permission of access or manipulation with respect to memory, OS

Hardware Counter A counter that is advanced by hardware (e.g. timer).

Software Counter A counter which is incremented by making the

execution defined by system design relative to the stimulus that triggered

The count value is maintained by the peripheral "in

SWS\_Os\_00399). The count value is maintained by

IncrementCounter() API call (see

the operating system "in software".

LE A locatable entity is a distinct piece of software that has the same effect regardless of

OSEK/VDX Offene Systeme und deren Schnittstellen für die Elektronik im Kraftfahrzeug

<span id="page-13-0"></span>**2 Acronyms and abbreviations**

API Application Programming Interface

BSWMD Basic Software Module Description

IOC Inter OS-Application communicator

OIL OSEK Implementation Language

SLA Software Layered Architecture

Cardinality The number of items in a set.

counters:

which core it is located.

ARTI AUTOSAR Run-time interface

ECC Extended Conformance Class

ECU Electronic Control Unit

ISR Interrupt Service Routine

MCU Microcontroller Unit ME Mutual exclusion MPU Memory Protection Unit NMI Non maskable interrupt

OS Operating System

SC Single-Core

SW Software

RTE Run-Time Environment RTOS Real Time Operating System

SWC Software Component SWFRT Software FreeRunningTimer

<span id="page-13-1"></span>**2.1 Glossary of Terms**

*Term: Definition*

*Abbreviation Description*

BSW Basic Software

CDD Complex Driver COM Communication

AR AUTOSAR

HW Hardware ID Identifier

MC Multi-Core

15 of 342 Document ID 34: AUTOSAR\_SWS\_OS

A pair of expiry points X and Y are said to be adjacent when:

case the Delay = Y.Offset-X.Offset

Deviation The minimum number of ticks between the current position on an explicitly

Duration The number of ticks from a notional zero at which a schedule table wraps.

priority ISRs executing in preference.

Expiry Point The offset on a Schedule Table, measured from zero, at which the OS activates

Initial Expiry Point The expiry point with the smallest offset Final Expiry Point The expiry point with the largest offset Hook Function A Hook function is implemented by the user and invoked by the operating system

Application.

and the time spent making OS service calls.

level, there are two kinds of hook functions

represents a new arrival.

Interrupt Lock Time The time for which a Task/ISR executes with Category 1 interrupts

Initial Offset The smallest expiry point offset on a schedule table. This can be zero.

the duration of the schedule table.

activation of a task.

Execution Budget Maximum permitted execution time for a Task/ISR.

tasks and/or sets events.

Extended Tasks:

See [Figure 2.1](#page-17-0).

ISRs:

point.

ISRs:

Execution Time Tasks:

Interarrival Time Basic Tasks

There is no expiry point Z such that X.Offset < Z.Offset < Y.Offset. In this

 X and Y are the Final Expiry Point and the Initial Expiry Point respectively. In this case Delay = (Duration-X.Offset)+Y.Offset When used in the text, Delay is a relative number of ticks measured from a specified expiry point. For example: X.Delay is the delay from X to the next expiry

synchronized schedule table and the value of the synchronization count modulo

The net time a task spends in the RUNNING state without entering the SUSPENDED or WAITING state excluding all preemptions due to ISRs which preempt the task. An extended task executing the WaitEvent() API call to wait on an event which is already set notionally enters the WAITING state. For multiple activated basic tasks the net time is per

The net time from the first to the last instruction of the user provided Category 2 interrupt handler excluding all preemptions due to higher

Execution time includes the time spent in the error, pretask and posttask hooks

in the case of certain incidents. In order to react to these on system or application

The time between successively entering the READY state from the SUSPENDED state. Activation of a task always represents a new arrival. This applies in the case of multiple activations, even if an existing

The time between successively entering the READY state from the SUSPENDED or WAITING states. Setting an event for a task in the WAITING state represents a new arrival if the task is waiting on the event. Waiting for an event in the RUNNING state which is already set

system (in general provided by the integrator).

Application-specific Hook functions within the scope of an individual OS-

System-specific Hook functions within the scope of the complete

instance of the task is in the RUNNING or READY state.

The time between successive occurrences of an interrupt.

disabled/suspended and/or Category 2 interrupts disabled/suspended .

The switch which enables a specific interrupt source in the hardware.

addresses of the interrupt service routines.

Lock Budget Maximum permitted Interrupt Lock Time or Resource Lock Time.

functions.

the Task/ISR by higher prior Tasks/ISRs).

OS Service OS services are the API of the operating system. Protection Error Systematic error in the software of an OS-Application.

Memory access

violation

OS object Object that belongs to a single OS-Application: Task, ISR, Alarm, Event,

Master core A master core is a core from which the AUTOSAR system is bootstrapped.

the linker file.

OS-Application A collection of OS objects

locations at runtime.

Mode Describes the permissions available on a processor.

Final Delay The difference between the Final Expiry Point offset and the duration on a

Conceptually, the interrupt vector table contains the mapping from hardware interrupt requests to (software) interrupt service routines. The real content of the Interrupt Vector Table is very hardware specific, e.g. it can contain the start

schedule table in ticks. This value defines the delay from the Final Expiry Point to the logical end of the schedule table for single-shot and "nexted" schedule tables.

The operating system frees all system objects, e.g. forcibly terminates Tasks, disables interrupts, etc., which are associated to the OS-Application. OS-Application and internal variables are potentially left in an undefined state.

on the specific linker and, consequently, definitions are stored "linker-specific" in

A Memory Protection Unit (MPU) enables memory partitioning with individual protection attributes. This is distinct from a Memory Management Unit (MMU) that provides a mapping between virtual addresses and physical memory

Note that some devices may realize the functionality of an MPU in an MMU.

Privileged In general, in »privileged mode« unrestricted access is

Trusted An OS-Application that may be executed in privileged mode and may have unrestricted access to the API and hardware resources. Only trusted applications can provide trusted

Non-trusted An OS-Application that is executed in non-privileged mode has restricted access to the API and hardware resources.

Schedule Table, Resource, Trusted Function, Counter, Application-specific hook.

manner for which no access right exists.

The time an OSEK resource is held by a Task/ISR (excluding the preemptions of

by this document, can be grouped together to customize the operating system to the needs of the application. There are 4 defined groups of features which are

Timing fault A protection error that violates the timing protection. Illegal service A protection error that violates the service protection, e.g. unauthorized call to OS service.

specified response. The time includes all preemptions. See [Figure 2.1](#page-17-0)

An OS-Application can be restarted after self-termination or being forcibly terminated because of a protection error. When an OS-Application is restarted,

Non-privileged In »non-privileged mode« access is restricted.

Modulus The number of ticks required to complete a full wrap of an OSEK counter. This is equal to OsCounterMaxAllowedValue +1 ticks of the counter.

available to memory as well as the underlying hardware.

A protection error caused by access to an address in a

The OS terminates the Task/Category 2 ISR and does "unlock" it's held resources. For details see [SWS\\_Os\\_00108](#page-81-2) and [SWS\\_Os\\_00109.](#page-81-3) Linker File File containing linking settings for the linker. The syntax of the linker file depends

16 of 342 Document ID 34: AUTOSAR\_SWS\_OS

Scalability Class The features of the OS (e.g. Memory Protection or Timing Protection), described

Hardware exception division by zero, illegal instruction etc.

Response Time The time between a Task/ISR being made ready to execute and generating a

the OS activates the configured OsRestartTask.

Interrupt Source

Interrupt Vector

Forced OS-Application Termination

Memory Protection

Resource Lock

Restart an OS-Application

Time

Forced Termination

Unit

Enable

Table

17 of 342 Document ID 34: AUTOSAR\_SWS\_OS

named scalability classes. For details see Chapter [7.11](#page-117-1)

Section Part of an object file in which instructions or data are combined to form a unit

Set (of OS objects) This document uses the term set, indicating a collection of the same type of OS

Spinlock A spinlock is a locking mechanism where the TASK waits in a loop ("spins")

Spinlock variable A spinlock variable is a shared variable used by a spinlock to indicate whether a

Symbol Address label that can be imported/used by software modules and resolved by

Task A Task is the object which executes (user) code and which is managed by the

wait for (OS) event(s).

Trusted Function A service provided by a trusted OS-Application that can be used by other OS-

Write access Storing a value in a register or memory location. All memory accesses that have

memory location) are treated as write accesses.

types of Tasks; for more details see [\[16\].](#page-19-4)

Applications (trusted or non-trusted).

The longest possible execution time.

Start symbol Tags the start of a memory section End symbol Tags the end of a memory section

labels are used to identify the start and end of memory sections.

object file (object file format) has a name and a size.

objects, in the strict mathematical sense, i.e.:

(contiguous address space in memory allocated for data or code). A section in an

From the linker perspective, two different sides can be distinguished: Input section memory section in an input object file of the linker. Output section memory section in an output object file of the linker.

- a set contains zero or more OS objects (this means a set can be empty) - the OS objects in the set are unique (this means there cannot be duplicate OS

The value indicates whether the lock is free or not. In Multi-Core systems the comparison and changing of the variable typically requires an atomic operation. As the TASK remains active but is not doing anything useful, a spinlock is a busy

the linker. The precise syntax of the labels is linker-specific. Here, these address

Synchronization with a synchronization counter is achieved, if the expiry points of

The "Synchronization Counter", distinct from an OS counter object, is an external counter, external to the OS, against which expiry points of a schedule table are

OS. E.g. the OS switches between different Tasks ("schedules"). There are 2

Basic Task A Task which cannot block by itself. This means that it cannot

Extended Task A Task which can block by itself and wait for (OS) event(s).

the consequence of writing (e.g. reads that have the side effect of writing to a

the schedule table are processed within an absolute deviation from the synchronization counter that is smaller than or equal to a precision threshold.

repeatedly checking for a shared variable to become a certain value.

Schedule Table Encapsulation of a statically defined set of expiry points.

objects in the set)

waiting mechanism

synchronized

Time Frame The minimum inter-arrival time for a Task/ISR.

Synchronization of schedule tables

synchronization

Synchronization

with a

counter

Counter

Worst case execution time (WCET)

spinlock is free or occupied.

Low

**19 20 21 22 23 24**

again

**16 17 18**

18 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15**

Low

LOW activated Task LOW terminates Task LOW activated

LOW's Execution Time

**Figure 2.1: Definition of Timing Terminology**

High

LOW's Response Time

LOW's Deadline

LOW's Inter-arrival time

High

Low

Low Low

High

<span id="page-17-0"></span>Task HIGH and Task

19 of 342 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-18-0"></span>**3 Related documentation**

[1] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

<span id="page-18-2"></span>[2] Requirements on Operating System

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

<span id="page-18-4"></span>[4] Specification of the Virtual Functional Bus

AUTOSAR\_SRS\_FreeRunningTimer.pdf

[7] Specification of Standard Types AUTOSAR\_SWS\_StandardTypes.pdf

[8] Specification of Memory Mapping AUTOSAR\_SWS\_MemoryMapping.pdf

[10] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

[12] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

SWS\_ClassicPlatformARTI.pdf

[11] Basic Software Module Description Template AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

<span id="page-18-3"></span>[14] General Specification of Basic Software Modules

<span id="page-18-6"></span>[15] Specification of AUTOSAR Run-Time Interface

[6] Specification of GPT Driver AUTOSAR\_SWS\_GPTDriver.pdf

<span id="page-18-5"></span>[5] Requirements on Software FreeRunningTimer

[3] General Requirements on Basic Software Modules

<span id="page-18-1"></span>**3.1 Input documents** 

AUTOSAR\_SRS\_OS.pdf

AUTOSAR\_EXP\_VFB.pdf

<span id="page-18-7"></span>[9] Specification of RTE AUTOSAR\_SWS\_RTE.pdf

[13] Specification of RTE AUTOSAR\_SWS\_RTE.pdf

20 of 342 Document ID 34: AUTOSAR\_SWS\_OS

The ISO 17356 ("Road vehicles -- Open interface for embedded automotive applications") is a standard which was previously published by the OSEK/VDX

<span id="page-19-4"></span>[16] ISO 17356-3: 2005: Road vehicles -- Open interface for embedded automotive

<span id="page-19-5"></span>[17] ISO 17356-6:2006: Road vehicles -- Open interface for embedded automotive

AUTOSAR provides a General Specification on Basic Software modules [\[14\]](#page-18-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-19-0"></span>**3.2 Related standards and norms**

applications -- Part 3: OSEK/VDX Operating System (OS)

<span id="page-19-2"></span>**3.3 Company Reports, Academic Work, etc.**

[18] Extensions of OSEK OS for Protected Applications

BSW General), which is also valid for Operating System.

OSEK Support Project DC058\_02

required specification for Operating System.

DaimlerChrysler AG

<span id="page-19-3"></span>**3.4 Related specification**

applications -- Part 6: OSEK/VDX Implementation Language (OIL)

<span id="page-19-1"></span>**3.2.1 ISO 17356**

organization.

21 of 342 Document ID 34: AUTOSAR\_SWS\_OS

Runnables get access to hardware-sourced data through the AUTOSAR RTE. The RTE provides the runtime interface between runnables and the basic software modules. The basic software modules also comprise a number of tasks and ISRs

<span id="page-20-0"></span>**4 Constraints and assumptions**

some classes of fault propagation in a safety-case.

**NOT** : negation of a single term e.g. NOT Weekend

A requirement comprising multiple terms is evaluated left to right.

**OR** : disjunction of two terms e.g. Monday OR Tuesday

**AND** : conjunction of two terms e.g. Weekend AND Saturday

This document makes the following assumptions about the referenced related

[\[16\]](#page-19-4) provides a sufficiently flexible scheduling policy to schedule AUTOSAR

[\[16\]](#page-19-4) is a mature specification and implementations are used in millions of ECUs

[\[16\]](#page-19-4) does not provide enough support for isolating multi-source software

[\[16\]](#page-19-4) does not provide enough runtime support for demonstrating the absence of

The specification uses the following operators when requirements specify multiple

Where operators of the same precedence are used in the same sentence, commas are used to disambiguate. The expression X AND Y, OR Z means (X AND Y) OR Z.

The configuration of an AUTOSAR system [\[4\]](#page-18-4) maps the »runnables« of a »software component« to (one or more) tasks that are scheduled by the operating system. All runnables in a task share the same protection boundary. In AUTOSAR, a software component must not include an interrupt handler. A software component is therefore implemented as runnables executing within the body of a task, or set of tasks, only.

<span id="page-20-1"></span>**4.1 Existing Standards**

components at runtime.

standards and norms:

systems.

worldwide.

<span id="page-20-2"></span>**4.2 Terminology**

The precedence rules are:

Highest Precedence **NOT** Lowest Precedence **AND OR**

<span id="page-20-3"></span>**4.3 Interaction with the RTE**

that are scheduled by the operating system.

The expression NOT X AND Y means (NOT X) AND (Y)

terms:

22 of 342 Document ID 34: AUTOSAR\_SWS\_OS

In this context "architecture" encompasses: the connections between cores and memory, and to peripherals and how interrupts

zero) the exception occurs on the core that introduced the exception.

It is assumed that the software component templates and the description of the basic software modules provide sufficient information about the required runtime behavior

Systems that do not use the OS defined in AUTOSAR can provide a platform for the execution of AUTOSAR software components using an Operating System Abstraction Layer. The interface to the OSAL is exactly that defined for the

to be able to specify the attributes of tasks required to configure the OS.

There are currently several existing and suggested HW-architectures<sup>1</sup>

1. More than one core on the same piece of silicon.

cores. Additional atomic operations may exist.

word length depending on the hardware.

integer, same byte and bit order, etc.

certain memory regions from caching.

they are not considered.

 1

work.

architectures. Therefore this section attempts to capture a common set of

microprocessors. There is considerable variation in the features offered by these

Hardware assumptions shall remain assumptions and shall not become official

2. The HW offers a method that can be used by the SW to identify a core.

3. The hardware supports atomic read and atomic write operations for a fixed

4. The hardware supports some atomic Test-And-Set functionality or similar functionalities that can be used to build a critical section shared between

5. The cores may have the same instruction set; at least a common basic instruction set is available on all cores. Core specific add-ons may exist, but

6. The cores have the same data representation. For example, the same size of

7. If per-core caches exist, AUTOSAR requires support for RAM - cache coherency in HW or in SW. In software means that the cache-controller can be programmed by the SW in a way that it invalidates cache lines or excludes

8. In case of an exception (such as an illegal memory reference or divide by

<span id="page-21-0"></span>**4.4 Operating System Abstraction Layer (OSAL)**

**4.5 Multi-Core Hardware assumptions**

architectural features required for Multi-Core.

<span id="page-21-1"></span>AUTOSAR OS.

<span id="page-21-2"></span>AUTOSAR requirements.

**4.5.1 CPU Core features**

AUTOSAR CP R20-11

for Multi-Core

9. For notification purposes, it is possible to trigger an interrupt/trap on any core.

Shared RAM is available to all cores; at least all cores can share a substantial

Flash shall be shared between all cores at least. However, performance can

A single address space is assumed, at least in the shared parts of the memory

The AUTOSAR Multi-Core architecture shall be capable to run on systems

be improved if Flash/RAM can be partitioned so that there are separate pathways

that do and do not support memory protection. If memory protection exists, all cores

In AUTOSAR R4.0, it is not supported to activate additional cores under

 The AUTOSAR OS RESOURCE algorithm is not supported across cores. RESOURCES can be used locally, between TASKs that are bound to the same core but not between TASKs/ISRs which are bound to different cores.

control of AUTOSAR after the Operating System was started.

The scheduling algorithm does not assign TASKs dynamically to cores.

are covered by a hardware-based memory protection.

<span id="page-22-0"></span>**4.5.2 Memory features**

part of the memory.

from cores to Flash.

<span id="page-22-1"></span>**4.5.3 Multi-Core Limitations**

address space.

23 of 342 Document ID 34: AUTOSAR\_SWS\_OS

24 of 342 Document ID 34: AUTOSAR\_SWS\_OS

The API of the operating system is defined as C function calls or macros. If other

The core AUTOSAR operating system assumes free access to hardware resources, which are managed by the OS itself. This includes, but is not limited to, the following

Specific (extended) features of the core operating system extend the requirements on hardware resource. The following list outlines the features that have requirements on the hardware. Systems that do not use these OS features do not have these

 Memory Protection: A hardware memory protection unit is required. All memory accesses that have the consequence of writing (e.g. reads that have the side

Time Protection: Timer Hardware for monitoring execution times and arrival rates.

 »Privileged« and »non-privileged« modes on the MCU: to protect the OS against internal corruption caused by writes to OS controlled registers. This mode must not allow OS-Applications to circumvent protection (e.g. write registers which govern memory protection, write to processor status word etc.). The privileged mode must be under full control of the protected OS which uses the mode internally and to transfer control back and forth from a non-trusted OS-Application to a trusted OS-Application. The microprocessor must support a controlled means

In general hardware failures in the processor are not detected by the operating system. In the event of hardware failure, correct operation of the OS cannot be

The resources managed by a specific OS implementation have to be defined within

effect of writing to a memory location) shall be treated as writes.

Local/Global Time Synchronization: A global time source is needed.

which moves a processor into this privileged mode.

languages are used, they must adapt to the C interface.

the appropriate configuration file of the OS.

<span id="page-23-2"></span>**4.6.2 Programming Language**

<span id="page-23-0"></span>**4.6 Limitations**

<span id="page-23-1"></span>**4.6.1 Hardware**

 interrupt control registers processor status words

stack pointer(s)

hardware requirements.

hardware:

guaranteed.

25 of 342 Document ID 34: AUTOSAR\_SWS\_OS

The operating system does not provide services for dynamic memory management.

The operating system has the same design constraints regarding size and scalability under which [\[16\]](#page-19-4) was designed. The immediate domain of applicability is therefore currently body, chassis and power train ECUs. However, there is no reason that the

OS cannot be used to implement ECUs for infotainment applications.

<span id="page-24-0"></span>**4.6.3 Miscellaneous**

<span id="page-24-1"></span>**4.7 Applicability to car domains**

26 of 342 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-25-0"></span>**5 Dependencies to other modules**

counters.

<span id="page-25-1"></span>**5.1 File structure**

<span id="page-25-2"></span>**5.1.1 Code file structure**

<span id="page-25-3"></span>**5.1.2 Header file structure**

<span id="page-25-4"></span>**5.1.3 ARTI File Structure**

requirements in the General SRS.

time interrupt is required.

SyncScheduleTable() service.

generated by the IOC to transmit data.

include all other header files, which they require.

be expanded to empty macros ("nothing").

There are no forced dependencies on other modules, however:

o It is assumed that the operating system may use timer units directly to drive

o If the user needs to drive scheduling directly from global time, then a global

o If the user needs to synchronize the processing of a schedule table to a global time, the operating system needs to be told the global time using the

o The IOC described in this document provides communication between OS-Applications. The IOC generation is based on configuration information which is generated by the RTE generator. On the other hand the RTE uses functions

The code file structure of the Operating system module is not fixed, besides the

The IOC generator generates an additional header file Ioc.h. Users of the Ioc.h shall include the Ioc.h file. If an implementation of the IOC requires additional header files, it is free to include them. The header files are self-contained, that means they will

To support ARTI based debugging and tracing, all source files with ARTI hook

the final executable, the linker will pull in the compiled arti.c file, too.

macros shall include an "arti.h" file. This file (along with the corresponding arti.c file) will be provided by the ARTI hook implementer, i.e. the tracing tool. When building

The usage of the ARTI hook macros is configurable. If the OS is configured to not use ARTI, the inclusion of "arti.h" may be omitted, and the ARTI hooks macros may

27 of 342 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-26-0"></span>**6 Requirements Traceability**

SRS\_BSW\_00003 All software modules shall

SRS\_BSW\_00006 The source code of software

SRS\_BSW\_00007 All Basic SW Modules written

SRS\_BSW\_00009 All Basic SW Modules shall be

SRS\_BSW\_00010 The memory consumption of

platforms.

layers

SRS\_BSW\_00168 SW components shall be

SW

SRS\_BSW\_00170 The AUTOSAR SW

SRS\_BSW\_00161 The AUTOSAR Basic Software

SRS\_BSW\_00162 The AUTOSAR Basic Software

SRS\_BSW\_00172 The scheduling strategy that is

system

SRS\_BSW\_00301 All AUTOSAR Basic Software

SRS\_BSW\_00302 All AUTOSAR Basic Software

abstraction layer

common standard.

provide version and identification information

modules above the µC Abstraction Layer (MCAL) shall not be processor and compiler dependent.

in C language shall conform to the MISRA C 2012 Standard.

documented according to a

all Basic SW Modules shall be documented for a defined configuration for all supported

shall provide a microcontroller abstraction layer which provides a standardized interface to higher software

shall provide a hardware

tested by a function defined in a common API in the Basis-

Components shall provide information about their

dependency from faults, signal qualities, driver demands

built inside the Basic Software Modules shall be compatible with the strategy used in the

Modules shall only import the

necessary information

Modules shall only export

This chapter contains references to requirements of other AUTOSAR documents.

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

**Requirement Description Satisfied by**

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

28 of 342 Document ID 34: AUTOSAR\_SWS\_OS

information needed by other

SRS\_BSW\_00305 Data types naming convention SWS\_Os\_00767

Modules shall be compiler and

Modules shall not define global data in their header files, but in

Modules shall indicate all global data with read-only purposes by explicitly assigning the const keyword

SRS\_BSW\_00310 API naming convention SWS\_Os\_00767 SRS\_BSW\_00312 Shared code shall be reentrant SWS\_Os\_00767

> shall separate the interrupt frame definition from the

Software Module file shall provide version numbers in the

AUTOSAR Basic Software Modules shall be enumerated according specific rules

service routines and functions that are running in interrupt context shall be kept short

Modules shall avoid the duplication of code

macros instead of functions where source code is used and runtime is critical

shall be specified if it is called from interrupt context or not

shall provide an XML file that contains the meta data

SRS\_BSW\_00335 Status values naming SWS\_Os\_00767

platform independent

modules

SRS\_BSW\_00306 AUTOSAR Basic Software

SRS\_BSW\_00307 Global variables naming convention

SRS\_BSW\_00308 AUTOSAR Basic Software

the C file

SRS\_BSW\_00309 All AUTOSAR Basic Software

SRS\_BSW\_00314 All internal driver modules

SRS\_BSW\_00318 Each AUTOSAR Basic

SRS\_BSW\_00321 The version numbers of

SRS\_BSW\_00325 The runtime of interrupt

SRS\_BSW\_00327 Error values naming

convention

SRS\_BSW\_00328 All AUTOSAR Basic Software

SRS\_BSW\_00330 It shall be allowed to use

SRS\_BSW\_00333 For each callback function it

SRS\_BSW\_00334 All Basic Software Modules

service routine

header file

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00815

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

29 of 342 Document ID 34: AUTOSAR\_SWS\_OS

convention SRS\_BSW\_00337 Classification of development errors

SRS\_BSW\_00342 It shall be possible to create an

SRS\_BSW\_00344 BSW Modules shall support

SRS\_BSW\_00350 All AUTOSAR Basic Software

errors.

SRS\_BSW\_00351 Encapsulation of compiler

objects

SRS\_BSW\_00358 The return type of init()

SRS\_BSW\_00361 All mappings of not

SRS\_BSW\_00357 For success/failure of an API

shall be defined

keyword header

codes via the API

SRS\_BSW\_00369 All AUTOSAR Basic Software

SRS\_BSW\_00373 The main processing function

convention

SRS\_BSW\_00374 All Basic Software Modules

SRS\_BSW\_00375 Basic Software Modules shall

SRS\_BSW\_00377 A Basic Software Module can

SRS\_BSW\_00347 A Naming seperation of

relevant error status

AUTOSAR ECU out of modules provided as source code and modules provided as object code, even mixed

link-time configuration

different instances of BSW drivers shall be in place

Modules shall allow the enabling/disabling of detection and reporting of development

specific methods to map

call a standard return type

functions implemented by AUTOSAR Basic Software Modules shall be void

standardized keywords of compiler specific scope shall be placed and organized in a compiler specific type and

Modules shall not return specific development error

of each AUTOSAR Basic Software Module shall be named according the defined

shall provide a readable module vendor identification

report wake-up reasons

return a module specific types

SRS\_BSW\_00339 Reporting of production

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

30 of 342 Document ID 34: AUTOSAR\_SWS\_OS

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type

SRS\_BSW\_00379 All software modules shall

SRS\_BSW\_00383 The Basic Software Module

SRS\_BSW\_00384 The Basic Software Module

SRS\_BSW\_00386 The BSW shall specify the

error

SRS\_BSW\_00401 Documentation of multiple

SRS\_BSW\_00404 BSW Modules shall support

SRS\_BSW\_00405 BSW Modules shall support

SRS\_BSW\_00406 A static status variable

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00409 All production code error ID

SRS\_BSW\_00410 Compiler switches shall have defined values

SRS\_BSW\_00411 All AUTOSAR Basic Software

SRS\_BSW\_00413 An index-based accessing of

shall be done

provide a module identifier in the header file and in the module XML description file.

specifications shall specify which other configuration files from other modules they use at

specifications shall specify at least in the description which other modules they require

SRS\_BSW\_00385 List possible error notifications SWS\_Os\_00767

configuration for detecting an

instances of configuration parameters shall be available

post-build configuration

multiple configuration sets

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

provide a function to read out the version information of a

symbols are defined by the Dem module and shall be retrieved by the other BSW

Modules shall apply a naming rule for enabling/disabling the

the instances of BSW modules

SRS\_BSW\_00414 Init functions shall have a SWS\_Os\_00767

dedicated module implementation

modules from Dem configuration

existence of the API

least in the description

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00374

SWS\_Os\_00370

SWS\_Os\_00384

SWS\_Os\_00384

SWS\_Os\_00767

SWS\_Os\_00383, SWS\_Os\_00392

31 of 342 Document ID 34: AUTOSAR\_SWS\_OS

pointer to a configuration structure as single parameter

exclusively for one module shall be separated into a dedicated header file

the SW-C shall report error events only after the DEM is

configuration parameter is implemented as "const" it should be placed into a

status information is done

interfaces shall be describable with the means of the SW-C

the possibility to define RAM segments which are not to be initialized during startup

invocation by the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call API

initialization shall be performed by the module providing the SWFRT functionality (OS) if the GPT Timer is not used .

which HW Timer is used

for different users.

SRS\_Frt\_00030 The read - out value shall start with Zero

SRS\_Frt\_00031 The SWFRT shall increment i.e.

SRS\_Frt\_00032 Wrap around shall work

information shall be provided

without software interaction.

SRS\_BSW\_00415 Interfaces which are provided

SRS\_BSW\_00417 Software which is not part of

SRS\_BSW\_00419 If a pre-compile time

SRS\_BSW\_00422 Pre-de-bouncing of error

fully operational.

separate c-file

within the DEM

SRS\_BSW\_00423 BSW modules with AUTOSAR

Template

SRS\_BSW\_00439 Enable BSW modules to

SRS\_BSW\_00441 Naming convention for type,

SRS\_Frt\_00022 It shall be possible to state

SRS\_Frt\_00025 Access methods to time

SRS\_Frt\_00020 The configuration and

SRS\_BSW\_00440 The callback function

SRS\_BSW\_00437 Memory mapping shall provide

handle interrupts

macro and function

SWS\_Os\_00377

SWS\_Os\_00382

SWS\_Os\_00393

SWS\_Os\_00001

SWS\_Os\_00191

SWS\_Os\_00026

SWS\_Os\_00056

SWS\_Os\_00227

SWS\_Os\_91018

SWS\_Os\_00196

SWS\_Os\_00002, SWS\_Os\_00007

SWS\_Os\_00013, SWS\_Os\_00199, SWS\_Os\_00201, SWS\_Os\_00206,

SWS\_Os\_00067, SWS\_Os\_00068

SWS\_Os\_00195, SWS\_Os\_00207, SWS\_Os\_00208, SWS\_Os\_00795, SWS\_Os\_00806, SWS\_Os\_00807, SWS\_Os\_91010, SWS\_Os\_91011, SWS\_Os\_91012, SWS\_Os\_91013, SWS\_Os\_91014, SWS\_Os\_91015, SWS\_Os\_91016, SWS\_Os\_91017,

SWS\_Os\_00086, SWS\_Os\_00087,

32 of 342 Document ID 34: AUTOSAR\_SWS\_OS

SRS\_Frt\_00033 There shall be a function to

SRS\_Frt\_00034 The module shall provide

SRS\_Frt\_00047 The SWFRT shall provide a

SRS\_Os\_00097 The OS shall provide an API

SRS\_Os\_00098 The Operating System shall

SRS\_Os\_00099 The Operating System shall

SRS\_Os\_11000 The OS may offer support to

Applications

SRS\_Os\_11001 The OS shall provide partitions

SRS\_Os\_11002 The operating system shall

time.

the timer's value.

achieve an atomic read the of

functionality to calculate the ticks elapsed between a previously stored value (passed as a parameter) and the current timer value.

"user" dependent API (function / macro) to convert ticks to

that is backward compatible to

provide statically configurable schedule tables based on time tables as an optional service

provide a mechanism which allows switching between different schedule tables

protect the memory sections of an OS-Application against read accesses by all other OS-

which allow for fault isolation and fault recovery capabilities

synchronize the processing of schedule tables with a global

able to monitor stack usage and check for a stack overflow on a per executable object

prevent an OS-Application from modifying the memory of

allow tasks and ISRs within an OS-Application to exchange

other OS-Applications

provide the ability to

system time base

SRS\_Os\_11003 The operating system shall be

basis

SRS\_Os\_11005 The operating system shall

SRS\_Os\_11006 The operating system shall

data

the API of OSEK OS

SWS\_Os\_00081

SWS\_Os\_00474

SWS\_Os\_00093

SWS\_Os\_00056

SWS\_Os\_00028, SWS\_Os\_00033, SWS\_Os\_00037, SWS\_Os\_00048, SWS\_Os\_00064, SWS\_Os\_00089, SWS\_Os\_00465, SWS\_Os\_00469, SWS\_Os\_00470, SWS\_Os\_00471, SWS\_Os\_00472, SWS\_Os\_00473,

SWS\_Os\_00051, SWS\_Os\_00052, SWS\_Os\_00069, SWS\_Os\_00070, SWS\_Os\_00088, SWS\_Os\_00092,

SWS\_Os\_00096, SWS\_Os\_00245, SWS\_Os\_00808, SWS\_Os\_00809, SWS\_Os\_00810, SWS\_Os\_00811, SWS\_Os\_00812, SWS\_Os\_00813, SWS\_Os\_00814, SWS\_Os\_91019, SWS\_Os\_91020, SWS\_Os\_91021

SWS\_Os\_00240, SWS\_Os\_00241

SWS\_Os\_00033, SWS\_Os\_00037, SWS\_Os\_00044, SWS\_Os\_00051, SWS\_Os\_00056, SWS\_Os\_00064, SWS\_Os\_00068, SWS\_Os\_00070, SWS\_Os\_00088, SWS\_Os\_00093, SWS\_Os\_00210, SWS\_Os\_00246

SWS\_Os\_00033, SWS\_Os\_00037, SWS\_Os\_00106, SWS\_Os\_00107, SWS\_Os\_00108, SWS\_Os\_00109, SWS\_Os\_00110, SWS\_Os\_00243,

SWS\_Os\_00240, SWS\_Os\_00241

SWS\_Os\_00244

SWS\_Os\_00299

SWS\_Os\_00336

SWS\_Os\_00286

SWS\_Os\_00301

33 of 342 Document ID 34: AUTOSAR\_SWS\_OS

SRS\_Os\_11007 The operating system shall

SRS\_Os\_11008 The OS shall not allow a timing

propagate

SRS\_Os\_11009 The operating system shall

service

SRS\_Os\_11010 The operating system shall

Application

SRS\_Os\_11011 The OS shall protect itself

SRS\_Os\_11012 The OS shall provide

features

SRS\_Os\_11013 The OS shall be capable of

SRS\_Os\_11014 In case of a protection error,

SRS\_Os\_11016 The OS implementation shall

SRS\_Os\_11018 The OS shall provide interrupt mask functions

SRS\_Os\_11019 The AUTOSAR OS generation

vector table

software counter

tool

SRS\_Os\_11020 The OS shall provide a

SRS\_Os\_11021 The OS shall provide a

allow OS-Applications to execute shared code

fault in any OS-Application to

prevent the corruption of the OS by any call of a system

prevent an OS-Application modifying OS objects that are

not owned by that OS-

against OS-Applications attempting to modify control registers directly which are managed by the OS

scalability for its protection

notifying the occurrence of a protection error at runtime

the OS shall provide an action for recovery on OS-, OS-Application and task/ISR-level

offer scalability which is configurable by a generation

tool shall create the interrupt

standard interface to tick a

mechanism to cascade

SWS\_Os\_00568, SWS\_Os\_00569, SWS\_Os\_00579, SWS\_Os\_00583, SWS\_Os\_00596, SWS\_Os\_00600, SWS\_Os\_00606, SWS\_Os\_00616, SWS\_Os\_00626, SWS\_Os\_00627, SWS\_Os\_00628, SWS\_Os\_00672, SWS\_Os\_00673, SWS\_Os\_00674,

SWS\_Os\_00570, SWS\_Os\_00571,

SWS\_Os\_00570, SWS\_Os\_00571, SWS\_Os\_00572, SWS\_Os\_00573, SWS\_Os\_00667, SWS\_Os\_00826

SWS\_Os\_00572, SWS\_Os\_00574, SWS\_Os\_00575, SWS\_Os\_00576, SWS\_Os\_00577, SWS\_Os\_00578, SWS\_Os\_00579, SWS\_Os\_00580, SWS\_Os\_00581, SWS\_Os\_00582, SWS\_Os\_00584, SWS\_Os\_00585, SWS\_Os\_00607, SWS\_Os\_00608, SWS\_Os\_00609, SWS\_Os\_00610, SWS\_Os\_00625, SWS\_Os\_00668, SWS\_Os\_00669, SWS\_Os\_00670, SWS\_Os\_00676, SWS\_Os\_00677, SWS\_Os\_00678, SWS\_Os\_00679, SWS\_Os\_00680, SWS\_Os\_00681, SWS\_Os\_00682, SWS\_Os\_00683, SWS\_Os\_00684, SWS\_Os\_00685

SWS\_Os\_00586, SWS\_Os\_00587, SWS\_Os\_00588, SWS\_Os\_00616, SWS\_Os\_00617, SWS\_Os\_00621, SWS\_Os\_00713, SWS\_Os\_00714, SWS\_Os\_00715, SWS\_Os\_00716

SWS\_Os\_00567, SWS\_Os\_00582

SWS\_Os\_00583, SWS\_Os\_00825

SWS\_Os\_00569, SWS\_Os\_00589, SWS\_Os\_00590, SWS\_Os\_00591, SWS\_Os\_00592, SWS\_Os\_00593, SWS\_Os\_00594, SWS\_Os\_00595, SWS\_Os\_00607, SWS\_Os\_00618, SWS\_Os\_00619, SWS\_Os\_00623, SWS\_Os\_00629, SWS\_Os\_00630, SWS\_Os\_00631, SWS\_Os\_00635, SWS\_Os\_00636, SWS\_Os\_00637, SWS\_Os\_00638, SWS\_Os\_00639, SWS\_Os\_00640, SWS\_Os\_00643, SWS\_Os\_00645, SWS\_Os\_00646, SWS\_Os\_00647, SWS\_Os\_00663,

SWS\_Os\_00675

SWS\_Os\_00573

34 of 342 Document ID 34: AUTOSAR\_SWS\_OS

multiple software counters from a single hardware

manage multiple closely coupled CPU Cores

provide the same degree of predictability as the single core

TASKS and OsISRs shall be assigned statically to cores

system shall be synchronized

counter. SRS\_Os\_80001 The OS shall be able to

SRS\_Os\_80003 The multi core extension shall

SRS\_Os\_80005 OsApplications and as a result

SRS\_Os\_80006 Initialization/Start-up of the

SRS\_Os\_80007 Shutdown procedure shall be

SRS\_Os\_80008 It shall be a common OS

cores

SRS\_Os\_80011 The number of cores that the

SRS\_Os\_80013 The behaviour of services shall

systems

triggered by any core

configuration across multiple

operating system manages shall be configurable offline

be identical to single core

SWS\_Os\_00664, SWS\_Os\_00665

SWS\_Os\_00596, SWS\_Os\_00598, SWS\_Os\_00599, SWS\_Os\_00600, SWS\_Os\_00816, SWS\_Os\_00818, SWS\_Os\_00819, SWS\_Os\_91022,

SWS\_Os\_00602, SWS\_Os\_00604, SWS\_Os\_00605, SWS\_Os\_00817

SWS\_Os\_00632, SWS\_Os\_00633, SWS\_Os\_00634, SWS\_Os\_00641, SWS\_Os\_00642, SWS\_Os\_00644, SWS\_Os\_00648, SWS\_Os\_00649, SWS\_Os\_00650, SWS\_Os\_00652, SWS\_Os\_00653, SWS\_Os\_00654, SWS\_Os\_00655, SWS\_Os\_00656, SWS\_Os\_00657, SWS\_Os\_00658, SWS\_Os\_00659, SWS\_Os\_00660,

SWS\_Os\_00611, SWS\_Os\_00671, SWS\_Os\_00718, SWS\_Os\_00719, SWS\_Os\_00720, SWS\_Os\_00721, SWS\_Os\_00722, SWS\_Os\_00723, SWS\_Os\_00724, SWS\_Os\_00725, SWS\_Os\_00726, SWS\_Os\_00727, SWS\_Os\_00728, SWS\_Os\_00729, SWS\_Os\_00730, SWS\_Os\_00731, SWS\_Os\_00732, SWS\_Os\_00733, SWS\_Os\_00734, SWS\_Os\_00735, SWS\_Os\_00736, SWS\_Os\_00737, SWS\_Os\_00738, SWS\_Os\_00739, SWS\_Os\_00740, SWS\_Os\_00741, SWS\_Os\_00742, SWS\_Os\_00743, SWS\_Os\_00744, SWS\_Os\_00745, SWS\_Os\_00746, SWS\_Os\_00747, SWS\_Os\_00748, SWS\_Os\_00749, SWS\_Os\_00750, SWS\_Os\_00751, SWS\_Os\_00752, SWS\_Os\_00753, SWS\_Os\_00754, SWS\_Os\_00755, SWS\_Os\_00756, SWS\_Os\_00757, SWS\_Os\_00758, SWS\_Os\_00759, SWS\_Os\_00760, SWS\_Os\_00761, SWS\_Os\_00803, SWS\_Os\_00805, SWS\_Os\_00827, SWS\_Os\_00828, SWS\_Os\_00830, SWS\_Os\_00831, SWS\_Os\_00832, SWS\_Os\_00833, SWS\_Os\_00834, SWS\_Os\_00835

SWS\_Os\_00612, SWS\_Os\_00613, SWS\_Os\_00614, SWS\_Os\_00615, SWS\_Os\_00620, SWS\_Os\_00622, SWS\_Os\_00624, SWS\_Os\_00648, SWS\_Os\_00649, SWS\_Os\_00650, SWS\_Os\_00651, SWS\_Os\_00652, SWS\_Os\_00653, SWS\_Os\_00654, SWS\_Os\_00655, SWS\_Os\_00656, SWS\_Os\_00657, SWS\_Os\_00658, SWS\_Os\_00659, SWS\_Os\_00660, SWS\_Os\_00661, SWS\_Os\_00666,

SWS\_Os\_91023

SWS\_Os\_00661

SRS\_Os\_80015 The MC extensions shall

cores

SRS\_Os\_80016 Event mechanism shall work across cores

SRS\_Os\_80018 A method to synchronize tasks

provided

SRS\_Os\_80020 A data exchange mechanism shall be provided

SRS\_Os\_80021 The MC extension of the

AUTOSAR environment shall support a mutual exclusion mechanism between cores that shall not cause deadlocks

provide a mechanism to activate tasks on different

on more than one core shall be

35 of 342 Document ID 34: AUTOSAR\_SWS\_OS

SWS\_Os\_00686, SWS\_Os\_00687, SWS\_Os\_00688, SWS\_Os\_00689, SWS\_Os\_00690, SWS\_Os\_00691, SWS\_Os\_00692, SWS\_Os\_00693, SWS\_Os\_00694, SWS\_Os\_00695, SWS\_Os\_00696, SWS\_Os\_00697, SWS\_Os\_00698, SWS\_Os\_00699, SWS\_Os\_00700, SWS\_Os\_00701, SWS\_Os\_00703, SWS\_Os\_00704, SWS\_Os\_00705, SWS\_Os\_00706, SWS\_Os\_00707, SWS\_Os\_00708, SWS\_Os\_00709, SWS\_Os\_00710, SWS\_Os\_00711, SWS\_Os\_00712, SWS\_Os\_00792, SWS\_Os\_00801

SWS\_Os\_00770, SWS\_Os\_00771,

SWS\_Os\_00574, SWS\_Os\_00575, SWS\_Os\_00576, SWS\_Os\_00577, SWS\_Os\_00584, SWS\_Os\_00585, SWS\_Os\_00676, SWS\_Os\_00677, SWS\_Os\_00678, SWS\_Os\_00679, SWS\_Os\_00680, SWS\_Os\_00681, SWS\_Os\_00682, SWS\_Os\_00683, SWS\_Os\_00684, SWS\_Os\_00685

SWS\_Os\_00574, SWS\_Os\_00575, SWS\_Os\_00576, SWS\_Os\_00577, SWS\_Os\_00584, SWS\_Os\_00585, SWS\_Os\_00676, SWS\_Os\_00677, SWS\_Os\_00678, SWS\_Os\_00679, SWS\_Os\_00680, SWS\_Os\_00681, SWS\_Os\_00682, SWS\_Os\_00683, SWS\_Os\_00684, SWS\_Os\_00685

SWS\_Os\_00802

36 of 342 Document ID 34: AUTOSAR\_SWS\_OS

SRS\_Os\_80023 The OS shall execute an

operation which can be selected at runtime, in case no task is going to be scheduled

of the cores in a multi core

any of the cores in a multi core

on a specific core

SRS\_Os\_80026 It shall be possible to start any

SRS\_Os\_80027 It shall be possible to initialize

system

system

37 of 342 Document ID 34: AUTOSAR\_SWS\_OS

It is too inefficient to achieve timing and memory protection for alarm callbacks. They

The OSEK/VDX Operating System [\[16\]](#page-19-4) is widely used in the automotive industry and has been proven in use in all classes of ECUs found in modern vehicles. The concepts that OSEK OS has introduced are widely understood and the automotive industry has many years of collective experience in engineering OSEK OS based

OSEK OS is an event-triggered operating system. This provides high flexibility in the design and maintenance of AUTOSAR based systems. Event triggering gives freedom for the selection of the events to drive scheduling at runtime, for example

For these reasons the core functionality of the AUTOSAR OS shall be based upon the OSEK OS. In particular OSEK OS provides the following features to support

angular rotation, local time source, global time source, error occurrence etc.

<span id="page-36-0"></span>**7 Functional specification**

<span id="page-36-2"></span>**7.1.1 Background & Rationale**

<span id="page-36-1"></span>**7.1 Core OS**

systems.

concepts in AUTOSAR:

specification [\[16\]](#page-19-4) for details.

<span id="page-36-3"></span>**7.1.2 Requirements**

<span id="page-36-4"></span>**7.1.2.1 Restrictions on OSEK OS**

fixed priority-based scheduling facilities for handling interrupts

only interrupts with higher priority than tasks

some protection against incorrect use of OS services

a startup interface through StartOS() and the StartupHook()

the use of existing OSEK OS features or extend existing OSEK OS features.

backward compatible with the OSEK OS API [\[16\].](#page-19-4) ⌋ (SRS\_Os\_00097)

are therefore not allowed in specific scalability classes [\(SWS\\_Os\\_00242\)](#page-37-0)

a shutdown interface through ShutdownOS() and the ShutdownHook()

OSEK OS provides many features in addition to these. Readers should consult the

Basing AUTOSAR OS on OSEK OS means that legacy applications will be backward compatible – i.e. applications written for OSEK OS will run on AUTOSAR OS. However, some of the features introduced by AUTOSAR OS require restrictions on

**[SWS\_Os\_00001]** ⌈The Operating System module shall provide an API that is

38 of 342 Document ID 34: AUTOSAR\_SWS\_OS

zero, the service shall return E\_OS\_VALUE in standard and extended status . ⌋ ( )

**[SWS\_Os\_00304]** ⌈If in a call to SetRelAlarm() the parameter "increment" is set to

<span id="page-37-0"></span>**[SWS\_Os\_00242]** ⌈The Operating System module shall only allow Alarm Callbacks

OSEK OS is required to provide functionality to handle inter-task (internal) communication according to the OSEK COM specification when internal communication only is required in the system. In AUTOSAR, internal communication is provided by the AUTOSAR RTE or by AUTOSAR COM at least one of which will

AUTOSAR OS, when used in an AUTOSAR system, therefore does not need to

An OSEK OS must implement internal communication if the symbol LOCALMESSAGESONLY is defined. AUTOSAR OS can deprecate the need to implement OSEK COM functionality and maintain compatibility with OSEK suite of specifications by ensuring that AUTOSAR OS always exists in an environment where

OSEK OS has one special resource called RES\_SCHEDULER. This resource has 2

the RES\_SCHEDULER is always known by the OS.

resource cannot be preempted by other Tasks.

assigned the priority of the highest priority task in the system.

**7.1.2.2 Undefined Behaviour in OSEK OS**

specification by defining the required behaviour.

1. It is always present in the system, even if it is not configured. This means that

2. It has always the highest Task priority. This means a Task which allocates this

Since special cases are always hard to handle (e.g. in this case with respect to timing protection) AUTOSAR OS handles RES\_SCHEDULER as any other resource. This means that the RES\_SCHEDULER is not automatically created. However, a configuration attribute allows that a resource in AUTOSAR OS can optionally be

For backwards compatibility with OSEK OS systems, see Chapter [12.7](#page-335-0) on how to configure a standard resource called RES\_SCHEDULER in a way that make it compatible with the resource of the same name which is declared automatically in

In OSEK OS users must declare Operating System objects with specific macros (e.g. DeclareTask(), …) An AUTOSAR OS implementation shall not depend on such declarations and shall (for backwards compatibility) supply macros without

There are a number of cases where the behaviour of OSEK OS is undefined. These cases represent a barrier to portability. AUTOSAR OS tightens the OSEK OS

in Scalability Class 1. ⌋ ( )

be present for all AUTOSAR ECUs.

support internal communication.

LOCALMESSAGESONLY is undefined.

specific aspects:

OSEK OS.

functionality.

39 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00424]** ⌈The first call to StartOS() (for starting the Operating System)

**[SWS\_Os\_00425]** ⌈If ShutdownOS() is called and ShutdownHook() returns then the Operating System module shall disable all interrupts and enter an endless loop. ⌋

<span id="page-38-0"></span>**[SWS\_Os\_00299]** ⌈The Operating System module shall provide the services DisableAllInterrupts(), EnableAllInterrupts(), SuspendAllInterrupts(), ResumeAllInterrupts() prior to calling StartOS() and after calling

It is assumed that the static variables of the functions mentioned in [SWS\\_Os\\_00299](#page-38-0)

**[SWS\_Os\_00301]** ⌈The Operating System module shall provide the ability to increment a software counter as an alternative action on alarm expiry. ⌋

The Operating System module provides API service IncrementCounter() (see

<span id="page-38-1"></span>**[SWS\_Os\_00476]** ⌈The Operating System module shall allow to automatically start

preconfigured absolute alarms during the start of the Operating System. ⌋ ( )

[SWS\\_Os\\_00476](#page-38-1) is an extension to OSEK OS which allows this only for relative

**[SWS\_Os\_00566]** ⌈The Operating System API shall check in extended mode all pointer arguments for a NULL pointer and return E\_OS\_PARAM\_POINTER in extended

shall not return. ⌋ ( )

**7.1.2.3 Extensions to OSEK OS**

ShutdownOS().⌋ (SRS\_Os\_11018)

SWS\_Os\_00399) to increment a software counter.

status if such an argument is NULL. ⌋ ( )

are initialized.

(SRS\_Os\_11021)

alarms.

( )

40 of 342 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-39-0"></span>**7.2 Software Free Running Timer**

handled by the GPT driver. ⌋ (SRS\_Frt\_00020)

<span id="page-39-1"></span>modulus. ⌋ (SRS\_Frt\_00030, SRS\_Frt\_00031)

drives counter).

previously read tick value.

measurements. For more details see also [\[5\]](#page-18-5) (SWFRT).

Due to the fact that the number of timers is often very limited, some functionality and configuration is added to extend the reuse of timers. E.g. this allows timer

**[SWS\_Os\_00374]** ⌈The Operating System module shall handle all the initialization and configuration of timers used directly by the Operating System module and not

The Operating System module provides API service GetCounterValue() (see SWS\_Os\_00383) to read the current count value of a counter (returning either the hardware timer ticks if counter is driven by hardware or the software ticks when user

The Operating System module provides API service GetElapsedValue() (see SWS\_Os\_00392) to get the number of ticks between the current tick value and a

<span id="page-39-2"></span>**[SWS\_Os\_00384]** ⌈The Operating System module shall adjust the read out values of hardware timers (which drive counters) in such that the lowest value is zero and consecutive reads return an increasing count value until the timer wraps at its

41 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**Figure 7.1: Anatomy of a Schedule Table**

Delay=InitialOffset+FinalDelay=14 0 12 20 32 40 0 Schedule Table Duration = 50 ticks

**Expiry Point 3 Task Activations** TaskA TaskE **Event Settings** <none> **Offset** 20 ticks

**Expiry Point 4 Task Activations** TaskA TaskE **Event Settings** EventQ:TaskC EventQ:TaskE **Offset** 32 ticks

Delay=12 Delay=8

**Expiry Point 5 Task Activations** TaskB TaskF **Event Settings** EventP:TaskC **Offset** 40 ticks

FinalDelay=10

Final Expiry Point

It is possible to implement a statically defined task activation mechanism using an OSEK counter and a series of auto started alarms. In the simple case, this can be achieved by specifying that the alarms are not modified once started. Run-time modifications can only be made if relative synchronization between alarms can be guaranteed. This typically means modifying the alarms while associated counter tick

Schedule Tables address the synchronization issue by providing an encapsulation of

Each schedule table has a duration in ticks. The duration is measured from zero and

At runtime, the Operating System module will iterate over the schedule table, processing each expiry point in turn. The iteration is driven by an OSEK counter. It therefore follows that the properties of the counter have an impact on what is

one or more actions that must occur when it is processed where an action is

a statically defined set of expiry points. Each expiry point defines:

the activation of a task or the setting of an event. An offset in ticks from the start of the schedule table

defines the modulus of the schedule table.

possible to configure on the schedule table.

**7.3.2.1 Structure of a Schedule Table**

Delay=8 Delay=8

**Expiry Point 2 Task Activations** <none> **Event Settings** EventP:TaskC EventP:TaskD **Offset** 12 ticks

<span id="page-40-0"></span>**7.3 Schedule Tables**

interrupts are disabled.

<span id="page-40-2"></span>**7.3.2 Requirements**

**Expiry Point 1 Task Activations** TaskA TaskB **Event Settings** EventP:TaskC EventP:TaskD **Offset** 4 ticks

Initial Expiry Point

4

InitialOffset=4

<span id="page-40-1"></span>**7.3.1 Background & Rationale**

42 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00401]** ⌈A schedule table shall have at least one expiry point. ⌋ ( )

activate. ⌋ ( )

the schedule table. ⌋ ( )

**7.3.2.2 Constraints on Expiry Points**

delay to the logical end of the schedule table.

set. ⌋ ( )

action.

offset.

( )

( )

offset. ⌋ ( )

one event. ⌋ ( )

**[SWS\_Os\_00402]** ⌈An expiry point shall contain a (possibly empty) set of tasks to

**[SWS\_Os\_00403]** ⌈An expiry point shall contain a (possibly empty) set of events to

**[SWS\_Os\_00404]** ⌈An expiry point shall contain an offset in ticks from the start of

There is no use case for an empty expiry point, so each one must define at least one

**[SWS\_Os\_00407]** ⌈An expiry point shall activate at least one task OR set at least

The OS needs to know the order in which expiry points are processed. It is therefore necessary to ensure that the expiry points on a schedule table can be totally ordered. This is guaranteed by forcing each expiry point on a schedule table to have a unique

**[SWS\_Os\_00442]** : ⌈Each expiry point on a given schedule table shall have a unique

Iteration over expiry points on a schedule table is driven by an OSEK counter. The characteristics of the counter – OsCounterMinCycle and

**[SWS\_Os\_00443]** ⌈The Initial Offset shall be zero OR in the range OsCounterMinCycle .. OsCounterMaxAllowedValue of the underlying counter. ⌋

Similarly, constraints apply to the delays between of adjacent expiry points and the

**[SWS\_Os\_00408]** ⌈The delay between adjacent expiry points shall be in the range OsCounterMinCycle .. OsCounterMaxAllowedValue of the underlying counter. ⌋

OsCounterMaxAllowedValue – place constraints on expiry point offsets.

43 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**7.3.2.3 Processing Schedule Tables**

increasing offset. ⌋ (SRS\_Os\_00098)

by exactly one counter. ⌋ ( )

tables to be processed concurrently. ⌋ (SRS\_Os\_00098)

one schedule table per counter at any given time. ⌋ ( )

strict ordering of actions on the expiry point.

them.

on an expiry point first and then set events. ⌋ ( )

**[SWS\_Os\_00002]** ⌈The Operating System module shall process each expiry point on a schedule table from the Initial Expiry Point to the Final Expiry Point in order of

**[SWS\_Os\_00007]** ⌈The Operating System module shall permit multiple schedule

**[SWS\_Os\_00409]** ⌈A schedule table of the Operating System module shall be driven

**[SWS\_Os\_00410]** ⌈The Operating System module shall be able to process at least

**[SWS\_Os\_00411]** ⌈The Operating System module shall make use of ticks so that

It is possible to activate a task and set (one or more unique) events for the same task at the same expiry point. The ordering of task activations and event settings performed from the expiry point could lead to different implementations exhibiting different behaviour (for example, activating a suspended task and then setting and event on the task would succeed but if the ordering was reversed then the event setting would fail). To prevent such non-determinism, it is necessary to enforce a

**[SWS\_Os\_00412]** ⌈The Operating System module shall process all task activations

A schedule table always has a defined state and the following figure illustrates the different states (for a non-synchronized schedule table) and the transitions between

one tick on the counter corresponds to one tick on the schedule table. ⌋ ( )

SCHEDULETABLE\_NEXT

*"previous" schedule table ends*

**Figure 7.2: States of a schedule table**

If a schedule table is not active – this means that is not processed by the Operating System – the state is SCHEDULETABLE\_STOPPED. After starting a schedule tables enters the SCHEDULETABLE\_RUNNING state where the OS processes the expiry points. If the service to switch a schedule table is called a schedule table enters the

A schedule table may or may not repeat after the final expiry point is processed. This

1. single-shot – the schedule table processes each expiry point in sequence and then stops at the end. This is useful for triggering a phased sequence of

2. repeating – the schedule table processes each expiry point in turn, after processing the final expiry point, it loops back to the initial expire point. This is useful for building applications that perform repeated processing or system

A repeating schedule table means that each expiry point is repeated at a period

**[SWS\_Os\_00413]** ⌈The schedule table shall be configurable as either single-shot or

**[SWS\_Os\_00009]** ⌈If the schedule table is single-shot, the Operating System module shall stop the processing of the schedule table Final Delay ticks after the

SCHEDULETABLE\_NEXT state and waits until the "current" schedule table ends.

which need to synchronize processing to a driver source.

StartScheduleTableAbs() StartScheduleTableRel()

*OR schedule table ends* NextScheduleTable()

SCHEDULETABLE\_RUNNING

**7.3.2.4 Repeated Schedule Table Processing**

actions in response to some trigger

allows two types of behaviour:

equal to the schedule table duration.

Final Expiry Point is processed. ⌋ ( )

repeating. ⌋ ( )

SCHEDULETABLE\_STOPPED

StopScheduleTable()

StopScheduleTable()

44 of 342 Document ID 34: AUTOSAR\_SWS\_OS

45 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00427]** ⌈If the schedule table is single-shot, the Operating System module shall allow a Final Delay between 0 .. OsCounterMaxAllowedValue of the

**[SWS\_Os\_00444]** ⌈For periodic schedule tables the value of Final Delay shall be in the range OsCounterMinCycle .. OsCounterMaxAllowedValue of the underlying

**[SWS\_Os\_00194]** ⌈After processing the Final Expiry Point, and if the schedule table is repeating, the Operating System shall process the next Initial Expiry Point, after

The application is responsible for starting and stopping the processing of a schedule

The Operating System module provides the service StartScheduleTableAbs() (see SWS\_Os\_00358) to start the processing of a schedule table at an absolute value "Start" on the underlying counter. (The Initial Expiry Point has to be processed

The Operating System module provides the service StartScheduleTableRel() (see SWS\_Os\_00347) to start the processing of a schedule table at "Offset" relative to the "Now" value on the underlying counter (The Initial Expiry Point shall be processed when the value of the underlying counter equals Now + Offset +

The figure below illustrates the two different methods for a schedule table driven by a counter with a modulus of 65536 (i.e. an OsCounterMaxAllowedValue = 65535).

when the value of the underlying counter equals Start + InitialOffset).

Final Delay plus Initial Offset ticks have elapsed. ⌋ ( )

**7.3.2.5 Controlling Schedule Table Processing**

underlying counter. ⌋ ( )

counter. ⌋ ( )

table.

InitialOffset).

**EP1 EP2 EP3**

**0 1 2 3 4 5 6 7 8 9 0 1 2 3 4**

46 of 342 Document ID 34: AUTOSAR\_SWS\_OS

The Operating System module provides the service NextScheduleTable() (see SWS\_Os\_00191) to switch the processing from one schedule table to another

**0 1 2 3 4 5 6 7 8 9**

**0 1 2 3 4 5 6 7 8 9**

StartScheduleTableRel(Tbl,2);

point while the schedule table is running.

schedule table. ⌋ ( )

schedule table.

Process Initial Expiry Point when the Counter = 2 + Initial Offset = 2

Process Initial Expiry Point when the Counter = Now + 2 + Initial Offset = 1

**<sup>65530</sup> <sup>10</sup> <sup>11</sup> <sup>12</sup> <sup>13</sup> <sup>14</sup> <sup>15</sup> <sup>16</sup> <sup>17</sup> <sup>18</sup> <sup>19</sup> <sup>20</sup> <sup>21</sup> <sup>22</sup> <sup>23</sup> <sup>24</sup> <sup>25</sup> <sup>26</sup>**

**<sup>65530</sup> <sup>10</sup> <sup>11</sup> <sup>12</sup> <sup>13</sup> <sup>14</sup> <sup>15</sup> <sup>16</sup> <sup>17</sup> <sup>18</sup> <sup>19</sup> <sup>20</sup> <sup>21</sup> <sup>22</sup> <sup>23</sup> <sup>24</sup> <sup>25</sup> <sup>26</sup>**

**Figure 7.3: Starting a Schedule Table at an Absolute and a Relative Count**

The Operating System module provides the service StopScheduleTable() (see SWS\_Os\_00006) to cancel the processing of a schedule table immediately at any

**[SWS\_Os\_00428]** ⌈If schedule table processing has been cancelled before reaching the Final Expiry Point and is subsequently restarted then SWS\_Os\_00358/SWS\_Os\_00347 means that the re-start occurs from the start of the

**EP1 EP2 EP3**

**0 1 2 3 4 5 6 7 8 9**

**EP1 EP2 EP3**

**Schedule Table Tbl** Initial Offset = 2 Final Delay = 2 Duration = 10

**0 1 2 3 4 5 6 7 8 9**

StartScheduleTableAbs(Tbl,2);

STOPPED RUNNING

**0 1 2 3 4 5 6 7 8 9**

**EP1 EP2 EP3**

STOPPED RUNNING

**EP1 EP2 EP3**

**0 1 2 3 4 5 6 7 8 9 0**

**65535 65534 65533 65532 65531**

**65535 65534 65533 65532 65531**

AUTOSAR CP R20-11

**EP1**

OS Counter

OS Counter

**EP1 EP2**

**0 1 2 3 4 5 6 7**

47 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00414]** ⌈When a schedule table switch is requested, the OS shall continue to process expiry points on the current schedule table. After the Final Expiry Point there will be a delay equivalent to Final Delay ticks before processing the switched-to schedule table. The initial expiry point will be processed after initial

The Operating System module provides the service GetScheduleTableStatus()

Schedule tables can be configured (see chapter 10) to start automatically during start of the Operating System module (like Tasks and Alarms in OSEK OS). OSEK OS defines a specific order: Autostart of Tasks is performed before autostart of alarms.

**[SWS\_Os\_00510]** ⌈The Operating System module shall perform the autostart of

schedule tables during startup after the autostart of Tasks and Alarms. ⌋ ( )

(see SWS\_Os\_00227) to query the state of a schedule table.

AUTOSAR OS extends this with schedule tables.

offset. ⌋ ( )

48 of 342 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-47-0"></span>**7.4 Schedule Table Synchronization** 

The absolute time at which the Initial Expiry Point on a schedule table is processed is under user control. However, if the schedule table repeats then it is not guaranteed that the absolute count value at which the initial expiry point was first processed is the same count value at which it is subsequently processed. This is because the

In many cases it may be important that schedule table expiry points are processed at specific absolute values of the underlying counter. This is called **synchronization**.

Synchronization of expiry points to degrees of angular rotation for motor

 Synchronizing the computation to a global (network) time base. Note that in AUTOSAR, the Operating System does not provide a global (network) time

2. other AUTOSAR modules, most notably FlexRay, provide this

3. if the Operating System is required to synchronize to multiple global (network) time sources (for example when building a gateway between two time-triggered networks) the Operating System cannot be the source of a

1. implicit synchronization – the counter driving the schedule table is the counter with which synchronization is required. This is typically how synchronization with time-triggered networking technologies (e.g. FlexRay, TTP) is achieved – the underlying hardware manages network time synchronization and simply presents time as an output/compare timer interface to the Operating System. The following figure shows the possible states for schedule tables with implicit

duration of the schedule table need not be equal to the counter modulus.

1. a global time may not be needed in many cases

AUTOSAR OS provides support for synchronization in two ways:

independently to the Operating System

<span id="page-47-1"></span>**7.4.1 Background & Rationale**

Typical use-cases include:

management

source because

synchronization.

unique global time.

StopScheduleTable()

*"previous" ScheduleTable ends*

SetScheduleTableAsync(*) OR ABS(CounterValue-GlobalValue)>PRECISION*

*"previous" ScheduleTable ends*

SCHEDULETABLE\_NEXT

StopScheduleTable()

SCHEDULETABLE\_NEXT

49 of 342 Document ID 34: AUTOSAR\_SWS\_OS

StopScheduleTable()

*ABS(CounterValue-GlobalValue)<=PRECISION*

SCHEDULETABLE\_RUNNING

StartScheduleTableAbs() StartScheduleTableRel()

NextScheduleTable()

SCHEDULETABLE\_RUNNING\_AND \_SYNCHRONOUS

StopScheduleTable()

schedule tables.

SCHEDULETABLE\_STOPPED

SCHEDULETABLE\_WAITING

StartScheduleTableSync()

SyncScheduleTable()

StopScheduleTable()

StopScheduleTable()

SCHEDULETABLE\_STOPPED

SCHEDULETABLE\_RUNNING\_AND \_SYNCHRONOUS

**Figure 7.4: States of an implicit synchronized schedule table**

2. explicit synchronization – the schedule table is driven by an Operating System counter which is **not** the counter with which synchronization is required. The Operating System provides additional functionality to keep schedule table processing driven by the Operating System counter synchronized with the synchronization counter. This is typically how synchronization with periodically broadcast global times works. The next figure shows the states of such

StartScheduleTableAbs()

NextScheduleTable()

50 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**Figure 7.5: States of an explicit synchronized schedule table (not all conditions for transitions are shown in the picture)**

**[SWS\_Os\_00013]** ⌈The Operating System module shall provide the ability to synchronize the processing of schedule table to known counter values. ⌋

The Operating System module does not need to provide any additional support for implicit synchronization of schedule tables. However, it is necessary to constrain configuration and runtime control of the schedule table so that ticks on the configured schedule table can be aligned with ticks on the counter. This requires the range of the schedule table to be identical to the range of the counter (the equality of tick resolution of each is guaranteed by the requirements on the schedule table / counter

**[SWS\_Os\_00429]** ⌈A schedule table of the Operating System module that is implicitly synchronized shall have a Duration equal to OsCounterMaxAllowedValue

To synchronize the processing of the schedule table it must be started at a known counter value. The implication of this is that a schedule table requiring implicit synchronization must only be started at an absolute counter value and cannot be

**[SWS\_Os\_00430]** ⌈The Operating System module shall prevent a schedule table

When the schedule table is started at an absolute counter value each expiry point will be processed when the counter equals the value specified in the service call plus expiry point's offset. The common use-case is to ensure that the offsets specified in the schedule table configuration correspond to absolute values of the underlying counter. This is achieved trivially using StartScheduleTableAbs(Tbl,0) as shown

that is implicitly synchronized from being started at a relative count value. ⌋ ( )

<span id="page-49-0"></span>**7.4.2 Requirements**

**7.4.2.1 Implicit Synchronization**

+ 1 of its associated OSEK OS counter. ⌋ ( )

started at a relative count value.

(SRS\_Os\_11002)

interaction):

below.

**EP1 EP2 EP3**

**0 1 2 3 4 5 6 7 8 9 0 1 2 3 4**

51 of 342 Document ID 34: AUTOSAR\_SWS\_OS

The function of explicit synchronization is for the Operating System module to keep processing each expiry point at absolute value of the synchronization counter equal

**0 1 2 3 4 5 6 7 8 9**

**0 1 2 3 4 5 6 7 8 9**

Process Initial Expiry Point when the Counter = 0 + Initial Offset = 2

Operating System module's counter and the synchronization counter:

a duration no greater than modulus of the drive counter. ⌋ ( )

**4 5 6 7 8 9 0 1 2 3 4 5 6 7 8 9 0 1 2 3 4**

**Figure 7.6: Example for implicit synchronized schedule table**

An explicitly synchronized schedule table requires additional support from the Operating System module. The schedule table is driven by an Operating System module's counter as normal (termed the "drive counter") but processing needs to be synchronized with a different counter (termed the "synchronization counter") which is

The following constraints must be enforced between the schedule table, the

**[SWS\_Os\_00431]** ⌈A schedule table that is explicitly synchronized shall have

**[SWS\_Os\_00462]** ⌈A schedule table that is explicitly synchronized shall have

resolution as the drive counter associated with the schedule table. This means

a duration equal to the modulus of the synchronization counter. ⌋ ( )

**[SWS\_Os\_00463]** ⌈The synchronization counter shall have the same

that a tick on the schedule table has the same duration as a tick on the

Note that it is in the responsibility of the Operating System module user to verify that

StartScheduleTableAbs(Tbl,0);

not an Operating System module's counter object.

**7.4.2.2 Explicit Synchronization**

Constraint1:

Constraint2:

Constraint3:

synchronization counter. ⌋ ( )

Constraints 2 and 3 are satisfied by their system.

STOPPED RUNNING AND SYNCHRONOUS

**EP1 EP2 EP3**

AUTOSAR CP R20-11

**EP1**

OS Counter

52 of 342 Document ID 34: AUTOSAR\_SWS\_OS

decide whether (or not) any action to achieve synchronization is required.

The Operating System module must be told the value of the synchronization counter. Since the schedule table duration is equal to the modulus of the synchronization counter, the Operating System module can use this to determine the drift between the current count value on the schedule table time and the synchronization count and

to the expiry point's offset. This means that explicit synchronization always assumes that the notional zero of the schedule table has to be synchronized with absolute

To achieve this, the Operating System module must be told the value of the synchronization counter by the user. As the modulus of the synchronization counter and the schedule table are identical, the Operating System module can use this information to calculate drift. The Operating System module then automatically adjusts the delay between specially configured expiry points, retarding them or

1. Asynchronous start: Start the schedule table at an arbitrary value of the

2. Synchronous start: Start the schedule table at absolute value zero of the synchronization counter only after a synchronization count has been provided.

Asynchronous start is provided by the existing absolute and relative schedule table start services. Both of these services set the point at which the initial expiry point is processed with respect to the driver counter not the synchronization counter. This allows the schedule table to start running before the value of the synchronization

Synchronous start requires an additional service that starts the schedule table only after the Operating System module is told the value of the synchronization counter.

The Operating System module provides the service StartScheduleTableSynchron() (see SWS\_Os\_00201) to start an explicitly synchronized schedule table synchronously. The Initial Expiry Point will be processed after (Duration – Value) + Initial Offset ticks of the driver counter have elapsed where Value is the absolute value of the synchronization counter provided to the schedule

**[SWS\_Os\_00435]** ⌈If an explicitly synchronized schedule table was started synchronously, then the Operating System module shall guarantee that it has state

"waiting" when the call of service StartScheduleTableSynchron() returns. ⌋ ( )

**7.4.2.2.2 Providing a Synchronization Count**

advancing them as appropriate, to ensure that synchronization is maintained.

There are two options for starting an explicitly synchronized schedule table:

This may mean waiting for first synchronization indefinitely.

value zero on the synchronization counter.

synchronization counter.

**7.4.2.2.1 Startup**

counter is known.

table.

53 of 342 Document ID 34: AUTOSAR\_SWS\_OS

The Operating System module provides the service SyncScheduleTable() (see SWS\_Os\_00199) to provide the schedule table with a synchronization count and

A schedule table defaults to denying adjustment at all expiry points. Adjustment is allowed only when explicitly configured. The range of adjustment that the Operating System module can make at an adjustable expiry point is controlled by specifying:

OsScheduleTableMaxShorten : the maximum value that can be subtracted

OsScheduleTableMaxLengthen: the maximum value that can be added to the

The following figure illustrates the behaviour depending on

OsScheduleTableMaxShorten and OsScheduleTableMaxLengthen:

start synchronization.

**7.4.2.2.3 Specifying Synchronization Bounds**

from the expiry offset

expiry point offset

54 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**Figure 7.7: Adjustment of Expiry Points**

**[SWS\_Os\_00415]** ⌈An expiry point shall permit the configuration of an OsScheduleTableMaxShorten that defines the maximum number of ticks that can

**[SWS\_Os\_00416]** ⌈An expiry point shall permit the configuration of an OsScheduleTableMaxLengthen that defines the maximum number of ticks that can

When performing synchronization it is important that the expiry points on the schedule table are processed according to the total ordering defined by their offsets. This means that the range of permitted values for OsScheduleTableMaxShorten and OsScheduleTableMaxLengthen must ensure that the next expiry point is not retarded into the past or advanced beyond more than one iteration of the schedule

be subtracted from expiry point offset. ⌋ ( )

be added to expiry point offset. ⌋ ( )

table.

55 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00436]** ⌈The value of (Offset – OsScheduleTableMaxShorten ) of an expiry point shall be greater than (Offset + OsCounterMinCycle) of the pervious

**[SWS\_Os\_00559]** ⌈The value of OsScheduleTableMaxLengthen shall be smaller

**[SWS\_Os\_00437]** ⌈The value of (OsScheduleTableMaxLengthen + delay\_from\_previous\_EP) of an expiry point shall be less than the

Explicitly synchronized schedule tables allow the tolerance of some drift between the schedule table value and the synchronization counter value. This tolerance can be zero, indicating that the schedule table is not considered synchronized unless the

**[SWS\_Os\_00438]** ⌈A schedule table shall define a precision bound with a value in

The Operating System module uses the synchronization count to support (re-)synchronization of a schedule table at each expiry point by calculating an adjustment to the delay to the next expiry point. This provides faster resynchronization of the schedule table than doing the action on the final expiry point.

**[SWS\_Os\_00206]** ⌈When a new synchronization count is provided, the Operating System module shall calculate the current deviation between the explicitly

It is meaningless to try and synchronize an explicitly synchronized schedule table

**[SWS\_Os\_00417]** ⌈The Operating System module shall start to synchronize an explicitly synchronized schedule table after a synchronization count is provided AND

**[SWS\_Os\_00418]** ⌈The Operating System module shall set the state of an explicitly synchronized schedule table to "running and synchronous" if the deviation is less than or equal to the configured OsScheduleTblExplicitPrecision threshold. ⌋ ( )

synchronized scheduled table and the synchronization count. ⌋ (SRS\_Os\_11002)

expiry point. ⌋ ( )

values are identical.

the range 0 to duration. ⌋ ( )

**7.4.2.3 Performing Synchronization**

before a synchronization count is provided.

shall continue to adjust expiry points until synchronized. ⌋ ( )

than the duration of the schedule table. ⌋ ( )

OsCounterMaxAllowedValue of the underlying counter. ⌋ ( )

56 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**Figure 7.8: Explicit Schedule Table Synchronization**

<span id="page-55-0"></span>The Operating System module provides the service SetScheduleTableAsync() (see SWS\_Os\_00422) to cancel synchronization being performed at adjustable

**[SWS\_Os\_00419]** ⌈The Operating System module shall set the state of an explicitly synchronized schedule table to "running" if the deviation is greater than the

**[SWS\_Os\_00420]** ⌈IF the deviation is non-zero AND the next expiry point is adjustable AND the table is behind the sync counter (TableTicksAheadOfSyncCounter <= TableTicksBehindOfSyncCounter) THEN the OS shall set the next EP to expire delay - min(MaxShorten, Deviation) ticks from the

**[SWS\_Os\_00421]** ⌈IF the deviation is non-zero AND the next expiry point is adjustable AND the table is ahead of the sync counter (TableTicksAheadOfSyncCounter > TableTicksBehindOfSyncCounter) THEN the OS shall set the next EP to expire delay + min(MaxLengthen, Deviation) ticks from the

**[Figure 7.8:](#page-55-0)** shows explicit synchronization of a schedule table. It assumes the

configured OsScheduleTblExplicitPrecision threshold. ⌋ ( )

 EP1-3 have OsScheduleTableMaxLengthen=2 EP1-3 have OsScheduleTableMaxShorten =1

current expiry. ⌋ ( )

current expiry. ⌋ ( )

expiry points on a schedule table.

following:

57 of 342 Document ID 34: AUTOSAR\_SWS\_OS

The Operating System module provides the service GetScheduleTableStatus() (see SWS\_Os\_00227) to query the state of a schedule table also with respect to

On processors that do not provide any memory protection hardware it may still be necessary to provide a "best effort with available resources" scheme for detectable classes of memory faults. Stack monitoring will identify where a task or ISR has exceeded a specified stack usage at context switch time. This may mean that there is considerable time between the system being in error and that fault being detected. Similarly, the error may have been cleared at the point the fault is notified (the stack

It is not usually sufficient to simply monitor the entire stack space for the system because it is not necessarily the Task/ISR that was executing that used more than stack space than required – it could be a lower priority object that was pre-empted.

Significant debugging time can be saved by letting the Operating System correctly

Note that for systems using an MPU and scalability class 3 or 4 a stack overflow may cause a memory exception before the stack monitoring is able to detect the fault.

**[SWS\_Os\_00067]** ⌈The Operating System module shall provide a stack monitoring

**[SWS\_Os\_00068]** ⌈If a stack fault is detected by stack monitoring AND no ProtectionHook() is configured, the Operating System module shall call the ShutdownOS() service with the status E\_OS\_STACKFAULT. ⌋ (SRS\_Os\_11003,

**[SWS\_Os\_00396]** ⌈If a stack fault is detected by stack monitoring AND a ProtectionHook() is configured the Operating System module shall call the

ProtectionHook() with the status E\_OS\_STACKFAULT. ⌋ ( )

which detects possible stack faults of Task(s)/Category 2 ISR(s). ⌋ (SRS\_Os\_11003)

may be less than the specified size when the context switch occurs).

synchronization.

<span id="page-56-0"></span>**7.5 Stack Monitoring Facilities**

identify the Task/Category 2 ISR in error.

<span id="page-56-2"></span>**7.5.2 Requirements**

SRS\_Os\_11013)

<span id="page-56-3"></span>**7.6 OS-Application**

<span id="page-56-1"></span>**7.5.1 Background & Rationale**

58 of 342 Document ID 34: AUTOSAR\_SWS\_OS

An AUTOSAR OS must be capable of supporting a collection of Operating System objects (Tasks, ISRs, Alarms, Schedule tables, Counters) that form a cohesive

The Operating System module is responsible for scheduling the available processing resource between the OS-Applications that share the processor. If OS-Application(s) are used, all Tasks, ISRs, Counters, Alarms and Schedule tables must belong to an OS-Application. All objects which belong to the same OS-Application have access to each other. The right to access objects from other OS-Applications may be granted during configuration. An event is accessible if the task for which the event can be set is accessible. Access means that these Operating System objects are allowed as

(1) Trusted OS-Applications are allowed to run with monitoring or protection features disabled at runtime. They may have unrestricted access to memory, the Operating System module's API, and need not have their timing behaviour enforced at runtime. They are allowed to run in privileged mode when supported by the processor. The Operating System module assumes that trusted OS-Applications (and trusted functions) do not cause a memory related protection fault. If such a fault happens the system stability is likely

(2) Non-Trusted OS-Applications are not allowed to run with monitoring or protection features disabled at runtime. They have restricted access to memory, restricted access to the Operating System module's API and have their timing behaviour enforced at runtime. They are not allowed to run in

There are services offered by the AUTOSAR OS which give the caller information about the access rights and the membership of objects. These services are intended to be used in case of an inter-OS-Application call for checking access rights and

Note that Resource objects do not belong to any OS-Application, but access to them must be explicitly granted. (The same principle applies to spinlocks in Multi-Core

The running OS-Application is defined as the OS-Application to which the currently running Task or ISR belongs. In case of a hook routine the Task or ISR which caused

functional unit. This collection of objects is termed an *OS-Application*.

<span id="page-57-0"></span>**7.6.1 Background & Rationale**

parameters to API services.

arguments.

systems)

There are two classes of OS-Application:

gone and a shutdown may be the only option.

privileged mode when supported by the processor.

It is assumed that the Operating System module itself is trusted.

the call of the hook routine defines the running OS-Application.

**ShutdownHook\_<Appl>**

**StartupHook\_<Appl>**

**TASK** - EVENTs (of the TASK) - One optional restart TASK

**ErrorHook\_<Appl>**

**ISR**

An OS-Application may acces OS objects of other OS-Application (e.g. starting an Alarm or setting an Event to anothers OS-Application Task) if their configuration allows this.

#itsISR 1 \*

#itsTask \*

#itsErrorHook 1 0..1

#itsStartupHook 1 0..1

#itsShutdownHook 1 0..1

1

59 of 342 Document ID 34: AUTOSAR\_SWS\_OS

{XOR}

«realize» «realize»

**non-trusted OS-Application constraints** {non-privileged mode}

**Figure 7.9: UML-model of OS-Application**

OS-Applications have a state which defines the scope of accessibility of its Operating System objects from other OS-Applications. Each OS-Application is always in one of

 Active and accessible (APPLICATION\_ACCESSIBLE): Operating System objects may be accessed from other OS-Applications. This is the default state at startup. Currently in restart phase (APPLICATION\_RESTART). Operating System objects cannot be accessed from other OS-Applications. State is valid until the OS-

System objects cannot be accessed from other OS-Applications. State will not

Terminated and not accessible (APPLICATION\_TERMINATED): Operating

The following figure shows the states and the possible transitions:

**trusted OS-Application constraints** {privileged mode}

1

**OS-Application**

**class OS-Application Model**

**SCHEDULETABLE**

**ALARM**

**COUNTER**

#itsCounter \*1

#itsAlarm \*1

#itsSchedule

1

\*

**TRUSTED\_FUNCTION**

Application calls AllowAccess().

the following states:

change.

+itsProvidedServices

0..\*

AUTOSAR CP R20-11

*Hook*

*Hook*

*Hook*

60 of 342 Document ID 34: AUTOSAR\_SWS\_OS

The Operating System module provides the service CheckObjectOwnership() (see SWS\_Os\_00017) to determine to which OS-Application a given Task, ISR, Counter,

APPLICATION\_RESTARTING

**Figure 7.13: States of OS-Applications**

**[SWS\_Os\_00445]** ⌈The Operating System module shall support OS-Applications which are a configurable selection of Trusted Functions, Tasks, ISRs, Alarms,

**[SWS\_Os\_00446]** ⌈The Operating System module shall support the notion of trusted

**[SWS\_Os\_00464]** ⌈Trusted OS-Applications may offer services ("trusted services")

The Operating System module provides the services GetApplicationID() and GetCurrentApplicationID() (see SWS\_Os\_00016) to determine the configured resp. currently executing OS-Application (a unique identifier shall be allocated to

Schedule tables, Counters, hooks (for startup, error and shutdown). ⌋ ( )

*AllowAccess()*

APPLICATION\_ACCESSIBLE APPLICATION\_TERMINATED

*ProtectionHook without RESTART OR TerminateApplication without RESTART*

*ProtectionHook with RESTART OR TerminateApplication with RESTART*

<span id="page-59-0"></span>**7.6.2 Requirements**

each application).

and non-trusted OS-Applications. ⌋ ( )

Alarm or Schedule Table belongs.

to other (even non-trusted) OS-Applications. ⌋ ( )

*After StartOS and before StartupHooks()*

61 of 342 Document ID 34: AUTOSAR\_SWS\_OS

The Operating System module provides the service CheckObjectAccess() (see SWS\_Os\_00256) to determine which OS-Applications are allowed to use the IDs of a

The Operating System module provides the service TerminateApplication() (see SWS\_Os\_00258) to terminate the OS-Application to which the calling Task/Category 2 ISR/application specific error hook belongs. (This is an OS-Application level variant

The Operating System provides the service TerminateApplication() (see SWS\_Os\_00258) to terminate another OS-Application AND calls to this service shall

**[SWS\_Os\_00447]** ⌈If the Operating System module terminates an OS-Application,

terminate all running, ready and waiting Tasks/ISRs of the OS-Application

**[SWS\_Os\_00448]** ⌈The Operating System module shall prevent access of OS-Applications, trusted or non-trusted, to objects not belonging to this OS-Application,

The Operating System provides the service GetApplicationState() (see

**[SWS\_Os\_00500]** ⌈The Operating System module shall set the state of all OS-Applications after the call of StartOS() and before any StartupHook is called to

The Operating System module provides the service AllowAccess() (see SWS\_Os\_00501) to set the own state of an OS-Application from

**[SWS\_Os\_00502]** ⌈If an OS-Application is terminated (e.g. through a service call or via protection hook) and no restart is requested, then the Operating System module

**[SWS\_Os\_00503]** ⌈If an OS-Application is terminated (e.g. through a service call or via protection hook) and a restart is requested, then the Operating System module

shall set the state of this OS-Application to APPLICATION\_TERMINATED. ⌋ ( )

shall set the state of this OS-Application to APPLICATION\_RESTARTING. ⌋ ( )

except access rights for such objects are explicitly granted by configuration. ⌋ ( )

SWS\_Os\_00499) to request the current state of an OS-Application.

APPLICATION\_RESTARTING to APPLICATION\_ACCESSIBLE.

Task, Resource, Counter, Alarm or Schedule Table in API calls.

be ignored if the caller does not belong to a trusted OS-Application.

disable all interrupts of the OS-Application AND stop all active alarms of the OS-Applications AND stop all schedule tables of the OS-Application. ⌋ ( )

of the TerminateTask() service)

APPLICATION\_ACCESSIBE. ⌋ ( )

then it shall:

AND

62 of 342 Document ID 34: AUTOSAR\_SWS\_OS

for example to satisfy some safety constraints.

**[SWS\_Os\_00504]** ⌈The Operating System module shall deny access to Operating System objects from other OS-Applications to an OS-Application which is not in state

<span id="page-61-2"></span>**[SWS\_Os\_00509]** ⌈If a service call is made on an Operating System object that is owned by another OS-Application without state APPLICATION\_ACCESSIBLE, then the

An example for [SWS\\_Os\\_00509](#page-61-2) is a call to ActivateTask() for a task in an OS-

Protection is only possible for Operating System managed objects. This means that:

all Category 1 ISR must belong to a trusted OS-Application.

 It is not possible to provide protection during runtime of Category 1 ISRs, because the operating system is not aware of any Category 1 ISRs being invoked. Therefore, if any protection is required, Category 1 ISRs have to be avoided. If Category 1 interrupts AND OS-Applications are used together then

It is not possible to provide protection between functions called from the body

Memory protection will only be possible on processors that provide hardware support

The memory protection scheme is based on the (data, code and stack) sections of

**Stack:** An OS-Application comprises a number of Tasks and ISRs. The stack for these objects, by definition, belongs only to the owner object and there is therefore no need to share stack data between objects, even if those objects belong to the

Memory protection for the stacks of Tasks and ISRs is useful mainly for two reasons:

(1) Provide a more immediate detection of stack overflow and underflow for the Task or ISR than can be achieved with stack

(2) Provide protection between constituent parts of and OS-Application,

APPLICATION\_ACCESSIBLE. ⌋ ( )

Application that is restarting.

<span id="page-61-0"></span>**7.7 Protection Facilities**

<span id="page-61-1"></span>**7.7.1 Memory Protection**

for memory protection.

the executable program.

same OS-Application.

**7.7.1.1 Background & Rationale**

Operating System module shall return E\_OS\_ACCESS. ⌋ ( )

of the same Task/Category 2 ISR.

monitoring

63 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00196]** ⌈The Operating System module shall permit a Task/Category 2 ISR read and write access to that Task's/Category 2 ISR's own private stack. ⌋

**Data:** OS-Applications can have private data sections and Tasks/ISRs can have private data sections. OS-Application's private data sections are shared by all

**Code:** Code sections are either private to an OS-Application or can be shared between all OS-Applications (to use shared libraries). In the case where code protection is not used, executing incorrect code will eventually result in a memory,

**[SWS\_Os\_00198]** ⌈The Operating System module shall prevent write access to its

**[SWS\_Os\_00795]** ⌈The OS shall offer the possibility to restrict write access of trusted OS-Applications in the same way as it is done for non-trusted OS-

**[SWS\_Os\_00026]** ⌈The Operating System module may prevent read access to an OS-Application's data section attempted by other non-trusted OS-Applications. ⌋

**[SWS\_Os\_00086]** ⌈The Operating System module shall permit an OS-Application read and write access to that OS-Application's own private data sections. ⌋

**[SWS\_Os\_00207]** ⌈The Operating System module shall prevent write access to the OS-Application's private data sections from other non-trusted OS-Applications. ⌋

own data sections and its own stack from non-trusted OS-Applications. ⌋ ( )

This can be configured with the OsTrustedApplicationWithProtection.

Tasks/ISRs belonging to that OS-Application.

timing or service violation.

**7.7.1.2 Requirements**

**Data Sections and Stack**

Applications." ⌋(SRS\_Os\_11005**)**

**Private data of an OS-Application**

(SRS\_Os\_11000)

(SRS\_Os\_11006)

(SRS\_Os\_11005)

(SRS\_Os\_11006)

**Private Stack of Task/ISR**

64 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00208]** ⌈The Operating System module may prevent write access to the private stack of Tasks/Category 2 ISRs of a non-trusted application from all other

**[SWS\_Os\_00355]** ⌈The Operating System module shall prevent write access to all private stacks of Tasks/Category 2 ISRs of an OS-Application from other non-trusted

**[SWS\_Os\_00087]** ⌈The Operating System module shall permit a Task/Category 2 ISR read and write access to that Task's/Category 2 ISR's own private data sections.

**[SWS\_Os\_00195]** ⌈The Operating System module may prevent write access to the private data sections of a Task/Category 2 ISR of a non-trusted application from all

**[SWS\_Os\_00356]** ⌈The Operating System module shall prevent write access to all private data sections of a Task/Category 2 ISR of an OS-Application from other non-

**[SWS\_Os\_00027]** ⌈The Operating System module may provide an OS-Application the ability to protect its code sections against executing by non-trusted OS-

**[SWS\_Os\_00081]** ⌈The Operating System module shall provide the ability to provide shared library code in sections that are executable by all OS-Applications. ⌋

**[SWS\_Os\_00209]** ⌈If OsTrustedApplicationWithProtection == FALSE then the Operating System module shall permit trusted OS-Applications read and write

**[SWS\_Os\_00083]** ⌈The Operating System module shall allow non-trusted OS-Applications to write to their assigned peripherals only (incl. reads that have the side

Tasks/ISRs in the same OS-Application. ⌋ (SRS\_Os\_11005)

other Tasks/ISRs in the same OS-Application. ⌋ (SRS\_Os\_11005)

OS-Applications. ⌋ ( )

⌋ (SRS\_Os\_11006)

**Code Sections**

Applications. ⌋ ( )

(SRS\_Os\_11007)

access to peripherals. ⌋ ( )

**Memory Access Violation**

effect of writing to a memory location). ⌋ ( )

**Peripherals**

**Private data of a Task/ISR**

trusted OS-Applications. ⌋ ( )

65 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00044]** ⌈If a memory access violation is detected, the Operating System module shall call the Protection Hook with status code E\_OS\_PROTECTION\_MEMORY. ⌋

A timing fault in a real-time system occurs when a task or interrupt misses its

AUTOSAR OS does not offer deadline monitoring for timing protection. Deadline monitoring is insufficient to correctly identify the Task/ISR causing a timing fault in an AUTOSAR system. When a deadline is violated this may be due to a timing fault introduced by an unrelated Task/ISR that interferes/blocks for too long. The fault in this case lies with the unrelated Task/ISR and this will propagate through the system until a Task/ISR misses its deadline. The Task/ISR that misses a deadline is therefore not necessarily the Task/ISR that has failed at runtime, it is simply the

If action is taken based on a missed deadline identified with deadline monitoring this would potentially use false evidence of error to terminate a correct OS-Application in favor of allowing an incorrect OS-Application to continue running. The problem is

TaskID Priority Execution Time Deadline (=Period)

Assuming that all tasks are ready to run at time zero, the following execution trace

best illustrated by example. Consider a system with the following configuration:

A High 1 5 B Medium 3 10 C Low 5 15

would be expected and all tasks would meet their respective deadlines.

(SRS\_Os\_11013)

<span id="page-64-0"></span>**7.7.2 Timing Protection**

deadline at runtime.

**7.7.2.1 Background & Rationale**

earliest point that a timing fault is detected.

AUTOSAR CP R20-11

.

66 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**Figure 7.10: Example execution trace**

Now consider the case when tasks A and B behave incorrectly. The figure below shows both task A and task B executing for longer than specified and task B arriving 2 ticks earlier than specified. Both tasks A and B meet their deadlines. Task C however, behaves correctly but it fails to meet its deadline because of the incorrect execution of Tasks A and B. This is fault propagation – a fault in an unrelated part of

the system is causing a correctly functioning part of the system to fail.

A

Task B executes for too long Task B meets its deadline

Task B arrives too early (at 8 rather than at 10) Task B executes as expected otherwise

deadlines.

execution time of: Tasks

Category 2 ISRs

B

Task B meets its deadline

Task A executes for too long Task A meets its deadline

**0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15**

system like AUTOSAR OS is determined by the following factors:

the execution time of Task/ISRs in the system

the interarrival rate of Task/ISRs in the system

shared resources or disabling interrupts

C

A A

B

**Figure 7.11: Insufficiency of Deadline Monitoring**

Whether a task or ISR meets its deadline in a fixed priority preemptive operating

For safe and accurate timing protection it is necessary for the operating system to control these factors at runtime to ensure that Tasks/ISRs can meet their respective

AUTOSAR OS prevents timing errors from (1) by using *execution time protection* to guarantee a statically configured upper bound, called the Execution Budget, on the

the blocking time that Task/ISRs suffers from lower priority Tasks/ISRs locking

C

B

!

C

**16 17**

remaining

AUTOSAR CP R20-11

Task C has executed within specification. Task C misses its deadline 4 ticks into its execution with 1 tick of execution

67 of 342 Document ID 34: AUTOSAR\_SWS\_OS

AUTOSAR OS prevents timing errors from (2) by using *locking time protection* to guarantee a statically configured upper bound, called the Lock Budget, on the time

AUTOSAR OS prevents timing errors from (3) by using *inter-arrival time protection* to guarantee a statically configured lower bound, called the Time Frame, on the time

An arrival occurs when the Category 2 ISR is recognized by the OS

Inter-arrival time protection for basic tasks controls the time between successive activations, irrespective of whether activations are queued or not. In the case of queued activations, activating a basic task which is in the READY or RUNNING state is a new activation because it represents the activation of a new instance of the task. Inter-arrival time protection therefore interacts with queued activation to control the

Inter-arrival time protection for extended tasks controls the time between successive activations *and* releases. When a task is in the WAITING state and multiple events are set with a single call to SetEvent() this represents a single release. When a task

The following figure shows how execution time protection and inter-arrival time

waits for one or more events which are already set this represents a notional Wait/Release/Start transition and therefore is considered as a new release.

protection interact with the task state transition model for AUTOSAR OS.

o Activation (the transition from the SUSPENDED to the READY state) o Release (the transition from the WAITING to the READY state)

Resources are held by Tasks/Category 2 ISRs

OS interrupts are suspended by Tasks/Category 2 ISRs

ALL interrupts are suspended/disabled by Tasks/Category 2 ISRs

A task being permitted to transition into the READY state due to:

that:

between:

A Category 2 ISR arriving

rate at which the queue is filled.

68 of 342 Document ID 34: AUTOSAR\_SWS\_OS **Wait**

1. Inter-arrival time enforcement on Category 2 ISRs can be used to protect an ECU from a "babbling idiot" source of interrupts (e.g. a CAN controller taking an interrupt each time a frame is received from another ECU on the network). 2. Timing protection only applies to Tasks or Category 2 ISRs. There is no protection for Category 1 ISRs. If timing protection error occurs during a category 1 ISR, consistency of the Operating System module cannot be guaranteed. Therefore we discourage timing protection in systems with

3. Timing protection does not apply before the Operating System module is

4. In the case of trusted OS-Applications it is essential that all timing information is correct, otherwise the system may fail at run-time. For a non-trusted OS-Application, timing protection can be used to enforce timing boundaries

**[SWS\_Os\_00028]** ⌈In a non-trusted OS-Application, the Operating System module shall apply timing protection to every Task/Category 2 ISR of this non-trusted OS-

**Figure 7.12: Time protection interaction with the task state transition model**

**Preempt** OsTaskExecutionBudget stopped

RUNNING

READY

**Terminate** OsTaskExecutionBudget reset

> **Start** OsTaskExecutionBudget started

Successful activation of a task already in the RUNNING state marks the start of a new OsTaskTimeFrame

**Activate** OsTaskTimeFrame started

category 1 interrupts.

between executable objects.

started.

**7.7.2.2 Requirements**

Application. ⌋ (SRS\_Os\_11008)

SUSPENDED

**Notes:**

AUTOSAR CP R20-11

OsTaskExecutionBudget reset

A task that waits on an event which is already set notionally transitions into the WAITING state

**Release** OsTaskTimeFrame started

WAITING

Successful activation of a task already in the READY state marks the start of a new OsTaskTimeFrame

69 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00210]** ⌈If a Category 2 ISR's OsIsrExecutionBudget is reached then the Operating System module shall call the ProtectionHook() with

**[SWS\_Os\_00089]** ⌈In a trusted OS-Application, the Operating System module shall provide the ability to apply timing protection to Tasks/Category 2 ISRs of this OS-

**[SWS\_Os\_00397]** ⌈If no OS-Application is configured, the Operating System module

**[SWS\_Os\_00064]** ⌈If a task's OsTaskExecutionBudget is reached then the Operating System module shall call the ProtectionHook() with

**[SWS\_Os\_00473]** ⌈The Operating System module shall reset a task's OsTaskExecutionBudget on a transition to the SUSPENDED or WAITING states. ⌋

**[SWS\_Os\_00465]** ⌈The Operating System module shall limit the inter-arrival time of

**[SWS\_Os\_00469]** ⌈The Operating System module shall start an OsTaskTimeFrame

**[SWS\_Os\_00472]** ⌈The Operating System module shall start an OsTaskTimeFrame

**[SWS\_Os\_00466]** ⌈If an attempt is made to activate a task before the end of an OsTaskTimeFrame then the Operating System module shall not perform the activation AND shall call the ProtectionHook() with E\_OS\_PROTECTION\_ARRIVAL. ⌋

**[SWS\_Os\_00467]** ⌈If an attempt is made to release a task before the end of an OsTaskTimeFrame then the Operating System module shall not perform the release AND shall call the ProtectionHook() with E\_OS\_PROTECTION\_ARRIVAL AND the

shall be able to apply timing protection to Tasks/Category 2 ISRs. ⌋ ( )

E\_OS\_PROTECTION\_TIME. ⌋ (SRS\_Os\_11008, SRS\_Os\_11013)

tasks to one per OsTaskTimeFrame. ⌋ (SRS\_Os\_11008)

when a task is activated successfully. ⌋ (SRS\_Os\_11008)

when a task is released successfully. ⌋ (SRS\_Os\_11008)

Application. ⌋ (SRS\_Os\_11008)

**Timing Protection: Tasks**

(SRS\_Os\_11008)

( )

event shall be set. ⌋ ( )

**Timing Protection: ISRs**

E\_OS\_PROTECTION\_TIME. ⌋ (SRS\_Os\_11013)

70 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00474]** ⌈The Operating System module shall reset an ISR's OsIsrExecutionBudget when the ISR returns control to the OS or terminates. ⌋

**[SWS\_Os\_00470]** ⌈The Operating System module shall limit the inter-arrival time of

**[SWS\_Os\_00471]** ⌈The Operating System module shall measure the start of an OsIsrTimeFrame from the point at which it recognizes the interrupt (i.e. in the

**[SWS\_Os\_00048]** ⌈If Category 2 interrupt occurs before the end of the OsIsrTimeFrame then the Operating System module shall not execute the user provided ISR AND shall call the ProtectionHook() with

**[SWS\_Os\_00033]** ⌈If a Task/Category 2 ISR holds an OSEK Resource and exceeds the Os[Task|Isr]ResourceLockBudget, the Operating System module shall call the ProtectionHook() with E\_OS\_PROTECTION\_LOCKED. ⌋ (SRS\_Os\_11008, SRS\_Os\_11013,

**[SWS\_Os\_00037]** ⌈If a Task/Category 2 ISR disables interrupts (via Suspend/Disable|All/OS|Interrupts()) and exceeds the configured Os[Task|Isr][All|OS]InterruptLockBudget, the Operating System module shall call the ProtectionHook() with E\_OS\_PROTECTION\_LOCKED. ⌋ (SRS\_Os\_11008,

Execution time enforcement requires hardware support, e.g. a timing enforcement interrupt. If an interrupt is used to implement the time enforcement, the priority of this

Depending on the real hardware support this could mean that DisableAllInterrupts and SuspendAllInterrupts disable not all interrupts (e.g. all interrupts except of the interrupt used for timing protection) or that the usage of Category 1 ISRs – which bypass the Operating System (and also the timing protection) – is limited somehow.

The implementation has to document such implementation specific behaviour (e.g.

interrupt has to be high enough to "interrupt" the supervised tasks or ISRs.

Category 2 ISRs to one per OsIsrTimeFrame. ⌋ (SRS\_Os\_11008)

**Timing Protection: Resource Locking and Interrupt Disabling**

Operating System interrupt wrapper). ⌋ (SRS\_Os\_11008)

E\_OS\_PROTECTION\_ARRIVAL. ⌋ (SRS\_Os\_11008)

(SRS\_Os\_11008)

SRS\_Os\_11014)

SRS\_Os\_11013, SRS\_Os\_11014)

**7.7.2.3 Implementation Notes**

the limitations when timing protection is used).

71 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00051]** ⌈If an invalid address (address is not writable by this OS-Application) is passed as an out-parameter to an Operating System service, the Operating System module shall return the status code E\_OS\_ILLEGAL\_ADDRESS. ⌋

As OS-Applications can interact with the Operating System module through services, it is essential that the service calls will not corrupt the Operating System module

There are a number of cases to consider with Service Protection: An OS-Application

(2) in the wrong context, e.g. calling ActivateTask() in the StartupHook().

undefined state, e.g. it terminates without a ReleaseResource() call

tries to execute ActivateTask() on a task it does not own.

protection requirements to be applied in each of these cases.

<span id="page-70-1"></span>**7.7.3.1 Invalid Object Parameter or Out of Range Value**

setting an alarm cycle time less than OsCounterMinCycle).

(3) or fails to make an API call that results in the OSEK OS being left in an

(4) that impacts on the behaviour of every other OS-Application in the system,

(5) to manipulate Operating System objects that belong to another OS-Application (to which it does not have the necessary permissions), e.g. an OS-Application

The OSEK OS already provides some service protection through the status codes returned from service calls and this will provide the basis for service protection. This means that service protection will only apply for the extended status of OSEK OS.

However, OSEK OS does not cover all the cases outlined above. The following sections describe – besides the mandatory extended status – the additional

The current OSEK OS' service calls already return E\_OS\_ID on invalid objects (i.e. objects not defined in the OIL file) and E\_OS\_VALUE for out of range values (e.g.

itself. Service Protection guards against such corruption at runtime.

(1) with an invalid handle or out of range value.

<span id="page-70-0"></span>**7.7.3 Service Protection**

**Background & Rationale**

e.g. ShutdownOS()

**7.7.3.1.1 Background & Rationale**

**7.7.3.1.2 Requirements**

(SRS\_Os\_11009, SRS\_Os\_11013)

makes an API call

72 of 342 Document ID 34: AUTOSAR\_SWS\_OS

GetApplicationID GetISRID

CheckISRMemoryAccess CheckTaskMemoryAccess CheckObjectAccess CheckObjectOwnership

<span id="page-71-0"></span>**7.7.3.2 Service Calls Made from Wrong Context**

ActivateTask ActivateTaskAsyn TerminateTask C ChainTask C Schedule C

GetResource ReleaseResource SetEvent SetEventAsyn ClearEvent C

WaitEvent C

SetRelAlarm SetAbsAlarm CancelAlarm

CallTrustedFunction

StartScheduleTableRel StartScheduleTableAbs

The current OSEK OS defines the valid calling context for service calls (see [\[16\]\)](#page-19-4), however protects against only a small set of these invalid calls, e.g. calling

**Task** 

GetTaskState

GetEvent

GetAlarmBase GetAlarm

GetActiveApplicationMode

ShutdownOS

**Cat1 ISR**

GetTaskID

DisableAllInterrupts EnableAllInterrupts SuspendAllInterrupts ResumeAllInterrupts SuspendOSInterrupts ResumeOSInterrupts

**Cat2 ISR**

**Error Hook**

**PreTask Hook**

**PostTask Hook**

**Startup Hook**

**Shutdown Hook**

**Alarm Callback**

**Protection Hook**

**7.7.3.2.1 Background & Rationale**

**Service**

StartOS

TerminateTask() from a Category 2 ISR.

73 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00088]** ⌈If an OS-Application makes a service call from the wrong context AND is currently not inside a Category 1 ISR the Operating System module shall not perform the requested action (the service call shall have no effect) and return E\_OS\_CALLEVEL or the "invalid value" of the service. ⌋ (SRS\_Os\_11009, SRS\_Os\_11013)

**Service**

E\_OS\_CALLEVEL" .

**7.7.3.2.2 Requirements**

<sup>2</sup> Only in case of self termination.

**Task** 

StopScheduleTable NextScheduleTable StartScheduleTableSynchron SyncScheduleTable GetScheduleTableStatus SetScheduleTableAsync IncrementCounter GetCounterValue GetElapsedValue TerminateApplication <sup>2</sup> AllowAccess

ControlIdle

ReadPeripheral8 ReadPeripheral16 ReadPeripheral32 WritePeripheral8 WritePeripheral16 WritePeripheral32 ModifyPeripheral8 ModifyPeripheral16 ModifyPeripheral32 DisableInterruptSource EnableInterruptSource ClearPendingInterrupt

**Cat1 ISR**

GetApplicationState

GetCurrentApplicationID

**Tab. 1: Allowed Calling Context for OS Service Calls**

<span id="page-72-0"></span>In the table above "C" indicates that validity is only "Checked in Extended status by

**Cat2 ISR**

**Error Hook**

**PreTask Hook**

**PostTask Hook**

**Startup Hook**

**Shutdown Hook**

AUTOSAR CP R20-11

**Alarm Callback**

**Protection Hook**

74 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00368]** ⌈If a Category 2 ISR calls DisableAllInterupts() / SuspendAllInterrupts() / SuspendOSInterrupts() and ends (returns) without calling the corresponding EnableAllInterrupts() / ResumeAllInterrupts() / ResumeOSInterrupts(), the Operating System module shall perform the missing

There are a number of situations where the behaviour of OSEK OS is undefined in extended status. This is unacceptable when protection is required as it would allow the Operating System module to be corrupted through its own service calls. The implementation of service protection for the Operating System module must therefore describe and implement a behaviour that does not jeopardize the integrity of the

**[SWS\_Os\_00052]** ⌈If a task returns from its entry function without making a TerminateTask() or ChainTask() call, the Operating System module shall

**[SWS\_Os\_00069]** ⌈If a task returns from its entry function without making a TerminateTask() or ChainTask() call AND the error hook is configured, the Operating System module shall call the ErrorHook() (this is done regardless of whether the task causes other errors, e.g. E\_OS\_RESOURCE) with status

**[SWS\_Os\_00070]** ⌈If a task returns from the entry function without making a TerminateTask() or ChainTask() call and still holds OSEK Resources, the

**[SWS\_Os\_00239]** ⌈If a task returns from the entry function without making a TerminateTask() or ChainTask() call and interrupts are still disabled, the

terminate the task (and call the PostTaskHook() if configured). ⌋ (SRS\_Os\_11009)

E\_OS\_MISSINGEND before the task leaves the RUNNING state. ⌋ (SRS\_Os\_11009)

Operating System module shall release them. ⌋ (SRS\_Os\_11009, SRS\_Os\_11013)

**Category 2 ISR ends with locked interrupts or allocated resources**

Operating System module shall enable them. ⌋ ( )

system or of any OS-Application which did not cause the specific error.

**Tasks ends without calling a TerminateTask() or ChainTask()**

**7.7.3.3 Services with Undefined Behaviour**

**7.7.3.3.1 Background & Rationale**

**7.7.3.3.2 Requirements**

75 of 342 Document ID 34: AUTOSAR\_SWS\_OS

service and shall call the ErrorHook() (if configured) with the status

**[SWS\_Os\_00369]** ⌈If a Category 2 ISR calls GetResource() and ends (returns) without calling the corresponding ReleaseResource(), the Operating System module shall perform the ReleaseResource() call and shall call the ErrorHook() (if

**[SWS\_Os\_00071]** ⌈If the PostTaskHook() is configured, the Operating System

**Tasks/ISRs calls EnableAllInterrupts/ResumeAllInterrupts/ResumeOSInterrupts** 

**[SWS\_Os\_00092]** ⌈If EnableAllInterrupts() / ResumeAllInterrupts() / ResumeOSInterrupts() are called and no corresponding DisableAllInterupts() / SuspendAllInterrupts() / SuspendOSInterrupts() was done before, the Operating System module shall not perform this Operating System service. ⌋

**[SWS\_Os\_00093]** ⌈If interrupts are disabled/suspended by a Task/ISR/Hook and the Task/ISR/Hook calls any Operating System service (excluding the interrupt services) then the Operating System module shall ignore the service AND shall return E\_OS\_DISABLEDINT if the service returns a StatusType value. ⌋ (SRS\_Os\_11009,

The Operating System service calls available are restricted according to the calling context (see Section [7.7.3.2\)](#page-71-0). In a protected system, additional constraints need to be placed to prevent non-trusted OS-Applications executing API calls that can have a global effect on the system. Each level of restriction is a proper subset of the

**DisableAllInterupts/SuspendAllInterrupts/SuspendOSInterrupts called** 

**7.7.3.4 Service Restrictions for Non-Trusted OS-Applications**

configured) with the status E\_OS\_RESOURCE (see [12], section 13.1). ⌋ ( )

module shall not call the hook if ShutdownOS() is called. ⌋ ( )

**PostTaskHook called during ShutdownOS()**

**without a corresponding disable**

**Tasks/ISRs calling OS services when** 

**7.7.3.4.1 Background & Rationale**

previous level as shown in the figure below.

(SRS\_Os\_11009)

SRS\_Os\_11013)

E\_OS\_DISABLEDINT. ⌋ ( )

76 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**Figure 7.13: API Restrictions**

**[SWS\_Os\_00054]** ⌈The Operating System module shall ignore calls to

Section [7.7.3.1](#page-70-1) stated that E\_OS\_ID is returned by OSEK OS service calls when the object is invalid. Under the protection scheme a service call can be invalid because the caller does not have valid permissions for the object (a new meaning for multi-

This is a similar case to an object not being accessible in OSEK OS (for example, when a task tries to get a resource which exists in the system but has not been

that correspond exactly with trusted and non-trusted OS-Applications.

ShutdownOS() from non-trusted OS-Applications. ⌋ ( )

**7.7.3.5 Service Calls on Objects in Different OS-Applications**

There are two defined integrity levels:

1. Trusted 2. Non-Trusted

**7.7.3.4.2 Requirements**

**7.7.3.5.1 Background**

OS-Application systems).

configured as used by the task).

77 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00058]** ⌈If supported by hardware, the Operating System module shall

execute non-trusted OS-Applications in non-privileged mode. ⌋ ( )

<span id="page-76-2"></span>**[SWS\_Os\_00056]** ⌈If an OS-object identifier is the parameter of an Operating System module's system service, and no sufficient access rights have been assigned to this OS-object at configuration time (Parameter Os[...]AccessingApplication) to the calling Task/Category 2 ISR, the Operating System module's system service

<span id="page-76-1"></span>**[SWS\_Os\_00449]** ⌈CheckTaskMemoryAccess and CheckIsrMemoryAccess check the memory access. Memory access checking is possible for all OS-Applications and

<span id="page-76-3"></span>**[SWS\_Os\_00450]** ⌈CheckObjectAccess checks the access rights for Operating System objects. Checking object access is possible for all OS-Applications and from

Where a processor supports privileged and non-privileged mode it is usually the case that certain registers, and the instructions to modify those registers, are inaccessible

On such hardware, executing the Operating System module in privileged mode and Tasks/ISRs in non-privileged mode protects the registers fundamental to Operating System module operation from inadvertent corruption by the objects executing in non-privileged mode. The Operating System module's services will need to execute in privileged mode as they will need to modify the registers that are protected outside

The Operating System module can use the control registers of the MPU, timer unit(s), interrupt controller, etc. and therefore it is necessary to protect those registers

shall return E\_OS\_ACCESS. ⌋ (SRS\_Os\_11001, SRS\_Os\_11010, SRS\_Os\_11013)

from all OS-Applications and does not need granted rights. ⌋ ( )

[SWS\\_Os\\_00449](#page-76-1) is an exception to [SWS\\_Os\\_00056.](#page-76-2)

[SWS\\_Os\\_00450](#page-76-3) is an exception to [SWS\\_Os\\_00056.](#page-76-2)

<span id="page-76-0"></span>**7.7.4 Protecting the Hardware used by the OS**

**7.7.4.1 Background & Rationale**

against non-trusted OS-Applications.

**7.7.4.2 Requirements**

outside the privileged mode.

this mode.

all OS-Applications and does not need granted rights. ⌋ ( )

**7.7.3.5.2 Requirements**

78 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00096]** ⌈As far as supported by hardware, the Operating System module shall not allow non-trusted OS-Applications to access control registers managed by

**[SWS\_Os\_00245]** ⌈If an instruction exception occurs (e.g. division by zero) the Operating System module shall call the protection hook with

When the Operating System module is running non-trusted OS-Applications, the Operating System module's treatment of interrupt entry and hook routines must be

**Interrupt handling:** Where the MCU supports different modes (as discussed in this section) ISRs will require the Operating System module to do extra work in the ISR() wrapper. ISRs will typically be entered in privileged mode. If the handler is part of a non-trusted OS-Application then the ISR() wrapper must make sure that a switch to

An OS-Application can invoke a Trusted Function provided by (another) trusted OS-Application. That can require a switch from non-privileged to privileged mode. This is

Each trusted OS-Application may export services which are callable from other

During configuration these trusted services must be configured to be called

The call from the non-trusted OS-Application to the trusted service is using a

The Operating System offers services to check if a memory region is

mechanism (e.g. trap/software interrupt) provided by the Operating System. The service is passed as an identifier that is used to determine, in the trusted

write/read/execute accessible from an OS-Application. It also returns information if

The Operating System software specification does not provide support for »non-

the Operating System module. ⌋ (SRS\_Os\_11011)

E\_OS\_PROTECTION\_EXCEPTION. ⌋ (SRS\_Os\_11011)

non-privileged mode occurs before the handler executes.

<span id="page-77-0"></span>**7.7.5 Providing »Trusted Functions«**

typically achieved by these operations:

from a non-trusted OS-Application.

environment, if the service can be called.

the memory region is part of the stack space.

**7.7.5.1 Background & Rationale**

**7.7.4.3 Implementation Notes**

carefully managed.

OS-Applications.

trusted services«.

79 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00451]** ⌈The Operating System module shall allow exporting services

The Operating System module provides the service CallTrustedFunction() (see SWS\_Os\_00097) to call a trusted function from a (trusted or non-trusted) OS-

**[SWS\_Os\_00100]** ⌈If CallTrustedFunction() is called and the called trusted function is not configured the Operating System module shall call the ErrorHook with

The Operating System module provides the services CheckISRMemoryAccess() and CheckTaskMemoryAccess() (see SWS\_Os\_00512 and SWS\_Os\_00513) for OS-Applications to check if a memory region is write/read/execute accessible from a Task/Category 2 ISR and also return information if the memory region is part of the

The Operating System can detect protection errors based on statically configured information on what the constituent parts of an OS-Application can do at runtime.

Unlike monitoring, protection facilities will trap the erroneous state at the point the error occurs, resulting in the shortest possible time between transition into an erroneous state and detection of the fault. The different kinds of protection errors are described in the glossary. If a protection error occurs before the Operating System module is started the behaviour is not defined. If a protection error happens during shutdown, e.g. in the application-specific shutdown hook, an endless loop between

In the case of a protection error, the Operating System module calls a user provided Protection Hook for the notification of protection errors at runtime. The Protection Hook runs in the context of the Operating System module and must therefore be

The Operating System module itself needs only to detect an error and provide the ability to act. The Protection Hook can select one out of four options the Operating System module provides, which will be performed after returning from the Protection

Hook, depending on the return value of the Protection Hook. The options are:

the shutdown service and the protection hook may occur.

**7.7.5.2 Requirements**

Application.

stack space.

See Section [7.7.](#page-61-0)

trusted code.

E\_OS\_SERVICEID. ⌋ ( )

from trusted OS-Applications. ⌋ ( )

<span id="page-78-0"></span>**7.8 Protection Error Handling**

<span id="page-78-1"></span>**7.8.1 Background & Rationale**

1. do nothing

80 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00211]** ⌈The Operating System module shall execute the ProtectionHook() with the same permissions as the Operating System module. ⌋ (

2. forcibly terminate the faulty Task/Category 2 ISR

a. without restart of the OS-Application b. with restart of the OS-Application

4. shutdown the Operating System module.

also disabled, preventing subsequent interrupts.

Notes regarding the return value PRO\_IGNORE

successful and possible).

activates B and returns E\_OK.

<span id="page-79-0"></span>**7.8.2 Requirements**

)

defined.

3. forcibly terminate all tasks and ISRs in the faulty OS-Application

Requirements [SWS\\_Os\\_00243](#page-80-0) and [SWS\\_Os\\_00244](#page-80-1) define the order of the default reaction if no faulty Task/Category 2 ISR or OS-Application can be found, e.g. in the system specific hook routines. Also OS-Applications are only mandatory in Scalability Classes 3 and 4, therefore in other Scalability Classes OS-Applications need not be

Note that forcibly terminating interrupts is handled differently in "forcibly terminate the faulty ISR" and "forcibly terminate the OS-Application". If a faulty ISR is forcibly terminated, the current invocation of the ISR is terminated. A subsequent invocation is allowed. If the OS-Application is forcibly terminated, then the interrupt source is

ignored. The PRO\_IGNORE is only allowed in specific situations (currently: arrival rate errors). After the error is detected (e.g. as specified in SWS\_Os\_00466 or SWS\_Os\_00467) the protection hook is called. If the hook returns with PRO\_IGNORE the OS does continue its normal operation. If a service call was the root cause of the violation (e.g. an ActivateTask()) and protection hook returns PRO\_IGNORE the service call shall continue its operation (e.g. to activate a Task) and return E\_OK (if

Example 1: A task calls ActivateTask(B) and causes an arrival rate violation. The activation is not performed (SWS\_Os\_00466) and protection hook is called. When returning PRO\_IGNORE the OS continues and the ActivateTask() service

Example 2: A task A calls SetEvent() for task B (which currently waits for the event). The OS detects (SWS\_Os\_00467) an arrival rate violation and performs a call of the protection hook. When the call returns with PRO\_IGNORE, the SetEvent() service continues and sets the event. Task B changes to READY state and a rescheduling might happen. The SetEvent() service call will return E\_OK to task A.

The meaning of "do nothing" (PRO\_IGNORE) means that the error reaction is

81 of 342 Document ID 34: AUTOSAR\_SWS\_OS

<sup>3</sup> The reason for this case is that the Task which is supervised is not necessary active (and can not be e.g. terminated) and it

**[SWS\_Os\_00107]** ⌈If no ProtectionHook() is configured and a protection error

**[SWS\_Os\_00106]** ⌈If the ProtectionHook() returns PRO\_IGNORE and was called with E\_OS\_PROTECTION\_ARRIVAL the Operating System module shall return control

**[SWS\_Os\_00553]** ⌈If the ProtectionHook() returns PRO\_TERMINATETASKISR the Operating System module shall forcibly terminate the faulty Task/Category 2 ISR. ⌋ (

**[SWS\_Os\_00554]** ⌈If the ProtectionHook() returns PRO\_TERMINATEAPPL the Operating System module shall forcibly terminate the faulty OS-Application. ⌋ ( )

**[SWS\_Os\_00555]** ⌈If the ProtectionHook() returns PRO\_TERMINATEAPPL\_RESTART the Operating System module shall forcibly terminate the faulty OS-Application and

**[SWS\_Os\_00556]** ⌈If the ProtectionHook() returns PRO\_SHUTDOWN the Operating

**[SWS\_Os\_00506]** ⌈If the ProtectionHook() is called with E\_OS\_PROTECTION\_ARRIVAL the only valid return values are PRO\_IGNORE or

**[SWS\_Os\_00475]** ⌈If the ProtectionHook() returns PRO\_IGNORE and the ProtectionHook() was not called with E\_OS\_PROTECTION\_ARRIVAL then the

<span id="page-80-0"></span>**[SWS\_Os\_00243]** ⌈If the ProtectionHook() returns PRO\_TERMINATETASKISR and no Task or ISR can be associated with the error, the running OS-Application is forcibly terminated by the Operating System module. If even no OS-Application can

<span id="page-80-1"></span>**[SWS\_Os\_00244]** ⌈If the ProtectionHook() returns PRO\_TERMINATEAPPL or PRO\_TERMINATEAPPL\_RESTART and no OS-Application can be assigned,

**[SWS\_Os\_00557]** ⌈If the ProtectionHook() returns PRO\_TERMINATEAPPL\_RESTART and no OsRestartTask was configured for the faulty OS-Application, ShutdownOS()

. Returning other values will result in a call to ShutdownOS().⌋ ( )

occurs, the Operating System module shall call ShutdownOS().⌋ (SRS\_Os\_11014)

to the user application. ⌋ (SRS\_Os\_11014)

afterwards restart the OS-Application. ⌋ ( )

System module shall call the ShutdownOS().⌋ ( )

Operating System module shall call ShutdownOS().⌋ ( )

be assigned, ShutdownOS() is called. ⌋ (SRS\_Os\_11014)

ShutdownOS() is called. ⌋ (SRS\_Os\_11014)

can be that the caller of the activation is the real problem.

)

PRO\_SHUTDOWN <sup>3</sup>

is called. ⌋ ( )

82 of 342 Document ID 34: AUTOSAR\_SWS\_OS

The existing AUTOSAR-OS is based on the OSEK/VDX Operating system which is widely used in the automotive industry. The AUTOSAR Multi-Core OS is derived from

<span id="page-81-2"></span>**[SWS\_Os\_00108]** ⌈If the Operating System module forcibly terminates a task, it terminates the task, releases all allocated OSEK resources and calls EnableAllInterrupts()/ ResumeOSInterrupts() / ResumeAllInterrupts() if the Task called DisableAllInterrupts() / SuspendOSInterrupts() / SuspendAllInterrupts() before without the corresponding EnableAllInterrupts()/ ResumeOSInterrupts() / ResumeAllInterrupts() call.

<span id="page-81-3"></span>**[SWS\_Os\_00109]** ⌈If the Operating System module forcibly terminates an interrupt service routine, it clears the interrupt request, aborts the interrupt service routine (The interrupt source stays in the current state.) and releases all OSEK resources the interrupt service routine has allocated and calls EnableAllInterrupts() / ResumeOSInterrupts() / ResumeAllInterrupts() if the interrupt called DisableAllInterrupts() / SuspendOSInterrupts() / SuspendAllInterrupts() before without the corresponding EnableAllInterrupts()/ ResumeOSInterrupts() / ResumeAllInterrupts() call.

**[SWS\_Os\_00110]** ⌈If the Operating System module shall forcibly terminate an OS-

o disable interrupt sources of Category 2 ISRs belonging to the OS-Application⌋

**[SWS\_Os\_00111]** ⌈When the Operating System module restarts an OS-Application,

This chapter specifies some extensions that allow to use an AUTOSAR system on Multi-Core micro-processors. It describes the main philosophy as well as additional extensions to the existing OS functionality regarding Multi-Core. The following

chapter contains a specification of a new mechanism within the OS called IOC (Inter

OS-Application Communicator) that supports the communication between OS-

o forcibly terminate all Tasks/ISRs of the OS-Application AND

o cancel all alarms of the OS-Application AND o stop schedule tables of the OS-Application AND

it shall activate the configured OsRestartTask. ⌋ ( )

<span id="page-81-0"></span>**7.9 Operating System for Multi-Core**

Applications located on the same or on different cores

<span id="page-81-1"></span>**7.9.1 Background & Rationale**

the existing AUTOSAR OS.

⌋ (SRS\_Os\_11014)

⌋ (SRS\_Os\_11014)

Application, it: shall

(SRS\_Os\_11014)

83 of 342 Document ID 34: AUTOSAR\_SWS\_OS

<sup>4</sup> This also applies to TASKs with the same priority, bound to different cores. It also means that non-preemptive tasks cannot be

**Figure 2: Priorities are assigned to TASKS. The cores schedule independently from each other. The TASKS T2, T3 and T5 are executed in true parallelism. TASKs with the same priority on the same core will be executed in order of activation; TASKs with the same priority on different cores may not be executed in the order of activation, since the cores schedule independent from each other.**

The OS can be entered on each core in parallel. This optimizes scalability towards multiple cores. The cores schedule independently. This implies that the schedule on

TASKs and ISRs cannot dynamically change cores by means of the scheduling

one core does not consider the scheduling on the other cores<sup>4</sup>

preempted on the core they are running, but tasks on other cores can run in parallel.

on one core may run in parallel with a high priority TASK on another core.

The Multi-Core OS in AUTOSAR is not a virtual ECU concept, instead it shall be understood as an OS that shares the same configuration and most of the code but

Sometimes it can be beneficial to spend some more ROM/Flash, e.g. to use a local

configuration that contains the relevant information for all cores. This implies, that IDs

(e.g. TASKID, RESOURCEID, …) are unique across cores. Every ID shall refer exactly to one entity independent from the core on which the entity is accessed. This

<span id="page-82-0"></span>applies also to objects that cannot be shared between cores. ⌋ (SRS\_Os\_80008)

The priority of the TASKs drives the scheduling. Since multiple cores run truly

To reduce the memory footprint all cores should use the same code base.

**[SWS\_Os\_00567]** ⌈The generated part of the OS is derived from a single

ROM, and "double" parts of the code to get faster ROM/Flash access.

operates on different data structures for each core.

parallel, several TASKs can execute at the same time.

**7.9.1.1 Requirements**

**7.9.2 Scheduling**

algorithm.

AUTOSAR CP R20-11

. A low priority TASK

84 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00568]** ⌈Implementations shall be able to independently execute a TASK

**[SWS\_Os\_00569]** ⌈The scheduling strategy as defined in AUTOSAR OS shall apply for each individual core in a Multi-Core system, for the TASKs and ISR assigned to

In this release of the AUTOSAR standard OS-Applications shall be the LEs. Because

obligatory in AUTOSAR R4.0 for Multi-Core systems. BSW modules are not allowed to ignore OS-Applications, even if they do not use any protection mechanisms. This

or an ISR on each started AUTOSAR OS core in parallel. ⌋ (SRS\_Os\_80001)

A locatable entity is an entity that has to be located entirely on one core. The

every TASK has to run on some core, the usage of OS-Applications becomes

As is stated in the AUTOSAR Specification of the Operating System, if OS-

On single-core systems OS-Applications are available only for SC3 and SC4

of extended mode. In Multi-core systems OS-Applications are always available independent of memory protection and on SC1 standard mode shall be possible.

**[SWS\_Os\_00570]** ⌈All TASKs that are assigned to the same OS-Application shall

**[SWS\_Os\_00571]** ⌈All ISRs that are assigned to the same OS-Application shall

**[SWS\_Os\_00572]** ⌈ISR balancing (if supported by the HW) shall be switched off at

**[SWS\_Os\_00764]** ⌈The OS module shall support OS-Applications in case of Multi-

**[SWS\_Os\_00763]** ⌈In an SC1 system standard mode shall be possible. ⌋ ( )

Applications are used, all Tasks, ISR etc. must belong to an OS-Application. This implies, that no AUTOSAR software exists outside of an OS-Application in Multi-Core

because the mechanism is used to support memory protection and implies the usage

assignment of LEs to cores is defined at configuration time

execute on the same core. ⌋ (SRS\_Os\_80003, SRS\_Os\_80005)

execute on the same core. ⌋ (SRS\_Os\_80003, SRS\_Os\_80005)

boot time by the OS. ⌋ (SRS\_Os\_80005, SRS\_Os\_80006)

Core also for SC1 and SC2. ⌋ ( )

**7.9.2.1 Requirements**

<span id="page-83-0"></span>the core. ⌋ (SRS\_Os\_80001, SRS\_Os\_80013)

**7.9.3 Locatable entities (LE)**

(OsApplicationCoreRef).

is independent from the SC class.

systems.

**7.9.3.1 Requirements**

85 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00573]** ⌈The binding of OS-Applications to cores shall be configured

A new configuration item: OsApplicationCoreRef within the OS-Application container shall be used to define the core to which the OS-Application is bound. The OS generator will map the configuration parameter "CORE" to a certain core, so that all OS-Applications with the same configuration parameter reside on the same core.

The way cores are started depends heavily on the hardware. Typically the hardware only starts one core, referred as the master core, while the other cores (slaves)

In contrast to such a master-slave system other boot concepts with cores that start independently from each other are conceivable. However it is possible to emulate

The AUTOSAR Multi-Core OS specification requires a system with master-slave start-up behavior, either supported directly by the hardware or emulated in software.

In Multi-Core configurations, each slave core that is used by AUTOSAR must be activated before StartOS is entered on the core. Depending on the hardware, it may be possible to only activate a subset of the available cores from the master. The slave cores might activate additional cores before calling StartOS. All cores that belong to the AUTOSAR system have to be activated by the designated AUTOSAR API function. Additionally, the StartOS function has to be called on all these cores.

If a core is activated it executes some HW and compiler specific operations, before the "main" function is called. In case the same "main" function is executed on each core, the cores have to be differentiated by their specific core Id within the

The master core is defined to be the core that requires no software activation,

within the OS-Application container. ⌋ (SRS\_Os\_80003, SRS\_Os\_80005)

remain in halt state until they are activated by the software.

master-slave behavior on such systems by software.

whereas a slave core requires activation by software.

<span id="page-84-0"></span>**7.9.4 Multi-Core start-up concept**

function.

Example:

*[…]*

 *[…]*

 *break;*

*{*

*{*

*void main ()*

*StatusType rv;*

*switch (GetCoreID())*

 *case OS\_CORE\_ID\_0:*

 *case OS\_CORE\_ID\_MASTER:*

 *StartCore(OS\_CORE\_ID\_0, &rv); StartOS(OSDEFAULTAPPMODE);*

86 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00575]** ⌈Any slave core shall be able to activate cores. ⌋ (SRS\_Os\_80006,

<span id="page-85-0"></span>**Figure 3: This figure shows an example of an initialization process with 4 cores.** 

**[SWS\_Os\_00574]** ⌈The master core shall be able to activate cores. ⌋ (SRS\_Os\_80006,

 *[…]*

*} }*

 *break; otherwise:*

 *StartCore(OS\_CORE\_ID\_1, &rv);*

responsibility of the integrator to avoid such behavior.

StartOS synchronizes all cores twice. The first synchronization point is located before the StartupHooks are executed, the second after the OS-Application specific StartupHooks have finished and before the scheduler is started. The exact point where the second synchronization occurs depends on the implementation, but it shall be before the scheduling is started. This release of the AUTOSAR specification does not support timeouts during the synchronization phase. Cores that are activated with StartCore but do not call StartOS may cause the system to hang. It is in the

As shown in [Figure 3,](#page-85-0) the StartUpHook is called on every core right after the first synchronization. However, there is only one StartUpHook in the system. If, for example, core-individual functionality must be executed during StartupHook the GetCoreID function can be used to discriminate the individual cores. After the global

Applications . Since OS-Applications are bound to cores the OS-Application specific

StartUpHook has finished each core performs the StartUpHooks of its OS-

StartUpHooks are executed only on the core to which the corresponding OS-

 *StartOS(DONOTCARE);*

 *StartOS(DONOTCARE);*

Application is bound.

**7.9.4.1 Requirements**

SRS\_Os\_80026, SRS\_Os\_80027)

SRS\_Os\_80026, SRS\_Os\_80027)

87 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00576]** ⌈It shall be allowed to use only a subset of the cores available on

supported by the hardware, it shall be that the cores boot in parallel and emulate the behavior of a master-slave system. ⌋ (SRS\_Os\_80006, SRS\_Os\_80026, SRS\_Os\_80027)

**[SWS\_Os\_00578]** ⌈In case of an emulation a slave core (CoreS), which is controlled by the AUTOSAR OS (AUTOSAR core), shall not enter the main function before another core has activated the slave core by means of StartCore(CoreS). ⌋

synchronized within the StartOS function before the scheduling is started and after

a µC for the AUTOSAR system. ⌋ (SRS\_Os\_80006, SRS\_Os\_80026, SRS\_Os\_80027)

**[SWS\_Os\_00577]** ⌈The cores shall boot in master-slave mode. If this is not

**[SWS\_Os\_00579]** ⌈All cores that belong to the AUTOSAR system shall be

**[SWS\_Os\_00580]** ⌈All cores that belong to the AUTOSAR system shall be synchronized within the StartOS before the global StartupHook is called. ⌋

**[SWS\_Os\_00581]** ⌈The global StartupHook shall be called on all cores

**[SWS\_Os\_00582]** ⌈The OS-Application-specific StartupHooks shall be called after the global StartupHook but only on the cores to which the OS-Application is bound.

The AUTOSAR OS controls several cores as stated above. It need not control all

The AUTOSAR OS API provides a StartCore function to start the cores under its

CoreIdType, specifying the core that shall be started. StartCore can be called more than once on the master core and also on slave cores. Each core can only be

cores of a µC, however. The maximum number of controlled cores shall be

control. The StartCore function takes a scalar value parameter of type

immediately after the first synchronization point. ⌋ (SRS\_Os\_80006)

the global StartupHook is called. ⌋ (SRS\_Os\_80001, SRS\_Os\_80006)

(SRS\_Os\_80006)

(SRS\_Os\_80006)

<span id="page-86-0"></span>⌋ (SRS\_Os\_80006, SRS\_Os\_80008)

started once, however. For example:

*StartCore(OS\_CORE\_ID\_1, &rv1); StartCore(OS\_CORE\_ID\_2, &rv2);*

*if (rv1 != E\_OK) || (rv2 != E\_OK)*

*StartusType rv1, rv2;*

**7.9.5 Cores under control of the AUTOSAR OS**

configured within the "OsOS" section of the configuration.

88 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*EnterPanicMode();*

**7.9.5.1 Requirements**

OS shall be configured offline.

<span id="page-87-0"></span>one. ⌋ (SRS\_Os\_80001, SRS\_Os\_80011)

**7.9.7 Multi-Core shutdown concept**

existing API function ShutdownOS().

StartOS.

unspecified.

<span id="page-87-1"></span>SRS\_Os\_80027)

**7.9.6.1 Requirements**

*StartOS(OSDEFAULTAPPMODE);*

AUTOSAR OS API service StartCore.

The StartOS function shall be called on all cores that have been activated by

Cores that belong to the AUTOSAR system shall be started by the designated

**[SWS\_Os\_00583]** ⌈The number of cores that can be controlled by the AUTOSAR

A new configuration item (OsNumberOfCores) within the "**OsOS**" container is used to specify the maximum number of cores that are controlled by the AUTOSAR OS. If no value for (OsNumberOfCores) has been specified the number of cores shall be

The function StartNonAutosarCore can be used both before and after StartOS. It is provided to activate cores that are controlled by another OS or no OS at all, AUTOSAR functions shall not be called on these cores, otherwise the behavior is

StartNonAutosarCore that can be used to start cores, which are not controlled by

**[SWS\_Os\_00585]** ⌈It shall be possible to activate cores that are not controlled by the

AUTOSAR OS before and after calling StartOS. ⌋ (SRS\_Os\_80006, SRS\_Os\_80026,

AUTOSAR supports two shutdown concepts, the synchronized shutdown and the individual shutdown concept. While the synchronized shutdown is triggered by the new API function ShutdownAllCores(), the individual shutdown is invoked by the

**7.9.6 Cores which are not controlled by the AUTOSAR OS**

**[SWS\_Os\_00584]** ⌈The AUTOSAR OS shall provide a function called

the AUTOSAR OS. ⌋ (SRS\_Os\_80006, SRS\_Os\_80026, SRS\_Os\_80027)

StartCore. It is not allowed to call StartCore from a core that has already called

89 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**Figure 4: Example of a shutdown procedure.**

**[SWS\_Os\_00586]** ⌈During the shutdown, the OS-Application specific

Application is bound. ⌋ (SRS\_Os\_80007)

**7.9.7.2 Individual shutdown concept**

synchronized. ⌋ (SRS\_Os\_80007)

(SRS\_Os\_80007)

ShutdownHook shall be called on the core on which the corresponding OS-

**[SWS\_Os\_00587]** ⌈Before calling the global ShutdownHook, all cores shall be

**[SWS\_Os\_00588]** ⌈The global ShutdownHook shall be called on all cores. ⌋

If a TASK calls ShutdownOS the OS will be shut down on the core on which ShutdownOS has been called. Every core shall be able to invoke ShutdownOS. Similar to StartOS this function will shutdown the individual core. To shutdown the whole ECU ShutdownOS has to be called on every core. The function will not return.

**7.9.7.1 Synchronized shutdown concept**

the ECU state manager).

all cores in parallel.

If a TASK with the proper rights calls "ShutdownAllCores", a signal is sent to all other cores to induce the shutdown procedure. Once the shutdown procedure has started on a core, interrupts and TASKs are not further processed, and no scheduling will take place, therefore it makes no sense to activate any TASK, however no error will be generated. It is in the responsibility of the application developer/system

integrator to make sure that any preparations for shutdown on application and basic software level are completed before calling "ShutdownAllCores". (e.g. by means of

During the shutdown procedure every core executes its OS-Application specific ShutdownHook functions, followed by a synchronization point. After all cores have reached the synchronization point the global ShutdownHook function is executed by

90 of 342 Document ID 34: AUTOSAR\_SWS\_OS

Individual shutdown is not supported in AUTOSAR R4.x (AUTOSAR mode

one core. In such cases a local shutdown of that core does not make sense.

Within this chapter we describe which existing single core AUTOSAR OS

 **Unchanged:** the behavior of the function has not changed. **New:** the function is a new AUTOSAR OS API-function.

**Service Multi-Core support Annotation**

In multicore systems it can happen that a fatal internal OS error is detected only on

**[SWS\_Os\_00762]** ⌈In cases where the OS detects a fatal internal error all cores

functionality has been extended. The following table gives an overview of all standard OS API functions. The column "Multi-Core support" contains one of the following

**Extended:** The function that has been extended substantially to support

**Adapted**: the function required some minor changes but basically remains

supported.

same core

supported

supported.

any core

supported

supported

supported

ActivateTask Extended Cross core use shall be

CancelAlarm Extended Cross core use shall be

ChainTask Extended Cross core use shall be

ControlIdle Unchanged Is allowed to be called from

DisableAllInterrupts Unchanged Works only on the same core EnableAllInterrupts Unchanged Works only on the same core

GetAlarm Extended Cross core use shall be

GetAlarmBase Extended Cross core use shall be

GetApplicationState Extended Cross core use shall be

GetCoreID New ID of the current core GetCounterValue Adapted Cross core is not allowed. GetElapsedValue Adapted Cross core is not allowed.

AllowAccess Unchanged Works only on the same core CallTrustedFunction Adapted Function must be bound to the

management will not use it).

shall be shut down. ⌋ ( )

unchanged.

values:

**7.9.7.3 Shutdown in case of fatal internal errors** 

<span id="page-89-0"></span>**7.9.8 OS service functionality (overview)**

special Multi-Core functionality.

CheckISRMemoryAccess Unchanged CheckObjectAccess Unchanged CheckObjectOwnership Unchanged CheckTASKMemoryAccess Unchanged ClearEvent Unchanged

GetActiveApplicationMode Unchanged

GetApplicationID Unchanged

during startup.

supported.

supported

spinlocks

supported

supported.

supported

supported.

supported.

supported.

spinlocks

spinlocks

spinlocks. Cross core use

shall be supported.

91 of 342 Document ID 34: AUTOSAR\_SWS\_OS

GetEvent Unchanged GetISRID Unchanged

NextScheduleTable Unchanged

SetScheduleTableAsync Unchanged

StartScheduleTableSynchron Unchanged

SyncScheduleTable Unchanged

GetNumberOfActivatedCores New Number of cores activated

GetTaskID Unchanged Works only on the same core GetTaskState Extended Cross core use shall be

IncrementCounter Adapted Cross core is not allowed.

ResumeAllInterrupts Unchanged Works only on the same core ResumeOSInterrupts Unchanged Works only on the same core

ReleaseResource Adapted Nestable with spinlocks ReleaseSpinlock New Release a spinlock

Schedule Adapted Check for unreleased

SetAbsAlarm Extended Cross core use shall be

SetEvent Extended Cross core use shall be

SetRelAlarm Extended Cross core use shall be

ShutdownAllCores New Synchronized shutdown. ShutdownOS Extended Support for MC systems StartCore New Start additional core StartOS Extended Support for MC systems StartNonAutosarCore New Start additional core StartScheduleTableAbs Extended Cross core use shall be

StartScheduleTableRel Extended Cross core use shall be

StopScheduleTable Extended Cross core use shall be

TerminateApplication Extended Check for unreleased

TerminateTask Adapted Check for unreleased

TryToGetSpinlock New Try to occupy a spinlock WaitEvent Adapted Check for unreleased

**Tab. 2: gives an overview of changes to the OS Service Calles**

SuspendAllInterrupts Unchanged Works only on the same core SuspendOSInterrupts Unchanged Works only on the same core

GetResource Adapted Nestable with spinlocks GetScheduleTableStatus Extended Cross core use shall be

GetSpinlock New Occupy a spinlock

**Startup Hook**

92 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00591]** ⌈The OS service "EnableAllInterrupts" shall only affect the

**Task** 

ShutdownAllCores

TASK or indicates that no TASK is running. On Multi-Core systems it

on the other cores. Running ISRs on other cores continue executing.

1. indicates that no TASK is running on the core or, 2. returns the ID of the interrupted TASK on the core.

GetNumberOfActivatedCores

GetSpinlock ReleaseSpinlock TryToGetSpinlock

StartNonAutosarCore

<span id="page-91-0"></span>core operation. ⌋ (SRS\_Os\_80013)

<span id="page-91-1"></span>**7.9.10 Interrupt disabling**

**7.9.10.1Requirements**

the core on which it is called. ⌋ (SRS\_Os\_80013)

core on which it is called. ⌋ (SRS\_Os\_80013)

**7.9.9 GetTaskID**

**Cat1 ISR**

GetCoreID

**Tab. 3: Allowed Calling Context for OS Service Calls**

**[SWS\_Os\_00589]** ⌈All functions that are not allowed to operate cross core shall return E\_OS\_CORE in extended status if called with parameters that require a cross

GetTaskID can be called both from TASK and ISR2 level. When called from an interrupt routine, on Single-Core systems, GetTaskID returns either the interrupted

Note: All types of interrupts can only be disabled on the local core. This implies that the interrupt flags on other cores remain in their current state. Scheduling continues

**[SWS\_Os\_00590]** ⌈The OS service "DisableAllInterrupts" shall only affect

**Cat2 ISR**

**Error Hook**

**PreTask Hook**

**PostTask Hook**

**Service**

StartCore

AUTOSAR CP R20-11

**Shutdown Hook**

**Alarm Callback**

**Protection Hook**

93 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00592]** ⌈The OS service "SuspendAllInterrupts" shall only affect

**[SWS\_Os\_00593]** ⌈The OS service "ResumeAllInterrupts" shall only affect

**[SWS\_Os\_00594]** ⌈The OS service "SuspendOSInterrupts" shall only affect the

**[SWS\_Os\_00595]** ⌈The OS service "ResumeOSInterrupts" shall only affect the

TASK activation shall be extended to work across cores. This document will not specify any implementation details. This functions timing behavior can be slower when working across cores. If a TASK has to be activated on another core, a scheduling decision is necessary on that core. If the core has not been started an

**[SWS\_Os\_00596]** ⌈It shall be possible to activate a TASK that is part of an OS-

**[SWS\_Os\_00598]** ⌈The call of ActivateTask across cores shall behave

synchronously, i.e. a call returns after the task has been activated or an error has been detected. It shall not be possible to continue execution on the calling core before ActivateTask is accomplished on the remote core. ⌋ (SRS\_Os\_80015)

**[SWS\_Os\_00599]** ⌈In case of an error when calling ActivateTask across cores, the error handler shall be called on the core on which ActivateTask was originally

**[SWS\_Os\_00816]**⌈ The operating system shall provide an asynchronous version of ActivateTask which does not return errors to the caller, but only calls the (global)

error hook (if configured). The function name shall be ActivateTaskAsyn.

Application located on another core, as long as the assigned access rights allow it. ⌋

the core on which it is called. ⌋ (SRS\_Os\_80013)

the core on which it is called. ⌋ (SRS\_Os\_80013)

core on which it is called. ⌋ (SRS\_Os\_80013)

<span id="page-92-0"></span>core on which it is called. ⌋ (SRS\_Os\_80013)

**7.9.11 TASK activation**

error is generated.

**7.9.11.1Requirements**

(SRS\_Os\_80001, SRS\_Os\_80015)

called. ⌋ (SRS\_Os\_80015)

⌋ (SRS\_Os\_80015)

94 of 342 Document ID 34: AUTOSAR\_SWS\_OS

The mechanism by which additional cores can be activated as described in section

TASK chaining shall be extended to work across cores. This document will not specify any implementation details. This function's timing behavior can be slower when working across cores. If a TASK has to be activated on another core, a

**[SWS\_Os\_00600]** ⌈It shall be possible to chain a TASK that is part of an OS-

scheduling decision is necessary on that core. If the core has not been activated, an

Application located on another core, as long as the assigned access rights allow it. ⌋

SetEvent shall be extended to work across cores. This document will not specify any implementation details. This function's timing behavior can be slower when working across cores. If the core has not been activated, an error is generated.

**[SWS\_Os\_00602]** ⌈It shall be possible to set an EVENT that is part of an OS-

not be possible to continue execution on the calling core before SetEvent is

**[SWS\_Os\_00605]** ⌈In case of an error when calling SetEvent across cores, the error handler shall be called on the core on which SetEvent was originally called. ⌋

**[SWS\_Os\_00817]**⌈ The operating system shall provide an asynchronous version of SetEvent which does not return errors to the caller, but only calls the (global) error

hook (if configured). The function name shall be SetEventAsyn.

accomplished on the remote core. ⌋ (SRS\_Os\_80016)

Application located on another core, as long as the assigned access rights allow it. ⌋

**[SWS\_Os\_00604]** ⌈The call of SetEvent across cores shall behave synchronously, i.e. a call returns after the Event has been set or an error has been detected. It shall

<span id="page-93-0"></span>**7.9.12 TASK Chaining**

error is generated.

**7.9.12.1Requirements**

(SRS\_Os\_80001, SRS\_Os\_80015)

**7.9.13.1Requirements**

<span id="page-93-1"></span>**7.9.13 EVENT setting**

(SRS\_Os\_80016)

(SRS\_Os\_80016)

⌋ (SRS\_Os\_80016)

[7.9.5](#page-86-0)

<span id="page-93-2"></span>**7.9.14 Activating additional cores**

95 of 342 Document ID 34: AUTOSAR\_SWS\_OS

<sup>5</sup> This is the application mode of the Operating System and shall not be confused by other application modes defined in the

**[SWS\_Os\_00830]** DRAFT ⌈If the IOC is configured and the OS Generator is invoked in "Default mode", StartOS shall invoke the IocInit (See SWS\_Os\_00835) to initialize

It is necessary to extend the functionality of StartOS. This is because StartOS is

application mode defines which of the configured (startup) objects (Tasks, Alarms,

On a Multi-Core system all cores shall run in the same application mode. If StartOS is called with the Appmode DONOTCARE, the AppMode of the other cores is used. At

**[SWS\_Os\_00606]** ⌈The AUTOSAR specification does not support the activation of AUTOSAR cores after calling StartOS on that core. If StartCore is called after StartOS it shall return with E\_OS\_ACCESS in extended status. ⌋ (SRS\_Os\_80001)

**[SWS\_Os\_00607]** ⌈StartOS shall start the OS on the core on which it is called. ⌋

**[SWS\_Os\_00608]** ⌈If more than one core calls StartOS with an AppMode other than "DONOTCARE", the AppModes shall be the same. StartOS shall check this at the first synchronization point. In case of violation, StartOS shall not start the scheduling, shall not call any StartupHooks, and shall enter an endless loop on

**[SWS\_Os\_00609]** ⌈If StartOS is called with the AppMode "DONOTCARE" the

**[SWS\_Os\_00610]** ⌈At least one core shall define an AppMode other than

**[SWS\_Os\_00611]** ⌈If the IOC is configured, StartOS shall initialize the data

application mode of the other core(s) (differing from "DONOTCARE") shall be used. ⌋

called once on each core. The user provides the so called application mode<sup>5</sup>

Operating System through the call parameter of StartOS(AppMode).The

least one core has to define an AppMode other than DONOTCARE.

If the application mode is the same on all cores, StartOS will proceed its

<span id="page-94-0"></span>**7.9.15 Start of the OS**

ScheduleTables) the OS automatically starts.

task. More details can be found in chapter [7.9.4.](#page-84-0)

**7.9.15.1Requirements**

(SRS\_Os\_80006, SRS\_Os\_80013)

every core. ⌋ (SRS\_Os\_80006)

"DONOTCARE". ⌋ (SRS\_Os\_80006)

structures of the IOC. ⌋ (SRS\_Os\_80020)

the data structures of the IOC. ⌋ (SRS\_Os\_80020)

(SRS\_Os\_80006)

AUTOSAR mode management.

AUTOSAR CP R20-11

to the

96 of 342 Document ID 34: AUTOSAR\_SWS\_OS

Every core shall be able to invoke shutdown by using the ShutdownOS function. By

calling ShutdownOS only the calling core will enter the shutdown procedure.

The termination of TASKs requires an additional check: It is not allowed to terminate a TASK while a spinlock is occupied. If TerminateTask / ChainTask is called with

If TerminateTask (or ChainTask) is called while the calling TASK holds a

**[SWS\_Os\_00612]** ⌈In extended status TerminateTask / ChainTask shall

return with an error (E\_OS\_SPINLOCK), which can be evaluated in the application. ⌋

**[SWS\_Os\_00613]** ⌈Spinlocks occupied by TASKS that are terminated in response to a protection hook shall be automatically released. This applies also to the case in

Similar to TASKs an OS-Application cannot be terminated while any of its TASKs occupy a spinlock. In such cases, the lock is automatically released. To avoid an

It might be possible that TerminateApplication(A) is called in parallel from different cores. The implementation has to support such a call pattern by executing the first arriving call of TerminateApplication(A)and ignoring any subsequent

**[SWS\_Os\_00614]** ⌈TerminateApplication shall check if any of the TASKs in the

OS-Application have occupied a spinlock. If so, the spinlocks shall be released. ⌋

**[SWS\_Os\_00615]** ⌈If TerminateApplication(A) is called in parallel from

different cores, the OsApplication "A" is terminated by the first call, any subsequent calls will return with 'E\_OK' in standard and extended status without doing anything,

<span id="page-95-0"></span>**7.9.16 TASK termination**

(SRS\_Os\_80021)

an occupied spinlock an error is returned.

spinlock, the behavior is undefined in standard status.

<span id="page-95-1"></span>which an OS-Application is terminated. ⌋ (SRS\_Os\_80021)

avalanche of error handling, no calls to the ErrorHook are made.

**7.9.17 Termination of OS-Applications**

calls until the termination is completed.

<span id="page-95-2"></span>until the termination is completed. ⌋ (SRS\_Os\_80021)

**7.9.17.1Requirements**

**7.9.18 Shutdown of the OS**

(SRS\_Os\_80021)

**7.9.16.1Requirements**

97 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00622]** ⌈The AUTOSAR Operating System WaitEvent API service shall

extended status an error E\_OS\_SPINLOCK shall be returned and the TASK shall not

check if it has been called while the calling TASK has occupied a spinlock. In

If the user wants to shutdown all cores (more or less in parallel)

The OS service ShutdownOS is not used by the AUTOSAR mode management in AUTOSAR R4.0. The function is offered for users that run the OS on cores without

**[SWS\_Os\_00616]** ⌈ShutdownOS shall be callable from each core running an

**[SWS\_Os\_00617]** ⌈ShutdownOS shall shutdown the core on which it was called. ⌋

**[SWS\_Os\_00618]** ⌈The OS shall not start TASKs of an OS-Application once the

**[SWS\_Os\_00619]** ⌈The AUTOSAR OS function ShutdownOS shall be callable in

**[SWS\_Os\_00620]** ⌈ShutdownOS shall release all spinlocks which are occupied by

**[SWS\_Os\_00621]** ⌈ShutdownAllCores shall be callable from each core running

The EVENT waiting mechanism must be adapted to the new Multi-Core spinlock

A TASK might be de-scheduled when calling WaitEvent, in which case it would not be able to release the spinlock. WaitEvent must therefore check if the calling TASK holds a spinlock. As with RESOURCES, spinlocks cannot be occupied by TASKs in

shutdown procedure has been entered on a particular core. ⌋ (SRS\_Os\_80013)

ShutdownOS and ShutdownAllCores will not return.

ShutdownAllCores shall be used.

RTE and without mode management.

AUTOSAR OS. ⌋ (SRS\_Os\_80001, SRS\_Os\_80007)

parallel on multiple cores. ⌋ (SRS\_Os\_80013)

the calling core. ⌋ (SRS\_Os\_80021)

<span id="page-96-0"></span>an AUTOSAR OS. ⌋ (SRS\_Os\_80007)

**7.9.19.1Requirements**

enter the wait state. ⌋ (SRS\_Os\_80021)

**7.9.19 Waiting for EVENTs**

functionality:

wait state.

**7.9.18.1Requirements**

(SRS\_Os\_80007)

98 of 342 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-97-0"></span>**7.9.20 Calling trusted functions**

a trusted function from OS-Application B.

<span id="page-97-1"></span>Application on another core. ⌋ (SRS\_Os\_80013)

functionality in the same manner as WaitEvent.

another are limited to the same core.

**7.9.20.1Requirements**

**7.9.21 Invoking reschedule**

**7.9.21.1Requirements**

<span id="page-97-2"></span>not be called. ⌋ (SRS\_Os\_80021)

**7.9.22 RESOURCE occupation**

against access from different cores.

SRS\_Os\_80021)

Functions can be declared as trusted as part of an OS-Application. They can then only be executed through the CallTrustedFunction API function. Assuming that the access rights are configured accordingly, a TASK from OS-Application A can call

On a Multi-Core system, these trusted function calls from one OS-Application to

**[SWS\_Os\_00623]** ⌈The OS API function CallTrustedFunction shall return E\_OS\_ACCESS in extended status if the target trusted function is part of an OS-

The Schedule API service must be adapted to the new Multi-Core spinlock

A TASK shall not actively force a de-scheduling while it occupies spinlocks.

**[SWS\_Os\_00624]** ⌈The AUTOSAR Operating System Schedule API service shall

extended status an error E\_OS\_SPINLOCK shall be returned and the scheduler shall

The GetResource function allows mutual exclusion between TASKs on the same core. The OS generator shall check offline that the TASKs are not on different

cores.(see [7.9.30\)](#page-105-0) and the GetResource function will check this requirement online.

The priority ceiling protocol (used by GetResource) temporarily changes the priority of a TASK. Such an approach fails on Multi-Core systems as the priorities are local to each core. Therefore the ceiling protocol is not sufficient to protect a critical section

[**SWS\_Os\_00801**]⌈ If Spinlocks and Resources are locked by a Task/ISR they have to be unlocked in strict LIFO order. ReleaseResource() shall return E\_OS\_NOFUNC

if the unlock order is violated. No other functionality shall be performed.⌋ (

check if it has been called while the calling TASK has occupied a spinlock. In

99 of 342 Document ID 34: AUTOSAR\_SWS\_OS

Every HW assigns a unique physical Id to a core. The physical core Id is the only way to distinguish between cores. The physical core Ids of a µC are not necessarily

The SW requires a mechanism to identify a core, e.g. to use core specific variables. Because the physical core Id usually cannot be used as a direct array index for core specific variables, a logical CoreID is necessary to map physical core Ids to array indexes. In the SW it is not necessary to know the physical core Id, the logical

The mapping of OSApplications and other SW objects to cores is specified in the configuration files. All such mappings shall be HW independent and therefore shall

The function GetCoreID internally maps the physical core Id to the logical CoreID. The mapping is implementation specific. GetCoreID can be either a C function or a

**[SWS\_Os\_00625]** ⌈The AUTOSAR Operating System API function GetCoreID shall

GetNumberOfActivatedCores that returns the number of cores running the

**[SWS\_Os\_00627]** ⌈An implementation shall define a set of constants

OS\_CORE\_ID\_<No> of the type CoreIdType with <No> a value from 0 to

<span id="page-98-1"></span>of the type CoreIdType that refers to the master core. ⌋ (SRS\_Os\_80001)

**[SWS\_Os\_00628]** ⌈An implementation shall offer a constant OS\_CORE\_ID\_MASTER

A COUNTER is represented by a COUNTER value, measured in "ticks", and some

Similarly to Single-Core situation, each operating system (on each core) offers at least one COUNTER that is derived from a timer. Therefore, it is possible to define several COUNTERs which belong to different OS-Applications and either resides on

not be based on the physical core Id but on the logical CoreID.

**[SWS\_Os\_00626]** ⌈An implementation shall offer a function

consecutive and do not necessarily start with zero.

<span id="page-98-0"></span>**7.9.23 The CoreID**

CoreID is sufficient.

**7.9.23.1Requirements**

AUTOSAR OS. ⌋ (SRS\_Os\_80001)

COUNTER-specific constants.

the same or different cores.

be callable before StartOS. ⌋ (SRS\_Os\_80006)

"OsNumberOfCores -1. ⌋ (SRS\_Os\_80001)

**7.9.24 COUNTERs, background & rationale**

macro.

100 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**Figure 5: Examples of allowed configurations for COUNTERs, ALARMs, Schedule-tables and ISRs.**

The AUTOSAR OS can only increment COUNTERSs on the core on which it resides. A COUNTER which is assigned to an OS-Application *X* cannot be incremented by an

incremented by the core on which the OS-Application resides. The COUNTER shall

**[SWS\_Os\_00631]** ⌈It shall not be allowed to drive an ALARM from a COUNTER,

1. Race conditions can occur when cross-core modification of COUNTER is allowed (one core waits for a COUNTER to be modified by another core). 2. The core which is incrementing the COUNTER has to check if ALARMs which are based on the COUNTER have expired. Handling of expired ALARMs is more complex when different cores manipulate the same ALARMs, because

**[SWS\_Os\_00629]** ⌈A COUNTER belonging to an OS-Application shall be

**[SWS\_Os\_00630]** ⌈It shall not be allowed to drive a schedule table from a

COUNTER, which is assigned to a different core. ⌋ (SRS\_Os\_80013)

<span id="page-99-0"></span>**7.9.25 Multi-Core restrictions on COUNTERs**

**7.9.25.1Requirements**

OS-Application *Y* if *X* and *Y* are assigned to different cores.

not be incremented by other cores. ⌋ (SRS\_Os\_80013)

which is assigned to a different core. ⌋ (SRS\_Os\_80013)

There are two different reasons for these restrictions:

mutual exclusion becomes necessary.

101 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**Figure 6: Example of disallowed configurations for COUNTERs, ALARMs, Schedule-tables and Call-backs.**

COUNTERs are used to drive ALARMs and schedule tables. To synchronize ALARMs and schedule tables that reside on different cores, the corresponding

For example, if the hardware supports this, it is possible that corresponding free running hardware counters on different cores use the same timer (same counter value maintained by the peripheral) and therefor provide the same

attached to these core local corresponding hardware counters, e.g. to drive

timebase on different cores. Software COUNTERs can then get advanced by alarms

The quality of the synchronicity depends on the hardware architecture and on the

The ALARM mechanism of the AUTOSAR Operating System provides services to activate TASKs, set EVENTs, increment COUNTERs, or call an ALARM-call-back.

As stated above, ALARMS can only be bound to a COUNTER which resides on the same core. TASKs can be activated and EVENTs can be set with an ALARM action regardless of the core to which the TASK is bound. The access rights defined by OS-

SetRelAlarm, SetAbsAlarm, and CancelAlarm can be used to manipulate

Applications have to be respected, however. Additionally it shall be allowed to manipulate ALARMS when they are bound to other cores. The API-services

<span id="page-100-0"></span>**7.9.26 Synchronization of COUNTERs**

COUNTERs have to be synchronized.

parameters of ALARMs on other cores.

<span id="page-100-1"></span>system configuration. .

**7.9.27 ALARMs**

synchronized schedule tables on different cores.

102 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00641]** ⌈A schedule table shall be able to activate a TASK bound on a core other than the one upon which the schedule tables resides. ⌋ (SRS\_Os\_80018)

**[SWS\_Os\_00632]** ⌈If an ALARM expires, it shall be allowed to activate a TASK on a

**[SWS\_Os\_00633]** ⌈If an ALARM expires, it shall be allowed to set an EVENT on a

**[SWS\_Os\_00634]** ⌈The AUTOSAR Operating System shall process an ALARM on

**[SWS\_Os\_00635]** ⌈ALARM callbacks shall be executed on the core to which the ALARM is bound. This is only applicable to SC1 systems, because otherwise Alarm

**[SWS\_Os\_00636]** ⌈SetRelAlarm shall also work on an ALARM that is bound to

**[SWS\_Os\_00637]** ⌈SetAbsAlarm shall also work on an ALARM that is bound to

**[SWS\_Os\_00638]** ⌈CancelAlarm shall also work on an ALARM that is bound to

**[SWS\_Os\_00639]** ⌈GetAlarmBase shall also work on an ALARM that is bound to

**[SWS\_Os\_00640]** ⌈GetAlarm shall also work on an ALARM that is bound to

Similarly to ALARMs, schedule tables can be used to activate TASKs and set EVENTs. As with ALARMs, a schedule table can only be bound to a COUNTER

To simplify system startup, it should be possible to start schedule tables on other cores. The system designer is responsible for the correct handling of schedule

tables. For example, schedule tables can be controlled from one core.

the core on which its corresponding OS-Application resides. ⌋ (SRS\_Os\_80018)

Callback are not allowed (SWS\_Os\_00242). ⌋ (SRS\_Os\_80013)

**7.9.27.1Requirements**

different core. ⌋ (SRS\_Os\_80018)

different core. ⌋ (SRS\_Os\_80018)

another core. ⌋ (SRS\_Os\_80013)

another core. ⌋ (SRS\_Os\_80013)

another core. ⌋ (SRS\_Os\_80013)

another core. ⌋ (SRS\_Os\_80013)

<span id="page-101-0"></span>another core. ⌋ (SRS\_Os\_80013)

which resides on the same core.

**7.9.28.1Requirements**

**7.9.28 Schedule tables**

103 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00642]** ⌈A schedule table shall be able to set an EVENT on a core other

**[SWS\_Os\_00643]** ⌈The AUTOSAR Operating System shall process a schedule table

**[SWS\_Os\_00644]** ⌈The API call "StartScheduleTableAbs" shall be able to start

**[SWS\_Os\_00645]** ⌈The API call "StartScheduleTableRel" shall be able to start

**[SWS\_Os\_00647]** ⌈The API service "GetScheduleTableStatus" shall be able to get the status of a schedule table that is part of an OS-Application residing on a

on the core on which its corresponding OS-Application resides. ⌋ (SRS\_Os\_80013)

schedule tables of OS-Applications residing on other cores. ⌋ (SRS\_Os\_80018)

schedule tables of OS-Applications residing on other cores. ⌋ (SRS\_Os\_80013)

**[SWS\_Os\_00646]** ⌈The API call "StopScheduleTable" shall be able to stop schedule tables of OS-Applications residing on other cores. ⌋ (SRS\_Os\_80013)

With the Multi-Core concept, a new mechanism is needed to support mutual exclusion for TASKS on different cores. This new mechanism shall not be used between TASKs on the same core because it makes no sense. In such cases the

A "SpinlockType", which is similar to OSEK's "ResourceType", shall be used.

A spinlock is a busy waiting mechanism that polls a (lock) variable until it becomes available. Typically, this requires an atomic "test and set" functionality, the details of

Once a lock variable is occupied by a TASK/ISR2, other TASKs/ISR2s on other cores shall be unable to occupy the lock variable. The spinlock mechanism will not de-schedule these other TASKs while they poll the lock variable. However it might happen that a TASK/ISR with a higher priority becomes ready while the lock variable is being polled. In such cases the spinning TASK will be interfered. This is illustrated

<span id="page-102-0"></span>different core. ⌋ (SRS\_Os\_80013)

**7.9.29 The spinlock mechanism**

Spinlocks are configured offline.

which are implementation specific.

in [Figure 7.](#page-103-0)

AUTOSAR Operating System returns an error.

than the one upon which the schedule tables resides⌋ (SRS\_Os\_80018)

104 of 342 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-103-0"></span>**Figure 7: A deadlock situation caused by interference, the high priority TASK spins indefinitely because the low priority TASK has occupied the spinlock. In such cases the second**  GetSpinlock **call will return with an error**

A second deadlock situation can be created by nested spinlocks calls, as illustrated

<span id="page-103-2"></span>**Figure 8: This figure shows a typical deadlock caused by two spinlocks taken in different order by TASKS on two different cores.**

To avoid deadlocks it is not allowed to nest different spinlocks. Optionally if spinlocks shall be nested, a unique order has to be defined. Spinlocks can only be taken in this order whereas it is allowed to skip individual spinlocks. Cycles are not allowed within

A user can protect a TASK against such a situation by, for example, rapping the spinlock with SuspendAllInterrupts, so that it cannot be interfered by other TASKS. The OS can do this automatically for the caller see configuration

parameter OsSpinlockLockMethod (on page [104\)](#page-103-1).

the defined order. This is illustrated in [Figure 9.](#page-104-0)

<span id="page-103-1"></span>in [Figure 8.](#page-103-2)

105 of 342 Document ID 34: AUTOSAR\_SWS\_OS

TryToGetSpinlock function which occupies a spinlock. If the spinlock is already

<span id="page-104-0"></span>**Figure 9: This figure shows an example in which two TASKS have access to a set of spinlocks S1 -- S6. It is allowed to occupy the spinlocks in the predefined order and it is allowed to skip spinlocks. If multiple spinlocks are occupied at the same time, locking and unlocking has to occur in strict LIFO order.**

The spinlock mechanism is not deadlock free by itself. The order in which spinlocks from Tasks/ISRs are requested has to be mentioned in the configuration description.

spinlocks. Since users may want to analyze the timing behavior (e.g. lock times) an

Note: AUTOSAR does not prescribe which algorithms are used to implement

**[SWS\_Os\_00648]** ⌈The AUTOSAR Operating System shall provide a spinlock

**[SWS\_Os\_00649]** ⌈The AUTOSAR Operating System shall provide a GetSpinlock

mechanism that works across cores. ⌋ (SRS\_Os\_80018, SRS\_Os\_80021)

function which occupies a spinlock. If the spinlock is already occupied,

**[SWS\_Os\_00650]** ⌈GetSpinlock shall be callable from TASK level. ⌋

**[SWS\_Os\_00651]** ⌈GetSpinlock shall be callable from ISR2 level. ⌋

**[SWS\_Os\_00652]** ⌈The AUTOSAR Operating System shall provide a

occupied by a TASK, TryToGetSpinlock shall return. ⌋ (SRS\_Os\_80018,

The behavior of GetSpinlock is undefined if called from a category 1 ISR

GetSpinlock shall keep on trying to occupy the spinlock until it succeeds. ⌋

If a task occupies a spinlock, scheduling shall be restricted.

implementation shall document the real behavior.

**7.9.29.1Requirements**

(SRS\_Os\_80018, SRS\_Os\_80021)

(SRS\_Os\_80018, SRS\_Os\_80021)

(SRS\_Os\_80021)

SRS\_Os\_80021)

106 of 342 Document ID 34: AUTOSAR\_SWS\_OS

COUNTERS cannot be accessed from OS-Applications on different cores. The OS

**[SWS\_Os\_00653]** ⌈TryToGetSpinlock shall be callable from TASK level. ⌋

**[SWS\_Os\_00654]** ⌈ TryToGetSpinlock shall be callable from ISR2 level. ⌋

ReleaseSpinlock function which releases an occupied spinlock. If the spinlock is

**[SWS\_Os\_00655]** ⌈The AUTOSAR Operating System shall provide a

not occupied an error shall be returned. ⌋ (SRS\_Os\_80018, SRS\_Os\_80021)

**[SWS\_Os\_00656]** ⌈ReleaseSpinlock shall be callable from TASK level. ⌋

**[SWS\_Os\_00657]** ⌈ReleaseSpinlock shall be callable from ISR2 level. ⌋

**[SWS\_Os\_00658]** ⌈The AUTOSAR Operating System shall generate an error if a TASK tries to occupy a spinlock that is assigned to a TASK/ISR2 on the same core

**[SWS\_Os\_00659]** ⌈The AUTOSAR Operating System shall generate an error if an ISR2 tries to occupy a spinlock that is assigned to a TASK/ISR2 on the same core. ⌋

**[SWS\_Os\_00660]** ⌈A unique order in which multiple spinlocks can be occupied by a TASK/ISR2 on one core should be configurable in the AUTOSAR Operating System.

(OsSpinlockSuccessor{NEXT\_SPINLOCK}) where "NEXT\_SPINLOCK" refers to

**[SWS\_Os\_00661]** ⌈The AUTOSAR Operating System shall generate an error if a TASK/ISR2 on a core, where the same or a different TASK/ISR already holds a spinlock, tries to seize another spinlock that has not been configured as a direct or

OsSpinlockSuccessor configuration parameter) or if no successor is configured. ⌋

AUTOSAR RESOURCES cannot be shared between TASKs/ISRs on different cores. The OS generator has to check if a user tries to assign a RESOURCE to TASKs on

the consecutive spinlock. (See page [227\)](#page-226-0) ⌋ (SRS\_Os\_80018, SRS\_Os\_80021)

indirect successor of the latest acquired spinlock (by means of the

different cores and stop the generation process with an error.

generator has to reject configurations that violate this rule.

(SRS\_Os\_80018, SRS\_Os\_80021)

(SRS\_Os\_80018, SRS\_Os\_80021)

(SRS\_Os\_80018, SRS\_Os\_80021)

(SRS\_Os\_80018, SRS\_Os\_80021)

(SRS\_Os\_80018, SRS\_Os\_80021)

(SRS\_Os\_80018, SRS\_Os\_80021)

<span id="page-105-0"></span>**7.9.30 Offline checks**

(including itself). ⌋ (SRS\_Os\_80018, SRS\_Os\_80021)

This might be realized by the configuration item

107 of 342 Document ID 34: AUTOSAR\_SWS\_OS

The linked list of spinlocks must be free of cycles to allow correct nesting of spinlocks

The OS generator tool must check that an OSApplication does not get assigned to a non-existing core. Additional checks at configuration time, e.g. by an AUTOSAR

**[SWS\_Os\_00662]** The OS generator tool shall return with an error if it detects a RESOURCE referred to by any TASKs or ISRs assigned to different cores.

**[SWS\_Os\_00663]** ⌈The OS generator tool shall return with an error if an ALARM is

**[SWS\_Os\_00664]** ⌈The OS generator tool shall return with an error if a COUNTER

on a different core shall be incremented as an ALARM action. ⌋ (SRS\_Os\_80013)

**[SWS\_Os\_00665]** ⌈The OS generator tool shall return with an error if a schedule

**[SWS\_Os\_00666]** ⌈The OS generator tool shall return with an error if the linked list

table is assigned to a COUNTER on a different core. ⌋ (SRS\_Os\_80013)

**[SWS\_Os\_00667]** ⌈The OS generator tool shall check the assignment of

<span id="page-106-0"></span>return an error in case any of these cores does not exist. ⌋ (SRS\_Os\_80005)

start objects are already configured as part of an OS-Application.

OsApplications (including the tasks assigned to the OsApplication) to cores and

Before scheduling starts the AUTOSAR Operating System<sup>6</sup> activates all auto-start objects that are configured. This mechanism shall work similar on a Multi-Core system. Before scheduling starts, the Multi-Core OS shall activate all configured auto-start objects on the respective core. Due to the fact that OS-Applications are defined as the locatable entity no further configuration container is required. Auto-

assigned to a COUNTER on a different core. ⌋ (SRS\_Os\_80013)

of spinlocks is not free of cycles. ⌋ (SRS\_Os\_80021)

**7.9.31 Auto start Objects**

 <sup>6</sup> StartOS

in order to prevent deadlocks.

description editor are recommended.

**7.9.30.1Requirements**

⌋ (SRS\_Os\_80021)

108 of 342 Document ID 34: AUTOSAR\_SWS\_OS

There are use cases where 1 to N IOC code instances needs to be generated on top

of the OS code which is used by multiple different Software Clusters. As those

**[SWS\_Os\_00668]** ⌈The AUTOSAR Operating System shall automatically activate all

**[SWS\_Os\_00669]** ⌈The AUTOSAR Operating System shall automatically activate all auto-start ALARMs configured for the current AppMode, with respect to the core,

**[SWS\_Os\_00670]** ⌈The AUTOSAR Operating System shall automatically activate all auto-start schedule tables configured for the current AppMode, with respect to the

The "IOC" is responsible for the communication between OS-Applications and in particular for the communication crossing core or memory protection boundaries. Its

auto-start TASKs configured for the current AppMode, with respect to the core,

before the initial start of the scheduling. ⌋ (SRS\_Os\_80006)

before the initial start of the scheduling. ⌋ (SRS\_Os\_80006)

core, before the initial start of the scheduling. ⌋ (SRS\_Os\_80006)

<span id="page-107-0"></span>**7.10 Inter-OS-Application Communicator (IOC)**

internal functionality is closely connected to the Operating System.

IOC stands for Inter OS-Application Communicator.

**7.9.31.1 Requirements**

<span id="page-107-1"></span>**7.10.1 Background & Rationale**

109 of 342 Document ID 34: AUTOSAR\_SWS\_OS

Requirements SWS\_Os\_00833 and SWS\_Os\_00834 ensure that OS and IOC can be generated independently from each other but linked together while building the

Software Clusters use different IOC configurations, as a consequence the OS code

To ensure compatibility between IOC and OS code, there is still a dependency in that it is necessary to use the same OS configuration for the generation of the different IOC code Instances. Furthermore, the OS and IOC code should be generated from

**[SWS\_Os\_00671]** ⌈The IOC implementation shall be part of the Operating System

Intra OS-Application communication: Always handled within the RTE

**IOC mode:** This is the mode where the OS generator is invoked with a configuration

**OS mode:** This is the mode where the OS generator is invoked with a configuration

**Default mode:** This is the current behavior where the IOC code is generated along

**[SWS\_Os\_00831]** DRAFT ⌈ The OS Generator shall provide configuration parameters allowing IOC communication code ("IOC mode") to be generated

SWS\_Os\_00831 means that the OS Generator shall be able to produce only OS

**[SWS\_Os\_00832]** DRAFT ⌈ The Operating System in the Host Software Cluster shall be able to handle multiple IOC code Instances related to different Software

**[SWS\_Os\_00833]** DRAFT ⌈ When the OS generator is invoked in "OS mode" it shall only generate the OS code. Thereby the OS code shall not include any code that depends on a specific IOC configuration, because different Clusters will use different

Please note that it is mandatory to use the same OS configuration for the generation of the different IOC instances to ensure compatibility between the IOC and OS code.

**[SWS\_Os\_00834]** DRAFT ⌈ When the OS generator is invoked in "IOC mode" it shall only generate the IOC code. Thereby the name of the C module containing the generated IOC code shall be Ioc.c and the name of the header file containing the

Inter ECU communication: Already available via well-defined interfaces to the

shall not include any code depending on a specific IOC configuration.

an OS Generator coming from the same vendor.

communication stack (COM) ⌋ (SRS\_Os\_80020)

parameter to generate the IOC code only.

parameter to generate the OS code only.

code or only IOC code in a single invocation.

Clusters.⌋(SRS\_Os\_80020)

ECU instance /Machine. ()

with OS code.

The IOC is a third type of communication, in addition to

separately from OS code (("OS mode").⌋(SRS\_Os\_80020)

IOC configurations with the same OS code.⌋(SRS\_Os\_80020)

generated IOC APIs shall be Ioc.h.⌋(SRS\_Os\_80020)

110 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00835]** DRAFT ⌈ If the IOC is configured, there shall be a function IocInit responsible for the initialization of the data structures of the IOC.⌋(SRS\_Os\_80020)

Memory protection boundaries are a characteristic of OS-Applications and special communication mechanisms are needed to cross them. Multi-Core systems may also

All AUTOSAR software, both BSW and software components, must belong to an OS-Application (s. [7.9.3\)](#page-83-0), but not necessarily to the same one. It is expected that the BSW will be trusted code, but it shall be defined as one or more OS-Applications.

The IOC provides communication services between OS-Applications and in particular over core boundaries in Multi-Core systems. Because the cross-core communication

need additional measures to make communication between cores safe.

is always an inter-OS-Application communication, the two mechanisms are

cross core communication, however.

distributed over several cores.

<span id="page-109-0"></span>**7.10.2 IOC - General purpose**

mechanisms.

Software Cluster.

(or server) side.

combined. An inter OS-Application communication may not necessarily require a

Components and their runnable entities are distributed to two or more cores to increase system performance. Meeting timing constraints is expected to become more difficult, when runnables which have been designed to run on a single core are

In systems with only one core, the IOC can be omitted completely, if just one OS-

The IOC does not provide standardized support for measurement of IOC channels.

The IOC provides communication services which can be accessed by clients which need to communicate across OS-Application boundaries on the same ECU or

communication must be routed through the RTE on sender (or client) and on receiver

generated IOC Configuration Description as specified and specific callback functions if necessary. Only sender/receiver communication is supported however by the IOC.

Software Components and/or BSW modules located in the same OS-Application (and hence on the same core) should not communicate by invoking IOC services. This would be less efficient than communication via RTE only. However, in case of

Application is available, or if no OS-Application uses memory protection

The RTE uses IOC services to communicate across such boundaries. All

Direct access to IOC services by clients other than the RTE is currently not supported, but possible, if the client (e.g. a CDD) provides a hand written or

Communication between OS-Applications is expected to be more frequent than inter ECU communication. This would be the case when existing; closely related Software

111 of 342 Document ID 34: AUTOSAR\_SWS\_OS

The IOC provides both, unqueued (Last-is-Best, data semantics) or queued (First-In-First-Out, event semantics) communication operations. If present, the IOC internal

IOC supported N:1 communication, if not all of the senders and the receiver are in

To keep the RTE as hardware independent as possible, all inter OS-Application and

encapsulated in the IOC. The IOC internal functionality is dependent on hardware

The IOC has to guarantee data consistency in inter OS-Application and inter core

- In queued communication the sequential order of communication operations shall remain unchanged. In the N:1 communication case, the order of the messages from the different sources is a property of the

- The content of all data sent in one communication operation shall remain unchanged, i.e. each communication operation shall be treated as atomic

- The lock mechanism (interrupt locks; spinlocks; lock free implementation; ...) which is used by the IOC to guarantee the data consistency is not

The IOC provides sender-receiver (signal passing) communication only. The RTE (or

The IOC allows the transfer of one data item per atomic communication operation. A

memory block, however. This way the data item can be transmitted in one piece. The IOC does not need to know the internal data structure. The basic memory address and length (which can be calculated from the type of the data item) is sufficient. The

adapted BSW modules in a future release of this specification) translates Client-

1:1, N:1 and N:M (unqueued only) communication are supported by the IOC.

data item can either be a value for atomic basic data types or a reference for complex data structures. The data structure must be implemented as a single

Transferring more than one data item in one operation is also supported for 1:1 communication only. In this case several types and memory addresses have to be used by the IOC function. The advantage compared to sequential IOC calls is that mechanisms to open memory protection boundaries and to notify the receiver have to be executed just once. Additionally, all data items are guaranteed to be consistent,

IOC does, e.g., not support a conversion of endianness between cores.

because they are transferred in one atomic operation.

queue has a configurable length.

Server invocations and response transmissions into Sender-Receiver

inter core communication mechanisms and implementation variants are

architecture properties, in particular on the memory architecture.

(Multi-Core systems) communication, this means in particular:

the same OS-Application the IOC must be used.

implementation.

operation.

<span id="page-110-0"></span>**7.10.3 IOC functionality**

communication.

standardized.

**7.10.3.1Communication**

112 of 342 Document ID 34: AUTOSAR\_SWS\_OS

Each atomic communication operation gets specified individually by its own

description block in a Configuration Description with regard to sender, receiver, data

The IOC optionally notifies the receiver as soon as the transferred data is available for access on the receiver side, by calling a configured callback function which gets

A possible implementation is to trigger an interrupt (Cat. 2) mechanism to invoke the callback function from the ISR on receiver side, or to use a microcontroller supplied trap. The callback function shall be efficient and compact, because it is called from

In certain cases, it might not be necessary to trigger an ISR to notify the receiver. The IOC generator can then select the appropriate IOC internal notification method based on the hardware architecture and other constraints. This might be more efficient than an ISR for communication between OsApplications on the same core.

The notification might be handled completely by the client of the IOC, e.g. when the RTE calls the IOC send function, and then notifies the receiver side RTE that new data are available from the IOC. In this case, the IOC is not affected at all by the

In case such alternative solutions prove to be more efficient, the IOC internal

The interface between RTE and IOC shall be similar to the interface between Software Components and the RTE, i.e. by generating specific interfaces for each

This supports optimization methods (like function inlining or replacing function calls by macros) much better than standardized interfaces. Most of the optimization can be performed offline at code generation time instead of consuming valuable real-time

There is a unique set of IOC service APIs (at least to send and receive data) for each data communication specified in the IOC Configuration Description. Each service API gets generated and can be identified by a unique Id for each data communication. In

The same IOC service API and hence the same 1:1 communication can get used by more than one runnable inside the same SWC both on sender and on receiver side. However, the IOC functions are not reentrant, because otherwise e.g. spinlock errors could occur in case the IOC uses spinlocks in Multi-Core systems. The same IOC API must therefore only be called sequentially. This is no problem, if all runnable

<span id="page-111-0"></span>notification might get removed in future AUTOSAR releases.

communication operation instead of providing a generic API.

case of N:1 communication, each sender must use its own API.

type(s), notification, and queuing.

**7.10.3.2Notification**

within the ISR.

**7.10.4 IOC interface**

resources.

provided by the user of the communication.

details of the notification mechanism.

113 of 342 Document ID 34: AUTOSAR\_SWS\_OS

entities are scheduled within the same TASK, otherwise the caller is responsible to guarantee that the same IOC API is not called again before it returns from a different

Software Components may access the IOC only via RTE. Only the RTE decides which communication services to use to support the communication needs of

Direct access to IOC services by BSW modules is not supported, but allowed for CDDs and other modules, if unavoidable. The clients have to provides a hand written or generated IOC Configuration Description as specified. In case of notification of the receiver, a specific callback function has to be specified and provided by the client.

The IOC may enter the privileged mode to cross the protection boundaries between OS-Applications. The IOC therefore has to be part of the OS. Note that functionality that is placed in the kernel context might be non-interruptible by TASKs or ISR2. The

The IOC send service writes data into a buffer located in a memory area which is

implementation example using shared memory). Depending on the hardware architecture and other constraints, different implementation options might be available within the IOC. These options shall be transparent to the client (RTE),

The IOC ensures data consistency, i.e. there is a protection against concurrent access to the same data from all senders and the receiver for protection against inconsistent behavior and data corruption. The implementation can be hardware

In systems with shared memory, there can be a specific communication buffer for each data item in a memory section which is shared between the sending and

If an IOC communication with event semantics (queued) is configured the length of

Data element specific interfaces between RTE and IOC require extensive code generation. Instead of generating the IOC together with the RTE, a sequential code generation process is used, to separate generic RTE code generation and hardware dependent IOC code generation as much as possible. The following steps shall be

<span id="page-112-0"></span>Only sender/receiver communication is supported however by the IOC.

This section gives some hints on possible IOC implementation options.

shared with the receiving communication partners (This is one possible

functionality can be interrupted by Cat1 ISRs, however.

invocation.

however.

dependent.

performed:

receiving OS-Applications.

<span id="page-112-1"></span>the queue shall be defined.

**7.10.6 IOC configuration and generation**

Software Components.

**7.10.5 IOC internal structure**

- Step 1: Specify all information about the allocation of Software Components to OS-Applications and cores in the ECU Configuration

- Step 2: Generate the RTE. The RTE generator creates data element specific IOC services calls and the corresponding IOC Configuration Description blocks (XML format) to specify the communication relations for

- Step 3: Generate the IOC code, according to the IOC Configuration Description (Step 2) while considering the hardware description files. Additionally, generate a header file (Ioc.h) for inclusion in RTE.c to provide

Each atomic communication has to be specified in the IOC Configuration Description in a standardized XML format. There is one description block per communication

- Name of callback function on receiver side in case of notification. - Whether communication is queued or unqueued (last is best)

For each inter-OS-Application communication, the RTE generator creates one or more calls to an IOC function to send or receive data, and adds a corresponding

There are possibly multiple sources which contribute to the IOC configuration (e.g., RTE, CDD). The main input will come from the RTE generator. Other sources for the IOC Configuration Description (not supported in this specification revision) might be BSW module configuration tools or non-AUTOSAR components, which are allowed

In ECUs or Software Clusters with only one OS-Application, the IOC Configuration

**[SWS\_Os\_00824]**⌈ All the data allocated by the OS for the IOC communication

shall be wrapped with the memory allocation keywords mechanism

- In case of queued communication: Length of the queue

description block to the IOC Configuration Description.

Description file.

each data element.

operation specifying:

- Unique identifier - Data type(s)

- Sender properties - Receiver properties

For details see Chapter [10.3](#page-279-0)

to use BSW services.

Description can be omitted.

#include "Os\_MemMap.h"

#include "Os\_MemMap.h"

<IOC buffers>

#define OS\_<IE>\_START\_SEC\_<sadm>

#define OS\_<IE>\_STOP\_SEC\_<sadm>

definitions, function prototypes and macros.

114 of 342 Document ID 34: AUTOSAR\_SWS\_OS

where <IE> is the shortName of the sending OsApplication configured in OsIocSendingOsApplicationRef of the respective OsIocCommunication channel, and <sadm> is the shortName of the referred swAddrMethod, if

115 of 342 Document ID 34: AUTOSAR\_SWS\_OS

configured in OsMemoryMappingCodeLocationRef of the respective OsIocDataProperties within the OsIocCommunication channel. If the

an appropriate swAddrMethod. ⌋ ()

<span id="page-114-0"></span>**7.10.7 IOC integration examples**

**notification**

transfer the data from core 0 to core 1.

IocSend\_<Id> (<data>)

RTE (see [Figure 10\)](#page-115-0).

On the sending side, the

call is mapped to an

call.

located on different cores of a Multi-Core system.

OsMemoryMappingCodeLocationRef is not defined the OS is permitted to select

This section describes two typical use cases that show how the IOC can support communication between OS-Applications. In both examples the OS-Applications are

One Software Component sends data items in "EVENT" semantics (queued) to another Software Component located on a different core. A runnable entity on the receiver side is invoked periodically (e.g. by an ALARM) and receives the data via

Because the communication crosses core boundaries, the RTE invokes the IOC to

Rte\_Send\_<port>\_<item> (..., <data>)

**7.10.7.1Example 1 - 1:1 sender/receiver communication without** 

**RTE RTE**

IocReceive\_<ID>

IocReceive\_<ID>

2

Software Component

RE

2

2

Part of Task 2

Software Component

RE

IocSend\_<ID>

1

call is mapped to an

116 of 342 Document ID 34: AUTOSAR\_SWS\_OS

One Software Component invokes a service operation that is provided by another Software Component located on a different core. A runnable entity on the receiver

**7.10.7.2Example 2 - N:1 client/server communication with receiver** 

**IOC**

**OS**

Buffer

**Figure 10: IOC without notification**

<span id="page-115-0"></span>In this example, the IocSend service writes the data into a buffer, located in a shared

call to read data from the IOC internal queue. An additional queue within the RTE is

The IOC generator generates all the send and receive functions. The functions might

On the receiving side, the receiving runnable gets invoked periodically. The

This kind of port to port communication without notification is suitable for:

1

memory area which can get read by the receiver via the IOC.

IocReceive\_<Id> (<data>)

be defined as macros for optimization purposes.

- Sender/receiver communication - Queued or unqueued communication

**notification by RTE**

side is activated to calculate the result (see **[Figure 11](#page-116-0)**).

not necessary for 1:1 communication.

- 1:1 communication.

Rte\_Receive\_<port>\_<item> (..., <data>)

IocSend\_<ID>

Core 0

1 2

Rte\_Send\_... Rte\_Send\_... Rte\_Receive\_... Rte\_Receive\_...

AUTOSAR CP R20-11

Core 1

SW-C Function or macro Function call

> Buffering mechanism

Data flow

117 of 342 Document ID 34: AUTOSAR\_SWS\_OS

The RTE realizes the service on client side by mapping the client/server call to a

call to transmit the parameters over the IOC to the core hosting the server runnable.

Core 0

Task aktivation

**OS**

**IOC**

Buffer

**Figure 11:** IOC with notification by RTE

<span id="page-116-0"></span>After writing the data into the IOC internal queue buffer, the Rte\_Call function uses an OS call to notify the receiver by activating the server TASK on the receiving core. This TASK is provided by the RTE. This TASK body is responsible for reading the data from the IOC buffer by calling IocReceive function and for forwarding the data to

IocReceive and server runnable calls might be repeated several times to empty the

The result of the service on Core 1 is transferred back to the client on Core 0 in a similar way. The communication path of the result is not displayed in **[Figure 11](#page-116-0)**.

This kind of port to port communication with notification by the RTE is suitable for:

- Sender/receiver communication with notification

the server runnable. Depending on the return value of the IOC function, the

**RTE RTE**

IocReceive\_<ID>

IocReceive\_<ID>

RE(...<data>)

2

Software Component

RE

2

2

2

Part of Task 2

Stack

sender/receiver communication. Because the communication crosses core boundaries, the RTE uses the IOC to transfer the data from Core 0 to Core 1.

Rte\_Call\_<port>\_<op> (..., <data>)

IocSend\_<Id> (<data>)

IocSend\_<ID>

1

Rte\_Call\_...

On the sending side, the

Software Component

RE

IocSend\_<ID>

IOC internal queued buffer (if specified).

call is mapped to a

1

1

Rte\_Call\_...

AUTOSAR CP R20-11

Core 1

SW-C Function or macro Function call

> Buffering mechanism

Data flow

Notification

- Client/server communication. In this case the RTE has to provide services to map the server call into 1:1 sender/receiver communication for the server call and another sender/receiver communication to return the result

- 1:1 communication, if the receiver does not poll for data periodically (In this

case, the solution in example 1 might have been more suitable)

Some features are not supported by the first release of this specification, but might

 In the future, the IOC will handle direct and efficient communication among BSW modules or between BSW modules and Software Components (via the RTE) located in different OS applications. Additional support of direct access

Other notification options (like activation of a specified TASK on receiver side)

to the client

<span id="page-117-0"></span>**7.10.8 Future extensions**

get added in a later release:

<span id="page-117-1"></span>**7.11System Scalability** 

<span id="page-117-2"></span>**7.11.1 Background & Rationale**

the following scalability classes

**Feature**

OSEK OS (all

conformance classes)

- N:1 communication.

- Queued or unqueued communication

from BSW modules to IOC services will be added.

**Described in Section**

might be added later to the IOC.

118 of 342 Document ID 34: AUTOSAR\_SWS\_OS

[7.1](#page-36-1)

**Scalability Class 1** 

**Scalability Class 2**

**Scalability Class 3**

**Scalability Class 4**

**Hardware requirements**

In order to customize the operating system to the needs of the user and to take full advantage of the processor features the operating system can be scaled according to

interrupt

119 of 342 Document ID 34: AUTOSAR\_SWS\_OS

Counter Interface [8.4.17](#page-167-0)

Schedule Tables [7.3](#page-39-1) Stack Monitoring [7.5](#page-56-0) ProtectionHook [7.8](#page-78-0)

[8.4.19](#page-169-0)

[7.7.4](#page-76-0)

Minimum number of Schedule

Minimum number of software

System software specification. ⌋ (SRS\_Os\_11012, SRS\_Os\_11016)

Minimum number of OS-Applications supported

OS-Applications [7.6,](#page-56-3) [7.12](#page-120-3) Service Protection [7.7.3](#page-70-0)

[7.4](#page-47-0) Global time source

**Scalability Class 1** 

**Scalability Class 2**

2 8 2 8

0 0 2 2

8 8 8 8

**Scalability Class 3**

**Scalability Class 4**

MPU

Timing Protection [7.7.2](#page-64-0) Timer(s) with high priority

<span id="page-118-1"></span>CallTrustedFunction [7.7.5](#page-77-0) (Non-)privileged Modes

**Tab. 4: Scalability classes**

**Tab. 5: Minimum requirements of scalability classes**

**[SWS\_Os\_00240]** ⌈If an implementation of a lower scalability class supports features of higher classes then the interfaces for the features must comply with this Operating

**[SWS\_Os\_00241]** ⌈The Operating System module shall support the features according to the configured scalability class. (See **[Tab. 4](#page-118-1)**) ⌋ (SRS\_Os\_11012,

SWFRT Interface [8.4.18,](#page-168-0)

Memory Protection [7.7.1,](#page-61-1)

**Feature**

<span id="page-118-0"></span>**7.11.2 Requirements**

SRS\_Os\_11016)

Tables supported

Counters supported

Global Time

/Synchronization Support

120 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00327]** ⌈The Operating System module shall always use extended status

in Scalability Class 3 and 4. ⌋ ( )

121 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00225]** ⌈The Operating System module shall execute an applicationspecific shutdown hook with the access rights of the associated OS-Application. ⌋ ( )

Hook routines as defined in OSEK OS run at the level of the Operating System module and therefore can only belong to the trusted environment. Furthermore, these hook routines are global to the system (system-specific) and will probably be

In AUTOSAR however, each OS-Application may have the need to execute application specific code e.g. initialize some hardware in its own additional (application-specific) startup hook. These are called application specific hook routines. In general the application specific hooks have the same properties as the hook routines described in the OSEK OS specification. Differences are described

**[SWS\_Os\_00439]** ⌈The Operating System module shall provide the OSEK error macros (OSError…()) to all configured error hooks AND there shall be two (like in

**[SWS\_Os\_00060]** ⌈If an application-specific startup hook is configured for an OS-Application <App>, the Operating System module shall call StartupHook\_<App> on

**[SWS\_Os\_00226]** ⌈The Operating System module shall execute an application-

<span id="page-120-4"></span>**[SWS\_Os\_00236]** ⌈If both a system-specific and one (or more) application specific startup hook(s) are configured, the Operating System module shall call the system-

**[SWS\_Os\_00112]** ⌈If an application-specific shutdown hook is configured for an OS-Application <App>, the Operating System module shall call ShutdownHook\_<App> on

specific startup hook with the access rights of the associated OS-Application. ⌋ ( )

specific startup hook before the application-specific startup hook(s). ⌋ ( )

OIL) global configuration parameters to switch these macros on or off. ⌋ ( )

<span id="page-120-3"></span><span id="page-120-0"></span>**7.12 Hook Functions**

<span id="page-120-1"></span>**7.12.1 Background & Rationale**

supplied by the ECU integrator.

below.

<span id="page-120-2"></span>**7.12.2 Requirements**

startup of the Operating System module. ⌋ ( )

StartupHook

ShutdownHook

shutdown of the OS. ⌋ ( )

122 of 342 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-121-3"></span>**[SWS\_Os\_00237]** ⌈If both a system-specific and one (or more) application specific shutdown hook(s) are configured, the Operating System module shall call the system-specific shutdown hook after the application-specific shutdown hook(s). ⌋ ( )

<span id="page-121-2"></span>**[SWS\_Os\_00246]** ⌈When an error occurs AND an application-specific error hook is configured for the faulty OS-Application <App>, the Operating System module shall call that application-specific error hook ErrorHook\_<App> after the system specific

**[SWS\_Os\_00085]** ⌈The Operating System module shall execute an application-

On some MCU architectures, there are memory mapped hardware registers (peripheral area), which are only accessible in specific modes (e.g. in privileged mode). As long as a Tasks/ISRs is running with full hardware access they can directly access these registers. If memory protection is used by the Operating System, Task/ISRs of non-trusted Os-Applications cannot access such registers directly because this would be recognized as a memory violation by the Operating

To allow access to such registers even from non-trusted applications the Operating

StatusType ReadPeripheral8 (AreaIdType Area, const uint8

StatusType ReadPeripheral16(AreaIdType Area, const uint16

StatusType ReadPeripheral32(AreaIdType Area, const uint32

StatusType WritePeripheral8 (AreaIdType Area, uint8 \*

StatusType WritePeripheral16(AreaIdType Area, uint16 \*

Systems offers the following APIs to read, write and modify registers:

\* Address, uint8 \* ReadValue)

\* Address, uint16 \* ReadValue)

\* Address, uint32 \* ReadValue)

Address, uint8 WriteValue)

Address, uint16 WriteValue)

specific error hook with the access rights of the associated OS-Application. ⌋ ( )

**[SWS\_Os\_00367]** ⌈Operating System module's services which do not return a StatusType - except ActivateTaskAsyn and SetEventAsyn - shall not raise the

error hook is called (if configured). ⌋ (SRS\_Os\_11013)

<span id="page-121-0"></span>**7.13Hardware peripheral access**

<span id="page-121-1"></span>**7.13.1 Background & Rationale**

Error Hook

error hook(s). ⌋ ( )

System.

StatusType WritePeripheral32(AreaIdType Area, uint32 \*

StatusType ModifyPeripheral8 (AreaIdType Area, uint8 \*

StatusType ModifyPeripheral16(AreaIdType Area, uint16 \*

StatusType ModifyPeripheral32(AreaIdType Area, uint32 \*

In order to control the access to the registers the access has to be configured for each OsApplication. By this the Os can check during run-time if a caller has sufficient

The Operating System shall only execute access to peripheral registers via APIs

1. parameter Address is in range of OsPeripheralAreaStartAddress and

3. the caller is configured to have sufficient rights

If the Operating System detects an error (see [SWS\_Os\_00806]) while executing a ReadPeripheralX, WritePeripheralX and ModifyPeripheralX the OS shall return the appropriate StatusType and call the ErrorHook(). Otherwise E\_OK shall be

Address, uint8 Clearmask, uint8 Setmask)

Address, uint16 Clearmask, uint16 Setmask)

Address, uint32 Clearmask, uint32 Setmask)

**[SWS\_Os\_00806]**⌈ Check access to peripheral registers

OsPeripheralAreaEndAddress

2. parameter Area is valid

returned.⌋ (SRS\_Os\_11005)

<span id="page-122-1"></span>**7.14Interrupt source API**

<span id="page-122-2"></span>**7.14.1 Background & Rationale**

control registers of category 2 ISRs.

different purposes:

ReadPeripheralX, WritePeripheralX and ModifyPeripheralX if :

(OsPeripheralAreaAccessingApplication).

**[SWS\_Os\_00807]**⌈ Error handling of peripheral access API

Address, uint32 WriteValue)

rights.

<span id="page-122-0"></span>**7.13.2 Requirements**

⌋ (SRS\_Os\_11005)

123 of 342 Document ID 34: AUTOSAR\_SWS\_OS

The pair of DisableInterruptSource/EnableInterruptSource may be used for two

The Operating System needs to guarantee the scheduling, wherefore it needs to be the only component which accesses the interrupt controller. Therefore it provides to other BSW/CDD components the interfaces DisableInterruptSource, EnableInterruptSource and ClearPendingInterrupt to give access to the interrupt

124 of 342 Document ID 34: AUTOSAR\_SWS\_OS

1. A specific interrupt should be masked for a short time (potentially to avoid data consistency problems). A masked request shall be served afterwards, once the

2. Interrupt requests of a specific source should be ignored for a specific time (potentially a longer time e.g. while the CAN driver sleeps). After enabling the source,

**[SWS\_Os\_00808]**⌈ The Operating System shall provide for each category 2 interrupt source (OsIsrCategory == CATEGORY\_2) the APIs DisableInterruptSource, EnableInterruptSource and ClearPendingInterrupt.

The Operating System shall return E\_OS\_NOFUNC (in EXTENDED status) in case DisableInterruptSource is called for an interrupt source which is already disabled or EnableInterruptSource is called for an interrupt source which is already enabled.

If the Operating System detects an error while executing a DisableInterruptSource, EnableInterruptSource and ClearPendingInterrupt the OS shall return the appropriate StatusType and call the ErrorHook(). Otherwise E\_OK shall be returned.

**[SWS\_Os\_00811]**⌈ A call of EnableInterruptSource shall enable the requested interrupt source by modifying the interrupt controller registers. Additionally it shall

**[SWS\_Os\_00812]**⌈ A call of DisableInterruptSource shall disable the requested

**[SWS\_Os\_00813]**⌈ A call of ClearPendingInterrupt shall clear the interrupt pending

**[SWS\_Os\_00814]**⌈ Clearing of pending interrupts shall be restricted to clearing the

interrupt source by modifying the interrupt controller registers.⌋ (SRS\_Os\_11011)

flag by modifying the respective interrupt controller registers.⌋ (SRS\_Os\_11011)

DisableInterruptSource/EnableInterruptSource does not support nested calls.

**[SWS\_Os\_00809]**⌈ Nested calls of interrupt source control API

**[SWS\_Os\_00810]**⌈ Error handling of interrupt source control API

clear the interrupt pending flag.⌋ (SRS\_Os\_11011)

pending flag in the interrupt controller.⌋ (SRS\_Os\_11011)

interrupt source gets enabled again.

<span id="page-123-0"></span>**7.14.2 Requirements**

⌋ (SRS\_Os\_11011)

⌋ (SRS\_Os\_11011)

⌋ (SRS\_Os\_11011)

only new requests should be considered.

125 of 342 Document ID 34: AUTOSAR\_SWS\_OS

EXCEPTION

DEADLOCK

Note: This does not necessarily guarantee that the interrupt request is cleared successfully, i.e. the ISR may still be serviced afterwards. (This may happen due to racing conditions or as the request needs to be cleared in the requesting hardware

AUTOSAR BSW modules normally report their errors to Det (development errors) or Dem (production errors). The OS handles errors differently (see also [\[16\]\)](#page-19-4) and does not report its errors to Dem/Det. If a reporting of errors to Dem/Det is needed the

The following table contains all error codes which might be reported from the OS

MEMORY

DEADLOCK

LOCKED

*Type of error Related error code Error value*

to a service. E\_OS\_ILLEGAL\_ADDRESS Assigned by

by the OS E\_OS\_STACKFAULT Assigned by

Core is not available E\_OS\_CORE Assigned by

Task() or ChainTask() call. E\_OS\_MISSINGEND Assigned by

De-scheduling with occupied spinlock E\_OS\_SPINLOCK Assigned by

A null pointer was given as argument E\_OS\_PARAM\_POINTER Assigned by

Service cannot be called. E\_OS\_SERVICEID Assigned by

execution time budget E\_OS\_PROTECTION\_TIME Assigned by

unit also.)

<span id="page-124-0"></span>**7.15Error classification**

**[SWS\_Os\_91025]**⌈

user can perform these actions in the ErrorHook().

A memory access violation occurred E\_OS\_PROTECTION\_

Potential deadlock due to wrong nesting E\_OS\_NESTING\_

A Task/Category 2 ISR blocks for too long E\_OS\_PROTECTION\_

A trap occurred E\_OS\_PROTECTION\_

Deadlock situation due to interference E\_OS\_INTERFERENCE\_

(besides those already defined in [\[16\]\)](#page-19-4)

An invalid address is given as a parameter

A stack fault detected via stack monitoring

Tasks terminates without a Terminate

A Task or Category 2 ISR exceeds its

AUTOSAR CP R20-11

implementation

implementation

implementation

implementation

implementation

implementation

implementation

Assigned by implementation

Assigned by implementation

implementation

Assigned by implementation

Assigned by implementation

Assigned by implementation

126 of 342 Document ID 34: AUTOSAR\_SWS\_OS

A service of the OS is called inside an

A Task/Category 2 ISR arrives before its

<span id="page-125-0"></span>**7.16ARTI Debug Information**

timeframe has expired

(SRS\_Os\_12003)

<span id="page-125-1"></span>**7.16.1 OS ARTI Objects**

value.

ArtiOs

 ArtiHwCore ArtiOsAlarm ArtiOsContext

ArtiOsIsr

ArtiOsResource

ArtiOsStack

ArtiOsMessageContainer

⌋()

interrupt disable/enable pair. E\_OS\_DISABLEDINT Assigned by

ARRIVAL

**[SWS\_Os\_00829]** ARTI module description file shall support all ORTI containers.

The ARTI Debug Information intends to enable the attached tool to evaluate and display information about the operating system, its state, its performance, the

Additionally the ARTI Debug Information contains dynamic information as a set of attributes that are represented by formulas to access corresponding dynamic values.

It describes a set of attributes for system objects and a method for interpreting the data obtained. The types defined in the section are specified to allow the debugger to determine the target memory access method as well as the best way of displaying the retrieved data. In most cases the information that the user will require to see is a textual description of an attribute rather than the actual value read from the variable.

An example of this is as follows; when a user requests the current state of a task he will expect to see something like RUNNING, WAITING, READY or SUSPENDED,

information internally. For this reason a mapping is specified, which allows a kernel manufacturer to describe how an internal OS value must be mapped to a descriptive

instead of the actual numeric value that is used by the OS to represent this

Formulas for dynamic data access are comprised of constants, operations, and symbolic names within the target file. To obtain internal values of the required OS

different task states, the different operating system objects etc.

objects, the debug tool can then evaluate the given formula.

E\_OS\_PROTECTION\_

AUTOSAR CP R20-11

implementation

Assigned by implementation

127 of 342 Document ID 34: AUTOSAR\_SWS\_OS

o AR\_CP\_OS\_PROTECTIONHOOK calls ProtectionHook()

\_instanceName Short name of the OS instance as defined in the ARXML.

These objects are declared in Arti containers with definitions named "\*Class". The instances of these objects are placed in the same Arti container with definitions

The OS shall incorporate special macros that can be used by an ARTI trace tool to

The hooks for an AUTOSAR CP OS do follow the general structure of ARTI macros:

Here is a possible implementation of the generic ARTI\_TRACE macro as it could be

ARTI\_TRACE ## \_ ## \_className ## \_ ## \_eventName ## \_ ## \_instanceName

Such an implementation will generate one hook for all the possible combinations of

\_contextName Token, literal text, name of the context. One of the following:

o NOSUSP indicating that the hook gets called in a context where

o SPRVSR indicating that the called hook may disable interrupts

o USER indicating the called hook cannot disable interrupts

\_className Token, literal text, name of the class of macros. Predefined

o AR\_CP\_OS\_APPLICATION starts and stops the application

o AR\_CP\_OS\_CAT2ISR dispatches CAT2 interrupts o AR\_CP\_OS\_SERVICECALLS calls service routines

\_className, \_eventName and \_contextName and pass only parameters

ARTI\_TRACE(\_contextName, \_className, \_instanceName, instanceParameter,

Some of the parameters are using literal text (Token) rather than a symbolic identifier. This allows a macro definition concatenating these parameters to more specific macros. Passing and evaluating all parameters at run-time would be very

defined by a ARTI trace tool vendor to match the interface of his trace tool:

#define ARTI\_TRACE(\_contextName, \_className, \_instanceName,

## \_ ## \_contextName ( (instanceParameter), (eventParameter) )

ArtiOsTask

named "\*Instance".

<span id="page-126-0"></span>**7.17 ARTI Hook Macros**

\_eventName, eventParameter);

insert tracing functionality of any kind.

costly especially by means of run-time consumption.

instanceParameter, \_eventName, eventParameter) \

The parameters' meanings are described in the following.

o AR\_CP\_OS\_TASK schedules tasks

o AR\_CP\_OS\_SPINLOCK calls spinlocks

instance\_id and event\_value at run-time.

interrupts are disabled

classes for an AUTOSAR OS are:

instanceParameter Index [uint32] 0..4294967295 of the CPU core as seen by

consecutively. This might be equal to the index of the physical core, but

\_eventName Token, literal text, name of the event as defined for a particular

eventParameter A [uint32] 0..4294967295 value as an argument to an event.

Therefore all ARTI macros for an AUTOSAR OS do compile the following template:

ARTI\_TRACE( NOSUSP, AR\_CP\_OS\_TASK, OS1, (uint32)GetCoreID(),

ARTI\_TRACE(\_contextName, <AR OS Class Name>, <OS Short Name>, <Core Index>,

ARTI\_TRACE\_NOSUSP\_AR\_CP\_OS\_TASK\_OS1\_OsTask\_Activation( (uint32)GetCoreID(),

The class AR\_CP\_OS\_APPLICATION contains events allowing the tracing of OS

The states used by ARTI are based on the states of OS-Applications, see figure 7.13

the OS (<Core Index>). Should always start with 0 and count up

doesn't have to be.

<Event Name>, <Event Parameter>)

Example of preprocessed output:

OsTask\_Activation, (uint32)GetTaskID() );

<span id="page-127-0"></span>**7.17.1 Class AR\_CP\_OS\_APPLICATION**

applications as defined for the AUTOSAR Classic Platform.

in chapter [Background & Rationale7.6.1](#page-57-0) for details.

Name Transition Event Name

Start Initial -> Accessible OsApplication\_Start Restart Accessible -> Restarting OsApplication\_Restart

AllowAccess Restarting -> Accessible OsApplication\_AllowAccess Terminate Accessible -> Terminated OsApplication\_Terminate

Name>, <Core ID>, <Event Name>, <Application ID>)

ARTI macros of the class AR\_CP\_OS\_APPLICATION do compile the following

ARTI\_TRACE(\_contextName, AR\_CP\_OS\_APPLICATION, <OS Short

Accessible APPLICATION\_ACCESSIBLE Restarting APPLICATION\_RESTARTING Terminated APPLICATION\_TERMINATED

Example of hook call in OS:

(uint32)GetTaskID() );

States used by ARTI:

Transitions used by ARTI:

ARTI OS Initial -

template:

class.

128 of 342 Document ID 34: AUTOSAR\_SWS\_OS

129 of 342 Document ID 34: AUTOSAR\_SWS\_OS

The <Core ID> for any event shall represent the core id where the corresponding

ARTI needs to trace all task states and all state transitions within the OS. For some

terminated), the simple "ready" state of the OS is not enough. Tools evaluating the

AR\_CP\_OS\_TASK refers to this state model, knowing that tools need to postprocess the event flow to get all relevant information. However, if an OS implementation can provide a more detailed state diagram, ARTI allows to define more events that won't need postprocessing and allow earlier synchronization of the trace if it is truncated

"AR\_CP\_OSARTI\_TASK". If possible, the second state machine is to be preferred.

The class AR\_CP\_OS\_TASK contains events allowing the tracing of OS tasks as

The following state diagram shows the states and transitions as defined by the OS:

<span id="page-128-0"></span>The <Application ID> shall be a numeric identifier of the OS Application.

timing parameters (e.g. the "runtime" of a task, which goes from started to

(limited trace buffers). This state diagram is then handled with the class

timings need to reconstruct a more complex state diagram by calculating the transitions from history. To be compatible to the pure OS state diagram,

The <Event Name> should follow the transition table above.

application is running on.

**AR\_CP\_OS\_TASK**

Transitions used by ARTI:

Name Transition Event Name

Activate Suspended -> Ready OsTask\_Activate Start Ready -> Running OsTask\_Start Preempt Running -> Ready OsTask\_Preempt

defined for the AUTOSAR Classic Platform.

**7.17.2 Class AR\_CP\_OS\_TASK**

130 of 342 Document ID 34: AUTOSAR\_SWS\_OS

Wait Running -> Waiting OsTask\_Wait Release Waiting -> Ready OsTask\_Release Terminate Running -> Suspended OsTask\_Terminate

The class AR\_CP\_OSARTI\_TASK contains events allowing the tracing of OS tasks

The following states diagram shows the state machine as used by ARTI:

**AR\_CP\_OSARTI\_TASK**

States used by ARTI:

Activated READY

Preempted READY

Released READY

Waiting WAITING

Running RUNNING

Suspended SUSPENDED

ARTI OS

with an enhanced state model.

131 of 342 Document ID 34: AUTOSAR\_SWS\_OS

Transitions used by ARTI:

compile the following templates:

<span id="page-130-0"></span>**7.17.3 Class AR\_CP\_OS\_CAT2ISR**

<Event Name>, <Task ID>)

Name>, <Task ID>)

task is scheduled on.

be preferred.

Name Transition Event Name

Start Activated -> Running OsTask\_Start

Activate Suspended -> Activated OsTask\_Activate

Preempt Running -> Preempted OsTask\_Preempt

Resume Preempted -> Running OsTask\_Resume

Release Waiting -> Released OsTask\_Release

Continue Released -> Running OsTask\_Continue

Terminate Running -> Suspended OsTask\_Terminate

The <Event Name> should follow the transition table above.

The <Task ID> shall be a numeric identifier of the OS Task.

ARTI macros of the classes AR\_CP\_OS\_TASK and AR\_CP\_OSARTI\_TASK do

ARTI\_TRACE(\_contextName, AR\_CP\_OSARTI\_TASK, <OS Short Name>, <Core ID>,

The <Core ID> for any event shall represent the core id where the corresponding

ARTI needs to trace all states of Cat2Isrs and all state transitions within the OS ("Cat2Isr" refers to a category 2 interrupt service routine). For some timing

diagram by calculating the transitions from history. To be compatible to the OS, AR\_CP\_OS\_CAT2ISR refers to this state model, knowing that tools need to postprocess the event flow to get all relevant information. However, if an OS implementation can provide a more detailed state diagram, ARTI allows to define more events that won't need postprocessing and allow earlier synchronization of the trace if it is truncated (limited trace buffers). This state diagram is then handled with the class "AR\_CP\_OSARTI\_CAT2ISR". If possible, the second state machine is to

parameters (e.g. the interrupt pending time), the simple Cat2Isr start/stop of the OS is not enough. Tools evaluating the timings need to reconstruct a more complex state

ARTI\_TRACE(\_contextName, AR\_CP\_OS\_TASK, <OS Short Name>, <Core ID>, <Event

Wait Running -> Waiting OsTask\_Wait

132 of 342 Document ID 34: AUTOSAR\_SWS\_OS

The class AR\_CP\_OS\_CAT2ISR contains events allowing the tracing of Cat2Isrs as

The following state diagram shows the states and transitions as defined by the OS:

The class AR\_CP\_OSARTI\_CAT2ISR contains events allowing the tracing of

The following state diagram shows the state machine as used by ARTI:

**AR\_CP\_OS\_CAT2ISR**

Transitions used by ARTI:

**AR\_CP\_OSARTI\_CAT2ISR**

States used by ARTI:

Inactive Inactive

ARTI OS

defined for the AUTOSAR Classic Platform.

Name Transition Event Name

Start Inactive -> Running OsCat2Isr\_Start

Stop Running -> Inactive OsCat2Isr\_Stop

Cat2Isrs with an enhanced state model.

133 of 342 Document ID 34: AUTOSAR\_SWS\_OS

ARTI macros of the classes AR\_CP\_OS\_CAT2ISR and AR\_CP\_OSARTI\_CAT2ISR

ARTI\_TRACE(\_contextName, AR\_CP\_OS\_CAT2ISR, <OS Short Name>, <Core Index>,

The class AR\_CP\_OS\_SERVICECALLS contains events allowing the tracing of OS

The events apply *only* to the entries and exits of the service calls, not to the objects

ARTI macros of the class AR\_CP\_OS\_SERVICECALLS do compile the following

ARTI\_TRACE(\_contextName, AR\_CP\_OS\_SERVICECALLS, <OS Short Name>, <Core

These hooks shall only be called, if the service call is called from an application context. It shall *not* be called, if the service call is used within the OS context.

ARTI\_TRACE(\_contextName, AR\_CP\_OSARTI\_CAT2ISR, <OS Short Name>, <Core

The <Core Index> for any event shall represent the core index where the

The <Event Name> should follow the transition table above.

service calls, both for entering and exiting the service call.

The <Cat2Isr Index> shall be a numeric identifier of the Cat2Isr.

Activated Inactive

Running Running

Preempted Running

Transitions used by ARTI:

Name Transition Event Name

Activate Inactive-> Activated OsCat2Isr\_Activate

Preempt Running -> Preempted OsCat2Isr\_Preempt

Resume Preempted -> Running OsCat2Isr\_Resume

Stop Running -> Inactive OsCat2Isr\_Stop

do compile the following template:

<Event Name>, <Cat2Isr Index>)

Index>, <Event Name>, <Cat2Isr Index>)

<span id="page-132-0"></span>**7.17.4 Class AR\_CP\_OS\_SERVICECALLS**

(and their states) handled by the service call.

Index>, <eventName>, <eventParameter>)

template:

corresponding Cat2Isr is scheduled on.

Start Activated -> Running OsCat2Isr\_Start

**on Return**

134 of 342 Document ID 34: AUTOSAR\_SWS\_OS

GetISRID AUTOSAR 0 (ISRType) returnValue CallTrustedFunction AUTOSAR FunctionIndex (StatusType) returnValue

GetApplicationID AUTOSAR 0 (ApplicationType) returnValue GetCurrentApplicationID AUTOSAR 0 (ApplicationType) returnValue

The <Core Index> for any event in the following table shall represent the core id

OsServiceCall\_ActivateTask\_Start rsp. OsServiceCall\_ActivateTask\_Return.

The <eventParamter> is an uint32 representation of either one of the function parameters or the return value. It depends on the service call and is listed in the

ActivateTask() is called, the event names on entry and exit are

**OS Service Call From eventParameter on** 

EnableAllInterrupts OSEK 0 0 DisableAllInterrupts OSEK 0 0 ResumeAllInterrupts OSEK 0 0 SuspendAllInterrupts OSEK 0 0 ResumeOSInterrupts OSEK 0 0 SuspendOSInterrupts OSEK 0 0

The <eventName> *is a string literal composed of a prefix "OsServiceCall"*, the service call name and "\_Start" or "\_Return" for the entry or exit of the service call. E.g. when

**Start**

ActivateTask OSEK TaskID (StatusType) returnValue TerminateTask OSEK TaskID (StatusType) returnValue ChainTask OSEK TaskID (StatusType) returnValue Schedule OSEK 0 (StatusType) returnValue GetTaskID OSEK 0 (TaskType) \*TaskID GetTaskState OSEK TaskID (TaskStateType) \*State

GetResource OSEK ResID (StatusType) returnValue ReleaseResource OSEK ResID (StatusType) returnValue SetEvent OSEK Mask (StatusType) returnValue ClearEvent OSEK Mask (StatusType) returnValue GetEvent OSEK TaskID (EventMaskType) \*Event WaitEvent OSEK Mask (StatusType) returnValue GetAlarmBase OSEK AlarmID (AlarmBaseType) \*Info

GetAlarm OSEK AlarmID (TickType) \*Tick

StartOS OSEK Mode *not applicable* ShutdownOS OSEK Error *not applicable*

ErrorHook OSEK Error 0 PreTaskHook OSEK 0 0 PostTaskHook OSEK 0 0 StartupHook OSEK 0 0 ShutdownHook OSEK Error 0

SetRelAlarm OSEK AlarmID (StatusType) returnValue SetAbsAlarm OSEK AlarmID (StatusType) returnValue CancelAlarm OSEK AlarmID (StatusType) returnValue GetActiveApplicationMode OSEK 0 (AppModeType) returnValue

where the corresponding service call is called.

following table:

\*ScheduleStatus

135 of 342 Document ID 34: AUTOSAR\_SWS\_OS

The class AR\_CP\_OS\_SPINLOCK contains events allowing the tracing of state

CheckISRMemoryAccess AUTOSAR ISRID (AccessType) returnValue CheckTaskMemoryAccess AUTOSAR TaskID (AccessType) returnValue

IncrementCounter AUTOSAR CounterID (StatusType) returnValue

GetElapsedValue AUTOSAR CounterID (TickType) \*ElapsedValue TerminateApplication AUTOSAR Application (StatusType) returnValue AllowAccess AUTOSAR 0 (StatusType) returnValue GetApplicationState AUTOSAR Application (ApplicationStateType) \*Value

TryToGetSpinlock AUTOSAR SpinlockId (TryToGetSpinlockType) \*Success

ControlIdle AUTOSAR IdleMode (StatusType) returnValue ReadPeripheral8 AUTOSAR Address (uint8) \*ReadValue ReadPeripheral16 AUTOSAR Address (uint16) \*ReadValue ReadPeripheral32 AUTOSAR Address (uint32) \*ReadValue WritePeripheral8 AUTOSAR Address (StatusType) returnValue WritePeripheral16 AUTOSAR Address (StatusType) returnValue WritePeripheral32 AUTOSAR Address (StatusType) returnValue ModifyPeripheral8 AUTOSAR Address (StatusType) returnValue ModifyPeripheral16 AUTOSAR Address (StatusType) returnValue ModifyPeripheral32 AUTOSAR Address (StatusType) returnValue EnableInterruptSource AUTOSAR ISRID (StatusType) returnValue DisableInterruptSource AUTOSAR ISRID (StatusType) returnValue ClearPendingInterrupt AUTOSAR ISRID (StatusType) returnValue

GetCounterValue AUTOSAR CounterID (TickType) \*Value

GetNumberOfActivatedCores AUTOSAR 0 (uint32) returnValue GetCoreID AUTOSAR 0 (CoreIdType) returnValue StartCore AUTOSAR CoreID (StatusType) \*Status StartNonAutosarCore AUTOSAR CoreID (StatusType) \*Status GetSpinlock AUTOSAR SpinlockId (StatusType) returnValue ReleaseSpinlock AUTOSAR SpinlockId (StatusType) returnValue

ShutdownAllCores AUTOSAR Error 0

ActivateTaskAsyn AUTOSAR id 0 SetEventAsyn AUTOSAR id 0

<span id="page-134-0"></span>**7.17.5 Class AR\_CP\_OS\_SPINLOCK**

changes of spinlocks.

CheckObjectAccess AUTOSAR ApplID (ObjectAccessType) returnValue CheckObjectOwnership AUTOSAR ObjectType (ApplicationType) returnValue StartScheduleTableRel AUTOSAR ScheduleTableID (StatusType) returnValue StartScheduleTableAbs AUTOSAR ScheduleTableID (StatusType) returnValue StopScheduleTable AUTOSAR ScheduleTableID (StatusType) returnValue NextScheduleTable AUTOSAR ScheduleTableID\_To (StatusType) returnValue StartScheduleTableSynchron AUTOSAR ScheduleTableID (StatusType) returnValue SyncScheduleTable AUTOSAR ScheduleTableID (StatusType) returnValue SetScheduletableAsync AUTOSAR ScheduleTableID (StatusType) returnValue GetScheduleTableStatus AUTOSAR ScheduleTableID (ScheduleTableStatusType)

136 of 342 Document ID 34: AUTOSAR\_SWS\_OS

These macros mark an event of an actual state change, not the OS service call. (E.g. getting a spinlock may happen later than requesting it; a request to release may not

ARTI macros of the class AR\_CP\_OS\_SPINLOCK do compile the following template:

ARTI\_TRACE(\_contextName, AR\_CP\_OS\_SPINLOCK, <OS Short Name>, <Core Index>,

The <Core Index> for any event in the following table shall represent the core id

Event description State transition \_eventName eventParameter

Locking Spinlock Released -> Locked OsSpinlock\_Locked SpinlockId Releasing Spinlock Locked -> Released OsSpinlock\_Released SpinlockId

The class AR\_CP\_OS\_PROTECTIONHOOK allows to trace the error handling

7.8.2. (see [SWS\_Os\_00506], [SWS\_Os\_00475], [SWS\_Os\_00243],

resulting in an OS protection hook call. The ARTI hook shall be called by the OS after the Returntype was checked according to the Requriements described in chapter

[SWS\_Os\_00244], [SWS\_Os\_00557]). The parameter of the ARTI hook shall reflect the action, which is taken by the OS, resulting from the return value of the protection

Using the ARTI protection hook makros helps to identify, the detection of Fatal Os errors, for example the termination of a task or OS Application resulting from an

\_eventName ProtectionHookStart / ProtectionHookReturn

The following events are part of the class AR\_CP\_OS\_SPINLOCK:

cause a release if it is already released.)

<\_eventName>, <eventParameter>)

hook.

forcible termination.

ARTI Hook Macros parameters:

instanceParameter CoreId

Example Hook Implementation

ProtectionHookStart, Fatalerror)

where the corresponding service call is called.

<span id="page-135-0"></span>**7.17.6 class AR\_CP\_OS\_PROTECTIONHOOK**

\_contextName NOSUSP, SPRVSR, USER

\_instanceName short name of the OS

\_className AR\_CP\_OS\_PROTECTIONHOOK

eventParameter Fatalerror / ReturnValue

ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_PROTECTIONHOOK, OsOs, CoreID(),

137 of 342 Document ID 34: AUTOSAR\_SWS\_OS

ARTI\_TRACE(NOSUSP, AR\_CP\_OS\_PROTECTIONHOOK, OsOs, CoreID(),

ProtectionHookReturn, ReturnValue)

138 of 342 Document ID 34: AUTOSAR\_SWS\_OS

This chapter contains the APIs offered by the operating system. Note that not all services are available in all scalability classes, and that the behavior of some services is extended for specific scalability classes. For example, API to relatively start a schedule table has an additional check if the schedule table allows implicit synchronization. This check is only performed in SC2 and SC4 where

<span id="page-137-0"></span>**8 API specification**

<span id="page-137-1"></span>**8.1 Constants**

**[SWS\_Os\_91007]**⌈

*Name* AppModeType

*Kind* Enumeration

*Available via* Os.h

**[SWS\_Os\_91002]**⌈

⌋()

⌋()

<span id="page-137-3"></span>**8.2 Macros**

synchronization of schedule tables is supported.

The following constants are available in a multi-core environment.

*Description* AppMode of the core shall be inherited from another core.

*Name* TotalNumberOfCores

*Description* The total number of cores

Additional constants are in section [7.15](#page-124-0) and [\[16\].](#page-19-4)

*Kind* Type

*Derived from* scalar

*Available via* Os.h

OSMEMORY\_IS\_READABLE(<AccessType>) OSMEMORY\_IS\_WRITEABLE(<AccessType>) OSMEMORY\_IS\_EXECUTABLE(<AccessType>) OSMEMORY\_IS\_STACKSPACE(<AccessType>)

*Range* DONOTCARE -- --

*Range* 1..65535 -- --

<span id="page-137-2"></span>**8.1.1 Error codes of type StatusType**

139 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* This data type identifies the state of an OS-Application.

APPLICATION\_ACCESSIBLE -- --

APPLICATION\_RESTARTING -- --

APPLICATION\_TERMINATED -- --

These macros return a value not equal to zero if the memory is readable / writable / executable or stack space. The argument of the macros must be of type AccessType. Typically the return value of the service

*Range* INVALID\_OSAPPLICATION -- --

**[SWS\_Os\_00826]**⌈ The range of valid OS-Applications described by ApplicationType shall be zero-based and consecutive. The Value of INVALID\_OSAPPLICATION shall lie outside the range of valid OS-Application

Note: The OS may use other representations internally for a performance optimal

Check[Task|ISR]MemoryAccess() is used as argument for these macros.

<span id="page-138-0"></span>**8.3 Type definitions**

*Kind* Type

*Derived from* uint32

*Available via* Os.h

IDs.⌋ ( SRS\_Os\_80005)

<span id="page-138-2"></span>**8.3.2 ApplicationStateType** 

*Name* ApplicationStateType

implementation.

**[SWS\_Os\_00773]**⌈

*Range*

*Kind* Type

*Derived from* scalar

⌋()

**[SWS\_Os\_00772]**⌈

<span id="page-138-1"></span>**8.3.1 ApplicationType (for OS-Applications)**

*Description* This data type identifies the OS-Application.

*Name* ApplicationType

140 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* This data type points to location where a ApplicationStateType can be stored.

*Available via* Os.h

**[SWS\_Os\_00774]**⌈

*Kind* Type

*Derived from* pointer

*Available via* Os.h

**[SWS\_Os\_00775]**⌈

**[SWS\_Os\_00776]**⌈

*Kind* Type

*from* pointer

*Derived* 

<span id="page-139-0"></span>**8.3.3 ApplicationStateRefType**

*Name* ApplicationStateRefType

<span id="page-139-1"></span>**8.3.4 TrustedFunctionIndexType**

*Kind* Type

*Derived from* scalar

*Available via* Os.h

*Name* TrustedFunctionIndexType

<span id="page-139-2"></span>**8.3.5 TrustedFunctionParameterRefType**

*Name* TrustedFunctionParameterRefType

*Description* This data type identifies a trusted function.

⌋()

⌋()

⌋()

141 of 342 Document ID 34: AUTOSAR\_SWS\_OS

ACCESS -- --

NO\_ACCESS -- --

*Description* This data type identifies if an OS-Application has access to an object.

*Description* This data type points to a structure which holds the arguments for a call to a trusted

*Description* This type holds information how a specific memory region can be accessed.

function.

*Available via* Os.h

<span id="page-140-0"></span>**8.3.6 AccessType**

**[SWS\_Os\_00777]**⌈

*Kind* Type

*Available via* Os.h

<span id="page-140-1"></span>**8.3.7 ObjectAccessType**

*Name* ObjectAccessType

*Derived from* implementation\_specific

**[SWS\_Os\_00778]**⌈

*Kind* Type

*Available via* Os.h

<span id="page-140-2"></span>**8.3.8 ObjectTypeType**

**[SWS\_Os\_00779]**⌈

*Range*

⌋()

*Derived from* integral

*Name* AccessType

⌋()

⌋()

OBJECT\_TASK -- --

OBJECT\_ISR -- --

OBJECT\_ALARM -- --

OBJECT\_RESOURCE -- --

OBJECT\_COUNTER -- --

OBJECT\_SCHEDULETABLE -- --

142 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* This data type is a pointer which is able to point to any location in the MCU address

*Name* ObjectTypeType

*Derived from* implementation\_specific

*Description* This data type identifies an object.

*Kind* Type

*Available via* Os.h

<span id="page-141-0"></span>**8.3.9 MemoryStartAddressType**

*Name* MemoryStartAddressType

space.

**[SWS\_Os\_00780]**⌈

*Kind* Pointer

*Type* void\*

*via* Os.h

<span id="page-141-1"></span>**8.3.10 MemorySizeType**

*Kind* Type

*Name* MemorySizeType

*Derived from* implementation\_specific

**[SWS\_Os\_00781]**⌈

*Available* 

⌋()

*Range*

⌋()

143 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* This data type holds the size (in bytes) of a memory region.

*Range* INVALID\_ISR -- --

*Description* This data type identifies an interrupt service routine (ISR).

*Available via* Os.h

<span id="page-142-0"></span>**8.3.11 ISRType**

**[SWS\_Os\_00782]**⌈

*Name* ISRType

*Derived from* implementation\_specific

*Kind* Type

*Available via* Os.h

<span id="page-142-1"></span>**8.3.12 ScheduleTableType**

*Kind* Type

*Available via* Os.h

<span id="page-142-2"></span>**8.3.13 ScheduleTableStatusType**

*Name* ScheduleTableStatusType

**[SWS\_Os\_00784]**⌈

*Kind* Type

*Name* ScheduleTableType

*Derived from* implementation\_specific

*Description* This data type identifies a schedule table.

**[SWS\_Os\_00783]**⌈

⌋()

⌋()

⌋()

SCHEDULETABLE\_STOPPED -- --

SCHEDULETABLE\_NEXT -- --

SCHEDULETABLE\_WAITING -- --

SCHEDULETABLE\_RUNNING -- --

SCHEDULETABLE\_RUNNING\_AND\_SYNCHRONOUS -- --

The schedule table is running and is synchronous to a global time source

(SCHEDULETABLE\_RUNNING\_AND\_SYNCHRONOUS)

This type describes the status of a schedule. The status can be one of the following: o The schedule table is not started (SCHEDULETABLE\_STOPPED) o The schedule table will be started after the end of currently running schedule table (schedule table was used in NextScheduleTable() service) (SCHEDULETABLE\_NEXT) o The schedule table uses explicit synchronization, has been started and is waiting for the global time. (SCHEDULETABLE\_WAITING) o The schedule table is running, but is currently not synchronous to a global time source (SCHEDULETABLE\_RUNNING) o

144 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* This data type points to a variable of the data type ScheduleTableStatusType.

*Derived* 

*Range*

*Description*

*Available* 

⌋()

⌋()

*via* Os.h

**[SWS\_Os\_00785]**⌈

*Kind* Pointer

*Available via* Os.h

**[SWS\_Os\_00787]**⌈

*Kind* Type

*Derived* 

<span id="page-143-1"></span>**8.3.15 ProtectionReturnType**

*Name* ProtectionReturnType

*from* implementation\_specific

<span id="page-143-0"></span>**8.3.14 ScheduleTableStatusRefType**

*Name* ScheduleTableStatusRefType

*Type* ScheduleTableStatusType\*

*from* implementation\_specific

PRO\_IGNORE -- --

PRO\_TERMINATETASKISR -- --

PRO\_TERMINATEAPPL -- --

PRO\_TERMINATEAPPL\_RESTART -- --

PRO\_SHUTDOWN -- --

RESTART -- --

NO\_RESTART -- --

*Description* This data type defines the use of a Restart Task after terminating an OS-Application.

*Description* This data type identifies a value which controls further actions of the OS on return

from the protection hook.

145 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* This data type is used for values returned by the conversion macro (see SWS\_

Os\_00393) OS\_TICKS2<Unit>\_<Counter>().

*Range*

*Available* 

⌋()

*via* Os.h

<span id="page-144-0"></span>**8.3.16 RestartType**

**[SWS\_Os\_00788]**⌈

*Kind* Type

*Available via* Os.h

<span id="page-144-1"></span>**8.3.17 PhysicalTimeType**

*Name* PhysicalTimeType

*from* implementation\_specific

**[SWS\_Os\_00789]**⌈

*Kind* Type

*Derived* 

*Range*

⌋()

*Name* RestartType

*Derived from* implementation\_specific

refers to the master core, may be an alias for

OS\_CORE\_ID\_<x>

ID\_65533 -- refers to logical core 0, core 1 etc.

*Description* CoreIdType is a scalar that allows identifying a single core. The CoreIdType shall

**[SWS\_Os\_00825]**⌈ The range of valid Core-IDs described by CoreIdType shall be

146 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* SpinlockIdType identifies a spinlock instance and is used by the API functions: Get

Spinlock, ReleaseSpinlock and TryToGetSpinlock.

1..65535 -- 0x01, 0x02, ...: identifies a spinlock instance

INVALID\_SPINLOCK 0 represents an invalid spinlock instance

*Available* 

⌋()

*via* Os.h

<span id="page-145-0"></span>**8.3.18 CoreIdType**

**[SWS\_Os\_00790]**⌈

*Kind* Type

*from* scalar

*Derived* 

*Range*

*Available* 

⌋()

*via* Os.h

<span id="page-145-1"></span>**8.3.19 SpinlockIdType** 

*Name* SpinlockIdType

**[SWS\_Os\_00791]**⌈

*Kind* Type

*from* scalar

*Derived* 

*Range*

*Available* 

*via* Os.h

*Name* CoreIdType

OS\_CORE\_ID\_MASTER --

OS\_CORE\_ID\_0..OS\_CORE\_

represent the logical CoreID

zero-based and consecutive.⌋ (SRS\_Os\_80011)

TRYTOGETSPINLOCK\_SUCCESS -- Spinlock successfully occupied

TRYTOGETSPINLOCK\_NOSUCCESS -- Unable to occupy the spinlock

*Description* The TryToGetSpinlockType indicates if the spinlock has been occupied or not.

*Range* IDLE\_NO\_HALT -- the core does not perform any specific actions during idle time

*Description* This data type identifies the idle mode behavior.

*Range* 0..65534 -- identifies a peripheral area

147 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* AreaIdType identifies a peripheral area and is used by the API functions: Read

PeripheralX, WritePeripheralX and ModifyPeripheralX

⌋()

*Range*

<span id="page-146-0"></span>**8.3.20 TryToGetSpinlockType** 

*Name* TryToGetSpinlockType

**[SWS\_Os\_00792]**⌈

*Available via* Os.h

⌋(SRS\_Os\_80021)

<span id="page-146-1"></span>**8.3.21 IdleModeType**

*Name* IdleModeType

**[SWS\_Os\_00793]**⌈

*Kind* Type

*Derived from* scalar

*Available via* Os.h

<span id="page-146-2"></span>**8.3.22 AreaIdType**

**[SWS\_Os\_91000]**⌈

*Kind* Type

*from* scalar

*Derived* 

*Name* AreaIdType

⌋()

*Kind* Enumeration

148 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00261]** ⌈ GetApplicationID() shall return the application identifier to which the executing Task/ISR/hook was configured.

*Description* This service determines the OS-Application (a unique identifier has to be allocated

The availability of the following services is defined in **[Tab. 4](#page-118-1)**. The use of these services

may be restricted depending on the context they are called from. See

ApplicationType GetApplicationID (

*Return value* ApplicationType <identifier of running OS-Application> or

INVALID\_OSAPPLICATION

to each application) where the caller originally belongs to (was configured to).

*Available* 

⌋()

*via* Os.h

**[Tab. 1](#page-72-0)** for details.

<span id="page-147-1"></span>**8.4.1 GetApplicationID**

*Service Name* GetApplicationID

 void )

**[SWS\_Os\_00016]**⌈

*[hex]* 0x00

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(in)* None

*(inout)* None

*(out)* None

*Available via* Os.h

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

⌋()

⌋ ( )

<span id="page-147-0"></span>**8.4 Function definitions**

149 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00800]** ⌈Availability of GetCurrentApplicationID(): Available in

**[SWS\_Os\_00798]**⌈ GetCurrentApplicationID() shall return the application

**[SWS\_Os\_00799]** ⌈If no OS-Application is running, GetCurrentApplicationID()

**[SWS\_Os\_00262]** ⌈If no OS-Application is running, GetApplicationID() shall

**[SWS\_Os\_00514]** ⌈Availability of GetApplicationID(): Available in Scalability

ApplicationType GetCurrentApplicationID (

*Return value* ApplicationType <identifier of the OS-Application> or INVALID\_

the value is equal to the result of GetApplicationID().

identifier in which the current Task/ISR/hook is executed. ⌋ ( )

shall return INVALID\_OSAPPLICATION. ⌋ ( )

Scalability Classes 3 and 4. ⌋ ( )

OSAPPLICATION

This service determines the OS-Application where the caller of the service is currently executing. Note that if the caller is not within a CallTrustedFunction() call

return INVALID\_OSAPPLICATION. ⌋ ( )

<span id="page-148-0"></span>**8.4.2 GetCurrentApplicationID**

*Name* GetCurrentApplicationID

 void )

**[SWS\_Os\_00797]**⌈

*[hex]* 0x27

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(in)* None

*(inout)* None

*(out)* None

*Available via* Os.h

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

Classes 3 and 4 and in multi-core systems. ⌋ ( )

150 of 342 Document ID 34: AUTOSAR\_SWS\_OS

TrustedFunctionParameterRefType FunctionParams

<span id="page-149-0"></span>**8.4.3 GetISRID**

*Syntax*

⌋()

⌋ ( )

( )

*Syntax*

**[SWS\_Os\_00511]**⌈

*Service Name* GetISRID

*Service ID [hex]* 0x01

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Os.h

<span id="page-149-1"></span>**8.4.4 CallTrustedFunction**

*Service Name* CallTrustedFunction

)

**[SWS\_Os\_00097]**⌈

*Sync/Async* Synchronous

*Reentrancy* Reentrant

ISRType GetISRID (

*Return value* ISRType <Identifier of running ISR> or

a category 2 ISR), GetISRID() shall return INVALID\_ISR. ⌋ ( )

StatusType CallTrustedFunction (

TrustedFunctionIndexType FunctionIndex,

*Description* This service returns the identifier of the currently executing ISR.

INVALID\_ISR

**[SWS\_Os\_00263]** ⌈If called from category 2 ISR (or Hook routines called inside a category 2 ISR), GetISRID() shall return the identifier of the currently executing ISR.

**[SWS\_Os\_00264]** ⌈If its caller is not a category 2 ISR (or Hook routines called inside

**[SWS\_Os\_00515]** ⌈Availability of GetISRID(): Available in all Scalability Classes. ⌋

 void )

151 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Sync/Async* Depends on called function. If called function is synchronous then service is

Pointer to the parameters for the function - specified by the Function Index - to be called. If no parameters are provided, a NULL pointer

E\_OS\_SERVICEID: No function defined for this index

*Description* A (trusted or non-trusted) OS-Application uses this service to call a trusted function

**[SWS\_Os\_00265]** ⌈ If <FunctionIndex> is a defined function index, CallTrustedFunction() shall call the function <FunctionIndex> out of a list of implementation specific trusted functions with the protection settings of the OS-Application which provides the trusted function AND shall return E\_OK after

The called trusted function must conform to the following C prototype: void

TrustedFunctionIndexType,TrustedFunctionParameterRefType);

(The arguments are the same as the arguments of CallTrustedFunction). Normally, a user will not directly call this service, but it will be part of some

 It is the duty of the called trusted function to check rights of passed parameters, especially if parameters are interpreted as out parameters. It should be noted that the CallTrustedFunction() does not disable timing protection for the task which called the service. This may lead to timing faults (calls of the ProtectionHook()) even inside of a trusted OS-Application. It is therefore recommended to use CallTrustedFunction() only for stateless functions (e.g. functions which do not write or do not have internal states) ⌋ ( )

synchronous. May cause rescheduling.

Index Index of the function to be called.

has to be passed.

**[SWS\_Os\_00312]** ⌈Caveats of CallTrustedFunction():

standard interface, e.g. a standard I/O interface.

TRUSTED\_<name\_of\_the\_trusted\_service>(

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* Os.h

completion. ⌋ ( )

*(in)*

⌋()

*[hex]* 0x02

*Reentrancy* Reentrant

Function

Function Params

*Return value* StatusType E\_OK: No Error

152 of 342 Document ID 34: AUTOSAR\_SWS\_OS

CallTrustedFunction() is undefined, CallTrustedFunction() shall return

[**SWS\_Os\_00266**] ⌈When CallTrustedFunction() calls the function <FunctionIndex>, that function shall be executed with the same processor mode, memory protection boundaries and the service protection limitations of the OS-Application to which it belongs. The notion of "current application" shall remain that of the calling Task or

Reaction to timing protection can be defined to terminate the OSApplication. If a task is inside CallTrustedFunction() and task rescheduling takes place within the same OSApplication, the newly running higher priority task may cause timing protection and terminate the OSApplication, thus indirectly aborting the trusted function. To avoid this, the scheduling of other Tasks which belong to the same OS-Application as the caller needs to be restricted, as well as the availability of interrupts of the

**[SWS\_Os\_00565]** ⌈ When CallTrustedFunction() is called and the caller of CallTrustedFunction() is supervised with timing protection, the Operating System shall delay any timing protection errors until the CallTrustedFunction() returns to a OsApplication with OsTrustedApplicationDelayTimingViolationCall ==

**[SWS\_Os\_00564]** ⌈ If such a violation is detected inside a nested call sequence of CallTrustedFunction() of a task, the delay shall last until the return of CallTrustedFunction() to an OsApplication with

**[SWS\_Os\_00563]** ⌈The OperatingSystem shall not schedule any other Tasks which belong to the same OS-Application as the non-trusted caller of the service. It shall be done by priority ceiling. Also interrupts of Category 2 which belong to the same OS-

**[SWS\_Os\_00364]** ⌈If CallTrustedFunction() calls the trusted function from a Category 2 ISR context, that function shall continue to run on the same interrupt priority and be allowed to call all system services defined for Category 2 ISR (see

**[SWS\_Os\_00365]** ⌈If CallTrustedFunction() calls the trusted function from a task context, that function shall continue to run on the same priority and be allowed to call

OsTrustedApplicationDelayTimingViolationCall == FALSE.⌋ ( )

Application shall be disabled during the execution of the service.⌋ ( )

all system services defined for tasks (see table in chapter [7.7.3.2\)](#page-71-0). ⌋ ( )

**[SWS\_Os\_00292]** ⌈If the function index <FunctionIndex> in a call of

Category 2 ISR. ⌋ ( )

same OS-Application.

table in chapter [7.7.3.2\)](#page-71-0). ⌋ ( )

E\_OS\_SERVICEID. ⌋ ( )

FALSE.⌋ ( )

153 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Return value* AccessType Value which contains the access rights to the memory area.

*Description* This service checks if a memory region is write/read/execute accessible and also returns information if the memory region is part of the stack space.

**[SWS\_Os\_00267]** ⌈If the ISR reference <ISRID> in a call of CheckISRMemoryAccess() is valid, CheckISRMemoryAccess() shall return the

**[SWS\_Os\_00313]** ⌈If an access right (e.g. "read") is not valid for the whole memory area specified in a call of CheckISRMemoryAccess(), CheckISRMemoryAccess()

**[SWS\_Os\_00516]** ⌈Availability of CallTrustedFunction(): Available in Scalability

AccessType CheckISRMemoryAccess (

MemoryStartAddressType Address,

Classes 3 and 4. ⌋ ( )

**[SWS\_Os\_00512]**⌈

*[hex]* 0x03

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* Os.h

*(in)*

⌋()

<span id="page-152-0"></span>**8.4.5 CheckISRMemoryAccess**

)

*Service Name* CheckISRMemoryAccess

ISRType ISRID,

MemorySizeType Size

ISRID ISR reference

access rights of the ISR on the specified memory area. ⌋ ( )

shall yield no access regarding this right. ⌋ ( )

Address Start of memory area

Size Size of memory area

154 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00269]** ⌈If the Task reference <TaskID> in a call of CheckTaskMemoryAccess() is valid, CheckTaskMemoryAccess() shall return

*Return value* AccessType Value which contains the access rights to the memory area.

*Description* This service checks if a memory region is write/read/execute accessible and also returns information if the memory region is part of the stack space.

**[SWS\_Os\_00268]** ⌈If the ISR reference <ISRID> is not valid, CheckISRMemoryAccess() shall yield no access rights. ⌋ ( )

AccessType CheckTaskMemoryAccess (

MemoryStartAddressType Address,

Classes 3 and 4. ⌋ ( )

**[SWS\_Os\_00513]**⌈

*[hex]* 0x04

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* Os.h

*(in)*

⌋()

<span id="page-153-0"></span>**8.4.6 CheckTaskMemoryAccess**

)

*Service Name* CheckTaskMemoryAccess

TaskType TaskID,

MemorySizeType Size

TaskID Task reference

Address Start of memory area

Size Size of memory area

the access rights of the task on the specified memory area. ⌋ ( )

**[SWS\_Os\_00517]** ⌈Availability of CheckISRMemoryAccess(): Available in Scalability

155 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00314]** ⌈If an access right (e.g. "read") is not valid for the whole memory area specified in a call of CheckTaskMemoryAccess(),

**[SWS\_Os\_00270]** ⌈If the Task reference <TaskID> in a call of CheckTaskMemoryAccess() is not valid, CheckTaskMemoryAccess() shall

**[SWS\_Os\_00518]** ⌈Availability of CheckTaskMemoryAccess(): Available in

CheckTaskMemoryAccess() shall yield no access regarding this right. ⌋ ( )

ObjectAccessType CheckObjectAccess (

ApplID OS-Application identifier

... The object to be examined

*Return value* ObjectAccessType ACCESS if the ApplID has access to the object

*Description* This service determines if the OS-Applications, given by ApplID, is allowed to use

NO\_ACCESS otherwise

the IDs of a Task, Resource, Counter, Alarm or Schedule Table in API calls.

ObjectType Type of the following parameter

 ApplicationType ApplID, ObjectTypeType ObjectType,

yield no access rights. ⌋ ( )

Scalability Classes 3 and 4⌋ ( )

<span id="page-154-0"></span>**8.4.7 CheckObjectAccess**

*Service Name* CheckObjectAccess

)

void ...

**[SWS\_Os\_00256]**⌈

*[hex]* 0x05

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* Os.h

*(in)*

⌋()

156 of 342 Document ID 34: AUTOSAR\_SWS\_OS

ObjectType belongs or

*Description* This service determines to which OS-Application a given Task, ISR, Counter,

<OS-Application>: the OS-Application to which the object

INVALID\_OSAPPLICATION if the object does not exists

**[SWS\_Os\_00271]** ⌈If the OS-Application <ApplID> in a call of CheckObjectAccess() has access to the queried object,

**[SWS\_Os\_00272]** ⌈If the OS-Application <ApplID> in a call of CheckObjectAccess() has no access to the queried object,

**[SWS\_Os\_00423]** ⌈If in a call of CheckObjectAccess() the object to be examined is not a valid object OR <ApplID> is invalid OR <ObjectType> is invalid THEN

**[SWS\_Os\_00519]** ⌈Availability of CheckObjectAccess(): Available in Scalability

ApplicationType CheckObjectOwnership (

ObjectType Type of the following parameter

... The object to be examined

Alarm or Schedule Table belongs

ObjectTypeType ObjectType,

CheckObjectAccess() shall return ACCESS. ⌋ ( )

CheckObjectAccess() shall return NO\_ACCESS. ⌋ ( )

CheckObjectAccess() shall return NO\_ACCESS. ⌋ ( )

Classes 3 and 4. ⌋ ( )

**[SWS\_Os\_00017]**⌈

*Service ID [hex]* 0x06

*(inout)* None

*(out)* None

*Available via* Os.h

*Return value* Application-

Type

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

<span id="page-155-0"></span>**8.4.8 CheckObjectOwnership**

*Service Name* CheckObjectOwnership

)

void ...

157 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* This service starts the processing of a schedule table at "Offset" relative to the

Offset Number of ticks on the counter before the the schedule table

E\_OS\_ID (only in EXTENDED status): ScheduleTableID not valid. E\_OS\_VALUE (only in EXTENDED status): Offset is greater than (OsCounterMaxAllowedValue - InitialOffset) or is equal to 0.

E\_OS\_STATE: Schedule table was already started.

**[SWS\_Os\_00273]** ⌈If the object ObjectType specified in a call of CheckObjectOwnership() exists, CheckObjectOwnership() shall return the

**[SWS\_Os\_00274]** ⌈If in a call of CheckObjectOwnership() the specified object ObjectType is invalid OR the argument of the type (the "…") is invalid OR the object does not belong to any OS-Application, CheckObjectOwnership() shall return

**[SWS\_Os\_00520]** ⌈Availability of CheckObjectOwnership():Available in

identifier of the OS-Application to which the object belongs. ⌋ ( )

Scalability Classes 3 and 4 and in multi-core systems. ⌋ ( )

TickType Offset

StatusType StartScheduleTableRel ( ScheduleTableType ScheduleTableID,

TableID Schedule table to be started

processing is started

E\_OK: No Error

"Now" value on the underlying counter.

INVALID\_OSAPPLICATION. ⌋ ( )

<span id="page-156-0"></span>**8.4.9 StartScheduleTableRel**

*Service Name* StartScheduleTableRel

)

Schedule

**[SWS\_Os\_00347]**⌈

*[hex]* 0x07

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* Os.h

*Return value* StatusType

*(in)*

158 of 342 Document ID 34: AUTOSAR\_SWS\_OS

StatusType StartScheduleTableAbs ( ScheduleTableType ScheduleTableID,

**[SWS\_Os\_00275]** ⌈If the schedule table <ScheduleTableID> in a call of StartScheduleTableRel() is not valid, StartScheduleTableRel() shall

**[SWS\_Os\_00452]** ⌈If the schedule table <ScheduleTableID> in a call of StartScheduleTableRel() is implicitely synchronized (OsScheduleTblSyncStrategy = IMPLICIT), StartScheduleTableRel()

**[SWS\_Os\_00332]** ⌈If <Offset> in a call of StartScheduleTableRel() is zero

**[SWS\_Os\_00276]** ⌈If the offset <Offset>) is greater than OsCounterMaxAllowedValue of the underlying counter minus the Initial Offset,

**[SWS\_Os\_00277]** ⌈If the schedule table <ScheduleTableID> in a call of StartScheduleTableRel() is not in the state SCHEDULETABLE\_STOPPED,

**[SWS\_Os\_00278]** ⌈If the input parameters of StartScheduleTableRel() are valid and the state of schedule table <ScheduleTableID> is SCHEDULETABLE\_STOPPED, then StartScheduleTableRel() shall start the processing of a schedule table <ScheduleTableID>. The Initial Expiry Point shall be processed after <Offset> + Initial Offset ticks have elapsed on the underlying counter. The state of <ScheduleTableID> is set to SCHEDULETABLE\_RUNNING before the

**[SWS\_Os\_00521]** ⌈Availability of StartScheduleTableRel(): Available in all

StartScheduleTableRel() shall return E\_OS\_VALUE. ⌋ ( )

StartScheduleTableRel() shall return E\_OS\_VALUE. ⌋ ( )

StartScheduleTableRel() shall return E\_OS\_STATE. ⌋ ( )

⌋()

return E\_OS\_ID. ⌋ ( )

shall return E\_OS\_ID. ⌋ ( )

service returns to the caller. ⌋ ( )

<span id="page-157-0"></span>**8.4.10 StartScheduleTableAbs**

*Service Name* StartScheduleTableAbs

)

TickType Start

Scalability Classes. ⌋ ( )

**[SWS\_Os\_00358]**⌈

*Syntax*

159 of 342 Document ID 34: AUTOSAR\_SWS\_OS

- SCHEDULETABLE\_RUNNING\_AND\_SYNCHRONOUS (for implicitly synchronized schedule

- SCHEDULETABLE\_RUNNING (for a non-synchronized / Explicitly synchronized

*Service ID [hex]* 0x08

*(inout)* None

*(out)* None

*Available via* Os.h

return E\_OS\_ID. ⌋ ( )

the state of <ScheduleTableID> to

schedule table) OR

table)

⌋()

*Return value* StatusType

*Parameters (in)*

*Parameters* 

*Parameters* 

*Sync/Async* Synchronous

Schedule

TableID Schedule table to be started

E\_OK: No Error

than OsCounterMaxAllowedValue

*Description* This service starts the processing of a schedule table at an absolute value "Start"

**[SWS\_Os\_00348]** ⌈If the schedule table <ScheduleTableID> in a call of StartScheduleTableAbs() is not valid, StartScheduleTableAbs() shall

**[SWS\_Os\_00349]** ⌈If the <Start> in a call of StartScheduleTableAbs() is greater than the OsCounterMaxAllowedValue of the underlying counter,

**[SWS\_Os\_00350]** ⌈If the schedule table <ScheduleTableID> in a call of StartScheduleTableAbs() is not in the state SCHEDULETABLE\_STOPPED,

**[SWS\_Os\_00351]** ⌈If the input parameters of StartScheduleTableAbs() are valid and <ScheduleTableID> is in the state SCHEDULETABLE\_STOPPED, StartScheduleTableAbs() shall start the processing of schedule table <ScheduleTableID> when the underlying counter next equals <Start> and shall set

valid

on the underlying counter.

StartScheduleTableAbs() shall return E\_OS\_VALUE. ⌋ ( )

StartScheduleTableAbs() shall return E\_OS\_STATE. ⌋ ( )

Start Absolute counter tick value at which the schedule table is started

E\_OS\_ID (only in EXTENDED status): ScheduleTableID not

E\_OS\_VALUE (only in EXTENDED status): "Start" is greater

E\_OS\_STATE: Schedule table was already started

*Reentrancy* Reentrant

160 of 342 Document ID 34: AUTOSAR\_SWS\_OS

E\_OK: No Error

*Description* This service cancels the processing of a schedule table immediately at any point

**[SWS\_Os\_00279]** ⌈If the schedule table identifier <ScheduleTableID> in a call of StopScheduleTable() is not valid, StopScheduleTable() shall return

**[SWS\_Os\_00280]** ⌈If the schedule table with identifier <ScheduleTableID> is in state SCHEDULETABLE\_STOPPED when calling StopScheduleTable(),

valid.

while the schedule table is running.

StopScheduleTable() shall return E\_OS\_NOFUNC. ⌋ ( )

E\_OS\_ID (only in EXTENDED status): ScheduleTableID not

E\_OS\_NOFUNC: Schedule table was already stopped

before returning to the user. (The Initial Expiry Point will be processed when the

**[SWS\_Os\_00522]** ⌈Availability of StartScheduleTableAbs(): Available in all

underlying counter next equals <Start>+Initial Offset). ⌋ ( )

StatusType StopScheduleTable ( ScheduleTableType ScheduleTableID

*Parameters (in)* ScheduleTableID Schedule table to be stopped

Scalability Classes. ⌋ ( )

<span id="page-159-0"></span>**8.4.11 StopScheduleTable**

*Service Name* StopScheduleTable

)

**[SWS\_Os\_00006]**⌈

*Service ID [hex]* 0x09

*(inout)* None

*(out)* None

*Available via* Os.h

E\_OS\_ID. ⌋ ( )

*Return value* StatusType

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Parameters* 

*Parameters* 

⌋()

161 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00282]** ⌈If the input parameter <ScheduleTableID\_From> or <ScheduleTableID\_To> in a call of NextScheduleTable() is not valid,

**[SWS\_Os\_00281]** ⌈If the input parameters of StopScheduleTable() are valid, StopScheduleTable()shall set the state of <ScheduleTableID> to SCHEDULETABLE\_STOPPED and (stop the schedule table <ScheduleTableID> from

**[SWS\_Os\_00523]** ⌈Availability of StopScheduleTable(): Available in all

processing any further expiry points and) shall return E\_OK. ⌋ ( )

StatusType NextScheduleTable (

 ScheduleTableType ScheduleTableID\_From, ScheduleTableType ScheduleTableID\_To

From Currently processed schedule table

E\_OK: No error

not valid

*Description* This service switches the processing from one schedule table to another

To Schedule table that provides its series of expiry points

From or ScheduleTableID\_To

E\_OS\_ID (only in EXTENDED status): ScheduleTableID\_

E\_OS\_NOFUNC: ScheduleTableID\_From not started E\_OS\_STATE: ScheduleTableID\_To is started or next

Scalability Classes. ⌋ ( )

<span id="page-160-0"></span>**8.4.12 NextScheduleTable**

*Service Name* NextScheduleTable

)

ScheduleTableID\_

ScheduleTableID\_

schedule table.

NextScheduleTable() shall return E\_OS\_ID. ⌋ ( )

**[SWS\_Os\_00191]**⌈

*Service ID [hex]* 0x0a

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* Os.h

⌋(SRS\_Os\_00099)

*Return value* StatusType

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

162 of 342 Document ID 34: AUTOSAR\_SWS\_OS

synchonization after the start of processing <ScheduleTableID\_To>.⌋ ( )

**[SWS\_Os\_00330]** ⌈If in a call of NextScheduleTable() schedule table <ScheduleTableID\_To> is driven by different counter than schedule table <ScheduleTableID\_From> then NextScheduleTable() shall return an error

**[SWS\_Os\_00283]** ⌈If the schedule table <ScheduleTableID\_From> in a call of NextScheduleTable() is in state SCHEDULETABLE\_STOPPED OR in state SCHEDULETABLE\_NEXT, NextScheduleTable() shall leave the state of <ScheduleTable\_From> and <ScheduleTable\_To> unchanged and return

**[SWS\_Os\_00309]** ⌈If the schedule table <ScheduleTableID\_To> in a call of NextScheduleTable() is not in state SCHEDULETABLE\_STOPPED, NextScheduleTable() shall leave the state of <ScheduleTable\_From> and

**[SWS\_Os\_00484]** ⌈If OsScheduleTblSyncStrategy of <ScheduleTableID\_To> in a call of NextScheduleTable() is not equal to the OsScheduleTblSyncStrategy of <ScheduleTableID\_From> then

**[SWS\_Os\_00284]** ⌈If the input parameters of NextScheduleTable() are valid then NextScheduleTable() shall start the processing of schedule table <ScheduleTableID\_To> <ScheduleTableID\_From>.FinalDelay ticks after the Final Expiry Point on <ScheduleTableID\_From> is processed and shall return E\_OK. NextScheduleTable() shall process the Initial Expiry Point on <ScheduleTableID\_To> at <ScheduleTableID\_From>.Final Delay + <ScheduleTable\_To>.Initial Offset ticks after the Final Expiry Point on

**[SWS\_Os\_00324]** ⌈If the input parameters of NextScheduleTable() are valid AND the <ScheduleTableID\_From> already has a "next" schedule table then NextScheduleTable()shall replace the previous "next" schedule table with <ScheduleTableID\_To> and shall change the old "next" schedule table state to

**[SWS\_Os\_00505]** ⌈If OsScheduleTblSyncStrategy of the schedule tables <ScheduleTableID\_From> and <ScheduleTableID\_To> in a call of NextScheduleTable() is EXPLICIT and the Operating System module already synchronizes <ScheduleTableID\_From>, NextScheduleTable() shall continue

<ScheduleTable\_To> unchanged and return E\_OS\_STATE. ⌋ ( )

NextScheduleTable() shall return E\_OS\_ID. ⌋ ( )

<ScheduleTableID\_From> is processed . ⌋ ( )

SCHEDULETABLE\_STOPPED. ⌋ ( )

E\_OS\_ID. ⌋ ( )

E\_OS\_NOFUNC. ⌋ ( )

163 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00388]** ⌈If the schedule table <ScheduleTableID> in a call of StartScheduleTableSynchron()is not in the state SCHEDULETABLE\_STOPPED,

**[SWS\_Os\_00453]** ⌈If the <ScheduleTableID\_From> in a call of NextScheduleTable() is stopped, NextScheduleTable() shall not start the

**[SWS\_Os\_00524]** ⌈Availability of NextScheduleTable(): Available in all

StatusType StartScheduleTableSynchron ( ScheduleTableType ScheduleTableID

ID Schedule table to be started

E\_OK: No Error

*Description* This service starts an explicitly synchronized schedule table synchronously.

**[SWS\_Os\_00387]** ⌈If in a call of StartScheduleTableSynchron() the schedule table <ScheduleTableID> is not valid OR the schedule table <ScheduleTableID> is not explicitly synchronized (OsScheduleTblSyncStrategy != EXPLICIT)

valid

StartScheduleTableSynchron() shall return E\_OS\_ID. ⌋ ( )

StartScheduleTableSynchron() shall return E\_OS\_STATE. ⌋ ( )

E\_OS\_ID (only in EXTENDED status): ScheduleTableID not

E\_OS\_STATE: Schedule table was already started

"next" schedule table and change its state to SCHEDULETABLE\_STOPPED. ⌋ ( )

Scalability Classes. ⌋ ( )

**[SWS\_Os\_00201]**⌈

*Service ID [hex]* 0x0b

*(inout)* None

*Parameters (out)* None

*Available via* Os.h

⌋(SRS\_Os\_11002)

*Return value* StatusType

*Sync/Async* Synchronous

*Parameters (in)* ScheduleTable

*Reentrancy* Reentrant

*Syntax*

*Parameters* 

<span id="page-162-0"></span>**8.4.13 StartScheduleTableSynchron**

)

*Service Name* StartScheduleTableSynchron

164 of 342 Document ID 34: AUTOSAR\_SWS\_OS

SCHEDULETABLE\_STOPPED

**[SWS\_Os\_00389]** ⌈If <ScheduleTableID> in a call of StartScheduleTableSynchron() is valid, StartScheduleTableSynchron() shall set the state of <ScheduleTableID> to SCHEDULETABLE\_WAITING and start the processing of schedule table <ScheduleTableID> after the synchronization count of the schedule table is set via SyncScheduleTable(). The Initial Expiry Point shall be processed when (Duration-SyncValue)+InitialOffset ticks have elapsed on the

SyncValue is the <Value> parameter passed to the SyncScheduleTable()

InitialOffset is the shortest expiry point offset in <ScheduleTableID>⌋ ( )

**[SWS\_Os\_00525]** ⌈Availability of StartScheduleTableSynchron(): Available in

Duration is <ScheduleTableID>.OsScheduleTableDuration

StatusType SyncScheduleTable (

TickType Value

ScheduleTableType ScheduleTableID,

TableID Schedule table to be synchronized

E\_OK: No errors

set or

of range

is equal to

was not valid or schedule

OsScheduleTblSyncStrategy = IMPLICIT)

Value The current value of the synchronization counter

E\_OS\_ID (only in EXTENDED status): The ScheduleTableID

table can not be synchronized (OsScheduleTblSyncStrategy not

E\_OS\_VALUE (only in EXETENDED status): The <Value> is out

E\_OS\_STATE: The state of schedule table <ScheduleTableID>

synchronization counter where:

Scalability Classes 2 and 4. ⌋ ( )

*Service Name* SyncScheduleTable

)

Schedule

<span id="page-163-0"></span>**8.4.14 SyncScheduleTable**

**[SWS\_Os\_00199]**⌈

*Service ID [hex]* 0x0c

*Parameters (in)*

*Parameters* 

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* StatusType

*Syntax*

165 of 342 Document ID 34: AUTOSAR\_SWS\_OS

ID Schedule table for which status is requested

*Description* This service provides the schedule table with a synchronization count and start

**[SWS\_Os\_00454]** ⌈If the <ScheduleTableID> in a call of SyncScheduleTable() is not valid OR schedule table can not be explicitely synchronized (OsScheduleTblSyncStrategy is not equal to EXPLICIT)

**[SWS\_Os\_00455]** ⌈If the <Value> in a call of SyncScheduleTable() is greater or equal than the OsScheduleTableDuration, SyncScheduleTable() shall return

**[SWS\_Os\_00456]** ⌈If the state of the schedule table <ScheduleTableID> in a call of SyncScheduleTable() is equal to SCHEDULETABLE\_STOPPED or

**[SWS\_Os\_00457]** ⌈If the parameters in a call of SyncScheduleTable() are valid, SyncScheduleTable() shall provide the Operating System module with the current synchronization count for the given schedule table. (It is used to synchronize

**[SWS\_Os\_00526]** ⌈Availability of SyncScheduleTable(): Available in Scalability

SCHEDULETABLE\_NEXT SyncScheduleTable() shall return E\_OS\_STATE. ⌋ ( )

the processing of the schedule table to the synchronization counter.) ⌋ ( )

StatusType SetScheduletableAsync ( ScheduleTableType ScheduleTableID

synchronization.

SyncScheduleTable() shall return E\_OS\_ID. ⌋ ( )

*Available via* Os.h

⌋(SRS\_Os\_11002)

E\_OS\_VALUE. ⌋ ( )

Classes 2 and 4. ⌋ ( )

**[SWS\_Os\_00422]**⌈

*Service ID [hex]* 0x0d

*Parameters* None

*Sync/Async* Synchronous

*Parameters (in)* ScheduleTable

*Reentrancy* Reentrant

*Syntax*

<span id="page-164-0"></span>**8.4.15 SetScheduleTableAsync**

*Service Name* SetScheduletableAsync

)

E\_OS\_ID (only in EXTENDED status): Invalid Schedule

166 of 342 Document ID 34: AUTOSAR\_SWS\_OS

E\_OK: No Error

**[SWS\_Os\_00362]** ⌈If SetScheduleTableAsync() is called for a running schedule table, the Operating System module shall stop further synchronization until a

**[SWS\_Os\_00323]** ⌈If SetScheduleTableAsync() is called for a running schedule table the Operating System module shall continue to process expiry points on the

**[SWS\_Os\_00458]** ⌈If OsScheduleTblSyncStrategy of <ScheduleTableID> in a call of SetScheduleTableAsync() is not equal to EXPLICIT OR if <ScheduleTableID> is

**[SWS\_Os\_00483]** ⌈If the current state of the <ScheduleTableID> in a call of SetScheduleTableAsync() equals to SCHEDULETABLE\_STOPPED, SCHEDULETABLE\_NEXT or SCHEDULETABLE\_WAITING then

**[SWS\_Os\_00300]** ⌈If the current state of <ScheduleTableID> in a call of SetScheduleTableAsync() equals SCHEDULETABLE\_RUNNING\_AND\_SYNCHRONOUS (or SCHEDULETABLE\_RUNNING) then SetScheduleTableAsync() shall set (or keep in case of SCHEDULETABLE\_RUNNING) the status of <ScheduleTableID> to

**[SWS\_Os\_00527]** ⌈Availability of SetScheduleTableAsync(): Available in

invalid then SetScheduleTableAsync() shall return E\_OS\_ID. ⌋ ( )

SetScheduleTableAsync() shall return E\_OS\_STATE. ⌋ ( )

TableID

*Description* This service stops synchronization of a schedule table.

*(inout)*

⌋()

*Parameters (out)* None

*Available via* Os.h

schedule table. ⌋ ( )

SCHEDULETABLE\_RUNNING. ⌋ ( )

Scalability Classes 2 and 4. ⌋ ( )

<span id="page-165-0"></span>**8.4.16 GetScheduleTableStatus**

*Service Name* GetScheduleTableStatus

**[SWS\_Os\_00227]**⌈

*Return value* StatusType

SyncScheduleTable() call is made. ⌋ ( )

167 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00290]** ⌈If the schedule table <ScheduleTableID> in a call of GetScheduleTableStatus() is started AND synchronous, GetScheduleTableStatus() shall pass back

StatusType GetScheduleTableStatus ( ScheduleTableType ScheduleTableID,

*Parameters (out)* ScheduleStatus Reference to ScheduleTableStatusType

synchronization).

<ScheduleStatus> AND shall return E\_OK. ⌋ ( )

ScheduleTableStatusRefType ScheduleStatus

ID Schedule table for which status is requested

E\_OS\_ID (only in EXTENDED status): Invalid Schedule

E\_OK: No Error

**[SWS\_Os\_00289]** ⌈If the schedule table <ScheduleTableID> in a call of GetScheduleTableStatus() is NOT started, GetScheduleTableStatus() shall pass back SCHEDULETABLE\_STOPPED via the reference parameter

**[SWS\_Os\_00353]** ⌈If the schedule table <ScheduleTableID> in a call of GetScheduleTableStatus() was used in a NextScheduleTable() call AND waits for the end of the current schedule table, GetScheduleTableStatus() shall return SCHEDULETABLE\_NEXT via the reference parameter <ScheduleStatus> AND

**[SWS\_Os\_00354]** ⌈If the schedule table <ScheduleTableID> in a call of GetScheduleTableStatus() is configured with explicit synchronization AND <ScheduleTableID> was started with StartScheduleTableSynchron()AND no synchronization count was provided to the Operating System, GetScheduleTableStatus() shall return SCHEDULETABLE\_WAITING via the

reference parameter <ScheduleStatus> AND shall return E\_OK. ⌋ ( )

TableID

*Description* This service queries the state of a schedule table (also with respect to

*Syntax*

*Parameters* 

)

*Service ID [hex]* 0x0e

*(inout)* None

*Available via* Os.h

shall return E\_OK. ⌋ ( )

⌋(SRS\_Os\_11002)

*Return value* StatusType

*Sync/Async* Synchronous

*Parameters (in)* ScheduleTable

*Reentrancy* Reentrant

168 of 342 Document ID 34: AUTOSAR\_SWS\_OS

E\_OS\_ID (only in EXTENDED status): The CounterID was not valid or counter is implemented in hardware and can not be incremented by

SCHEDULETABLE\_RUNNING\_AND\_SYNCHRONOUS via the reference parameter

**[SWS\_Os\_00291]** ⌈If the schedule table <ScheduleTableID> in a call of GetScheduleTableStatus() is started AND NOT synchronous (deviation is not within the precision interval OR the schedule table has been set asynchronous), GetScheduleTableStatus() shall pass back SCHEDULETABLE\_RUNNING via the

**[SWS\_Os\_00293]** ⌈If the identifier <ScheduleTableID> in a call of GetScheduleTableStatus() is NOT valid, GetScheduleTableStatus() shall

**[SWS\_Os\_00528]** ⌈Availability of GetScheduleTableStatus():Available in all

reference parameter ScheduleStatus AND shall return E\_OK. ⌋ ( )

StatusType IncrementCounter (

ID The Counter to be incremented

E\_OK: No errors

software

*Description* This service increments a software counter.

CounterType CounterID

*Sync/Async* Synchronous, may cause rescheduling

<ScheduleStatus> AND shall return E\_OK. ⌋ ( )

return E\_OS\_ID. ⌋ ( )

Scalability Classes. ⌋ ( )

<span id="page-167-0"></span>**8.4.17 IncrementCounter**

*Service Name* IncrementCounter

)

Counter

Type

**[SWS\_Os\_00399]**⌈

*[hex]* 0x0f

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* Status-

*Available via* Os.h

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(in)*

⌋()

169 of 342 Document ID 34: AUTOSAR\_SWS\_OS

E\_OS\_ID (only in EXTENDED status): The <CounterID> was not

**[SWS\_Os\_00285]** ⌈If the input parameter <CounterID> in a call of IncrementCounter() is not valid OR the counter is a hardware counter,

**[SWS\_Os\_00286]** ⌈If the input parameter of IncrementCounter() is valid, IncrementCounter() shall increment the counter <CounterID> by one (if any alarm connected to this counter expires, the given action, e.g. task activation, is

**[SWS\_Os\_00321]** ⌈If in a call of IncrementCounter() an error happens during the execution of an alarm action, e.g. E\_OS\_LIMIT caused by a task activation, IncrementCounter() shall call the error hook(s), but the IncrementCounter()

**[SWS\_Os\_00529]** ⌈Caveats of IncrementCounter(): If called from a task,

StatusType GetCounterValue ( CounterType CounterID, TickRefType Value

*(in)* CounterID The Counter which tick value should be read

*(out)* Value Contains the current tick value of the counter

*Return value* StatusType E\_OK: No errors

**[SWS\_Os\_00530]** ⌈Availability of IncrementCounter(): Available in all Scalability

IncrementCounter() shall return E\_OS\_ID. ⌋ ( )

done) and shall return E\_OK. ⌋ (SRS\_Os\_11020)

service itself shall return E\_OK. ⌋ ( )

rescheduling may take place. ⌋ ( )

Classes. ⌋ ( )

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

<span id="page-168-0"></span>**8.4.18 GetCounterValue**

*Service Name* GetCounterValue

)

**[SWS\_Os\_00383]**⌈

*[hex]* 0x10

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

170 of 342 Document ID 34: AUTOSAR\_SWS\_OS

Value The difference to the previous read value

*(inout)* Value in: the previously read tick value of the counter out: the current tick

value of the counter

valid

value of the counter via <Value> and return E\_OK. ⌋ (SRS\_Frt\_00033)

StatusType GetElapsedValue ( CounterType CounterID, TickRefType Value,

TickRefType ElapsedValue

user drives counter).

This service reads the current count value of a counter (returning either the hardware timer ticks if counter is driven by hardware or the software ticks when

**[SWS\_Os\_00376]** ⌈If the input parameter <CounterID> in a call of GetCounterValue() is not valid, GetCounterValue() shall return E\_OS\_ID. ⌋ ( )

**[SWS\_Os\_00377]** ⌈If the input parameter <CounterID> in a call of GetCounterValue() is valid, GetCounterValue() shall return the current tick

**[SWS\_Os\_00531]** ⌈Caveats of GetCounterValue(): Note that for counters of OsCounterType = HARDWARE the real timer value (the – possibly adjusted – hardware value, see [SWS\\_Os\\_00384\)](#page-39-2) is returned, whereas for counters of

**[SWS\_Os\_00532]** ⌈Availability of GetCounterValue(): Available in all Scalability

OsCounterType = SOFTWARE the current "software" tick value is returned. ⌋ ( )

*Description*

*Available via* Os.h

⌋(SRS\_Frt\_00025)

Classes. ⌋ ( )

*Syntax*

*Parameters* 

*Parameters* 

*(out)*

<span id="page-169-0"></span>**8.4.19 GetElapsedValue**

*Service Name* GetElapsedValue

)

*Parameters (in)* CounterID The Counter to be read

Elapsed

**[SWS\_Os\_00392]**⌈

*Service ID [hex]* 0x11

*Sync/Async* Synchronous

*Reentrancy* Reentrant

E\_OS\_ID (only in EXTENDED status): The CounterID was not

E\_OS\_VALUE (only in EXTENDED status): The given Value was

171 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Return value* StatusType

*Available via* Os.h

⌋(SRS\_Frt\_00025)

E\_OS\_VALUE. ⌋ ( )

Classes. ⌋ ( )

*Syntax*

*Service ID* 

**[SWS\_Os\_00258]**⌈

*[hex]* 0x12

<span id="page-170-0"></span>**8.4.20 TerminateApplication**

*Service Name* TerminateApplication

)

counter in the <Value> parameter. ⌋ ( )

E\_OK: No errors

*Description* This service gets the number of ticks between the current tick value and a

**[SWS\_Os\_00381]** ⌈If the input parameter <CounterID> in a call of

**[SWS\_Os\_00391]** ⌈If the <Value> in a call of GetElapsedValue() is larger than the max allowed value of the <CounterID>, GetElapsedValue() shall return

**[SWS\_Os\_00382]** ⌈If the input parameters in a call of GetElapsedValue() are valid, GetElapsedValue() shall return the number of elapsed ticks since the given

**[SWS\_Os\_00460]** ⌈GetElapsedValue() shall return the current tick value of the

**[SWS\_Os\_00533]** ⌈Caveats of GetElapsedValue():If the timer already passed the <Value> value a second (or multiple) time, the result returned is wrong. The reason is

**[SWS\_Os\_00534]** ⌈Availability of GetElapsedValue(): Available in all Scalability

<Value> value via <ElapsedValue> and shall return E\_OK. ⌋ (SRS\_Frt\_00034)

that the service can not detect such a relative overflow. ⌋ ( )

StatusType TerminateApplication ( ApplicationType Application, RestartType RestartOption

GetElapsedValue() is not valid GetElapsedValue() shall return E\_OS\_ID. ⌋ ( )

valid

previously read tick value.

not valid

Application The identifier of the OS-Application to be terminated. If the caller

RESTART if OS-Application shall not be restarted.

RESTART (only in EXTENDED status)

<Application> (only in EXTENDED status)

E\_OK: No errors

ISR/application specific error hook belongs.

invalid, TerminateApplication() shall return E\_OS\_VALUE. ⌋ ( )

TerminateApplication() shall return E\_OS\_ACCESS. ⌋ ( )

TerminateApplication() shall return E\_OS\_STATE. ⌋ ( )

terminating <Application>

*Description* This service terminates the OS-Application to which the calling Task/Category 2

**[SWS\_Os\_00493]** ⌈If the input parameter <Application> in a call of TerminateApplication() is not valid TerminateApplication() shall return

**[SWS\_Os\_00459]** ⌈If the <RestartOption> in a call of TerminateApplication() is

**[SWS\_Os\_00494]** ⌈If the input parameter <Application> in a call of TerminateApplication() is valid AND the caller belongs to a non-trusted OS-Application AND the caller does not belong to <Application>

**[SWS\_Os\_00507]** ⌈If the state of <Application> in a call of TerminateApplication() is APPLICATION\_TERMINATED

belongs to <Application> the call results in a self termination.

Either RESTART for doing a restart of the OS-Application or NO\_

E\_OS\_ID: <Application> was not valid (only in EXTENDED status) E\_OS\_VALUE: <RestartOption> was neither RESTART nor NO\_

E\_OS\_ACCESS: The caller does not have the right to terminate

E\_OS\_STATE: The state of <Application> does not allow

172 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00508]** ⌈If the state of <Application> in a call of TerminateApplication() is APPLICATION\_RESTARTING and the caller does not

*Sync/Async* Synchronous

Restart Option

*Reentrancy* Reentrant

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* Os.h

E\_OS\_ID. ⌋ ( )

⌋()

*Return value* StatusType

*(in)*

173 of 342 Document ID 34: AUTOSAR\_SWS\_OS

belong to the <Application> then TerminateApplication() shall return

**[SWS\_Os\_00548]** ⌈If the state of <Application> in a call of TerminateApplication() is APPLICATION\_RESTARTING AND the caller does belong to the <Application> AND the <RestartOption> is equal RESTART then

**[SWS\_Os\_00287]** ⌈If the parameters in a call of TerminateApplication() are valid and the above criteria are met TerminateApplication() shall terminate <Application> (i.e. to kill all tasks, disable the interrupt sources of those ISRs which belong to the OS-Application and free all other OS resources associated with the application) AND shall activate the configured OsRestartTask of <Application> if <RestartOption> equals RESTART. If no OsRestartTask is configured, no restart shall happen. If the <Application> is restarted, its state is set to APPLICATION\_RESTARTING otherwise to APPLICATION\_TERMINATED. If the caller belongs to <Application> TerminateApplication() shall not return, otherwise it

If no applications are configured the implementation shall make sure that this

Tasks and interrupts that are owned by a trusted application can terminate any

OS-Application. Tasks and interrupts that are owned by a non-trusted application can

Note: Although trusted OS-Application can be forcibly terminated by Tasks/Interrupts of other trusted OS-Applications it is not recommended. This may have further impacts, e.g. to users who are currently part of such an OS-Application via a

**[SWS\_Os\_00536]** ⌈Availability of TerminateApplication(): Available in

TerminateApplication() shall return E\_OS\_STATE. ⌋ ( )

**[SWS\_Os\_00535]** ⌈Caveats of TerminateApplication():

StatusType AllowAccess (

only terminate their owning OS-Application. ⌋ ( )

E\_OS\_STATE. ⌋ ( )

shall return E\_OK.⌋ ( )

service is not available.

CallTrustedFunction() call.

Scalability Classes 3 and 4. ⌋ ( )

<span id="page-172-0"></span>**8.4.21 AllowAccess**

**[SWS\_Os\_00501]**⌈

*Service ID [hex]* 0x13

*Syntax*

*Service Name* AllowAccess

*Sync/Async* Synchronous

 void )

E\_OS\_STATE:The OS-Application of the caller is in the wrong

174 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Reentrancy* Reentrant

*Parameters (in)* None

*(inout)* None

*(out)* None

*Available via* Os.h

E\_OS\_STATE. ⌋ ( )

and 4. ⌋ ( )

*Syntax*

<span id="page-173-0"></span>**8.4.22 GetApplicationState**

*Service Name* GetApplicationState

)

**[SWS\_Os\_00499]**⌈

*Service ID [hex]* 0x14

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Return value* StatusType

E\_OK: No errors

*Description* This service sets the own state of an OS-Application from APPLICATION\_ RESTARTING to APPLICATION\_ACCESSIBLE.

**[SWS\_Os\_00497]** ⌈If the state of the OS-Application of the caller of AllowAccess() is not APPLICATION\_RESTARTING AllowAccess() shall return

**[SWS\_Os\_00498]** ⌈If the state of the OS-Application of the caller of AllowAccess() is APPLICATION\_RESTARTING, AllowAccess() shall set the state to APPLICATION\_ACCESSIBLE and allow other OS-Applications to access the

**[SWS\_Os\_00547]** ⌈Availability of AllowAccess(): Available in Scalability Classes 3

StatusType GetApplicationState ( ApplicationType Application, ApplicationStateRefType Value

*Parameters (in)* Application The OS-Application from which the state is requested

state

configured objects of the callers OS-Application. ⌋ ( )

*Parameters* 

*Parameters* 

⌋()

E\_OS\_ID: <Application> is not valid (only in EXTENDED status)

175 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Return value* uint32 Number of cores activated by the StartCore function (see below)

*Description* The function returns the number of cores activated by the StartCore function.

This function might be a macro.

*Parameters (inout)* None

*Available via* Os.h

<Application> in <Value>.⌋ ( )

<span id="page-174-0"></span>**8.4.23 GetNumberOfActivatedCores**

*Service Name* GetNumberOfActivatedCores

 void )

Classes 3 and 4. ⌋ ( )

**[SWS\_Os\_00672]**⌈

*Service ID [hex]* 0x15

*Parameters (in)* None

*(inout)* None

*(out)* None

*Parameters* 

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

⌋()

*Parameters (out)* Value The current state of the application

valid GetApplicationState() shall return E\_OS\_ID. ⌋ ( )

*Description* This service returns the current state of an OS-Application.

**[SWS\_Os\_00495]** ⌈If the <Application> in a call of GetApplicationState() is not

**[SWS\_Os\_00496]** ⌈If the parameters in a call of GetApplicationState() are valid, GetApplicationState() shall return the state of OS-Application

**[SWS\_Os\_00537]** ⌈Availability of GetApplicationState(): Available in Scalability

uint32 GetNumberOfActivatedCores (

*Return value* StatusType E\_OK: No errors

176 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00675]** ⌈The function GetCoreID shall return the unique logical CoreID of the core on which the function is called. The mapping of physical cores to logical

The function GetNumberOfActivatedCores shall be callable from within a TASK

**[SWS\_Os\_00673]** ⌈The return value of GetNumberOfActivatedCores shall be

less or equal to the configured value of "OsNumberOfCores". ⌋ (SRS\_Os\_80001)

CoreIdType GetCoreID (

*Return value* CoreIdType The return value is the unique ID of the core.

*Description* The function returns a unique core identifier.

CoreIDs is implementation specific. ⌋ (SRS\_Os\_80001)

and an ISR cat 2. Otherwise the behavior is unspecified.

 void )

*Available via* Os.h

⌋(SRS\_Os\_80001)

<span id="page-175-0"></span>**8.4.24 GetCoreID**

**[SWS\_Os\_00674]**⌈

*Syntax*

*Service Name* GetCoreID

*Service ID [hex]* 0x16

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Os.h

⌋(SRS\_Os\_80001)

<span id="page-175-1"></span>**8.4.25 StartCore**

*Service* 

**[SWS\_Os\_00676]**⌈

*Name* StartCore

*Syntax* void StartCore (

*Sync/Async* Synchronous

*Reentrancy* Reentrant

Return value of the function in extended status: E\_OK: No Error E\_OS\_ID: Core ID is invalid. E\_OS\_ACCESS: The function was called after starting

the OS. E\_OS\_STATE: The Core is already activated.

**[SWS\_Os\_00677]** ⌈The function StartCore shall start one core that shall run under

the control of the AUTOSAR OS. ⌋ (SRS\_Os\_80006, SRS\_Os\_80026, SRS\_Os\_80027)

**[SWS\_Os\_00678]** ⌈Calls to the StartCore function after StartOS() shall

**[SWS\_Os\_00679]** ⌈If the parameter CoreIDs refers to a core that was already started by the function StartCore the related core is ignored and E\_OS\_STATE

**[SWS\_Os\_00680]** ⌈If the parameter CoreID refers to a core that was already started by the function StartNonAutosarCore the related core is ignored and E\_OS\_STATE shall be returned. ⌋ (SRS\_Os\_80006, SRS\_Os\_80026, SRS\_Os\_80027)

**[SWS\_Os\_00681]** ⌈There is no call to the ErrorHook() if an error occurs during

shall be returned. ⌋ (SRS\_Os\_80006, SRS\_Os\_80026, SRS\_Os\_80027)

StartCore();⌋ (SRS\_Os\_80006, SRS\_Os\_80026, SRS\_Os\_80027)

return with E\_OS\_ACCESS and the core shall not be started. ⌋ (SRS\_Os\_80006,

function StartOS shall be called on the core.

⌋(SRS\_Os\_80006, SRS\_Os\_80026, SRS\_Os\_80027)

Return value of the function in standard status E\_OK: No Error

It is not supported to call this function after StartOS(). The function starts the core specified by the parameter CoreID. The OUT parameter allows the caller to check whether the operation was successful or not. If a core is started by means of this

177 of 342 Document ID 34: AUTOSAR\_SWS\_OS

 CoreIdType CoreID, StatusType\* Status

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*(in)* CoreID Core identifier

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* Status

*Return value* None

*Available via* Os.h

SRS\_Os\_80026, SRS\_Os\_80027)

*[hex]* 0x17

178 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00685]** ⌈If the parameter CoreID refers to an unknown core the function

**[SWS\_Os\_00683]** ⌈The function StartNonAutosarCore shall start a core that is not controlled by the AUTOSAR OS. ⌋ (SRS\_Os\_80006, SRS\_Os\_80026, SRS\_Os\_80027)

**[SWS\_Os\_00684]** ⌈If the parameter CoreID refers to a core that was already started by the function StartNonAutosarCore has no effect and sets "Status" to

StartNonAutosarCore has no effect and sets "Status" to E\_OS\_ID. ⌋

Return value of the function in standard status: E\_OK: No Error E\_OS\_ ID: Core ID is invalid. E\_OS\_STATE: The Core is already activated. Return value of the function in extended status E\_OK: No Error

The function starts the core specified by the parameter CoreID. It is allowed to call this function after StartOS(). The OUT parameter allows the caller to check whether the operation was successful or not. It is not allowed to call StartOS on cores activated by StartNonAutosarCore. Otherwise the behaviour is unspecified.

<span id="page-177-0"></span>**8.4.26 StartNonAutosarCore**

*Name* StartNonAutosarCore

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*(in)* CoreID Core identifier

void StartNonAutosarCore (

 CoreIdType CoreID, StatusType\* Status

⌋(SRS\_Os\_80006, SRS\_Os\_80026, SRS\_Os\_80027)

E\_OS\_STATE. ⌋ (SRS\_Os\_80006, SRS\_Os\_80026, SRS\_Os\_80027)

(SRS\_Os\_80006, SRS\_Os\_80026, SRS\_Os\_80027)

**[SWS\_Os\_00682]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* Status

*Return value* None

*Available via* Os.h

<span id="page-177-1"></span>**8.4.27 GetSpinlock**

**[SWS\_Os\_00686]**⌈

*[hex]* 0x18

179 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Available via* Os.h

⌋(SRS\_Os\_80021)

⌋ (SRS\_Os\_80021)

available. ⌋ (SRS\_Os\_80021)

*(inout)* None

*(out)* None

*Return value* Status-

Type

*(in)*

*[hex]* 0x19

*Name* GetSpinlock

)

*Sync/Async* Synchronous

Spinlock

*Reentrancy* Reentrant

StatusType GetSpinlock ( SpinlockIdType SpinlockId

Id The value refers to the spinlock instance that shall be locked.

E\_OK - In standard and extended status : No Error E\_OS\_ID - In extended status: The SpinlockId is invalid

TASK on the same core. This would cause a deadlock.

different spinlock in a way that may cause a deadlock.

GetSpinlock tries to occupy a spin-lock variable. If the function returns, either the lock is successfully taken or an error has occurred. The spinlock mechanism is an

active polling mechanism. The function does not cause a de-scheduling.

**[SWS\_Os\_00687]** ⌈The function GetSpinlock shall occupy a spinlock. If the spinlock is already occupied the function shall busy wait until the spinlock becomes

**[SWS\_Os\_00688]** ⌈The function GetSpinlock shall return E\_OK if no error was detected. The spinlock is now occupied by the calling TASK/ISR2 on the calling core.

**[SWS\_Os\_00689]** ⌈The function GetSpinlock shall return E\_OS\_ID if the

E\_OS\_INTERFERENCE\_DEADLOCK if the spinlock referred by the parameter

**[SWS\_Os\_00690]** ⌈The function GetSpinlock shall return

parameter SpinlockID refers to a spinlock that does not exist. ⌋ (SRS\_Os\_80021)

E\_OS\_INTERFERENCE\_DEADLOCK - In extended status: A TASK tries to occupy the spinlock while the lock is already occupied by a

E\_OS\_NESTING\_DEADLOCK - In extended status: A TASK tries to occupy the spinlock while a TASK on the same core is holding a

E\_OS\_ACCESS - In extended status: The spinlock cannot be accessed.

180 of 342 Document ID 34: AUTOSAR\_SWS\_OS

E\_OK - In standard and extended status: No Error E\_OS\_ID - In extended status: The SpinlockId is invalid.

E\_OS\_STATE - In extended status: The Spinlock is not occupied by

E\_OS\_NOFUNC - In extended status: Attempt to release a spinlock

E\_OS\_ACCESS - In extended status: The Spinlock cannot be

*(in)* SpinlockId The value refers to the spinlock instance that shall be locked.

SpinlockID is already occupied by a TASK/ISR2 on the same core. ⌋

E\_OS\_NESTING\_DEADLOCK if the sequence by which multiple spinlocks are

occupied at the same time on one core do not comply with the configured order. ⌋

**[SWS\_Os\_00692]** ⌈The function GetSpinlock shall return E\_OS\_ACCESS if the

accessing OS-Application was not listed in the configuration (OsSpinlock). ⌋

**[SWS\_Os\_00693]** ⌈It shall be allowed to call the function GetSpinlock while

**[SWS\_Os\_00694]** ⌈It shall be allowed to call the function GetSpinlock while a

**[SWS\_Os\_00691]** ⌈The function GetSpinlock shall return

StatusType ReleaseSpinlock ( SpinlockIdType SpinlockId

the TASK

accessed.

(SRS\_Os\_80021)

(SRS\_Os\_80021)

(SRS\_Os\_80021)

<span id="page-179-0"></span>**8.4.28 ReleaseSpinlock**

*Name* ReleaseSpinlock

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

**[SWS\_Os\_00695]**⌈

*[hex]* 0x1a

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* StatusType

interrupts are disabled. ⌋ (SRS\_Os\_80021)

RESOURCE is occupied. ⌋ (SRS\_Os\_80021)

while another spinlock (or resource) has to be released before.

ReleaseSpinlock releases a spinlock variable that was occupied before. Before terminating a TASK all spinlock variables that have been occupied with Get Spinlock() shall be released. Before calling WaitEVENT all Spinlocks shall be

**[SWS\_Os\_00696]** ⌈The function ReleaseSpinlock shall release a spinlock that has been occupied by the same (calling) TASK. If the related GetSpinlock call used configured locks (ECUC\_Os\_01038) the function shall also perform the undo of

**[SWS\_Os\_00697]** ⌈The function ReleaseSpinlock shall return E\_OK if no error was detected. The spinlock is now free and can be occupied by the same or other

**[SWS\_Os\_00698]** ⌈The function ReleaseSpinlock shall return E\_OS\_ID if the parameter SpinlockID refers to a spinlock that does not exist. ⌋ (SRS\_Os\_80021)

**[SWS\_Os\_00699]** ⌈The function ReleaseSpinlock shall return E\_OS\_STATE if the parameter SpinlockID refers to a spinlock that is not occupied by the calling TASK.

**[SWS\_Os\_00700]** ⌈The function ReleaseSpinlock shall return E\_OS\_ACCESS if the TASK has no access to the spinlock referred by the parameter SpinlockID⌋

**[SWS\_Os\_00701]** ⌈The function ReleaseSpinlock shall return E\_OS\_NOFUNC if the TASK tries to release a spinlock while another spinlock (or resource) has to be

released before. No functionality shall be performed. ⌋ (SRS\_Os\_80021)

StatusType TryToGetSpinlock ( SpinlockIdType SpinlockId, TryToGetSpinlockType\* Success

*Description*

*Available via* Os.h

⌋(SRS\_Os\_80021)

released.

the used lock.⌋ (SRS\_Os\_80021)

TASKs. ⌋ (SRS\_Os\_80021)

⌋ (SRS\_Os\_80021)

(SRS\_Os\_80021)

<span id="page-180-0"></span>**8.4.29 TryToGetSpinlock**

*Name* TryToGetSpinlock

)

**[SWS\_Os\_00703]**⌈

*Service* 

*Syntax*

181 of 342 Document ID 34: AUTOSAR\_SWS\_OS

182 of 342 Document ID 34: AUTOSAR\_SWS\_OS

Id The value refers to the spinlock instance that shall be locked.

E\_OK - In standard and extended status: No Error E\_OS\_ID - In extended status: The SpinlockId is invalid.

TASK on the same core. This would cause a deadlock.

TryToGetSpinlock has the same functionality as GetSpinlock with the difference that if the spinlock is already occupied by a TASK on a different core the function sets

E\_OS\_INTERFERENCE\_DEADLOCK - In extended status: A TASK tries to occupy the spinlock while the lock is already occupied by a

E\_OS\_NESTING\_DEADLOCK - In extended status: A TASK tries to occupy a spinlock while holding a different spinlock in a way that may

E\_OS\_ACCESS - In extended status: The spinlock cannot be accessed.

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Available via* Os.h

⌋(SRS\_Os\_80021)

⌋ (SRS\_Os\_80021)

be returned. ⌋ (SRS\_Os\_80021)

*(inout)* None

*Return value* Status-

Type

*(in)*

*[hex]* 0x1b

*Sync/Async* Synchronous

Spinlock

*(out)* Success Returns if the lock has been occupied or not

cause a deadlock.

the OUT parameter "Success" and returns with E\_OK.

**[SWS\_Os\_00704]** ⌈The function TryToGetSpinlock shall atomically test the

availability of the spinlock and if available occupy it. The result of success is returned.

**[SWS\_Os\_00705]** ⌈The function TryToGetSpinlock shall set the OUT parameter "Success" to TRYTOGETSPINLOCK\_SUCCESS if the spinlock was successfully occupied, and TRYTOGETSPINLOCK\_NOSUCCESS if not. In both cases E\_OK shall

**[SWS\_Os\_00706]** ⌈If the function TryToGetSpinlock does not return E\_OK, the

**[SWS\_Os\_00707]** ⌈The function TryToGetSpinlock shall return E\_OS\_ID if the parameter SpinlockID refers to a spinlock that does not exist. ⌋ (SRS\_Os\_80021)

OUT parameter "Success" shall be undefined. ⌋ (SRS\_Os\_80021)

*Reentrancy* Reentrant

183 of 342 Document ID 34: AUTOSAR\_SWS\_OS

function will force other cores into a shutdown.

After this service the OS on all AUTOSAR cores is shut down. Allowed at TASK level and ISR level and also internally by the OS. The function will never return. The

*(in)* Error <Error> needs to be a valid error code supported by the AUTOSAR OS.

**[SWS\_Os\_00708]** ⌈The function TryToGetSpinlock shall return

**[SWS\_Os\_00709]** ⌈The function TryToGetSpinlock shall return

(SRS\_Os\_80021)

interrupts are disabled. ⌋ (SRS\_Os\_80021)

<span id="page-182-0"></span>**8.4.30 ShutdownAllCores**

*Service Name* ShutdownAllCores

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

*Available via* Os.h

**[SWS\_Os\_00713]**⌈

*[hex]* 0x1c

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

a RESOURCE is occupied. ⌋ (SRS\_Os\_80021)

void ShutdownAllCores ( StatusType Error

different spinlock in a way that may cause a deadlock. ⌋ (SRS\_Os\_80021)

E\_OS\_INTERFERENCE\_DEADLOCK if the spinlock referred by the parameter

SpinlockID is already occupied by a TASK on the same core. ⌋ (SRS\_Os\_80021)

E\_OS\_NESTING\_DEADLOCK if a TASK tries to occupy a spinlock while holding a

**[SWS\_Os\_00710]** ⌈The function TryToGetSpinlock shall return E\_OS\_ACCESS if

**[SWS\_Os\_00711]** ⌈It shall be allowed to call the function TryToGetSpinlock while

**[SWS\_Os\_00712]** ⌈It shall be allowed to call the function TryToGetSpinlock while

the TASK has no access to the spinlock referred by the parameter SpinlockID⌋

184 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00714]** ⌈A Synchronized shutdown shall be triggered by the API function

**[SWS\_Os\_00715]** ⌈ShutdownAllCores shall not return. ⌋ (SRS\_Os\_80007)

CoreID selects the core which idle mode is set

E\_OK: No Error

default idle mode on each core is IDLE\_NO\_HALT.

Mode

IdleMode the mode which shall be performed during idle time

E\_OS\_ID (only EXTENDED status): Invalid core and/or invalid idle

This API allows the caller to select the idle mode action which is performed during idle time of the OS (e.g. if no Task/ISR is active). It can be used to implement energy savings. The real idle modes are hardware dependent and not standardized. The

code the call shall be ignored. ⌋ (SRS\_Os\_80007)

StatusType ControlIdle ( CoreIdType CoreID, IdleModeType IdleMode

**[SWS\_Os\_00716]** ⌈If ShutdownAllCores is called from non trusted

⌋(SRS\_Os\_80007)

<span id="page-183-0"></span>**8.4.31 ControlIdle**

**[SWS\_Os\_00769]**⌈

*Name* ControlIdle

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Available via* Os.h

*Return value* StatusType

*(in)*

*[hex]* 0x1d

ShutdownAllCores. ⌋ (SRS\_Os\_80007)

185 of 342 Document ID 34: AUTOSAR\_SWS\_OS

Value content of the given memory location (<Address>)

E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

**[SWS\_Os\_00770]** ⌈The function ControlIdle shall return E\_OK if no error was

[**SWS\_Os\_00802**]⌈ If the core (given by CoreID) is already in another idle mode (different to the given IdleMode) the new IdleMode shall become effective the next

**[SWS\_Os\_00771]** ⌈The function ControlIdle shall return E\_OS\_ID if the parameter CoreID or IdleMode is invalid (e.g. refered core does not exist; idlemode is not known). In single core systems the check of CoreID shall be

detected and the parameters are valid⌋ (SRS\_Os\_80023)

time that core enters the idle mode.⌋ (SRS\_Os\_80023)

 AreaIdType Area, const uint8\* Address, uint8\* ReadValue

Address memory address

StatusType ReadPeripheral8 (

Area hardware peripheral area reference

E\_OK No error

the given

(EXTENDED status)

(EXTENDED status)

*Description* This service returns the content of a given memory location (<Address>).

omitted.⌋ (SRS\_Os\_80023)

<span id="page-184-0"></span>**8.4.32 ReadPeripheralX**

*Service Name* ReadPeripheral8

)

**[SWS\_Os\_91013]**⌈

*Service ID [hex]* 0x28

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Parameters (out)* Read

*Return value* Status-

*Available via* Os.h

⌋(SRS\_Os\_11005)

Type

*Syntax*

186 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_91015]**⌈

*Service ID [hex]* 0x29

*(inout)* None

*Parameters (out)* Read

*Return value* Status-

*Available via* Os.h

⌋(SRS\_Os\_11005)

**[SWS\_Os\_91014]**⌈

*Service ID [hex]* 0x2a

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Service Name* ReadPeripheral32

)

Type

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Service Name* ReadPeripheral16

)

StatusType ReadPeripheral16 (

Area hardware peripheral area reference

E\_OK No error

the given

StatusType ReadPeripheral32 (

 const uint32\* Address, uint32\* ReadValue

AreaIdType Area,

*Parameters (in)* Area hardware peripheral area reference

(EXTENDED status)

(EXTENDED status)

*Description* This service returns the content of a given memory location (<Address>).

Value content of the given memory location (<Address>)

E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

 const uint16\* Address, uint16\* ReadValue

Address memory address

AreaIdType Area,

187 of 342 Document ID 34: AUTOSAR\_SWS\_OS

Address memory address

E\_OK No error

the given

StatusType WritePeripheral8 (

Area hardware peripheral area reference

Value value to be written at the memory address

E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

E\_OK No error

(EXTENDED status)

(EXTENDED status)

 AreaIdType Area, uint8\* Address, uint8 WriteValue

Address memory address

(EXTENDED status)

(EXTENDED status)

*Description* This service returns the content of a given memory location (<Address>).

Value content of the given memory location (<Address>)

E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

*Parameters* 

*(inout)* None

*Parameters (out)* Read

*Return value* Status-

*Available via* Os.h

<span id="page-186-0"></span>**8.4.33 WritePeripheralX**

*Service Name* WritePeripheral8

)

⌋(SRS\_Os\_11005)

**[SWS\_Os\_91010]**⌈

*Service ID [hex]* 0x2b

*(inout)* None

*Parameters (out)* Write

*Return value* Status-

Type

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

Type

188 of 342 Document ID 34: AUTOSAR\_SWS\_OS

the given

StatusType WritePeripheral16 (

Area hardware peripheral area reference

Value value to be written at the memory address

E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

E\_OK No error

the given

StatusType WritePeripheral32 (

 AreaIdType Area, uint32\* Address, uint32 WriteValue

(EXTENDED status)

(EXTENDED status)

*Description* This service writes the <value> to a given memory location (<memory

 AreaIdType Area, uint16\* Address, uint16 WriteValue

Address memory address

address>).

*Available via* Os.h

⌋(SRS\_Os\_11005)

**[SWS\_Os\_91012]**⌈

*Service ID [hex]* 0x2c

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Parameters (out)* Write

*Return value* Status-

*Available via* Os.h

⌋(SRS\_Os\_11005)

**[SWS\_Os\_91011]**⌈

*Syntax*

*Service Name* WritePeripheral32

Type

address>).

*Syntax*

*Service Name* WritePeripheral16

)

*Description* This service writes the <value> to a given memory location (<memory

189 of 342 Document ID 34: AUTOSAR\_SWS\_OS

Area hardware peripheral area reference

Address memory address

)

Area hardware peripheral area reference

E\_OK No error

the given

StatusType ModifyPeripheral8 (

 AreaIdType Area, uint8\* Address, uint8 Clearmask, uint8 Setmask

(EXTENDED status)

(EXTENDED status)

*Description* This service writes the <value> to a given memory location (<memory

Value content of the given memory location (<Address>)

E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

Address memory address

*Service ID [hex]* 0x2d

*(inout)* None

*Parameters (out)* Write

*Return value* Status-

*Available via* Os.h

<span id="page-188-0"></span>**8.4.34 ModifyPeripheralX**

*Service Name* ModifyPeripheral8

)

⌋(SRS\_Os\_11005)

**[SWS\_Os\_91016]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x2e

*Sync/Async* Synchronous

*Reentrancy* Reentrant

Type

address>).

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Reentrant

190 of 342 Document ID 34: AUTOSAR\_SWS\_OS

E\_OS\_ID Area id is out of range (EXTENDED status)

Clearmask memory address will be modified by an bit-AND

Setmask memory address will be modified by an bit-OR

Clearmask memory address will be modified by an bit-AND

Setmask memory address will be modified by an bit-OR

E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

E\_OK No error

the given

StatusType ModifyPeripheral16 (

Area hardware peripheral area reference

Address memory address

 AreaIdType Area, uint16\* Address, uint16 Clearmask, uint16 Setmask

(EXTENDED status)

(EXTENDED status)

*Description* This service modifies a given memory location (<memory address>) with the formula: \*<Address> = ((\*<Address> & <clearmask>) | <setmask>)

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* Os.h

⌋(SRS\_Os\_11005)

**[SWS\_Os\_91018]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* StatusType E\_OK No error

*(in)*

*[hex]* 0x35

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name* ModifyPeripheral16

)

*Return value* StatusType

E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

(EXTENDED status)

(EXTENDED status)

*Description* This service modifies a given memory location (<memory address>) with the formula: \*<Address> = ((\*<Address> & <clearmask>) | <setmask>)

the given

StatusType ModifyPeripheral32 (

Area hardware peripheral area reference

E\_OK No error

the given

(EXTENDED status)

(EXTENDED status)

*Description* This service modifies a given memory location (<memory address>) with the formula: \*<Address> = ((\*<Address> & <clearmask>) | <setmask>)

Clearmask memory address will be modified by an bit-AND

Setmask memory address will be modified by an bit-OR

E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

Address memory address

 AreaIdType Area, uint32\* Address, uint32 Clearmask, uint32 Setmask

*Available via* Os.h

⌋(SRS\_Os\_11005)

**[SWS\_Os\_91017]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* Os.h

*Return value* StatusType

*(in)*

*[hex]* 0x2f

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name* ModifyPeripheral32

)

191 of 342 Document ID 34: AUTOSAR\_SWS\_OS

192 of 342 Document ID 34: AUTOSAR\_SWS\_OS

StatusType DisableInterruptSource (

⌋(SRS\_Os\_11005)

**[SWS\_Os\_91020]**⌈

*[hex]* 0x31

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Service ID* 

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* Os.h

<span id="page-191-1"></span>**8.4.36 DisableInterruptSource**

*Service Name* DisableInterruptSource

)

ISRType ISRID

⌋(SRS\_Os\_11011)

**[SWS\_Os\_91019]**⌈

*Syntax*

*Return value* StatusType

<span id="page-191-0"></span>**8.4.35 EnableInterruptSource**

*Service Name* EnableInterruptSource

)

Clear Pending

ISRType ISRID,

boolean ClearPending

StatusType EnableInterruptSource (

ISRID The ID of a category 2 ISR.

E\_OK No error.

(EXTENDED status)

*Description* Enables the interrupt source by modifying the interrupt controller registers. Additionally it may clear the interrupt pending flag

passed in ISRID (Service Protection)

status)

(FALSE).

Defines whether the pending flag shall be cleared (TRUE) or not

E\_OS\_ID ISRID is not a valid category 2 ISR identifier (EXTENDED

E\_OS\_ACCESS The calling application is not the owner of the ISR

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ID ISRID is not a valid category 2 ISR identifier (EXTENDED

E\_OS\_ACCESS The calling application is not the owner of the ISR

E\_OS\_CALLEVEL Wrong call context of the API function

193 of 342 Document ID 34: AUTOSAR\_SWS\_OS

E\_OS\_ID ISRID is not a valid category 2 ISR identifier (EXTENDED

E\_OS\_ACCESS The calling application is not the owner of the ISR

E\_OS\_CALLEVEL Wrong call context of the API function

*Service ID [hex]* 0x30

*(inout)* None

*(out)* None

*Return value* Status-

*Available via* Os.h

<span id="page-192-0"></span>**8.4.37 ClearPendingInterrupt**

*Service Name* ClearPendingInterrupt

)

ISRType ISRID

*Parameters (in)* ISRID The ID of a category 2 ISR.

⌋(SRS\_Os\_11011)

**[SWS\_Os\_91021]**⌈

*Service ID [hex]* 0x32

*(inout)* None

*(out)* None

*Return value* Status-

Type

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Parameters* 

*Parameters* 

Type

*Parameters* 

*Parameters* 

*Sync/Async* Synchronous

*Parameters (in)* ISRID The ID of a category 2 ISR.

E\_OK No error.

(EXTENDED status)

StatusType ClearPendingInterrupt (

E\_OK No error.

(EXTENDED status)

status)

passed in ISRID (Service Protection)

*Description* Disables the interrupt source by modifying the interrupt controller registers.

status)

*Reentrancy* Reentrant

194 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00818]**⌈ Availability of ActivateTaskAsyn(): Available in systems

Note: If during the task activation an error occurs, and the caller is already gone (e.g. callers OS-Application is already terminated, OR callers core is shutting down OR ...)

Asynchronous version of the ActivateTask() function. Intended to be used for cross core task activation. Possible errors are not returned to the caller, but may be

passed in ISRID (Service Protection)

*Description* Clears the interrupt pending flag by modifying the interrupt controller registers.

*Available via* Os.h

<span id="page-193-0"></span>**8.4.38 ActivateTaskAsyn**

*Service Name* ActivateTaskAsyn

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

*Available via* Os.h

⌋(SRS\_Os\_80015)

void ActivateTaskAsyn (

*(in)* id The id of the task to be activated

reported via error hooks.

which support OS-Applications. ⌋ (SRS\_Os\_80015)

calls to error hooks are dropped and no reporting is done.

TaskType id

⌋(SRS\_Os\_11011)

**[SWS\_Os\_91022]**⌈

*[hex]* 0x33

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

195 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00819]**⌈ Availability of SetEventAsyn(): Available in systems which

Note: If during the event setting an error occurs and the caller is already gone (e.g. callers OS-Application is already terminated, OR callers core is shutting down OR ...)

Asynchronous version of the SetEvent() function. Intended to be used for cross core event setting. Possible errors are not returned to the caller, but may be

<span id="page-194-0"></span>**8.4.39 SetEventAsyn**

*Service Name* SetEventAsyn

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

void SetEventAsyn ( TaskType id, EventMaskType m

id The id of the task to be activated

m Mask of the events to be set

reported via error hooks.

support OS-Applications. ⌋ (SRS\_Os\_80015)

<span id="page-194-1"></span>calls to error hooks are dropped and no reporting is done.

In this chapter all types included from the following modules are listed:

*Module Header File Imported Type*

**[SWS\_Os\_91023]**⌈

*[hex]* 0x34

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

**8.5 IOC**

**[]**⌈

<span id="page-194-2"></span>**8.5.1 Imported types** 

*(inout)* None

*(out)* None

*Return value* None

*Available via* Os.h

⌋(SRS\_Os\_80015)

*(in)*

Annotation

**within the IOC** 

**data reception.**

**used to identify error cases without error specification.**

**In case of "event" (queued) semantic, the internal buffer** 

**communication service is full (Case: Receiver slower than sender). This error produces additionally an Overlayed Error on the receiver side at the next** 

**In case of "event" (queued) semantic, this Overlayed Error indicates that the IOC service refuses an IocSend request due to internal buffer overflow.** 

**In case of "event" (queued) semantic, no data is available for reception.**

196 of 342 Document ID 34: AUTOSAR\_SWS\_OS

Std Std\_Types.h Std\_ReturnType

**[SWS\_Os\_00827]**⌈ If an ImplementationDataType is defined with the typeEmitter

**[SWS\_Os\_00828]**⌈ If an ImplementationDataType is defined with the typeEmitter !=

empty or set to RTE and is used for IOC communication, the IOC shall include

RTE and does end with ".h" and is used for IOC communication, the IOC shall

Type Errorname /

**Std\_ReturnType RTE\_E\_LIMIT / 130**

**Std\_ReturnType Overlayed Error**

**Std\_ReturnType RTE\_E\_NO\_DATA / 131**

**/ 64**

Value

**Std\_ReturnType RTE\_E\_OK / 0 No error occurred**

**RTE\_E\_LOST\_DATA**

**Std\_ReturnType RTE\_E\_NOK / 1 Error occurred. Shall be** 

⌋()

<span id="page-195-1"></span>None

Rte\_Type.h ⌋ (SRS\_Os\_80020)

<span id="page-195-0"></span>**8.5.2 Type definitions**

Name Communic

ation

**SND/RCV**

**SND/RCV**

**SND**

**Queued RCV**

**Queued RCV**

**8.5.3 Constants**

IOC\_E\_OK **All,** 

IOC\_E\_NOK **All**

IOC\_E\_LOST\_D

IOC\_E\_NO\_DAT

ATA

A

IOC\_E\_LIMIT **Queued**

include specified header file. ⌋ (SRS\_Os\_80020)

197 of 342 Document ID 34: AUTOSAR\_SWS\_OS

[**SWS\_Os\_00805**]:⌈ The optional length parameter of the API shall be generated if the VariableDataPrototype is of type dynamic and no size indicator is used in the

according ApplicationArrayDataType.⌋ (SRS\_Os\_80020)

 void )

void IocInit() (

*Description* This service initializes the data structures of the IOC. **Tags:**atp.Status=draft

IocSend API call is generated for "events" (queued) semantics.

[uint16 numberOfBytesIN]

The IocWrite API call is generated for "data" (unqueued) semantics and the

Std\_ReturnType IocSend\_<IocId>[\_<SenderId>] (

<span id="page-196-0"></span>**8.5.4 Function definitions**

**8.5.4.1 IocInit (DRAFT)**

*Syntax*

⌋()

**[SWS\_Os\_91026]**{DRAFT} ⌈

*Service ID [hex]* 0x35

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Ioc.h

**8.5.4.2 IocSend/IocWrite**

*Name* IocSend\_<IocId>[\_<SenderId>]

<Data> IN,

)

**[SWS\_Os\_00718]**⌈

*[hex]* 0x1e

*Service* 

*Syntax*

*Service ID* 

*Service Name* IocInit() (draft)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

This function is generated individually for each sender. The individual function is not reentrant (if called from different runnable entities that belong to the same sender),

IOC\_E\_OK: The data has been passed successfully to the

Performs an "explicit" sender-receiver transmission of data elements with "event" semantic for a unidirectional 1:1 or N:1 communication between OS-Applications

<SenderId> is used only in N:1 communication. Together with <IocId>, it uniquely identifies the sender. It is separated from <IocId> with an underscore. In case of 1:1

buffer or is equal zero, so no data is send.

<IocId> is a unique identifier that references a unidirectional 1:1 or N:1

IOC\_E\_LIMIT: IOC internal communication buffer is full (Case:

Receiver is slower than sender). This error produces an IOC\_E\_LOST\_ DATA Overlayed Error on the receiver side at the next data reception. IOC\_E\_LENGTH: The <numberOfBytesIN> exceeds either the internal

Data value to be sent over a communication identified by the <IocId>. The parameter will be passed by value for primitive data elements and

Example: Std\_ReturnType IocSend\_RTE\_25 (const uint32 UI\_Value); Std\_ReturnType IocSend\_RTE\_42 (const TASKParams3 \*pStr\_Value);

but different functions can be called in parallel.

by reference for all other types.

BytesIN (optional) number of bytes to be send

communication service.

located on the same or on different cores.

communication, it shall be omitted.

[uint16 numberOfBytesIN]

198 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Reentrancy* This function is generated individually for each sender. The individual function is not

reentrant (if called from different runnable entities that belong to the same sender),

Std\_ReturnType IocWrite\_<IocId>[\_<SenderId>] (

*Sync/Async* Asynchronous

IN

numberOf

Std\_- Return-Type

communication.

*Name* IocWrite\_<IocId>[\_<SenderId>]

<Data> IN,

)

*Sync/Async* Asynhronous

*Reentrancy*

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

*Available via* Ioc.h

⌋(SRS\_Os\_80020)

**[SWS\_Os\_91003]**⌈

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x1f

*(inout)* None

*(out)* None

*(in)*

Data value to be sent over a communication identified by the <IocId>. The parameter will be passed by value for primitive data elements and

Example: Std\_ReturnType IocWrite\_RTE\_25 (const uint32 UI\_Value); Std\_ReturnType IocWrite\_RTE\_42 (const TASKParams3 \*pStr\_

IOC\_E\_OK: The data has been passed successfully to the

internal buffer or is equal zero, so no data is send.

<IocId> is a unique identifier that references a unidirectional 1:1 or N:1

**[SWS\_Os\_00719]** ⌈IocSend/IocWrite is asynchronous in that way it shall not have to wait for the reception of the data on the receiving side to return from

**[SWS\_Os\_00720]** ⌈The IocSend/IocWrite function shall not return until the data given in parameter have been completely physically sent over the communication

For example in case of communication over shared RAM, an IocSend/IocWrite

**[SWS\_Os\_00721]** ⌈In case of "event" (queued) semantic, the IocSend function shall guarantee the order of delivery. In case of senders from different cores, the order in which messages are received will be determined by the implementation. ⌋

shall return when all data have been copied in the target shared RAM. ⌋

Performs an "explicit" sender-receiver transmission of data elements with "data" semantic for a unidirectional 1:1 or N:1 communication between OS-Applications

<SenderId> is used only in N:1 communication. Together with <IocId>, it uniquely identifies the sender. It is separated from <IocId> with an underscore. In case of 1:1

<numberOfBytesIN> specifies the size of the data to be transmitted (in bytes).

IOC\_E\_LENGTH: The <numberOfBytesIN> exceeds either the

199 of 342 Document ID 34: AUTOSAR\_SWS\_OS

but different functions can be called in parallel.

Value);

by reference for all other types.

BytesIN (optional) number of bytes to be send

communication service.

located on the same or on different cores.

communication, it shall be omitted.

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

⌋()

*General:*

medium.

(SRS\_Os\_80020)

(SRS\_Os\_80020)

*Available via* Ioc.h

execution. ⌋ (SRS\_Os\_80020)

*(inout)* None

*(out)* None

IN

numberOf

Std\_- Return-Type

communication.

*(in)*

200 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00722]** ⌈The IocSend/IocWrite function shall support mechanism to

boundaries of OS-Applications. It has to be generated in case of intra-core and inter-

[**SWS\_Os\_00820**]⌈ The IocSend/IocWrite function shall be wrapped with the

where <IE> is the shortName of the sending OsApplication configured in OsIocSendingOsApplicationRef of the respective OsIocCommunication

The IN <Data> parameter of the IocSend/IocWrite function shall be passed by value for primitive data types, as an pointer to the array base type for arrays and

IocSend/IocWrite function shall guarantee upon return that the parameter is safe

**[SWS\_Os\_00725]** ⌈The IocSend/IocWrite function shall return IOC\_E\_OK if the

**[SWS\_Os\_00726]** ⌈In case of "event" semantic the IocSend function shall return IOC\_E\_LIMIT if an IOC internal transmission buffer became full (Case: Receiver is

If this error occurs the IOC internal buffer could not be filled with the parameter. In that case this error shall produce an IOC\_E\_LOST\_DATA Overlayed Error on the

**[SWS\_Os\_00727]** ⌈In case of "event" semantic the IOC shall configure its internal transmission buffer size with the value of the attribute OsIocBufferLength. ⌋

receiver side at the next data reception (s. SWS\_Os\_00745). ⌋ (SRS\_Os\_80020)

data was passed successfully to the communication service. ⌋ (SRS\_Os\_80020)

slower than sender or/and configured internal IOC buffer size is too small).

For data passed as an pointer to the array base type or by reference, the

The IocSend/IocWrite function shall solve the crossing of the protection

guarantee data-Integrity during transmission.

core communication. ⌋ (SRS\_Os\_80020)

memory allocation keywords mechanism #define OS\_<IE>\_START\_SEC\_CODE

#define OS\_<IE>\_STOP\_SEC\_CODE

by reference for all other types. ⌋ (SRS\_Os\_80020)

#include "Os\_MemMap.h" <IocSend, IocWrite>

#include "Os\_MemMap.h"

channel.⌋ ()

*Parameters:*

**[SWS\_Os\_00723]** ⌈

**[SWS\_Os\_00724]** ⌈

*Returned values:*

*Internal structures:*

(SRS\_Os\_80020)

for re-use.⌋ (SRS\_Os\_80020)

201 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* Performs an "explicit" sender-receiver transmission of data elements with "event"

communication service.

reception.

**8.5.4.3 IocSendGroup/IocWriteGroup**

*Name* IocSendGroup\_<IocId>

 ... )

<Data1> IN1,

<Data2> IN2,

**[SWS\_Os\_00728]**⌈

*Service* 

*Syntax*

*Service ID* 

*Reentrancy*

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(inout)* None

*(out)* None

*(in)*

*[hex]* 0x20

*Sync/Async* Asynchronous

IN1

numberOf

numberOf BytesIN2 --

Std\_- Return-Type

IN2 --

--

The IocWriteGroup API call is generated for "data" (unqueued) semantics and the

This function is generated individually for each sender. The individual function is not reentrant (if called from different runnable entities that belong to the same sender),

simple data elements and by reference for all other types.

IOC\_E\_OK: The data has been passed successfully to the

IOC\_E\_LIMIT: IOC internal communication buffer is full (Case: Receiver is slower than sender). This error produces an IOC\_E\_ LOST\_DATA Overlayed Error on the receiver side at the next data

either the internal buffer or is equal zero, so no data is send.

IOC\_E\_LENGTH: Al least one of the <numberOfBytesIN<x>> exceeds

BytesIN1 (optional) number of bytes for parameter IN1 to be send.

List of parameters with data values to be sent over a communication identified by the <IocId>. The parameters will be passed by value for

Std\_ReturnType IocSendGroup\_RTE\_G1 (const uint32 UI\_Value1, const uint16 Value2, const uint8 Value3, const uint16 Value4);

IocSendGroup API call is generated for "events" (queued) semantics.

Std\_ReturnType IocSendGroup\_<IocId> (

but different functions can be called in parallel.

Example:

[uint16 numberOfBytesIN1],

[uint16 numberOfBytesIN2],

semantic for a unidirectional 1:1 communication between OS-Applications located

This API involves a group of data elements which values are specified in parameter. <IocId> is a unique identifier that references a unidirectional 1:1 communication

The optional parameter <numberOfBytesIN<x>> specifies the size of the data to be

This function is generated individually for each sender. The individual function is not reentrant (if called from different runnable entities that belong to the same sender),

simple data elements and by reference for all other types.

BytesIN1 (optional) number of bytes for parameter IN1 to be send.

List of parameters with data values to be sent over a communication identified by the <IocId>. The parameters will be passed by value for

Std\_ReturnType IocWriteGroup\_RTE\_G1 (const uint32 UI\_Value1, const uint16 Value2, const uint8 Value3, const uint16 Value4);

on the same or on different cores.

transmitted (in bytes) for parameter <IN<x>>.

Std\_ReturnType IocWriteGroup\_<IocId> (

[uint16 numberOfBytesIN1],

[uint16 numberOfBytesIN2],

but different functions can be called in parallel.

Example:

involving many data elements.

*Available via* Ioc.h

⌋(SRS\_Os\_80020)

**[SWS\_Os\_91004]**⌈

*Name* IocWriteGroup\_<IocId>

 ... )

<Data1> IN1,

<Data2> IN2,

*Service* 

*Syntax*

*Service ID* 

*Reentrancy*

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_-

*(in)*

*[hex]* 0x21

*Sync/Async* Asynchronous

IN1

numberOf

numberOf BytesIN2 --

Return-

IN2 --

--

202 of 342 Document ID 34: AUTOSAR\_SWS\_OS

communication service.

IOC\_E\_OK: The data has been passed successfully to the

Type IOC\_E\_LENGTH: Al least one of the <numberOfBytesIN<x>> exceeds either the internal buffer or is equal zero, so no data is send.

Performs an "explicit" sender-receiver transmission of data elements with "data" semantic for a unidirectional 1:1 communication between OS-Applications located

This API involves a group of data elements which values are specified in parameter. <IocId> is a unique identifier that references a unidirectional 1:1 communication

The optional parameter <numberOfBytesIN<x>> specifies the size of the data to be

**[SWS\_Os\_00729]** ⌈IocSendGroup/IocWriteGroup is asynchronous in that way it shall not have to wait for the reception of the data on the receiving side to return

**[SWS\_Os\_00730]** ⌈The IocSendGroup/IocWriteGroup function shall not return

**[SWS\_Os\_00731]** ⌈In case of "event" semantic, the IocSendGroup function shall

**[SWS\_Os\_00732]** ⌈The IocSendGroup/IocWriteGroup function shall support

protection boundaries of OS-Applications. It has to be generated in case of intra-core

The IocSendGroup/IocWriteGroup function shall solve the crossing of the

[**SWS\_Os\_00821**]⌈ The IocSendGroup/IocWriteGroup function shall be

where <IE> is the shortName of the sending OsApplication configured in OsIocSendingOsApplicationRef of the respective OsIocCommunication

until the data given in parameter have been completely physically sent over the communication medium. For example in case of communication over shared RAM, an IocSendGroup/IocWriteGroup shall return when all data have been copied

on the same or on different cores.

transmitted (in bytes) for parameter <IN<x>>.

involving many data elements.

*Description*

⌋()

*General:*

*Available via* Ioc.h

from execution. ⌋ (SRS\_Os\_80020)

in the target shared RAM. ⌋ (SRS\_Os\_80020)

guarantee the order of delivery. ⌋ (SRS\_Os\_80020)

and inter-core communication. ⌋ (SRS\_Os\_80020)

#define OS\_<IE>\_START\_SEC\_CODE

<IocSendGroup, IocWriteGroup>

#define OS\_<IE>\_STOP\_SEC\_CODE

#include "Os\_MemMap.h"

#include "Os\_MemMap.h"

channel.⌋ ()

mechanisms to guarantee data-Integrity during transmission.

wrapped with the memory allocation keywords mechanism

203 of 342 Document ID 34: AUTOSAR\_SWS\_OS

204 of 342 Document ID 34: AUTOSAR\_SWS\_OS

The IN <DataN> parameters of the IocSendGroup/IocWriteGroup function shall be passed by values for primitive data types, as pointer to the array base type for

For data passed as an pointer to the array base type or by reference, the

IocSendGroup/IocWriteGroup function shall guarantee upon return that the

**[SWS\_Os\_00735]** ⌈The IocSendGroup/IocWriteGroup function shall return IOC\_E\_OK if the data was passed successfully to the communication service. ⌋

**[SWS\_Os\_00736]** ⌈In case of "event" semantic the IocSendGroup function shall return IOC\_E\_LIMIT if an IOC internal transmission buffer got full (Case: Receiver

If this error occurs the IOC Internal buffer could not be filled with the parameter. In that case this error produces an IOC\_E\_LOST\_DATA Overlayed Error on the

**[SWS\_Os\_00737]** ⌈In case of "event" semantic the IOC shall configure its internal transmission buffer size with the value of the attribute OsIocBufferLength. ⌋

The IocRead API call is generated for "data" and the IocReceive API call is

is slower than sender or/and configured internal IOC buffer size is too small).

receiver side at the next data reception. ⌋ (SRS\_Os\_80020)

*Syntax* Std\_ReturnType IocReceive\_<IocId> (

<Data> OUT,

*Parameters:*

**[SWS\_Os\_00733]** ⌈

⌋ (SRS\_Os\_80020)

⌋ (SRS\_Os\_80020)

*Returned values:*

(SRS\_Os\_80020)

*Internal structures:*

**8.5.4.4 IocReceive/IocRead**

*Name* IocReceive\_<IocId>

generated for "events".

**[SWS\_Os\_00738]**⌈

*Service* 

(SRS\_Os\_80020)

**[SWS\_Os\_00734]** ⌈

parameter is safe for re-use.

arrays and by references for all other types.

205 of 342 Document ID 34: AUTOSAR\_SWS\_OS

Non Reentrant This function is generated individually for each receiver. The individual function is not reentrant (if called from different runnable entities that belong to the same receiver), but different functions can be called in parallel.

Std\_ReturnType IocRead\_<IocId>[\_<ReceiverId>] (

[uint16\* numberOfBytesOUT]

This function is generated individually for each receiver. The individual function is not reentrant (if called from different runnable entities that belong to the same

(optional) data reference to be filled with the length of the received

IOC\_E\_LOST\_DATA: This Overlayed Error indicates that the IOC communication service refused an IOCSend request from sender due to an internal buffer overflow. There is no error in the data returned in

OUT Data reference to be filled with the received data element.

IOC\_E\_OK: Data was received successfully

IOC\_E\_NO\_DATA: No data is available for reception.

Performs an "explicit" sender-receiver reception of data elements with "event" semantic for a unidirectional communication between OS-Applications located on

<IocId> is a unique identifier that references a unidirectional 1:1 or N:1

receiver), but different functions can be called in parallel.

data element in bytes.

parameter.

[uint16\* numberOfBytesOUT]

the same or on different cores..

communication.

*Name* IocRead\_<IocId>[\_<ReceiverId>]

<Data> OUT,

)

*Sync/Async* Synchronous

)

*Sync/Async* Synchronous

*Service ID* 

*Reentrancy*

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

*Available via* Ioc.h

⌋(SRS\_Os\_80020)

**[SWS\_Os\_91005]**⌈

*[hex]* 0x23

*Parameters* None

*Service* 

*Syntax*

*Service ID* 

*Reentrancy*

*(out)*

*[hex]* 0x22

*(in)* None

*(inout)* None

numberOf BytesOUT

Std\_- Return-Type

OUT Data reference to be filled with the received data element.

received data element in bytes.

Performs an "explicit" sender-receiver reception of data elements with "data" semantic for a unidirectional communication between OS-Applications located on

<ReceiverId> is used only in N:M communication. Together with <IocId>, it uniquely

<IocId> is a unique identifier that references a unidirectional 1:1 or N:1

identifies the receiver. It is separated from <IocId> with an underscore. If

*Return value* Std\_ReturnType IOC\_E\_OK: Data was received successfully

communication is different from N:M it shall be omitted.

**[SWS\_Os\_00739]** ⌈A successful call to the IocReceive/IocRead function indicates that data has been received successfully in the OUT <Data> given in

The IocReceive/IocRead function has to be generated in case of intra-core and

**[SWS\_Os\_00822]**⌈ The IocReceive/IocRead function shall be wrapped with the

where <IE> is the shortName of the reading OsApplication configured in OsIocReceivingOsApplicationRef of the respective OsIocCommunication

**[SWS\_Os\_00740]** ⌈If the OsIocReceiverPullCB attribute is defined with a

the same or on different cores.

(optional) data reference to be filled with the length of the

206 of 342 Document ID 34: AUTOSAR\_SWS\_OS

callback function name, the IOC shall call this function on the receiving core for each

*(in)*

*(out)*

*Parameters* 

*Parameters* 

*Description*

⌋()

*General:*

parameter.

channel. ⌋ ()

*Parameters:*

*Available via* Ioc.h

*(inout)* None

numberOfBytes

communication.

inter-core communication. ⌋ (SRS\_Os\_80020)

memory allocation keywords mechanism #define OS\_<IE>\_START\_SEC\_CODE

#define OS\_<IE>\_STOP\_SEC\_CODE

data transmission. ⌋ (SRS\_Os\_80020)

#include "Os\_MemMap.h"

<IocReceive, IocRead>

#include "Os\_MemMap.h"

OUT

207 of 342 Document ID 34: AUTOSAR\_SWS\_OS

not reentrant (if called from different runnable entities that belong to the same

*Reentrancy* This function is generated individually for each receiver. The individual function is

**[SWS\_Os\_00741]** ⌈In case of "data" semantic the IocRead function shall always be able to deliver the last available datum. In case of senders from different cores, the

precision of the order might be limited by the hardware and implementation. ⌋

**[SWS\_Os\_00742]** ⌈The IocReceive/IocRead function shall guarantee upon returning from execution that the reference given in parameter is safe for use. ⌋

**[SWS\_Os\_00803]**⌈ The OUT <Data> parameter of the IocReceive/IocRead function shall be passed as an pointer to the array base type for arrays and by

**[SWS\_Os\_00743]** ⌈The IocReceive/IocRead function shall return IOC\_E\_OK if the data was received successfully in the OUT <Data> parameter. ⌋ (SRS\_Os\_80020)

**[SWS\_Os\_00745]** ⌈In case of "event" semantic an IOC\_E\_LOST\_DATA Overlayed Error shall be returned by the IocReceive function if the IOC communication

service refused an IocSend request from sender due to an internal buffer overflow.

The IocReadGroup API call is generated for "data" and the IocReceiveGroup

Std\_ReturnType IocReceiveGroup\_<IocId> (

[uint16\* numberOfBytesOUT1],

[uint16\* numberOfBytesOUT2],

**[SWS\_Os\_00744]** ⌈In case of "event" semantic and if no data is available the

function IocReceive shall return IOC\_E\_NO\_DATA. ⌋ (SRS\_Os\_80020)

There is no error in the data returned in parameter. ⌋ (SRS\_Os\_80020)

(SRS\_Os\_80020)

(SRS\_Os\_80020)

*Returned values:*

reference for all other types.⌋ ( SRS\_Os\_80020)

**8.5.4.5 IocReceiveGroup/IocReadGroup**

API call is generated for "events".

*Name* IocReceiveGroup\_<IocId>

 ... )

<Data1> OUT1,

<Data2> OUT2,

**[SWS\_Os\_00746]**⌈

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x24

*Sync/Async* Synchronous

List of data references to be filled with the received data elements. The specified order of the parameter shall match to the specified order in

(optional) data reference to be filled with the length of the received

208 of 342 Document ID 34: AUTOSAR\_SWS\_OS

Std\_ReturnType IocReadGroup\_<IocId> (

[uint16\* numberOfBytesOUT1],

[uint16\* numberOfBytesOUT2],

receiver), but different functions can be called in parallel.

the corresponding send function.

data element (OUT1) in bytes.

IOC\_E\_OK: Data was received successfully

IOC\_E\_NO\_DATA: No data is available for reception.

Performs an "explicit" sender-receiver transmission of data elements with "event" semantic for a unidirectional 1:1 communication between OS-Applications located

This API involves a group of data elements which values are specified in parameter. <IocId> is a unique identifier that references a unidirectional 1:1 communication

IOC\_E\_LOST\_DATA: This Overlayed Error indicates that the IOC communication service refused an IOCSend request from sender due to an internal buffer overflow. There is no error in the data returned in

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

*Available via* Ioc.h

⌋(SRS\_Os\_80020)

**[SWS\_Os\_91006]**⌈

*Name* IocReadGroup\_<IocId>

 ... )

<Data1> OUT1,

<Data2> OUT2,

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x25

*Sync/Async* Synchronous

*(out)*

*(in)* None

*(inout)* None

OUT1

numberOf Bytes OUT1

numberOf Bytes OUT2

Std\_- Return-Type

OUT2 --

--

--

parameter.

on the same or on different cores.

involving many data elements.

This function is generated individually for each receiver. The individual function is not reentrant (if called from different runnable entities that belong to the same

order in the corresponding send function.

data element (OUT1) in bytes.

Type IOC\_E\_OK: Data was received successfully

**[SWS\_Os\_00747]** ⌈A successful call to the IocReceiveGroup/IocReadGroup function indicates that data has been received successfully in the given parameters.

The IocReceiveGroup/IocReadGroup function has to be generated in case of

**[SWS\_Os\_00823]**⌈ The IocReceiveGroup/IocReadGroup function shall be

Performs an "explicit" sender-receiver transmission of data elements with a "data" semantic for a unidirectional 1:1 communication between OS-Applications located

This API involves a group of data elements which values are specified in parameter. <IocId> is a unique identifier that references a unidirectional 1:1 communication

List of data references to be filled with the received data elements. The specified order of the parameter shall match to the specified

(optional) data reference to be filled with the length of the received

receiver), but different functions can be called in parallel.

209 of 342 Document ID 34: AUTOSAR\_SWS\_OS

where <IE> is the shortName of the reading OsApplication configured in

*Reentrancy*

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*General:*

*Available via* Ioc.h

*(out)*

*(in)* None

*(inout)* None

OUT1

numberOf BytesOUT1

numberOf BytesOUT2 --

*Return value* Std\_Return-

OUT2 --

--

on the same or on different cores.

intra-core and inter-core communication. ⌋ (SRS\_Os\_80020)

wrapped with the memory allocation keywords mechanism

#define OS\_<IE>\_START\_SEC\_CODE

<IocReceiveGroup, IocReadGroup>

#define OS\_<IE>\_STOP\_SEC\_CODE

#include "Os\_MemMap.h"

#include "Os\_MemMap.h"

involving many data elements.

210 of 342 Document ID 34: AUTOSAR\_SWS\_OS

OsIocReceivingOsApplicationRef of the respective OsIocCommunication

callback function name, the IOC shall call this function on the receiving core for each

**[SWS\_Os\_00749]** ⌈In case of "data" semantic the IocReadGroup function shall

guarantee upon returning from execution that the references given in parameters are

**[SWS\_Os\_00804]**⌈ The OUT <DataN> parameters of the IocReceiveGroup/ IocReadGroup function shall be passed as pointer to the array base type for arrays

**[SWS\_Os\_00751]** ⌈The IocReceiveGroup/IocReadGroup function shall return IOC\_E\_OK if the data was received successfully in the list of references given in

**[SWS\_Os\_00752]** ⌈In case of "event" semantic and if no data is available the function IocReceiveGroup shall return IOC\_E\_NO\_DATA. ⌋ (SRS\_Os\_80020)

Std\_ReturnType IocEmptyQueue\_<IocId> (

**[SWS\_Os\_00753]** ⌈In case of "event" semantic an IOC\_E\_LOST\_DATA Overlayed Error shall be returned by the IocReceiveGroup function if the IOC communication service refused an IocSendGroup request from sender due to an internal buffer overflow. There is no error in the data returned in parameter. ⌋ (SRS\_Os\_80020)

**[SWS\_Os\_00750]** ⌈The IocReceiveGroup/IocReadGroup function shall

always be able to deliver the last available datum. ⌋ (SRS\_Os\_80020)

**[SWS\_Os\_00748]** ⌈If the OsIocReceiverPullCB attribute is defined with a

channel. ⌋ ()

*Parameters:*

data transmission. ⌋ (SRS\_Os\_80020)

safe for use. ⌋ (SRS\_Os\_80020)

parameter. ⌋ (SRS\_Os\_80020)

**8.5.4.6 IocEmptyQueue**

*Service Name* IocEmptyQueue\_<IocId>

 void )

**[SWS\_Os\_00754]**⌈

*[hex]* 0x26

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Returned values:*

and by references for all other types.⌋ ()

211 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Return value* Std\_ReturnType IOC\_E\_OK: Content of the queue was successfully deleted

*Description* In case of queued communication identified by the <IocId> in the function name, the content of the IOC internal communication queue shall be deleted.

**[SWS\_Os\_00755]** ⌈The function IocEmptyQueue\_<IocId> shall be present for all

**[SWS\_Os\_00756]** ⌈The function IocEmptyQueue\_<IocId> shall delete all

<span id="page-210-1"></span>In this chapter all interfaces required from other modules are listed.

The IocEmptyQueue should be generated in a more efficient way than an iterative

IOC elements with queued semantics. ⌋ (SRS\_Os\_80020)

contents from the associated data queue.

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

**8.6.2 Optional Interfaces**

**8.6.2.1 ReceiverPullCB**

*Name* <ReceiverPullCB>

 void )

**[SWS\_Os\_00757]**⌈

*Service* 

*Syntax*

<span id="page-210-0"></span>call to an IocReceive function. ⌋ (SRS\_Os\_80020)

<span id="page-210-2"></span>There are no mandatory interfaces for the IOC.

void <ReceiverPullCB> (

*Reentrancy* Non reentrant

*(in)* None

*(inout)* None

*(out)* None

*Available via* Ioc.h

⌋(SRS\_Os\_80020)

*General:*

*Parameters* 

*Parameters* 

*Parameters* 

212 of 342 Document ID 34: AUTOSAR\_SWS\_OS

This callback function can be configured for the receiver of a communication. If configured, IOC calls this callback on the receiving core for each data reception. <ReceiverPullCB> is the callback function name configured by the receiver in the Os

IocReceiverPullCB attribute to be called on data reception."

**[SWS\_Os\_00759]** ⌈The name of the callback shall be unique over the micro

Example: Rte\_IocReceiveCB\_<IocId>⌋ (SRS\_Os\_80020)

the access rights of the receiving OsApplication. ⌋ (SRS\_Os\_80020)

and unqueued communication semantic. ⌋ (SRS\_Os\_80020)

controller. For this purpose the following example can be considered as orientation

**[SWS\_Os\_00760]** ⌈The <ReceiverPullCB> function on the receiver side is using

Note: This means that such a callback cannot be reused by another OsApplication.

**[SWS\_Os\_00761]** ⌈This notification mechanism shall be supported for both queued

The owner of the <ReceiverPullCB> function shall pay attention that the execution time of the function shall not last too long. It shall be possible to call this function from

**[SWS\_Os\_00758]** ⌈The <ReceiverPullCB> function name shall be defined within a configuration file for each IOC communication in the OsIocReceiverPullCB

*Service ID [hex]*

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* Os.h

⌋(SRS\_Os\_80020)

for the IOC user:

an IOC-ISR.

attribute. ⌋ (SRS\_Os\_80020)

213 of 342 Document ID 34: AUTOSAR\_SWS\_OS

Hook functions are called by the operating system if specific conditions are met. They are provided by the user. Besides the ProtectionHook below, the hooks from [\[17\]](#page-19-5)

ProtectionReturnType ProtectionHook (

*(in)* Fatalerror The error which caused the call to the protection hook

PRO\_IGNORE

PRO\_SHUTDOWN

the protection hook.

*Description* The protection hook is always called if a serious error occurs. E.g. exceeding the worst case execution time or violating against the memory protection.

 forcibly terminate the Task/Category 2 ISR which causes the problem OR forcibly terminate the OS-Application the Task/Category 2 ISR belong

Depending on the return value the Operating System module will either:

PRO\_TERMINATETASKISR PRO\_TERMINATEAPPL

PRO\_TERMINATEAPPL\_RESTART

The return value defines the action the OS shall take after

<span id="page-212-0"></span>**8.7 Hook functions**

<span id="page-212-1"></span>**8.7.1 Protection Hook**

*Service Name* ProtectionHook

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* ProtectionReturn-Type

*Available via* Os\_Externals.h

do nothing

(see [7.8.2\)](#page-79-0)

(optional with restart) OR shutdown the system OR

**[SWS\_Os\_00538]**⌈

*Syntax*

*Service ID [hex]*

*Parameters* 

*Parameters* 

*Parameters* 

⌋()

and/or extensions from [7.12](#page-120-3) may be called by the OS.

StatusType Fatalerror

214 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* The application specific startup hook is called during the start of the OS (after the

The application specific StartupHook is always called after the standard StartupHook() (see [SWS\\_Os\\_00236\)](#page-120-4) . If more than one OS-Application is configured which use startup hooks, the order of calls to the startup hooks of the different OS-

**[SWS\_Os\_00543]** ⌈Availability of StartupHook\_<App>(): Available in Scalability

user has started the OS via StartOS()).

**[SWS\_Os\_00308]** ⌈If ProtectionHook() returns an invalid value, the Operating System module shall take the same action as if no protection hook is configured. ⌋ ( )

**[SWS\_Os\_00542]** ⌈Availability of ProtectionHook(): Available in Scalability

Classes 2, 3 and 4. ⌋ ( )

**[SWS\_Os\_00539]**⌈

*Service ID [hex]*

*Parameters* 

*Parameters* 

⌋()

*Syntax*

<span id="page-213-0"></span>**8.7.2 Application specific StartupHook**

 void )

void StartupHook\_<App> (

*Service Name* StartupHook\_<App>

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* Os\_Externals.h

Applications is not defined.

Classes 3 and 4. ⌋ ( )

215 of 342 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-214-0"></span>**8.7.3 Application specific ErrorHook**

void ErrorHook\_<App> ( StatusType Error

*Parameters (in)* Error The error which caused the call to the error hook

*Description* The application specific error hook is called whenever a Task or Category 2 ISR which belongs to the OS-Application causes an error.

If the general ErrorHook() is configured, the general ErrorHook() is called

**[SWS\_Os\_00544]** ⌈Availability of ErrorHook\_<App>(): Available in Scalability

before the application specific error hook is called (see [SWS\\_Os\\_00246\)](#page-121-2).

void ShutdownHook\_<App> ( StatusType Fatalerror

*Service Name* ErrorHook\_<App>

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

Classes 3 and 4. ⌋ ( )

**[SWS\_Os\_00541]**⌈

*Service ID [hex]*

*Syntax*

<span id="page-214-1"></span>**8.7.4 Application specific ShutdownHook**

*Service Name* ShutdownHook\_<App>

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Available via* Os\_Externals.h

**[SWS\_Os\_00540]**⌈

*Syntax*

*Service ID [hex]*

*Parameters* 

*Parameters* 

⌋()

216 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Parameters (in)* Fatalerror The error which caused the action to shut down the operating

*Description* The application specific shutdown hook is called whenever the system starts the

If the general ShutdownHook() is configured, the general ShutdownHook() is called after all application specific shutdown hook(s) are called (see [SWS\\_Os\\_00237\)](#page-121-3). If more OS-Applications with an application specific shutdown hook exist the order of calls to these application specific shutdown hooks is not

**[SWS\_Os\_00545]** ⌈Availability of ShutdownHook\_<App>(): Available in Scalability

*Kind* ProvidedPort *Interface* OsService\_{Counter}

*Type* CounterType

*Value* {ecuc(Os/OsCounter)}

system.

shut down of itself.

*Parameters* 

⌋()

defined.

**[]**⌈

⌋()

Classes 3 and 4. ⌋ ( )

<span id="page-215-0"></span>**8.8 Service Interfaces**

<span id="page-215-1"></span>**8.8.1 Port interface of Os**

*Port Defined Argument Value(s)*

<span id="page-215-2"></span>**8.8.2 Client-Server-Interfaces**

**8.8.2.1 Os\_Service**

*Name* OsService

*Description* --

*Variation* --

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Os\_Externals.h

217 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Comment* in: the previously read tick value of the counter

out: the current tick value of the counter

**[SWS\_Os\_00560]**⌈

*Possible Errors*

*Comment*

*Parameters*

*Possible Errors*

*Variation* --

*Parameters*

*Variation* --

*Comment* --

*IsService* true

*Operation* GetCounterValue

counter).

Value

E\_OK E\_OS\_ID

*Operation* GetElapsedValue

Value

*Name* OsService\_{Counter}

*Variation* ({ecuc(Os/OsCounter/OsSecondsPerTick)} != NULL)

Counter = {ecuc(Os/OsCounter.SHORT-NAME)}

1 E\_OS\_ACCESS --

3 E\_OS\_ID --

7 E\_OS\_STATE --

8 E\_OS\_VALUE --

*Type* TimeInMicrosecondsType

*Comment* Contains the current tick value of the counter

*Comment* This service gets the number of ticks between the current tick value and a

*Type* TimeInMicrosecondsType

*Direction* OUT

*Variation* --

previously read tick value.

*Direction* INOUT

*Variation* --

0 E\_OK Operation successful

This service reads the current count value of a counter (returning either the hardware timer ticks if counter is driven by hardware or the software ticks when user drives

218 of 342 Document ID 34: AUTOSAR\_SWS\_OS

ElapsedValue

*Direction* OUT

*Variation* --

*Name* TimeInMicrosecondsType

E\_OK E\_OS\_ID E\_OS\_VALUE

**8.8.2.2 Implementation Data Types**

*Kind* Type

*Derived from* uint64

*Name* CounterType

*Available via* Rte\_Os\_Type.h

*Kind* Type

*Derived from* uint32

*Variation* --

*Available via* Rte\_Os\_Type.h

*Description* This data type identifies a counter.

*Description* --

*Variation* --

*Possible Errors*

**[SWS\_Os\_00794]**⌈

**[SWS\_Os\_00786]**⌈

⌋()

⌋()

⌋()

*Type* TimeInMicrosecondsType

*Comment* The difference to the previous read value

operating system

> system call dispatcher

providing OS-Appl.

CallTrustedFunction(FunID,FunParPtr)

<trusted function>

<CheckAccess>

<Access Information>

E\_OS\_SERVICEID

E\_OK

219 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**Figure 9.1: System Call sequence chart**

The above sequence describes a call to the CallTrustedFunction service. It starts with a user who calls a service which requires itself a call to a trusted function. The service then packs the argument for the trusted function into a structure and calls CallTrustedFunction with the ID and the pointer as arguments. Afterwards the OS checks if the access to the requested service is valid. If no access is granted E\_OS\_SERVICEID is returned. Otherwise the trusted service itself is called and the

<span id="page-218-0"></span>**9 Sequence diagrams**

calling OS-Appl.

**sd Interactions**

<span id="page-218-1"></span>**9.1 Sequence chart for calling trusted functions**

<trusted function stub>

**alt Check permission**

[denied]

<trusted function stub>

[accepted]

<return value>

function checks the arguments for access right, etc.

**operating system**

ErrorHook (<Error>)

220 of 342 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-219-0"></span>**9.2 Sequence chart for usage of ErrorHook**

**OS-Appl. <App>**

condition: <System service> is called outside an Error Hook AND both the system-/appl,-specific Error Hook are configured

> <system service> which returns a value of type StatusType

ErrorHook\_<App> (<Error>)

StatusType value

**Figure 9.2: Error Hook sequence chart**

The above sequence chart shows the sequence of error hook calls in case a service does not return with E\_OK. Note that in this case the general error hook and the OS-

**sd Interactions**

**alt** 

[condition]

**alt** 

[return != E\_OK]

Application specific error hook are called.

221 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**Figure 9.3: Protection Hook sequence chart**

The sequence shows the flow of control if a protection error occurs. Depending on the return values of the ProtectionHook, either the faulty Task/ISR is forcibly terminated or the OS-Application is forcibly terminated or the system is shut down. If the action is to terminate the faulty OS-Application an option is to start afterwards the

**alt return**

«forced termination of Task/ISR»

«forced termination of OS-Application»

«forced termination of OS-

Application»

restart task, which can do a cleanup, etc.

[PRO\_TERMINATETASKISR]

Processor operating system

«Exception»

ProtectionHook(Fatalerror)

[PRO\_TERMINATEAPPL]

[PRO\_IGNORE]

[PRO\_SHUTDOWN]

[PRO\_TERMINATEAPPL\_RESTART]

ActivateTask(RESTARTTASK)

Ignore Exception

<span id="page-220-0"></span>**9.3 Sequence chart for ProtectionHook**

**sd Interactions**

**break** 

[protection error]

OS-Appl. <App> / Task / Category 2 ISR

AUTOSAR CP R20-11

ShutdownOS

StartupHook

222 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**OS-Appl. <App> operating system**

**Startup**

[system-/application-specific Startup Hook are configured]

**Normal Operation**

**Figure 9.4: StartupHook sequence chart**

The above sequence shows the flow of control during the startup of the OS. Like in OSEK OS the user calls the StartOS() service to start the OS. During the startup the startup hooks are called in the above order. The rest of the startup sequence is

StartupHook\_<App>

<span id="page-221-0"></span>**9.4 Sequence chart for StartupHook**

StartOS(<Mode>)

identical to the defined behaviour of OSEK OS.

**sd Interactions**

Initial

**alt** 

223 of 342 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-222-0"></span>**9.5 Sequence chart for ShutdownHook**

**sd Interactions**

**alt** 

to the caller.

**the IOC**

semantic).

<span id="page-222-2"></span>**9.6.1 LastIsBest communication**

The next sequence shows the behaviour in case of a shut down. The flow is the same as in OSEK OS with the exception that the shut down hooks of the OS-Applications are called before the general ShutdownHook is called. Note that the specific shutdown hooks of the application are not allowed to block, they must return

**OS-Appl. <App> operating system**

**Shutdown**

ShutdownHook\_<App>(<Error>)

ShutdownHook(<Error>)

Terminate Terminate

**Figure 9.5: ShutdownHook sequence chart**

<span id="page-222-1"></span>**9.6 Sequence diagrams of Sender Receiver communication over** 

The figure 11 shows a sequence of successful and failure cases in the interaction

between the IOC and the RTE in case of LastIstBest communication ("data"

[system-/application-specific Shutdown Hook are configured]

Rte\_Read\_<p>\_<o>(Rte\_Instance,

:RTE\_E\_OK

«module» RCV Core RTE :Rte

void\*)

224 of 342 Document ID 34: AUTOSAR\_SWS\_OS

sd Ioc LastIsBest

Sender Application (SND Core)

Rte\_Write\_<p>\_<o>(Std\_ReturnType,

«module» SND Core RTE :Rte

Rte\_Instance, void) IocWrite\_<IocId>[\_<SenderId>](<Data>, Std\_ReturnType)

:RTE\_E\_OK

The IOC reception buffer is copied into the buffer of the receiver application.

<span id="page-223-0"></span>**9.6.2 Queued communication without pull callback**

congestion control for a queued communication.

OS-Applications are located on different cores.

:IOC\_E\_OK

«module» Ioc::Ioc

> The RTE buffer is copied into an IOC internal buffer.

> > :IOC\_E\_OK

IocRead\_<IocId>(<Data>\*, Std\_ReturnType)

**Figure 12: IOC - LastIsBest communication**

The figure 12 shows the interaction between IOC and RTE with a focus on the

The defined communication has no callback functionality for data reception, has an internal buffer size of 2 data elements, no waitpoints are defined and the implicated

AUTOSAR CP R20-11

Receiver Application (RCV Core)

Rte\_Receive\_<p>\_<o>(Rte\_Instance,

Rte\_Receive\_<p>\_<o>(Rte\_Instance,

Rte\_Receive\_<p>\_<o>(Rte\_Instance,

:RTE\_E\_OK and RTE\_E\_LOST\_DATA

:RTE\_E\_OK

:RTE\_E\_NO\_DATA

void\*)

void\*)

«module» RCV Core RTE :Rte

The RTE buffer is copied into IOC internal buffer.

The IOC internal queue gets full, last send request is rejected.

:IOC\_E\_OK and IOC\_E\_LOST\_DATA

:IOC\_E\_OK

void\*) IocReceive\_<IocId>(<Data>\*,

:IOC\_E\_NO\_DATA

IocReceive\_<IocId>(<Data>\*, Std\_ReturnType)

IocReceive\_<IocId>(<Data>\*, Std\_ReturnType)

Std\_ReturnType)

225 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**Figure 13: IOC - Queued communication without callback** 

«module» Ioc::Ioc

«module» SND Core RTE :Rte

Std\_ReturnType)

Std\_ReturnType)

IocSend\_<IocId>[\_<SenderId>](<Data>,

IocSend\_<IocId>[\_<SenderId>](<Data>,

IocSend\_<IocId>[\_<SenderId>](<Data>, Std\_ReturnType) :IOC\_E\_LIMIT

:IOC\_E\_OK

:IOC\_E\_OK

The first queue entry is delivered to the receiver application. An overlayed error is delivered on the receiver side to inform that the receiver is too slow.

sd Ioc Queued without Callback

Sender Application (SND Core)

void)

void)

void)

Rte\_Send\_<p>\_<o>(Rte\_Instance,

Compute new buffer content()

Compute new buffer content()

Rte\_Send\_<p>\_<o>(Rte\_Instance,

:RTE\_E\_LIMIT

Rte\_Send\_<p>\_<o>(Rte\_Instance,

:RTE\_E\_OK

:RTE\_E\_OK

AUTOSAR CP R20-11

Receiver Application (RCV Core)

«module» RCV Core RTE :Rte

Rte\_Receive\_<p>\_<o>(Rte\_Instance,

:RTE\_E\_OK

void\*)

RTE\_IocPullCB\_<IocId>()

:IOC\_E\_OK

:IOC\_E\_NO\_DATA :RTE\_E\_OK

IocReceive\_<IocId>(<Data>\*, Std\_ReturnType)

IocReceive\_<IocId>(<Data>\*, Std\_ReturnType)

226 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**Figure 14: IOC Queued Communication with callback** 

<span id="page-225-0"></span>**9.6.3 Queued communication with pull callback**

implicating two OS-Applications located on different cores.

In case of N:1 communication the RTE stores incoming data from different senders in an internal buffer (on same or different cores)

:IOC\_E\_OK

IocSend\_<IocId>[\_<SenderId>](<Data>,

It is recommended to empty the IOC internal queues within the pull callback function.

«module» SND Core RTE :Rte

sd Ioc Queued with Callback

Sender Application (SND Core)

void)

Rte\_Send\_<p>\_<o>(Rte\_Instance,

:RTE\_E\_OK

The figure 13 shows the interaction between IOC and RTE in case of a queued communication with an activated callback functionality. The RTE might handle notification internally and might therefore not provide any callback functions, but a similar scenario will occur in case of communication between CDDs on different

The defined communication has no waitpoints and describes a communication

Std\_ReturnType) Inter core notification (e.g. IRQ)

«module» Ioc :Ioc

cores. The receiving CDD will provide the callback function in this case.

AUTOSAR CP R20-11

Receiver Application (RCV Core)

227 of 342 Document ID 34: AUTOSAR\_SWS\_OS

OsAppMode 1..\* OsAppMode is the object used to define ISO 17356-3

An OsAlarm may be used to asynchronously inform or activate a specific task. It is possible to start alarms automatically at

system start-up depending on the application mode.

<span id="page-226-0"></span>**10 Configuration Specification**

**10.1How to read this chapter**

define the rounding of specific parameters:

in the namefield of configuration parameters.

*SWS Item* **ECUC\_Os\_00396 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

Timeframes are "round down"

specification.

*SWS\_BSWGeneral.*

in chapters [7](#page-36-0) and 8.

<span id="page-226-4"></span>**10.2.1 Os**

*Included Containers* 

*Module Name Os*

*Post-Build Variant Support* false

OsAlarm 0..\*

<span id="page-226-2"></span>**10.1.1 Rules for paramters**

Os.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-226-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter

Chapter [10.2](#page-226-3) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

Some configuration parameters are configured as floating point values and sometimes these values must be rounded in order to be used. The following rules

The following chapters summarize all configuration parameters and their containers. Background information about the detailed meaning of the parameters can be found

For better readability OIL names of the 2.1 OS specification are given in curly braces

Execution times (for the timing protection) are "round down"

*Module Description* Configuration of the Os (Operating System) module.

<span id="page-226-3"></span>**10.2Containers and configuration parameters**

<span id="page-226-1"></span>Chapter [10.4](#page-287-0) specifies published information of the module Os.

properties for an ISO 17356-3 application mode. No standard attributes are defined for AppMode.

[source: ISO 17356-6]

OS-Application.

OsCounter 0..\* Configuration information for the counters that belong to the OsApplication. OsEvent 0..\* Representation of OS events in the configuration context.

OsIoc 0..1 Configuration of the IOC (Inter OS Application Communicator). OsIsr 0..\* The OsIsr container represents an ISO 17356 interrupt service

ISO 17356 application.

that cannot be modified at runtime.

access this area.

OsSpinlock 0..\* An OsSpinlock object is used to co-ordinate concurrent access

routine.

area.

OsTask 0..\* This container represents an ISO 17356 task.

objects within API services.

OsApplication 0..\*

OsOS 1

OsPeripheralArea 0..65534

OsResource 0..\*

OsScheduleTable 0..\*

be there for ISO 17356 compatibility.

In a CPU, at least one AppMode object has to be defined.

An OsAppMode called OSDEFAULTAPPMODE must always

An AUTOSAR OS must be capable of supporting a collection of OS objects (tasks, interrupts, alarms, hooks etc.) that form a cohesive functional unit. This collection of objects is termed an

All objects which belong to the same OS-Application have access to each other. Access means to allow to use these

Access by other applications can be granted separately.

OS is the object used to define ISO 17356-3 properties for an

Container to structure the configuration parameters of one peripheral area. The container short name can be used to

An OsResource object is used to co-ordinate the concurrent access by tasks and ISRs to a shared resource, e.g. the scheduler, any program sequence, memory or any hardware

An OsScheduleTable addresses the synchronization issue by providing an encapsulation of a statically defined set of alarms

by TASKs/ISR2s on different cores to a shared resource.

Adopted from the ISO 17356-6 specification.

Per CPU exactly one OS object has to be defined.

228 of 342 Document ID 34: AUTOSAR\_SWS\_OS

EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsIsr: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsCounter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

OsEventMask: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0

> OsIoc: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> > OsPeripheralAreaId: EcucIntegerParamDef symbolicNameValue = true

OsPeripheralAreaStartAddress: EcucIntegerParamDef

OsPeripheralAreaEndAddress: EcucIntegerParamDef

OsPeripheralAreaAccessingApplication: EcucReferenceDef

min = 0

min = 0

+reference

+parameter

+parameter

+parameter

+container

upperMultiplicity = \* lowerMultiplicity = 0

229 of 342 Document ID 34: AUTOSAR\_SWS\_OS

Os: EcucModuleDef

lowerMultiplicity = 0 OsApplication:

OsOS: EcucParamConfContainerDef

OsTask: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsScheduleTable: EcucParamConfContainerDef upperMultiplicity = \*

OsAlarm: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+container

+container

+container

+container

+container

+container

+container

OsEvent: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsAppMode: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

OsSpinlock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

OsPeripheralArea: EcucParamConfContainerDef upperMultiplicity = 65534 lowerMultiplicity = 0

+container

lowerMultiplicity = 0 OsResource:

+container

+container

+parameter

+container

+container

upperMultiplicity = 1

AUTOSAR CP R20-11

+destination

230 of 342 Document ID 34: AUTOSAR\_SWS\_OS

An OsAlarm may be used to asynchronously inform or activate a specific

task. It is possible to start alarms automatically at system start-up

<span id="page-229-0"></span>**10.2.2 OsAlarmSetEvent**

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

<span id="page-229-1"></span>**10.2.3 OsAlarm**

*Configuration Parameters* 

*Description* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00003 :** 

*SWS Item* **ECUC\_Os\_00004 :** 

*Name* OsAlarmAccessingApplication

*Type* Reference to [ OsApplication ]

*Container Name* OsAlarm *Parent Container* Os

*Parent Container* OsAlarm

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00018 :**  *Name* OsAlarmSetEventTaskRef

*Type* Reference to [ OsTask ]

*Parent Container* OsAlarmSetEvent

*SWS Item* **ECUC\_Os\_00016 :**  *Container Name* OsAlarmSetEvent *Parent Container* OsAlarmAction

*SWS Item* **ECUC\_Os\_00017 :**  *Name* OsAlarmSetEventRef *Parent Container* OsAlarmSetEvent

*Type* Reference to [ OsEvent ]

*Description* This container specifies the parameters to set an event

*Description* Reference to the event that will be set by that alarm action

*Link time* -- *Post-build time* --

*Description* Reference to the task that will be activated by that event

*Link time* -- *Post-build time* --

depending on the application mode.

*Description* Reference to applications which have an access to this object.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

mode.

OsAlarmAction 1 This container defines which type of notification is used when the alarm expires.

If present this container defines if an alarm is started

automatically at system start-up depending on the application

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to the assigned counter for that alarm

*Value Configuration Class Pre-compile time* X All Variants

231 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Multiplicity Configuration* 

*Scope / Dependency* 

*Included Containers* 

*SWS Item* **ECUC\_Os\_00005 :**  *Name* OsAlarmCounterRef

*Type* Reference to [ OsCounter ]

*Container Name Multiplicity Scope / Dependency* 

*Parent Container* OsAlarm

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

OsAlarmAutostart 0..1

*Class* 

OsAppMode: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

OsAlarmActivateTaskRef: EcucReferenceDef

+reference

+destination

+literal

+literal

+reference +reference

+reference

+parameter

ABSOLUTE: EcucEnumerationLiteralDef

RELATIVE: EcucEnumerationLiteralDef

OsAlarmSetEventTaskRef: EcucReferenceDef

OsAlarmSetEventRef:

EcucReferenceDef OsEvent:

+destination

+destination

+destination

+destination

+destination

OsAlarmCallbackName: EcucFunctionNameDef

OsAlarmIncrementCounterRef: EcucReferenceDef

232 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* This container defines which type of notification is used when the alarm

OsAlarmActivateTask 0..1 This container specifies the parameters to activate a task. OsAlarmCallback 0..1 This container specifies the parameters to call a callback OS alarm action. OsAlarmIncrementCounter 0..1 This container specifies the parameters to increment a counter. OsAlarmSetEvent 0..1 This container specifies the parameters to set an event

OsAlarm: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsAlarmAutostart: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

OsAlarmCounterRef: EcucReferenceDef

OsAlarmAccessingApplication: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

expires.

*Container Name Multiplicity Scope / Dependency* 

OsAlarmAction: EcucChoiceContainerDef

+subContainer

+subContainer

+reference

+reference

<span id="page-231-0"></span>**10.2.4 OsAlarmAction**

*Container Choices* 

*SWS Item* **ECUC\_Os\_00006 :**  *Choice container Name* OsAlarmAction *Parent Container* OsAlarm

OsAlarmAlarmTime: EcucIntegerParamDef min = 0

OsAlarmAppModeRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 1

OsAlarmCycleTime: EcucIntegerParamDef min = 0

+parameter

+reference

+parameter

+parameter

OsAlarmAutostartType: EcucEnumerationParamDef

OsAlarmActivateTask: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0 OsAlarmSetEvent: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0 OsAlarmCallback: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0 OsAlarmIncrementCounter: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice

+choice

+choice

+choice

+destination

OsApplication: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

AUTOSAR CP R20-11

OsCounter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsTask: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

233 of 342 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-232-0"></span>**10.2.5 OsAlarmActivateTask**

*Parent Container* OsAlarmAction

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-232-1"></span>**10.2.6 OsAlarmAutostart**

*Parent Container* OsAlarm

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00011 :**  *Name* OsAlarmAutostartType *Parent Container* OsAlarmAutostart

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*SWS Item* **ECUC\_Os\_00009 :**  *Container Name* OsAlarmAutostart

*SWS Item* **ECUC\_Os\_00010 :**  *Name* OsAlarmAlarmTime *Parent Container* OsAlarmAutostart

*Type* EcucIntegerParamDef

0.

*SWS Item* **ECUC\_Os\_00007 :**  *Container Name* OsAlarmActivateTask

*SWS Item* **ECUC\_Os\_00008 :**  *Name* OsAlarmActivateTaskRef *Parent Container* OsAlarmActivateTask

*Type* Reference to [ OsTask ]

*Description* This container specifies the parameters to activate a task.

*Description* Reference to the task that will be activated by that alarm action

*Link time* -- *Post-build time* --

*Description* If present this container defines if an alarm is started automatically at

system start-up depending on the application mode.

*Description* The relative or absolute tick value when the alarm expires for the first time.

18446744073709551615

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* This specifies the type of autostart for the alarm..

Note that for an alarm which is RELATIVE the value must be at bigger than

*Value Configuration Class Pre-compile time* X All Variants

SetAbsAlarm().

SetRelAlarm().

RELATIVE The alarm is started on startup via

234 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Type* EcucEnumerationParamDef

scope: local

cyclic.

*SWS Item* **ECUC\_Os\_00012 :**  *Name* OsAlarmCycleTime *Parent Container* OsAlarmAutostart

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00013 :**  *Name* OsAlarmAppModeRef *Parent Container* OsAlarmAutostart

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-233-0"></span>**10.2.7 OsAlarmCallback**

*SWS Item* **ECUC\_Os\_00014 :**  *Container Name* OsAlarmCallback

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Range* ABSOLUTE The alarm is started on startup via

*Pre-compile time* X All Variants

*Description* Cycle time of a cyclic alarm in ticks. If the value is 0 than the alarm is not

*Link time* -- *Post-build time* --

18446744073709551615

*Link time* -- *Post-build time* --

*Description* Reference to the application modes for which the AUTOSTART shall be

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

performed

*Value Configuration Class Pre-compile time* X All Variants

*Type* Reference to [ OsAppMode ]

235 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Parent Container* OsAlarmAction

*SWS Item* **ECUC\_Os\_00087 :**  *Name* OsAlarmCallbackName *Parent Container* OsAlarmCallback

*Type* EcucFunctionNameDef

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* This container specifies the parameters to increment a counter.

*Description* Reference to the counter that will be incremented by that alarm action

*Link time* -- *Post-build time* --

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

<span id="page-234-1"></span>**10.2.9 OsApplication**

*Parent Container* Os

*SWS Item* **ECUC\_Os\_00114 :**  *Container Name* OsApplication

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: local

<span id="page-234-0"></span>**10.2.8 OsAlarmIncrementCounter**

*SWS Item* **ECUC\_Os\_00302 :** 

*SWS Item* **ECUC\_Os\_00015 :** 

*Parent Container* OsAlarmAction

*Container Name* OsAlarmIncrementCounter

*Name* OsAlarmIncrementCounterRef *Parent Container* OsAlarmIncrementCounter

*Type* Reference to [ OsCounter ]

*Value Configuration Class Pre-compile time* X All Variants

*Description* This container specifies the parameters to call a callback OS alarm action.

*Description* Name of the function that is called when this alarm callback is triggered.

An AUTOSAR OS must be capable of supporting a collection of OS objects (tasks, interrupts, alarms, hooks etc.) that form a cohesive functional unit. This collection of objects is termed an OS-Application.

Access by other applications can be granted separately.

*Description* Parameter to specify if an OS-Application is trusted or not. true: OS-Application is trusted

> *Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* OsTrustedApplicationDelayTimingViolationCall

*Value Configuration Class Pre-compile time* X All Variants

protection or not.

*Value Configuration Class Pre-compile time* X All Variants

write access is limited.

*Name* OsTrustedApplicationWithProtection

*Link time* -- *Post-build time* --

false: OS-Application is not trusted (default)

dependency: Required for scalability class 3 and 4.

true: violation / call to ProtectionHook() is delayed

*Description* Parameter to specify if a timing violation which occurs within an trusted

All objects which belong to the same OS-Application have access to each other. Access means to allow to use these objects within API services.

OS-Application is raised immediately of if it is delayed until the current task

true: OS-Application runs within a protected environment. This means that

returns to the calling OS-Application (return of CallTrustedFunction)

false: timing violation cause an immediate call to the ProtectionHook().

236 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Link time* --

*Description* Parameter to specify if a trusted OS-Application is executed with memory

false: OS-Application has full write access (default)

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* OsApplication

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Default value* true *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* OsApplication

*SWS Item* **ECUC\_Os\_00394 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Os\_00395 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Os\_00115 :** 

*Type* EcucBooleanParamDef

*Name* OsTrusted *Parent Container* OsApplication

237 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Post-build time* --

*Description* Specifies the OsAlarms that belong to the OsApplication.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* References the OsCounters that belong to the OsApplication.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Denotes which "EcucPartition" is implemented by this "OSApplication".

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Scope / Dependency* scope: ECU

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* OsApplication

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Os\_00392 :**  *Name* OsAppEcucPartitionRef

*SWS Item* **ECUC\_Os\_00221 :** 

*Name* OsAppIsrRef

*Type* Reference to [ EcucPartition ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Os\_00234 :**  *Name* OsAppCounterRef *Parent Container* OsApplication

*Type* Reference to [ OsCounter ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Os\_00231 :**  *Name* OsAppAlarmRef *Parent Container* OsApplication

*Type* Reference to [ OsAlarm ]

238 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Parent Container* OsApplication

*Type* Reference to [ OsIsr ]

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* OsApplication

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* OsApplication

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..\*

*SWS Item* **ECUC\_Os\_00116 :**  *Name* OsAppTaskRef *Parent Container* OsApplication

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Os\_00230 :**  *Name* OsAppScheduleTableRef

*Type* Reference to [ OsScheduleTable ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Os\_00393 :**  *Name* OsApplicationCoreRef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Description* references which OsIsrs belong to the OsApplication

*Value Configuration Class Pre-compile time* X All Variants

OsApplication is bound.

*Value Configuration Class Pre-compile time* X All Variants

*Type* Reference to [ EcucCoreDefinition ]

*Pre-compile time* X All Variants

*Description* Reference to the Core Definition in the Ecuc Module where the CoreId is

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* References the OsScheduleTables that belong to the OsApplication.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* references which OsTasks belong to the OsApplication

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

defined. This reference is used to describe to which Core the

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

239 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Type* Reference to [ OsTask ]

*Pre-compile time* X All Variants

*Description* Optionally one task of an OS-Application may be defined as Restart Task.

*Pre-compile time* X All Variants

dependency: Required for scalability class 3 and 4.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

OsApplicationHooks 1 Container to structure the OS-Application-specific hooks

functions

Multiplicity = 1: Restart Task is activated by the Operating System if the

Multiplicity = 0: No task is automatically started after a protection error

0..\* Container to structure the configuration parameters of trusted

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

protection hook requests it.

happened.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant* 

*Class* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

OsApplicationTrustedFunctio

*Class* 

n

*SWS Item* **ECUC\_Os\_00120 :**  *Name* OsRestartTask *Parent Container* OsApplication

*Type* Reference to [ OsTask ]

*Multiplicity Configuration* 

OsAppScheduleTableRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

OsAppTaskRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

OsAppIsrRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

+reference

+reference

+reference

+reference

+reference

+reference

+parameter

+subContainer

+reference

<span id="page-239-0"></span>**10.2.10 OsApplicationHooks**

*SWS Item* **ECUC\_Os\_00020 :**  *Container Name* OsApplicationHooks

+parameter

OsRestartTask: EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 0

> OsAppAlarmRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

OsAppEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference +destination

OsAppCounterRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

OsApplicationHooks: EcucParamConfContainerDef

OsTrustedApplicationDelayTimingViolationCall: EcucBooleanParamDef

OsApplicationCoreRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = true

OsTrusted: EcucBooleanParamDef defaultValue = false

240 of 342 Document ID 34: AUTOSAR\_SWS\_OS

OsApplication: EcucParamConfContainerDef

upperMultiplicity = \* lowerMultiplicity = 0 AUTOSAR CP R20-11

OsScheduleTable: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsAlarm: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

OsApplicationTrustedFunction: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

+parameter

+destination

OsTrustedApplicationWithProtection: EcucBooleanParamDef defaultValue = false

EcucCoreDefinition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

OsIsr: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsCounter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

OsTask: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+destination

+destination

+destination

+destination

+destination

+destination

241 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* Reference to the memory mapping containing details about the section

dependency: Required for scalability class 3 and 4.

*Parent Container* OsApplication

*SWS Item* **ECUC\_Os\_00213 :**  *Name* OsAppErrorHook *Parent Container* OsApplicationHooks

*Type* EcucBooleanParamDef

*Description* Select the OS-Application error hook.

true: Hook is called false: Hook is not called

*Value Configuration Class Pre-compile time* X All Variants

true: Hook is called false: Hook is not called

*Value Configuration Class Pre-compile time* X All Variants

true: Hook is called false: Hook is not called

*Value Configuration Class Pre-compile time* X All Variants

*Name* OsMemoryMappingCodeLocationRef

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

dependency: Required for scalability class 3 and 4.

dependency: Required for scalability class 3 and 4.

*Description* Select the OS-Application specific startup hook for the OS-Application.

*Description* Select the OS-Application specific shutdown hook for the OS-Application.

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Os\_00402 :** 

*Parent Container* OsApplicationHooks

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Os\_00124 :**  *Name* OsAppStartupHook *Parent Container* OsApplicationHooks

*Type* EcucBooleanParamDef

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Os\_00125 :**  *Name* OsAppShutdownHook *Parent Container* OsApplicationHooks

*Type* EcucBooleanParamDef

*Description* Container to structure the OS-Application-specific hooks

OsAppStartupHook: EcucBooleanParamDef

OsAppShutdownHook: EcucBooleanParamDef

OsAppErrorHook: EcucBooleanParamDef

> lowerMultiplicity = 0 upperMultiplicity = 1

+ option: Identifier [0..\*]

+parameter

+parameter

+parameter

+reference

+ sectionType: MemorySectionType [0..1]

OS-Applications. This also supersedes the ISO 17356-6 attribute TRUSTED in APPLICATION because the optionality of this parameter is

OsMemoryMappingCodeLocationRef: EcucForeignReferenceDef destinationType = SW-ADDR-METHOD

SwAddrMethod + memoryAllocationKeywordPolicy: MemoryAllocationKeywordPolicyType [0..1]

+ sectionInitializationPolicy: SectionInitializationPolicyType [0..1]

*ARElement AtpBlueprint AtpBlueprintable*

242 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* Container to structure the configuration parameters of trusted functions

*Description* Trusted function (as part of a trusted OS-Application) available to other

describing that already.

where the code is placed.

OsApplicationHooks: EcucParamConfContainerDef

*Link time* -- *Post-build time* --

*Type* Foreign reference to [ SW-ADDR-METHOD ]

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 0..1

*Post-Build Variant Value* false

*No Included Containers* 

OsApplication: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

*Scope / Dependency* scope: ECU

+subContainer

<span id="page-241-0"></span>**10.2.11 OsApplicationTrustedFunction**

*Container Name* OsApplicationTrustedFunction

*SWS Item* **ECUC\_Os\_00021 :** 

*SWS Item* **ECUC\_Os\_00254 :**  *Name* OsTrustedFunctionName *Parent Container* OsApplicationTrustedFunction

*Type* EcucFunctionNameDef

*Parent Container* OsApplication

*Configuration Parameters* 

*Multiplicity* 1

OsTrustedFunctionName: EcucFunctionNameDef

243 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* Configuration information for the counters that belong to the OsApplication.

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*Scope / Dependency* scope: ECU

OsApplicationTrustedFunction: EcucParamConfContainerDef

upperMultiplicity = \* lowerMultiplicity = 0

<span id="page-242-0"></span>**10.2.12 OsAppMode**

*Parent Container* Os

*Configuration Parameters* 

<span id="page-242-1"></span>**10.2.13 OsCounter**

*Parent Container* Os

*SWS Item* **ECUC\_Os\_00026 :** 

*Container Name* OsCounter

*No Included Containers* 

*Description* 

*SWS Item* **ECUC\_Os\_00022 :** 

*Container Name* OsAppMode

*Value Configuration Class Pre-compile time* X All Variants

Applications.

*Link time* -- *Post-build time* --

ISO 17356-3 application mode.

[source: ISO 17356-6]

ISO 17356 compatibility.

No standard attributes are defined for AppMode.

In a CPU, at least one AppMode object has to be defined.

dependency: Required for scalability class 3 and 4 and in trusted OS-

OsAppMode is the object used to define ISO 17356-3 properties for an

An OsAppMode called OSDEFAULTAPPMODE must always be there for

+parameter

244 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Range* HARDWARE This counter is driven by some hardware

*Configuration Parameters* 

*Multiplicity* 1

*Range* 1 ..

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Os\_00027 :** 

*Type* EcucIntegerParamDef

*Parent Container* OsCounter

*Scope / Dependency* scope: local

*Parent Container* OsCounter

*Scope / Dependency* scope: local

*Parent Container* OsCounter

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00255 :**  *Name* OsCounterType *Parent Container* OsCounter

*Type* EcucEnumerationParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*SWS Item* **ECUC\_Os\_00029 :**  *Name* OsCounterTicksPerBase

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 1

*Range* 1 ..

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Os\_00028 :**  *Name* OsCounterMinCycle

*Type* EcucIntegerParamDef

*Name* OsCounterMaxAllowedValue

*Description* Maximum possible allowed value of the system counter in ticks.

*Link time* -- *Post-build time* --

*Description* The MINCYCLE attribute specifies the minimum allowed number of

counter ticks for a cyclic alarm linked to the counter.

18446744073709551615

18446744073709551615

*Link time* -- *Post-build time* --

*Description* The TICKSPERBASE attribute specifies the number of ticks required to

reach a counterspecific unit. The interpretation is implementation-specific.

e.g. a hardware timer unit.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* This parameter contains the natural type or unit of the counter.

*Value Configuration Class Pre-compile time* X All Variants

which calls the IncrementCounter service.

SOFTWARE The counter is driven by some software

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

This Container contains the information who will drive the

If the container does not exist (multiplicity=0) the timer is

This configuration is only valid if the counter has

managed by the OS internally (OSINTERNAL).

OsCounterType set to HARDWARE.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to applications which have an access to this object.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

counter.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

scope: ECU

*Description* Time of one counter tick in seconds.

*SWS Item* **ECUC\_Os\_00030 :**  *Name* OsSecondsPerTick

*Type* EcucFloatParamDef

*Parent Container* OsCounter

*Range* [0 .. INF]

*Scope / Dependency* scope: ECU

*Parent Container* OsCounter

*Scope / Dependency* scope: local

OsDriver 0..1

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

*Class* 

*SWS Item* **ECUC\_Os\_00031 :** 

*Name* OsCounterAccessingApplication

*Type* Reference to [ OsApplication ]

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

245 of 342 Document ID 34: AUTOSAR\_SWS\_OS

If the container exists the OS can use the GPT interface to manage the timer. The user have to supply the GPT channel.

If the counter is driven by some other (external to the OS) source (like a TPU for example) this must be described as a

A time value will be converted to a timer tick value during generation and can later on accessed via the OsConstName. The conversation is done by rounding time values to the

Allows the user to define constants which can be e.g. used to

vendor specific extension.

nearest fitting tick value.

OsCounterMinCycle: EcucIntegerParamDef

OsCounterMaxAllowedValue: EcucIntegerParamDef

OsCounterTicksPerBase: EcucIntegerParamDef

OsDriver: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> OsSecondsPerTick: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = INF

+parameter

+reference

*SWS Item* **ECUC\_Os\_00033 :** 

*Container Name* OsEvent *Parent Container* Os

<span id="page-245-0"></span>**10.2.14 OsEvent**

OsCounterAccessingApplication: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

OsTimeConstant: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 1

+parameter

+parameter

+parameter

+parameter

+subContainer

min = 1

min = 1 max = 4294967295 OsCounterType: EcucEnumerationParamDef

compare time values with timer tick values.

SOFTWARE: EcucEnumerationLiteralDef

> OsGptChannelRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+destination

OsTimeValue: EcucFloatParamDef min = 0 max = INF

+destination

+parameter

+subContainer +parameter

+literal

+literal

+reference

OsApplication: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

HARDWARE: EcucEnumerationLiteralDef

OsTimeConstant 0..\*

OsCounter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

246 of 342 Document ID 34: AUTOSAR\_SWS\_OS

AUTOSAR CP R20-11

GptChannelConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

> GptChannelId: EcucIntegerParamDef

min = 0 max = 4294967295 symbolicNameValue = true

247 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* Representation of OS events in the configuration context. Adopted from

*Description* If event mask would be set to AUTO in OIL, this parameter should be

*Pre-compile time* X All Variants

This Container contains the information who will drive the counter. This configuration is only valid if the counter has OsCounterType set to

If the container does not exist (multiplicity=0) the timer is managed by the

If the container exists the OS can use the GPT interface to manage the

If the counter is driven by some other (external to the OS) source (like a TPU for example) this must be described as a vendor specific extension.

the ISO 17356-6 specification.

omitted here.

*Value Configuration Class Pre-compile time* X All Variants

HARDWARE.

OS internally (OSINTERNAL).

*Type* Symbolic name reference to [ GptChannelConfiguration ]

timer. The user have to supply the GPT channel.

18446744073709551615

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Configuration Parameters* 

*Multiplicity* 0..1

*Range* 0 ..

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00371 :** 

*SWS Item* **ECUC\_Os\_00032 :**  *Name* OsGptChannelRef

*Description* Reference to the GPT channel.

*Parent Container* OsDriver

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Container Name* OsDriver *Parent Container* OsCounter

*Default value* --

*Multiplicity Configuration* 

*No Included Containers* 

<span id="page-246-0"></span>**10.2.15 OsDriver**

*Configuration Parameters* 

*Description* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Os\_00034 :**  *Name* OsEventMask *Parent Container* OsEvent

*Type* EcucIntegerParamDef

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Container to structure all hooks belonging to the OS

true: Hook is called false: Hook is not called

*Value Configuration Class Pre-compile time* X All Variants

*Description* Post-task hook as defined by ISO 17356

true: Hook is called false: Hook is not called

*Value Configuration Class Pre-compile time* X All Variants

*Description* Pre-task hook as defined by ISO 17356

true: Hook is called false: Hook is not called

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

248 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Multiplicity Configuration* 

*No Included Containers* 

<span id="page-247-0"></span>**10.2.16 OsHooks**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Os\_00035 :** 

*SWS Item* **ECUC\_Os\_00036 :** 

*Type* EcucBooleanParamDef

*Description* Error hook as defined by ISO 17356

*Name* OsErrorHook *Parent Container* OsHooks

*Scope / Dependency* scope: local

*Parent Container* OsHooks

*Scope / Dependency* scope: local

*Parent Container* OsHooks

*SWS Item* **ECUC\_Os\_00038 :**  *Name* OsPreTaskHook

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Os\_00037 :**  *Name* OsPostTaskHook

*Type* EcucBooleanParamDef

*Container Name* OsHooks *Parent Container* OsOS

*Class* 

249 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* OsHooks

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* OsHooks

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00040 :**  *Name* OsStartupHook *Parent Container* OsHooks

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Os\_00039 :**  *Name* OsShutdownHook

*Type* EcucBooleanParamDef

*Default value* --

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Os\_00214 :**  *Name* OsProtectionHook

*Type* EcucBooleanParamDef

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Switch to enable/disable the call to the (user supplied) protection hook.

false: Protection hook is not called

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Shutdown hook as defined by ISO 17356

true: Hook is called false: Hook is not called

*Value Configuration Class Pre-compile time* X All Variants

*Description* Startup hook as defined by ISO 17356

true: Hook is called false: Hook is not called

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

true: Protection hook is called on protection error

*Pre-compile time* X All Variants

dependency: Required for scalability class 2,3 and 4

250 of 342 Document ID 34: AUTOSAR\_SWS\_OS

+ option: Identifier [0..\*]

+reference

+parameter

+ sectionType: MemorySectionType [0..1]

*Link time* -- *Post-build time* --

where the code is placed.

*Link time* -- *Post-build time* --

*Type* Foreign reference to [ SW-ADDR-METHOD ]

*Value Configuration Class Pre-compile time* X All Variants

OsHooks:

*Description* Reference to the memory mapping containing details about the section

EcucParamConfContainerDef OsStartupHook:

+parameter

+parameter

+parameter

+parameter

+parameter

EcucBooleanParamDef

OsShutdownHook: EcucBooleanParamDef

OsPreTaskHook: EcucBooleanParamDef

OsPostTaskHook: EcucBooleanParamDef

OsProtectionHook: EcucBooleanParamDef upperMultiplicity = 1 lowerMultiplicity = 0

OsErrorHook: EcucBooleanParamDef

> lowerMultiplicity = 0 upperMultiplicity = 1

OsMemoryMappingCodeLocationRef: EcucForeignReferenceDef destinationType = SW-ADDR-METHOD

SwAddrMethod + memoryAllocationKeywordPolicy: MemoryAllocationKeywordPolicyType [0..1]

+ sectionInitializationPolicy: SectionInitializationPolicyType [0..1]

*ARElement AtpBlueprint AtpBlueprintable*

*Scope / Dependency* scope: local

*Parent Container* OsHooks

*Multiplicity* 0..1

*Post-Build Variant Value* false

*No Included Containers* 

OsOS: EcucParamConfContainerDef

*Scope / Dependency* scope: ECU

+subContainer

*SWS Item* **ECUC\_Os\_00402 :** 

*Name* OsMemoryMappingCodeLocationRef

251 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-250-0"></span>**10.2.17 OsIsr**

*SWS Item* **ECUC\_Os\_00041 :** 

*Type* EcucEnumerationParamDef

scope: local

OsIsrs.

*SWS Item* **ECUC\_Os\_00403 :** 

*Type* EcucFloatParamDef

*Range* [-INF .. INF]

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Os\_00043 :**  *Name* OsIsrResourceRef

*Name* OsIsrPeriod *Parent Container* OsIsr

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Description* This attribute specifies the category of this ISR.

*Description* The OsIsr container represents an ISO 17356 interrupt service routine.

CATEGORY\_2 Interrupt is of category 2

*Pre-compile time* X All Variants

*Description* This parameter specifies the period in seconds of this ISR in case of a

cyclically with a unknown period value.

not supposed to be relevant for the OS!

If this parameter is not given the interrupt can be activated sporadicly or

This value is information, e.g. for time base calculations in the RTE in case TimingEvents are mapped onto this OsIsr. Be aware, that this parameter is

It's the responsibility of the integrator to ensure the activation of the ISR according the configured period. This information is given as part of the OS configuration to support configuration work flows using a fixed set of

*Range* CATEGORY\_1 Interrupt is of category 1

*Link time* -- *Post-build time* --

cyclically triggered interrupt.

*Container Name* OsIsr *Parent Container* Os

*SWS Item* **ECUC\_Os\_00042 :**  *Name* OsIsrCategory

*Configuration Parameters* 

*Parent Container* OsIsr

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

252 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Parent Container* OsIsr

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* OsIsr

*Multiplicity* 0..1

*Post-Build Variant Value* false

*Included Containers* 

*Scope / Dependency* scope: ECU

OsIsrTimingProtection 0..1

*SWS Item* **ECUC\_Os\_00402 :** 

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Type* Reference to [ OsResource ]

*Description* This reference defines the resources accessed by this ISR.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

where the code is placed.

*Link time* -- *Post-build time* --

*Type* Foreign reference to [ SW-ADDR-METHOD ]

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to the memory mapping containing details about the section

timing protection

This container contains all parameters which are related to

If the container exists, the timing protection is used for this interrupt. If the container does not exist, the interrupt is not

supervised regarding timing violations.

*Value Configuration Class Pre-compile time* X All Variants

*Name* OsMemoryMappingCodeLocationRef

*Container Name Multiplicity Scope / Dependency* 

*Pre-compile time* X All Variants

253 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* This container contains a list of times the interrupt uses resources.

OsMemoryMappingCodeLocationRef: EcucForeignReferenceDef destinationType = SW-ADDR-METHOD

+parameter

+parameter

+parameter

+subContainer

SwAddrMethod + memoryAllocationKeywordPolicy: MemoryAllocationKeywordPolicyType [0..1]

+ sectionInitializationPolicy: SectionInitializationPolicyType [0..1]

lowerMultiplicity = 0 upperMultiplicity = 1

+ option: Identifier [0..\*]

<span id="page-252-0"></span>**10.2.18 OsIsrResourceLock**

*Configuration Parameters* 

*SWS Item* **ECUC\_Os\_00388 :**  *Container Name* OsIsrResourceLock *Parent Container* OsIsrTimingProtection

*SWS Item* **ECUC\_Os\_00389 :** 

+parameter

+reference

+ sectionType: MemorySectionType [0..1]

OsIsrPeriod: EcucFloatParamDef lowerMultiplicity = 0 upperMultiplicity = 1

OsIsr: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsIsrCategory: EcucEnumerationParamDef +literal

+literal

+parameter

+reference

+subContainer

OsIsrResourceRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

OsIsrTimingProtection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R20-11

OsResource: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+destination

+reference

+parameter

+parameter

OsIsrResourceLockResourceRef: EcucReferenceDef

+destination

OsIsrResourceLockBudget: EcucFloatParamDef

OsIsrOsInterruptLockBudget: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = INF

min = 0 max = INF

OsIsrResourceLock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CATEGORY\_2: EcucEnumerationLiteralDef

CATEGORY\_1: EcucEnumerationLiteralDef

> OsIsrTimeFrame: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = INF

OsIsrAllInterruptLockBudget: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = INF

> *ARElement AtpBlueprint AtpBlueprintable*

OsIsrExecutionBudget: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = INF

254 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* This parameter contains the maximum time for which the ISR is allowed to

*Name* OsIsrResourceLockBudget

*Description* This parameter contains the maximum time the interrupt is allowed to hold

dependency: Required for scalability class 2 and 4

dependency: Required for scalability class 2 and 4

This container contains all parameters which are related to timing

If the container exists, the timing protection is used for this interrupt. If the container does not exist, the interrupt is not supervised regarding timing

lock all interrupts (via SuspendAllInterrupts() or DisableAllInterrupts()) (in

the given resource (in seconds).

*Link time* -- *Post-build time* --

*Description* Reference to the resource the locking time is depending on

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* OsIsrResourceLock

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Os\_00390 :** 

*Parent Container* OsIsrResourceLock

*Name* OsIsrResourceLockResourceRef

*Type* Reference to [ OsResource ]

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Description* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

<span id="page-253-0"></span>**10.2.19 OsIsrTimingProtection**

*Parent Container* OsIsr

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant* false

*Range* [0 .. INF]

*SWS Item* **ECUC\_Os\_00326 :**  *Container Name* OsIsrTimingProtection

*SWS Item* **ECUC\_Os\_00229 :** 

*Type* EcucFloatParamDef

*Name* OsIsrAllInterruptLockBudget *Parent Container* OsIsrTimingProtection

protection

violations.

seconds).

*Range* [0 .. INF]

*Scope / Dependency* scope: ECU

*Pre-compile time* X All Variants

dependency: Required for scalability class 2 and 4

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* The parameter contains the maximum allowed execution time of the

*Pre-compile time* X All Variants

dependency: Required for scalability class 2 and 4

*Description* This parameter contains the maximum time for which the ISR is allowed to

*Pre-compile time* X All Variants

dependency: Required for scalability class 2 and 4

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

lock all Category 2 interrupts (via SuspendOSInterrupts()) (in seconds).

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

interrupt (in seconds).

*Value Configuration Class Pre-compile time* X All Variants

255 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Multiplicity* 

*Class* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF]

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF]

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Os\_00223 :**  *Name* OsIsrTimeFrame *Parent Container* OsIsrTimingProtection

*SWS Item* **ECUC\_Os\_00387 :** 

*Type* EcucFloatParamDef

*Name* OsIsrOsInterruptLockBudget *Parent Container* OsIsrTimingProtection

*SWS Item* **ECUC\_Os\_00222 :**  *Name* OsIsrExecutionBudget *Parent Container* OsIsrTimingProtection

*Type* EcucFloatParamDef

*Multiplicity Configuration* 

256 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter contains the minimum inter-arrival time between successive interrupts (in seconds).

> *Link time* -- *Post-build time* --

> *Link time* -- *Post-build time* --

OsIsrResourceLock 0..\* This container contains a list of times the interrupt uses resources.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

application.

*Description* Maximum number of cores that are controlled by the OS.

*Pre-compile time* X All Variants

dependency: Required for scalability class 2 and 4

Per CPU exactly one OS object has to be defined.

The OS uses the value internally. It depends on the ECU HW.

OS is the object used to define ISO 17356-3 properties for an ISO 17356

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Included Containers* 

<span id="page-255-0"></span>**10.2.20 OsOS**

*Description* 

*Class* 

*Range* [0 .. INF]

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Os\_00044 :** 

*SWS Item* **ECUC\_Os\_01019 :**  *Name* OsNumberOfCores

*Type* EcucIntegerParamDef

*Container Name* OsOS *Parent Container* Os

*Parent Container* OsOS

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*Configuration Parameters* 

*Type* EcucFloatParamDef

257 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Pre-compile time* X All Variants

*Description* The Status attribute specifies whether a system with standard or extended status

has to be used. Automatic assignment is not supported for this attribute.

*Description* A scalability class for each System Object "OS" has to be selected. In order to

*Pre-compile time* X All Variants

SC2 -- SC3 -- SC4 --

*Link time* -- *Post-build time* --

*Description* Select stack monitoring of Tasks/Category 2 ISRs true: Stacks are monitored false: Stacks are not monitored

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

STANDARD --

*Link time* -- *Post-build time* --

customize the operating system to the needs of the user and to take full advantage of the processor features the operating system can be scaled according to the

If the scalability class is omitted this translates to the OIL AUTO mechanism.

*SWS Item* **ECUC\_Os\_00259 :**  *Name* OsScalabilityClass

scalability classes.

*Range* SC1 --

*Type* EcucEnumerationParamDef

scope: ECU

*SWS Item* **ECUC\_Os\_00307 :**  *Name* OsStackMonitoring

*Type* EcucBooleanParamDef

*Parent Container* OsOS

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Name* OsStatus *Parent Container* OsOS

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Os\_00046 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Os\_00406 :** 

*Range* EXTENDED --

*Parent Container* OsOS

*Multiplicity* 0..1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class*

*Scope / Dependency* 

258 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Name* OsUseArti *Parent Container* OsOS

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* OsOS

*Multiplicity* 1

*Included Containers* 

*Default value* true *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00049 :**  *Name* OsUseResScheduler

*Type* EcucBooleanParamDef

*Parent Container* OsOS

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Os\_00048 :**  *Name* OsUseParameterAccess

*Description* As defined by ISO 17356

*Type* EcucBooleanParamDef

*Parent Container* OsOS

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Os\_00047 :**  *Name* OsUseGetServiceId

*Description* As defined by ISO 17356

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Description* The OsUseArti attribute defines whether the OS uses and calls ARTI

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* The OsUseResScheduler attribute defines whether the resource

*Link time* -- *Post-build time* --

RES\_SCHEDULER is used within the application.

generator.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Type* EcucBooleanParamDef

hooks. This includes also the generation of related ARTI artifacts by the

259 of 342 Document ID 34: AUTOSAR\_SWS\_OS

OsNumberOfCores: EcucIntegerParamDef

> min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

OsHooks 1 Container to structure all hooks belonging to the OS

EcucEnumerationParamDef

OsScalabilityClass: EcucEnumerationParamDef lowerMultiplicity = 0

OsStackMonitoring: EcucBooleanParamDef

OsUseGetServiceId: EcucBooleanParamDef

+parameter

+parameter

+parameter

+subContainer

+parameter

OsHooks: EcucParamConfContainerDef

OsOS:

+container

Os: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

EcucParamConfContainerDef OsStatus:

+parameter

AUTOSAR CP R20-11

STANDARD: EcucEnumerationLiteralDef

EXTENDED: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

SC1: EcucEnumerationLiteralDef

SC2: EcucEnumerationLiteralDef

SC3: EcucEnumerationLiteralDef

SC4: EcucEnumerationLiteralDef

OsUseResScheduler: EcucBooleanParamDef defaultValue = true

OsUseArti: EcucBooleanParamDef

+parameter

+parameter

+parameter

OsUseParameterAccess: EcucBooleanParamDef

260 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Link time* --

*Description* Container to structure the configuration parameters of one peripheral area.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

18446744073709551615

*Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

18446744073709551615

18446744073709551615

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

The container short name can be used to access this area.

<span id="page-259-0"></span>**10.2.21 OsPeripheralArea**

*Parent Container* Os

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00398 :**  *Name* OsPeripheralAreaId *Parent Container* OsPeripheralArea *Description* Id of peripheral area.

*SWS Item* **ECUC\_Os\_00399 :** 

*Type* EcucIntegerParamDef

*Parent Container* OsPeripheralArea

*Name* OsPeripheralAreaStartAddress

*Description* First valid address of a peripheral area.

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 0 ..

*Default value* -- *Post-Build Variant Value* false *Scope / Dependency* scope: local

*Multiplicity* 1

*Range* 0 ..

*Multiplicity* false

*Default value* --

*Post-Build Variant* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Os\_00397 :**  *Container Name* OsPeripheralArea

*SWS Item* **ECUC\_Os\_00400 :** 

*Type* EcucIntegerParamDef

*Parent Container* OsPeripheralArea

*Name* OsPeripheralAreaEndAddress

*Description* Last valid address of a peripheral area.

261 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Post-build time* --

*Description* Reference to application which have access to this object.

An OsResource object is used to co-ordinate the concurrent access by tasks and ISRs to a shared resource, e.g. the scheduler, any program

LINKED The resource is a linked resource (a

STANDARD The resource is a standard resource.

second name for a existing resource).

sequence, memory or any hardware area.

*Range* INTERNAL The resource is an internal resource.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Reference to applications which have an access to this object.

*Scope / Dependency* scope: local

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false *Scope / Dependency* scope: local

*Post-Build Variant* 

*No Included Containers* 

<span id="page-260-0"></span>**10.2.22 OsResource**

*Parent Container* Os

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Os\_00050 :**  *Name* OsResourceProperty

*Description* This specifies the type of the resource.

*Type* EcucEnumerationParamDef

scope: local

*Name* OsResourceAccessingApplication

*Type* Reference to [ OsApplication ]

*SWS Item* **ECUC\_Os\_00051 :** 

*Parent Container* OsResource

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Parent Container* OsResource

*Description* 

*SWS Item* **ECUC\_Os\_00401 :** 

*Parent Container* OsPeripheralArea

*SWS Item* **ECUC\_Os\_00252 :**  *Container Name* OsResource

*Name* OsPeripheralAreaAccessingApplication

*Type* Reference to [ OsApplication ]

STANDARD: EcucEnumerationLiteralDef

> OsApplication: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

LINKED: EcucEnumerationLiteralDef

INTERNAL: EcucEnumerationLiteralDef

+literal

+literal

+literal

+destination

*Pre-compile time* X All Variants

*Description* The link to the resource. Must be valid if OsResourceProperty is LINKED.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

+reference

+destination

+parameter

+reference

If OsResourceProperty is not LINKED the value is ignored.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

262 of 342 Document ID 34: AUTOSAR\_SWS\_OS

OsResourceAccessingApplication: EcucReferenceDef

upperMultiplicity = \* lowerMultiplicity = 0

OsResourceProperty: EcucEnumerationParamDef

OsResourceLinkedResourceRef: EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 0

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* OsResource

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

OsResource: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Os\_00052 :** 

*Name* OsResourceLinkedResourceRef

*Type* Reference to [ OsResource ]

*Class* 

An OsScheduleTable addresses the synchronization issue by providing an encapsulation of a statically defined set of alarms that cannot be modified

263 of 342 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-262-0"></span>**10.2.23 OsScheduleTable**

*Parent Container* Os

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00144 :** 

*Parent Container* OsScheduleTable

*Type* EcucBooleanParamDef

*Name* OsScheduleTableRepeating

processed.

*Value Configuration Class Pre-compile time* X All Variants

schedule table.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* This parameter contains a reference to the counter which drives the

*Link time* -- *Post-build time* --

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Os\_00054 :** 

*Name* OsSchTblAccessingApplication

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Os\_00145 :** 

*Parent Container* OsScheduleTable

*Name* OsScheduleTableCounterRef

*Type* Reference to [ OsCounter ]

*Description* 

*SWS Item* **ECUC\_Os\_00141 :**  *Container Name* OsScheduleTable

*SWS Item* **ECUC\_Os\_00053 :**  *Name* OsScheduleTableDuration

*Parent Container* OsScheduleTable

*Type* EcucIntegerParamDef

at runtime.

*Description* This parameter defines the modulus of the schedule table (in ticks).

18446744073709551615

*Link time* -- *Post-build time* --

*Description* true: first expiry point on the schedule table shall be processed at final

expiry point delay ticks after the final expiry point is processed.

false: the schedule table processing stops when the final expiry point is

*Value Configuration Class Pre-compile time* X All Variants

264 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Parent Container* OsScheduleTable

*Type* Reference to [ OsApplication ]

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

OsScheduleTableAutostart 0..1

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

*Class* 

*Description* Reference to applications which have an access to this object.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Pre-compile time* X All Variants

schedule tables during runtime.

OsScheduleTableExpiryPoint 1..\* The point on a Schedule Table at which the OS activates tasks and/or sets events OsScheduleTableSync 0..1 This container specifies the synchronization parameters of the schedule table.

This container specifies if and how the schedule table is started on startup of the Operating System. The options to start a schedule table correspond to the API calls to start

OsEvent: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsScheduleTableSetEventRef:

EcucIntegerParamDef min = 0

+reference

OsScheduleTableMaxShorten: EcucIntegerParamDef min = 0

+destination

OsAppMode: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

OsScheduleTableAutostartType: EcucEnumerationParamDef

> NONE: EcucEnumerationLiteralDef

EXPLICIT: EcucEnumerationLiteralDef

+literal

This container specifies if and how the schedule table is started on startup of the Operating System. The options to start a schedule table correspond

+literal

+literal

+destination

IMPLICIT: EcucEnumerationLiteralDef

EcucReferenceDef OsScheduleTableEventSetting:

+reference

upperMultiplicity = 1 OsScheduleTableMaxLengthen:

+parameter

+parameter

+parameter

EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsScheduleTblAdjustableExpPoint: EcucParamConfContainerDef lowerMultiplicity = 0

OsCounter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+subContainer

+subContainer

+parameter

+subContainer

OsScheduleTableTaskActivation: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsScheduleTblExpPointOffset: EcucIntegerParamDef min = 0

> OsScheduleTableAppModeRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 1

OsScheduleTblSyncStrategy: EcucEnumerationParamDef defaultValue = NONE

OsScheduleTblExplicitPrecision: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0

+parameter

+destination

+parameter

+reference

+parameter

OsApplication: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsScheduleTableStartValue: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

OsScheduleTableActivateTaskRef: EcucReferenceDef

+literal

+literal

+literal

OsTask: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+destination +destination

ABSOLUTE: EcucEnumerationLiteralDef

RELATIVE: EcucEnumerationLiteralDef

SYNCHRON: EcucEnumerationLiteralDef

OsScheduleTableSetEventTaskRef: EcucReferenceDef

+reference

265 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* This specifies the type of the autostart for the schedule table.

to the API calls to start schedule tables during runtime.

OsScheduleTable: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsScheduleTableRepeating: EcucBooleanParamDef

+parameter

+reference

+subContainer

OsScheduleTableCounterRef: EcucReferenceDef

OsScheduleTableExpiryPoint: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

> OsScheduleTableSync: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

OsSchTblAccessingApplication: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

+reference

<span id="page-264-0"></span>**10.2.24 OsScheduleTableAutostart**

*SWS Item* **ECUC\_Os\_00335 :** 

*Parent Container* OsScheduleTable

*Name* OsScheduleTableAutostartType *Parent Container* OsScheduleTableAutostart

*SWS Item* **ECUC\_Os\_00056 :** 

*Description* 

*Configuration Parameters* 

*Container Name* OsScheduleTableAutostart

+subContainer

OsScheduleTableAutostart: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

+subContainer

OsScheduleTableDuration: EcucIntegerParamDef

with the StartScheduleTableAbs() service.

with the StartScheduleTableRel() service.

with the StartScheduleTableSynchron()

266 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Os\_00057 :** 

*Type* EcucIntegerParamDef

*Multiplicity* 0..1

*Range* 0 ..

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 1..\*

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Os\_00058 :** 

*Name* OsScheduleTableAppModeRef *Parent Container* OsScheduleTableAutostart

*Type* Reference to [ OsAppMode ]

*Default value* --

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Name* OsScheduleTableStartValue *Parent Container* OsScheduleTableAutostart

*Range* ABSOLUTE The schedule table is started during startup

*Pre-compile time* X All Variants

*Description* Absolute autostart tick value when the schedule table starts. Only used if

OsScheduleTableAutostartType is RELATIVE.

*Pre-compile time* X All Variants

*Description* Reference in which application modes the schedule table should be started

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

the OsScheduleTableAutostartType is ABSOLUTE.

Relative offset in ticks when the schedule table starts. Only used if the

*Link time* -- *Post-build time* --

18446744073709551615

*Value Configuration Class Pre-compile time* X All Variants

during startup

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

RELATIVE The schedule table is started during startup

SYNCHRON The schedule table is started during startup

service.

267 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* The offset from zero (in ticks) at which the expiry point is to be processed.

*Description* The point on a Schedule Table at which the OS activates tasks and/or sets

*Scope / Dependency* scope: ECU

<span id="page-266-0"></span>**10.2.25 OsScheduleTableEventSetting**

*Container Name* OsScheduleTableEventSetting *Parent Container* OsScheduleTableExpiryPoint

*Name* OsScheduleTableSetEventRef *Parent Container* OsScheduleTableEventSetting

*Description* Event that is triggered by that schedule table.

*Description* Reference to event that will be set by action

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*SWS Item* **ECUC\_Os\_00059 :** 

*SWS Item* **ECUC\_Os\_00060 :** 

*Type* Reference to [ OsEvent ]

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Description* -- *Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00061 :** 

*Type* Reference to [ OsTask ]

<span id="page-266-1"></span>**10.2.26 OsScheduleTableExpiryPoint**

*Container Name* OsScheduleTableExpiryPoint

*Name* OsScheduleTblExpPointOffset *Parent Container* OsScheduleTableExpiryPoint

events

*SWS Item* **ECUC\_Os\_00143 :** 

*Parent Container* OsScheduleTable

*SWS Item* **ECUC\_Os\_00062 :** 

*Name* OsScheduleTableSetEventTaskRef *Parent Container* OsScheduleTableEventSetting

268 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Multiplicity* 1

*Range* 0 ..

OsScheduleTblAdjustableExpPoin

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* 

*Included Containers* 

*Type* EcucIntegerParamDef

18446744073709551615

*Link time* -- *Post-build time* --

OsScheduleTableEventSetting 0..\* Event that is triggered by that schedule table. OsScheduleTableTaskActivation 0..\* Task that is triggered by that schedule table.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

<sup>t</sup>0..1 Adjustable expiry point

*Description* Task that is triggered by that schedule table.

*Description* Reference to task that will be activated by action

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-267-0"></span>**10.2.27 OsScheduleTableTaskActivation**

*Container Name* OsScheduleTableTaskActivation *Parent Container* OsScheduleTableExpiryPoint

*Name* OsScheduleTableActivateTaskRef *Parent Container* OsScheduleTableTaskActivation

*SWS Item* **ECUC\_Os\_00066 :** 

*SWS Item* **ECUC\_Os\_00067 :** 

*Type* Reference to [ OsTask ]

<span id="page-267-1"></span>**10.2.28 OsScheduleTblAdjustableExpPoint**

*Name* OsScheduleTableMaxLengthen *Parent Container* OsScheduleTblAdjustableExpPoint

*Container Name* OsScheduleTblAdjustableExpPoint *Parent Container* OsScheduleTableExpiryPoint *Description* Adjustable expiry point

*SWS Item* **ECUC\_Os\_00068 :** 

*SWS Item* **ECUC\_Os\_00069 :** 

269 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Link time* --

*Pre-compile time* X All Variants

*Description* This container specifies the synchronization parameters of the schedule

*Description* This configuration is only valid if the explicit synchronization is used.

18446744073709551615

*Description* The maximum positive adjustment that can be made to the expiry point

offset (in ticks).

*Value Configuration Class Pre-compile time* X All Variants

offset (in ticks).

*Value Configuration Class Pre-compile time* X All Variants

18446744073709551615

*Link time* -- *Post-build time* --

18446744073709551615

*Link time* -- *Post-build time* --

*Description* The maximum negative adjustment that can be made to the expiry point

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00070 :** 

*Type* EcucIntegerParamDef

*Name* OsScheduleTableMaxShorten *Parent Container* OsScheduleTblAdjustableExpPoint

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: local

<span id="page-268-0"></span>**10.2.29 OsScheduleTableSync**

*SWS Item* **ECUC\_Os\_00063 :**  *Container Name* OsScheduleTableSync *Parent Container* OsScheduleTable

*SWS Item* **ECUC\_Os\_00064 :** 

*Parent Container* OsScheduleTableSync

*Type* EcucIntegerParamDef

table.

*Name* OsScheduleTblExplicitPrecision

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Range* 0 ..

*Multiplicity* false *Post-Build Variant Value* false

*Default value* --

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Type* EcucIntegerParamDef

counter but processing needs to be synchronized with a different counter which is not an OS counter object.

the counter with which synchronisation is

270 of 342 Document ID 34: AUTOSAR\_SWS\_OS

LOCK\_CAT2\_INTERRUPTS -- LOCK\_NOTHING -- LOCK\_WITH\_RES\_SCHEDULER --

*Description* Lock method which is used when a spinlock is taken. Note that it is possible that a

*Post-build time* --

*Link time* -- *Post-build time* --

*Description* AUTOSAR OS provides support for synchronization in two ways: explicit and

*Range* EXPLICIT The schedule table is driven by an OS

*Pre-compile time* X All Variants

*Description* An OsSpinlock object is used to co-ordinate concurrent access by

TASKs/ISR2s on different cores to a shared resource.

user (e.g. a Task) might hold more than one spinlock. In this case the last lock taken is forced to use at least a lock methode which locks as strong as the current

*Link time* -- *Post-build time* --

IMPLICIT The counter driving the schedule table is

NONE No support for synchronisation.

required.

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Os\_00065 :** 

*Multiplicity* 1

*Default value* NONE

*No Included Containers* 

<span id="page-269-0"></span>**10.2.30 OsSpinlock**

*Parent Container* Os

*Parent Container* OsSpinlock

*Configuration Parameters*

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Name* OsScheduleTblSyncStrategy *Parent Container* OsScheduleTableSync

implicit.

*Type* EcucEnumerationParamDef

scope: ECU

*SWS Item* **ECUC\_Os\_00258 :** 

*Container Name* OsSpinlock

*SWS Item* **ECUC\_Os\_01038 :**  *Name* OsSpinlockLockMethod

one.

*Type* EcucEnumerationParamDef

*Range* LOCK\_ALL\_INTERRUPTS --

271 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Reference to OsApplications that have an access to this object.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to OsApplications that have an access to this object.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

skip a spinlock.

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

To check whether a spinlock can be occupied (in a nested way) without any danger of deadlock, a linked list of spinlocks can be defined. A spinlock can only be occupied in the order of the linked list. It is allowed to

If no linked list is specified, spinlocks cannot be nested.

*Pre-compile time* X All Variants

*Default value* LOCK\_NOTHING

scope: local

*Name* OsSpinlockAccessingApplication

*Type* Reference to [ OsApplication ]

*SWS Item* **ECUC\_Os\_01021 :** 

*Parent Container* OsSpinlock

*Scope / Dependency* scope: local

*Parent Container* OsSpinlock

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Os\_01022 :**  *Name* OsSpinlockSuccessor

*Type* Reference to [ OsSpinlock ]

*Multiplicity* 1..\*

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

+destination

+literal

+literal

+literal

+literal

272 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* This attribute defines the maximum number of queued activation requests

for the task. A value equal to "1" means that at any time only a single activation is permitted for this task. Note that the value must be a natural

OsSpinlockAccessingApplication: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

OsSpinlockSuccessor: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

OsSpinlockLockMethod: EcucEnumerationParamDef defaultValue = LOCK\_NOTHING

+parameter

*Description* This container represents an ISO 17356 task.

number starting at 1.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

+reference

+reference

+destination

OsSpinlock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-271-0"></span>**10.2.31 OsTask**

*Configuration Parameters* 

*SWS Item* **ECUC\_Os\_00073 :** 

*SWS Item* **ECUC\_Os\_00074 :**  *Name* OsTaskActivation

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Container Name* OsTask *Parent Container* Os

*Parent Container* OsTask

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00404 :**  *Name* OsTaskPeriod *Parent Container* OsTask

AUTOSAR CP R20-11

OsApplication: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

LOCK\_ALL\_INTERRUPTS: EcucEnumerationLiteralDef

LOCK\_CAT2\_INTERRUPTS: EcucEnumerationLiteralDef

LOCK\_WITH\_RES\_SCHEDULER: EcucEnumerationLiteralDef

LOCK\_NOTHING: EcucEnumerationLiteralDef

273 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Pre-compile time* X All Variants

NON Task is not preemptable.

*Description* This parameter specifies the period in seconds of this task in case of a

cyclically with a unknown period value.

is not supposed to be relevant for the OS!

*Pre-compile time* X All Variants

*Description* The priority of a task is defined by the value of this attribute. This value has

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

ordering of the tasks.

*Value Configuration Class Pre-compile time* X All Variants

correspond to higher priorities.

*Link time* -- *Post-build time* --

*Description* The OsTaskSchedule attribute defines the preemptability of the task.

*Range* FULL Task is preemptable.

*Link time* -- *Post-build time* --

If this parameter is not given the task can be activated sporadicly or

This information is given as part of the OS configuration to support

configuration work flows using a fixed set of OsTasks.

This value is information, e.g. for time base calculations in the RTE in case TimingEvents are mapped onto this OsTask.Be aware, that this parameter

to be understood as a relative value, i.e. the values show only the relative

ISO 17356-3 defines the lowest priority as zero (0); larger values

If this attribute is set to NON, no internal resources may be assigned to this task.

cyclically activated task.

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Parent Container* OsTask

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00076 :**  *Name* OsTaskSchedule

*Type* EcucEnumerationParamDef

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Type* EcucFloatParamDef

*Range* [-INF .. INF]

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Os\_00075 :**  *Name* OsTaskPriority *Parent Container* OsTask

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

274 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Scope / Dependency*  scope: local

*Name* OsMemoryMappingCodeLocationRef

*Description* Reference to the memory mapping containing details about the section

where the code is placed.

*Link time* -- *Post-build time* --

*Description* Reference to applications which have an access to this object.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* This reference defines the list of events the extended task may react on.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This reference defines a list of resources accessed by this task.

*Value Configuration Class Pre-compile time* X All Variants

*Type* Foreign reference to [ SW-ADDR-METHOD ]

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_Os\_00402 :** 

*Parent Container* OsTask

*Multiplicity* 0..1

*Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* OsTask

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* OsTask

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* OsTask

*Multiplicity* 0..\*

*SWS Item* **ECUC\_Os\_00079 :**  *Name* OsTaskResourceRef

*Type* Reference to [ OsResource ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Os\_00078 :**  *Name* OsTaskEventRef

*Type* Reference to [ OsEvent ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Os\_00077 :** 

*Name* OsTaskAccessingApplication

*Type* Reference to [ OsApplication ]

This container determines whether the task is activated during

If the task shall be activated during the system start-up, this container is present and holds the references to the application

the system start-up procedure or not for some specific

modes in which the task is auto-started.

275 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Pre-compile time* X All Variants

application modes.

OsTaskTimingProtection 0..1 This container contains all parameters regarding timing protection of the task.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Post-Build Variant* 

*Included Containers* 

*Class* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

OsTaskAutostart 0..1

*Multiplicity Configuration* 

OsMemoryMappingCodeLocationRef: EcucForeignReferenceDef destinationType = SW-ADDR-METHOD lowerMultiplicity = 0 upperMultiplicity = 1

SwAddrMethod + memoryAllocationKeywordPolicy: MemoryAllocationKeywordPolicyType [0..1]

+ sectionInitializationPolicy: SectionInitializationPolicyType [0..1]

OsAppMode: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+ sectionType: MemorySectionType [0..1]

+ option: Identifier [0..\*]

+reference

OsTaskTimeFrame: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = INF

OsTaskAllInterruptLockBudget: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = INF

OsTaskResourceLockResourceRef: EcucReferenceDef OsTaskResourceLockBudget: EcucFloatParamDef

min = 0 max = INF

+reference

+parameter

+destination

+parameter

This container determines whether the task is activated during the system

If the task shall be activated during the system start-up, this container is present and holds the references to the application modes in which the

start-up procedure or not for some specific application modes.

+parameter

OsTaskAppModeRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 1

OsResource: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsTaskResourceLock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

OsTaskExecutionBudget: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = INF

OsTaskOsInterruptLockBudget: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = INF

OsApplication: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsEvent: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+destination

+literal

+literal

+parameter

+reference

+subContainer +destination

+parameter

+destination

task is auto-started.

+parameter

+subContainer

OsTaskPriority: EcucIntegerParamDef min = 0 max = 4294967295

NON: EcucEnumerationLiteralDef FULL: EcucEnumerationLiteralDef

OsTaskAutostart: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

OsTaskResourceRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

+reference +destination

OsTaskTimingProtection: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

OsTaskAccessingApplication: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

> OsTaskPeriod: EcucFloatParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

<span id="page-275-0"></span>**10.2.32 OsTaskAutostart**

*Parent Container* OsTask

*Configuration Parameters* 

*Description* 

*SWS Item* **ECUC\_Os\_00080 :**  *Container Name* OsTaskAutostart

*SWS Item* **ECUC\_Os\_00081 :**  *Name* OsTaskAppModeRef *Parent Container* OsTaskAutostart

+reference

+subContainer

OsTaskActivation: EcucIntegerParamDef min = 1 max = 4294967295

OsTaskEventRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

OsTaskSchedule: EcucEnumerationParamDef

+parameter

+reference

+parameter

276 of 342 Document ID 34: AUTOSAR\_SWS\_OS

OsTask: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

AUTOSAR CP R20-11

*ARElement AtpBlueprint AtpBlueprintable*

*Description* Reference to application modes in which that task is activated on startup of

*Pre-compile time* X All Variants

*Description* This container contains the worst case time between getting and releasing

*Description* This parameter contains the maximum time the task is allowed to lock the

dependency: Required for scalability class 2 and 4

a given resource (in seconds).

resource (in seconds)

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

the OS

*Type* Reference to [ OsAppMode ]

*Multiplicity* 1..\*

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* 

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Range* [0 .. INF]

*Scope / Dependency* scope: ECU

<span id="page-276-0"></span>**10.2.33 OsTaskResourceLock**

*SWS Item* **ECUC\_Os\_00082 :**  *Container Name* OsTaskResourceLock *Parent Container* OsTaskTimingProtection

*SWS Item* **ECUC\_Os\_00083 :** 

*Parent Container* OsTaskResourceLock

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Os\_00084 :** 

*Parent Container* OsTaskResourceLock

*Type* Reference to [ OsResource ]

*Name* OsTaskResourceLockResourceRef

*Description* Reference to the resource used by the task

*Value Configuration Class Pre-compile time* X All Variants

*Name* OsTaskResourceLockBudget

*Post-Build Variant* 

*Class* 

277 of 342 Document ID 34: AUTOSAR\_SWS\_OS

dependency: Required for scalability class 2 and 4

278 of 342 Document ID 34: AUTOSAR\_SWS\_OS

dependency: Required for scalability class 2 and 4

*Description* This container contains all parameters regarding timing protection of the

*Description* This parameter contains the maximum time for which the task is allowed to

*Pre-compile time* X All Variants

dependency: Required for scalability class 2 and 4

*Description* This parameter contains the maximum allowed execution time of the task

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

(in seconds).

*Value Configuration Class Pre-compile time* X All Variants

lock all interrupts (via SuspendAllInterrupts() or DisableAllInterrupts()) (in

*No Included Containers* 

<span id="page-277-0"></span>**10.2.34 OsTaskTimingProtection**

*SWS Item* **ECUC\_Os\_00325 :**  *Container Name* OsTaskTimingProtection

*SWS Item* **ECUC\_Os\_00085 :** 

*Type* EcucFloatParamDef

task.

*Name* OsTaskAllInterruptLockBudget *Parent Container* OsTaskTimingProtection

seconds).

*Parent Container* OsTask

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF]

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF]

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Os\_00185 :**  *Name* OsTaskExecutionBudget *Parent Container* OsTaskTimingProtection

*Type* EcucFloatParamDef

279 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* Allows the user to define constants which can be e.g. used to compare

OsTaskResourceLock 0..\* This container contains the worst case time between getting

*SWS Item* **ECUC\_Os\_00086 :** 

*Type* EcucFloatParamDef

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF]

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Included Containers* 

*Class* 

*Range* [0 .. INF]

*Scope / Dependency* scope: ECU

<span id="page-278-0"></span>**10.2.35 OsTimeConstant**

*SWS Item* **ECUC\_Os\_00386 :**  *Container Name* OsTimeConstant *Parent Container* OsCounter

*SWS Item* **ECUC\_Os\_00391 :**  *Name* OsTaskTimeFrame *Parent Container* OsTaskTimingProtection

*Type* EcucFloatParamDef

*Name* OsTaskOsInterruptLockBudget *Parent Container* OsTaskTimingProtection

*Description* This parameter contains the maximum time for which the task is allowed to

*Pre-compile time* X All Variants

dependency: Required for scalability class 2 and 4

*Description* The minimum inter-arrival time between activations and/or releases of a

*Pre-compile time* X All Variants

dependency: Only available in scalability class 2 and 4

and releasing a given resource (in seconds).

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

task (in seconds).

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

lock all Category 2 interrupts (via SuspendOSInterrupts()) (in seconds).

A time value will be converted to a timer tick value during generation and can later on accessed via the OsConstName. The conversation is done by

280 of 342 Document ID 34: AUTOSAR\_SWS\_OS

time values with timer tick values.

*Description* This parameter contains the value of the constant in seconds.

*Link time* -- *Post-build time* --

<span id="page-279-0"></span>**10.3 Containers and configuration parameter extensions of the** 

This section describes the content of the IOC Configuration Description that is

*Value Configuration Class Pre-compile time* X All Variants

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

**IOC**

*Range* [0 .. INF]

*Scope / Dependency* scope: ECU

needed for the generation of the IOC API.

*SWS Item* **ECUC\_Os\_00002 :**  *Name* OsTimeValue *Parent Container* OsTimeConstant

*Type* EcucFloatParamDef

rounding time values to the nearest fitting tick value.

EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+container

SW Component Template

+ option: Identifier [0..\*]

Representation of a 1:1 or N:1 or N:M (unqueued only)

communication between software parts located in different OS-Applications that are bound to the same or to different cores. The name shall begin with the name of the sending software service and be followed by a unique identifier delivered by the sending software service. In the case of RTE as user attention shall be paid on the fact that uniqueness for identifier names has to be reached over ports, data elements, object instances and maybe additional identification properties (E.g. Case 1:N

*AbstractImplementationDataType* ImplementationDataType + dynamicArraySizeProfile: String [0..1] + isStructWithOptionalElement: Boolean [0..1] + typeEmitter: NameToken [0..1]

SwAddrMethod + memoryAllocationKeywordPolicy: MemoryAllocationKeywordPolicyType [0..1]

+ sectionInitializationPolicy: SectionInitializationPolicyType [0..1] + sectionType: MemorySectionType [0..1]

*ARElement AtpBlueprint AtpBlueprintable*

OsIocDataTypeRef: EcucForeignReferenceDef destinationType = IMPLEMENTATION-DATA-TYPE

> OsMemoryMappingCodeLocationRef: EcucForeignReferenceDef

OsIocSendingOsApplicationRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

upperMultiplicity = 1 OsApplication:

+destination

+destination

DO\_NOT\_CARE: EcucEnumerationLiteralDef

OsIocReceiverPullCB: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

OsIocSenderId: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 0

OsIocReceivingOsApplicationRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+literal

FUNCTION: EcucEnumerationLiteralDef

+reference

+parameter

+reference

+parameter

+parameter

+reference

*Description* Configuration of the IOC (Inter OS Application Communicator).

+literal

+literal

+parameter

+reference

OsIocReceiverId: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

MACRO: EcucEnumerationLiteralDef

lowerMultiplicity = 1 upperMultiplicity = 1

OsIocInitValue: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1 OsIocDataPropertyIndex: EcucIntegerParamDef max = 255 upperMultiplicity = 1 lowerMultiplicity = 0

> lowerMultiplicity = 0 upperMultiplicity = 1

OsIocBufferLength: EcucIntegerParamDef max = 4294967295 upperMultiplicity = 1 lowerMultiplicity = 0

OsIocDataProperties: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

*SWS Item* **ECUC\_Os\_01000 :** 

*Container Name MultiplicityScope / Dependency* 

*Container Name* OsIoc *Parent Container* Os

OsIocCommunication 0..\*

*Configuration Parameters* 

*Included Containers* 

+parameter

+subContainer

OsIocReceiverProperties: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+parameter

+parameter

+subContainer

OsIocFunctionImplementationKind: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = DO\_NOT\_CARE

OsIocSenderProperties: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

281 of 342 Document ID 34: AUTOSAR\_SWS\_OS

<NameSpace>\_UniqueID

mapping to 1:1). Example:

OsIoc: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

+subContainer

<span id="page-280-0"></span>**10.3.1 OsIoc**

Os: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

> OsIocCommunication: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

Representation of a 1:1 or N:1 or N:M (unqueued only) communication between software parts located in different OS-Applications that are bound

The name shall begin with the name of the sending software service and be followed by a unique identifier delivered by the sending software service. In the case of RTE as user attention shall be paid on the fact that uniqueness for identifier names has to be reached over ports, data elements, object instances and maybe additional identification properties

This configuration information shall allow the optimization of the needed memory for communications requiring buffers within the RTE and within

> Representation of receiver properties for one communication. For each OsIocCommunication one (1:1) or many receivers (N:M) have to be defined. This container should be instantiated

Representation of sender properties for one communication. For each OsIocCommunication one (1:1) or many senders (N:1 or N:M) have to be defined. Multiplicity > 1 (N:1 or N:M

communication) is only allowed for Multiplicity of

This container should be instantiated within an

to the same or to different cores.

(E.g. Case 1:N mapping to 1:1).

a queued communication.

<NameSpace>\_UniqueID

*Description* This attribute defines the size of the IOC internal queue to be allocated for

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

OsIocDataProperties 1..\* Data properties of the data to be transferred on the IOC

communication channel.

within an OsIocCommunication.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

Example:

the IOC.

282 of 342 Document ID 34: AUTOSAR\_SWS\_OS

OsIocDataTypeRef = 1.

OsIocCommunication.

<span id="page-281-0"></span>**10.3.2 OsIocCommunication**

*Parent Container* OsIoc

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

OsIocReceiverProperties 1..\*

OsIocSenderProperties 1..\*

*Post-Build Variant* 

*Included Containers* 

*Class* 

*Description* 

*SWS Item* **ECUC\_Os\_01003 :**  *Container Name* OsIocCommunication

*SWS Item* **ECUC\_Os\_01001 :**  *Name* OsIocBufferLength *Parent Container* OsIocCommunication

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

Representation of sender properties for one communication. For each OsIocCommunication one (1:1) or many senders (N:1 or N:M) have to be defined. Multiplicity > 1 (N:1 or N:M communication) is only allowed for

This container should be instantiated within an OsIocCommunication.

FUNCTION Communication is implemented as a

MACRO Communication is implemented as a

function is used.

function

macro

Multiplicity of OsIocDataTypeRef = 1.

*Description* This parameter is used to select whether this communication is implemented as a

*Range* DO\_NOT\_CARE It is not defined whether a macro or a

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Representation of a sender in a N:1 or N:M communication to distinguish

This parameter does not exist in 1:1 communication.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

between senders.

*Multiplicity Configuration Pre-compile time* X All Variants

283 of 342 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-282-0"></span>**10.3.3 OsIocSenderProperties**

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Os\_01036 :** 

*Default value* DO\_NOT\_CARE

*Parent Container* OsIocSenderProperties

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Os\_01016 :**  *Name* OsIocSenderId

*Multiplicity* 0..1

*Post-Build Variant* 

*Range* 0 .. 255 *Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Parent Container* OsIocSenderProperties

*Type* EcucIntegerParamDef

*Name* OsIocFunctionImplementationKind

macro or as a function.

*SWS Item* **ECUC\_Os\_01015 :**  *Container Name* OsIocSenderProperties *Parent Container* OsIocCommunication

284 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Range* DO\_NOT\_CARE It is not defined whether a macro or a

*Description* This parameter is used to select whether this communication is implemented as a

*Class Link time* --

*Name* OsIocSendingOsApplicationRef

*Type* Reference to [ OsApplication ]

*Scope / Dependency* scope: ECU

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 0..1

*SWS Item* **ECUC\_Os\_01037 :** 

*Parent Container* OsIocReceiverProperties

*Type* EcucEnumerationParamDef

*Name* OsIocFunctionImplementationKind

macro or as a function.

*Description* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-283-0"></span>**10.3.4 OsIocReceiverProperties**

*SWS Item* **ECUC\_Os\_01017 :**  *Container Name* OsIocReceiverProperties *Parent Container* OsIocCommunication

*SWS Item* **ECUC\_Os\_01014 :** 

*Parent Container* OsIocSenderProperties

*Post-build time* --

*Link time* -- *Post-build time* --

in the configuration file of the OS.

IRQs

*Value Configuration Class Pre-compile time* X All Variants

OsIocCommunication.

*Link time* -- *Post-build time* --

necessary for the code generation like:

*Description* This attribute is a reference to the sending OS-Application instance defined

communication has to be realized

This information shall allows the generator to get additional information

The core identifiers to find out if an intra or an inter core

 The protection properties of the communicating OS-Applications to find out which protection boundaries have to be crossed.

Interrupt details in case of cross core notification to realize over

Representation of receiver properties for one communication. For each OsIocCommunication one (1:1) or many receivers (N:M) have to be

function is used.

function

defined. This container should be instantiated within an

FUNCTION Communication is implemented as a

*Value Configuration Class Pre-compile time* X All Variants

MACRO Communication is implemented as a

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Representation of a receiver in a N:M communication to distinguish

*Pre-compile time* X All Variants

*Description* This attribute defines the name of a callback function that the IOC shall call on the receiving core for each data reception.

Example: void RTE\_ReceiverPullCB\_RTE25 (void).

shall call the callback function on the receiving core.

In case of non existence of this attribute no ReceiverPullCB notification shall be applied by the IOC. The name of the function shall begin with the name of the receiving module, followed with a callback name and followed

If this attribute does not exist, it means that no ReceiverPullCB shall be called (No notification from IOC is required). If this attribute exists the IOC

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

This parameter does not exist in 1:1 or N:1 communication.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

between receivers.

*Value Configuration Class Pre-compile time* X All Variants

by the IocId.

*Default value* DO\_NOT\_CARE

scope: local

*Parent Container* OsIocReceiverProperties

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Os\_00407 :**  *Name* OsIocReceiverId

*Multiplicity* 0..1

*Post-Build Variant* 

*Class* 

*Range* 0 .. 255 *Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* --

*SWS Item* **ECUC\_Os\_01010 :**  *Name* OsIocReceiverPullCB *Parent Container* OsIocReceiverProperties

*Type* EcucFunctionNameDef

*Multiplicity Configuration* 

*Post-Build Variant Multiplicity* false

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency*  macro

285 of 342 Document ID 34: AUTOSAR\_SWS\_OS

286 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* This parameter is used to define in which order the data is send, e.g.

whether IocSendGroup(A,B) or IocSendGroup(B,A) shall be used.

*Description* Data properties of the data to be transferred on the IOC communication

*Pre-compile time* X All Variants

*Description* This attribute is a reference to the receiving OsApplication instance defined

communication has to be realized

This information allows for the generator to get additional information

The core identifiers to find out if an intra or an inter core

find out which protections have to be crossed

The protection properties of the communicating OsApplications to

Interrupt details in case of cross core notification to realize over

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

in the configuration file of the OS.

IRQs

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

necessary for the code generation like:

*Value Configuration Class Pre-compile time* X All Variants

*regularExpression* --

*Multiplicity Configuration* 

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Range* 0 .. 255

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-285-0"></span>**10.3.5 OsIocDataProperties**

*SWS Item* **ECUC\_Os\_01023 :**  *Container Name* OsIocDataProperties *Parent Container* OsIocCommunication

*SWS Item* **ECUC\_Os\_01035 :**  *Name* OsIocDataPropertyIndex *Parent Container* OsIocDataProperties

*Type* EcucIntegerParamDef

channel.

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_01012 :** 

*Parent Container* OsIocReceiverProperties

*Name* OsIocReceivingOsApplicationRef

*Type* Reference to [ OsApplication ]

*Post-Build Variant* 

*Class* 

287 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Initial Value for the data to be transferred on the IOC communication

*Pre-compile time* X All Variants

*Description* This is the type of the data to be transferred on the IOC communication

only allowed for multiplicity of OsIocDataTypeRef = 1

channel. This attribute is necessary to generate the parameter type of the Ioc functions. Additionally this information should be used to compute the data size for necessary data copy operations within the Ioc module.

If more than one attribute is defined, the IOC generator should generate an IocXxxGroup function (Xxx= CHOICE [Send, Receive, Write, Read]).

N:1 or N:M communication (Multiplicity of OsIocSenderProperties > 1) is

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Type* Foreign reference to [ IMPLEMENTATION-DATA-TYPE ]

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* OsMemoryMappingCodeLocationRef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

channel.

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_01005 :**  *Name* OsIocDataTypeRef *Parent Container* OsIocDataProperties

*Multiplicity Configuration* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00405 :** 

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Os\_01024 :**  *Name* OsIocInitValue *Parent Container* OsIocDataProperties

*Type* EcucStringParamDef

*Post-Build Variant* 

*Class* 

288 of 342 Document ID 34: AUTOSAR\_SWS\_OS

multiplicity 1..\*), else optional.

ArtiHardwareCoreClass 0..1 Contains the layout of an ARTI "Core" object, extending the EcucCoreDefinition.

*Parent Container* OsIocDataProperties

*Type* Foreign reference to [ ]

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity Configuration* 

*No Included Containers* 

support] of this document.

<span id="page-287-1"></span>**10.4.1 ArtiHardware**

*Parent Container* Arti

*Multiplicity* true

ArtiHardwareCoreInstance 0..\*

*Multiplicity Configuration* 

*Configuration Parameters* 

*Included Containers* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00061 :** 

*Container Name Multiplicity Scope / Dependency* 

Exemplary values of the ArtiHardware container:

*Container Name* ArtiHardware

*Post-Build Variant* 

*Class* 

*Description* Reference to the memory mapping containing details about the section

*Pre-compile time* X All Variants

This section describes the structure (containers) and the parameters of ARTI objects related to the OS configuration. ARTI objects are defined by the MOD\_ARTI model.

For a detailed description of the referenced ARTI parameters, please see chapter 10 of SWS\_ClassicPlatformARTI [19\[15\].](#page-18-6) Also refer to application note [\[12.8](#page-335-1) Debug

*Description* The ArtiHardware container contains ARTI extensions to the EcucHardware module.

*Link time* --

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

Description: Represents an instance of an ARTI "Core" object, extending the EcucCoreDefinition. When using ARTI for debugging or hardware based tracing, this is mandatory (i.e.

where the IOC buffer is placed.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-287-0"></span>**10.4Containers and configuration parameters for ARTI**

289 of 342 Document ID 34: AUTOSAR\_SWS\_OS

ArtiCurrentApplicationInstance parameter.

<ECUC-MODULE-CONFIGURATION-VALUES>

<ECUC-CONTAINER-VALUE>

 </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>

 </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>

</ECUC-CONTAINER-VALUE>

</ECUC-MODULE-CONFIGURATION-VALUES>

*SWS Item* **ECUC\_Arti\_00062 :**  *Container Name* ArtiHardwareCoreClass

*SWS Item* **ECUC\_Arti\_00054 :** 

*Parent Container* ArtiHardwareCoreClass

<span id="page-288-0"></span>**10.4.2 ArtiHardwareCoreClass**

*Parent Container* ArtiHardware

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Arti\_00056 :** 

<CONTAINERS>

<...>

<...>

<...>

</CONTAINERS>

*Post-Build Variant* 

*Class* 

REF>

REF>

REF>

 <SHORT-NAME>Vendor1ArtiHardware</SHORT-NAME> <DEFINITION-REF DEST="ECUC-MODULE-DEF">

<SHORT-NAME>ArtiCoreClass</SHORT-NAME>

<SHORT-NAME>ArtiCore0</SHORT-NAME>

<SHORT-NAME>ArtiCore1</SHORT-NAME>

/AUTOSAR/Arti/ArtiHardware</DEFINITION-REF>

<DEFINITION-REF DEST="ECUC-PARAM-CONF-CONTAINER-DEF">

<DEFINITION-REF DEST="ECUC-PARAM-CONF-CONTAINER-DEF">

<DEFINITION-REF DEST="ECUC-PARAM-CONF-CONTAINER-DEF">

*Description* Contains the layout of an ARTI "Core" object, extending the

*Link time* --

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

EcucCoreDefinition.

*Name* ArtiHardwareCoreClassCurrentApplicationRef

*Type* Reference to [ ArtiObjectClassParameter ]

*Description* Refers to the ArtiObjectClassParameter that defines the

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

/AUTOSAR/Arti/ArtiHardware/ArtiHardwareCoreClass</DEFINITION-

/AUTOSAR/Arti/ArtiHardware/ArtiHardwareCoreInstance</DEFINITION-

/AUTOSAR/Arti/ArtiHardware/ArtiHardwareCoreInstance</DEFINITION-

290 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Link time* --

*Name* ArtiHardwareCoreClassCurrentIsrRef

*Type* Reference to [ ArtiObjectClassParameter ]

*Name* ArtiHardwareCoreClassCurrentTaskRef

*Type* Reference to [ ArtiObjectClassParameter ]

*Name* ArtiHardwareCoreClassGenericComponentRef

description.

*Type* Reference to [ ArtiGenericComponentClass ]

*Description* Refers to the ArtiObjectClassParameter that defines the ArtiCurrentIsrInstance parameter.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Refers to the ArtiObjectClassParameter that defines the

ArtiCurrentTaskInstance parameter.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Refers to an ArtiGenericComponentClass that extends the core

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Refers to the ArtiObjectClassParameter that defines the ArtiLastErrorInstance parameter.

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Parent Container* ArtiHardwareCoreClass

*Multiplicity* 0..1

*Post-Build Variant Value* true

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00066 :** 

*Parent Container* ArtiHardwareCoreClass

*Name* ArtiHardwareCoreClassLastErrorRef

*Type* Reference to [ ArtiObjectClassParameter ]

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Arti\_00064 :** 

*Parent Container* ArtiHardwareCoreClass

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Arti\_00058 :** 

*Parent Container* ArtiHardwareCoreClass

291 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Name* ArtiHardwareCoreClassRunningTaskPriorityRef

*Type* Reference to [ ArtiObjectClassParameter ]

Exemplary value of an ArtiHardwareCoreClass container:

ArtiHardware/ArtiHardwareCoreClass</DEFINITION-REF>

<DEFINITION-REF DEST="ECUC-REFERENCE-DEF">/AUTOSAR/Arti/

<DEFINITION-REF DEST="ECUC-REFERENCE-DEF">/AUTOSAR/Arti/

 ArtiHardwareCoreClassCurrentTaskRef</DEFINITION-REF> <VALUE-REF DEST="ECUC-CONTAINER-VALUE">/Vendor1/Vendor1Arti/ ArtiObjectClassParameter\_ArtiHwCore\_CurrentTask</VALUE-REF>

<SHORT-NAME>ArtiCoreClass</SHORT-NAME>

ArtiHardware/ArtiHardwareCoreClass/

ArtiHardware/ArtiHardwareCoreClass/

*Description* Refers to the ArtiObjectClassParameter that defines the

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

<DEFINITION-REF DEST="ECUC-PARAM-CONF-CONTAINER-DEF">/AUTOSAR/Arti/

 ArtiHardwareCoreClassCurrentApplicationRef</DEFINITION-REF> <VALUE-REF DEST="ECUC-CONTAINER-VALUE">/Vendor1/Vendor1Arti/ ArtiObjectClassParameter\_ArtiHwCore\_CurrentApplication

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*No Included Containers* 

<ECUC-CONTAINER-VALUE>

<REFERENCE-VALUES>

 </VALUE-REF> </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>

</ECUC-REFERENCE-VALUE>

 </REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>

<ECUC-REFERENCE-VALUE>

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00094 :** 

*Parent Container* ArtiHardwareCoreClass

*Post-build time* X VARIANT-POST-BUILD

ArtiHwCoreInstanceRunningTaskPriority parameter. This attribute specifies how to evaluate the current priority of the task referred by RUNNINGTASK. The current priority can be different from the static task priority as a result of priority ceiling protocol. This attribute differs from ArtiCurrentTask->ArtiOsTaskClassPriority as here is a single variable while

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

in multiple tasks there is a single variable per task.

Description: Represents an instance of an ARTI "Core" object, extending the EcucCoreDefinition. When using ARTI for debugging or hardware based tracing, this is mandatory (i.e. multiplicity 1..\*), else optional.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* --

*Description* This parameter represents the "CoreID" as given by the OS, returned by

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "current application" that is running on this core.

292 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Link time* --

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "current ISR" that is running on this core.

<span id="page-291-0"></span>**10.4.3 ArtiHardwareCoreInstance**

*SWS Item* **ECUC\_Arti\_00063 :**  *Container Name* ArtiHardwareCoreInstance

*SWS Item* **ECUC\_Arti\_00091 :** 

*Type* EcucIntegerParamDef

*Name* ArtiHardwareCoreInstanceCoreId *Parent Container* ArtiHardwareCoreInstance

GetCoreID().

18446744073709551615

*Name* ArtiHardwareCoreInstanceCurrentApplicationRef

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Name* ArtiHardwareCoreInstanceCurrentIsrRef

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Parent Container* ArtiHardware

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Arti\_00055 :** 

*Parent Container* ArtiHardwareCoreInstance

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Arti\_00057 :** 

*Parent Container* ArtiHardwareCoreInstance

*Description* 

*Class* 

*Post-Build Variant* 

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "current task" that is running on this core.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Refers to an ArtiGenericComponentInstance that extends a core.

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Scope / Dependency* scope: ECU

*Multiplicity* 1

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Post-Build Variant* true

*SWS Item* **ECUC\_Arti\_00067 :** 

*Parent Container* ArtiHardwareCoreInstance

*Name* ArtiHardwareCoreInstanceLastErrorRef

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Arti\_00065 :** 

*Parent Container* ArtiHardwareCoreInstance

*Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Arti\_00060 :** 

*Parent Container* ArtiHardwareCoreInstance

*SWS Item* **ECUC\_Arti\_00059 :** 

*Parent Container* ArtiHardwareCoreInstance

*Name* ArtiHardwareCoreInstanceCurrentTaskRef

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Name* ArtiHardwareCoreInstanceEcucCoreRef

*Type* Reference to [ EcucCoreDefinition ]

*Description* Refers to the EcucCoreDefinition of this core.

*Name* ArtiHardwareCoreInstanceGenericComponentRef

*Type* Reference to [ ArtiGenericComponentInstance ]

293 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "last error" that happened on this core.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

possible values are 0 (invalid) and non zero (object is valid).

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

the "validity" of this ArtiHwCoreInstance. Every object declaration may contain a VALID attribute telling the debugger whether the object's attributes are currently valid. It may have an integer type of any size. Its

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "running task priority" that is on this core.

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Name* ArtiHardwareCoreInstanceRunningTaskPriorityRef

*Type* Reference to [ ArtiObjectInstanceParameter ]

294 of 342 Document ID 34: AUTOSAR\_SWS\_OS

<DEFINITION-REF DEST="ECUC-PARAM-CONF-CONTAINER-DEF">/AUTOSAR/Arti/

*Multiplicity* 

*Class* 

*Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

<SHORT-NAME>ArtiCore0</SHORT-NAME>

*Multiplicity Configuration* 

*No Included Containers* 

<ECUC-CONTAINER-VALUE>

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00096 :** 

*Parent Container* ArtiHardwareCoreInstance

*Name* ArtiHardwareCoreInstanceValidRef

*Type* Reference to [ ArtiObjectInstanceParameter ]

Exemplary value of an ArtiHardwareCoreInstance container:

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00095 :** 

*Parent Container* ArtiHardwareCoreInstance

295 of 342 Document ID 34: AUTOSAR\_SWS\_OS

ArtiOsMessageContainerClass 0..1 Contains the layout of an ARTI "OsMessageContainer"

ArtiOsClass 0..1 Contains the layout of an ARTI "Os" object, extending the EcuC OsOS.

ArtiOsInstance 0..1 Represents an instance of an ARTI "Os" object, extending the EcuC OsOS.

ArtiOsIsrClass 0..1 Contains the layout of an ARTI "OsIsr" object, extending the EcuC OsIsr.

extending the EcuC OsIsr.

ArtiOsContextClass 0..1 Contains the layout of an ARTI "OsContext" object. ArtiOsContextInstance 0..\* Represents an instance of an "ArtiContext" object.

ArtiOsIsrInstance 0..\* Represents an instance of an ARTI "OsIsr" object,

ArtiHardware/ArtiHardwareCoreInstance</DEFINITION-REF>

<DEFINITION-REF DEST="ECUC-REFERENCE-DEF">/AUTOSAR/Arti/

<DEFINITION-REF DEST="ECUC-REFERENCE-DEF">/AUTOSAR/Arti/

 ArtiHardwareInstanceCurrentTaskRef</DEFINITION-REF> <VALUE-REF DEST="ECUC-CONTAINER-VALUE">/Vendor1/Vendor1Arti/ ArtiObjectInstanceParameter\_CurrentTaskOnCore0</VALUE-REF>

<DEFINITION-REF DEST="ECUC-REFERENCE-DEF">/AUTOSAR/Arti/

 <VALUE-REF DEST="ECUC-CONTAINER-VALUE">/Vendor1/Vendor1Arti/ ArtiObjectInstanceParameter\_CurrentApplicationOnCore0

ArtiHardwareCoreInstanceCurrentApplicationRef</DEFINITION-REF>

ArtiHardwareCoreInstanceEcucCoreRef</DEFINITION-REF>

/Vendor1/Vendor1EcucEcuC/Hardware/Core0</VALUE-REF>

*Description* The ArtiOs container contains ARTI extensions to the EcucDefs/Os

*Post-build time* --

ArtiOsAlarmClass 0..1 Contains the layout of an ArtiOsAlarm object. ArtiOsAlarmInstance 0..\* Represents an instance of an ArtiOsAlarm object,

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

extending the EcuC OsTaskAlarm.

ArtiHardware/ArtiHardwareCoreInstance/

ArtiHardware/ArtiHardwareCoreInstance/

ArtiHardware/ArtiHardwareCoreInstance/

module.

*Container Name Multiplicity Scope / Dependency* 

<VALUE-REF DEST="ECUC-CONTAINER-VALUE">

<REFERENCE-VALUES>

 </VALUE-REF> </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>

 </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>

 </REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>

*Container Name* ArtiOs *Parent Container* Arti

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Included Containers* 

<span id="page-294-0"></span>**10.4.4 ArtiOs**

*Post-Build Variant* 

*Class* 

</ECUC-REFERENCE-VALUE>

*SWS Item* **ECUC\_Arti\_00071 :** 

<ECUC-REFERENCE-VALUE>

object. The "OsMessageContainer" object represents an

ArtiOsResource object represents an OSEK resource.

ArtiOsStack object defines the memory area of any stack

Contains the layout of an ArtiOsStack object. The

existing combination of OSEK messages.

object. ArtiOsResourceClass 0..1 Contains the layout of an ArtiOsResource object. The

ArtiOsResourceInstance 0..\* Represents an instance of an ArtiOsResource object.

ArtiOsStackInstance 0..\* Represents an instance of an ArtiOsStack object.

ArtiOsTaskInstance 0..\* Represents an instance of an ARTI "OsTask" object,

in the system.

ArtiOsTaskClass 0..1 Contains the layout of an ARTI "OsTask" object, extending the EcuC OsTask.

extending the EcuC OsTask.

0..\* Represents an instance of an "ArtiMessageContainer"

ArtiOsMessageContainerInstanc

ArtiOsStackClass 0..1

Exemplary values of the ArtiOs container:

<ECUC-MODULE-CONFIGURATION-VALUES>

<ECUC-CONTAINER-VALUE>

 </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>

 </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>

 </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>

 </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>

</ECUC-CONTAINER-VALUE>

</ECUC-MODULE-CONFIGURATION-VALUES>

<CONTAINERS>

<...>

<...>

<...>

<...>

</CONTAINERS>

 <SHORT-NAME>Vendor1ArtiOs</SHORT-NAME> <DEFINITION-REF DEST="ECUC-MODULE-DEF"> /AUTOSAR/Arti/ArtiOs</DEFINITION-REF>

<SHORT-NAME>ArtiOsClass\_Conf</SHORT-NAME>

<SHORT-NAME>ArtiOsInstance\_Conf</SHORT-NAME>

<SHORT-NAME>ArtiOsTaskClass\_Conf</SHORT-NAME>

 <DEFINITION-REF DEST="ECUC-PARAM-CONF-CONTAINER-DEF"> /AUTOSAR/Arti/ArtiOs/ArtiOsClass</DEFINITION-REF>

 <DEFINITION-REF DEST="ECUC-PARAM-CONF-CONTAINER-DEF"> /AUTOSAR/Arti/ArtiOs/ArtiOsInstance</DEFINITION-REF>

 <DEFINITION-REF DEST="ECUC-PARAM-CONF-CONTAINER-DEF"> /AUTOSAR/Arti/ArtiOs/ArtiOsTaskClass</DEFINITION-REF>

<DEFINITION-REF DEST="ECUC-PARAM-CONF-CONTAINER-DEF">

<DEFINITION-REF DEST="ECUC-PARAM-CONF-CONTAINER-DEF">

<SHORT-NAME>ArtiOsTaskInstance\_TaskHighPriority</SHORT-NAME>

/AUTOSAR/Arti/ArtiOs/ArtiOsTaskInstance</DEFINITION-REF>

<SHORT-NAME>ArtiOsTaskInstance\_TaskLowPriority</SHORT-NAME>

/AUTOSAR/Arti/ArtiOs/ArtiOsTaskInstance</DEFINITION-REF>

e

296 of 342 Document ID 34: AUTOSAR\_SWS\_OS

297 of 342 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-296-0"></span>**10.4.5 ArtiOsAlarmClass**

*Parent Container* ArtiOs

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00111 :**  *Name* ArtiOsAlarmClassStateRef

*Parent Container* ArtiOsAlarmClass

*Multiplicity Configuration* 

*Post-Build Variant* 

*Post-Build Variant* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Arti\_00108 :**  *Container Name* ArtiOsAlarmClass

*SWS Item* **ECUC\_Arti\_00110 :** 

*Parent Container* ArtiOsAlarmClass

*Description* Contains the layout of an ArtiOsAlarm object.

*Name* ArtiOsAlarmClassGenericComponentClassRef

ArtiOsAlarmClass.

*Type* Reference to [ ArtiGenericComponentClass ]

*Type* Reference to [ ArtiObjectClassParameter ]

*Post-build time* --

*Description* Refers to an ArtiGenericComponentClass that extends the

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Refers to the ArtiObjectClassParameter that declares the attribute

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

alarm is "RUNNING" or "STOPPED". The refered

human readable "RUNNING" or "STOPPED".

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

ArtiOsAlarmStateRef in ArtiOsAlarmInstances. This attribute specifies if an

ArtiObjectClassParameter does include the mapping from integer to

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

298 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

<span id="page-297-0"></span>**10.4.6 ArtiOsAlarmInstance**

*Parent Container* ArtiOs

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00113 :** 

*Parent Container* ArtiOsAlarmInstance

*Type* EcucStringParamDef

*Name* ArtiOsAlarmInstanceCounter

this alarm.

*Multiplicity Configuration* 

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Post-Build Variant* 

*Class* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00109 :**  *Container Name* ArtiOsAlarmInstance

*SWS Item* **ECUC\_Arti\_00112 :**  *Name* ArtiOsAlarmInstanceAction *Parent Container* ArtiOsAlarmInstance

*Type* EcucStringParamDef

*Description* Represents an instance of an ArtiOsAlarm object, extending the EcuC

*Description* This attribute provides a string with a description of the action when the alarm expires, e.g. "ActivateTask TaskA".

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* This attribute provides a string containing the name of the counter used by

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

OsTaskAlarm.

299 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00115 :** 

*Parent Container* ArtiOsAlarmInstance

*Type* Reference to [ OsAlarm ]

*Name* ArtiOsAlarmInstanceEcuCRef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00114 :** 

*Parent Container* ArtiOsAlarmInstance

*Name* ArtiOsAlarmInstanceCycleTimeRef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00156 :** 

*Parent Container* ArtiOsAlarmInstance

*Name* ArtiOsAlarmInstanceAlarmTimeRef

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Description* This attribute specifies how to evaluate the time until the alarm expires

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

represendet in seconds.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Refers to an EcuC OsAlarm that is beeing extended.

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Description* This attribute specifies how to evaluate the cycle time for cyclic alarms.

next. The time should be represented in seconds.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

The value of "cycle time" is 0 for non-cyclic alarms. The time should be

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

300 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*SWS Item* **ECUC\_Arti\_00116 :** 

*Parent Container* ArtiOsAlarmInstance

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00118 :** 

*Parent Container* ArtiOsAlarmInstance

*Name* ArtiOsAlarmInstanceValidRef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00117 :** 

*Parent Container* ArtiOsAlarmInstance

*Name* ArtiOsAlarmInstanceStateRef

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Name* ArtiOsAlarmInstanceGenericComponentInstanceRef

ArtiOsAlarmInstance.

*Type* Reference to [ ArtiGenericComponentInstance ]

*Description* Refers to an ArtiGenericComponentInstance that extends the

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for

(invalid) and non zero (object is valid).

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for

ArtiOsAlarmStateRef of the ArtiOsAlarmClass.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

the "state" of this alarm. The result then is mapped with the typemap of the

the "validity" of this alarm. Every object declaration may contain a VALID attribute telling the debugger whether the object's attributes are currently valid. It may have an integer type of any size. Its possible values are 0

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

301 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* Contains the layout of an ARTI "Os" object, extending the EcuC OsOS.

*Post-build time* --

*Description* Refers to the ArtiObjectClassParameter that defines the

*Type* Reference to [ ArtiObjectClassParameter ]

ArtiOsAppModeInstance parameter.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Refers to the ArtiObjectClassParameter that defines the

*Description* Refers to an ArtiGenericComponentClass that extends the OS description.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

attribute must be evaluated from one single memory location.

ArtiOsInstanceServiceTrace parameter. This attribute indicates the entry or exit of a service routine and the ID of this service routine. The value of this

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Arti\_00074 :** 

*SWS Item* **ECUC\_Arti\_00072 :**  *Name* ArtiOsClassAppModeRef

*Parent Container* ArtiOsClass

*Scope / Dependency* scope: ECU

*Parent Container* ArtiOsClass

*Scope / Dependency* scope: ECU

*Parent Container* ArtiOsClass

*SWS Item* **ECUC\_Arti\_00097 :** 

*Name* ArtiOsClassServiceTraceRef

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00076 :** 

*Name* ArtiOsClassGenericComponentRef

*Type* Reference to [ ArtiGenericComponentClass ]

*Container Name* ArtiOsClass *Parent Container* ArtiOs

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*No Included Containers* 

*Post-Build Variant* 

*Class* 

<span id="page-300-0"></span>**10.4.7 ArtiOsClass**

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

302 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

Exemplary value of an ArtiOsClass container:

<SHORT-NAME>ArtiOsClass\_Conf</SHORT-NAME>

ArtiOs/ArtiOsClass</DEFINITION-REF>

*Multiplicity Configuration* 

*No Included Containers* 

<ECUC-CONTAINER-VALUE>

<REFERENCE-VALUES>

 </REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>

<ECUC-REFERENCE-VALUE>

</ECUC-REFERENCE-VALUE>

<span id="page-301-0"></span>**10.4.8 ArtiOsContextClass**

*Parent Container* ArtiOs

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Post-Build Variant* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Arti\_00119 :**  *Container Name* ArtiOsContextClass

*SWS Item* **ECUC\_Arti\_00121 :** 

*Parent Container* ArtiOsContextClass

*Post-Build Variant* 

*Class* 

*Type* Reference to [ ArtiObjectClassParameter ]

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

<DEFINITION-REF DEST="ECUC-PARAM-CONF-CONTAINER-DEF">/AUTOSAR/Arti/

 <DEFINITION-REF DEST="ECUC-REFERENCE-DEF">/AUTOSAR/Arti/ ArtiOs/ArtiOsClass/ArtiOsClassAppModeRef</DEFINITION-REF> <VALUE-REF DEST="ECUC-CONTAINER-VALUE">/Vendor1/Vendor1Arti/ ArtiObjectClassParameter\_ArtiOs\_OsAppMode</VALUE-REF>

*Description* Contains the layout of an ARTI "OsContext" object.

*Name* ArtiOsContextClassGenericComponentClassRef

ArtiOsContextClass.

*Type* Reference to [ ArtiGenericComponentClass ]

*Post-build time* --

*Description* Refers to an ArtiGenericComponentClass that extends the

303 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Represents an instance of an "ArtiContext" object.

*Post-build time* --

the "address" of this context.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Refers to an ArtiGenericComponentInstance that extends the

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Name* ArtiOsContextInstanceGenericComponentInstanceRef

ArtiOsContext.

*Type* Reference to [ ArtiGenericComponentInstance ]

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for

*Scope / Dependency* scope: ECU

<span id="page-302-0"></span>**10.4.9 ArtiOsContextInstance**

*Parent Container* ArtiOs

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00123 :** 

*Parent Container* ArtiOsContextInstance

*Multiplicity Configuration* 

*Post-Build Variant* 

*SWS Item* **ECUC\_Arti\_00120 :**  *Container Name* ArtiOsContextInstance

*SWS Item* **ECUC\_Arti\_00122 :** 

*Parent Container* ArtiOsContextInstance

*Name* ArtiOsContextInstanceAddressRef

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Class* 

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

304 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* Represents an instance of an ARTI "Os" object, extending the EcuC

*Multiplicity Configuration Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

the "size" of this context.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for

(invalid) and non zero (object is valid).

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

the "validity" of this context. Every object declaration may contain a VALID attribute telling the debugger whether the object's attributes are currently valid. It may have an integer type of any size. Its possible values are 0

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

<span id="page-303-0"></span>**10.4.10 ArtiOsInstance**

*Parent Container* ArtiOs

*Multiplicity* false

*SWS Item* **ECUC\_Arti\_00080 :**  *Container Name* ArtiOsInstance

OsOS.

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00125 :** 

*Parent Container* ArtiOsContextInstance

*Name* ArtiOsContextInstanceValidRef

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00124 :** 

*Parent Container* ArtiOsContextInstance

*Name* ArtiOsContextInstanceSizeRef

305 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Multiplicity Configuration Pre-compile time* X VARIANT-PRE-COMPILE

*Class Link time* X VARIANT-LINK-TIME *Post-build time* --

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

the "application mode" of this OS.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Refers to an ArtiGenericComponentInstance that extends the OS.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Description* Refers to the EcucDefs/Os/OsOS of this OS.

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* ArtiOsInstance

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*SWS Item* **ECUC\_Arti\_00079 :**  *Name* ArtiOsInstanceHookRef

*Type* Reference to [ ArtiHook ]

*Description* Refers to a hook defined in the OS.

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class*

*Scope / Dependency* scope: ECU

*Parent Container* ArtiOsInstance

*Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* ArtiOsInstance

*SWS Item* **ECUC\_Arti\_00075 :**  *Name* ArtiOsInstanceEcucRef

*Type* Reference to [ OsOS ]

*SWS Item* **ECUC\_Arti\_00078 :** 

*Name* ArtiOsInstanceGenericComponentRef

*Type* Reference to [ ArtiGenericComponentInstance ]

*SWS Item* **ECUC\_Arti\_00073 :**  *Name* ArtiOsInstanceAppModeRef

*Parent Container* ArtiOsInstance

306 of 342 Document ID 34: AUTOSAR\_SWS\_OS

ArtiOs/ArtiOsInstance/ArtiOsInstanceAppModeRef</DEFINITION-REF>

<DEFINITION-REF DEST="ECUC-PARAM-CONF-CONTAINER-DEF">/AUTOSAR/Arti/

<DEFINITION-REF DEST="ECUC-REFERENCE-DEF">/AUTOSAR/Arti/

*Class Link time* X VARIANT-LINK-TIME *Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Scope / Dependency* scope: ECU

*Parent Container* ArtiOsInstance

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* ArtiOsInstance

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

Exemplary value of an ArtiOsInstance container:

<SHORT-NAME>ArtiOsInstance\_Conf</SHORT-NAME>

ArtiOs/ArtiOsInstance</DEFINITION-REF>

*Multiplicity Configuration* 

*No Included Containers* 

<ECUC-CONTAINER-VALUE>

<REFERENCE-VALUES>

<ECUC-REFERENCE-VALUE>

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00099 :**  *Name* ArtiOsInstanceValidRef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00098 :** 

*Name* ArtiOsInstanceServiceTraceRef

*Description* Refers to a hook defined in the OS.

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for

are 0 (invalid) and non zero (object is valid).

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

the "validity" of this ArtiOsInstance. Every object declaration may contain a VALID attribute telling the debugger whether the object's attributes are currently valid. It may have an integer type of any size. Its possible values

307 of 342 Document ID 34: AUTOSAR\_SWS\_OS

<VALUE-REF DEST="ECUC-CONTAINER-VALUE">/Vendor1/Vendor1Arti/

 ArtiOs/ArtiOsInstance/ArtiOsInstanceEcucRef</DEFINITION-REF> <VALUE-REF DEST="ECUC-CONTAINER-VALUE">/Vendor1/Vendor1EcucOs/

 ArtiOs/ArtiOsInstance/ArtiOsInstanceHookRef</DEFINITION-REF> <VALUE-REF DEST="ECUC-CONTAINER-VALUE">/Vendor1/Vendor1Arti/

 ArtiOs/ArtiOsInstance/ArtiOsInstanceHookRef</DEFINITION-REF> <VALUE-REF DEST="ECUC-CONTAINER-VALUE">/Vendor1/Vendor1Arti/

*Description* Contains the layout of an ARTI "OsIsr" object, extending the EcuC OsIsr.

*Description* Refers to an optional ArtiGenericComponentClass that extends the OsIsr

*Post-build time* --

with additional parameters.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

ArtiObjectInstanceParameter\_OsAppMode</VALUE-REF>

<DEFINITION-REF DEST="ECUC-REFERENCE-DEF">/AUTOSAR/Arti/

<DEFINITION-REF DEST="ECUC-REFERENCE-DEF">/AUTOSAR/Arti/

<DEFINITION-REF DEST="ECUC-REFERENCE-DEF">/AUTOSAR/Arti/

ArtiHook\_ArtiOs\_TaskStart</VALUE-REF>

ArtiHook\_ArtiOs\_TaskStop</VALUE-REF>

 </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>

 </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>

</ECUC-REFERENCE-VALUE>

 </REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>

<span id="page-306-0"></span>**10.4.11 ArtiOsIsrClass**

*Parent Container* ArtiOs

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Post-Build Variant* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Arti\_00081 :**  *Container Name* ArtiOsIsrClass

*SWS Item* **ECUC\_Arti\_00084 :** 

*Parent Container* ArtiOsIsrClass

*Name* ArtiOsIsrClassGenericComponentRef

*Type* Reference to [ ArtiGenericComponentClass ]

 Vendor1Os</VALUE-REF> </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>

308 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

<span id="page-307-0"></span>**10.4.12 ArtiOsIsrInstance**

*Parent Container* ArtiOs

*Multiplicity* false

*SWS Item* **ECUC\_Arti\_00174 :**  *Name* ArtiOsIsrInstanceCategory

*Parent Container* ArtiOsIsrInstance

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00086 :**  *Container Name* ArtiOsIsrInstance

OsIsr.

CATEGORY\_2.

*Range* CATEGORY\_1 --

*Type* EcucEnumerationParamDef

scope: ECU

*SWS Item* **ECUC\_Arti\_00083 :**  *Name* ArtiOsIsrInstanceFunction

*Type* EcucFunctionNameDef

*Parent Container* ArtiOsIsrInstance

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Post-Build Variant* 

*Class* 

*Description* Represents an instance of an ARTI "OsIsr" object, extending the EcuC

*Post-build time* --

*Description* Specifies category of this ISR. If omitted the instance is related to a

CATEGORY\_2 --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This parameter represents the C function name of the ISR routine.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X All Variants

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Post-build time* --

*Description* This parameter represents the "ISRID" as given by the OS, returned by

*Scope / Dependency* scope: ECU

*Multiplicity* 1

*Range* 0 ..

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Arti\_00157 :** 

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00085 :** 

*Parent Container* ArtiOsIsrInstance

*Name* ArtiOsIsrInstanceGenericComponentRef

*Type* Reference to [ ArtiGenericComponentInstance ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Arti\_00082 :**  *Name* ArtiOsIsrInstanceEcucRef

*Type* Reference to [ OsIsr ]

*Parent Container* ArtiOsIsrInstance

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Arti\_00093 :**  *Name* ArtiOsIsrInstanceId *Parent Container* ArtiOsIsrInstance

*Type* EcucIntegerParamDef

GetISRID().

*Description* Refers to the EcucDefs/Os/OsIsr of this ISR.

18446744073709551615

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Link time* -- *Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

OsIsr with additional parameters.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Refers to an optional ArtiGenericComponentInstance that extends this

309 of 342 Document ID 34: AUTOSAR\_SWS\_OS

310 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Name* ArtiOsIsrInstanceValidRef

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for

the "validity" of this ArtiOsIsrInstance. Every object declaration may contain a VALID attribute telling the debugger whether the object's attributes are currently valid. It may have an integer type of any size. Its

possible values are 0 (invalid) and non zero (object is valid).

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

Contains the layout of an ARTI "OsMessageContainer" object. The "OsMessageContainer" object represents an existing combination of

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Parent Container* ArtiOsIsrInstance

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

<span id="page-309-0"></span>**10.4.13 ArtiOsMessageContainerClass**

*Container Name* ArtiOsMessageContainerClass

OSEK messages.

*Post-build time* --

*Name* ArtiOsMessageContainerClassGenericComponentClassRef

*Description* Refers to an ArtiGenericComponentClass that extends the ArtiOsMessageContainerClass.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Type* Reference to [ ArtiGenericComponentClass ]

*SWS Item* **ECUC\_Arti\_00126 :** 

*SWS Item* **ECUC\_Arti\_00128 :** 

*Parent Container* ArtiOsMessageContainerClass

*Parent Container* ArtiOs

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Description* 

*Class* 

*Class* 

*Post-Build Variant* 

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

311 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Scope / Dependency* scope: ECU

<span id="page-310-0"></span>**10.4.14 ArtiOsMessageContainerInstance**

*Container Name* ArtiOsMessageContainerInstance

*Name* ArtiOsMessageContainerInstanceMsgName

*Parent Container* ArtiOsMessageContainerInstance

*Description* Represents an instance of an "ArtiMessageContainer" object.

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* This attribute provides the name of the message as defined in OIL file.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*SWS Item* **ECUC\_Arti\_00127 :** 

*SWS Item* **ECUC\_Arti\_00129 :** 

*Type* EcucStringParamDef

*Parent Container* ArtiOs

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00130 :** 

*Type* EcucStringParamDef

*Name* ArtiOsMessageContainerInstanceMsgType

*Description* This attribute provides the type of the message.

*Parent Container* ArtiOsMessageContainerInstance

*Multiplicity Configuration* 

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Post-Build Variant* 

*Class* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

312 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Name* ArtiOsMessageContainerInstanceGenericComponentInstanceRef

*Description* Refers to an ArtiGenericComponentInstance that extends the ArtiOsMessageContainerInstance.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Name* ArtiOsMessageContainerInstanceQueueCountRef

*Type* Reference to [ ArtiGenericComponentInstance ]

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for

*Name* ArtiOsMessageContainerInstanceFirstElementRef

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*SWS Item* **ECUC\_Arti\_00133 :** 

*Parent Container* ArtiOsMessageContainerInstance

messages.

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00132 :** 

*Parent Container* ArtiOsMessageContainerInstance

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00131 :** 

*Parent Container* ArtiOsMessageContainerInstance

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

the "queuecount" of this "ArtiOsMessageContainer". This attribute provides

the number of valid messages in the queue and "1" for unqueued

the "firstelement" of this "ArtiOsMessageContainer". This attribute provides the formula for evaluation of address of first valid message. This message will be received next. If no message is in the queue the value is zero.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

the "queuesize" of this "ArtiOsMessageContainer". This attribute provides

the size of the queue for queued messages and "1" for unqueued

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

the "validity" of this ArtiOsMessageContainerInstance. Every object

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

declaration may contain a VALID attribute telling the debugger whether the object's attributes are currently valid. It may have an integer type of any size. Its possible values are 0 (invalid) and non zero (object is valid).

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for

*Name* ArtiOsMessageContainerInstanceQueueSizeRef

313 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

<span id="page-312-0"></span>**10.4.15 ArtiOsResourceClass**

*SWS Item* **ECUC\_Arti\_00136 :** 

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00135 :** 

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00134 :** 

*Parent Container* ArtiOsMessageContainerInstance

messages.

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Name* ArtiOsMessageContainerInstanceValidRef

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Parent Container* ArtiOsMessageContainerInstance

*Class* 

314 of 342 Document ID 34: AUTOSAR\_SWS\_OS

human readable "LOCKED" or "UNLOCKED".

*Container Name* ArtiOsResourceClass

*SWS Item* **ECUC\_Arti\_00138 :** 

*Parent Container* ArtiOsResourceClass

*Description* Contains the layout of an ArtiOsResource object. The ArtiOsResource object represents an OSEK resource.

*Post-build time* --

*Description* Refers to an ArtiGenericComponentClass that extends the ArtiOsResourceClass.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Refers to the ArtiObjectClassParameter that declares the attribute

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Refers to the ArtiObjectClassParameter that declares the attribute

*Name* ArtiOsResourceClassGenericComponentClassRef

*Type* Reference to [ ArtiGenericComponentClass ]

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

ArtiOsResourceLockerRef in ArtiOsResourceInstances. This attribute

indicates the locking ArtiOsTaskInstance or ArtiOsIsrInstance.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

ArtiOsResourceStateRef in ArtiOsResourceInstances. This attribute represents the state of a resource ("LOCKED"/"UNLOCKED"). The ArtiObjectClassParameter does include the mapping from integer to

*Parent Container* ArtiOs

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Arti\_00140 :** 

*Parent Container* ArtiOsResourceClass

*Name* ArtiOsResourceClassStateRef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00139 :** 

*Parent Container* ArtiOsResourceClass

*Name* ArtiOsResourceClassLockerRef

*Type* Reference to [ ArtiObjectClassParameter ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Post-Build Variant* 

*Class* 

*Class* 

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

by TASKs only or by TASKs and ISRs, and the priority that will be used

315 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

<span id="page-314-0"></span>**10.4.16 ArtiOsResourceInstance**

*Parent Container* ArtiOs

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Arti\_00142 :** 

*Parent Container* ArtiOsResourceInstance

*Name* ArtiOsResourceInstanceEcuCRef

*Multiplicity Configuration* 

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00137 :**  *Container Name* ArtiOsResourceInstance

*SWS Item* **ECUC\_Arti\_00141 :** 

*Type* EcucStringParamDef

*Name* ArtiOsResourceInstancePriority *Parent Container* ArtiOsResourceInstance

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Post-Build Variant* 

*Class* 

*Type* Reference to [ ArtiObjectClassParameter ]

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Represents an instance of an ArtiOsResource object.

*Post-build time* --

when locking the RESOURCE.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* This attribute has two components that state: that the RESOURCE is used

316 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for

*Description* Refers to an EcuC OsResource that is beeing extended.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Refers to an ArtiGenericComponentInstance that extends the ArtiOsResourceInstance.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for

the "locker" of this ArtiOsResource.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

the "state" of this ArtiOsResource.

*Name* ArtiOsResourceInstanceGenericComponentInstanceRef

*Type* Reference to [ ArtiGenericComponentInstance ]

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*SWS Item* **ECUC\_Arti\_00144 :** 

*Parent Container* ArtiOsResourceInstance

*Name* ArtiOsResourceInstanceStateRef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00145 :** 

*Parent Container* ArtiOsResourceInstance

*Name* ArtiOsResourceInstanceLockerRef

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00143 :** 

*Parent Container* ArtiOsResourceInstance

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Type* Reference to [ OsResource ]

317 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* Contains the layout of an ArtiOsStack object. The ArtiOsStack object

*Post-build time* --

*Description* Refers to an ArtiGenericComponentClass that extends the

*Name* ArtiOsStackClassGenericComponentClassRef

ArtiOsStackClass.

defines the memory area of any stack in the system.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

the "validity" of this ArtiOsResourceInstance. Every object declaration may

contain a VALID attribute telling the debugger whether the object's attributes are currently valid. It may have an integer type of any size. Its

possible values are 0 (invalid) and non zero (object is valid).

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Post-Build Variant* 

*Class* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

<span id="page-316-0"></span>**10.4.17 ArtiOsStackClass**

*Parent Container* ArtiOs

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*SWS Item* **ECUC\_Arti\_00147 :**  *Container Name* ArtiOsStackClass

*SWS Item* **ECUC\_Arti\_00149 :** 

*Parent Container* ArtiOsStackClass

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00146 :** 

*Parent Container* ArtiOsResourceInstance

*Name* ArtiOsResourceInstanceValidRef

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Multiplicity Configuration* 

318 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

<span id="page-317-0"></span>**10.4.18 ArtiOsStackInstance**

*Parent Container* ArtiOs

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Arti\_00151 :** 

*Name* ArtiOsStackInstanceBaseAddressRef

*Multiplicity Configuration* 

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00148 :**  *Container Name* ArtiOsStackInstance

*SWS Item* **ECUC\_Arti\_00150 :** 

*Parent Container* ArtiOsStackInstance

*Type* EcucStringParamDef

*Name* ArtiOsStackInstanceDirection

addresses.

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Post-Build Variant* 

*Class* 

*Type* Reference to [ ArtiGenericComponentClass ]

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Represents an instance of an ArtiOsStack object.

*Post-build time* --

*Description* This attribute specifies the direction of stack growth and may have either

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

"UP" or "DOWN" as its value. UP means growing from lower to higher addresses. DOWN means growing from higher addresses to lower

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

319 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Parent Container* ArtiOsStackInstance

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Refers to an ArtiGenericComponentInstance that extends the

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Name* ArtiOsStackInstanceGenericComponentInstanceRef

ArtiOsStackInstance.

*Type* Reference to [ ArtiGenericComponentInstance ]

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for

pattern is used, this attribute must be omitted.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00153 :** 

*Parent Container* ArtiOsStackInstance

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00152 :** 

*Parent Container* ArtiOsStackInstance

*Name* ArtiOsStackInstanceFillPatternRef

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for

the "baseaddress" of this ArtiOsStack. This attribute specifies the lowest

the "fillpattern" of this ArtiOsStack. If the operating system fills the stack during initialisation, this attribute specifies with which pattern the stack area is initialised. This allows the debugger to evaluate the maximum stack usage. For "stackdirection" "DOWN" the pattern starts at "baseaddress". For "stackdirection" "UP" the pattern starts at "baseaddress" + "size". If no

address of stack memory area, regardless of the stack direction.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

320 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* Contains the layout of an ARTI "OsTask" object, extending the EcuC

*Multiplicity Configuration Pre-compile time* X VARIANT-PRE-COMPILE

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

<span id="page-319-0"></span>**10.4.19 ArtiOsTaskClass**

*Parent Container* ArtiOs

*Multiplicity* false

*SWS Item* **ECUC\_Arti\_00087 :**  *Container Name* ArtiOsTaskClass

OsTask.

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00155 :** 

*Parent Container* ArtiOsStackInstance

*Name* ArtiOsStackInstanceValidRef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00154 :** 

*Parent Container* ArtiOsStackInstance

*Name* ArtiOsStackInstanceSizeRef

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for

of the memory area allocated for stack.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for

the "size" of this ArtiOsStack. This attribute represents the size (in bytes)

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

the "validity" of this ArtiOsStackInstance. Every object declaration may contain a VALID attribute telling the debugger whether the object's attributes are currently valid. It may have an integer type of any size. Its

possible values are 0 (invalid) and non zero (object is valid).

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

321 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Class Link time* X VARIANT-LINK-TIME *Post-build time* --

*Description* Refers to an ArtiGenericComponentClass that extends the OsTask.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Refers to the ArtiObjectClassParameter that defines the

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* ArtiOsTaskContextRef in ArtiOsTaskInstances. This attribute contains a

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

reference to the context object that the task is currently using.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

ArtiCurrentTaskStateInstance parameter including the task state mapping.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Name* ArtiOsTaskClassClassGenericComponentRef

*Type* Reference to [ ArtiGenericComponentClass ]

*Type* Reference to [ ArtiObjectClassParameter ]

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00068 :** 

*Parent Container* ArtiOsTaskClass

*Name* ArtiOsTaskClassCurrentTaskStateRef

*Type* Reference to [ ArtiObjectClassParameter ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00100 :**  *Name* ArtiOsTaskClassContextRef

*Parent Container* ArtiOsTaskClass

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00077 :** 

*Parent Container* ArtiOsTaskClass

ArtiOsTaskPriorityRef in ArtiOsTaskInstances. This attribute represents the current priority of the TASK object. The current priority can be different from the static task priority as a result of priority ceiling protocol. The

priority displayed is the priority as defined in the OsTask.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

ArtiOsTaskStackRef in ArtiOsTaskInstances. This attribute contains a

reference to the stack object that the task is currently using.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

322 of 342 Document ID 34: AUTOSAR\_SWS\_OS

<VALUE-REF DEST="ECUC-CONTAINER-VALUE">/Vendor1/Vendor1ArtiGeneric/

*SWS Item* **ECUC\_Arti\_00101 :**  *Name* ArtiOsTaskClassPriorityRef

*Description* Refers to the ArtiObjectClassParameter that declares the attribute

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Refers to the ArtiObjectClassParameter that declares the attribute

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

<DEFINITION-REF DEST="ECUC-PARAM-CONF-CONTAINER-DEF">/AUTOSAR/Arti/

<DEFINITION-REF DEST="ECUC-REFERENCE-DEF">/AUTOSAR/Arti/

ArtiOsTaskClassGenericComponentRef</DEFINITION-REF>

ArtiGenericComponentClass\_Vendor1Task</VALUE-REF>

*Type* Reference to [ ArtiObjectClassParameter ]

*Type* Reference to [ ArtiObjectClassParameter ]

*Parent Container* ArtiOsTaskClass

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

Exemplary value of an ArtiOsTaskClass container:

<SHORT-NAME>ArtiOsTaskClass\_Conf</SHORT-NAME>

ArtiOs/ArtiOsTaskClass</DEFINITION-REF>

*Multiplicity Configuration* 

*No Included Containers* 

<ECUC-CONTAINER-VALUE>

<ECUC-REFERENCE-VALUE>

</ECUC-REFERENCE-VALUE>

ArtiOs/ArtiOsTaskClass/

<REFERENCE-VALUES>

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00102 :**  *Name* ArtiOsTaskClassStackRef

*Parent Container* ArtiOsTaskClass

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

323 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* Represents an instance of an ARTI "OsTask" object, extending the EcuC

*Post-build time* --

*Description* This parameter represents the C function name of the task body.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* This parameter represents the "TaskID" as given by the OSEK OS,

returned by GetTaskID().

18446744073709551615

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

 </REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>

<span id="page-322-0"></span>**10.4.20 ArtiOsTaskInstance**

*Parent Container* ArtiOs

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Arti\_00092 :**  *Name* ArtiOsTaskInstanceId *Parent Container* ArtiOsTaskInstance

*Type* EcucIntegerParamDef

*Multiplicity Configuration* 

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Arti\_00104 :** 

*Default value* -- *Post-Build Variant Value* false

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Post-Build Variant* 

*Class* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00090 :**  *Container Name* ArtiOsTaskInstance

*SWS Item* **ECUC\_Arti\_00089 :** 

*Parent Container* ArtiOsTaskInstance

*Type* EcucFunctionNameDef

*Name* ArtiOsTaskInstanceFunction

OsTask.

324 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Name* ArtiOsTaskInstanceContextRef

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Name* ArtiOsTaskInstanceCurrentActivationsRef

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Name* ArtiOsTaskInstanceCurrentTaskStateRef

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

the "current activations" of this task. This attribute specifies the number of

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

the ArtiOsContext of this ArtiOsTask.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

current activations for the task.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

the "current state" of this task.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for

*Parent Container* ArtiOsTaskInstance

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Arti\_00088 :** 

*Name* ArtiOsTaskInstanceEcucRef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00069 :** 

*Parent Container* ArtiOsTaskInstance

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00105 :** 

*Parent Container* ArtiOsTaskInstance

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

325 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for

*Parent Container* ArtiOsTaskInstance

*Type* Reference to [ OsTask ]

*SWS Item* **ECUC\_Arti\_00070 :** 

*Parent Container* ArtiOsTaskInstance

*Name* ArtiOsTaskInstanceGenericComponentRef

*Type* Reference to [ ArtiGenericComponentInstance ]

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*SWS Item* **ECUC\_Arti\_00107 :** 

*Parent Container* ArtiOsTaskInstance

*Name* ArtiOsTaskInstanceStackRef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00106 :** 

*Parent Container* ArtiOsTaskInstance

*Name* ArtiOsTaskInstancePriorityRef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: ECU

*Description* Refers to an ArtiGenericComponentInstance that extends the OsTask.

*Description* Refers to an ArtiGenericComponentInstance that extends the OsTask.

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

the "task priority" of this task.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

the ArtiOsStack of this ArtiOsTask.

*Multiplicity Configuration Pre-compile time* X VARIANT-PRE-COMPILE

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for

326 of 342 Document ID 34: AUTOSAR\_SWS\_OS

*Class Link time* X VARIANT-LINK-TIME *Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

Exemplary value of an ArtiOsTaskInstance container:

ArtiOs/ArtiOsTaskInstance</DEFINITION-REF>

*Multiplicity Configuration* 

*No Included Containers* 

<ECUC-CONTAINER-VALUE>

<REFERENCE-VALUES>

<ECUC-REFERENCE-VALUE>

 </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>

</ECUC-REFERENCE-VALUE>

<span id="page-325-0"></span>**10.5 Published Information**

 </REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>

ArtiOs/ArtiOsTaskInstance/

ArtiOs/ArtiOsTaskInstance/

TaskHighPriority</VALUE-REF>

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Arti\_00103 :** 

*Parent Container* ArtiOsTaskInstance

*Name* ArtiOsTaskInstanceValidRef

*Type* Reference to [ ArtiObjectInstanceParameter ]

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

<SHORT-NAME>ArtiOsTaskInstance\_TaskHighPriority</SHORT-NAME>

<DEFINITION-REF DEST="ECUC-REFERENCE-DEF">/AUTOSAR/Arti/

<DEFINITION-REF DEST="ECUC-REFERENCE-DEF">/AUTOSAR/Arti/

ArtiOsTaskInstanceEcucRef</DEFINITION-REF>

ArtiOsTaskInstanceGenericComponentRef</DEFINITION-REF>

ArtiGenericComponentInstance\_TaskHighPriority</VALUE-REF>

<VALUE-REF DEST="ECUC-CONTAINER-VALUE">/Vendor1/Vendor1EcucOs/

<DEFINITION-REF DEST="ECUC-PARAM-CONF-CONTAINER-DEF">/AUTOSAR/Arti/

<VALUE-REF DEST="ECUC-CONTAINER-VALUE">/Vendor1/Vendor1ArtiGeneric/

*Description* Refers to the ArtiObjectInstanceParameter that contains the evaluation for

*Link time* X VARIANT-LINK-TIME

the "validity" of this ArtiOsTaskInstance. Every object declaration may contain a VALID attribute telling the debugger whether the object's attributes are currently valid. It may have an integer type of any size. Its

possible values are 0 (invalid) and non zero (object is valid).

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

327 of 342 Document ID 34: AUTOSAR\_SWS\_OS

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

«executable» executable program

operating system

generates/configures

(output-) section

1

1..\*

328 of 342 Document ID 34: AUTOSAR\_SWS\_OS

Category 1 interrupts, the consistency check shall issue a warning. ⌋ ( )

**[SWS\_Os\_00045]** ⌈If timing protection is configured together with OSEK OS

**Figure 11.1: Generation Activities**

UML 1.4

linker

linker file

generates

controls

generator

**[SWS\_Os\_00172]** ⌈The generator shall provide the user the ability of reading the

The conistency check can issue warnings or errors. Warnings mean that the generation is completed successfully, only indicating a not advisable configuration.

**[SWS\_Os\_00173]** ⌈The generator shall provide the user the ability of performing a

**[SWS\_Os\_00050]** ⌈If service protection is required and OsStatus is not equal to EXTENDED (all the associated error handling is provided), the consistency check shall

<span id="page-327-0"></span>**11 Generation of the OS**

<span id="page-327-1"></span>**11.1Read in configuration** 

<span id="page-327-2"></span>**11.2Consistency check**

issue an error. ⌋ ( )

information of a selectable configuration file. ⌋ ( )

«binary» object file

«source» configuration file

reads

(input-) section

1

1..\*

Errors mean that the generation is not performed.

consistency check of the current configuration. ⌋ ( )

329 of 342 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00461]** ⌈If OsScalabilityClass is SC2, SC3 or SC4 AND Alarm

Callbacks are configured the conistency check shall isuue an error. ⌋ ( )

**[SWS\_Os\_00562]** ⌈If timing protection is configured together with Pre- or

**[SWS\_Os\_00320]** ⌈If configured attributes do not match the configured scalability class (e.g. defining an execution time budget in Tasks or Category 2 ISRs and

**[SWS\_Os\_00311]** ⌈If OsScalabilityClass is SC3 or SC4 AND a Task OR Category 2 ISR OR Counters OR Alarms OR Schedule tables does not belong to exactly one

**[SWS\_Os\_00361]** ⌈If OsScalabilityClass is SC3 or SC4 AND a Category 1 ISR does not belong to exactly one trusted OS-Application the consistency check shall

**[SWS\_Os\_00177]** ⌈If OsScalabilityClass is SC3 or SC4 AND an interrupt source that is used by the OS is assigned to an OS-Application, the consistency check shall

**[SWS\_Os\_00303]** ⌈If OsAlarmIncrementCounter is configured as action on alarm expiry AND the alarm is driven directly or indirectly (a cyclic chain of alarm actions with OsAlarmIncrementCounter) by that counter, the consistency check shall issue

**[SWS\_Os\_00328]** ⌈If OsStatus is STANDARD and OsScalabilityClass is SC3 or

**[SWS\_Os\_00343]** ⌈If OsScalabilityClass is SC3 or SC4 AND a task is referenced within a schedule table object AND the OS-Application of the schedule table has no

**[SWS\_Os\_00344]** ⌈If OsScalabilityClass is SC3 or SC4 AND a task is referenced within an alarm object AND the OS-Application of the alarm has no access to the

**[SWS\_Os\_00440]** ⌈If a schedule table has OsScheduleTblSyncStrategy = IMPLICIT and the OsCounterMaxAllowedValue+1 of the associated counter is not equal to the duration of the schedule table then the consitency check shall issue an

selected scalability class is 1) the consistency check shall issue a warning. ⌋ ( )

PostTaskHook the consistency check shall issue a warning. ⌋ ( )

OS-Application the consistency check shall issue an error. ⌋ ( )

SC4 the consistency check shall issue an error. ⌋ ( )

task, the consistency check shall issue an error. ⌋ ( )

access to the task, the consistency check shall issue an error. ⌋ ( )

issue an error⌋ ( )

issue an error. ⌋ ( )

a warning.. ⌋ ( )

error. ⌋ ( )

330 of 342 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-329-0"></span>**11.3Generating operating system**

containing the interrupt vector table. ⌋ (SRS\_Os\_11019)

( )

(SRS\_Frt\_00047)

3

5

**[SWS\_Os\_00179]** ⌈If the consistency check of the read-in configuration file has not run free of errors, the generator shall not generate/configure the operating system. ⌋

**[SWS\_Os\_00336]** ⌈The generator shall generate a relocatable memory section

**[SWS\_Os\_00393]** ⌈The generator shall create conversation macros to convert counter ticks (given as argument) into real time. The format of the macro is OS\_TICKS2<Unit>\_<Counter>(ticks) whereas <Unit> is one of NS (nanoseconds), US (microseconds), MS (milliseconds) or SEC (seconds) and <Counter> is the name of the counter; E.g. OS\_TICKS2MS\_MyCounter())⌋

**[SWS\_Os\_00815]**⌈ The OS code shall wrap each declaration of Task, ISR and hook

where <sadm> is the shortName of the SwAddrMethod if configured in

functions with the Memory Mapping Allocation Keywords macros.

4 <Task, ISR or hook functions declaration>

OsMemoryMappingCodeLocationRef.⌋ (SRS\_BSW\_00351)

1 #define OS\_START\_SEC\_<sadm>

6 #define OS\_STOP\_SEC\_<sadm>

2 #include "Os\_MemMap.h"

7 #include "Os\_MemMap.h"

**[SWS\_Os\_00370]** ⌈The generator shall print out information about timers used internally by the OS during generation (e.g. on console, list file). ⌋ (SRS\_Frt\_00022)

331 of 342 Document ID 34: AUTOSAR\_SWS\_OS

In OSEK OS, PreTask & PostTask Hooks run at the level of the OS with unrestricted access rights and therefore must be trusted. It is strongly recommended that these hook routines are only used during debugging and are not used in a final product.

When an OS-Application is killed the shutdown and startup hooks of the OS-Application are not called. Cleanup of OS-Application specific data can be done in

All application-specific hook functions (startup, shutdown and error) must return

Address checking shall be done before data is accessed. Special care must be taken if parameters passed by reference point to the stack space of a task or interrupt, because this address space might no longer belong to the task or interrupt when the

The following code fragment shows an example how a trusted function is called and

<span id="page-330-0"></span>**12 Application Notes**

(blocking or endless loops are not acceptable).

<span id="page-330-2"></span>**12.2 Providing Trusted Functions**

how the checks should be done.

<span id="page-330-1"></span>**12.1 Hooks**

the restart task.

address is used.

332 of 342 Document ID 34: AUTOSAR\_SWS\_OS

struct parameter\_struct {type1 name1, type2 name2, StatusType

/\* call CallTrustedFunction with appropriate index and

/\* This service is called by the user and uses a trusted function \*/

/\* store parameters in a structure (parameter1 and parameter2) \*/

if(CallTrustedFunction(SYSTEM\_SERVICE\_INDEX, &local\_struct) !=

/\* The CallTrustedFunction() service switches to the privileged

/\* check for legal service index and return error if necessary \*/

/\* some implementation specific magic happens: the processor is

/\* some implementation specific magic happens: the processor is

/\* indirectly call target function based on the index \*/

\* mode. Note that the example is only a fragment! \*/

 TrustedFunctionIndexType ix, TrustedFunctionParameterRefType ref)

return\_value};

{

}

{

….

….

}

return(E\_OK);

E\_OK)

StatusType system\_service(

 type1 parameter1, type2 parameter2)

\* pointer to structure \*/

StatusType CallTrustedFunction(

 if(ix > MAX\_SYSTEM\_SERVICE) return(E\_OS\_SERVICEID);

\* set to privileged mode \*/

(\*(system-service\_list[ix]))(ix, ref);

\* set to non-privileged mode \*/

 local\_struct.name1 = parameter1; local\_struct.name2 = parameter2;

struct parameter\_struct local\_struct;

 return(FUNCTION\_DOES\_NOT\_EXIST); return(local\_struct.return\_value);

333 of 342 Document ID 34: AUTOSAR\_SWS\_OS

Trusted OS-Applications can be permitted access to IO space. As software components can not be allowed direct access to the hardware, software components can not be trusted OS-Applications because this would violate this protection feature.

Note: Since the service of CallTrustedFunction() is very generic, it is needed to define a stub-interface which does the packing and unpacking of the arguments (as the example show). Depending on the implementation the stub interface may be

(partly) generated by the generation tool.

/\* error handling \*/

<span id="page-332-0"></span>**12.3 Software Components and OS-Applications**

/\* This part of the system service is called by

void TRUSTED\_system\_service\_part2 (TrustedFunctionIndexType a,

/\* get parameters out of the structure (parameter1 and

/\* example only for system\_service called from tasks \*/

else if(OSMEMORY\_IS\_WRITEABLE(CheckTaskMemoryAccess(

/\* system\_service\_part3() is now the function as it

system\_service\_part3(parameter1,parameter2);

\* would be if directly called in a non-protected

/\* example is for parameter1 being an address and parameter2

\* CallTrustedFunction() \*/

 TaskRefType task; type1 parameter1; type2 parameter2;

\* parameter2) \*/

\* being a size \*/

{

{

}

{

 } else {

 } }

parameter\_struct \*local\_struct)

 if (GetTaskID(&task) != E\_OK) task = INVALID\_TASK;

 parameter1 = local\_struct.name1; parameter2 = local\_struct.name2;

if(GetISRID()!=INVALID\_ISR)

\* environment \*/ local\_struct.return\_value =

/\* check the parameters if necessary \*/

 /\* error: not callable from ISR \*/ local\_struct.return\_value = E\_OS\_ACCESS;

task,parameter1,parameter2)))

local\_struct.return\_value = E\_OS\_ACCESS;

The configuration process must ensure that this is the case.

334 of 342 Document ID 34: AUTOSAR\_SWS\_OS

The AUTOSAR Virtual Function Bus (VFB) specification places no restrictions on how runnables from software components are mapped to OS tasks. However, the protection mechanisms in AUTOSAR OS apply only to OS managed objects. This

If runnables need to be protected they must therefore be allocated to different tasks

If multiple software components from the same application are to reside on the same processor, then, assuming protection is required between applications (or parts thereof) on the same processor, this rule could be modified to relax the scope of

If an OS-Application is killed and the restart task is activated it can not assume that the startup of the OS-Application has finished. Maybe the fault happened in the

The OS currently assumes that the global time synchronization is done by the user (unless implicit synchronization is used). This allows maximum flexibility regarding the time source. For synchronization with e.g. FlexRay some glue code may be

Schedule tables in the AUTOSAR OS may be synchronized with a global (network)

1. Using the FlexRay interface's services for controlling timer interrupts related to global time to provide a "hardware" counter tick source to drive the processing

2. Using the FlexRay interface's service for accessing the current global time and passing this into the OS through the SyncScheduleTable() OS service call

application startup hook and no task of the application was started so far.

necessary which transfer the information from the time source to the OS.

*"When allocating runnables to tasks, only allocate runnables from the same* 

*"When allocating runnables to tasks, only allocate runnables from the same* 

means that all runnables in a task:

and those tasks protected accordingly.

A simple rule can suffice:

protection to the application:

Are not protected from each other at runtime

*software component into the same task."*

*application into the same task."*

<span id="page-333-0"></span>**12.4 Global Time Synchronization**

<span id="page-333-1"></span>**12.5 Working with FlexRay**

time provided by FlexRay in essentially two ways:

of a schedule table (implicit synchronization)

Share the same protection boundary

335 of 342 Document ID 34: AUTOSAR\_SWS\_OS

This section looks at the second option only.

which a ScheduleTable can be synchronized.

#define OSTIME(x) (TickType)(x);

SCHEDULETABLE\_RUNNING\_AND\_SYNCHRONOUS state.

Fr\_SyncStateType CurrentSyncStatus;

SetScheduleTableAsync(Table);

<span id="page-334-0"></span>**12.6Migration from OIL to XML**

or between different tools during development.

if (CurrentSyncStatus == FR\_ASYNC ) {

the application.

 } }

fits user requirements.

In FlexRay time is presented as a tuple of a Cycle and a MacrotickOffset within the

In AUTOSAR OS a schedule table is associated with an underlying counter that has a notion of ticks. It is therefore possible to synchronize with either the Cycle or the tuple of Cycle/MacrotickOffset to give the resolution of synchronization required by

If Cycle only resolution is required then an OS COUNTER object should be configured to have a OsCounterMaxAllowedValue equal to the maximum number of Cycles. If Cycle/MacrotickOffset is required then an OS COUNTER object should be configured with a OsCounterMaxAllowedValue of the maximum number of Cycles multiplied by the MacrotickOffset. This provides the OS with a time base against

Synchronization between the OS and an external global time source is provided by telling the OS the global time through the SyncScheduleTable() service call. This call takes a scalar parameter of TickType so to interface this to FlexRay's representation of time a small conversion needs to be done. The following example assumes a

SyncScheduleTable(Tbl, ((OSTIME(Cycle) << 16)+(OSTIME(Macrotick))));

Telling the ScheduleTable that GlobalTime can be done when the application detects that the FlexRay controller has lost synchronization with the network (by polling the controller sync status). The following code indicates how this can be used to force an associated ScheduleTable into the SCHEDULETABLE\_RUNNING state from the

if (FrIf\_GetSyncState(Controller, &CurrentSyncStatus) == E\_OK) {

Of course, other actions are possible here, like stopping the ScheduleTable, as best

This version of the AUTOSAR OS specification does not directly support the configuration via OIL. The support for OIL was dropped in favour of XML because XML is the standard configuration language in AUTOSAR and is essential if configuration data has to be imported / exported from / to other AUTOSAR modules

Cycle of 255 with 65535 Macroticks per Cycle. TickType is at least 24-bits wide.

FrIf\_GetGlobalTime(Controller, &Cycle, &Macrotick);

cycle. Cycle is an 8-bit value and MacrotickOffset is a 16-bit value.

336 of 342 Document ID 34: AUTOSAR\_SWS\_OS

Since OIL and XML are both ASCII formats a tool vendor may offer a possibility to import (old) OIL files and to store them as (AUTOSAR OS) XML files. Currently all

Note that for showing conformance to the OSEK OS specification, each OSEK OS vendor must support OIL. This means that practically each AUTOSAR OS vendor will offer some sort of import of OIL configurations – at least to show the OSEK OS

As stated in [7.1.2.1](#page-36-4) AUTOSAR OS treats RES\_SCHEDULER as a normal resource. If you have legacy code which is migrated to AUTOSAR OS please take care of the

 In OSEK OS there is no need to configure the RES\_SCHEDULER in the OIL file. If you migrate to AUTOSAR OS the configuration is done in XML and each resource must be properly configured. The easiest way to do this is to configure a resource RES\_SCHEDULER in XML (OsResource) and allow any Task in your

Avoid that ISRs are using the RES\_SCHEDULER. In OSEK OS this is also not

 Make the RES\_SCHEDULER a STANDARD resource (at least not an INTERNAL resource). The symbol RES\_SCHEDULER must be present which is not the case if

 If you are using OS-Applications, the RES\_SCHEDULER should belong to a trusted OS-Application. Tasks of other OS-Applications should be configured to have the

For the AUTOSAR OS the following information may be useful for users and should

General information about how to retrieve the current (active) Task or ISR and

For ISRs: Information about the name of interrupts, their mapping to the ISR

 For Tasks: Information about the name of the Task, its identifier, the task state, the possible priorities, the event mask (if its an extended task), the OS-

 For Resources: Information about the name of the Resource, its mapping to the identifier, its priority and the current owner (the Task/ISR which currently

Application to whom the Task belongs (if existant) and the used stack.

be considert for debug support (and may be published, e.g. in the BSWMD):

identifier, the associated hardware and the used stack(s).

known vendors support at least the import of existing OIL configurations.

<span id="page-335-0"></span>**12.7Migrating RES\_SCHEDULER in AUTOSAR OS**

.

conformance.

following aspects:

possible.

system to use this resource<sup>7</sup>

right to access the resource.

holds the Resource)

<span id="page-335-1"></span>**12.8Debug support**

the resource is an INTERNAL resource.

their (current) priority and (current) stack.

<sup>7</sup> This work can be done automatically by a configuration tool duirng importing an OIL file

 For Alarms: Information about the name of the Alarm, its mapping to the identifier, the counter to whom it belong, the action which is executed on expiry and the current state (running or stopped). In running state the next

For Counters: Information about the name of the Counter, its mapping to the

 For Schdule Tables: Information about the name of the Schedule Table, its mapping to the identifier, its current state and the next expiry point (if the table

 For OS-Applications: Information about the name of the OS-Application, its mapping to the identifier, its current state and the memory sections assigned

expiry in ticks and the possible cycle time shall be also published.

identifier, its associated alarms and the current counter value.

ARTI implements mechanisms to retrieve the described information (see [\[15\]\)](#page-18-6).

User documentation should contain information about the implemeted debug

Peripheral protection requires configuration on the core level usually conditioned by a supervisor access. For this reason the task of the peripheral protection is assigned to

When using the memory protection unit, it is reasonable if two or more protected region descriptors are available for peripheral protection mechanism. The region descriptors shall be programmed to allow access to those peripherals the current OS-Application shall work with. The defined regions shall cover all memory mapped configuration registers for the periphiherals to be protected. The advantage of using the MPU is that the configuration is the same as for memory protection. One of the disadvantages of this method is that it could be impossilbe to cover all peripheral control registers with available MPU region descriptors. The number of such

Beware that using this method may have implication to the linker file of the project

Second method is using a dedicated register protection schema. This method shall allow to precisely select peripherals for every OS Application. However the number of peripherals may make the register protection implementation rather bulky. Therefore it is advisable to reduce the number of protected peripherals to a reasonable value.

is running).

features.

the OS module.

- using MPU

descriptors is typically low.

software configuration.

Application is running.

to it (if memory protection is used).

<span id="page-336-0"></span>**12.9 Integration hints for peripheral protection**

Peripheral protection may be implemented in two ways

- using dedicated peripheral protection units of the target MCU.

337 of 342 Document ID 34: AUTOSAR\_SWS\_OS

For both methods the configuration shall be placed into custom OS Application properties. The configuration shall be active when a task (or ISR) of a particular OS

338 of 342 Document ID 34: AUTOSAR\_SWS\_OS

Please note that some of these actions need to be performed even if an OSApplication is merely terminated and not restarted. For example, it may still be necessary to stop all signals and signal groups used by the OSApplication.

<span id="page-337-0"></span>**12.10 Termination of OSApplications**

OsApplication can occur after the restart of OsApplication.

of data which might have been written before the cancellation.

shall always be a restart task which does the following actions:

Reset all shared memory with a default value.

Otherwise, it may happen that a bus never goes to sleep.

this given OsApplication to a default value.

OsApplication can occur after restart, and cause data inconsistency.

depending on its state at the termination.

guaranty a correct behavior.

specification for details.

memory, I/O access.

needed.

Inconsistencies may occur when an OsApplication is terminated and restarted,

A notification from an asynchronous job started before the termination of

An asynchronous memory read or write started before the termination of

Therefore some measures shall be taken to avoid these inconsistencies and

Integration code shall stop all signals and signalgroups during its OsApplication restart. This ensures that no late asynchronous notification will occur after the OsApplication restart. These signals and signalgroups can be then safely restarted if

A SW-C shall cancel jobs on all its memory blocks with a call to NvM\_CancelJobs during the restart of its OsApplication. As the job might have already been started, the call to NvM\_CancelJobs can return an error; in that case, the OsApplication shall wait until end of the job to continue. After all jobs are ensured to be cancelled, then all memory blocks shall be reset to their initial value, in order to avoid inconsistency

Any SW-C having responsible for requesting mode or state to BSW mode managers shall always request a default mode upon a restart of its OsApplication. Thus the BSW mode manager would not be stuck into a mode previously requested by the OsApplication before its termination. To support this task, note that RTE offers mechanisms to handle partition stop and restart wrt. mode machines. For mode managers an "error mode" to be set by RTE can be identified. For mode user partition the behaviour can also be selected. Furthermore an interaction to BswM to trigger an action list in case of partition restart can be initiated. Refer to RTE

As a global hint, in any non-trusted OsApplication, which could be terminated, there

Cancel all jobs which can result in an asynchronous notification or shared

Reset any mode or state residing in another OsApplication and controlled by

BSW) can lead to unsynchronized state machines after an OsApplication restart.

A requested mode or state to another OsApplication (e.g. from a SW-C to A

339 of 342 Document ID 34: AUTOSAR\_SWS\_OS

Consequently, in such a case it is necessary to activate the restart task to perform the necessary cleanup even if the OSApplication is only terminated and not restarted. Calling TerminateApplication(<ownappid>,NO\_RESTART) in the restart task will

finally set the OSApplication to APPLICATION\_TERMINATED.

340 of 342 Document ID 34: AUTOSAR\_SWS\_OS

The notation of possible error codes resulting from server calls follows the approach in the meta-model. It is a matter of the RTE specification [\[9\],](#page-18-7) how those error codes

<span id="page-339-0"></span>**13 AUTOSAR Service implemented by the OS** 

This chapter is an addition to the specification of the Operating System. Whereas the other parts of the specification define the behavior and the C-interfaces of the OS module, this chapter formally specifies the corresponding AUTOSAR Service in terms of the SWC Template. The interfaces described here will be visible on the VFB and are used by the RTE generator to create the glue code between the application

The AUTOSAR Operating System is normally not used directly by SWCs. Even the other BSW modules which are below the RTE are using the BSW Scheduler to have access to OS services. The BSW Scheduler of course uses the OS to implement its

Nevertheless there is one case where it makes sense to allow SWCs access to

A service to get the current value of a – hardware or software – counter

Since the number of timers in an ECU is limited it make sense to share these units across several SWCs. The functionality of the timer services of the OS

A service which calculates the time difference between the current timer value

 Both services will return real time values instead of ticks. This limits the access to the services to those counters which are counting time. Other counters e.g.

<span id="page-339-1"></span>**13.1Scope of this Chapter**

software (SWC) and the OS.

features, e.g. critical sections.

The following definitions are interpreted to be in

<span id="page-339-3"></span>ARPackage AUTOSAR/Services/Os

which are offered to the SWCs are:

will be passed via the actual API.

and a given (previouls read) timer value

counting errors or angles are not accessible.

<span id="page-339-4"></span>**13.3Specification of the Ports and Port Interfaces**

The detailed port interface can be found in chapter [8.8.](#page-215-0)

<span id="page-339-2"></span>**13.1.1 Package**

**13.2 Overview**

services of the OS: Timer services

341 of 342 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-340-0"></span>**14 Outlook on Memory Protection Configuration**

chapter 8.2 of »Specification of Memory Mapping«, Version 1.0.1).

symbols) in the specification mentioned above.

section (Task/ISR or OS-Application) in separate files.

global data, and one segment for code.

the configuration might work.

file).

<span id="page-340-1"></span>**14.1Configuration Approach**

As stated before, memory protection configuration is not standardized yet.

Nevertheless it seems helpful to contribute a recommendation in this chapter, how

Both, SW-Components and BSW modules, map code and variables to dedicated, disjoined memory sections (see meta-class»ObjectFileSection« in chapter 7.3 of »Software Component Template«, Version 2.0.1, and »module specific sections« in

This essential precondition (avoid an inseparable conglomeration of variables in the default section) can be used to support configuration of memory protection domains:

1. The generator can save for each OS-Application a (processor-specific) maximum number of output sections for data in a file (to be used in the linker

2. The generator can uniquely identify the address spaces of the data output sections with symbols using the naming convention (see »memory allocation keywords« \_STOP\_SEC\_VAR and \_START\_SEC\_VAR for start and stop

The input data sections in the object files of an OS-Application can then be assigned to the output sections (with potential tool support). Usually, this is one segment for

To archieve portability, the user shall group all variables belonging to a private data

342 of 342 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-341-0"></span>**15 Not applicable requirements**

**[SWS\_Os\_00767]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00170, SRS\_BSW\_00419, SRS\_BSW\_00383, SRS\_BSW\_00384, SRS\_BSW\_00375, SRS\_BSW\_00406, SRS\_BSW\_00168, SRS\_BSW\_00407, SRS\_BSW\_00423, SRS\_BSW\_00337, SRS\_BSW\_00369, SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00409, SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_00437, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00415, SRS\_BSW\_00325, SRS\_BSW\_00342, SRS\_BSW\_00007, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00441, SRS\_BSW\_00305, SRS\_BSW\_00307, SRS\_BSW\_00310, SRS\_BSW\_00373, SRS\_BSW\_00327, SRS\_BSW\_00335, SRS\_BSW\_00350, SRS\_BSW\_00410, SRS\_BSW\_00411, SRS\_BSW\_00314, SRS\_BSW\_00361, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00439, SRS\_BSW\_00357, SRS\_BSW\_00377, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00358, SRS\_BSW\_00414, SRS\_BSW\_00440, SRS\_BSW\_00330, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00374, SRS\_BSW\_00379, SRS\_BSW\_00003,

SRS\_BSW\_00318, SRS\_BSW\_00321, SRS\_BSW\_00334, SRS\_Frt\_00032)