minor corrections / clarifications /

Added new API for peripheral

Added new API for interrupt

Minor updates/clarification of

Minor updates/clarification of

Allow calls to ControlIdle from all

 Add support for AsilQmProtection Minor updates/clarification of

 Changed multiplicity of attributes in IocSender/ReceiverProperties

Minor updates/clarification of

access

handling

cores

descriptions Editorial changes

descriptions Editorial changes

descriptions Editorial changes

descriptions Editorial changes

editorial changes; For details please refer to the ChangeDocumentation

1 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**Document Change History**

Document Title Specification of Operating

System

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

2017-12-08 4.3.1 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 034

**Document Status** Final

**Part of Standard Release** 4.3.1

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

E\_OS\_NESTING\_DEADLOCK

2 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**Document Change History**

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

Included MultiCore support from

former "Specification of Multi-Core

 Clarification in 7.8.1 (meaning of "do nothing") and 7.1.2.1 ("OSEK

Changed service interface

Several minor changes and

Minor changes as typos and

States in OS- Applications

 Legal disclaimer revised Chapter 10.4 revised

Legal Disclaimer revised

Active termination of other OS-

Changes in OS configuration:

from OsAppModeContainer added optional references from

Extension of services (Chapter 12)

Applications in possible (Chapter8)

removed "OsAppModeId" Parameter

OsAppModeContainer to OsAlarm,

OsTask and OsScheduleTable

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

Release Management

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2009-02-04 3.1.2 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

Added "OsScheduleTableDuration"

parameter to configuration

Changed methods for timing

Moved configuration from OIL to

synchronization and schedule tables

specification chapter

protection

extended

synchron

Template.

Initial Release

partly

Added support for

further explanations Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

AUTOSAR XML

Clarrified description for

Document meta information

Small layout adaptations made

SoftwareFreeRunningTimer (SWFRT) incl. 2 new APIs

Added API to start a schedule table

Misc. Corrections, Clarification and

 Document structure adapted to common Release 2.0 SWS

 Major changes in chapter 10 Structure of document changed

Other changes see chapter 14

3 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

4 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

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

10.2.34 OsTaskTimingProtection [...............................................................](#page-230-0) 231 10.2.35 [OsTimeConstant............................................................................](#page-232-0) 233 10.3 [Containers and configuration parameter extensions of the IOC...............](#page-232-1) 233 10.3.1 [OsIoc.................................................................................................](#page-232-2) 233 10.3.2 [OsIocCommunication........................................................................](#page-233-0) 234 10.3.3 [OsIocSenderProperties.....................................................................](#page-234-0) 235 10.3.4 OsIocReceiverProperties [..................................................................](#page-236-0) 237 10.3.5 [OsIocDataProperties.........................................................................](#page-237-0) 238 10.4 [Published Information...............................................................................](#page-239-0) 240

11 [Generation of the OS...................................................................................](#page-240-0) 241

12 [Application Notes.........................................................................................](#page-243-0) 244

13 [AUTOSAR Service implemented by the OS](#page-252-0) ................................................ 253

14 [Outlook on Memory Protection Configuration](#page-253-0) .............................................. 254

15 Not applicable requirements [........................................................................](#page-254-0) 255

14.1 [Configuration Approach............................................................................](#page-253-1) 254

13.1 [Scope of this Chapter...............................................................................](#page-252-1) 253 13.1.1 Package [............................................................................................](#page-252-2) 253 13.2 Overview [..................................................................................................](#page-252-3) 253 13.3 [Specification of the Ports and Port Interfaces](#page-252-4) .......................................... 253

12.1 Hooks [.......................................................................................................](#page-243-1) 244 12.2 [Providing Trusted Functions.....................................................................](#page-243-2) 244 12.3 [Software Components and OS-Applications](#page-245-0) ............................................ 246 12.4 Global Time Synchronization [...................................................................](#page-246-0) 247 12.5 [Working with FlexRay...............................................................................](#page-246-1) 247 12.6 Migration from OIL to XML [.......................................................................](#page-247-0) 248 12.7 [Migrating RES\\_SCHEDULER in AUTOSAR OS......................................](#page-248-0) 249 12.8 [Debug support..........................................................................................](#page-248-1) 249 12.9 [Integration hints for peripheral protection](#page-249-0) ................................................. 250 12.10 Termination of OSApplications [.............................................................](#page-250-0) 251

11.1 Read in configuration [...............................................................................](#page-240-1) 241 11.2 Consistency check [...................................................................................](#page-240-2) 241 11.3 Generating operating system [...................................................................](#page-242-0) 243

10 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

11 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

<span id="page-10-0"></span>**1 Introduction and functional overview**

AUTOSAR OS, here are the basic features: the OS

provides a priority-based scheduling policy

is amenable to reasoning of real-time performance

This document describes extensions to, and restrictions of [\[15\].](#page-17-4)

 provides protective functions (memory, timing etc.) at run-time is hostable on low-end controllers and without external resources

is configured and scaled statically

Abstraction Layer (OSAL).

document.

This document describes the essential requirements on the AUTOSAR Operating System to satisfy the top-level requirements presented in the AUTOSAR SRS [\[2\].](#page-16-2)

In general, operating systems can be split up in different groups according to their characteristics, e.g. statically configured vs. dynamically managed. To classify the

This feature set defines the type of OS commonly used in the current generation of automotive ECUs, with the exception of Telematic/Infotainment systems. It is assumed that Telematic/Infotainment systems will continue to use proprietary Oss under the AUTOSAR framework (e.g. Windows CE, VxWorks, QNX, etc.). In the case where AUTOSAR components are needed to run on these proprietary Oss, the interfaces defined in this document should be provided as an Operating System

This document uses the industry standard [\[15\]](#page-17-4) (ISO 17356-3) as the basis for the AUTOSAR OS. The reader should be familiar with this standard before reading this

12 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

Deadline The time at which a Task/Category 2 ISR must reach a certain point during its

Delay The number of ticks between two adjacent expiry points on a schedule table.

Access Right An indication that an object (e.g. Task, ISR, hook function) of an OS-Application

Counter An operating system object that registers a count in ticks. There are two types of

hardware".

services or (set of) OS objects.

activation. See [Figure 2.1](#page-15-0)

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

<span id="page-11-0"></span>**2 Acronyms and abbreviations**

API Application Programming Interface

BSWMD Basic Software Module Description

IOC Inter OS-Application communicator

OIL OSEK Implementation Language

SLA Software Layered Architecture

Cardinality The number of items in a set.

counters:

which core it is located.

ECC Extended Conformance Class

ECU Electronic Control Unit

ISR Interrupt Service Routine

MCU Microcontroller Unit ME Mutual exclusion MPU Memory Protection Unit NMI Mutual exclusion

OS Operating System

SC Single-Core

SW Software

RTE Run-Time Environment RTOS Real Time Operating System

SWC Software Component SWFRT Software FreeRunningTimer

<span id="page-11-1"></span>**2.1 Glossary of Terms**

*Term: Definition*

*Abbreviation Description*

CDD Complex Driver COM Communication

AR AUTOSAR BSW Basic Software

HW Hardware ID Identifier

MC Multi-Core

13 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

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

Initial Offset The smallest expiry point offset on a schedule table. This can be zero.

the duration of the schedule table.

activation of a task.

Execution Budget Maximum permitted execution time for a Task/ISR.

tasks and/or sets events.

Extended Tasks:

See [Figure 2.1](#page-15-0).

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

14 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

Hardware exception division by zero, illegal instruction etc.

Response Time The time between a Task/ISR being made ready to execute and generating a

the OS activates the configured OsRestartTask.

Interrupt Lock Time The time for which a Task/ISR executes with Category 1 interrupts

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

disabled/suspended and/or Category 2 interrupts disabled/suspended .

Conceptually, the interrupt vector table contains the mapping from hardware interrupt requests to (software) interrupt service routines. The real content of the Interrupt Vector Table is very hardware specific, e.g. it can contain the start

schedule table in ticks. This value defines the delay from the Final Expiry Point to the logical end of the schedule table for single-shot and "nexted" schedule tables.

The operating system frees all system objects, e.g. forcibly terminates Tasks, disables interrupts, etc., which are associated to the OS-Application. OS-Application and internal variables are potentially left in an undefined state.

on the specific linker and, consequently, definitions are stored "linker-specific" in

A Memory Protection Unit (MPU) enables memory partitioning with individual protection attributes. This is distinct from a Memory Management Unit (MMU) that provides a mapping between virtual addresses and physical memory

Note that some devices may realise the functionality of an MPU in an MMU.

Privileged In general, in »privileged mode« unrestricted access is

Trusted An OS-Application that may be executed in privileged mode and may have unrestricted access to the API and hardware resources. Only trusted applications can provide trusted

Non-trusted An OS-Application that is executed in non-privileged mode has restricted access to the API and hardware resources.

Schedule Table, Resource, Trusted Function, Counter, Applicaton-specific hook.

Illegal service A protection error that violates the service protection, e.g. unauthorized call to OS service.

The time an OSEK resource is held by a Task/ISR (excluding the preemptions of

Timing fault A protection error that violates the timing protection.

specified response. The time includes all preemptions. See [Figure 2.1](#page-15-0)

An OS-Application can be restarted after self-termination or being forcibly terminated because of a protection error. When an OS-Application is restarted,

manner for which no access right exists.

Non-privileged In »non-privileged mode« access is restricted.

Modulus The number of ticks required to complete a full wrap of an OSEK counter. This is equal to OsCounterMaxAllowedValue +1 ticks of the counter.

available to memory as well as the underlying hardware.

A protection error caused by access to an address in a

The OS terminates the Task/Category 2 ISR and does "unlock" its held resources. For details see [SWS\\_Os\\_00108](#page-80-1) and [SWS\\_Os\\_00109.](#page-80-2) Linker File File containing linking settings for the linker. The syntax of the linker file depends

The switch which enables a specific interrupt source in the hardware.

15 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

Scalability Class The features of the OS (e.g. Memory Protection or Timing Protection), described

named scalability classes. For details see Chapter [7.11](#page-113-1)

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

types of Tasks; for more details see [\[15\].](#page-17-4)

Applications (trusted or non-trusted).

The longest possible execution time.

Start symbol Tags the start of a memory section End symbol Tags the end of a memory section

labels are used to identify the start and end of memory sections.

object file (object file format) has a name and a size.

objects, in the strict mathematical sense, i.e.:

Schedule Table Encapsulation of a statically defined set of expiry points.

objects in the set)

waiting mechanism

synchronized

Time Frame The minmum inter-arrival time for a Task/ISR.

Synchronization of schedule tables

synchronization

Synchronization

with a

counter

Counter

Worst case execution time (WCET)

spinlock is free or occupied.

by this document, can be grouped together to customize the operating system to the needs of the application. There are 4 defined groups of features which are

(contiguous address space in memory allocated for data or code). A section in an

From the linker perspective, two different sides can be distinguished: Input section memory section in an input object file of the linker. Output section memory section in an output object file of the linker.

- a set contains zero or more OS objects (this means a set can be empty) - the OS objects in the set are unique (this means there cannot be duplicate OS

The value indicates whether the lock is free or not. In Multi-Core systems the comparison and changing of the variable typically requires an atomic operation. As the TASK remains active but is not doing anything useful, a spinlock is a busy

the linker. The precise syntax of the labels is linker-specific. Here, these address

Synchronization with a synchronization counter is achieved, if the expiry points of

The "Synchronization Counter", distinct from an OS counter object, is an external counter, external to the OS, against which expiry points of a schedule table are

OS. E.g. the OS switches between different Tasks ("schedules"). There are 2

Extended Task A Task which can block by itself and wait for (OS) event(s).

the consequence of writing (e.g. reads that have the side effect of writing to a

Basic Task A Task which can not block by itself. This means that it can not

the schedule table are processed within an absolute deviation from the synchronization counter that is smaller than or equal to a precision threshold.

repeatedly checking for a shared variable to become a certain value.

Low

**19 20 21 22 23 24**

again

**16 17 18**

16 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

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

<span id="page-15-0"></span>Task HIGH and Task

17 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

<span id="page-16-0"></span>**3 Related documentation**

[1] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

<span id="page-16-2"></span>[2] Requirements on Operating System

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

<span id="page-16-4"></span>[4] Specification of the Virtual Functional Bus

AUTOSAR\_SRS\_FreeRunningTimer.pdf

[7] Specification of Standard Types AUTOSAR\_SWS\_StandardTypes.pdf

[8] Specification of Memory Mapping AUTOSAR\_SWS\_MemoryMapping.pdf

[10] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

[12] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

[11] Basic Software Module Description Template AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

<span id="page-16-3"></span>[14] General Specification of Basic Software Modules

[6] Specification of GPT Driver AUTOSAR\_SWS\_GPTDriver.pdf

<span id="page-16-5"></span>[5] Requirements on Software FreeRunningTimer

[3] General Requirements on Basic Software Modules

<span id="page-16-1"></span>**3.1 Input documents** 

AUTOSAR\_SRS\_OS.pdf

AUTOSAR\_EXP\_VFB.pdf

<span id="page-16-6"></span>[9] Specification of RTE AUTOSAR\_SWS\_RTE.pdf

[13] Specification of RTE AUTOSAR\_SWS\_RTE.pdf

18 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

The ISO 17356 ("Road vehicles -- Open interface for embedded automotive applications") is a standard which was previously published by the OSEK/VDX

<span id="page-17-4"></span>[15] ISO 17356-3: 2005: Road vehicles -- Open interface for embedded automotive

<span id="page-17-5"></span>[16] ISO 17356-6:2006: Road vehicles -- Open interface for embedded automotive

AUTOSAR provides a General Specification on Basic Software modules [\[14\]](#page-16-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-17-0"></span>**3.2 Related standards and norms**

applications -- Part 3: OSEK/VDX Operating System (OS)

<span id="page-17-2"></span>**3.3 Company Reports, Academic Work, etc.**

[17] Extensions of OSEK OS for Protected Applications

BSW General), which is also valid for Operating System.

OSEK Support Project DC058\_02

required specification for Operating System.

DaimlerChrysler AG

<span id="page-17-3"></span>**3.4 Related specification**

applications -- Part 6: OSEK/VDX Implementation Language (OIL)

<span id="page-17-1"></span>**3.2.1 ISO 17356**

organization.

19 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

Runnables get access to hardware-sourced data through the AUTOSAR RTE. The RTE provides the runtime interface between runnables and the basic software

<span id="page-18-0"></span>**4 Constraints and assumptions**

some classes of fault propagation in a safety-case.

**NOT** : negation of a single term e.g. NOT Weekend

A requirement comprising multiple terms is evaluated left to right.

**OR** : disjunction of two terms e.g. Monday OR Tuesday

**AND** : conjunction of two terms e.g. Weekend AND Saturday

This document makes the following assumptions about the referenced related

[\[15\]](#page-17-4) provides a sufficiently flexible scheduling policy to schedule AUTOSAR

[\[15\]](#page-17-4) is a mature specification and implementations are used in millions of ECUs

[\[15\]](#page-17-4) does not provide sufficient support for isolating multi-source software

[\[15\]](#page-17-4) does not provide sufficient runtime support for demonstrating the absence of

The specification uses the following operators when requirements specify multiple

Where operators of the same precedence are used in the same sentence, commas are used to disambiguate. The expression X AND Y, OR Z means (X AND Y) OR Z.

The configuration of an AUTOSAR system [\[4\]](#page-16-4) maps the »runnables« of a »software component« to (one or more) tasks that are scheduled by the operating system. All runnables in a task share the same protection boundary. In AUTOSAR, a software component must not include an interrupt handler. A software component is therefore implemented as runnables executing within the body of a task, or set of tasks, only.

<span id="page-18-1"></span>**4.1 Existing Standards**

components at runtime.

standards and norms:

systems.

worldwide.

<span id="page-18-2"></span>**4.2 Terminology**

The precedence rules are:

Highest Precedence **NOT** Lowest Precedence **AND OR**

<span id="page-18-3"></span>**4.3 Interaction with the RTE**

The expression NOT X AND Y means (NOT X) AND (Y)

terms:

for Multi-Core

20 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

In this context "architecture" encompasses: the connections between cores and memory, and to peripherals and how interrupts

modules. The basic software modules also comprise a number of tasks and ISRs

It is assumed that the software component templates and the description of the basic software modules provide sufficient information about the required runtime behavior

Systems that do not use the OS defined in AUTOSAR can provide a platform for the execution of AUTOSAR software components using an Operating System Abstraction Layer. The interface to the OSAL is exactly that defined for the

to be able to specify the attributes of tasks required to configure the OS.

There are currently several existing and suggested HW-architectures<sup>1</sup>

architectures. Therefore this section attempts to capture a common set of

microprocessors. There is considerable variation in the features offered by these

Hardware assumptions shall remain assumptions and shall not become official

2. The HW offers a method that can be used by the SW to identify a core.

3. The hardware supports atomic read and atomic write operations for a fixed

4. The hardware supports some atomic Test-And-Set functionality or similar functionalities that can be used to built a critical section shared between cores.

5. The cores may have the same instruction set; at least a common basic instruction set is available on all cores. Core specific add-ons may exist but

6. The cores have the same data representation. For example, the same size of

7. If per-core caches exist, AUTOSAR requires support for RAM - cache coherency in HW or in SW. In software means that the cache-controller can be

<span id="page-19-0"></span>**4.4 Operating System Abstraction Layer (OSAL)**

**4.5 Multi-Core Hardware assumptions**

1. More than one core on the same piece of silicon.

word length depending on the hardware.

Additional atomic operations may exist.

they are not taken into account.

integer, same byte and bit order, etc.

architectural features required for Multi-Core.

that are scheduled by the operating system.

<span id="page-19-1"></span>AUTOSAR OS.

<span id="page-19-2"></span>Autosar requirements. **4.5.1 CPU Core features**

 1

work.

programmed by the SW in a way that it invalidates cache lines or excludes

8. In case of an exception (such as an illegal memory reference or divide by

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

zero) the exception occurs on the core that introduced the exception.

certain memory regions from caching.

are covered by a hardware based memory protection.

<span id="page-20-0"></span>**4.5.2 Memory features**

part of the memory.

from cores to Flash.

<span id="page-20-1"></span>**4.5.3 Multi-Core Limitations**

address space.

21 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

22 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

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

languages are used they must adapt to the C interface.

the appropriate configuration file of the OS.

<span id="page-21-2"></span>**4.6.2 Programming Language**

<span id="page-21-0"></span>**4.6 Limitations**

 interrupt control registers processor status words

stack pointer(s)

hardware requirements.

<span id="page-21-1"></span>**4.6.1 Hardware**

hardware:

guaranteed.

23 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

The operating system does not provide services for dynamic memory management.

The operating system has the same design constraints regarding size and scalability under which [\[15\]](#page-17-4) was designed. The immediate domain of applicability is therefore currently body, chassis and power train ECUs. However, there is no reason that the

OS cannot be used to implement ECUs for infotainment applications.

<span id="page-22-0"></span>**4.6.3 Miscellaneous**

<span id="page-22-1"></span>**4.7 Applicability to car domains**

ap.h

24 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**Figure 5:1: Header File Structure for the OS**

Os.h

includes

Std\_Types.h Os\_Cfg.h Os\_MemM

The figure above contains the defined AUTOSAR header file hierarchy of the

<span id="page-23-0"></span>**5 Dependencies to other modules**

counters.

<span id="page-23-1"></span>**5.1 File structure**

<span id="page-23-2"></span>**5.1.1 Code file structure**

<span id="page-23-3"></span>**5.1.2 Header file structure**

Rte\_Type.h

**OS**

Operating System module.

requirements in the General SRS.

time interrupt is required.

SyncScheduleTable() service.

generated by the IOC to transmit data.

There are no forced dependencies on other modules, however:

o It is assumed that the operating system may use timer units directly to drive

o If the user needs to drive scheduling directly from global time, then a global

o If the user needs to synchronize the processing of a schedule table to a global time, the operating system needs to be told the global time using the

o The IOC described in this document provides communication between OS-Applications. The IOC generation is based on configuration information which is generated by the RTE generator. On the other hand the RTE uses functions

The code file structure of the Operating system module is not fixed, besides the

25 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

The IOC generator generates an additional header file Ioc.h. Users of the Ioc.h shall include the Ioc.h file. If an implementation of the IOC requires additional header files, it is free to include them. The header files are self-contained, that means they will

include all other header files, which they require.

26 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

<span id="page-25-0"></span>**6 Requirements Traceability**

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

SRS\_BSW\_00302 All AUTOSAR Basic Software SWS\_Os\_00767

necessary information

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

27 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

Modules shall only export information needed by other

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

shall provide an XML file that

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

SWS\_Os\_00767

SWS\_Os\_00815

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

SWS\_Os\_00767

28 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

contains the meta data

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

SRS\_BSW\_00375 Basic Software Modules shall SWS\_Os\_00767

SRS\_BSW\_00335 Status values naming

SRS\_BSW\_00339 Reporting of production

convention

SRS\_BSW\_00337 Classification of development errors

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

SRS\_BSW\_00347 A Naming seperation of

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

29 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

report wake-up reasons

return a module specific types

provide a module identifier in the header file and in the module XML description file.

parameters shall be placed into a separate configuration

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

dedicated module implementation

modules from Dem configuration

least in the description

SRS\_BSW\_00377 A Basic Software Module can

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type

SRS\_BSW\_00379 All software modules shall

header file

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

SRS\_BSW\_00381 The pre-compile time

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

SWS\_Os\_00374

30 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

SRS\_BSW\_00411 All AUTOSAR Basic Software

SRS\_BSW\_00412 References to c-configuration

SRS\_BSW\_00413 An index-based accessing of

SRS\_BSW\_00414 Init functions shall have a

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

SRS\_Frt\_00020 The configuration and

SRS\_BSW\_00440 The callback function

SRS\_BSW\_00437 Memory mapping shall provide

handle interrupts

macro and function

shall be done

Modules shall apply a naming rule for enabling/disabling the

parameters shall be placed into a separate h-file

the instances of BSW modules

pointer to a configuration structure as single parameter

exclusively for one module shall be separated into a dedicated header file

the SW-C shall report error events only after the DEM is

configuration parameter is implemented as "const" it should be placed into a

status information is done

interfaces shall be describable with the means of the SW-C

the possibility to define RAM segments which are not to be initialized during startup

invocation by the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call API

initialization shall be performed by the module providing the SWFRT functionality (OS) if the GPT Timer is not used .

existence of the API

SWS\_Os\_00370

SWS\_Os\_00384

SWS\_Os\_00384

SWS\_Os\_00767

SWS\_Os\_00377

SWS\_Os\_00382

SWS\_Os\_00393

SWS\_Os\_00001

SWS\_Os\_00191

SWS\_Os\_00026

SWS\_Os\_00056

SWS\_Os\_00227

SWS\_Os\_00002, SWS\_Os\_00007

SWS\_Os\_00013, SWS\_Os\_00199, SWS\_Os\_00201, SWS\_Os\_00206,

SWS\_Os\_00067, SWS\_Os\_00068

SWS\_Os\_00383, SWS\_Os\_00392

31 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

SRS\_Frt\_00022 It shall be possible to state

SRS\_Frt\_00025 Access methods to time

which HW Timer is used

for different users.

SRS\_Frt\_00030 The read - out value shall start with Zero

SRS\_Frt\_00031 The SWFRT shall increment i.e.

SRS\_Frt\_00032 Wrap around shall work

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

information shall be provided

without software interaction.

achieve an atomic read the of

functionality to calculate the ticks elapsed between a previously stored value (passed as a parameter) and the current timer value.

"user" dependent API (function / macro) to convert ticks to

that is backward compatible to

provide statically configurable schedule tables based on time tables as an optional service

provide a mechanism which allows switching between different schedule tables

protect the memory sections of an OS-Application against read accesses by all other OS-

which allow for fault isolation and fault recovery capabilities

synchronize the processing of schedule tables with a global

able to monitor stack usage and check for a stack overflow

provide the ability to

system time base

SRS\_Os\_11003 The operating system shall be

the API of OSEK OS

SWS\_Os\_00195, SWS\_Os\_00207, SWS\_Os\_00208, SWS\_Os\_00795, SWS\_Os\_00806, SWS\_Os\_00807, SWS\_Os\_91010, SWS\_Os\_91011, SWS\_Os\_91012, SWS\_Os\_91013, SWS\_Os\_91014, SWS\_Os\_91015, SWS\_Os\_91016, SWS\_Os\_91017,

SWS\_Os\_00086, SWS\_Os\_00087,

SWS\_Os\_00028, SWS\_Os\_00033, SWS\_Os\_00037, SWS\_Os\_00048, SWS\_Os\_00064, SWS\_Os\_00089, SWS\_Os\_00465, SWS\_Os\_00469, SWS\_Os\_00470, SWS\_Os\_00471, SWS\_Os\_00472, SWS\_Os\_00473,

SWS\_Os\_00051, SWS\_Os\_00052, SWS\_Os\_00069, SWS\_Os\_00070, SWS\_Os\_00088, SWS\_Os\_00092,

SWS\_Os\_00096, SWS\_Os\_00245, SWS\_Os\_00808, SWS\_Os\_00809, SWS\_Os\_00810, SWS\_Os\_00811, SWS\_Os\_00812, SWS\_Os\_00813, SWS\_Os\_00814, SWS\_Os\_91019, SWS\_Os\_91020, SWS\_Os\_91021

SWS\_Os\_00240, SWS\_Os\_00241

SWS\_Os\_00033, SWS\_Os\_00037, SWS\_Os\_00044, SWS\_Os\_00051, SWS\_Os\_00056, SWS\_Os\_00064, SWS\_Os\_00068, SWS\_Os\_00070, SWS\_Os\_00088, SWS\_Os\_00093, SWS\_Os\_00210, SWS\_Os\_00246

SWS\_Os\_00033, SWS\_Os\_00037, SWS\_Os\_00106, SWS\_Os\_00107, SWS\_Os\_00108, SWS\_Os\_00109, SWS\_Os\_00110, SWS\_Os\_00243,

SWS\_Os\_91018

SWS\_Os\_00196

SWS\_Os\_00081

SWS\_Os\_00474

SWS\_Os\_00093

SWS\_Os\_00056

32 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

SWS\_Os\_00244

on a per executable object

prevent an OS-Application from modifying the memory of

allow tasks and ISRs within an OS-Application to exchange

allow OS-Applications to execute shared code

fault in any OS-Application to

prevent the corruption of the OS by any call of a system

prevent an OS-Application modifying OS objects that are

not owned by that OS-

against OS-Applications attempting to modify control registers directly which are managed by the OS

scalability for its protection

notifying the occurrence of a protection error at runtime

the OS shall provide an action for recovery on OS-, OS-Application and task/ISR-level

other OS-Applications

basis SRS\_Os\_11005 The operating system shall

SRS\_Os\_11006 The operating system shall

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

data

SWS\_Os\_00240, SWS\_Os\_00241

SWS\_Os\_00568, SWS\_Os\_00569, SWS\_Os\_00579, SWS\_Os\_00583, SWS\_Os\_00596, SWS\_Os\_00600, SWS\_Os\_00606, SWS\_Os\_00616, SWS\_Os\_00626, SWS\_Os\_00627, SWS\_Os\_00628, SWS\_Os\_00672, SWS\_Os\_00673, SWS\_Os\_00674,

SWS\_Os\_00570, SWS\_Os\_00571,

SWS\_Os\_00570, SWS\_Os\_00571, SWS\_Os\_00572, SWS\_Os\_00573,

SWS\_Os\_00572, SWS\_Os\_00574, SWS\_Os\_00575, SWS\_Os\_00576, SWS\_Os\_00577, SWS\_Os\_00578, SWS\_Os\_00579, SWS\_Os\_00580, SWS\_Os\_00581, SWS\_Os\_00582, SWS\_Os\_00584, SWS\_Os\_00585, SWS\_Os\_00607, SWS\_Os\_00608, SWS\_Os\_00609, SWS\_Os\_00610, SWS\_Os\_00625, SWS\_Os\_00668, SWS\_Os\_00669, SWS\_Os\_00670, SWS\_Os\_00676, SWS\_Os\_00677, SWS\_Os\_00678, SWS\_Os\_00679, SWS\_Os\_00680, SWS\_Os\_00681, SWS\_Os\_00682, SWS\_Os\_00683, SWS\_Os\_00684, SWS\_Os\_00685

SWS\_Os\_00586, SWS\_Os\_00587, SWS\_Os\_00588, SWS\_Os\_00616, SWS\_Os\_00617, SWS\_Os\_00621, SWS\_Os\_00713, SWS\_Os\_00714, SWS\_Os\_00715, SWS\_Os\_00716

SWS\_Os\_00567, SWS\_Os\_00582

SWS\_Os\_00299

SWS\_Os\_00336

SWS\_Os\_00286

SWS\_Os\_00301

SWS\_Os\_00675

SWS\_Os\_00573

SWS\_Os\_00667

33 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

SRS\_Os\_11016 The OS implementation shall

SRS\_Os\_11018 The OS shall provide interrupt mask functions

SRS\_Os\_11019 The AUTOSAR OS generation

vector table

software counter

tool

SRS\_Os\_11020 The OS shall provide a

SRS\_Os\_11021 The OS shall provide a

counter.

SRS\_Os\_80003 The multi core extension shall

SRS\_Os\_80005 OsApplications and as a result

SRS\_Os\_80006 Initialization/Start-up of the

SRS\_Os\_80007 Shutdown procedure shall be

SRS\_Os\_80008 It shall be a common OS

triggered by any core

configuration across multiple

SRS\_Os\_80001 The OS shall be able to

offer scalability which is configurable by a generation

tool shall create the interrupt

standard interface to tick a

mechanism to cascade multiple software counters from a single hardware

manage multiple closely coupled CPU Cores

provide the same degree of predictability as the single core

TASKS and OsISRs shall be assigned statically to cores

system shall be synchronized

SWS\_Os\_00583

SWS\_Os\_00569, SWS\_Os\_00589, SWS\_Os\_00590, SWS\_Os\_00591, SWS\_Os\_00592, SWS\_Os\_00593, SWS\_Os\_00594, SWS\_Os\_00595, SWS\_Os\_00607, SWS\_Os\_00618, SWS\_Os\_00619, SWS\_Os\_00623, SWS\_Os\_00629, SWS\_Os\_00630, SWS\_Os\_00631, SWS\_Os\_00635, SWS\_Os\_00636, SWS\_Os\_00637, SWS\_Os\_00638, SWS\_Os\_00639, SWS\_Os\_00640, SWS\_Os\_00643, SWS\_Os\_00645, SWS\_Os\_00646, SWS\_Os\_00647, SWS\_Os\_00663, SWS\_Os\_00664, SWS\_Os\_00665

SWS\_Os\_00596, SWS\_Os\_00598, SWS\_Os\_00599, SWS\_Os\_00600

SWS\_Os\_00602, SWS\_Os\_00604,

SWS\_Os\_00632, SWS\_Os\_00633, SWS\_Os\_00634, SWS\_Os\_00641, SWS\_Os\_00642, SWS\_Os\_00644, SWS\_Os\_00648, SWS\_Os\_00649, SWS\_Os\_00650, SWS\_Os\_00652, SWS\_Os\_00653, SWS\_Os\_00654, SWS\_Os\_00655, SWS\_Os\_00656, SWS\_Os\_00657, SWS\_Os\_00658, SWS\_Os\_00659, SWS\_Os\_00660,

SWS\_Os\_00611, SWS\_Os\_00671, SWS\_Os\_00718, SWS\_Os\_00719, SWS\_Os\_00720, SWS\_Os\_00721, SWS\_Os\_00722, SWS\_Os\_00723, SWS\_Os\_00724, SWS\_Os\_00725, SWS\_Os\_00726, SWS\_Os\_00727, SWS\_Os\_00728, SWS\_Os\_00729, SWS\_Os\_00730, SWS\_Os\_00731, SWS\_Os\_00732, SWS\_Os\_00733, SWS\_Os\_00734, SWS\_Os\_00735, SWS\_Os\_00736, SWS\_Os\_00737, SWS\_Os\_00738, SWS\_Os\_00739, SWS\_Os\_00740, SWS\_Os\_00741, SWS\_Os\_00742, SWS\_Os\_00743, SWS\_Os\_00744, SWS\_Os\_00745, SWS\_Os\_00746, SWS\_Os\_00747, SWS\_Os\_00748, SWS\_Os\_00749, SWS\_Os\_00750, SWS\_Os\_00751, SWS\_Os\_00752, SWS\_Os\_00753, SWS\_Os\_00754, SWS\_Os\_00755, SWS\_Os\_00756, SWS\_Os\_00757,

SWS\_Os\_00605

SWS\_Os\_00661

34 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

cores SRS\_Os\_80011 The number of cores that the

SRS\_Os\_80013 The behaviour of services shall

systems

SRS\_Os\_80015 The MC extensions shall

cores

SRS\_Os\_80016 Event mechanism shall work across cores

SRS\_Os\_80018 A method to synchronize tasks

provided

SRS\_Os\_80020 A data exchange mechanism shall be provided

operating system manages shall be configurable offline

be identical to single core

provide a mechanism to activate tasks on different

on more than one core shall be

SWS\_Os\_00758, SWS\_Os\_00759, SWS\_Os\_00760, SWS\_Os\_00761, SWS\_Os\_00803, SWS\_Os\_00805

SWS\_Os\_00612, SWS\_Os\_00613, SWS\_Os\_00614, SWS\_Os\_00615, SWS\_Os\_00620, SWS\_Os\_00622, SWS\_Os\_00624, SWS\_Os\_00648, SWS\_Os\_00649, SWS\_Os\_00650, SWS\_Os\_00651, SWS\_Os\_00652, SWS\_Os\_00653, SWS\_Os\_00654, SWS\_Os\_00655, SWS\_Os\_00656, SWS\_Os\_00657, SWS\_Os\_00658, SWS\_Os\_00659, SWS\_Os\_00660, SWS\_Os\_00661, SWS\_Os\_00666, SWS\_Os\_00686, SWS\_Os\_00687, SWS\_Os\_00688, SWS\_Os\_00689, SWS\_Os\_00690, SWS\_Os\_00691, SWS\_Os\_00692, SWS\_Os\_00693, SWS\_Os\_00694, SWS\_Os\_00695, SWS\_Os\_00696, SWS\_Os\_00697, SWS\_Os\_00698, SWS\_Os\_00699, SWS\_Os\_00700, SWS\_Os\_00701, SWS\_Os\_00703, SWS\_Os\_00704, SWS\_Os\_00705, SWS\_Os\_00706, SWS\_Os\_00707, SWS\_Os\_00708, SWS\_Os\_00709, SWS\_Os\_00710, SWS\_Os\_00711, SWS\_Os\_00712, SWS\_Os\_00792, SWS\_Os\_00801

SWS\_Os\_00770, SWS\_Os\_00771,

SWS\_Os\_00574, SWS\_Os\_00575, SWS\_Os\_00576, SWS\_Os\_00577, SWS\_Os\_00584, SWS\_Os\_00585, SWS\_Os\_00676, SWS\_Os\_00677, SWS\_Os\_00678, SWS\_Os\_00679, SWS\_Os\_00680, SWS\_Os\_00681, SWS\_Os\_00682, SWS\_Os\_00683, SWS\_Os\_00684, SWS\_Os\_00685

SWS\_Os\_00574, SWS\_Os\_00575, SWS\_Os\_00576, SWS\_Os\_00577, SWS\_Os\_00584, SWS\_Os\_00585, SWS\_Os\_00676, SWS\_Os\_00677, SWS\_Os\_00678, SWS\_Os\_00679, SWS\_Os\_00680, SWS\_Os\_00681, SWS\_Os\_00682, SWS\_Os\_00683, SWS\_Os\_00684, SWS\_Os\_00685

SWS\_Os\_00802

SRS\_Os\_80021 The MC extension of the

SRS\_Os\_80023 The OS shall execute an

operation which can be

on a specific core

SRS\_Os\_80026 It shall be possible to start any

SRS\_Os\_80027 It shall be possible to initialize

system

system

selected at runtime, in case no task is going to be scheduled

of the cores in a multi core

any of the cores in a multi core

AUTOSAR environment shall support a mutual exclusion mechanism between cores that shall not cause deadlocks

35 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

36 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

It is too inefficient to achieve timing and memory protection for alarm callbacks. They

The OSEK/VDX Operating System [\[15\]](#page-17-4) is widely used in the automotive industry and has been proven in use in all classes of ECUs found in modern vehicles. The concepts that OSEK OS has introduced are widely understood and the automotive industry has many years of collective experience in engineering OSEK OS based

OSEK OS is an event-triggered operating system. This provides high flexibility in the design and maintenance of AUTOSAR based systems. Event triggering gives freedom for the selection of the events to drive scheduling at runtime, for example

For these reasons the core functionality of the AUTOSAR OS shall be based upon the OSEK OS. In particular OSEK OS provides the following features to support

angular rotation, local time source, global time source, error occurrence etc.

<span id="page-35-0"></span>**7 Functional specification**

<span id="page-35-2"></span>**7.1.1 Background & Rationale**

<span id="page-35-1"></span>**7.1 Core OS**

systems.

concepts in AUTOSAR:

specification [\[15\]](#page-17-4) for details.

<span id="page-35-3"></span>**7.1.2 Requirements**

<span id="page-35-4"></span>**7.1.2.1 Restrictions on OSEK OS**

fixed priority-based scheduling facilities for handling interrupts

only interrupts with higher priority than tasks

some protection against incorrect use of OS services

a startup interface through StartOS() and the StartupHook()

the use of existing OSEK OS features or extend existing OSEK OS features.

backward compatible with the OSEK OS API [\[15\].](#page-17-4) ⌋ (SRS\_Os\_00097)

are therefore not allowed in specific scalability classes [\(SWS\\_Os\\_00242\)](#page-36-0)

a shutdown interface through ShutdownOS() and the ShutdownHook()

OSEK OS provides many features in addition to these. Readers should consult the

Basing AUTOSAR OS on OSEK OS means that legacy applications will be backward compatible – i.e. applications written for OSEK OS will run on AUTOSAR OS. However, some of the features introduced by AUTOSAR OS require restrictions on

**[SWS\_Os\_00001]** ⌈The Operating System module shall provide an API that is

37 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

zero, the service shall return E\_OS\_VALUE in standard and extended status . ⌋ ( )

**[SWS\_Os\_00304]** ⌈If in a call to SetRelAlarm() the parameter "increment" is set to

<span id="page-36-0"></span>**[SWS\_Os\_00242]** ⌈The Operating System module shall only allow Alarm Callbacks

OSEK OS is required to provide functionality to handle inter-task (internal) communication according to the OSEK COM specification when internal communication only is required in the system. In AUTOSAR, internal communication is provided by the AUTOSAR RTE or by AUTOSAR COM at least one of which will

AUTOSAR OS, when used in an AUTOSAR system, therefore does not need to

An OSEK OS must implement internal communication if the symbol LOCALMESSAGESONLY is defined. AUTOSAR OS can deprecate the need to implement OSEK COM functionality and maintain compatibility with OSEK suite of specifications by ensuring that AUTOSAR OS always exists in an environment where

OSEK OS has one special resource called RES\_SCHEDULER. This resource has 2

the RES\_SCHEDULER is always known by the OS.

resource can not be preempted by other Tasks.

assigned the priority of the highest priority task in the system.

**7.1.2.2 Undefined Behaviour in OSEK OS**

specification by defining the required behaviour.

1. It is always present in the system, even if it is not configured. This means that

2. It has always the highest Task priority. This means a Task which allocates this

Since special cases are always hard to handle (e.g. in this case with respect to timing protection) AUTOSAR OS handles RES\_SCHEDULER as any other resource. This means that the RES\_SCHEDULER is not automatically created. However, a configuration attribute allows that a resource in AUTOSAR OS can optionally be

For backwards compatibility with OSEK OS systems, see Chapter [12.7](#page-248-0) on how to configure a standard resource called RES\_SCHEDULER in a way that make it compatible with the resource of the same name which is declared automatically in

In OSEK OS users must declare Operating System objects with specific macros (e.g. DeclareTask(), …) An AUTOSAR OS implementation shall not depend on such declarations and shall (for backwards compatibility) supply macros without

There are a number of cases where the behaviour of OSEK OS is undefined. These cases represent a barrier to portability. AUTOSAR OS tightens the OSEK OS

in Scalability Class 1. ⌋ ( )

be present for all AUTOSAR ECUs.

support internal communication.

LOCALMESSAGESONLY is undefined.

specific aspects:

OSEK OS.

functionality.

38 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00424]** ⌈The first call to StartOS() (for starting the Operating System)

**[SWS\_Os\_00425]** ⌈If ShutdownOS() is called and ShutdownHook() returns then the Operating System module shall disable all interrupts and enter an endless loop. ⌋

<span id="page-37-0"></span>**[SWS\_Os\_00299]** ⌈The Operating System module shall provide the services DisableAllInterrupts(), EnableAllInterrupts(), SuspendAllInterrupts(), ResumeAllInterrupts() prior to calling StartOS() and after calling

It is assumed that the static variables of the functions mentioned in [SWS\\_Os\\_00299](#page-37-0)

**[SWS\_Os\_00301]** ⌈The Operating System module shall provide the ability to increment a software counter as an alternative action on alarm expiry. ⌋

The Operating System module provides API service IncrementCounter() (see

<span id="page-37-1"></span>**[SWS\_Os\_00476]** ⌈The Operating System module shall allow to automatically start

preconfigured absolute alarms during the start of the Operating System. ⌋ ( )

[SWS\\_Os\\_00476](#page-37-1) is an extension to OSEK OS which allows this only for relative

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

39 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

<span id="page-38-0"></span>**7.2 Software Free Running Timer**

handled by the GPT driver. ⌋ (SRS\_Frt\_00020)

<span id="page-38-1"></span>modulus. ⌋ (SRS\_Frt\_00030, SRS\_Frt\_00031)

drives counter).

previously read tick value.

measurements. For more details see also [\[5\]](#page-16-5) (SWFRT).

Due to the fact that the number of timers is often very limited, some functionality and configuration is added to extend the reuse of timers. E.g. this allows timer

**[SWS\_Os\_00374]** ⌈The Operating System module shall handle all the initialization and configuration of timers used directly by the Operating System module and not

The Operating System module provides API service GetCounterValue() (see SWS\_Os\_00383) to read the current count value of a counter (returning either the hardware timer ticks if counter is driven by hardware or the software ticks when user

The Operating System module provides API service GetElapsedValue() (see SWS\_Os\_00392) to get the number of ticks between the current tick value and a

<span id="page-38-2"></span>**[SWS\_Os\_00384]** ⌈The Operating System module shall adjust the read out values of hardware timers (which drive counters) in such that the lowest value is zero and consecutive reads return an increasing count value until the timer wraps at its

40 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**Figure 7.1: Anatomy of a Schedule Table**

Delay=InitialOffset+FinalDelay=14 0 12 20 32 40 0 Schedule Table Duration = 50 ticks

It is possible to implement a statically defined task activation mechanism using an OSEK counter and a series of auto started alarms. In the simple case, this can be achieved by specifying that the alarms are not modified once started. Run-time modifications can only be made if relative synchronization between alarms can be guaranteed. This typically means modifying the alarms while associated counter tick

Schedule Tables address the synchronization issue by providing an encapsulation of

Each schedule table has a duration in ticks. The duration is measured from zero and

At runtime, the Operating System module will iterate over the schedule table, processing each expiry point in turn. The iteration is driven by an OSEK counter. It therefore follows that the properties of the counter have an impact on what is

> **Expiry Point 3 Task Activations** TaskA TaskE **Event Settings** <none> **Offset** 20 ticks

**Expiry Point 4 Task Activations** TaskA TaskE **Event Settings** EventQ:TaskC EventQ:TaskE **Offset** 32 ticks

Delay=12 Delay=8

**Expiry Point 5 Task Activations** TaskB TaskF **Event Settings** EventP:TaskC **Offset** 40 ticks

FinalDelay=10

Final Expiry Point

one or more actions that must occur when it is processed where an action is

a statically defined set of expiry points. Each expiry point defines:

the activation of a task or the setting of an event. An offset in ticks from the start of the schedule table

defines the modulus of the schedule table.

possible to configure on the schedule table.

**7.3.2.1 Structure of a Schedule Table**

Delay=8 Delay=8

**Expiry Point 2 Task Activations** <none> **Event Settings** EventP:TaskC EventP:TaskD **Offset** 12 ticks

<span id="page-39-0"></span>**7.3 Schedule Tables**

interrupts are disabled.

<span id="page-39-2"></span>**7.3.2 Requirements**

**Expiry Point 1 Task Activations** TaskA TaskB **Event Settings** EventP:TaskC EventP:TaskD **Offset** 4 ticks

Initial Expiry Point

4

InitialOffset=4

<span id="page-39-1"></span>**7.3.1 Background & Rationale**

41 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00408]** ⌈The delay between adjacent expiry points shall be in the range OsCounterMinCycle .. OsCounterMaxAllowedValue of the underlying counter. ⌋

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

Simlarly, constraints apply to the delays between of adjacent expiry points and the

OsCounterMaxAllowedValue – place constraints on expiry point offsets.

42 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00002]** ⌈The Operating System module shall process each expiry point on a schedule table from the Initial Expiry Point to the Final Expiry Point in order of

**[SWS\_Os\_00007]** ⌈The Operating System module shall permit multiple schedule

**[SWS\_Os\_00409]** ⌈A schedule table of the Operating System module shall be driven

**[SWS\_Os\_00410]** ⌈The Operating System module shall be able to process at least

**[SWS\_Os\_00411]** ⌈The Operating System module shall make use of ticks so that

It is possible to activate a task and set (one or more unique) events for the same task at the same expiry point. The ordering of task activations and event settings performed from the expiry point could lead to different implementations exhibiting different behaviour (for example, activating a suspended task and then setting and event on the task would succeed but if the ordering was reversed then the event setting would fail). To prevent such non-determinism, it is necessary to enforce a

**[SWS\_Os\_00412]** ⌈The Operating System module shall process all task activations

A schedule table always has a defined state and the following figure illustrates the different states (for a non-synchronized schedule table) and the transitions between

one tick on the counter corresponds to one tick on the schedule table. ⌋ ( )

**7.3.2.3 Processing Schedule Tables**

increasing offset. ⌋ (SRS\_Os\_00098)

by exactly one counter. ⌋ ( )

tables to be processed concurrently. ⌋ (SRS\_Os\_00098)

one schedule table per counter at any given time. ⌋ ( )

strict ordering of actions on the expiry point.

them.

on an expiry point first and then set events. ⌋ ( )

SCHEDULETABLE\_NEXT

*"previous" schedule table ends*

**Figure 7.2: States of a schedule table**

If a schedule table is not active – this means that is not processed by the Operating System – the state is SCHEDULETABLE\_STOPPED. After starting a schedule tables enters the SCHEDULETABLE\_RUNNING state where the OS processes the expiry points. If the service to switch a schedule table is called a schedule table enters the the

A schedule table may or may not repeat after the final expiry point is processed. This

1. single-shot – the schedule table processes each expiry point in sequence and then stops at the end. This is useful for triggering a phased sequence of

2. repeating – the schedule table processes each expiry point in turn, After processing the final expiry point, it loops back to the initial expirt point. This is useful for building applications that perform repeated processing or system

A repeating schedule table means that each expiry point is repeated at a period

**[SWS\_Os\_00413]** ⌈The schedule table shall be configurable as either single-shot or

**[SWS\_Os\_00009]** ⌈If the schedule table is single-shot, the Operating System module shall stop the processing of the schedule table Final Delay ticks after the

SCHEDULETABLE\_NEXT state and waits until the "current" schedule table ends.

which need to synchronise processing to a driver source.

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

43 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

44 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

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

**EP1**

OS Counter

OS Counter

**EP1 EP2**

**0 1 2 3 4 5 6 7**

45 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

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

46 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00414]** ⌈When a schedule table switch is requested, the OS shall continue to process expiry points on the current schedule table. After the Final Expiry Point there will be a delay equivalent to Final Delay ticks before processing the switched-to schedule table. The initial expiry point will be processed after initial

The Operating System module provides the service GetScheduleTableStatus()

Schedule tables can be configured (see chapter 10) to start automatically during start of the Operating System module (like Tasks and Alarms in OSEK OS). OSEK OS defines a specific order: Autostart of Tasks is performed before autostart of alarms.

**[SWS\_Os\_00510]** ⌈The Operating System module shall perform the autostart of

schedule tables during startup after the autostart of Tasks and Alarms. ⌋ ( )

(see SWS\_Os\_00227) to query the state of a schedule table.

AUTOSAR OS extends this with schedule tables.

offset. ⌋ ( )

47 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

<span id="page-46-0"></span>**7.4 Schedule Table Synchronization** 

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

<span id="page-46-1"></span>**7.4.1 Background & Rationale**

Typical use-cases include:

management

source because

synchronization.

unique global time.

StopScheduleTable()

*"previous" ScheduleTable ends*

SCHEDULETABLE\_NEXT

48 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

StopScheduleTable()

schedule tables.

SCHEDULETABLE\_STOPPED

SCHEDULETABLE\_RUNNING\_AND \_SYNCHRONOUS

**Figure 7.4: States of an implicit synchronized schedule table**

2. explicit synchronization – the schedule table is driven by an Operating System counter which is **not** the counter with which synchronization is required. The Operating System provides additional functionality to keep schedule table processing driven by the Operating System counter synchronized with the synchronization counter. This is typically how synchronization with periodically broadcast global times works. The next figure shows the states of such

StartScheduleTableAbs()

NextScheduleTable()

StopScheduleTable()

SetScheduleTableAsync(*) OR ABS(CounterValue-GlobalValue)>PRECISION*

*"previous" ScheduleTable ends*

SCHEDULETABLE\_NEXT

*ABS(CounterValue-GlobalValue)<=PRECISION*

SCHEDULETABLE\_RUNNING

StartScheduleTableAbs() StartScheduleTableRel()

NextScheduleTable()

StopScheduleTable()

SCHEDULETABLE\_RUNNING\_AND \_SYNCHRONOUS

**Figure 7.5: States of an explicit synchronized schedule table (not all conditions for transitions are shown in the picture)**

**[SWS\_Os\_00013]** ⌈The Operating System module shall provide the ability to synchronize the processing of schedule table to known counter values. ⌋

The Operating System module does not need to provide any additional support for implicit synchronization of schedule tables. However, it is necessary to constrain configuration and runtime control of the schedule table so that ticks on the configured schedule table can be aligned with ticks on the counter. This requires the range of the schedule table to be identical to the range of the counter (the equality of tick resolution of each is guaranteed by the requirements on the schedule table / counter

49 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00429]** ⌈A schedule table of the Operating System module that is implicitly synchronized shall have a Duration equal to OsCounterMaxAllowedValue

StopScheduleTable()

<span id="page-48-0"></span>**7.4.2 Requirements**

**7.4.2.1 Implicit Synchronization**

+ 1 of its associated OSEK OS counter. ⌋ ( )

(SRS\_Os\_11002)

interaction):

StopScheduleTable()

StartScheduleTableSync()

SCHEDULETABLE\_STOPPED

SCHEDULETABLE\_WAITING

SyncScheduleTable()

50 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

To synchronize the processing of the schedule table it must be started at a known counter value. The implication of this is that a schedule table requiring implicit synchronization must only be started at an absolute counter value and cannot be

**[SWS\_Os\_00430]** ⌈The Operating System module shall prevent a schedule table

When the schedule table is started at an absolute counter value each expiry point will be processed when the counter equals the value specified in the service call plus expiry point's offset. The common use-case is to ensure that the offsets specified in the schedule table configuration correspond to absolute values of the underlying counter. This is achieved trivially using StartScheduleTableAbs(Tbl,0) as shown

**EP1 EP2 EP3**

**0 1 2 3 4 5 6 7 8 9 0 1 2 3 4**

**EP1**

OS Counter

that is implicitly synchronized from being started at a relative count value. ⌋ ( )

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

StartScheduleTableAbs(Tbl,0);

not an Operating System module's counter object.

**7.4.2.2 Explicit Synchonization**

Constraint1:

Constraint2:

STOPPED RUNNING AND SYNCHRONOUS

**EP1 EP2 EP3**

started at a relative count value.

below.

**[SWS\_Os\_00462]** ⌈A schedule table that is explicitly synchronized shall have

resolution as the drive counter associated with the schedule table. This means

a duration equal to the modulus of the synchronization counter. ⌋ ( )

**[SWS\_Os\_00463]** ⌈The synchronization counter shall have the same

that a tick on the schedule table has the same duration as a tick on the

Note that it is in the responsibility of the Operating System module user to verify that

The function of explicit synchronization is for the Operating System module to keep processing each expiry point at absolute value of the synchronization counter equal to the expiry point's offset. This means that explicit synchronization always assumes that the notional zero of the schedule table has to be synchronized with absolute

To achieve this, the Operating System module must be told the value of the synchronization counter by the user. As the modulus of the synchronization counter and the schedule table are identical, the Operating System module can use this information to calculate drift. The Operating System module then automatically adjusts the delay between specially configured expiry points, retarding them or

Asynchronous start: Start the schedule table at an arbitrary value of the

Synchronous start: Start the schedule table at absolute value zero of the

synchronization counter only after a synchronization count has been provided. This

Asynchronous start is provided by the existing absolute and relative schedule table start services. Both of these services set the point at which the initial expiry point is processed with respect to the driver counter not the synchronization counter. This allows the schedule table to start running before the value of the synchronization

advancing them as appropriate, to ensure that synchronization is maintained.

There are two options for starting an explicitly synchronized schedule table:

may mean waiting for first synchronization indefinitely.

Constraint3:

**7.4.2.2.1 Startup**

counter is known.

synchronization counter.

synchronization counter. ⌋ ( )

value zero on the synchronization counter.

Constraints 2 and 3 are satisfied by their system.

51 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

Synchronous start requires an additional service that starts the schedule table only after the Operating System module is told the value of the synchronization counter.

52 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

The Operating System module provides the service StartScheduleTableSynchron() (see SWS\_Os\_00201) to start an explicitly synchronized schedule table synchronously. The Initial Expiry Point will be processed after (Duration – Value) + Initial Offset ticks of the driver counter have elapsed where Value is the absolute value of the synchronization counter provided to the schedule

**[SWS\_Os\_00435]** ⌈If an explicitly synchronized schedule table was started synchronously, then the Operating System module shall guarantee that it has state

The Operating System module must be told the value of the synchronization counter. Since the schedule table duration is equal to the modulus of the synchronization counter, the Operating System module can use this to determine the drift between the current count value on the schedule table time and the synchronization count and

The Operating System module provides the service SyncScheduleTable() (see SWS\_Os\_00199) to provide the schedule table with a synchronization count and

A schedule table defaults to denying adjustment at all expiry points. Adjustment is allowed only when explicitly configured. The range of adjustment that the Operating System module can make at an adjustable expiry point is controlled by specifying:

OsScheduleTableMaxShorten : the maximum value that can be subtracted

OsScheduleTableMaxLengthen: the maximum value that can be added to the

The following figure illustrates the behaviour depending on

OsScheduleTableMaxShorten and OsScheduleTableMaxLengthen:

decide whether (or not) any action to achieve synchronization is required.

"waiting" when the call of service StartScheduleTableSynchron() returns. ⌋ ( )

**7.4.2.2.2 Providing a Synchronization Count**

**7.4.2.2.3 Specifying Synchronization Bounds**

from the expiry offset

expiry point offset

table.

start synchronization.

53 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**Figure 7.7: Adjustment of Exipry Points**

**[SWS\_Os\_00415]** ⌈An expiry point shall permit the configuration of a OsScheduleTableMaxShorten that defines the maximum number of ticks that can

**[SWS\_Os\_00416]** ⌈An expiry point shall permit the configuration of a OsScheduleTableMaxLengthen that defines the maximum number of ticks that can

When performing synchrioniszation it is important that the expiry points on the schedule table are processed according to the total ordering defined by their offsets. This means that the range of permitted values for OsScheduleTableMaxShorten and OsScheduleTableMaxLengthen must ensure that the next expiry point is not retarded into the past or advanced beyond more than one iteration of the schedule

be subtracted from expiry point offset. ⌋ ( )

be added to expiry point offset. ⌋ ( )

table.

54 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00418]** ⌈The Operating System module shall set the state of an explicitly synchronized schedule table to "running and synchronous" if the deviation is less than or equal to the configured OsScheduleTblExplicitPrecision threshold. ⌋ ( )

**[SWS\_Os\_00436]** ⌈The value of (Offset – OsScheduleTableMaxShorten ) of an expiry point shall be greater than (Offset + OsCounterMinCycle) of the pervious

**[SWS\_Os\_00559]** ⌈The value of OsScheduleTableMaxLengthen shall be smaller

**[SWS\_Os\_00437]** ⌈The value of (OsScheduleTableMaxLengthen + delay\_from\_previous\_EP) of an expiry point shall be less than the

Explicitly synchronized schedule tables allow the tolerance of some drift between the schedule table value and the synchronization counter value. This tolerance can be zero, indicating that the schedule table is not considered synchronized unless the

**[SWS\_Os\_00438]** ⌈A schedule table shall define a precision bound with a value in

The Operating System module uses the synchronization count to support (re-)synchronization of a schedule table at each expiry point by calculating an adjustment to the delay to the next expiry point. This provides faster resynchronization of the schedule table than doing the action on the final expiry point.

**[SWS\_Os\_00206]** ⌈When a new synchronization count is provided, the Operating System module shall calculate the current deviation between the explicitly

It is meaningless to try and synchronise an explicitly synchronized schedule table

**[SWS\_Os\_00417]** ⌈The Operating System module shall start to synchronise an explicitly synchronized schedule table after a synchronization count is provided AND

synchronized scheduled table and the synchronization count. ⌋ (SRS\_Os\_11002)

expiry point. ⌋ ( )

values are indentical..

the range 0 to duration. ⌋ ( )

**7.4.2.3 Performing Synchronization**

before a synchronization count is provided.

shall continue to adjust expiry points until synchronized. ⌋ ( )

than the duration of the schedule table. ⌋ ( )

OsCounterMaxAllowedValue of the underlying counter. ⌋ ( )

<span id="page-54-0"></span>55 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**Figure 7.8: Explict Schedule Table Synchronization**

**[SWS\_Os\_00419]** ⌈The Operating System module shall set the state of an explicitly synchronized schedule table to "running" if the deviation is greater than the

**[SWS\_Os\_00420]** ⌈IF the deviation is non-zero AND the next expiry point is adjustable AND the table is behind the sync counter (TableTicksAheadOfSyncCounter <= TableTicksBehindOfSyncCounter) THEN the OS shall set the next EP to expire delay - min(MaxShorten, Deviation) ticks from the

**[SWS\_Os\_00421]** ⌈IF the deviation is non-zero AND the next expiry point is adjustable AND the table is ahead of the sync counter (TableTicksAheadOfSyncCounter > TableTicksBehindOfSyncCounter) THEN the OS shall set the next EP to expire delay + min(MaxLengthen, Deviation) ticks from the

**[Figure 7.8:](#page-54-0)** shows explicit synchronization of a schedule table. It assumes the

configured OsScheduleTblExplicitPrecision threshold. ⌋ ( )

 EP1-3 have OsScheduleTableMaxLengthen=2 EP1-3 have OsScheduleTableMaxShorten =1

current expiry. ⌋ ( )

current expiry. ⌋ ( )

following:

56 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

The Operating System module provides the service SetScheduleTableAsync() (see SWS\_Os\_00422) to cancel synchronization being performed at adjustable

The Operating System module provides the service GetScheduleTableStatus() (see SWS\_Os\_00227) to query the state of a schedule table also with respect to

On processors that do not provide any memory protection hardware it may still be necessary to provide a "best effort with available resources" scheme for detectable classes of memory faults. Stack monitoring will identify where a task or ISR has exceeded a specified stack usage at context switch time. This may mean that there is considerable time between the system being in error and that fault being detected. Similarly, the error may have been cleared at the point the fault is notified (the stack

It is not usually sufficient to simply monitor the entire stack space for the system because it is not necessarily the Task/ISR that was executing that used more than stack space than required – it could be a lower priority object that was pre-empted.

Significant debugging time can be saved by letting the Operating System correctly

Note that for systems using a MPU and scalability class 3 or 4 a stack overflow may cause a memory exception before the stack monitoring is able to detect the fault.

**[SWS\_Os\_00067]** ⌈The Operating System module shall provide a stack monitoring

**[SWS\_Os\_00068]** ⌈If a stack fault is detected by stack monitoring AND no ProtectionHook() is configured, the Operating System module shall call the ShutdownOS() service with the status E\_OS\_STACKFAULT. ⌋ (SRS\_Os\_11003,

**[SWS\_Os\_00396]** ⌈If a stack fault is detected by stack monitoring AND a ProtectionHook() is configured the Operating System module shall call the

ProtectionHook() with the status E\_OS\_STACKFAULT. ⌋ ( )

which detects possible stack faults of Task(s)/Category 2 ISR(s). ⌋ (SRS\_Os\_11003)

may be less than the specified size when the context switch occurs).

expiry points on a schedule table.

<span id="page-55-0"></span>**7.5 Stack Monitoring Facilities**

identify the Task/Category 2 ISR in error.

<span id="page-55-2"></span>**7.5.2 Requirements**

SRS\_Os\_11013)

<span id="page-55-1"></span>**7.5.1 Background & Rationale**

synchronization.

57 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

An AUTOSAR OS must be capable of supporting a collection of Operating System objects (Tasks, ISRs, Alarms, Schedule tables, Counters) that form a cohesive

The Operating System module is responsible for scheduling the available processing resource between the OS-Applications that share the processor. If OS-Application(s) are used, all Tasks, ISRs, Counters, Alarms and Schedule tables must belong to an OS-Application. All objects which belong to the same OS-Application have access to each other. The right to access objects from other OS-Applications may be granted during configuration. An event is accessible if the task for which the event can be set is accessible. Access means that these Operating System objects are allowed as

(1) Trusted OS-Applications are allowed to run with monitoring or protection features disabled at runtime. They may have unrestricted access to memory, the Operating System module's API, and need not have their timing behaviour enforced at runtime. They are allowed to run in privileged mode when supported by the processor. The Operating System module assumes that trusted OS-Applications (and trusted functions) do not cause an memory related protection fault. If such a fault happens the system stability is likely

(2) Non-Trusted OS-Applications are not allowed to run with monitoring or protection features disabled at runtime. They have restricted access to memory, restricted access to the Operating System module's API and have their timing behaviour enforced at runtime. They are not allowed to run in

There are services offered by the AUTOSAR OS which give the caller information about the access rights and the membership of objects. These services are intended to be used in case of an inter-OS-Application call for checking access rights and

Note that Resource obejcts do not belong to any OS-Application, but access to them must be explicitely granted. (The same principle applies to spinlocks in Multi-Core

The running OS-Application is defined as the OS-Application to which the currently running Task or ISR belongs. In case of a hook routine the Task or ISR which caused

functional unit. This collection of objects is termed an *OS-Application*.

<span id="page-56-0"></span>**7.6 OS-Application**

<span id="page-56-1"></span>**7.6.1 Background & Rationale**

parameters to API services.

arguments.

systems)

There are two classes of OS-Application:

gone and a shutdown may be the only option.

privileged mode when supported by the processor.

It is assumed that the Operating System module itself is trusted.

the call of the hook routine defines the running OS-Application.

*Hook*

*Hook*

*Hook*

**TASK** - EVENTs (of the TASK) - One optional restart TASK

**ErrorHook\_<Appl>**

**ShutdownHook\_<Appl>**

**StartupHook\_<Appl>**

**ISR**

An OS-Application may acces OS objects of other OS-Application (e.g. starting an Alarm or setting an Event to anothers OS-Application Task) if their configuration allows this.

#itsISR 1 \*

#itsTask \*

#itsErrorHook 1 0..1

#itsStartupHook 1 0..1

#itsShutdownHook 1 0..1

1

58 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

{XOR}

«realize» «realize»

**non-trusted OS-Application constraints** {non-privileged mode}

**Figure 7.9: UML-model of OS-Application**

OS-Applications have a state which defines the scope of accessability of its Operating System objects from other OS-Applications. Each OS-Application is

 Active and accessible (APPLICATION\_ACCESSIBLE): Operating System objects may be accessed from other OS-Applications. This is the default state at startup. Currently in restart phase (APPLICATION\_RESTART). Operating System objects can not be accessed from other OS-Applications. State is valid until the OS-

System objects can not be accessed from other OS-Applications. State will not

Terminated and not accessible (APPLICATION\_TERMINATED): Operating

The following figure shows the states and the possible transitions:

**trusted OS-Application constraints** {privileged mode}

1

**OS-Application**

**class OS-Application Model**

**SCHEDULETABLE**

**ALARM**

**COUNTER**

#itsCounter \* 1

#itsAlarm \* 1

#itsSchedule

1

\*

**TRUSTED\_FUNCTION**

always in one of the following states:

Application calls AllowAccess().

change.

+itsProvidedServices

0..\*

59 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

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

<span id="page-58-0"></span>**7.6.2 Requirements**

each application).

and non-trusted OS-Applications. ⌋ ( )

Alarm or Schedule Table belongs.

to other (even non-trusted) OS-Applications. ⌋ ( )

*After StartOS and before StartupHooks()*

60 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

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

61 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

for example to satisfy some safety constraints.

**[SWS\_Os\_00504]** ⌈The Operating System module shall deny access to Operating System objects from other OS-Applications to an OS-Application which is not in state

<span id="page-60-2"></span>**[SWS\_Os\_00509]** ⌈If a service call is made on an Operating System object that is owned by another OS-Application without state APPLICATION\_ACCESSIBLE, then the

An example for [SWS\\_Os\\_00509](#page-60-2) is a call to ActivateTask() for a task in an OS-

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

<span id="page-60-0"></span>**7.7 Protection Facilities**

<span id="page-60-1"></span>**7.7.1 Memory Protection**

for memory protection.

the executable program.

same OS-Application.

**7.7.1.1 Background & Rationale**

Operating System module shall return E\_OS\_ACCESS. ⌋ ( )

of the same Task/Category 2 ISR.

monitoring

62 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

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

63 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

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

64 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

.

**[SWS\_Os\_00044]** ⌈If a memory access violation is detected, the Operating System module shall call the Protection Hook with status code E\_OS\_PROTECTION\_MEMORY. ⌋

A timing fault in a real-time system occurs when a task or interrupt misses its

AUTOSAR OS does not offer deadline monitoring for timing protection. Deadline monitoring is insufficient to correctly identify the Task/ISR causing a timing fault in an AUTOSAR system. When a deadline is violated this may be due to a timing fault introduced by an unrelated Task/ISR that interferes/blocks for too long. The fault in this case lies with the unrelated Task/ISR and this will propagate through the system until a Task/ISR misses its deadline. The Task/ISR that misses a deadline is therefore not necessarily the Task/ISR that has failed at runtime, it is simply the

If action is taken based on a missed deadline identified with deadline monitoring this would potentially use false evidence of error to terminate a correct OS-Application in favour of allowing an incorrect OS-Application to continue running. The problem is

TaskID Priority Execution Time Deadline (=Period)

Assuming that all tasks are ready to run at time zero, the following execution trace

best illustrated by example. Consider a system with the following configuration:

A High 1 5 B Medium 3 10 C Low 5 15

would be expected and all tasks would meet their respective deadlines.

(SRS\_Os\_11013)

<span id="page-63-0"></span>**7.7.2 Timing Protection**

deadline at runtime.

**7.7.2.1 Background & Rationale**

earliest point that a timing fault is detected.

> Task C has executed within specification. Task C misses its deadline 4 ticks into its execution with 1 tick of execution

65 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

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

66 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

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

> **Wait** OsTaskExecutionBudget reset

A task that waits on an event which is already set notionally transitions into the WAITING state

**Release** OsTaskTimeFrame started

WAITING

Successful activation of a task already in the READY state marks the start of a new OsTaskTimeFrame

**Preempt** OsTaskExecutionBudget stopped

RUNNING

READY

**Figure 7.12: Time protection interaction with the task state transition model**

1. Inter-arrival time enforcement on Category 2 ISRs can be used to protect an ECU from a "babbling idiot" source of interrupts (e.g. a CAN controller taking an interrupt each time a frame is received from another ECU on the network). 2. Timing protection only applies to Tasks or Category 2 ISRs. There is no protection for Category 1 ISRs. If timing protection error occurs during a category 1 ISR, consistency of the Operating System module can not be guaranteed. Therefore we discourage timing protection in systems with

3. Timing protection does not apply before the Operating System module is

4. In the case of trusted OS-Applications it is essential that all timing information is correct, otherwise the system may fail at run-time. For a non-trusted OS-Application, timing protection can be used to enforce timing boundaries

67 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00028]** ⌈In a non-trusted OS-Application, the Operating System module shall apply timing protection to every Task/Category 2 ISR of this non-trusted OS-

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

68 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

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

69 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

The implementation has to document such implementation specific behaviour (e.g.

**[SWS\_Os\_00474]** ⌈The Operating System module shall reset an ISR's OsIsrExecutionBudget when the ISR returns control to the OS or terminates. ⌋

**[SWS\_Os\_00470]** ⌈The Operating System module shall limit the inter-arrival time of

**[SWS\_Os\_00471]** ⌈The Operating System module shall measure the start of an OsIsrTimeFrame from the point at which it recognises the interrupt (i.e. in the

**[SWS\_Os\_00048]** ⌈If Category 2 interrupt occurs before the end of the OsIsrTimeFrame then the Operating System module shall not execute the user provided ISR AND shall call the ProtectionHook() with

**[SWS\_Os\_00033]** ⌈If a Task/Category 2 ISR holds an OSEK Resource and exceeds the Os[Task|Isr]ResourceLockBudget, the Operating System module shall call the ProtectionHook() with E\_OS\_PROTECTION\_LOCKED. ⌋ (SRS\_Os\_11008, SRS\_Os\_11013,

**[SWS\_Os\_00037]** ⌈If a Task/Category 2 ISR disables interrupts (via Suspend/Disable|All/OS|Interrupts()) and exceeds the configured Os[Task|Isr][All|OS]InterruptLockBudget, the Operating System module shall call the ProtectionHook() with E\_OS\_PROTECTION\_LOCKED. ⌋ (SRS\_Os\_11008,

Execution time enforcement requires hardware support, e.g. a timing enforcement interrupt. If an interrupt is used to implement the time enforcement, the priority of this

Depending on the real hardware support this could mean that DisableAllInterrupts and SuspendAllInterrupts disable not all interrupts (e.g. all interrupts except of the interrupt used for timing protection) or that the usage of Category 1 ISRs – which bypass the Operating System (and also the timing protection) – is limited somehow.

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

70 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00051]** ⌈If an invalid address (address is not writable by this OS-Application) is passed as an out-parameter to an Operating System service, the

As OS-Applications can interact with the Operating System module through services, it is essential that the service calls will not corrupt the Operating System module

There are a number of cases to consider with Service Protection: An OS-Application

(2) in the wrong context, e.g. calling ActivateTask() in the StartupHook().

undefined state, e.g. it terminates without a ReleaseResource() call

tries to execute ActivateTask() on a task it does not own.

protection requirements to be applied in each of these cases.

<span id="page-69-1"></span>**7.7.3.1 Invalid Object Parameter or Out of Range Value**

setting an alarm cycle time less than OsCounterMinCycle).

(3) or fails to make an API call that results in the OSEK OS being left in an

(4) that impacts on the behaviour of every other OS-Application in the system,

(5) to manipulate Operating System objects that belong to another OS-Application (to which it does not have the necessary permissions), e.g. an OS-Application

The OSEK OS already provides some service protection through the status codes returned from service calls and this will provide the basis for service protection. This means that service protection will only apply for the extended status of OSEK OS.

However, OSEK OS does not cover all the cases outlined above. The following sections describe – besides the mandatory extended status – the additional

The current OSEK OS' service calls already return E\_OS\_ID on invalid objects (i.e. objects not defined in the OIL file) and E\_OS\_VALUE for out of range values (e.g.

itself. Service Protection guards against such corruption at runtime.

(1) with an invalid handle or out of range value.

<span id="page-69-0"></span>**7.7.3 Service Protection**

**Background & Rationale**

e.g. ShutdownOS()

**7.7.3.1.1 Background & Rationale**

**7.7.3.1.2 Requirements**

makes an API call

71 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

GetApplicationID GetISRID

CheckISRMemoryAccess CheckTaskMemoryAccess CheckObjectAccess

Operating System module shall return the status code E\_OS\_ILLEGAL\_ADDRESS. ⌋

The current OSEK OS defines the valid calling context for service calls (see [\[15\]\)](#page-17-4), however protects against only a small set of these invalid calls, e.g. calling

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

(SRS\_Os\_11009, SRS\_Os\_11013)

**Service**

StartOS

**7.7.3.2.1 Background & Rationale**

TerminateTask() from a Category 2 ISR.

<span id="page-70-0"></span>**7.7.3.2 Service Calls Made from Wrong Context**

ActivateTask TerminateTask C ChainTask C Schedule C

GetResource ReleaseResource SetEvent ClearEvent C

WaitEvent C

SetRelAlarm SetAbsAlarm CancelAlarm

CallTrustedFunction

72 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00088]** ⌈If an OS-Application makes a service call from the wrong context AND is currently not inside a Category 1 ISR the Operating System module shall not

**Service**

E\_OS\_CALLEVEL" .

**7.7.3.2.2 Requirements**

<sup>2</sup> Only in case of self termination.

**Task** 

StartScheduleTableRel StartScheduleTableAbs StopScheduleTable NextScheduleTable StartScheduleTableSynchron SyncScheduleTable GetScheduleTableStatus SetScheduleTableAsync IncrementCounter GetCounterValue GetElapsedValue TerminateApplication

AllowAccess

ControlIdle

ReadPeripheral8 ReadPeripheral16 ReadPeripheral32 WritePeripheral8 WritePeripheral16 WritePeripheral32 ModifyPeripheral8 ModifyPeripheral16 ModifyPeripheral32 DisableInterruptSource EnableInterruptSource ClearPendingInterrupt

**Cat1 ISR**

CheckObjectOwnership

GetApplicationState

GetCurrentApplicationID

**Tab. 1: Allowed Calling Context for OS Service Calls**

<span id="page-71-0"></span>In the table above "C" indicates that validity is only "Checked in Extended status by

**Cat2 ISR**

**Error Hook**

2

**PreTask Hook**

**PostTask Hook**

**Startup Hook**

**Shutdown Hook**

**Alarm Callback**

**Protection Hook**

73 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

perform the requested action (the service call shall have no effect), and return E\_OS\_CALLEVEL or the "invalid value" of the service. ⌋ (SRS\_Os\_11009, SRS\_Os\_11013)

There are a number of situations where the behaviour of OSEK OS is undefined in extended status. This is unacceptable when protection is required as it would allow the Operating System module to be corrupted through its own service calls. The implementation of service protection for the Operating System module must therefore describe and implement a behaviour that does not jeopardise the integrity of the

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

74 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

The Operating System service calls available are restricted according to the calling context (see Section [7.7.3.2\)](#page-70-0). In a protected system, additional constraints need to be placed to prevent non-trusted OS-Applications executing API calls that can have a global effect on the system. Each level of restriction is a proper subset of the

**[SWS\_Os\_00368]** ⌈If a Category 2 ISR calls DisableAllInterupts() / SuspendAllInterrupts() / SuspendOSInterrupts() and ends (returns) without calling the corresponding EnableAllInterrupts() / ResumeAllInterrupts() / ResumeOSInterrupts(), the Operating System module shall perform the missing service and shall call the ErrorHook() (if configured) with the status

**[SWS\_Os\_00369]** ⌈If a Category 2 ISR calls GetResource() and ends (returns) without calling the corresponding ReleaseResource(), the Operating System module shall perform the ReleaseResource() call and shall call the ErrorHook() (if

**[SWS\_Os\_00071]** ⌈If the PostTaskHook() is configured, the Operating System

**Tasks/ISRs calls EnableAllInterrupts/ResumeAllInterrupts/ResumeOSInterrupts** 

**[SWS\_Os\_00092]** ⌈If EnableAllInterrupts() / ResumeAllInterrupts() / ResumeOSInterrupts() are called and no corresponding DisableAllInterupts() / SuspendAllInterrupts() / SuspendOSInterrupts() was done before, the Operating System module shall not perform this Operating System service. ⌋

**[SWS\_Os\_00093]** ⌈If interrupts are disabled/suspended by a Task/ISR/Hook and the Task/ISR/Hook calls any Operating System service (excluding the interrupt services) then the Operating System module shall ignore the service AND shall return E\_OS\_DISABLEDINT if the service returns a StatusType value. ⌋ (SRS\_Os\_11009,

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

75 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**Figure 7.13: API Restrictions**

**[SWS\_Os\_00054]** ⌈The Operating System module shall ignore calls to

Section [7.7.3.1](#page-69-1) stated that E\_OS\_ID is returned by OSEK OS service calls when the object is invalid. Under the protection scheme a service call can be invalid because the caller does not have valid permissions for the object (a new meaning for multi-

This is a similar case to an object not being accessible in OSEK OS (for example, when a task tries to get a resource which exists in the system but has not been

that correspond exactly with trusted and non-trusted OS-Applications.

**7.7.3.5 Service Calls on Objects in Different OS-Applications**

ShutdownOS() from non-trusted OS-Applications. ⌋ ( )

There are two defined integrity levels:

1. Trusted 2. Non-Trusted

**7.7.3.4.2 Requirements**

**7.7.3.5.1 Background**

OS-Application systems).

configured as used by the task).

76 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00058]** ⌈If supported by hardware, the Operating System module shall

execute non-trusted OS-Applications in non-privileged mode. ⌋ ( )

<span id="page-75-2"></span>**[SWS\_Os\_00056]** ⌈If an OS-object identifier is the parameter of an Operating System module's system service, and no sufficient access rights have been assigned to this OS-object at configuration time (Parameter Os[...]AccessingApplication) to the calling Task/Category 2 ISR, the Operating System module's system service

<span id="page-75-1"></span>**[SWS\_Os\_00449]** ⌈CheckTaskMemoryAccess and CheckIsrMemoryAccess check the memory access. Memory access checking is possible for all OS-Applications and

<span id="page-75-3"></span>**[SWS\_Os\_00450]** ⌈CheckObjectAccess checks the access rights for Operating System objects. Checking object access is possible for all OS-Applications and from

Where a processor supports privileged and non-privileged mode it is usually the case that certain registers, and the instructions to modify those registers, are inaccessible

On such hardware, executing the Operating System module in privileged mode and Tasks/ISRs in non-privileged mode protects the registers fundamental to Operating System module operation from inadvertent corruption by the objects executing in non-privileged mode. The Operating System module's services will need to execute in privileged mode as they will need to modify the registers that are protected outside

The Operating System module can use the control registers of the MPU, timer unit(s), interrupt controller, etc. and therefore it is necessary to protect those registers

shall return E\_OS\_ACCESS. ⌋ (SRS\_Os\_11001, SRS\_Os\_11010, SRS\_Os\_11013)

from all OS-Applications and does not need granted rights. ⌋ ( )

[SWS\\_Os\\_00449](#page-75-1) is an exception to [SWS\\_Os\\_00056.](#page-75-2)

[SWS\\_Os\\_00450](#page-75-3) is an exception to [SWS\\_Os\\_00056.](#page-75-2)

<span id="page-75-0"></span>**7.7.4 Protecting the Hardware used by the OS**

**7.7.4.1 Background & Rationale**

against non-trusted OS-Applications.

**7.7.4.2 Requirements**

outside the privileged mode.

this mode.

all OS-Applications and does not need granted rights. ⌋ ( )

**7.7.3.5.2 Requirements**

77 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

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

<span id="page-76-0"></span>**7.7.5 Providing »Trusted Functions«**

typically achieved by these operations:

from a non-trusted OS-Application.

environment, if the service can be called.

the memory region is part of the stack space.

**7.7.5.1 Background & Rationale**

**7.7.4.3 Implementation Notes**

carefully managed.

OS-Applications.

trusted services«.

78 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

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

See Section [7.7.](#page-60-0)

trusted code.

E\_OS\_SERVICEID. ⌋ ( )

from trusted OS-Applications. ⌋ ( )

<span id="page-77-0"></span>**7.8 Protection Error Handling**

<span id="page-77-1"></span>**7.8.1 Background & Rationale**

1. do nothing

79 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00211]** ⌈The Operating System module shall execute the ProtectionHook() with the same permissions as the Operating System module. ⌋ (

2. forcibly terminate the faulty Task/Category 2 ISR

a. without restart of the OS-Application b. with restart of the OS-Application

4. shutdown the Operating System module.

also disabled, preventing subsequent interrupts.

Notes regarding the return value PRO\_IGNORE

successful and possible).

activates B and returns E\_OK.

<span id="page-78-0"></span>**7.8.2 Requirements**

)

defined.

3. forcibly terminate all tasks and ISRs in the faulty OS-Application

Requirements [SWS\\_Os\\_00243](#page-79-0) and [SWS\\_Os\\_00244](#page-79-1) define the order of the default reaction if no faulty Task/Category 2 ISR or OS-Application can be found, e.g. in the system specific hook routines. Also OS-Applications are only mandatory in Scalability Classes 3 and 4, therefore in other Scalability Classes OS-Applications need not be

Note that forcibly terminating interrupts is handled differently in "forcibly terminate the faulty ISR" and "forcibly terminate the OS-Application". If a faulty ISR is forcibly terminated, the current invocation of the ISR is terminated. A subsequent invocation is allowed. If the OS-Application is forcibly terminated, then the interrupt source is

ignored. The PRO\_IGNORE is only allowed in specific situations (currently: arrival rate errors). After the error is detected (e.g. as specified in SWS\_Os\_00466 or SWS\_Os\_00467) the protection hook is called. If the hook returns with PRO\_IGNORE the OS does continue its normal operation. If a service call was the root cause of the violation (e.g. an ActivateTask()) and protection hook returns PRO\_IGNORE the service call shall continue its operation (e.g. to activate a Task) and return E\_OK (if

Example 1: A task calls ActivateTask(B) and causes a arrival rate violation. The activation is not performed (SWS\_Os\_00466) and protection hook is called. When returning PRO\_IGNORE the OS continues and the ActivateTask() service

Example 2: A task A calls SetEvent() for task B (which currently waits for the event). The OS detects (SWS\_Os\_00467) an arrival rate violation and performs a call of the protection hook. When the call returns with PRO\_IGNORE, the SetEvent() service continues and sets the event. Task B changes to READY state and a rescheduling might happen. The SetEvent() service call will return E\_OK to task A.

The meaning of "do nothing" (PRO\_IGNORE) means that the error reaction is

80 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

The reason for this case is that the Task which is supervised is not necessary active (and can not be e.g. terminated) and it

**[SWS\_Os\_00107]** ⌈If no ProtectionHook() is configured and a protection error

**[SWS\_Os\_00106]** ⌈If the ProtectionHook() returns PRO\_IGNORE and was called with E\_OS\_PROTECTION\_ARRIVAL the Operating System module shall return control

**[SWS\_Os\_00553]** ⌈If the ProtectionHook() returns PRO\_TERMINATETASKISR the Operating System module shall forcibly terminate the faulty Task/Category 2 ISR. ⌋ (

**[SWS\_Os\_00554]** ⌈If the ProtectionHook() returns PRO\_TERMINATEAPPL the Operating System module shall forcibly terminate the faulty OS-Application. ⌋ ( )

**[SWS\_Os\_00555]** ⌈If the ProtectionHook() returns PRO\_TERMINATEAPPL\_RESTART the Operating System module shall forcibly terminate the faulty OS-Application and

**[SWS\_Os\_00556]** ⌈If the ProtectionHook() returns PRO\_SHUTDOWN the Operating

**[SWS\_Os\_00506]** ⌈If the ProtectionHook() is called with E\_OS\_PROTECTION\_ARRIVAL the only valid return values are PRO\_IGNORE or

**[SWS\_Os\_00475]** ⌈If the ProtectionHook() returns PRO\_IGNORE and the ProtectionHook() was not called with E\_OS\_PROTECTION\_ARRIVAL then the

<span id="page-79-0"></span>**[SWS\_Os\_00243]** ⌈If the ProtectionHook() returns PRO\_TERMINATETASKISR and no Task or ISR can be associated with the error, the running OS-Application is forcibly terminated by the Operating System module. If even no OS-Application can

<span id="page-79-1"></span>**[SWS\_Os\_00244]** ⌈If the ProtectionHook() returns PRO\_TERMINATEAPPL or PRO\_TERMINATEAPPL\_RESTART and no OS-Application can be assigned,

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

 3

81 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

<span id="page-80-1"></span>**[SWS\_Os\_00108]** ⌈If the Operating System module forcibly terminates a task, it terminates the task, releases all allocated OSEK resources and calls EnableAllInterrupts()/ ResumeOSInterrupts() / ResumeAllInterrupts() if the Task called DisableAllInterrupts() / SuspendOSInterrupts() / SuspendAllInterrupts() before without the corresponding EnableAllInterrupts()/ ResumeOSInterrupts() / ResumeAllInterrupts() call.

<span id="page-80-2"></span>**[SWS\_Os\_00109]** ⌈If the Operating System module forcibly terminates an interrupt service routine, it clears the interrupt request, aborts the interrupt service routine (The interrupt source stays in the current state.) and releases all OSEK resources the interrupt service routine has allocated and calls EnableAllInterrupts() / ResumeOSInterrupts() / ResumeAllInterrupts() if the interrupt called DisableAllInterrupts() / SuspendOSInterrupts() / SuspendAllInterrupts() before without the corresponding EnableAllInterrupts()/ ResumeOSInterrupts() / ResumeAllInterrupts() call.

**[SWS\_Os\_00110]** ⌈If the Operating System module shall forcibly terminates an OS-

o disable interrupt sources of Category 2 ISRs belonging to the OS-Application⌋

**[SWS\_Os\_00111]** ⌈When the Operating System module restarts an OS-Application,

This chapter specifies some extensions that allow to use an AUTOSAR system on Multi-Core micro-processors. It describes the main philosophy as well as additional extensions to the existing OS functionality regarding Multi-Core. The following

chapter contains a specification of a new mechanism within the OS called IOC (Inter

OS-Application Communicator) that supports the communication between OS-

o forcibly terminate all Tasks/ISRs of the OS-Application AND

o cancel all alarms of the OS-Application AND o stop schedule tables of the OS-Application AND

it shall activate the configured OsRestartTask. ⌋ ( )

<span id="page-80-0"></span>**7.9 Operating System for Multi-Core**

Applications located on the same or on different cores

⌋ (SRS\_Os\_11014)

⌋ (SRS\_Os\_11014)

Application, it:shall

(SRS\_Os\_11014)

. A low priority TASK

82 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

This also applies to TASKs with the same priority, bound to different cores. It also means that non-preemptive tasks cannot be

**Figure 2: Priorities are assigned to TASKS. The cores schedule independently from each other. The TASKS T2, T3 and T5 are executed in true parallelism. TASKs with the same priority on the same core will be executed in order of activation; TASKs with the same priority on different cores may not be executed in the order of activation, since the cores schedule independent from each other.**

The OS can be entered on each core in parallel. This optimizes scalability towards multiple cores. The cores schedule independently. This implies that the schedule on

on one core may run in parallel with a high priority TASK on another core.

one core does not consider the scheduling on the other cores<sup>4</sup>

preempted on the core they are running, but tasks on other cores can run in parallel.

The existing AUTOSAR-OS is based on the OSEK/VDX Operating system which is widely used in the automotive industry. The AUTOSAR Multi-Core OS is derived from

The Multi-Core OS in AUTOSAR is not a virtual ECU concept, instead it shall be understood as an OS that shares the same configuration and most of the code, but

Sometimes it can be beneficial to spend some more ROM/Flash, e.g. to use a local

configuration that contains the relevant information for all cores. This implies, that IDs

(e.g. TASKID, RESOURCEID, …) are unique across cores. Every ID shall refer exactly to one entity independent from the core on which the entity is accessed. This

applies also to objects that cannot be shared between cores. ⌋ (SRS\_Os\_80008)

The priority of the TASKs drives the scheduling. Since multiple cores run truly

To reduce the memory footprint all cores should use the same code base.

**[SWS\_Os\_00567]** ⌈The generated part of the OS is derived from a single

ROM, and "double" parts of the code to get faster ROM/Flash access.

<span id="page-81-0"></span>**7.9.1 Background & Rationale**

operates on different data structures for each core.

parallel, several TASKs can execute at the same time.

the existing AUTOSAR OS.

**7.9.1.1 Requirements**

<span id="page-81-1"></span>**7.9.2 Scheduling**

 4

83 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00572]** ⌈ISR balancing (if supported by the HW) shall be switched off at

TASKs and ISRs cannot dynamically change cores by means of the scheduling

**[SWS\_Os\_00568]** ⌈Implementations shall be able to independently execute a TASK

**[SWS\_Os\_00569]** ⌈The scheduling strategy as defined in AUTOSAR OS shall apply for each individual core in a Multi-Core system, for the TASKs and ISR assigned to

In this release of the AUTOSAR standard OS-Applications shall be the LEs. Because

obligatory in AUTOSAR R4.0 for Multi-Core systems. BSW modules are not allowed to ignore OS-Applications, even if they do not use any protection mechanisms. This

or an ISR on each started AUTOSAR OS core in parallel. ⌋ (SRS\_Os\_80001)

A locatable entity is an entity that has to be located entirely on one core. The

every TASK has to run on some core, the usage of OS-Applications becomes

As is stated in the AUTOSAR Specification of the Operating System, if OS-

On single-core systems OS-Applications are available only for SC3 and SC4

of extended mode. In Multi-core systems OS-Applications are always available independend of memory protection and on SC1 standard mode shall be possible.

**[SWS\_Os\_00570]** ⌈All TASKs that are assigned to the same OS-Application shall

**[SWS\_Os\_00571]** ⌈All ISRs that are assigned to the same OS-Application shall

Applications are used, all Tasks, ISR etc. must belong to an OS-Application. This implies, that no AUTOSAR software exists outside of an OS-Application in Multi-Core

because the mechanism is used to support memory protection and implies the usage

assignment of LEs to cores is defined at configuration time

execute on the same core. ⌋ (SRS\_Os\_80003, SRS\_Os\_80005)

execute on the same core. ⌋ (SRS\_Os\_80003, SRS\_Os\_80005)

boot time by the OS. ⌋ (SRS\_Os\_80005, SRS\_Os\_80006)

algorithm.

systems.

**7.9.3.1 Requirements**

**7.9.2.1 Requirements**

the core. ⌋ (SRS\_Os\_80001, SRS\_Os\_80013)

<span id="page-82-0"></span>**7.9.3 Locatable entities (LE)**

(OsApplicationCoreRef).

is independent from the SC class.

84 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00764]** ⌈The OS module shall support OS-Applications in case of Multi-

**[SWS\_Os\_00763]** ⌈In an SC1 system standard mode shall be possible. ⌋ ( )

within the OS-Application container. ⌋ (SRS\_Os\_80003, SRS\_Os\_80005)

remain in halt state until they are activated by the software.

master-slave behavior on such systems by software.

whereas a slave core requires activation by software.

**[SWS\_Os\_00573]** ⌈The binding of OS-Applications to cores shall be configured

A new configuration item: OsApplicationCoreRef within the OS-Application container shall be used to define the core to which the OS-Application is bound. The OS generator will map the configuration parameter "CORE" to a certain core, so that all OS-Applications with the same configuration parameter reside on the same core.

The way cores are started depends heavily on the hardware. Typically the hardware only starts one core, referred as the master core, while the other cores (slaves)

In contrast to such a master-slave system other boot concepts with cores that start independently from each other are conceivable. However it is possible to emulate

The AUTOSAR Multi-Core OS specification requires a system with master-slave start-up behavior, either supported directly by the hardware or emulated in software.

In Multi-Core configurations, each slave core that is used by AUTOSAR must be activated before StartOS is entered on the core. Depending on the hardware, it may be possible to only activate a subset of the available cores from the master. The slave cores might activate additional cores before calling StartOS. All cores that belong to the AUTOSAR system have to be activated by the designated AUTOSAR API function. Additionally, the StartOS function has to be called on all these cores.

If a core is activated it executes some HW and compiler specific operations, before the "main" function is called. In case the same "main" function is executed on each core, the cores have to be differentiated by their specific core Id within the

The master core is defined to be the core that requires no software activation,

Core also for SC1 and SC2. ⌋ ( )

<span id="page-83-0"></span>**7.9.4 Multi-Core start-up concept**

function.

Example:

*[…]*

*{*

*{*

*void main ()*

*StatusType rv;*

*switch (GetCoreID())*

85 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

<span id="page-84-0"></span>**Figure 3: This figure shows an example of an initialization process with 4 cores.** 

StartOS synchronizes all cores twice. The first synchronization point is located before the StartupHooks are executed, the second after the OS-Application specific StartupHooks have finished and before the scheduler is started. The exact point where the second synchronization occurs depends on the implementation, but it shall be before the scheduling is started. This release of the AUTOSAR specification does not support timeouts during the synchronization phase. Cores that are activated with StartCore but do not call StartOS may cause the system to hang. It is in the

As shown in [Figure 3,](#page-84-0) the StartUpHook is called on every core right after the first synchronization. However, there is only one StartUpHook in the system. If, for example, core-individual functionality must be executed during StartupHook the GetCoreID function can be used to discriminate the individual cores. After the global

Applications . Since OS-Applications are bound to cores the OS-Application specific

StartUpHook has finished each core performs the StartUpHooks of its OS-

StartUpHooks are executed only on the core to which the corresponding OS-

 *case OS\_CORE\_ID\_MASTER:*

 *case OS\_CORE\_ID\_0:*

 *StartOS(DONOTCARE);*

 *StartOS(DONOTCARE);*

Application is bound.

 *StartCore(OS\_CORE\_ID\_0, &rv); StartOS(OSDEFAULTAPPMODE);*

 *StartCore(OS\_CORE\_ID\_1, &rv);*

responsibility of the integrator to avoid such behavior.

 *[…]*

 *[…]*

*} }*

 *break;*

 *break; otherwise:*

86 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00574]** ⌈The master core shall be able to activate cores. ⌋ (SRS\_Os\_80006,

**[SWS\_Os\_00575]** ⌈Any slave core shall be able to activate cores. ⌋ (SRS\_Os\_80006,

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

CoreIdType, specifying the core that shall be started. StartCore can be called

cores of a µC, however. The maximum number of controlled cores shall be

control. The StartCore function takes a scalar value parameter of type

immediately after the first synchronisation point. ⌋ (SRS\_Os\_80006)

the global StartupHook is called. ⌋ (SRS\_Os\_80001, SRS\_Os\_80006)

**7.9.4.1 Requirements**

SRS\_Os\_80026, SRS\_Os\_80027)

SRS\_Os\_80026, SRS\_Os\_80027)

(SRS\_Os\_80006)

(SRS\_Os\_80006)

⌋ (SRS\_Os\_80006, SRS\_Os\_80008)

<span id="page-85-0"></span>**7.9.5 Cores under control of the AUTOSAR OS**

configured within the "OsOS" section of the configuration.

87 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

StartNonAutosarCore that can be used to start cores, which are not controlled by

**[SWS\_Os\_00585]** ⌈It shall be possible to activate cores that are not controlled by the

AUTOSAR OS before and after calling StartOS. ⌋ (SRS\_Os\_80006, SRS\_Os\_80026,

more than once on the master core and also on slave cores. Each core can only be

The StartOS function shall be called on all cores that have been activated by

Cores that belong to the AUTOSAR system shall be started by the designated

**[SWS\_Os\_00583]** ⌈The number of cores that can be controlled by the AUTOSAR

A new configuration item (OsNumberOfCores) within the "**OsOS**" container is used to specify the maximum number of cores that are controlled by the AUTOSAR OS. If no value for (OsNumberOfCores) has been specified the number of cores shall be

The function StartNonAutosarCore can be used both before and after StartOS. It is provided to activate cores that are controlled by another OS or no OS at all, AUTOSAR functions shall not be called on these cores, otherwise the behavior is

<span id="page-86-0"></span>**7.9.6 Cores which are not controlled by the AUTOSAR OS**

**[SWS\_Os\_00584]** ⌈The AUTOSAR OS shall provide a function called

the AUTOSAR OS. ⌋ (SRS\_Os\_80006, SRS\_Os\_80026, SRS\_Os\_80027)

StartCore. It is not allowed to call StartCore from a core that has already called

started once, however. For example:

*StartCore(OS\_CORE\_ID\_1, &rv1); StartCore(OS\_CORE\_ID\_2, &rv2);*

*if (rv1 != E\_OK) || (rv2 != E\_OK)*

*StartusType rv1, rv2;*

*EnterPanicMode();*

**7.9.5.1 Requirements**

OS shall be configured offline.

one. ⌋ (SRS\_Os\_80001, SRS\_Os\_80011)

StartOS.

unspecified.

SRS\_Os\_80027)

**7.9.6.1 Requirements**

*StartOS(OSDEFAULTAPPMODE);*

AUTOSAR OS API service StartCore.

88 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**Figure 4: Example of a shutdown procedure.**

**[SWS\_Os\_00586]** ⌈During the shutdown, the OS-Application specific

Application is bound. ⌋ (SRS\_Os\_80007)

synchronized. ⌋ (SRS\_Os\_80007)

ShutdownHook shall be called on the core on which the corresponding OS-

**[SWS\_Os\_00587]** ⌈Before calling the global ShutdownHook, all cores shall be

<span id="page-87-0"></span>**7.9.7 Multi-Core shutdown concept**

existing API function ShutdownOS().

the ECU state manager).

all cores in parallel.

**7.9.7.1 Synchronized shutdown concept**

AUTOSAR supports two shutdown concepts, the synchronized shutdown and the individual shutdown concept. While the synchronized shutdown is triggered by the new API function ShutdownAllCores(), the individual shutdown is invoked by the

If a TASK with the proper rights calls "ShutdownAllCores", a signal is sent to all other cores to induce the shutdown procedure. Once the shutdown procedure has started on a core, interrupts and TASKs are not further processed, and no scheduling will take place, therefore it makes no sense to activate any TASK, however no error will be generated. It is in the responsibility of the application developer/system

integrator to make sure that any preparations for shutdown on application and basic software level are completed before calling "ShutdownAllCores". (e.g. by means of

During the shutdown procedure every core executes its OS-Application specific ShutdownHook functions, followed by a synchronization point. After all cores have reached the synchronization point the global ShutdownHook function is executed by

89 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

DisableAllInterrupts Unchanged Works only on the same core

ControlIdle Unchanged Is allowed to be called from

**[SWS\_Os\_00588]** ⌈The global ShutdownHook shall be called on all cores. ⌋

If a TASK calls ShutdownOS the OS will be shut down on the core on which ShutdownOS has been called. Every core shall be able to invoke ShutdownOS. Similar to StartOS this function will shutdown the individual core. To shutdown the whole ECU ShutdownOS has to be called on every core. The function will not return.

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

ActivateTask Extended Cross core use shall be

CancelAlarm Extended Cross core use shall be

ChainTask Extended Cross core use shall be

AllowAccess Unchanged Works only on the same core CallTrustedFunction Adapted Function must be bound to the

(SRS\_Os\_80007)

**7.9.7.2 Individual shutdown concept**

**7.9.7.3 Shutdown in case of fatal internal errors** 

<span id="page-88-0"></span>**7.9.8 OS service functionality (overview)**

special Multi-Core functionality.

CheckISRMemoryAccess Unchanged CheckObjectAccess Unchanged CheckObjectOwnership Unchanged CheckTASKMemoryAccess Unchanged ClearEvent Unchanged

management will not use it).

shall be shut down. ⌋ ( )

unchanged.

values:

supported

supported

supported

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

spinlocks. Cross core use

shall be supported.

90 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

EnableAllInterrupts Unchanged Works only on the same core

GetAlarm Extended Cross core use shall be

GetAlarmBase Extended Cross core use shall be

GetApplicationState Extended Cross core use shall be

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

TryToGetSpinlock New Try to occupy a spinlock

SuspendAllInterrupts Unchanged Works only on the same core SuspendOSInterrupts Unchanged Works only on the same core

GetResource Adapted Nestable with spinlocks GetScheduleTableStatus Extended Cross core use shall be

GetSpinlock New Occupy a spinlock

GetCoreID New ID of the current core GetCounterValue Adapted Cross core is not allowed. GetElapsedValue Adapted Cross core is not allowed.

GetActiveApplicationMode Unchanged

GetApplicationID Unchanged

GetEvent Unchanged GetISRID Unchanged

NextScheduleTable Unchanged

SetScheduleTableAsync Unchanged

StartScheduleTableSynchron Unchanged

SyncScheduleTable Unchanged

spinlocks

91 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00590]** ⌈The OS service "DisableAllInterrupts" shall only affect

WaitEvent Adapted Check for unreleased

**Task** 

ShutdownAllCores

TASK or indicates that no TASK is running. On Multi-Core systems it

on the other cores. Running ISRs on other cores continue executing.

1. indicates that no TASK is running on the core or, 2. returns the ID of the interrupted TASK on the core.

GetNumberOfActivatedCores

GetSpinlock ReleaseSpinlock TryToGetSpinlock

StartNonAutosarCore

core operation. ⌋ (SRS\_Os\_80013)

<span id="page-90-1"></span>**7.9.10 Interrupt disabling**

**7.9.10.1Requirements**

the core on which it is called. ⌋ (SRS\_Os\_80013)

<span id="page-90-0"></span>**7.9.9 GetTaskID**

**Service**

StartCore

**Tab. 2: gives an overview of changes to the OS Service Calles**

**Cat1 ISR**

GetCoreID

**Tab. 3: Allowed Calling Context for OS Service Calls**

**[SWS\_Os\_00589]** ⌈All functions that are not allowed to operate cross core shall return E\_OS\_CORE in extended status if called with parameters that require a cross

GetTaskID can be called both from TASK and ISR2 level. When called from an interrupt routine, on Single-Core systems, GetTaskID returns either the interrupted

Note: All types of interrupts can only be disabled on the local core. This implies that the interrupt flags on other cores remain in their current state. Scheduling continues

**Cat2 ISR**

**Error Hook**

**PreTask Hook**

**PostTask Hook**

**Startup Hook**

**Shutdown Hook**

**Alarm Callback**

**Protection Hook**

92 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

scheduling decision is necessary on that core. If the core has not been activated, an

**[SWS\_Os\_00591]** ⌈The OS service "EnableAllInterrupts" shall only affect the

**[SWS\_Os\_00592]** ⌈The OS service "SuspendAllInterrupts" shall only affect

**[SWS\_Os\_00593]** ⌈The OS service "ResumeAllInterrupts" shall only affect

**[SWS\_Os\_00594]** ⌈The OS service "SuspendOSInterrupts" shall only affect the

**[SWS\_Os\_00595]** ⌈The OS service "ResumeOSInterrupts" shall only affect the

TASK activation shall be extended to work across cores. This document will not specify any implementation details. This functions timing behavior can be slower when working across cores. If a TASK has to be activated on another core, a scheduling decision is necessary on that core. If the core has not been started an

**[SWS\_Os\_00596]** ⌈It shall be possible to activate a TASK that is part of an OS-

**[SWS\_Os\_00598]** ⌈The call of ActivateTask across cores shall behave

synchronously, i.e. a call returns after the task has been activated or an error has been detected. It shall not be possible to continue execution on the calling core before ActivateTask is accomplished on the remote core. ⌋ (SRS\_Os\_80015)

**[SWS\_Os\_00599]** ⌈In case of an error when calling ActivateTask across cores, the error handler shall be called on the core on which ActivateTask was originally

TASK chaining shall be extended to work across cores. This document will not specify any implementation details. This function's timing behavior can be slower when working across cores. If a TASK has to be activated on another core, a

Application located on another core, as long as the assigned access rights allow it. ⌋

core on which it is called. ⌋ (SRS\_Os\_80013)

the core on which it is called. ⌋ (SRS\_Os\_80013)

the core on which it is called. ⌋ (SRS\_Os\_80013)

core on which it is called. ⌋ (SRS\_Os\_80013)

core on which it is called. ⌋ (SRS\_Os\_80013)

<span id="page-91-0"></span>**7.9.11 TASK activation**

error is generated.

**7.9.11.1Requirements**

(SRS\_Os\_80001, SRS\_Os\_80015)

<span id="page-91-1"></span>called. ⌋ (SRS\_Os\_80015) **7.9.12 TASK Chaining**

error is generated.

to the

93 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

This is the application mode of the Operating System and shall not be confused by other application modes defined in the

**7.9.12.1Requirements**

(SRS\_Os\_80001, SRS\_Os\_80015)

**7.9.13.1Requirements**

<span id="page-92-1"></span>**7.9.14 Activating additional cores**

ScheduleTables) the OS automatically starts.

<span id="page-92-0"></span>**7.9.13EVENT setting**

(SRS\_Os\_80016)

(SRS\_Os\_80016)

<span id="page-92-2"></span>**7.9.15Start of the OS**

AUTOSAR mode management.

[7.9.5](#page-85-0)

 5

**[SWS\_Os\_00600]** ⌈It shall be possible to chain a TASK that is part of an OS-

Application located on another core, as long as the assigned access rights allow it. ⌋

SetEvent shall be extended to work across cores. This document will not specify any implementation details. This function's timing behavior can be slower when working across cores. If the core has not been activated, an error is generated.

**[SWS\_Os\_00602]** ⌈It shall be possible to set an EVENT that is part of an OS-

not be possible to continue execution on the calling core before SetEvent is

**[SWS\_Os\_00605]** ⌈In case of an error when calling SetEvent across cores, the error handler shall be called on the core on which SetEvent was originally called. ⌋

The mechanism by which additional cores can be activated as described in section

It is necessary to extend the functionality of StartOS. This is because StartOS is

application mode defines which of the configured (startup) objects (Tasks, Alarms,

On a Multi-Core system all cores shall run in the same application mode. If StartOS is called with the Appmode DONOTCARE, the AppMode of the other cores is used. At

called once on each core. The user provides the so called application mode<sup>5</sup>

Operating System through the call parameter of StartOS(AppMode).The

least one core has to define an AppMode other than DONOTCARE.

accomplished on the remote core. ⌋ (SRS\_Os\_80016)

Application located on another core, as long as the assigned access rights allow it. ⌋

**[SWS\_Os\_00604]** ⌈The call of SetEvent across cores shall behave synchronously, i.e. a call returns after the Event has been set or an error has been detected. It shall

94 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

If the application mode is the same on all cores, StartOS will proceed its

**[SWS\_Os\_00606]** ⌈The AUTOSAR specification does not support the activation of AUTOSAR cores after calling StartOS on that core. If StartCore is called after StartOS it shall return with E\_OS\_ACCESS in extended status. ⌋ (SRS\_Os\_80001)

**[SWS\_Os\_00607]** ⌈StartOS shall start the OS on the core on which it is called. ⌋

**[SWS\_Os\_00608]** ⌈If more than one core calls StartOS with an AppMode other than "DONOTCARE", the AppModes shall be the same. StartOS shall check this at the first synchronisation point. In case of violation, StartOS shall not start the scheduling, shall not call any StartupHooks, and shall enter an endless loop on

**[SWS\_Os\_00609]** ⌈If StartOS is called with the AppMode "DONOTCARE" the

**[SWS\_Os\_00610]** ⌈At least one core shall define an AppMode other than

**[SWS\_Os\_00611]** ⌈If the IOC is configured, StartOS shall initialize the data

If TerminateTask (or ChainTask) is called while the calling TASK holds a

**[SWS\_Os\_00612]** ⌈In extended status TerminateTask / ChainTask shall

return with an error (E\_OS\_SPINLOCK), which can be evaluated in the application. ⌋

The termination of TASKs requires an additional check: It is not allowed to terminate a TASK while a spinlock is occupied. If TerminateTask / ChainTask is called with

application mode of the other core(s) (differing from "DONOTCARE") shall be used. ⌋

task. More details can be found in chapter [7.9.4.](#page-83-0)

**7.9.15.1Requirements**

(SRS\_Os\_80006, SRS\_Os\_80013)

every core. ⌋ (SRS\_Os\_80006)

"DONOTCARE". ⌋ (SRS\_Os\_80006)

<span id="page-93-0"></span>**7.9.16 TASK termination**

structures of the IOC. ⌋ (SRS\_Os\_80020)

an occupied spinlock an error is returned.

spinlock, the behavior is undefined in standard status.

**7.9.16.1Requirements**

(SRS\_Os\_80006)

(SRS\_Os\_80021)

95 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00617]** ⌈ShutdownOS shall shutdown the core on which it was called. ⌋

**[SWS\_Os\_00613]** ⌈Spinlocks occupied by TASKS that are terminated in response to a protection hook shall be automatically released. This applies also to the case in

Similar to TASKs an OS-Application cannot be terminated while any of its TASKs occupy a spinlock. In such cases, the lock is automatically released. To avoid an

It might be possible that TerminateApplication(A) is called in parallel from different cores. The implementation has to support such a call pattern by executing the first arriving call of TerminateApplication(A)and ignoring any subsequent

**[SWS\_Os\_00614]** ⌈TerminateApplication shall check if any of the TASKs in theOS-Application have occupied a spinlock. If so, the spinlocks shall be released. ⌋

**[SWS\_Os\_00615]** ⌈If TerminateApplication(A) is called in parallel from different cores, the OsApplication "A" is terminated by the first call, any subsequent calls will return with 'E\_OK' in standard and extended status without doing anything,

Every core shall be able to invoke shutdown by using the ShutdownOS function. By

The OS service ShutdownOS is not used by the AUTOSAR mode management in AUTOSAR R4.0. The function is offered for users that run the OS on cores without

**[SWS\_Os\_00616]** ⌈ShutdownOS shall be callable from each core running an

calling ShutdownOS only the calling core will enter the shutdown procedure.

If the user wants to shutdown all cores (more or less in parallel)

ShutdownOS and ShutdownAllCores will not return.

which an OS-Application is terminated. ⌋ (SRS\_Os\_80021)

avalanche of error handling, no calls to the ErrorHook are made.

<span id="page-94-0"></span>**7.9.17 Termination of OS-Applications**

calls until the termination is completed.

until the termination is completed. ⌋ (SRS\_Os\_80021)

**7.9.17.1Requirements**

<span id="page-94-1"></span>**7.9.18Shutdown of the OS**

ShutdownAllCores shall be used.

RTE and without mode management.

AUTOSAR OS. ⌋ (SRS\_Os\_80001, SRS\_Os\_80007)

**7.9.18.1Requirements**

(SRS\_Os\_80007)

(SRS\_Os\_80021)

96 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00618]** ⌈The OS shall not start TASKs of an OS-Application once the

**[SWS\_Os\_00619]** ⌈The AUTOSAR OS function ShutdownOS shall be callable in

**[SWS\_Os\_00620]** ⌈ShutdownOS shall release all spinlocks which are occupied by

**[SWS\_Os\_00621]** ⌈ShutdownAllCores shall be callable from each core running

The EVENT waiting mechanism must be adapted to the new Multi-Core spinlock

A TASK might be de-scheduled when calling WaitEvent, in which case it would not be able to release the spinlock. WaitEvent must therefore check if the calling TASK holds a spinlock. As with RESOURCES, spinlocks cannot be occupied by TASKs in

**[SWS\_Os\_00622]** ⌈The AUTOSAR Operating System WaitEvent API service shall

extended status an error E\_OS\_SPINLOCK shall be returned and the TASK shall not

Functions can be declared as trusted as part of an OS-Application. They can then only be executed through the CallTrustedFunction API function. Assuming that the access rights are configured accordingly, a TASK from OS-Application A can call

On a Multi-Core system, these trusted function calls from one OS-Application to

**[SWS\_Os\_00623]** ⌈The OS API function CallTrustedFunction shall return E\_OS\_ACCESS in extended status if the target trusted function is part of an OS-

check if it has been called while the calling TASK has occupied a spinlock. In

shutdown procedure has been entered on a particular core. ⌋ (SRS\_Os\_80013)

parallel on multiple cores. ⌋ (SRS\_Os\_80013)

the calling core. ⌋ (SRS\_Os\_80021)

an AUTOSAR OS. ⌋ (SRS\_Os\_80007)

**7.9.19.1Requirements**

<span id="page-95-1"></span>enter the wait state. ⌋ (SRS\_Os\_80021) **7.9.20 Calling trusted functions**

a trusted function from OS-Application B.

Application on another core. ⌋ (SRS\_Os\_80013)

another are limited to the same core.

**7.9.20.1Requirements**

<span id="page-95-0"></span>**7.9.19 Waiting for EVENTs**

functionality:

wait state.

97 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

<span id="page-96-0"></span>**7.9.21 Invoking reschedule**

**7.9.21.1Requirements**

<span id="page-96-1"></span>not be called. ⌋ (SRS\_Os\_80021) **7.9.22 RESOURCE occupation**

against access from different cores.

consecutive and do not necessarily start with zero.

<span id="page-96-2"></span>SRS\_Os\_80021) **7.9.23 The CoreID**

CoreID is sufficient.

macro.

functionality in the same manner as WaitEvent.

The Schedule API service must be adapted to the new Multi-Core spinlock

A TASK shall not actively force a de-scheduling while it occupies spinlocks.

**[SWS\_Os\_00624]** ⌈The AUTOSAR Operating System Schedule API service shall

extended status an error E\_OS\_SPINLOCK shall be returned and the scheduler shall

The GetResource function allows mutual exclusion between TASKs on the same core. The OS generator shall check offline that the TASKs are not on different

cores.(see [7.9.30\)](#page-104-0) and the GetResource function will check this requirement online.

The priority ceiling protocol (used by GetResource) temporarily changes the priority of a TASK. Such an approach fails on Multi-Core systems as the priorities are local to each core. Therefore the ceiling protocol is not sufficient to protect a critical section

[**SWS\_Os\_00801**]⌈ If Spinlocks and Resources are locked by a Task/ISR they have to be unlocked in strict LIFO order. ReleaseResource() shall return E\_OS\_NOFUNC

Every HW assigns a unique physical Id to a core. The physical core Id is the only way to distinguish between cores. The physical core Ids of a µC are not necessarily

The SW requires a mechanism to identify a core, e.g. to use core specific variables. Because the physical core Id usually can not be used as a direct array index for core specific variables, a logical CoreID is necessary to map physical core Ids to array indexes. In the SW it is not necessary to know the physical core Id, the logical

The mapping of OSApplications and other SW objects to cores is specified in the configuration files. All such mappings shall be HW independent and therefore shall

The function GetCoreID internally maps the physical core Id to the logical CoreID. The mapping is implementation specific. GetCoreID can be either a C function or a

not be based on the physical core Id but on the logical CoreID.

if the unlock order is violated. No other functionality shall be performed.⌋ (

check if it has been called while the calling TASK has occupied a spinlock. In

98 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**Figure 5: Examples of allowed configurations for COUNTERs, ALARMs, Schedule-tables and ISRs.**

**[SWS\_Os\_00625]** ⌈The AUTOSAR Operating System API function GetCoreID shall

GetNumberOfActivatedCores that returns the number of cores running the

**[SWS\_Os\_00627]** ⌈An implementation shall define a set of constants

OS\_CORE\_ID\_<No> of the type CoreIdType with <No> a value from 0 to

of the type CoreIdType that refers to the master core. ⌋ (SRS\_Os\_80001)

**[SWS\_Os\_00628]** ⌈An implementation shall offer a constant OS\_CORE\_ID\_MASTER

A COUNTER is represented by a COUNTER value, measured in "ticks", and some

Similarly to Single-Core situation, each operating system (on each core) offers at least one COUNTER that is derived from a timer. Therefore, it is possible to define several COUNTERs which belong to different OS-Applications and either resides on

**7.9.23.1Requirements**

AUTOSAR OS. ⌋ (SRS\_Os\_80001)

COUNTER-specific constants.

the same or different cores.

be callable before StartOS. ⌋ (SRS\_Os\_80006)

"OsNumberOfCores -1. ⌋ (SRS\_Os\_80001)

<span id="page-97-0"></span>**7.9.24 COUNTERs, background & rationale**

**[SWS\_Os\_00626]** ⌈An implementation shall offer a function

99 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**Figure 6: Example of disallowed configurations for COUNTERs, ALARMs, Schedule-tables and Call-backs.**

<span id="page-98-0"></span>**7.9.25 Multi-Core restrictions on COUNTERs**

**7.9.25.1Requirements**

OS-Application *Y* if *X* and *Y* are assigned to different cores.

not be incremented by other cores. ⌋ (SRS\_Os\_80013)

which is assigned to a different core. ⌋ (SRS\_Os\_80013)

There are two different reasons for these restrictions:

mutual exclusion becomes necessary.

The AUTOSAR OS can only increment COUNTERSs on the core on which it resides. A COUNTER which is assigned to an OS-Application *X* cannot be incremented by an

incremented by the core on which the OS-Application resides. The COUNTER shall

**[SWS\_Os\_00631]** ⌈It shall not be allowed to drive an ALARM from a COUNTER,

1. Race conditions can occur when cross-core modification of COUNTER is allowed (one core waits for a COUNTER to be modified by another core). 2. The core which is incrementing the COUNTER has to check if ALARMs which are based on the COUNTER have expired. Handling of expired ALARMs is more complex when different cores manipulate the same ALARMs, because

**[SWS\_Os\_00629]** ⌈A COUNTER belonging to an OS-Application shall be

**[SWS\_Os\_00630]** ⌈It shall not be allowed to drive a schedule table from a

COUNTER, which is assigned to a different core. ⌋ (SRS\_Os\_80013)

100 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

<span id="page-99-0"></span>**7.9.26Synchronization of COUNTERs**

COUNTERs have to be synchronized.

parameters of ALARMs on other cores.

**7.9.27.1Requirements**

different core. ⌋ (SRS\_Os\_80018)

different core. ⌋ (SRS\_Os\_80018)

another core. ⌋ (SRS\_Os\_80013)

system configuration. .

<span id="page-99-1"></span>**7.9.27 ALARMs**

synchronized schedule tables on different cores.

COUNTERs are used to drive ALARMs and schedule tables. To synchronize ALARMs and schedule tables that reside on different cores, the corresponding

For example, if the hardware supports this, it is possible that corresponding free running hardware counters on different cores use the same timer (same counter value maintained by the periperial) and therefor provide the same

attached to these core local corresponding hardware counters, e.g to drive

timebase on different cores. Software COUNTERs can then get advanced by alarms

The quality of the synchronicity depends on the hardware architecture and on the

The ALARM mechanism of the AUTOSAR Operating System provides services to activate TASKs, set EVENTs, increment COUNTERs, or call an ALARM-call-back.

As stated above, ALARMS can only be bound to a COUNTER which resides on the same core. TASKs can be activated and EVENTs can be set with an ALARM action regardless of the core to which the TASK is bound. The access rights defined by OS-

SetRelAlarm, SetAbsAlarm, and CancelAlarm can be used to manipulate

**[SWS\_Os\_00632]** ⌈If an ALARM expires, it shall be allowed to activate a TASK on a

**[SWS\_Os\_00633]** ⌈If an ALARM expires, it shall be allowed to set an EVENT on a

**[SWS\_Os\_00634]** ⌈The AUTOSAR Operating System shall process an ALARM on

**[SWS\_Os\_00635]** ⌈ALARM callbacks shall be executed on the core to which the ALARM is bound. This is only applicable to SC1 systems, because otherwise Alarm

**[SWS\_Os\_00636]** ⌈SetRelAlarm shall also work on an ALARM that is bound to

the core on which its corresponding OS-Application resides. ⌋ (SRS\_Os\_80018)

Callback are not allowed (SWS\_Os\_00242). ⌋ (SRS\_Os\_80013)

Applications have to be respected, however. Additionaly it shall be allowed to manipulate ALARMS when they are bound to other cores. The API-services

101 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00637]** ⌈SetAbsAlarm shall also work on an ALARM that is bound to

**[SWS\_Os\_00638]** ⌈CancelAlarm shall also work on an ALARM that is bound to

**[SWS\_Os\_00639]** ⌈GetAlarmBase shall also work on an ALARM that is bound to

**[SWS\_Os\_00640]** ⌈GetAlarm shall also work on an ALARM that is bound to

Similarly to ALARMs, schedule tables can be used to activate TASKs and set EVENTs. As with ALARMs, a schedule table can only be bound to a COUNTER

To simplify system startup, it should be possible to start schedule tables on other cores. The system designer is responsible for the correct handling of schedule

**[SWS\_Os\_00641]** ⌈A schedule table shall be able to activate a TASK bound on a core other than the one upon which the schedule tables resides. ⌋ (SRS\_Os\_80018)

**[SWS\_Os\_00642]** ⌈A schedule table shall be able to set an EVENT on a core other

**[SWS\_Os\_00643]** ⌈The AUTOSAR Operating System shall process a schedule table

**[SWS\_Os\_00644]** ⌈The API call "StartScheduleTableAbs" shall be able to start

**[SWS\_Os\_00645]** ⌈The API call "StartScheduleTableRel" shall be able to start

on the core on which its corresponding OS-Application resides. ⌋ (SRS\_Os\_80013)

schedule tables of OS-Applications residing on other cores. ⌋ (SRS\_Os\_80018)

schedule tables of OS-Applications residing on other cores. ⌋ (SRS\_Os\_80013)

**[SWS\_Os\_00646]** ⌈The API call "StopScheduleTable" shall be able to stop schedule tables of OS-Applications residing on other cores. ⌋ (SRS\_Os\_80013)

tables. For example, schedule tables can be controlled from one core.

than the one upon which the schedule tables resides⌋ (SRS\_Os\_80018)

another core. ⌋ (SRS\_Os\_80013)

another core. ⌋ (SRS\_Os\_80013)

another core. ⌋ (SRS\_Os\_80013)

another core. ⌋ (SRS\_Os\_80013)

which resides on the same core.

**7.9.28.1Requirements**

<span id="page-100-0"></span>**7.9.28Schedule tables**

102 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

A second deadlock situation can be created by nested spinlocks calls, as illustrated

<span id="page-101-1"></span>**Figure 7: A deadlock situation caused by interference, the high priority TASK spins indefinitely because the low priority TASK has occupied the spinlock. In such cases the second**  GetSpinlock **call will return with an error**

A user can protect a TASK against such a situation by, for example, rapping the spinlock with SuspendAllInterrupts, so that it cannot be interfered by other TASKS. The OS can do this automatically for the caller see configuration

parameter OsSpinlockLockMethod (on page [102\)](#page-101-2).

**[SWS\_Os\_00647]** ⌈The API service "GetScheduleTableStatus" shall be able to get the status of a schedule table that is part of an OS-Application residing on a

With the Multi-Core concept, a new mechanism is needed to support mutual exclusion for TASKS on different cores. This new mechanism shall not be used between TASKs on the same core because it makes no sense. In such cases the

A "SpinlockType", which is similar to OSEK's "ResourceType", shall be used.

A spinlock is a busy waiting mechanism that polls a (lock) variable until it becomes available. Typically, this requires an atomic "test and set" functionality, the details of

Once a lock variable is occupied by a TASK/ISR2, other TASKs/ISR2s on other cores shall be unable to occupy the lock variable. The spinlock mechanism will not de-schedule these other TASKs while they poll the lock variable. However it might happen that a TASK/ISR with a higher priority becomes ready while the lock variable is being polled. In such cases the spinning TASK will be interfered. This is illustrated

<span id="page-101-0"></span>different core. ⌋ (SRS\_Os\_80013) **7.9.29 The spinlock mechanism**

Spinlocks are configured offline.

which are implementation specific.

in [Figure 7.](#page-101-1)

<span id="page-101-2"></span>in [Figure 8.](#page-102-0)

AUTOSAR Operating System returns an error.

103 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00649]** ⌈The AUTOSAR Operating System shall provide a GetSpinlock

<span id="page-102-0"></span>**Figure 8: This figure shows a typical deadlock caused by two spinlocks taken in different order by TASKS on two different cores.**

To avoid deadlocks it is not allowed to nest different spinlocks. Optionally if spinlocks shall be nested, a unique order has to be defined. Spinlocks can only be taken in this order whereas it is allowed to skip individual spinlocks. Cycles are not allowed within

<span id="page-102-1"></span>**Figure 9: This figure shows an example in which two TASKS have access to a set of spinlocks S1 -- S6. It is allowed to occupy the spinlocks in the predefined order and it is allowed to skip spinlocks. If multiple spinlocks are occupied at the same time, locking and unlocking has to occur in strict LIFO order.**

The spinlock mechanism is not deadlock free by itself. The order in which spinlocks from Tasks/ISRs are requested has to be mentioned in the configuration description.

**[SWS\_Os\_00648]** ⌈The AUTOSAR Operating System shall provide a spinlock

mechanism that works across cores. ⌋ (SRS\_Os\_80018, SRS\_Os\_80021)

function which occupies a spinlock. If the spinlock is already occupied,

GetSpinlock shall keep on trying to occupy the spinlock until it succeeds. ⌋

If a task occupies a spinlock, scheduling shall be restricted.

**7.9.29.1Requirements**

(SRS\_Os\_80018, SRS\_Os\_80021)

the defined order. This is illustrated in [Figure 9.](#page-102-1)

104 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00650]** ⌈GetSpinlock shall be callable from TASK level. ⌋

**[SWS\_Os\_00651]** ⌈GetSpinlock shall be callable from ISR2 level. ⌋

**[SWS\_Os\_00652]** ⌈The AUTOSAR Operating System shall provide a

occupied by a TASK, TryToGetSpinlock shall return. ⌋ (SRS\_Os\_80018,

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

the consecutive spinlock. (See page [193\)](#page-192-0) ⌋ (SRS\_Os\_80018, SRS\_Os\_80021)

The behavior of GetSpinlock is undefined if called from a category 1 ISR

TryToGetSpinlock function which occupies a spinlock. If the spinlock is already

(SRS\_Os\_80018, SRS\_Os\_80021)

(SRS\_Os\_80018, SRS\_Os\_80021)

(SRS\_Os\_80018, SRS\_Os\_80021)

(SRS\_Os\_80018, SRS\_Os\_80021)

(SRS\_Os\_80018, SRS\_Os\_80021)

(SRS\_Os\_80018, SRS\_Os\_80021)

(including itself). ⌋ (SRS\_Os\_80018, SRS\_Os\_80021)

This might be realized by the configuration item

(SRS\_Os\_80021)

SRS\_Os\_80021)

105 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00661]** ⌈The AUTOSAR Operating System shall generate an error if a TASK/ISR2 on a core, where the same or a different TASK/ISR already holds a spinlock, tries to seize another spinlock that has not been configured as a direct or

OsSpinlockSuccessor configuration parameter) or if no successor is configured. ⌋

AUTOSAR RESOURCES cannot be shared between TASKs/ISRs on different cores. The OS generator has to check if a user tries to assign a RESOURCE to TASKs on

COUNTERS cannot be accessed from OS-Applications on different cores. The OS

The linked list of spinlocks must be free of cycles to allow correct nesting of spinlocks

The OS generator tool must check that an OSApplication does not get assigned to a non existing core. Additional checks at configuration time, e.g. by an AUTOSAR

**[SWS\_Os\_00663]** ⌈The OS generator tool shall return with an error if an ALARM is

**[SWS\_Os\_00664]** ⌈The OS generator tool shall return with an error if a COUNTER

on a different core shall be incremented as an ALARM action. ⌋ (SRS\_Os\_80013)

**[SWS\_Os\_00665]** ⌈The OS generator tool shall return with an error if a schedule

**[SWS\_Os\_00666]** ⌈The OS generator tool shall return with an error if the linked list

table is assigned to a COUNTER on a different core. ⌋ (SRS\_Os\_80013)

**[SWS\_Os\_00667]** ⌈The OS generator tool shall check the assignement of OsApplications (including the tasks assigned to the OsApplication) to cores and

return an error in case any of these cores does not exist. ⌋ (SRS\_Os\_80005)

**[OS662]** The OS generator tool shall return with an error if it detects a RESOURCE referred to by any TASKs or ISRs assigned to different cores.

assigned to a COUNTER on a different core. ⌋ (SRS\_Os\_80013)

of spinlocks is not free of cycles. ⌋ (SRS\_Os\_80021)

indirect successor of the latest acquired spinlock (by means of the

different cores and stop the generation process with an error.

generator has to reject configurations that violate this rule.

(SRS\_Os\_80018, SRS\_Os\_80021)

in order to prevent deadlocks.

description editor are recommended.

**7.9.30.1Requirements**

⌋ (SRS\_Os\_80021)

<span id="page-104-0"></span>**7.9.30 Offline checks**

activates all auto-start

106 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

The "IOC" is responsible for the communication between OS-Applications and in particular for the communication crossing core or memory protection boundaries. Its

**[SWS\_Os\_00671]** ⌈The IOC implementation shall be part of the Operating System

Intra OS-Application communication: Always handled within the RTE

Inter ECU communication: Already available via well defined interfaces to the

<span id="page-105-0"></span>**7.9.31 Auto start Objects**

**7.9.31.1 Requirements**

<span id="page-105-2"></span>**7.10.1 Background & Rationale**

Before scheduling starts the AUTOSAR Operating System<sup>6</sup>

before the initial start of the scheduling. ⌋ (SRS\_Os\_80006)

before the initial start of the scheduling. ⌋ (SRS\_Os\_80006)

core, before the initial start of the scheduling. ⌋ (SRS\_Os\_80006)

<span id="page-105-1"></span>**7.10 Inter-OS-Application Communicator (IOC)**

internal functionality is closely connected to the Operating System.

IOC stands for Inter OS-Application Communicator.

The IOC is a third type of communication, in addition to

communication stack (COM) ⌋ (SRS\_Os\_80020)

 <sup>6</sup> StartOS

start objects are already configured as part of an OS-Application.

objects that are configured. This mechanism shall work similar on a Multi-Core system. Before scheduling starts, the Multi-Core OS shall activate all configured auto-start objects on the respective core. Due to the fact that OS-Applications are defined as the locatable entity no further configuration container is required. Auto-

**[SWS\_Os\_00668]** ⌈The AUTOSAR Operating System shall automatically activate all

**[SWS\_Os\_00669]** ⌈The AUTOSAR Operating System shall automatically activate all auto-start ALARMs configured for the current AppMode, with respect to the core,

**[SWS\_Os\_00670]** ⌈The AUTOSAR Operating System shall automatically activate all auto-start schedule tables configured for the current AppMode, with respect to the

auto-start TASKs configured for the current AppMode, with respect to the core,

107 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

To keep the RTE as hardware independent as possible, all inter OS-Application and

encapsulated in the IOC. The IOC internal functionality is dependent on hardware

inter core communication mechanisms and implementation variants are

architecture properties, in particular on the memory architecture.

Memory protection boundaries are a characteristic of OS-Applications and special communication mechanisms are needed to cross them. Multi-Core systems may also

All AUTOSAR software, both BSW and software components, must belong to an OS-Application (s. [7.9.3\)](#page-82-0), but not necessarily to the same one. It is expected that the BSW will be trusted code, but it shall be defined as one or more OS-Applications.

The IOC provides communication services between OS-Applications and in particular over core boundaries in Multi-Core systems. Because the cross-core communication

need additional measures to make communication between cores safe.

is always an inter-OS-Application communication, the two mechanisms are

cross core communication, however.

distributed over several cores.

<span id="page-106-0"></span>**7.10.2 IOC - General purpose**

the same OS-Application the IOC must be used.

mechanisms.

(or server) side.

combined. An inter OS-Application communication may not necessarily require a

Components and their runnable entities are distributed to two or more cores to increase system performance. Meeting timing constraints is expected to become more difficult, when runnables which have been designed to run on a single core are

In systems with only one core, the IOC can be omitted completely, if just one OS-

The IOC provides communication services which can be accessed by clients which

communication must be routed through the RTE on sender (or client) and on receiver

generated IOC Configuration Description as specified and specific callback functions if necessary. Only sender/receiver communication is supported however by the IOC.

Software Components and/or BSW modules located in the same OS-Application (and hence on the same core) should not communicate by invoking IOC services. This would be less efficient than communication via RTE only. However, in case of IOC supported N:1 communication, if not all of the senders and the receiver are in

Application is available, or if no OS-Application uses memory protection

need to communicate across OS-Application boundaries on the same ECU. The RTE uses IOC services to communicate across such boundaries. All

Direct access to IOC services by clients other than the RTE is currently not supported, but possible, if the client (e.g. a CDD) provides a hand written or

Communication between OS-Applications is expected to be more frequent than inter ECU communication. This would be the case when existing; closely related Software

108 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

The IOC has to guarantee data consistency in inter OS-Application and inter core

- In queued communication the sequential order of communication operations shall remain unchanged. In the N:1 communication case, the order of the messages from the different sources is a property of the

- The content of all data sent in one communication operation shall remain unchanged, i.e. each communication operation shall be treated as atomic

The IOC provides sender-receiver (signal passing) communication only. The RTE (or

The IOC allows the transfer of one data item per atomic communication operation. A

memory block, however. This way the data item can be transmitted in one piece. The IOC does not need to know the internal data structure. The basic memory address and length (which can be calculated from the type of the data item) is sufficient. The

adapted BSW modules in a future release of this specification) translates Client-

1:1, N:1 and N:M (unqueued only) communication are supported by the IOC.

data item can either be a value for atomic basic data types or a reference for complex data structures. The data structure must be implemented as a single

IOC does, e.g., not support a conversion of endianness between cores.

because they are transferred in one atomic operation.

queue has a configurable length.

type(s), notification, and queuing.

Transferring more than one data item in one operation is also supported for 1:1 communication only. In this case several types and memory addresses have to be used by the IOC function. The advantage compared to sequential IOC calls is that mechanisms to open memory protection boundaries and to notify the receiver have to be executed just once. Additionally, all data items are guaranteed to be consistent,

The IOC provides both, unqueued (Last-is-Best, data semantics) or queued (First-In-First-Out, event semantics) communication operations. If present, the IOC internal

description block in a Configuration Description with regard to sender, receiver, data

Each atomic communication operation gets specified individually by its own

Server invocations and response transmissions into Sender-Receiver

(Multi-Core systems) communication, this means in particular:

implementation.

**7.10.3.1Communication**

<span id="page-107-0"></span>operation. **7.10.3 IOC functionality**

communication.

109 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

The IOC optionally notifies the receiver as soon as the transferred data is available for access on the receiver side, by calling a configured callback function which gets

A possible implementation is to trigger an interrupt (Cat. 2) mechanism to invoke the callback function from the ISR on receiver side, or to use a microcontroller supplied trap. The callback function shall be efficient and compact, because it is called from

In certain cases, it might not be necessary to trigger an ISR to notify the receiver. The IOC generator can then select the appropriate IOC internal notification method based on the hardware architecture and other constraints. This might be more efficient than an ISR for communication between OsApplications on the same core.

The notification might be handled completely by the client of the IOC, e.g. when the RTE calls the IOC send function, and then notifies the receiver side RTE that new data are available from the IOC. In this case, the IOC is not affected at all by the

In case such alternative solutions prove to be more efficient, the IOC internal

The interface between RTE and IOC shall be similar to the interface between Software Components and the RTE, i.e. by generating specific interfaces for each

This supports optimization methods (like function inlining or replacing function calls by macros) much better than standardized interfaces. Most of the optimization can be performed offline at code generation time instead of consuming valuable real-time

There is a unique set of IOC service APIs (at least to send and receive data) for each data communication specified in the IOC Configuration Description. Each service API gets generated and can be identified by a unique Id for each data communication. In

The same IOC service API and hence the same 1:1 communication can get used by more than one runnable inside the same SWC both on sender and on receiver side. However, the IOC functions are not reentrant, because otherwise e.g. spinlock errors could occur in case the IOC uses spinlocks in Multi-Core systems. The same IOC API must therefore only be called sequentially. This is no problem, if all runnable entities are scheduled within the same TASK, otherwise the caller is responsible to guarantee that the same IOC API is not called again before it returns from a different

notification might get removed in future AUTOSAR releases.

communication operation instead of providing a generic API.

case of N:1 communication, each sender must use its own API.

**7.10.3.2Notification**

within the ISR.

<span id="page-108-0"></span>**7.10.4 IOC interface**

resources.

invocation.

provided by the user of the communication.

details of the notification mechanism.

110 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

- Step 1: Specify all information about the allocation of Software Components to OS-Applications and cores in the ECU Configuration

- Step 2: Generate the RTE. The RTE generator creates data element specific IOC services calls and the corresponding IOC Configuration

Software Components may access the IOC only via RTE. Only the RTE decides which communication services to use to support the communication needs of

Direct access to IOC services by BSW modules is not supported, but allowed for CDDs and other modules, if unavoidable. The clients have to provides a hand written or generated IOC Configuration Description as specified. In case of notification of the receiver, a specific callback function has to be specified and provided by the client.

The IOC may enter the privileged mode to cross the protection boundaries between OS-Applications. The IOC therefore has to be part of the OS. Note that functionality that is placed in the kernel context might be non-interruptible by TASKs or ISR2. The

The IOC send service writes data into a buffer located in a memory area which is

implementation example using shared memory). Depending on the hardware architecture and other constraints, different implementation options might be available within the IOC. These options shall be transparent to the client (RTE),

The IOC ensures data consistency, i.e. there is a protection against concurrent access to the same data from all senders and the receiver for protection against inconsistent behavior and data corruption. The implementation can be hardware

In systems with shared memory, there can be a specific communication buffer for each data item in a memory section which is shared between the sending and

If an IOC communication with event semantics (queued) is configured the length of

Data element specific interfaces between RTE and IOC require extensive code generation. Instead of generating the IOC together with the RTE, a sequential code generation process is used, to separate generic RTE code generation and hardware dependent IOC code generation as much as possible. The following steps shall be

Only sender/receiver communication is supported however by the IOC.

This section gives some hints on possible IOC implementation options.

shared with the receiving communication partners (This is one possible

functionality can be interrupted by Cat1 ISRs, however.

Software Components.

<span id="page-109-0"></span>**7.10.5 IOC internal structure**

however.

dependent.

performed:

receiving OS-Applications.

the queue shall be defined.

<span id="page-109-1"></span>**7.10.6 IOC configuration and generation**

Description file.

Description blocks (XML format) to specify the communication relations for

- Step 3: Generate the IOC code, according to the IOC Configuration Description (Step 2) while considering the hardware description files. Additionally, generate a header file (Ioc.h) for inclusion in RTE.c to provide

Each atomic communication has to be specified in the IOC Configuration Description in a standardized XML format. There is one description block per communication

- Name of callback function on receiver side in case of notification. - Whether communication is queued or unqueued (last is best)

For each inter-OS-Application communication, the RTE generator creates one or more calls to an IOC function to send or receive data, and adds a corresponding

There are possibly multiple sources which contribute to the IOC configuration (e.g., RTE, CDD). The main input will come from the RTE generator. Other sources for the IOC Configuration Description (not supported in this specification revision) might be BSW module configuration tools or non-AUTOSAR components, which are allowed

In ECUs with only one OS-Application, the IOC Configuration Description can be

This section describes two typical use cases that show how the IOC can support communication between OS-Applications. In both examples the OS-Applications are

One Software Component sends data items in "EVENT" semantics (queued) to another Software Component located on a different core. A runnable entity on the receiver side is invoked periodically (e.g. by an ALARM) and receives the data via

**7.10.7.1Example 1 - 1:1 sender/receiver communication without** 

- In case of queued communication: Length of the queue

description block to the IOC Configuration Description.

each data element.

operation specifying:

- Unique identifier - Data type(s)

- Sender properties - Receiver properties

For details see Chapter [10.3](#page-232-1)

to use BSW services.

RTE (see [Figure 10\)](#page-111-0).

<span id="page-110-0"></span>**7.10.7 IOC integration examples**

**notification**

transfer the data from core 0 to core 1.

located on different cores of a Multi-Core system.

omitted.

definitions, function prototypes and macros.

111 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

Because the communication crosses core boundaries, the RTE invokes the IOC to

Core 1

SW-C Function or macro Function call

> Buffering mechanism

Data flow

**RTE RTE**

IocReceive\_<ID>

IocReceive\_<ID>

2

Software Component

RE

2

2

Part of Task 2

112 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**IOC**

**OS**

Buffer

**Figure 10: IOC without notification**

<span id="page-111-0"></span>In this example, the IocSend service writes the data into a buffer, located in a shared

call to read data from the IOC internal queue. An additional queue within the RTE is

The IOC generator generates all the send and receive functions. The functions might

On the receiving side, the receiving runnable gets invoked periodically. The

This kind of port to port communication without notification is suitable for:

1

memory area which can get read by the receiver via the IOC.

IocReceive\_<Id> (<data>)

be defined as macros for optimization purposes.

- Sender/receiver communication - Queued or unqueued communication

not necessary for 1:1 communication.

Rte\_Receive\_<port>\_<item> (..., <data>)

IocSend\_<ID>

On the sending side, the

Software Component

RE

IocSend\_<ID>

IocSend\_<Id> (<data>)

call is mapped to an

1

call is mapped to an

call.

Rte\_Send\_<port>\_<item> (..., <data>)

Core 0

1 2

Rte\_Send\_... Rte\_Send\_... Rte\_Receive\_... Rte\_Receive\_...

Core 1

SW-C Function or macro Function call

> Buffering mechanism

Data flow

Notification

**7.10.7.2Example 2 - N:1 client/server communication with receiver** 

One Software Component invokes a service operation that is provided by another Software Component located on a different core. A runnable entity on the receiver

The RTE realizes the service on client side by mapping the client/server call to a

call to transmit the parameters over the IOC to the core hosting the server runnable.

Core 0

Task aktivation

**OS**

**IOC**

Buffer

**Figure 11:** IOC with notification by RTE

<span id="page-112-0"></span>After writing the data into the IOC internal queue buffer, the Rte\_Call function uses an OS call to notify the receiver by activating the server TASK on the receiving core. This TASK is provided by the RTE. This TASK body is responsible for reading the data from the IOC buffer by calling IocReceive function and for forwarding the data to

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

113 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

the server runnable. Depending on the return value of the IOC function, the

- 1:1 communication.

On the sending side, the

Software Component

RE

IocSend\_<ID>

call is mapped to a

1

1

Rte\_Call\_...

**notification by RTE**

IocSend\_<Id> (<data>)

IocSend\_<ID>

1

Rte\_Call\_...

side is activated to calculate the result (see **[Figure 11](#page-112-0)**).

Rte\_Call\_<port>\_<op> (..., <data>)

114 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

In order to customize the operating system to the needs of the user and to take full advantage of the processor features the operating system can be scaled according to

IocReceive and server runnable calls might be repeated several times to empty the

The result of the service on Core 1 is transferred back to the client on Core 0 in a similar way. The communication path of the result is not displayed in **[Figure 11](#page-112-0)**.

This kind of port to port communication with notification by the RTE is suitable for:

case, the solution in example 1 might have been more suitable)

Some features are not supported by the first release of this specification, but might

 In the future, the IOC will handle direct and efficient communication among BSW modules or between BSW modules and Software Components (via the RTE) located in different OS applications. Additional support of direct access

Other notification options (like activation of a specified TASK on receiver side)

- Client/server communication. In this case the RTE has to provide services to map the server call into 1:1 sender/receiver communication for the server call and another sender/receiver communication to return the result

- 1:1 communication, if the receiver does not poll for data periodically (In this

- Sender/receiver communication with notification

from BSW modules to IOC services will be added.

- Queued or unqueued communication

IOC internal queued buffer (if specified).

to the client

<span id="page-113-0"></span>**7.10.8 Future extensions**

get added in a later release:

<span id="page-113-1"></span>**7.11System Scalability** 

<span id="page-113-2"></span>**7.11.1 Background & Rationale**

the following scalability classes

- N:1 communication.

might be added later to the IOC.

**Hardware requirements**

interrupt

115 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**Tab. 5: Minimum requirements of scalability classes**

**Feature**

OSEK OS (all

Global Time

/Synchronization Support

conformance classes)

SWFRT Interface [8.4.18,](#page-144-0)

Memory Protection [7.7.1,](#page-60-1)

**Feature**

Tables supported

Counters supported

**Described in Section**

Counter Interface [8.4.17](#page-143-0)

Schedule Tables [7.3](#page-38-1) Stack Monitoring [7.5](#page-55-0) ProtectionHook [7.8](#page-77-0)

[8.4.19](#page-145-0)

[7.7.4](#page-75-0)

Minimum number of Schedule

Minimum number of software

Minimum number of OS-Applications supported

OS-Applications [7.6,](#page-56-0) [7.12](#page-116-3) Service Protection [7.7.3](#page-69-0)

**Scalability Class 1** 

**Scalability Class 2**

[7.1](#page-35-1)

Timing Protection [7.7.2](#page-63-0) Timer(s) with high priority

<span id="page-114-0"></span>CallTrustedFunction [7.7.5](#page-76-0) (Non-)privileged Modes

**Tab. 4: Scalability classes**

**Scalability Class 3**

**Scalability Class 4**

[7.4](#page-46-0) Global time source

**Scalability Class 1** 

**Scalability Class 2**

2 8 2 8

0 0 2 2

8 8 8 8

**Scalability Class 3**

**Scalability Class 4**

MPU

116 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00240]** ⌈If an implementation of a lower scalability class supports features of higher classes then the interfaces for the features must comply with this Operating

**[SWS\_Os\_00241]** ⌈The Operating System module shall support the features according to the configured scalability class. (See **[Tab. 4](#page-114-0)**) ⌋ (SRS\_Os\_11012,

**[SWS\_Os\_00327]** ⌈The Operating System module shall always use extended status

System software specification. ⌋ (SRS\_Os\_11012, SRS\_Os\_11016)

<span id="page-115-0"></span>**7.11.2 Requirements**

SRS\_Os\_11016)

in Scalability Class 3 and 4. ⌋ ( )

117 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00225]** ⌈The Operating System module shall execute an applicationspecific shutdown hook with the access rights of the associated OS-Application. ⌋ ( )

Hook routines as defined in OSEK OS run at the level of the Operating System module and therefore can only belong to the trusted environment. Furthermore, these hook routines are global to the system (system-specific) and will probably be

In AUTOSAR however, each OS-Application may have the need to execute application specific code e.g. initialize some hardware in its own additional (application-specific) startup hook. These are called application specific hook routines. In general the application specific hooks have the same properties as the hook routines described in the OSEK OS specification. Differences are described

**[SWS\_Os\_00439]** ⌈The Operating System module shall provide the OSEK error macros (OSError…()) to all configured error hooks AND there shall be two (like in

**[SWS\_Os\_00060]** ⌈If an application-specific startup hook is configured for an OS-Application <App>, the Operating System module shall call StartupHook\_<App> on

**[SWS\_Os\_00226]** ⌈The Operating System module shall execute an application-

<span id="page-116-4"></span>**[SWS\_Os\_00236]** ⌈If both a system-specific and one (or more) application specific startup hook(s) are configured, the Operating System module shall call the system-

**[SWS\_Os\_00112]** ⌈If an application-specific shutdown hook is configured for an OS-Application <App>, the Operating System module shall call ShutdownHook\_<App> on

specific startup hook with the access rights of the associated OS-Application. ⌋ ( )

specific startup hook before the application-specific startup hook(s). ⌋ ( )

OIL) global configuration parameters to switch these macros on or off. ⌋ ( )

<span id="page-116-3"></span><span id="page-116-0"></span>**7.12 Hook Functions**

<span id="page-116-1"></span>**7.12.1 Background & Rationale**

supplied by the ECU integrator.

below.

<span id="page-116-2"></span>**7.12.2 Requirements**

startup of the Operating System module. ⌋ ( )

StartupHook

ShutdownHook

shutdown of the OS. ⌋ ( )

118 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

<span id="page-117-3"></span>**[SWS\_Os\_00237]** ⌈If both a system-specific and one (or more) application specific shutdown hook(s) are configured, the Operating System module shall call the system-specific shutdown hook after the application-specific shutdown hook(s). ⌋ ( )

<span id="page-117-2"></span>**[SWS\_Os\_00246]** ⌈When an error occurs AND an application-specific error hook is configured for the faulty OS-Application <App>, the Operating System module shall call that application-specific error hook ErrorHook\_<App> after the system specific

**[SWS\_Os\_00085]** ⌈The Operating System module shall execute an application-

On some MCU architectures, there are memory mapped hardware registers (peripheral area), which are only accessible in specific modes (e.g. in privileged mode). As long as a Tasks/ISRs is running with full hardware access they can directly access these registers. If memory protection is used by the Operating System, Task/ISRs of non-trusted Os-Applications cannot access such registers directly because this would be recognized as a memory violation by the Operating

To allow access to such registers even from non-trusted applications the Operating

StatusType ReadPeripheral8 (AreaIdType Area, const uint8

StatusType ReadPeripheral16(AreaIdType Area, const uint16

StatusType ReadPeripheral32(AreaIdType Area, const uint32

StatusType WritePeripheral8 (AreaIdType Area, uint8 \*

StatusType WritePeripheral16(AreaIdType Area, uint16 \*

StatusType WritePeripheral32(AreaIdType Area, uint32 \*

Systems offers the following APIs to read, write and modify registers:

\* Address, uint8 \* ReadValue)

\* Address, uint16 \* ReadValue)

\* Address, uint32 \* ReadValue)

Address, uint8 WriteValue)

Address, uint16 WriteValue)

Address, uint32 WriteValue)

specific error hook with the access rights of the associated OS-Application. ⌋ ( )

**[SWS\_Os\_00367]** ⌈Operating System module's services which do not return a

error hook is called (if configured). ⌋ (SRS\_Os\_11013)

StatusType shall not raise the error hook(s). ⌋ ( )

<span id="page-117-0"></span>**7.13Hardware peripheral access**

<span id="page-117-1"></span>**7.13.1 Background & Rationale**

Error Hook

System.

StatusType ModifyPeripheral8 (AreaIdType Area, uint8 \*

StatusType ModifyPeripheral16(AreaIdType Area, uint16 \*

StatusType ModifyPeripheral32(AreaIdType Area, uint32 \*

In order to control the access to the registers the access has to be configured for each OsApplication. By this the Os can check during run-time if a caller has sufficient

The Operating System shall only execute access to peripheral registers via APIs

1. parameter Address is in range of OsPeripheralAreaStartAddress and

3. the caller is configured to have sufficient rights

If the Operating System detects an error (see [SWS\_Os\_00806]) while executing a ReadPeripheralX, WritePeripheralX and ModifyPeripheralX the OS shall return the appropriate StatusType and call the ErrorHook(). Otherwise E\_OK shall be

The Operating System needs to guarantee the scheduling, wherefore it needs to be the only component which accesses the interrupt controller. Therefore it provides to other BSW/CDD components the interfaces DisableInterruptSource, EnableInterruptSource and ClearPendingInterrupt to give access to the interrupt

The pair of DisableInterruptSource/EnableInterruptSource may be used for two

1. A specific interrupt should be masked for a short time (potentially to avoid data consistency problems). A masked request shall be served afterwards, once the

2. Interrupt requests of a specific source should be ignored for a specific time (potentially a longer time e.g. while the CAN driver sleeps). After enabling the source,

Address, uint8 Clearmask, uint8 Setmask)

Address, uint16 Clearmask, uint16 Setmask)

Address, uint32 Clearmask, uint32 Setmask)

**[SWS\_Os\_00806]**⌈ Check access to peripheral registers

OsPeripheralAreaEndAddress

2. parameter Area is valid

returned.⌋ (SRS\_Os\_11005)

<span id="page-118-1"></span>**7.14Interrupt source API**

<span id="page-118-2"></span>**7.14.1 Background & Rationale**

control registers of category 2 ISRs.

interrupt source gets enabled again.

only new requests should be considered.

different purposes:

ReadPeripheralX, WritePeripheralX and ModifyPeripheralX if :

(OsPeripheralAreaAccessingApplication).

**[SWS\_Os\_00807]**⌈ Error handling of peripheral access API

rights.

<span id="page-118-0"></span>**7.13.2 Requirements**

⌋ (SRS\_Os\_11005)

119 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

120 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

AUTOSAR BSW modules normaly report their errors to Det (development errors) or Dem (production errors). The OS handles errors differently (see also [\[15\]\)](#page-17-4) and does not report its errors to Dem/Det. If a reporting of errors to Dem/Det is needed the

**[SWS\_Os\_00808]**⌈ The Operating System shall provide for each category 2 interrupt source (OsIsrCategory == CATEGORY\_2) the APIs DisableInterruptSource, EnableInterruptSource and ClearPendingInterrupt.

The the Operating System shall return E\_OS\_NOFUNC (in EXTENDED status) in case DisableInterruptSource is called for an interrupt source which is already disabled or EnableInterruptSource is called for an interrupt source which is already

If the Operating System detects an error while executing a DisableInterruptSource, EnableInterruptSource and ClearPendingInterrupt the OS shall return the appropriate StatusType and call the ErrorHook(). Otherwise E\_OK shall be returned.

**[SWS\_Os\_00811]**⌈ A call of EnableInterruptSource shall enable the requested interrupt source by modifying the interrupt controller registers. Additionally it shall

**[SWS\_Os\_00812]**⌈ A call of DisableInterruptSource shall disable the requested interrupt source by modifying the interrupt controller registers.⌋ (SRS\_Os\_11011)

**[SWS\_Os\_00813]**⌈ A call of ClearPendingInterrupt shall clear the interrupt pending

**[SWS\_Os\_00814]**⌈ Clearing of pending interrupts shall be restricted to clearing the

Note: This does not necessarily guarantee that the interrupt request is cleared successfully, i.e. the ISR may still be serviced afterwards. (This may happen due to racing conditions or as the request needs to be cleared in the requesting hardware

flag by modifying the respective interrupt controller registers.⌋ (SRS\_Os\_11011)

DisableInterruptSource/EnableInterruptSource does not support nested calls.

**[SWS\_Os\_00809]**⌈ Nested calls of interrupt source control API

**[SWS\_Os\_00810]**⌈ Error handling of interrupt source control API

clear the interrupt pending flag.⌋ (SRS\_Os\_11011)

pending flag in the interrupt controller.⌋ (SRS\_Os\_11011)

user can perform these actions in the ErrorHook().

<span id="page-119-0"></span>**7.14.2 Requirements**

⌋ (SRS\_Os\_11011)

⌋ (SRS\_Os\_11011)

unit also.)

<span id="page-119-1"></span>**7.15Error classification**

enabled. ⌋ (SRS\_Os\_11011)

implementation

implementation

implementation

implementation

implementation

implementation

implementation

implementation

implementation

implementation

implementation

implementation

implementation

implementation

implementation

121 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

The following table contains all error codes which might be reported from the OS

E\_OS\_ILLEGAL\_ADDRESS Assigned by

E\_OS\_MISSINGEND Assigned by

E\_OS\_DISABLEDINT Assigned by

E\_OS\_STACKFAULT Assigned by

E\_OS\_PROTECTION\_MEMORY Assigned by

E\_OS\_PROTECTION\_TIME Assigned by

E\_OS\_PROTECTION\_ARRIVAL Assigned by

E\_OS\_PROTECTION\_LOCKED Assigned by

E\_OS\_SPINLOCK Assigned by

E\_OS\_INTERFERENCE\_DEADLOCK Assigned by

E\_OS\_NESTING\_DEADLOCK Assigned by

E\_OS\_PARAM\_POINTER Assigned by

*Type or error Related error code Value*

Service can not be called. E\_OS\_SERVICEID Assigned by

A trap occurred E\_OS\_PROTECTION\_EXCEPTION Assigned by

Core is not available E\_OS\_CORE Assigned by

(besides those already defined in [\[15\]\)](#page-17-4)

An invalid address is given as a parameter to a service.

Tasks terminates without a TerminateTask() or ChainTask() call.

A service of the OS is called inside an interrupt disable/enable pair.

A stack fault detected via stack monitoring by the OS

A memory access violation

A Category 2 ISR exceeds its execution time budget A Task/Category 2 ISR arrives before its timeframe

A Task/Category 2 ISR blocks for too long

De-scheduling with occupied spinlock

interference

wrong nesting

argument

Deadlock situation due to

Potential deadlock due to

A null pointer was given as

A Task exceeds its execution time budget

occurred

has expired

122 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

These macros return a value not equal to zero if the memory is readable / writable / executable or stack space. The argument of the macros must be of type AccessType. Typically the return value of the service

Check[Task|ISR]MemoryAccess() is used as argument for these macros.

This chapter contains the APIs offered by the operating system. Note that not all services are available in all scalability classes, and that the behavior of some services is extended for specific scalability classes. For example, API to relatively start a schedule table has an additional check if the schedule table allows implicit synchronization. This check is only performed in SC2 and SC4 where

<span id="page-121-0"></span>**8 API specification**

<span id="page-121-1"></span>**8.1 Constants**

**[SWS\_Os\_91007]** ⌈

**[SWS\_Os\_91002]** ⌈

<span id="page-121-3"></span>**8.2 Macros**

*Type:* scalar

<span id="page-121-4"></span>**8.3 Type definitions**

⌋ ()

⌋ ()

*Name:* AppModeType *Type:* Enumeration

synchronization of schedule tables is supported.

The following constants are available in a multi-core environment.

*Range:* DONOTCARE -- -- *Description:* AppMode of the core shall be inherited from another core.

*Range:* 1..65535 -- --

<span id="page-121-2"></span>**8.1.1 Error codes of type StatusType**

*Name:* TotalNumberOfCores

*Description:* The total number of cores

OSMEMORY\_IS\_READABLE(<AccessType>) OSMEMORY\_IS\_WRITEABLE(<AccessType>) OSMEMORY\_IS\_EXECUTABLE(<AccessType>) OSMEMORY\_IS\_STACKSPACE(<AccessType>)

Additional constants are in section [7.15](#page-119-1) and [\[15\].](#page-17-4)

123 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Description:* This data type points to a structure which holds the arguments for a call to a

<span id="page-122-0"></span>**8.3.1 ApplicationType (for OS-Applications)**

*Description:* This data type identifies the OS-Application.

*Range:* INVALID\_OSAPPLICATION -- --

*Range:* APPLICATION\_ACCESSIBLE -- --

*Description:* This data type identifies the state of an OS-Application.

APPLICATION\_RESTARTING -- -- APPLICATION\_TERMINATED -- --

*Description:* This data type points to location where a ApplicationStateType can be stored.

**[SWS\_Os\_00772]** ⌈

**[SWS\_Os\_00773]** ⌈

**[SWS\_Os\_00774]** ⌈

**[SWS\_Os\_00775]** ⌈

**[SWS\_Os\_00776]** ⌈

*Type:* pointer

*Type:* scalar

*Type:* scalar

⌋ ()

⌋ ()

⌋ ()

⌋ ()

*Type:* uint32

*Name:* ApplicationType

<span id="page-122-1"></span>**8.3.2 ApplicationStateType** 

<span id="page-122-2"></span>**8.3.3 ApplicationStateRefType**

<span id="page-122-3"></span>**8.3.4 TrustedFunctionIndexType**

*Type:* pointer

*Name:* ApplicationStateRefType

*Name:* TrustedFunctionIndexType

<span id="page-122-4"></span>**8.3.5 TrustedFunctionParameterRefType**

*Description:* This data type identifies a trusted function.

*Name:* TrustedFunctionParameterRefType

*Name:* ApplicationStateType

124 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Description:* This data type is a pointer which is able to point to any location in the MCU

trusted function.

*Description:* This type holds information how a specific memory region can be accessed.

NO\_ACCESS -- --

OBJECT\_ISR -- -- OBJECT\_ALARM -- -- OBJECT\_RESOURCE -- -- OBJECT\_COUNTER -- -- OBJECT\_SCHEDULETABLE -- --

*Range:* ACCESS -- --

*Range:* OBJECT\_TASK -- --

*Description:* This data type identifies if an OS-Application has access to an object.

⌋ ()

⌋ ()

⌋ ()

⌋ ()

<span id="page-123-0"></span>**8.3.6 AccessType**

**[SWS\_Os\_00777]** ⌈

*Name:* AccessType *Type:* integral

<span id="page-123-1"></span>**8.3.7 ObjectAccessType**

*Name:* ObjectAccessType

**[SWS\_Os\_00778]** ⌈

*Type:* --

<span id="page-123-2"></span>**8.3.8 ObjectTypeType**

*Name:* ObjectTypeType

<span id="page-123-3"></span>**8.3.9 MemoryStartAddressType**

*Description:* This data type identifies an object.

*Name:* MemoryStartAddressType

address space.

**[SWS\_Os\_00779]** ⌈

*Type:* --

**[SWS\_Os\_00780]** ⌈

*Type:* --

125 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

table was used in NextScheduleTable() service) (SCHEDULETABLE\_NEXT)

*Range:* SCHEDULETABLE\_STOPPED -- --

*Description:* This type describes the status of a schedule. The status can be one of the following: o The schedule table is not started (SCHEDULETABLE\_STOPPED)

SCHEDULETABLE\_NEXT -- -- SCHEDULETABLE\_WAITING -- -- SCHEDULETABLE\_RUNNING -- -- SCHEDULETABLE\_RUNNING\_AND\_SYNCHRONOUS -- --

o The schedule table will be started after the end of currently running schedule table (schedule

o The schedule table uses explicit synchronization, has been started and is waiting for the global

⌋ ()

⌋ ()

⌋ ()

⌋ ()

<span id="page-124-0"></span>**8.3.10 MemorySizeType**

*Name:* MemorySizeType

*Description:* This data type holds the size (in bytes) of a memory region.

*Range:* INVALID\_ISR -- -- *Description:* This data type identifies an interrupt service routine (ISR).

**[SWS\_Os\_00781]** ⌈

*Type:* --

<span id="page-124-1"></span>**8.3.11 ISRType**

**[SWS\_Os\_00782]** ⌈

*Name:* ISRType *Type:* --

<span id="page-124-2"></span>**8.3.12ScheduleTableType**

*Name:* ScheduleTableType

<span id="page-124-3"></span>**8.3.13ScheduleTableStatusType**

*Name:* ScheduleTableStatusType

*Description:* This data type identifies a schedule table.

time. (SCHEDULETABLE\_WAITING)

**[SWS\_Os\_00783]** ⌈

*Type:* --

**[SWS\_Os\_00784]** ⌈

*Type:* --

o The schedule table is running, but is currently not synchronous to a global time source

o The schedule table is running and is synchronous to a global time source

*Description:* This data type points to a variable of the data type ScheduleTableStatusType.

PRO\_TERMINATETASKISR -- -- PRO\_TERMINATEAPPL -- -- PRO\_TERMINATEAPPL\_RESTART -- -- PRO\_SHUTDOWN -- -- *Description:* This data type identifies a value which controls further actions of the OS on return

*Range:* PRO\_IGNORE -- --

*Range:* RESTART -- --

(SCHEDULETABLE\_RUNNING\_AND\_SYNCHRONOUS)

(SCHEDULETABLE\_RUNNING)

<span id="page-125-0"></span>**8.3.14ScheduleTableStatusRefType**

*Name:* ScheduleTableStatusRefType

**[SWS\_Os\_00785]** ⌈

*Type:* --

**[SWS\_Os\_00787]** ⌈

*Type:* --

<span id="page-125-2"></span>**8.3.16 RestartType**

**[SWS\_Os\_00788]** ⌈

*Type:* --

<span id="page-125-3"></span>**8.3.17PhysicalTimeType**

*Name:* PhysicalTimeType

**[SWS\_Os\_00789]** ⌈

*Type:* --

*Name:* RestartType

Application.

<span id="page-125-1"></span>**8.3.15ProtectionReturnType**

*Name:* ProtectionReturnType

from the protection hook.

⌋ ()

⌋ ()

⌋ ()

⌋ ()

126 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Description:* This data type is used for values returned by the conversion macro (see OS393())

NO\_RESTART -- --

*Description:* This data type defines the use of a Restart Task after terminating an OS-

alias for OS\_CORE\_ID\_<x>

127 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Range:* IDLE\_NO\_HALT -- the core does not perform any specific actions during idle

time

*Description:* This data type identifies the idle mode behavior.

OS\_TICKS2<Unit>\_<Counter>().

shall represent the logical CoreID

*Range:* OS\_CORE\_ID\_MASTER --refers to the master core, may be an

*Description:* CoreIdType is a scalar that allows identifying a single core. The CoreIdType

*Range:* 1..65535 -- 0x01, 0x02, ...: identifies a spinlock instance

*Range:* TRYTOGETSPINLOCK\_SUCCESS --Spinlock successfully occupied

INVALID\_SPINLOCK -- represents an invalid spinlock instance

TRYTOGETSPINLOCK\_NOSUCCESS -- Unable to occupy the spinlock

*Description:* The TryToGetSpinlockType indicates if the spinlock has been occupied or not.

*Description:* SpinlockIdType identifies a spinlock instance and is used by the API functions: GetSpinlock, ReleaseSpinlock and TryToGetSpinlock.

OS\_CORE\_ID\_0..OS\_CORE\_ID\_65533 --refers to logical core 0, core 1 etc.

⌋ ()

⌋ ()

⌋ ()

⌋ ()

<span id="page-126-0"></span>**8.3.18 CoreIdType**

**[SWS\_Os\_00790]** ⌈

<span id="page-126-1"></span>**8.3.19SpinlockIdType** 

*Type:* scalar

*Name:* SpinlockIdType

<span id="page-126-2"></span>**8.3.20 TryToGetSpinlockType** 

*Type:* Enumeration

*Name:* IdleModeType *Type:* scalar

*Name:* TryToGetSpinlockType

**[SWS\_Os\_00791]** ⌈

**[SWS\_Os\_00792]** ⌈

⌋ (SRS\_Os\_80021)

<span id="page-126-3"></span>**8.3.21 IdleModeType**

**[SWS\_Os\_00793]** ⌈

<span id="page-126-4"></span>**8.3.22 AreaIdType**

**[SWS\_Os\_91000]** ⌈

*Name:* AreaIdType

*Name:* CoreIdType *Type:* scalar

128 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Type:* scalar

<span id="page-127-0"></span>**8.4 Function definitions**

**[Tab. 1](#page-71-0)** for details.

<span id="page-127-1"></span>**8.4.1 GetApplicationID**

*Service name:* GetApplicationID

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

)

None

return INVALID\_OSAPPLICATION. ⌋ ( )

<span id="page-127-2"></span>**8.4.2 GetCurrentApplicationID**

*Service name:* GetCurrentApplicationID

**[SWS\_Os\_00797]** ⌈

Classes 3 and 4 and in multi-core systems. ⌋ ( )

**[SWS\_Os\_00016]** ⌈

*Service ID[hex]:* 0x00

*Parameters (out):* None

*Parameters (inout):*

⌋ ()

⌋ ( )

⌋ ()

*Range:* 0..65534 -- identifies a peripheral area

may be restricted depending on the context they are called from. See

*Return value:* ApplicationType <identifier of running OS-Application> or

*Description:* This service determines the OS-Application (a unique identifier has to be allocated

**[SWS\_Os\_00261]** ⌈ GetApplicationID() shall return the application identifier to which the executing Task/ISR/hook was configured.

**[SWS\_Os\_00262]** ⌈If no OS-Application is running, GetApplicationID() shall

**[SWS\_Os\_00514]** ⌈Availability of GetApplicationID(): Available in Scalability

INVALID\_OSAPPLICATION

to each application) where the caller originally belongs to (was configured to).

*Syntax:* ApplicationType GetApplicationID(

void

*Description:* AreaIdType identifies a peripheral area and is used by the API functions: ReadPeripheralX, WritePeripheralX and ModifyPeripheralX

The availability of the following services is defined in **[Tab. 4](#page-114-0)**. The use of these services

129 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00263]** ⌈If called from category 2 ISR (or Hook routines called inside a category 2 ISR), GetISRID() shall return the identifier of the currently executing ISR.

INVALID\_ISR

*Description:* This service returns the identifier of the currently executing ISR.

*Syntax:* ApplicationType GetCurrentApplicationID(

*Return value:* ApplicationType <identifier of the OS-Application> or

the result of GetApplicationID().

identifier in which the current Task/ISR/hook is executed. ⌋ ( )

currently executing.

INVALID\_OSAPPLICATION

Note that if the caller is not within a CallTrustedFunction() call the value is equal to

*Description:* This service determines the OS-Application where the caller of the service is

**[SWS\_Os\_00798]**⌈ GetCurrentApplicationID() shall return the application

**[SWS\_Os\_00799]** ⌈If no OS-Application is running, GetCurrentApplicationID()

**[SWS\_Os\_00800]** ⌈Availability of GetCurrentApplicationID(): Available in

void

)

None

shall return INVALID\_OSAPPLICATION. ⌋ ( )

Scalability Classes 3 and 4. ⌋ ( )

<span id="page-128-0"></span>**8.4.3 GetISRID**

**[SWS\_Os\_00511]** ⌈

*Service ID[hex]:* 0x01

*Parameters (out):* None

*Parameters (inout):*

⌋ ()

⌋ ( )

*Service name:* GetISRID

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

*Syntax:* ISRType GetISRID(

)

None

*Return value:* ISRType <Identifier of running ISR> or

void

*Service ID[hex]:* 0x27

*Parameters (out):* None

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

130 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00264]** ⌈If its caller is not a category 2 ISR (or Hook routines called inside

**[SWS\_Os\_00515]** ⌈Availability of GetISRID(): Available in all Scalability Classes. ⌋

TrustedFunctionIndexType FunctionIndex,

*Sync/Async:* Depends on called function. If called function is synchronous then service is

FunctionIndex Index of the function to be called.

*Description:* A (trusted or non-trusted) OS-Application uses this service to call a trusted

**[SWS\_Os\_00265]** ⌈ If <FunctionIndex> is a defined function index, CallTrustedFunction() shall call the function <FunctionIndex> out of a list of implementation specific trusted functions with the protection settings of the OS-Application which provides the trusted function AND shall return E\_OK after

The called trusted function must conform to the following C prototype: void

TrustedFunctionIndexType,TrustedFunctionParameterRefType);

(The arguments are the same as the arguments of CallTrustedFunction). Normally, a user will not directly call this service, but it will be part of some

 It is the duty of the called trusted function to check rights of passed parameters, especially if parameters are interpreted as out parameters. It should be noted that the CallTrustedFunction() does not disable timing protection for the task which called the service. This may lead to timing faults (calls of the ProtectionHook()) even inside of a trusted OS-Application. It is

synchronous. May cause rescheduling.

TrustedFunctionParameterRefType FunctionParams

NULL pointer has to be passed.

FunctionParamsPointer to the parameters for the function - specified by the

FunctionIndex - to be called. If no parameters are provided, a

E\_OS\_SERVICEID: No function defined for this index

a category 2 ISR), GetISRID() shall return INVALID\_ISR. ⌋ ( )

*Syntax:* StatusType CallTrustedFunction(

( )

<span id="page-129-0"></span>**8.4.4 CallTrustedFunction**

*Service name:* CallTrustedFunction

)

None

*Return value:* StatusType E\_OK: No Error

**[SWS\_Os\_00312]** ⌈Caveats of CallTrustedFunction():

standard interface, e.g. a standard I/O interface.

TRUSTED\_<name\_of\_the\_trusted\_service>(

function

**[SWS\_Os\_00097]** ⌈

*Service ID[hex]:* 0x02

*Parameters (out):* None

*Parameters (in):*

completion. ⌋ ( )

*Parameters (inout):*

⌋ ()

*Reentrancy:* Reentrant

therefore recommended to use CallTrustedFunction() only for stateless functions (e.g. functions which do not write or do not have internal states) ⌋ ( )

[**SWS\_Os\_00266**] ⌈When CallTrustedFunction() calls the function <FunctionIndex>, that function shall be executed with the same processor mode, memory protection boundaries and the service protection limitations of the OS-Application to which it belongs. The notion of "current application" shall remain that of the calling Task or

Reaction to timing protection can be defined to terminate the OSApplication. If a task is inside CallTrustedFunction() and task rescheduling takes place within the same OSApplication, the newly running higher priority task may cause timing protection and terminate the OSApplication, thus indirectly aborting the trusted function. To avoid this, the scheduling of other Tasks which belong to the same OS-Application as the caller needs to be restricted, as well as the availability of interrupts of the

**[SWS\_Os\_00565]** ⌈ When CallTrustedFunction() is called and the caller of CallTrustedFunction() is supervised with timing protection, the Operating System shall delay any timing protection errors until the CallTrustedFunction() returns to a OsApplication with OsTrustedApplicationDelayTimingViolationCall ==

**[SWS\_Os\_00564]** ⌈ If such a violation is detected inside a nested call sequence of CallTrustedFunction() of a task, the delay shall last until the return of CallTrustedFunction() to an OsApplication with

**[SWS\_Os\_00563]** ⌈The OperatingSystem shall not schedule any other Tasks which belong to the same OS-Application as the non-trusted caller of the service. It shall be done by priority ceiling. Also interrupts of Category 2 which belong to the same OS-

**[SWS\_Os\_00364]** ⌈If CallTrustedFunction() calls the trusted function from a Category 2 ISR context, that function shall continue to run on the same interrupt priority and be allowed to call all system services defined for Category 2 ISR (see

**[SWS\_Os\_00365]** ⌈If CallTrustedFunction() calls the trusted function from a task context, that function shall continue to run on the same priority and be allowed to call

OsTrustedApplicationDelayTimingViolationCall == FALSE.⌋ ( )

Application shall be disabled during the execution of the service.⌋ ( )

all system services defined for tasks (see table in chapter [7.7.3.2\)](#page-70-0). ⌋ ( )

Category 2 ISR. ⌋ ( )

same OS-Application.

table in chapter [7.7.3.2\)](#page-70-0). ⌋ ( )

FALSE.⌋ ( )

131 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

132 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00517]** ⌈Availability of CheckISRMemoryAccess(): Available in Scalability

**[SWS\_Os\_00292]** ⌈If the function index <FunctionIndex> in a call of

E\_OS\_SERVICEID. ⌋ ( )

Classes 3 and 4. ⌋ ( )

**[SWS\_Os\_00512]** ⌈

*Service ID[hex]:* 0x03

*Parameters (out):* None

Classes 3 and 4. ⌋ ( )

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<span id="page-131-0"></span>**8.4.5 CheckISRMemoryAccess**

*Service name:* CheckISRMemoryAccess

)

None

*Syntax:* AccessType CheckISRMemoryAccess( ISRType ISRID,

MemorySizeType Size

ISRID ISR reference

access rights of the ISR on the specified memory area. ⌋ ( )

**[SWS\_Os\_00268]** ⌈If the ISR reference <ISRID> is not valid, CheckISRMemoryAccess() shall yield no access rights. ⌋ ( )

shall yield no access regarding this right. ⌋ ( )

Address Start of memory area Size Size of memory area

*Return value:* AccessType Value which contains the access rights to the memory area. *Description:* This service checks if a memory region is write/read/execute accessible and also returns information if the memory region is part of the stack space.

**[SWS\_Os\_00267]** ⌈If the ISR reference <ISRID> in a call of CheckISRMemoryAccess() is valid, CheckISRMemoryAccess() shall return the

**[SWS\_Os\_00313]** ⌈If an access right (e.g. "read") is not valid for the whole memory area specified in a call of CheckISRMemoryAccess(), CheckISRMemoryAccess()

CallTrustedFunction() is undefined, CallTrustedFunction() shall return

**[SWS\_Os\_00516]** ⌈Availability of CallTrustedFunction(): Available in Scalability

MemoryStartAddressType Address,

133 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

<span id="page-132-0"></span>**8.4.6 CheckTaskMemoryAccess**

*Service name:* CheckTaskMemoryAccess

)

None

*Syntax:* AccessType CheckTaskMemoryAccess( TaskType TaskID,

MemorySizeType Size

TaskID Task reference Address Start of memory area Size Size of memory area

the access rights of the task on the specified memory area. ⌋ ( )

MemoryStartAddressType Address,

*Return value:* AccessType Value which contains the access rights to the memory area. *Description:* This service checks if a memory region is write/read/execute accessible and also returns information if the memory region is part of the stack space.

**[SWS\_Os\_00269]** ⌈If the Task reference <TaskID> in a call of CheckTaskMemoryAccess() is valid, CheckTaskMemoryAccess() shall return

**[SWS\_Os\_00314]** ⌈If an access right (e.g. "read") is not valid for the whole memory area specified in a call of CheckTaskMemoryAccess(),

**[SWS\_Os\_00270]** ⌈If the Task reference <TaskID> in a call of CheckTaskMemoryAccess() is not valid, CheckTaskMemoryAccess() shall

**[SWS\_Os\_00518]** ⌈Availability of CheckTaskMemoryAccess(): Available in

CheckTaskMemoryAccess() shall yield no access regarding this right. ⌋ ( )

**[SWS\_Os\_00513]** ⌈

*Service ID[hex]:* 0x04

*Parameters (out):* None

yield no access rights. ⌋ ( )

Scalability Classes 3 and 4⌋ ( )

<span id="page-132-1"></span>**8.4.7 CheckObjectAccess**

*Service name:* CheckObjectAccess

)

*Syntax:* ObjectAccessType CheckObjectAccess(

void ...

 ApplicationType ApplID, ObjectTypeType ObjectType,

**[SWS\_Os\_00256]** ⌈

*Service ID[hex]:* 0x05

*Parameters (in):*

*Parameters (inout):*

⌋ ()

134 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

ObjectType belongs or

ApplicationType <OS-Application>: the OS-Application to which the object

INVALID\_OSAPPLICATION if the object does not exists

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

None

CheckObjectAccess() shall return ACCESS. ⌋ ( )

CheckObjectAccess() shall return NO\_ACCESS. ⌋ ( )

CheckObjectAccess() shall return NO\_ACCESS. ⌋ ( )

*Syntax:* ApplicationType CheckObjectOwnership(

*Parameters (in):* ObjectType Type of the following parameter

void ...

ObjectTypeType ObjectType,

... The object to be examined

ApplID OS-Application identifier

*Return value:* ObjectAccessType ACCESS if the ApplID has access to the object

*Description:* This service determines if the OS-Applications, given by ApplID, is allowed to use

**[SWS\_Os\_00271]** ⌈If the OS-Application <ApplID> in a call of CheckObjectAccess() has access to the queried object,

**[SWS\_Os\_00272]** ⌈If the OS-Application <ApplID> in a call of CheckObjectAccess() has no access to the queried object,

**[SWS\_Os\_00423]** ⌈If in a call of CheckObjectAccess() the object to be examined is not a valid object OR <ApplID> is invalid OR <ObjectType> is invalid THEN

**[SWS\_Os\_00519]** ⌈Availability of CheckObjectAccess(): Available in Scalability

NO\_ACCESS otherwise

the IDs of a Task, Resource, Counter, Alarm or Schedule Table in API calls.

ObjectType Type of the following parameter ... The object to be examined

*Parameters (in):*

*Parameters (out):* None

Classes 3 and 4. ⌋ ( )

**[SWS\_Os\_00017]** ⌈

*Service ID[hex]:* 0x06

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<span id="page-133-0"></span>**8.4.8 CheckObjectOwnership**

*Service name:* CheckObjectOwnership

)

None

*Parameters (inout):*

⌋ ()

135 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Description:* This service determines to which OS-Application a given Task, ISR, Counter,

**[SWS\_Os\_00273]** ⌈If the object ObjectType specified in a call of CheckObjectOwnership() exists, CheckObjectOwnership() shall return the

**[SWS\_Os\_00274]** ⌈If in a call of CheckObjectOwnership() the specified object ObjectType is invalid OR the argument of the type (the "…") is invalid OR the object does not belong to any OS-Application, CheckObjectOwnership() shall return

**[SWS\_Os\_00520]** ⌈Availability of CheckObjectOwnership():Available in

ScheduleTableType ScheduleTableID,

ScheduleTableID Schedule table to be started

StatusType E\_OK: No Error

valid.

"Now" value on the underlying counter.

processing is started

*Description:* This service starts the processing of a schedule table at "Offset" relative to the

**[SWS\_Os\_00275]** ⌈If the schedule table <ScheduleTableID> in a call of StartScheduleTableRel() is not valid, StartScheduleTableRel() shall

Offset Number of ticks on the counter before the the schedule table

E\_OS\_ID (only in EXTENDED status): ScheduleTableID not

E\_OS\_VALUE (only in EXTENDED status): Offset is greater than (OsCounterMaxAllowedValue - InitialOffset) or is equal to 0.

E\_OS\_STATE: Schedule table was already started.

Alarm or Schedule Table belongs

identifier of the OS-Application to which the object belongs. ⌋ ( )

Scalability Classes 3 and 4 and in multi-core systems. ⌋ ( )

*Syntax:* StatusType StartScheduleTableRel(

TickType Offset

INVALID\_OSAPPLICATION. ⌋ ( )

<span id="page-134-0"></span>**8.4.9 StartScheduleTableRel**

*Service name:* StartScheduleTableRel

)

None

**[SWS\_Os\_00347]** ⌈

*Service ID[hex]:* 0x07

*Parameters (out):* None

return E\_OS\_ID. ⌋ ( )

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋ ()

136 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

Start Absolute counter tick value at which the schedule table is started

E\_OS\_ID (only in EXTENDED status): ScheduleTableID not

**[SWS\_Os\_00452]** ⌈If the schedule table <ScheduleTableID> in a call of StartScheduleTableRel() is implicitely synchronized (OsScheduleTblSyncStrategy = IMPLICIT), StartScheduleTableRel()

**[SWS\_Os\_00332]** ⌈If <Offset> in a call of StartScheduleTableRel() is zero

**[SWS\_Os\_00276]** ⌈If the offset <Offset>) is greater than OsCounterMaxAllowedValue of the underlying counter minus the Initial Offset,

**[SWS\_Os\_00277]** ⌈If the schedule table <ScheduleTableID> in a call of StartScheduleTableRel() is not in the state SCHEDULETABLE\_STOPPED,

**[SWS\_Os\_00278]** ⌈If the input parameters of StartScheduleTableRel() are valid and the state of schedule table <ScheduleTableID> is SCHEDULETABLE\_STOPPED, then StartScheduleTableRel() shall start the processing of a schedule table <ScheduleTableID>. The Initial Expiry Point shall be processed after <Offset> + Initial Offset ticks have elapsed on the underlying counter. The state of <ScheduleTableID> is set to SCHEDULETABLE\_RUNNING before the

**[SWS\_Os\_00521]** ⌈Availability of StartScheduleTableRel(): Available in all

ScheduleTableType ScheduleTableID,

StartScheduleTableRel() shall return E\_OS\_VALUE. ⌋ ( )

StartScheduleTableRel() shall return E\_OS\_VALUE. ⌋ ( )

StartScheduleTableRel() shall return E\_OS\_STATE. ⌋ ( )

shall return E\_OS\_ID. ⌋ ( )

service returns to the caller. ⌋ ( )

<span id="page-135-0"></span>**8.4.10StartScheduleTableAbs**

*Service name:* StartScheduleTableAbs

)

None

*Return value:* StatusType E\_OK: No Error

*Syntax:* StatusType StartScheduleTableAbs(

TickType Start

*Parameters (in):* ScheduleTableID Schedule table to be started

Scalability Classes. ⌋ ( )

**[SWS\_Os\_00358]** ⌈

*Service ID[hex]:* 0x08

*Parameters (out):* None

*Parameters (inout):*

E\_OS\_VALUE (only in EXTENDED status): "Start" is greater

E\_OS\_STATE: Schedule table was already started

than OsCounterMaxAllowedValue

*Description:* This service starts the processing of a schedule table at an absolute value "Start"

**[SWS\_Os\_00348]** ⌈If the schedule table <ScheduleTableID> in a call of StartScheduleTableAbs() is not valid, StartScheduleTableAbs() shall

**[SWS\_Os\_00349]** ⌈If the <Start> in a call of StartScheduleTableAbs() is greater than the OsCounterMaxAllowedValue of the underlying counter,

**[SWS\_Os\_00350]** ⌈If the schedule table <ScheduleTableID> in a call of StartScheduleTableAbs() is not in the state SCHEDULETABLE\_STOPPED,

**[SWS\_Os\_00351]** ⌈If the input parameters of StartScheduleTableAbs() are valid and <ScheduleTableID> is in the state SCHEDULETABLE\_STOPPED, StartScheduleTableAbs() shall start the processing of schedule table <ScheduleTableID> when the underlying counter next equals <Start> and shall set

- SCHEDULETABLE\_RUNNING\_AND\_SYNCHRONOUS (for implicitly synchronized schedule

before returning to the user. (The Initial Expiry Point will be processed when the

**[SWS\_Os\_00522]** ⌈Availability of StartScheduleTableAbs(): Available in all

- SCHEDULETABLE\_RUNNING (for a non-synchronized / Explicitly synchronized

137 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

ScheduleTableType ScheduleTableID

valid

on the underlying counter.

StartScheduleTableAbs() shall return E\_OS\_VALUE. ⌋ ( )

StartScheduleTableAbs() shall return E\_OS\_STATE. ⌋ ( )

underlying counter next equals <Start>+Initial Offset). ⌋ ( )

⌋ ()

return E\_OS\_ID. ⌋ ( )

the state of <ScheduleTableID> to

schedule table) OR

Scalability Classes. ⌋ ( )

**[SWS\_Os\_00006]** ⌈

*Service ID[hex]:* 0x09

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<span id="page-136-0"></span>**8.4.11StopScheduleTable**

*Service name:* StopScheduleTable

)

*Syntax:* StatusType StopScheduleTable(

*Parameters (in):* ScheduleTableID Schedule table to be stopped

table)

E\_OS\_ID (only in EXTENDED status): ScheduleTableID not

E\_OS\_NOFUNC: Schedule table was already stopped

138 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

not valid

*Parameters (inout):*

*Return value:*

E\_OS\_ID. ⌋ ( )

Scalability Classes. ⌋ ( )

**[SWS\_Os\_00191]** ⌈

*Service ID[hex]:* 0x0a

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<span id="page-137-0"></span>**8.4.12 NextScheduleTable**

*Service name:* NextScheduleTable

)

None

*Syntax:* StatusType NextScheduleTable(

⌋ ()

*Parameters (out):* None

None

StatusType E\_OK: No Error

while the schedule table is running.

StopScheduleTable() shall return E\_OS\_NOFUNC. ⌋ ( )

processing any further expiry points and) shall return E\_OK. ⌋ ( )

*Parameters (in):* ScheduleTableID\_From Currently processed schedule table

StatusType E\_OK: No error

valid.

*Description:* This service cancels the processing of a schedule table immediately at any point

**[SWS\_Os\_00279]** ⌈If the schedule table identifier <ScheduleTableID> in a call of StopScheduleTable() is not valid, StopScheduleTable() shall return

**[SWS\_Os\_00280]** ⌈If the schedule table with identifier <ScheduleTableID> is in state SCHEDULETABLE\_STOPPED when calling StopScheduleTable(),

**[SWS\_Os\_00281]** ⌈If the input parameters of StopScheduleTable() are valid, StopScheduleTable()shall set the state of <ScheduleTableID> to SCHEDULETABLE\_STOPPED and (stop the schedule table <ScheduleTableID> from

**[SWS\_Os\_00523]** ⌈Availability of StopScheduleTable(): Available in all

 ScheduleTableType ScheduleTableID\_From, ScheduleTableType ScheduleTableID\_To

ScheduleTableID\_To Schedule table that provides its series of expiry points

E\_OS\_ID (only in EXTENDED status):

ScheduleTableID\_From or ScheduleTableID\_To

E\_OS\_NOFUNC: ScheduleTableID\_From not started

E\_OS\_STATE: ScheduleTableID\_To is started or next

*Description:* This service switches the processing from one schedule table to another schedule

**[SWS\_Os\_00282]** ⌈If the input parameter <ScheduleTableID\_From> or <ScheduleTableID\_To> in a call of NextScheduleTable() is not valid,

**[SWS\_Os\_00330]** ⌈If in a call of NextScheduleTable() schedule table <ScheduleTableID\_To> is driven by different counter than schedule table <ScheduleTableID\_From> then NextScheduleTable() shall return an error

**[SWS\_Os\_00283]** ⌈If the schedule table <ScheduleTableID\_From> in a call of NextScheduleTable() is in state SCHEDULETABLE\_STOPPED OR in state SCHEDULETABLE\_NEXT, NextScheduleTable() shall leave the state of <ScheduleTable\_From> and <ScheduleTable\_To> unchanged and return

**[SWS\_Os\_00309]** ⌈If the schedule table <ScheduleTableID\_To> in a call of NextScheduleTable() is not in state SCHEDULETABLE\_STOPPED, NextScheduleTable() shall leave the state of <ScheduleTable\_From> and

**[SWS\_Os\_00484]** ⌈If OsScheduleTblSyncStrategy of <ScheduleTableID\_To> in a call of NextScheduleTable() is not equal to the OsScheduleTblSyncStrategy of <ScheduleTableID\_From> then

**[SWS\_Os\_00284]** ⌈If the input parameters of NextScheduleTable() are valid then NextScheduleTable() shall start the processing of schedule table <ScheduleTableID\_To> <ScheduleTableID\_From>.FinalDelay ticks after the Final Expiry Point on <ScheduleTableID\_From> is processed and shall return E\_OK. NextScheduleTable() shall process the Initial Expiry Point on <ScheduleTableID\_To> at <ScheduleTableID\_From>.Final Delay + <ScheduleTable\_To>.Initial Offset ticks after the Final Expiry Point on

<ScheduleTable\_To> unchanged and return E\_OS\_STATE. ⌋ ( )

NextScheduleTable() shall return E\_OS\_ID. ⌋ ( )

<ScheduleTableID\_From> is processed . ⌋ ( )

SCHEDULETABLE\_STOPPED. ⌋ ( )

table.

NextScheduleTable() shall return E\_OS\_ID. ⌋ ( )

⌋ (SRS\_Os\_00099)

E\_OS\_ID. ⌋ ( )

E\_OS\_NOFUNC. ⌋ ( )

139 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00324]** ⌈If the input parameters of NextScheduleTable() are valid AND the <ScheduleTableID\_From> already has a "next" schedule table then NextScheduleTable()shall replace the previous "next" schedule table with <ScheduleTableID\_To> and shall change the old "next" schedule table state to

140 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00389]** ⌈If <ScheduleTableID> in a call of StartScheduleTableSynchron() is valid, StartScheduleTableSynchron() shall set the state of <ScheduleTableID> to SCHEDULETABLE\_WAITING and start the

**[SWS\_Os\_00505]** ⌈If OsScheduleTblSyncStrategy of the schedule tables <ScheduleTableID\_From> and <ScheduleTableID\_To> in a call of NextScheduleTable() is EXPLICIT and the Operating System module already synchronizes <ScheduleTableID\_From>, NextScheduleTable() shall continue

**[SWS\_Os\_00453]** ⌈If the <ScheduleTableID\_From> in a call of NextScheduleTable() is stopped, NextScheduleTable() shall not start the

**[SWS\_Os\_00524]** ⌈Availability of NextScheduleTable(): Available in all

"next" schedule table and change its state to SCHEDULETABLE\_STOPPED. ⌋ ( )

ScheduleTableType ScheduleTableID

E\_OS\_ID (only in EXTENDED status): ScheduleTableID not

E\_OS\_STATE: Schedule table was already started

synchonization after the start of processing <ScheduleTableID\_To>.⌋ ( )

Scalability Classes. ⌋ ( )

**[SWS\_Os\_00201]** ⌈

*Service ID[hex]:* 0x0b

*Parameters (out):* None

⌋ (SRS\_Os\_11002)

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<span id="page-139-0"></span>**8.4.13StartScheduleTableSynchron**

)

None

*Service name:* StartScheduleTableSynchron

*Syntax:* StatusType StartScheduleTableSynchron(

*Parameters (in):* ScheduleTableID Schedule table to be started

StatusType E\_OK: No Error

StartScheduleTableSynchron() shall return E\_OS\_ID. ⌋ ( )

StartScheduleTableSynchron() shall return E\_OS\_STATE. ⌋ ( )

valid

*Description:* This service starts an explicitly synchronized schedule table synchronously.

**[SWS\_Os\_00387]** ⌈If in a call of StartScheduleTableSynchron() the schedule table <ScheduleTableID> is not valid OR the schedule table <ScheduleTableID> is not explicitly synchronized (OsScheduleTblSyncStrategy != EXPLICIT)

**[SWS\_Os\_00388]** ⌈If the schedule table <ScheduleTableID> in a call of StartScheduleTableSynchron()is not in the state SCHEDULETABLE\_STOPPED,

141 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

processing of schedule table <ScheduleTableID> after the synchronization count of the schedule table is set via SyncScheduleTable(). The Initial Expiry Point shall be processed when (Duration-SyncValue)+InitialOffset ticks have elapsed on the

SyncValue is the <Value> parameter passed to the SyncScheduleTable()

InitialOffset is the shortest expiry point offset in <ScheduleTableID>⌋ ( )

**[SWS\_Os\_00525]** ⌈Availability of StartScheduleTableSynchron(): Available in

ScheduleTableType ScheduleTableID,

Value The current value of the synchronization counter

was not valid or schedule

SCHEDULETABLE\_STOPPED

*Description:* This service provides the schedule table with a synchronization count and start

**[SWS\_Os\_00454]** ⌈If the <ScheduleTableID> in a call of SyncScheduleTable() is not valid OR schedule table can not be explicitely synchronized (OsScheduleTblSyncStrategy is not equal to EXPLICIT)

OsScheduleTblSyncStrategy = IMPLICIT)

E\_OS\_ID (only in EXTENDED status): The ScheduleTableID

table can not be synchronized (OsScheduleTblSyncStrategy not

E\_OS\_VALUE (only in EXETENDED status): The <Value> is out

E\_OS\_STATE: The state of schedule table <ScheduleTableID>

Duration is <ScheduleTableID>.OsScheduleTableDuration

synchronization counter where:

Scalability Classes 2 and 4. ⌋ ( )

*Service name:* SyncScheduleTable

)

None

synchronization.

SyncScheduleTable() shall return E\_OS\_ID. ⌋ ( )

*Syntax:* StatusType SyncScheduleTable(

TickType Value

*Parameters (in):* ScheduleTableID Schedule table to be synchronized

StatusType E\_OK: No errors

set or

of range

is equal to

<span id="page-140-0"></span>**8.4.14SyncScheduleTable**

**[SWS\_Os\_00199]** ⌈

*Service ID[hex]:* 0x0c

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Os\_11002)

142 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00362]** ⌈If SetScheduleTableAsync() is called for a running schedule table, the Operating System module shall stop further synchronization until a

**[SWS\_Os\_00323]** ⌈If SetScheduleTableAsync() is called for a running schedule table the Operating System module shall continue to process expiry points on the

E\_OS\_ID (only in EXTENDED status): Invalid ScheduleTableID

**[SWS\_Os\_00455]** ⌈If the <Value> in a call of SyncScheduleTable() is greater or equal than the OsScheduleTableDuration, SyncScheduleTable() shall return

**[SWS\_Os\_00456]** ⌈If the state of the schedule table <ScheduleTableID> in a call of SyncScheduleTable() is equal to SCHEDULETABLE\_STOPPED or

**[SWS\_Os\_00457]** ⌈If the parameters in a call of SyncScheduleTable() are valid, SyncScheduleTable() shall provide the Operating System module with the current synchronization count for the given schedule table. (It is used to synchronize

**[SWS\_Os\_00526]** ⌈Availability of SyncScheduleTable(): Available in Scalability

ScheduleTableType ScheduleTableID

*Parameters (in):* ScheduleTableID Schedule table for which status is requested

*Description:* This service stops synchronization of a schedule table.

SCHEDULETABLE\_NEXT SyncScheduleTable() shall return E\_OS\_STATE. ⌋ ( )

the processing of the schedule table to the synchronization counter.) ⌋ ( )

E\_OS\_VALUE. ⌋ ( )

Classes 2 and 4. ⌋ ( )

**[SWS\_Os\_00422]** ⌈

*Service ID[hex]:* 0x0d

*Parameters (out):* None

schedule table. ⌋ ( )

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<span id="page-141-0"></span>**8.4.15SetScheduleTableAsync**

*Service name:* SetScheduletableAsync

)

None

*Return value:* StatusType E\_OK: No Error

SyncScheduleTable() call is made. ⌋ ( )

*Syntax:* StatusType SetScheduletableAsync(

143 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00353]** ⌈If the schedule table <ScheduleTableID> in a call of GetScheduleTableStatus() was used in a NextScheduleTable() call AND

**[SWS\_Os\_00289]** ⌈If the schedule table <ScheduleTableID> in a call of GetScheduleTableStatus() is NOT started, GetScheduleTableStatus() shall pass back SCHEDULETABLE\_STOPPED via the reference parameter

**[SWS\_Os\_00458]** ⌈If OsScheduleTblSyncStrategy of <ScheduleTableID> in a call of SetScheduleTableAsync() is not equal to EXPLICIT OR if <ScheduleTableID> is

**[SWS\_Os\_00483]** ⌈If the current state of the <ScheduleTableID> in a call of SetScheduleTableAsync() equals to SCHEDULETABLE\_STOPPED, SCHEDULETABLE\_NEXT or SCHEDULETABLE\_WAITING then

**[SWS\_Os\_00300]** ⌈If the current state of <ScheduleTableID> in a call of SetScheduleTableAsync() equals SCHEDULETABLE\_RUNNING\_AND\_SYNCHRONOUS (or SCHEDULETABLE\_RUNNING) then SetScheduleTableAsync() shall set (or keep in case of SCHEDULETABLE\_RUNNING) the status of <ScheduleTableID> to

**[SWS\_Os\_00527]** ⌈Availability of SetScheduleTableAsync(): Available in

ScheduleTableType ScheduleTableID,

*Parameters (in):* ScheduleTableID Schedule table for which status is requested

*Description:* This service queries the state of a schedule table (also with respect to

*Parameters (out):* ScheduleStatus Reference to ScheduleTableStatusType

ScheduleTableStatusRefType ScheduleStatus

E\_OS\_ID (only in EXTENDED status): Invalid ScheduleTableID

invalid then SetScheduleTableAsync() shall return E\_OS\_ID. ⌋ ( )

SetScheduleTableAsync() shall return E\_OS\_STATE. ⌋ ( )

SCHEDULETABLE\_RUNNING. ⌋ ( )

Scalability Classes 2 and 4. ⌋ ( )

<span id="page-142-0"></span>**8.4.16 GetScheduleTableStatus**

*Service name:* GetScheduleTableStatus

)

None

*Return value:* StatusType E\_OK: No Error

<ScheduleStatus> AND shall return E\_OK. ⌋ ( )

synchronization).

*Syntax:* StatusType GetScheduleTableStatus(

**[SWS\_Os\_00227]** ⌈

*Service ID[hex]:* 0x0e

⌋ (SRS\_Os\_11002)

*Parameters (inout):*

144 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

waits for the end of the current schedule table, GetScheduleTableStatus() shall return SCHEDULETABLE\_NEXT via the reference parameter <ScheduleStatus> AND

**[SWS\_Os\_00354]** ⌈If the schedule table <ScheduleTableID> in a call of GetScheduleTableStatus() is configured with explicit synchronization AND <ScheduleTableID> was started with StartScheduleTableSynchron()AND no synchronization count was provided to the Operating System, GetScheduleTableStatus() shall return SCHEDULETABLE\_WAITING via the

**[SWS\_Os\_00290]** ⌈If the schedule table <ScheduleTableID> in a call of GetScheduleTableStatus() is started AND synchronous, GetScheduleTableStatus() shall pass back SCHEDULETABLE\_RUNNING\_AND\_SYNCHRONOUS via the reference parameter

**[SWS\_Os\_00291]** ⌈If the schedule table <ScheduleTableID> in a call of GetScheduleTableStatus() is started AND NOT synchronous (deviation is not within the precision interval OR the schedule table has been set asynchronous), GetScheduleTableStatus() shall pass back SCHEDULETABLE\_RUNNING via the

**[SWS\_Os\_00293]** ⌈If the identifier <ScheduleTableID> in a call of GetScheduleTableStatus() is NOT valid, GetScheduleTableStatus() shall

**[SWS\_Os\_00528]** ⌈Availability of GetScheduleTableStatus():Available in all

reference parameter <ScheduleStatus> AND shall return E\_OK. ⌋ ( )

reference parameter ScheduleStatus AND shall return E\_OK. ⌋ ( )

<ScheduleStatus> AND shall return E\_OK. ⌋ ( )

shall return E\_OK. ⌋ ( )

return E\_OS\_ID. ⌋ ( )

Scalability Classes. ⌋ ( )

<span id="page-143-0"></span>**8.4.17 IncrementCounter**

*Service name:* IncrementCounter

)

None

*Return value:* StatusTypeE\_OK: No errors

*Syntax:* StatusType IncrementCounter(

*Sync/Async:* Synchronous, may cause rescheduling

*Parameters (in):* CounterID The Counter to be incremented

CounterType CounterID

**[SWS\_Os\_00399]** ⌈

*Service ID[hex]:* 0x0f

*Parameters (out):* None

*Parameters (inout):*

*Reentrancy:* Reentrant

E\_OS\_ID (only in EXTENDED status): The CounterID was not valid or counter is implemented in hardware and can not be incremented by

software

**[SWS\_Os\_00285]** ⌈If the input parameter <CounterID> in a call of IncrementCounter() is not valid OR the counter is a hardware counter,

**[SWS\_Os\_00286]** ⌈If the input parameter of IncrementCounter() is valid, IncrementCounter() shall increment the counter <CounterID> by one (if any alarm connected to this counter expires, the given action, e.g. task activation, is

**[SWS\_Os\_00321]** ⌈If in a call of IncrementCounter() an error happens during the execution of an alarm action, e.g. E\_OS\_LIMIT caused by a task activation, IncrementCounter() shall call the error hook(s), but the IncrementCounter()

**[SWS\_Os\_00529]** ⌈Caveats of IncrementCounter(): If called from a task,

**[SWS\_Os\_00530]** ⌈Availability of IncrementCounter(): Available in all Scalability

*Description:* This service increments a software counter.

IncrementCounter() shall return E\_OS\_ID. ⌋ ( )

done) and shall return E\_OK. ⌋ (SRS\_Os\_11020)

service itself shall return E\_OK. ⌋ ( )

rescheduling may take place. ⌋ ( )

*Service name:* GetCounterValue

)

None

*Syntax:* StatusType GetCounterValue(

 CounterType CounterID, TickRefType Value

*Parameters (in):* CounterID The Counter which tick value should be read

*Parameters (out):* Value Contains the current tick value of the counter

valid

StatusType E\_OK: No errors

user drives counter).

Classes. ⌋ ( )

<span id="page-144-0"></span>**8.4.18 GetCounterValue**

**[SWS\_Os\_00383]** ⌈

*Service ID[hex]:* 0x10

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋ ()

145 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

hardware timer ticks if counter is driven by hardware or the software ticks when

*Description:* This service reads the current count value of a counter (returning either the

E\_OS\_ID (only in EXTENDED status): The <CounterID> was not

146 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00381]** ⌈If the input parameter <CounterID> in a call of

GetElapsedValue() is not valid GetElapsedValue() shall return E\_OS\_ID. ⌋ ( )

**[SWS\_Os\_00376]** ⌈If the input parameter <CounterID> in a call of GetCounterValue() is not valid, GetCounterValue() shall return E\_OS\_ID. ⌋ ( )

**[SWS\_Os\_00377]** ⌈If the input parameter <CounterID> in a call of GetCounterValue() is valid, GetCounterValue() shall return the current tick

**[SWS\_Os\_00531]** ⌈Caveats of GetCounterValue(): Note that for counters of OsCounterType = HARDWARE the real timer value (the – possibly adjusted – hardware value, see [SWS\\_Os\\_00384\)](#page-38-2) is returned, whereas for counters of

**[SWS\_Os\_00532]** ⌈Availability of GetCounterValue(): Available in all Scalability

Value in: the previously read tick value of the counter

out: the current tick value of the counter

E\_OS\_ID (only in EXTENDED status): The CounterID was not

E\_OS\_VALUE (only in EXTENDED status): The given Value was

OsCounterType = SOFTWARE the current "software" tick value is returned. ⌋ ( )

value of the counter via <Value> and return E\_OK. ⌋ (SRS\_Frt\_00033)

⌋ (SRS\_Frt\_00025)

Classes. ⌋ ( )

<span id="page-145-0"></span>**8.4.19 GetElapsedValue**

*Service name:* GetElapsedValue

)

*Syntax:* StatusType GetElapsedValue(

*Parameters (in):* CounterID The Counter to be read

 CounterType CounterID, TickRefType Value,

TickRefType ElapsedValue

*Parameters (out):* ElapsedValue The difference to the previous read value

valid

not valid

*Description:* This service gets the number of ticks between the current tick value and a

StatusType E\_OK: No errors

previously read tick value.

**[SWS\_Os\_00392]** ⌈

*Service ID[hex]:* 0x11

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Frt\_00025)

147 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

terminating <Application> *Description:* This service terminates the OS-Application to which the calling Task/Category 2

ISR/application specific error hook belongs.

**[SWS\_Os\_00391]** ⌈If the <Value> in a call of GetElapsedValue() is larger than the max allowed value of the <CounterID>, GetElapsedValue() shall return

**[SWS\_Os\_00382]** ⌈If the input parameters in a call of GetElapsedValue() are valid, GetElapsedValue() shall return the number of elapsed ticks since the given

**[SWS\_Os\_00460]** ⌈GetElapsedValue() shall return the current tick value of the

**[SWS\_Os\_00533]** ⌈Caveats of GetElapsedValue():If the timer already passed the <Value> value a second (or multiple) time, the result returned is wrong. The reason is

**[SWS\_Os\_00534]** ⌈Availability of GetElapsedValue(): Available in all Scalability

Application The identifier of the OS-Application to be terminated. If the caller

NO\_RESTART if OS-Application shall not be restarted.

RestartOption Either RESTART for doing a restart of the OS-Application or

NO\_RESTART (only in EXTENDED status)

<Application> (only in EXTENDED status)

belongs to <Application> the call results in a self termination.

E\_OS\_ID: <Application> was not valid (only in EXTENDED status) E\_OS\_VALUE: <RestartOption> was neither RESTART nor

E\_OS\_ACCESS: The caller does not have the right to terminate

E\_OS\_STATE: The state of <Application> does not allow

<Value> value via <ElapsedValue> and shall return E\_OK. ⌋ (SRS\_Frt\_00034)

that the service can not detect such a relative overflow. ⌋ ( )

*Syntax:* StatusType TerminateApplication(

StatusType E\_OK: No errors

 ApplicationType Application, RestartType RestartOption

E\_OS\_VALUE. ⌋ ( )

Classes. ⌋ ( )

**[SWS\_Os\_00258]** ⌈

*Service ID[hex]:* 0x12

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<span id="page-146-0"></span>**8.4.20 TerminateApplication**

*Service name:* TerminateApplication

)

None

counter in the <Value> parameter. ⌋ ( )

148 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

OS-Application. Tasks and interrupts that are owned by a non-trusted application can

If no applications are configured the implementation shall make sure that this

Tasks and interrupts that are owned by a trusted application can terminate any

**[SWS\_Os\_00493]** ⌈If the input parameter <Application> in a call of TerminateApplication() is not valid TerminateApplication() shall return

**[SWS\_Os\_00459]** ⌈If the <RestartOption> in a call of TerminateApplication() is

**[SWS\_Os\_00494]** ⌈If the input parameter <Application> in a call of TerminateApplication() is valid AND the caller belongs to a non-trusted OS-Application AND the caller does not belong to <Application>

**[SWS\_Os\_00507]** ⌈If the state of <Application> in a call of TerminateApplication() is APPLICATION\_TERMINATED

**[SWS\_Os\_00508]** ⌈If the state of <Application> in a call of TerminateApplication() is APPLICATION\_RESTARTING and the caller does not belong to the <Application> then TerminateApplication() shall return

**[SWS\_Os\_00548]** ⌈If the state of <Application> in a call of TerminateApplication() is APPLICATION\_RESTARTING AND the caller does belong to the <Application> AND the <RestartOption> is equal RESTART then

**[SWS\_Os\_00287]** ⌈If the parameters in a call of TerminateApplication() are valid and the above criteria are met TerminateApplication() shall terminate <Application> (i.e. to kill all tasks, disable the interrupt sources of those ISRs which belong to the OS-Application and free all other OS resources associated with the application) AND shall activate the configured OsRestartTask of <Application> if <RestartOption> equals RESTART. If no OsRestartTask is configured, no restart shall happen. If the <Application> is restarted, its state is set to APPLICATION\_RESTARTING otherwise to APPLICATION\_TERMINATED. If the caller belongs to <Application> TerminateApplication() shall not return, otherwise it

invalid, TerminateApplication() shall return E\_OS\_VALUE. ⌋ ( )

TerminateApplication() shall return E\_OS\_ACCESS. ⌋ ( )

TerminateApplication() shall return E\_OS\_STATE. ⌋ ( )

TerminateApplication() shall return E\_OS\_STATE. ⌋ ( )

**[SWS\_Os\_00535]** ⌈Caveats of TerminateApplication():

only terminate their owning OS-Application. ⌋ ( )

E\_OS\_ID. ⌋ ( )

E\_OS\_STATE. ⌋ ( )

shall return E\_OK.⌋ ( )

service is not available.

149 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

Note: Although trusted OS-Application can be forcibly terminated by Tasks/Interrupts of other trusted OS-Applications it is not recommended. This may have further impacts, e.g. to users who are currently part of such an OS-Application via a

**[SWS\_Os\_00536]** ⌈Availability of TerminateApplication(): Available in

APPLICATION\_RESTARTING to APPLICATION\_ACCESSIBLE.

**[SWS\_Os\_00497]** ⌈If the state of the OS-Application of the caller of AllowAccess() is not APPLICATION\_RESTARTING AllowAccess() shall return

**[SWS\_Os\_00498]** ⌈If the state of the OS-Application of the caller of AllowAccess() is APPLICATION\_RESTARTING, AllowAccess() shall set the state to APPLICATION\_ACCESSIBLE and allow other OS-Applications to access the

**[SWS\_Os\_00547]** ⌈Availability of AllowAccess(): Available in Scalability Classes 3

E\_OS\_STATE:The OS-Application of the caller is in the wrong

CallTrustedFunction() call.

Scalability Classes 3 and 4. ⌋ ( )

*Service name:* AllowAccess

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

*Syntax:* StatusType AllowAccess( void

)

None

StatusType E\_OK: No errors

configured objects of the callers OS-Application. ⌋ ( )

*Syntax:* StatusType GetApplicationState(

state *Description:* This service sets the own state of an OS-Application from

<span id="page-148-0"></span>**8.4.21 AllowAccess**

**[SWS\_Os\_00501]** ⌈

*Service ID[hex]:* 0x13

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

E\_OS\_STATE. ⌋ ( )

and 4. ⌋ ( )

<span id="page-148-1"></span>**8.4.22 GetApplicationState**

*Service name:* GetApplicationState

**[SWS\_Os\_00499]** ⌈

⌋ ()

E\_OS\_ID: <Application> is not valid (only in EXTENDED status)

150 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

The function GetNumberOfActivatedCores shall be callable from within a TASK

*Return value:* uint32 Number of cores activated by the StartCore function (see below) *Description:* The function returns the number of cores activated by the StartCore function.

 ApplicationType Application, ApplicationStateRefType Value

*Parameters (in):* Application The OS-Application from which the state is requested

**[SWS\_Os\_00495]** ⌈If the <Application> in a call of GetApplicationState() is not

**[SWS\_Os\_00496]** ⌈If the parameters in a call of GetApplicationState() are valid, GetApplicationState() shall return the state of OS-Application

**[SWS\_Os\_00537]** ⌈Availability of GetApplicationState(): Available in Scalability

*Description:* This service returns the current state of an OS-Application.

*Parameters (out):* Value The current state of the application

valid GetApplicationState() shall return E\_OS\_ID. ⌋ ( )

)

None

*Return value:* StatusType E\_OK: No errors

*Service ID[hex]:* 0x14

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<Application> in <Value>.⌋ ( )

<span id="page-149-0"></span>**8.4.23 GetNumberOfActivatedCores**

)

None

*Service name:* GetNumberOfActivatedCores

void

*Syntax:* uint32 GetNumberOfActivatedCores(

This function might be a macro.

and an ISR cat 2. Otherwise the behavior is unspecified.

Classes 3 and 4. ⌋ ( )

**[SWS\_Os\_00672]** ⌈

*Service ID[hex]:* 0x15

*Parameters (out):* None

⌋ (SRS\_Os\_80001)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

151 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Description:* It is not supported to call this function after StartOS(). The function starts the core

Status Return value of the function in extended status:

E\_OS\_STATE: The Core is already activated.

Return value of the function in standard status

E\_OS\_ACCESS: The function was called after starting the OS.

specified by the parameter CoreID. The OUT parameter allows the caller to check whether the operation was successful or not. If a core is started by means of this

E\_OS\_ID: Core ID is invalid.

E\_OK: No Error

E\_OK: No Error

function StartOS shall be called on the core.

**[SWS\_Os\_00673]** ⌈The return value of GetNumberOfActivatedCores shall be

less or equal to the configured value of "OsNumberOfCores". ⌋ (SRS\_Os\_80001)

*Return value:* CoreIdType The return value is the unique ID of the core.

**[SWS\_Os\_00675]** ⌈The function GetCoreID shall return the unique logical CoreID of the core on which the function is called. The mapping of physical cores to logical

*Description:* The function returns a unique core identifier.

CoreIDs is implementation specific. ⌋ (SRS\_Os\_80001)

 CoreIdType CoreID, StatusType\* Status

<span id="page-150-0"></span>**8.4.24 GetCoreID**

**[SWS\_Os\_00674]** ⌈

*Service ID[hex]:* 0x16

*Parameters (out):* None

⌋ (SRS\_Os\_80001)

<span id="page-150-1"></span>**8.4.25StartCore**

**[SWS\_Os\_00676]** ⌈

*Service ID[hex]:* 0x17

*Parameters (inout):*

*Parameters (out):*

*Return value:* None

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* StartCore

*Syntax:* void StartCore(

)

*Parameters (in):* CoreID Core identifier

None

*Parameters (inout):*

*Service name:* GetCoreID

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

*Syntax:* CoreIdType GetCoreID( void

)

None

152 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

Status Return value of the function in standard status:

*Description:* The function starts the core specified by the parameter CoreID. It is allowed to call

StartNonAutosarCore. Otherwise the behaviour is unspecified.

E\_OS\_STATE: The Core is already activated.

Return value of the function in extended status

The OUT parameter allows the caller to check whether the operation was successful or not. It is not allowed to call StartOS on cores activated by

E\_OS\_ID: Core ID is invalid.

E\_OK: No Error

E\_OK: No Error

this function after StartOS().

⌋ (SRS\_Os\_80006, SRS\_Os\_80026, SRS\_Os\_80027)

⌋ (SRS\_Os\_80006, SRS\_Os\_80026, SRS\_Os\_80027)

SRS\_Os\_80026, SRS\_Os\_80027)

<span id="page-151-0"></span>**8.4.26StartNonAutosarCore**

*Service name:* StartNonAutosarCore

)

*Parameters (in):* CoreID Core identifier

None

*Syntax:* void StartNonAutosarCore(

**[SWS\_Os\_00682]** ⌈

*Service ID[hex]:* 0x18

*Parameters (inout):*

*Parameters (out):*

*Return value:* None

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**[SWS\_Os\_00677]** ⌈The function StartCore shall start one core that shall run under

the control of the AUTOSAR OS. ⌋ (SRS\_Os\_80006, SRS\_Os\_80026, SRS\_Os\_80027)

**[SWS\_Os\_00678]** ⌈Calls to the StartCore function after StartOS() shall

**[SWS\_Os\_00679]** ⌈If the parameter CoreIDs refers to a core that was already started by the function StartCore the related core is ignored and E\_OS\_STATE

**[SWS\_Os\_00680]** ⌈If the parameter CoreID refers to a core that was already started by the function StartNonAutosarCore the related core is ignored and E\_OS\_STATE shall be returned. ⌋ (SRS\_Os\_80006, SRS\_Os\_80026, SRS\_Os\_80027)

**[SWS\_Os\_00681]** ⌈There is no call to the ErrorHook() if an error occurs during

shall be returned. ⌋ (SRS\_Os\_80006, SRS\_Os\_80026, SRS\_Os\_80027)

StartCore();⌋ (SRS\_Os\_80006, SRS\_Os\_80026, SRS\_Os\_80027)

 CoreIdType CoreID, StatusType\* Status

return with E\_OS\_ACCESS and the core shall not be started. ⌋ (SRS\_Os\_80006,

153 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00683]** ⌈The function StartNonAutosarCore shall start a core that is not controlled by the AUTOSAR OS. ⌋ (SRS\_Os\_80006, SRS\_Os\_80026, SRS\_Os\_80027)

**[SWS\_Os\_00685]** ⌈If the parameter CoreID refers to an unknown core the function

**[SWS\_Os\_00684]** ⌈If the parameter CoreID refers to a core that was already started by the function StartNonAutosarCore has no effect and sets "Status" to

StartNonAutosarCore has no effect and sets "Status" to E\_OS\_ID. ⌋

SpinlockIdType SpinlockId

accessed.

*Parameters (in):* SpinlockId The value refers to the spinlock instance that shall be locked.

StatusType E\_OK - In standard and extended status : No Error

*Description:* GetSpinlock tries to occupy a spin-lock variable. If the function returns, either the

**[SWS\_Os\_00687]** ⌈The function GetSpinlock shall occupy a spinlock. If the spinlock is already occupied the function shall busy wait until the spinlock becomes

**[SWS\_Os\_00688]** ⌈The function GetSpinlock shall return E\_OK if no error was detected. The spinlock is now occupied by the calling TASK/ISR2 on the calling core.

E\_OS\_ID - In extended status: The SpinlockId is invalid

TASK on the same core. This would cause a deadlock.

different spinlock in a way that may cause a deadlock.

E\_OS\_ACCESS - In extended status: The spinlock cannot be

lock is successfully taken or an error has occurred. The spinlock mechanism is an

active polling mechanism. The function does not cause a de-scheduling.

E\_OS\_INTERFERENCE\_DEADLOCK - In extended status: A TASK tries to occupy the spinlock while the lock is already occupied by a

E\_OS\_NESTING\_DEADLOCK - In extended status: A TASK tries to occupy the spinlock while a TASK on the same core is holding a

E\_OS\_STATE. ⌋ (SRS\_Os\_80006, SRS\_Os\_80026, SRS\_Os\_80027)

(SRS\_Os\_80006, SRS\_Os\_80026, SRS\_Os\_80027)

*Syntax:* StatusType GetSpinlock(

)

None

<span id="page-152-0"></span>**8.4.27 GetSpinlock**

**[SWS\_Os\_00686]** ⌈

*Service ID[hex]:* 0x19

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Os\_80021)

⌋ (SRS\_Os\_80021)

available. ⌋ (SRS\_Os\_80021)

*Service name:* GetSpinlock

154 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Description:* ReleaseSpinlock releases a spinlock variable that was occupied before. Before

terminating a TASK all spinlock variables that have been occupied with

GetSpinlock() shall be released. Before calling WaitEVENT all Spinlocks shall be

**[SWS\_Os\_00689]** ⌈The function GetSpinlock shall return E\_OS\_ID if the

E\_OS\_INTERFERENCE\_DEADLOCK if the spinlock referred by the parameter

E\_OS\_NESTING\_DEADLOCK if the sequence by which multiple spinlocks are

occupied at the same time on one core do not comply with the configured order. ⌋

**[SWS\_Os\_00692]** ⌈The function GetSpinlock shall return E\_OS\_ACCESS if the

accessing OS-Application was not listed in the configuration (OsSpinlock). ⌋

**[SWS\_Os\_00693]** ⌈It shall be allowed to call the function GetSpinlock while

**[SWS\_Os\_00694]** ⌈It shall be allowed to call the function GetSpinlock while a

*Parameters (in):* SpinlockId The value refers to the spinlock instance that shall be locked.

StatusType E\_OK - In standard and extended status: No Error

E\_OS\_ID - In extended status: The SpinlockId is invalid.

E\_OS\_STATE - In extended status: The Spinlock is not occupied by

E\_OS\_NOFUNC - In extended status: Attempt to release a spinlock while another spinlock (or resource) has to be released before.

E\_OS\_ACCESS - In extended status: The Spinlock cannot be

SpinlockID is already occupied by a TASK/ISR2 on the same core. ⌋

**[SWS\_Os\_00690]** ⌈The function GetSpinlock shall return

**[SWS\_Os\_00691]** ⌈The function GetSpinlock shall return

(SRS\_Os\_80021)

(SRS\_Os\_80021)

(SRS\_Os\_80021)

<span id="page-153-0"></span>**8.4.28 ReleaseSpinlock**

*Service name:* ReleaseSpinlock

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

)

None

**[SWS\_Os\_00695]** ⌈

*Service ID[hex]:* 0x1a

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

interrupts are disabled. ⌋ (SRS\_Os\_80021)

RESOURCE is occupied. ⌋ (SRS\_Os\_80021)

*Syntax:* StatusType ReleaseSpinlock(

SpinlockIdType SpinlockId

the TASK

accessed.

parameter SpinlockID refers to a spinlock that does not exist. ⌋ (SRS\_Os\_80021)

155 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

StatusType E\_OK - In standard and extended status: No Error

E\_OS\_ID - In extended status: The SpinlockId is invalid.

E\_OS\_INTERFERENCE\_DEADLOCK - In extended status: A TASK tries to occupy the spinlock while the lock is already occupied by a

*Parameters (in):* SpinlockId The value refers to the spinlock instance that shall be locked.

released.

**[SWS\_Os\_00696]** ⌈The function ReleaseSpinlock shall release a spinlock that has been occupied by the same (calling) TASK. If the related GetSpinlock call used configured locks (ECUC\_Os\_01038) the function shall also perform the undo of

**[SWS\_Os\_00697]** ⌈The function ReleaseSpinlock shall return E\_OK if no error was detected. The spinlock is now free and can be occupied by the same or other

**[SWS\_Os\_00698]** ⌈The function ReleaseSpinlock shall return E\_OS\_ID if the parameter SpinlockID refers to a spinlock that does not exist. ⌋ (SRS\_Os\_80021)

**[SWS\_Os\_00699]** ⌈The function ReleaseSpinlock shall return E\_OS\_STATE if the parameter SpinlockID refers to a spinlock that is not occupied by the calling TASK.

**[SWS\_Os\_00700]** ⌈The function ReleaseSpinlock shall return E\_OS\_ACCESS if the TASK has no access to the spinlock referred by the parameter SpinlockID⌋

**[SWS\_Os\_00701]** ⌈The function ReleaseSpinlock shall return E\_OS\_NOFUNC if the TASK tries to release a spinlock while another spinlock (or resource) has to be

released before. No functionality shall be performed. ⌋ (SRS\_Os\_80021)

 SpinlockIdType SpinlockId, TryToGetSpinlockType\* Success

*Parameters (out):* Success Returns if the lock has been occupied or not

⌋ (SRS\_Os\_80021)

the used lock.⌋ (SRS\_Os\_80021)

TASKs. ⌋ (SRS\_Os\_80021)

⌋ (SRS\_Os\_80021)

(SRS\_Os\_80021)

<span id="page-154-0"></span>**8.4.29 TryToGetSpinlock**

*Service name:* TryToGetSpinlock

)

None

*Syntax:* StatusType TryToGetSpinlock(

**[SWS\_Os\_00703]** ⌈

*Service ID[hex]:* 0x1b

*Parameters (inout):*

*Return value:*

TASK on the same core. This would cause a deadlock.

cause a deadlock.

*Description:* TryToGetSpinlock has the same functionality as GetSpinlock with the difference

sets the OUT parameter "Success" and returns with E\_OK.

availability of the spinlock and if available occupy it. The result of success is returned.

**[SWS\_Os\_00705]** ⌈The function TryToGetSpinlock shall set the OUT parameter "Success" to TRYTOGETSPINLOCK\_SUCCESS if the spinlock was successfully occupied, and TRYTOGETSPINLOCK\_NOSUCCESS if not. In both cases E\_OK shall

**[SWS\_Os\_00706]** ⌈If the function TryToGetSpinlock does not return E\_OK, the

**[SWS\_Os\_00707]** ⌈The function TryToGetSpinlock shall return E\_OS\_ID if the parameter SpinlockID refers to a spinlock that does not exist. ⌋ (SRS\_Os\_80021)

**[SWS\_Os\_00704]** ⌈The function TryToGetSpinlock shall atomically test the

accessed.

OUT parameter "Success" shall be undefined. ⌋ (SRS\_Os\_80021)

**[SWS\_Os\_00708]** ⌈The function TryToGetSpinlock shall return

**[SWS\_Os\_00709]** ⌈The function TryToGetSpinlock shall return

different spinlock in a way that may cause a deadlock. ⌋ (SRS\_Os\_80021)

E\_OS\_INTERFERENCE\_DEADLOCK if the spinlock referred by the parameter

SpinlockID is already occupied by a TASK on the same core. ⌋ (SRS\_Os\_80021)

E\_OS\_NESTING\_DEADLOCK if a TASK tries to occupy a spinlock while holding a

**[SWS\_Os\_00710]** ⌈The function TryToGetSpinlock shall return E\_OS\_ACCESS if

**[SWS\_Os\_00711]** ⌈It shall be allowed to call the function TryToGetSpinlock while

**[SWS\_Os\_00712]** ⌈It shall be allowed to call the function TryToGetSpinlock while

the TASK has no access to the spinlock referred by the parameter SpinlockID⌋

⌋ (SRS\_Os\_80021)

⌋ (SRS\_Os\_80021)

(SRS\_Os\_80021)

interrupts are disabled. ⌋ (SRS\_Os\_80021)

a RESOURCE is occupied. ⌋ (SRS\_Os\_80021)

be returned. ⌋ (SRS\_Os\_80021)

E\_OS\_NESTING\_DEADLOCK - In extended status: A TASK tries to occupy a spinlock while holding a different spinlock in a way that may

E\_OS\_ACCESS - In extended status: The spinlock cannot be

that if the spinlock is already occupied by a TASK on a different core the function

156 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

157 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Description:* This API allows the caller to select the idle mode action which is performed during

idle time of the OS (e.g. if no Task/ISR is active). It can be used to implement

CoreID selects the core which idle mode is set

time

idleMode

StatusType E\_OK: No Error

IdleMode the mode which shall be performed during idle

E\_OS\_ID (only EXTENDED status): Invalid core and/or invalid

<span id="page-156-0"></span>**8.4.30ShutdownAllCores**

*Service name:* ShutdownAllCores

)

None

ShutdownAllCores. ⌋ (SRS\_Os\_80007)

*Syntax:* StatusType ControlIdle(

)

None

*Syntax:* void ShutdownAllCores(

StatusType Error

*Parameters (in):* Error <Error> needs to be a valid error code supported by the AUTOSAR OS.

*Description:* After this service the OS on all AUTOSAR cores is shut down. Allowed at TASK

**[SWS\_Os\_00714]** ⌈A Synchronized shutdown shall be triggered by the API function

The function will force other cores into a shutdown.

**[SWS\_Os\_00715]** ⌈ShutdownAllCores shall not return. ⌋ (SRS\_Os\_80007)

code the call shall be ignored. ⌋ (SRS\_Os\_80007)

 CoreIdType CoreID, IdleModeType IdleMode

**[SWS\_Os\_00716]** ⌈If ShutdownAllCores is called from non trusted

level and ISR level and also internally by the OS. The function will never return.

**[SWS\_Os\_00713]** ⌈

*Service ID[hex]:* 0x1c

*Parameters (out):* None *Return value:* None

⌋ (SRS\_Os\_80007)

<span id="page-156-1"></span>**8.4.31 ControlIdle**

**[SWS\_Os\_00769]** ⌈

*Service ID[hex]:* 0x1d

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Service name:* ControlIdle

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

energy savings. The real idle modes are hardware dependent and not standardized. The default idle mode on each core is IDLE\_NO\_HALT.

**[SWS\_Os\_00770]** ⌈The function ControlIdle shall return E\_OK if no error was

[**SWS\_Os\_00802**]⌈ If the core (given by CoreID) is already in another idle mode (different to the given IdleMode) the new IdleMode shall become effective the next

**[SWS\_Os\_00771]** ⌈The function ControlIdle shall return E\_OS\_ID if the parameter CoreID or IdleMode is invalid (e.g. refered core does not exist; idlemode is not known). In single core systems the check of CoreID shall be

detected and the parameters are valid⌋ (SRS\_Os\_80023)

time that core enters the idle mode.⌋ (SRS\_Os\_80023)

 AreaIdType Area, const uint8\* Address, uint8\* ReadValue

*Parameters (in):* Area hardware peripheral area reference Address memory address

StatusTypeE\_OK No error

status)

status)

given

AreaIdType Area,

 const uint16\* Address, uint16\* ReadValue

*Syntax:* StatusType ReadPeripheral16(

*Parameters (out):* ReadValue content of the given memory location (<Address>)

*Syntax:* StatusType ReadPeripheral8(

⌋ ()

omitted.⌋ (SRS\_Os\_80023)

<span id="page-157-0"></span>**8.4.32 ReadPeripheralX**

*Service name:* ReadPeripheral8

)

None

**[SWS\_Os\_91013]** ⌈

*Service ID[hex]:* 0x28

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Os\_11005)

**[SWS\_Os\_91015]** ⌈

*Service name:* ReadPeripheral16

)

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

158 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Description:* This service returns the content of a given memory location (<Address>).

E\_OS\_ID Area id is out of range (EXTENDED status)

E\_OS\_VALUE Address does not belong to given Area (EXTENDED

E\_OS\_ACCESS The calling task or ISR is not allowed to access the

159 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Service ID[hex]:* 0x29

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Os\_11005)

**[SWS\_Os\_91014]** ⌈

*Service ID[hex]:* 0x2b

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Os\_11005)

**[SWS\_Os\_91010]** ⌈

<span id="page-158-0"></span>**8.4.33 WritePeripheralX**

*Service name:* WritePeripheral8

)

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* ReadPeripheral32

)

None

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

None

*Parameters (in):* Area hardware peripheral area reference Address memory address

StatusTypeE\_OK No error

status)

status)

given

AreaIdType Area,

*Parameters (in):* Area hardware peripheral area reference Address memory address

StatusTypeE\_OK No error

status)

status)

given

*Syntax:* StatusType WritePeripheral8(

 AreaIdType Area, uint8\* Address, uint8 WriteValue

 const uint32\* Address, uint32\* ReadValue

*Parameters (out):* ReadValue content of the given memory location (<Address>)

*Description:* This service returns the content of a given memory location (<Address>).

*Syntax:* StatusType ReadPeripheral32(

*Parameters (out):* ReadValue content of the given memory location (<Address>)

*Description:* This service returns the content of a given memory location (<Address>).

E\_OS\_ID Area id is out of range (EXTENDED status)

E\_OS\_ID Area id is out of range (EXTENDED status)

E\_OS\_VALUE Address does not belong to given Area (EXTENDED

E\_OS\_ACCESS The calling task or ISR is not allowed to access the

E\_OS\_CALLEVEL Wrong call context of the API function (EXTENDED

E\_OS\_VALUE Address does not belong to given Area (EXTENDED

E\_OS\_ACCESS The calling task or ISR is not allowed to access the

160 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Description:* This service writes the <value> to a given memory location (<memory address>).

*Service ID[hex]:* 0x2b

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Os\_11005)

**[SWS\_Os\_91012]** ⌈

*Service ID[hex]:* 0x2c

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Os\_11005)

**[SWS\_Os\_91011]** ⌈

*Service ID[hex]:* 0x2d

*Sync/Async:* Synchronous

*Service name:* WritePeripheral32

)

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* WritePeripheral16

)

None

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

None

*Parameters (in):* Area hardware peripheral area reference Address memory address

StatusTypeE\_OK No error

status)

status)

given

*Syntax:* StatusType WritePeripheral16(

 AreaIdType Area, uint16\* Address, uint16 WriteValue

*Parameters (in):* Area hardware peripheral area reference Address memory address

StatusTypeE\_OK No error

status)

status)

given

*Syntax:* StatusType WritePeripheral32(

 AreaIdType Area, uint32\* Address, uint32 WriteValue

*Parameters (out):* WriteValue value to be written at the memory address

*Parameters (out):* WriteValue value to be written at the memory address

E\_OS\_ID Area id is out of range (EXTENDED status)

E\_OS\_ID Area id is out of range (EXTENDED status)

E\_OS\_VALUE Address does not belong to given Area (EXTENDED

E\_OS\_ACCESS The calling task or ISR is not allowed to access the

E\_OS\_CALLEVEL Wrong call context of the API function (EXTENDED

*Description:* This service writes the <value> to a given memory location (<memory address>).

E\_OS\_VALUE Address does not belong to given Area (EXTENDED

E\_OS\_ACCESS The calling task or ISR is not allowed to access the

161 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Reentrancy:* Reentrant

None

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Os\_11005)

**[SWS\_Os\_91016]** ⌈

*Service ID[hex]:* 0x2e

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Os\_11005)

**[SWS\_Os\_91018]** ⌈

*Service name:* ModifyPeripheral16

*Syntax:* StatusType ModifyPeripheral16( AreaIdType Area, uint16\* Address, uint16 Clearmask,

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<span id="page-160-0"></span>**8.4.34 ModifyPeripheralX**

*Service name:* ModifyPeripheral8

)

None

*Parameters (in):* Area hardware peripheral area reference Address memory address

StatusTypeE\_OK No error

status)

status)

given

*Syntax:* StatusType ModifyPeripheral8(

 AreaIdType Area, uint8\* Address, uint8 Clearmask, uint8 Setmask

Address memory address

StatusType E\_OK No error

*Parameters (out):* WriteValue content of the given memory location (<Address>)

E\_OS\_ID Area id is out of range (EXTENDED status)

*Description:* This service writes the <value> to a given memory location (<memory address>).

Area hardware peripheral area reference

(EXTENDED status)

(EXTENDED status)

*Description:* This service modifies a given memory location (<memory address>) with the

formula: \*<Address> = ((\*<Address> & <clearmask>) | <setmask>)

the given

Clearmask memory address will be modified by an bit-AND Setmask memory address will be modified by an bit-OR

> E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

E\_OS\_VALUE Address does not belong to given Area (EXTENDED

E\_OS\_ACCESS The calling task or ISR is not allowed to access the

162 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

uint16 Setmask

Address memory address

StatusType E\_OK No error

Area hardware peripheral area reference

(EXTENDED status)

(EXTENDED status)

Area hardware peripheral area reference

(EXTENDED status)

(EXTENDED status)

*Description:* This service modifies a given memory location (<memory address>) with the

formula: \*<Address> = ((\*<Address> & <clearmask>) | <setmask>)

the given

Clearmask memory address will be modified by an bit-AND Setmask memory address will be modified by an bit-OR

> E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

Address memory address

StatusType E\_OK No error

*Description:* This service modifies a given memory location (<memory address>) with the

formula: \*<Address> = ((\*<Address> & <clearmask>) | <setmask>)

the given

Clearmask memory address will be modified by an bit-AND Setmask memory address will be modified by an bit-OR

> E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

)

None

*Service ID[hex]:* 0x2d

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Os\_11005)

**[SWS\_Os\_91017]** ⌈

*Service ID[hex]:* 0x2f

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Os\_11005)

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* ModifyPeripheral32

)

None

*Syntax:* StatusType ModifyPeripheral32( AreaIdType Area, uint32\* Address, uint32 Clearmask, uint32 Setmask

163 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

passed in ISRID (Service Protection) *Description:* Disables the interrupt source by modifying the interrupt controller registers.

<span id="page-162-0"></span>**8.4.35EnableInterruptSource**

*Service name:* EnableInterruptSource

)

None

*Syntax:* StatusType EnableInterruptSource( ISRType ISRID,

boolean ClearPending

ISRID The ID of a category 2 ISR.

(FALSE).

StatusType E\_OK No error.

*Syntax:* StatusType DisableInterruptSource( ISRType ISRID

StatusTypeE\_OK No error.

status)

status)

*Parameters (in):* ISRID The ID of a category 2 ISR.

status)

(EXTENDED status)

*Description:* Enables the interrupt source by modifying the interrupt controller registers. Additionally it may clear the interrupt pending flag

passed in ISRID (Service Protection)

ClearPending Defines whether the pending flag shall be cleared (TRUE) or not

E\_OS\_ID ISRID is not a valid category 2 ISR identifier (EXTENDED

E\_OS\_ACCESS The calling application is not the owner of the ISR

E\_OS\_ID ISRID is not a valid category 2 ISR identifier (EXTENDED

E\_OS\_ACCESS The calling application is not the owner of the ISR

E\_OS\_CALLEVEL Wrong call context of the API function (EXTENDED

E\_OS\_CALLEVEL Wrong call context of the API function

**[SWS\_Os\_91020]** ⌈

*Service ID[hex]:* 0x31

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Os\_11011)

**[SWS\_Os\_91019]** ⌈

*Service ID[hex]:* 0x30

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Os\_11011)

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<span id="page-162-1"></span>**8.4.36 DisableInterruptSource**

*Service name:* DisableInterruptSource

)

None

E\_OS\_ID ISRID is not a valid category 2 ISR identifier (EXTENDED

E\_OS\_ACCESS The calling application is not the owner of the ISR

E\_OS\_CALLEVEL Wrong call context of the API function (EXTENDED

164 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

IOC\_E\_LIMIT **Queued Std\_ReturnType RTE\_E\_LIMIT / In case of "event" (queued)** 

Type Errorname /

Value

**Std\_ReturnType RTE\_E\_OK / 0 No error occurred**

**Std\_ReturnType RTE\_E\_NOK / 1 Error occurred. Shall be** 

Annotation

**used to identify error cases without error specification.**

<span id="page-163-0"></span>**8.4.37 ClearPendingInterrupt**

*Service name:* ClearPendingInterrupt

)

None

*Syntax:* StatusType ClearPendingInterrupt( ISRType ISRID

*Parameters (in):* ISRID The ID of a category 2 ISR.

StatusTypeE\_OK No error.

status)

status)

In this chapter all types included from the following files are listed:

passed in ISRID (Service Protection) *Description:* Clears the interrupt pending flag by modifying the interrupt controller registers.

**[SWS\_Os\_91021]** ⌈

*Service ID[hex]:* 0x32

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

**8.5 IOC**

UNDEFINED

None

TYPES ...

<span id="page-163-4"></span>**8.5.3 Constants**

IOC\_E\_OK **All,** 

IOC\_E\_NOK **All**

<span id="page-163-3"></span>**8.5.2 Type definitions**

Name Communic

ation

**SND/RCV**

**SND/RCV**

<span id="page-163-1"></span>⌋ (SRS\_Os\_11011)

<span id="page-163-2"></span>**8.5.1 Imported types** 

*Module Imported Type* GENERIC TYPES <Data1>

Std\_Types Std\_ReturnType

<Data2> <Data>

**within the IOC** 

**data reception.**

**communication service is full (Case: Receiver slower than sender). This error produces additionally an Overlayed Error on the receiver side at the next** 

**In case of "event" (queued) semantic, this Overlayed Error indicates that the IOC service refuses an IocSend request due to internal buffer overflow.** 

**In case of "event" (queued) semantic, no data is available for reception.**

**SND 130 semantic, the internal buffer** 

**RTE\_E\_LOST\_DATA**

**Std\_ReturnType Overlayed Error**

**Std\_ReturnType RTE\_E\_NO\_DATA / 131**

**/ 64**

IOC\_E\_LOST\_D

IOC\_E\_NO\_DAT

**Queued RCV**

**Queued RCV**

ATA

A

165 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

166 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

[**SWS\_Os\_00805**]:⌈ The optional length parameter of the API shall be generated if the VariableDataPrototype is of type dynamic and no size indicator is used in the

The IocWrite API call is generated for "data" (unqueued) semantics and the

*Reentrancy:* This function is generated individually for each sender. The individual function is

sender), but different functions can be called in parallel.

Example:

\*pStr\_Value); numberOfBytesIN (optional) number of bytes to be send

not reentrant (if called from different runnable entities that belong to the same

IN Data value to be sent over a communication identified by the

Std\_ReturnType IOC\_E\_OK: The data has been passed successfully to the

communication service.

the next data reception.

*Description:* Performs an "explicit" sender-receiver transmission of data elements with "event"

located on the same or on different cores.

1:1 communication, it shall be omitted.

communication.

data elements and by reference for all other types.

<IocId>. The parameter will be passed by value for primitive

Std\_ReturnType IocSend\_RTE\_25 (const uint32 UI\_Value); Std\_ReturnType IocSend\_RTE\_42 (const TASKParams3

IOC\_E\_LIMIT: IOC internal communication buffer is full (Case: Receiver is slower than sender). This error produces an IOC\_E\_LOST\_DATA Overlayed Error on the receiver side at

IOC\_E\_LENGTH: The <numberOfBytesIN> exceeds either the

internal buffer or is equal zero, so no data is send.

semantic for a unidirectional 1:1 or N:1 communication between OS-Applications

<SenderId> is used only in N:1 communication. Together with <IocId>, it uniquely identifies the sender. It is separated from <IocId> with an underscore. In case of

<IocId> is a unique identifier that references a unidirectional 1:1 or N:1

according ApplicationArrayDataType.⌋ (SRS\_Os\_80020)

*Service name:* IocSend\_<IocId>[\_<SenderId>]

)

None

*Sync/Async:* Asynchronous

<Data> IN,

IocSend API call is generated for "events" (queued) semantics.

*Syntax:* Std\_ReturnType IocSend\_<IocId>[\_<SenderId>](

[uint16 numberOfBytesIN]

<span id="page-165-0"></span>**8.5.4 Function definitions**

**8.5.4.1 IocSend/IocWrite**

**[SWS\_Os\_00718]** ⌈

*Service ID[hex]:* 0x1e

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Parameters (out):* None

167 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00720]** ⌈The IocSend/IocWrite function shall not return until the data given in parameter have been completely physically sent over the communication

**[SWS\_Os\_00719]** ⌈IocSend/IocWrite is asynchronous in that way it shall not have to wait for the reception of the data on the receiving side to return from

⌋ (SRS\_Os\_80020)

**[SWS\_Os\_91003]** ⌈

*Service ID[hex]:* 0x1f

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*General:*

medium.

execution. ⌋ (SRS\_Os\_80020)

*Parameters (out):* None

*Sync/Async:* Asynhronous

*Service name:* IocWrite\_<IocId>[\_<SenderId>]

)

None

communication.

<Data> IN,

*Syntax:* Std\_ReturnType IocWrite\_<IocId>[\_<SenderId>](

*Reentrancy:* This function is generated individually for each sender. The individual function is

sender), but different functions can be called in parallel.

Example:

\*pStr\_Value); numberOfBytesIN (optional) number of bytes to be send

communication service.

*Description:* Performs an "explicit" sender-receiver transmission of data elements with "data"

located on the same or on different cores.

1:1 communication, it shall be omitted.

not reentrant (if called from different runnable entities that belong to the same

IN Data value to be sent over a communication identified by the

Std\_ReturnType IOC\_E\_OK: The data has been passed successfully to the

internal buffer or is equal zero, so no data is send.

semantic for a unidirectional 1:1 or N:1 communication between OS-Applications

<SenderId> is used only in N:1 communication. Together with <IocId>, it uniquely identifies the sender. It is separated from <IocId> with an underscore. In case of

<numberOfBytesIN> specifies the size of the data to be transmitted (in bytes).

<IocId> is a unique identifier that references a unidirectional 1:1 or N:1

data elements and by reference for all other types.

<IocId>. The parameter will be passed by value for primitive

Std\_ReturnType IocWrite\_RTE\_25 (const uint32 UI\_Value); Std\_ReturnType IocWrite\_RTE\_42 (const TASKParams3

IOC\_E\_LENGTH: The <numberOfBytesIN> exceeds either the

[uint16 numberOfBytesIN]

168 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

For example in case of communication over shared RAM, an IocSend/IocWrite

**[SWS\_Os\_00721]** ⌈In case of "event" (queued) semantic, the IocSend function shall guarantee the order of delivery. In case of senders from different cores, the order in which messages are received will be determined by the implementation. ⌋

**[SWS\_Os\_00722]** ⌈The IocSend/IocWrite function shall support mechanism to

boundaries of OS-Applications. It has to be generated in case of intra-core and inter-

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

shall return when all data have been copied in the target shared RAM. ⌋

(SRS\_Os\_80020)

(SRS\_Os\_80020)

*Parameters:*

**[SWS\_Os\_00723]** ⌈

**[SWS\_Os\_00724]** ⌈

*Returned values:*

*Internal structures:*

(SRS\_Os\_80020)

for re-use.⌋ (SRS\_Os\_80020)

guarantee data-Integrity during transmission.

by reference for all other types. ⌋ (SRS\_Os\_80020)

core communication. ⌋ (SRS\_Os\_80020)

169 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**8.5.4.2 IocSendGroup/IocWriteGroup**

*Service name:* IocSendGroup\_<IocId>

)

*Sync/Async:* Asynchronous

**[SWS\_Os\_00728]** ⌈

*Service ID[hex]:* 0x20

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Parameters (out):* None

The IocWriteGroup API call is generated for "data" (unqueued) semantics and the

*Reentrancy:* This function is generated individually for each sender. The individual function is

sender), but different functions can be called in parallel.

for all other types.

uint16 Value4);

Example:

not reentrant (if called from different runnable entities that belong to the same

communication identified by the <IocId>. The parameters will be passed by value for simple data elements and by reference

Std\_ReturnType IocSendGroup\_RTE\_G1 (const uint32 UI\_Value1, const uint16 Value2, const uint8 Value3, const

IOC\_E\_LIMIT: IOC internal communication buffer is full (Case: Receiver is slower than sender). This error produces an IOC\_E\_LOST\_DATA Overlayed Error on the receiver side at

IOC\_E\_LENGTH: Al least one of the <numberOfBytesIN<x>> exceeds either the internal buffer or is equal zero, so no data is

IN1 List of parameters with data values to be sent over a

numberOfBytesIN1 (optional) number of bytes for parameter IN1 to be send.

Std\_ReturnType IOC\_E\_OK: The data has been passed successfully to the

semantic for a unidirectional 1:1 communication between OS-Applications located

<IocId> is a unique identifier that references a unidirectional 1:1 communication

This API involves a group of data elements which values are specified in

communication service.

the next data reception.

*Description:* Performs an "explicit" sender-receiver transmission of data elements with "event"

send.

on the same or on different cores.

involving many data elements.

IocSendGroup API call is generated for "events" (queued) semantics.

[uint16 numberOfBytesIN1,]

[uint16 numberOfBytesIN2,]

*Syntax:* Std\_ReturnType IocSendGroup\_<IocId>( <Data1> IN1,

<Data2> IN2,

IN2 - numberOfBytesIN2 -- -- --

None

parameter.

...

The optional parameter <numberOfBytesIN<x>> specifies the size of the data to

be transmitted (in bytes) for parameter <IN<x>>.

*Syntax:* Std\_ReturnType IocWriteGroup\_<IocId>(

[uint16 numberOfBytesIN1,]

[uint16 numberOfBytesIN2,]

*Reentrancy:* This function is generated individually for each sender. The individual function is

sender), but different functions can be called in parallel.

for all other types.

uint16 Value4);

Example:

not reentrant (if called from different runnable entities that belong to the same

communication identified by the <IocId>. The parameters will be passed by value for simple data elements and by reference

Std\_ReturnType IocWriteGroup\_RTE\_G1 (const uint32 UI\_Value1, const uint16 Value2, const uint8 Value3, const

IOC\_E\_LENGTH: Al least one of the <numberOfBytesIN<x>> exceeds either the internal buffer or is equal zero, so no data is

IN1 List of parameters with data values to be sent over a

numberOfBytesIN1 (optional) number of bytes for parameter IN1 to be send.

Std\_ReturnType IOC\_E\_OK: The data has been passed successfully to the

semantic for a unidirectional 1:1 communication between OS-Applications located

<IocId> is a unique identifier that references a unidirectional 1:1 communication

The optional parameter <numberOfBytesIN<x>> specifies the size of the data to

This API involves a group of data elements which values are specified in

communication service.

*Description:* Performs an "explicit" sender-receiver transmission of data elements with "data"

send.

on the same or on different cores.

involving many data elements.

<Data1> IN1,

<Data2> IN2,

IN2 - numberOfBytesIN2 -- -- --

None

parameter.

...

⌋ (SRS\_Os\_80020)

**[SWS\_Os\_91004]** ⌈

*Service ID[hex]:* 0x21

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*Parameters (out):* None

*Service name:* IocWriteGroup\_<IocId>

)

*Sync/Async:* Asynchronous

170 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

be transmitted (in bytes) for parameter <IN<x>>.

171 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00736]** ⌈In case of "event" semantic the IocSendGroup function shall return IOC\_E\_LIMIT if an IOC internal transmission buffer got full (Case: Receiver

is slower than sender or/and configured internal IOC buffer size is too small).

**[SWS\_Os\_00729]** ⌈IocSendGroup/IocWriteGroup is asynchronous in that way it shall not have to wait for the reception of the data on the receiving side to return

**[SWS\_Os\_00730]** ⌈The IocSendGroup/IocWriteGroup function shall not return

**[SWS\_Os\_00731]** ⌈In case of "event" semantic, the IocSendGroup function shall

**[SWS\_Os\_00732]** ⌈The IocSendGroup/IocWriteGroup function shall support

protection boundaries of OS-Applications. It has to be generated in case of intra-core

The IN <DataN> parameters of the IocSendGroup/IocWriteGroup function shall be passed by values for primitive data types, as pointer to the array base type for

For data passed as an pointer to the array base type or by reference, the

IocSendGroup/IocWriteGroup function shall guarantee upon return that the

**[SWS\_Os\_00735]** ⌈The IocSendGroup/IocWriteGroup function shall return IOC\_E\_OK if the data was passed successfully to the communication service. ⌋

The IocSendGroup/IocWriteGroup function shall solve the crossing of the

until the data given in parameter have been completely physically sent over the communication medium. For example in case of communication over shared RAM, an IocSendGroup/IocWriteGroup shall return when all data have been copied

*General:*

*Parameters:*

**[SWS\_Os\_00733]** ⌈

⌋ (SRS\_Os\_80020)

⌋ (SRS\_Os\_80020)

*Returned values:*

(SRS\_Os\_80020)

**[SWS\_Os\_00734]** ⌈

parameter is safe for re-use.

from execution. ⌋ (SRS\_Os\_80020)

in the target shared RAM. ⌋ (SRS\_Os\_80020)

guarantee the order of delivery. ⌋ (SRS\_Os\_80020)

and inter-core communication. ⌋ (SRS\_Os\_80020)

arrays and by references for all other types.

mechanisms to guarantee data-Integrity during transmission.

172 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Description:* Performs an "explicit" sender-receiver reception of data elements with "event"

the same or on different cores..

communication.

*Syntax:* Std\_ReturnType IocRead\_<IocId>( <Data> OUT,

If this error occurs the IOC Internal buffer could not be filled with the parameter. In that case this error produces an IOC\_E\_LOST\_DATA Overlayed Error on the

**[SWS\_Os\_00737]** ⌈In case of "event" semantic the IOC shall configure its internal transmission buffer size with the value of the attribute OsIocBufferLength. ⌋

The IocRead API call is generated for "data" and the IocReceive API call is

*Reentrancy:* This function is generated individually for each receiver. The individual function is

Std\_ReturnType IOC\_E\_OK: Data was received successfully

receiver), but different functions can be called in parallel.

not reentrant (if called from different runnable entities that belong to the same

OUT Data reference to be filled with the received data element. numberOfBytesOUT (optional) data reference to be filled with the length of the received data element in bytes.

error in the data returned in parameter.

semantic for a unidirectional communication between OS-Applications located on

<IocId> is a unique identifier that references a unidirectional 1:1 or N:1

IOC\_E\_NO\_DATA: No data is available for reception.

IOC\_E\_LOST\_DATA: This Overlayed Error indicates that the IOC communication service refused an IOCSend request from sender due to an internal buffer overflow. There is no

receiver side at the next data reception. ⌋ (SRS\_Os\_80020)

*Syntax:* Std\_ReturnType IocReceive\_<IocId>( <Data> OUT,

[uint16\* numberOfBytesOUT]

*Internal structures:*

**8.5.4.3 IocReceive/IocRead**

*Service name:* IocReceive\_<IocId>

)

None

generated for "events".

*Service ID[hex]:* 0x22

*Parameters (in):* None

*Parameters (inout):*

*Parameters (out):*

*Return value:*

⌋ (SRS\_Os\_80020)

**[SWS\_Os\_91005]** ⌈

*Service name:* IocRead\_<IocId>

*Sync/Async:* Synchronous

**[SWS\_Os\_00738]** ⌈

(SRS\_Os\_80020)

173 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

[uint16\* numberOfBytesOUT]

*Reentrancy:* This function is generated individually for each receiver. The individual function is

element.

*Return value:* Std\_ReturnType IOC\_E\_OK: Data was received successfully *Description:* Performs an "explicit" sender-receiver reception of data elements with "data"

**[SWS\_Os\_00739]** ⌈A successful call to the IocReceive/IocRead function indicates that data has been received successfully in the OUT <Data> given in

The IocReceive/IocRead function has to be generated in case of intra-core and

callback function name, the IOC shall call this function on the receiving core for each

**[SWS\_Os\_00741]** ⌈In case of "data" semantic the IocRead function shall always be able to deliver the last available datum. In case of senders from different cores, the

**[SWS\_Os\_00740]** ⌈If the OsIocReceiverPullCB attribute is defined with a

precision of the order might be limited by the hardware and implementation. ⌋

**[SWS\_Os\_00742]** ⌈The IocReceive/IocRead function shall guarantee upon returning from execution that the reference given in parameter is safe for use. ⌋

**[SWS\_Os\_00803]**⌈ The OUT <Data> parameter of the IocReceive/IocRead function shall be passed as an pointer to the array base type for arrays and by

the same or on different cores.

communication.

inter-core communication. ⌋ (SRS\_Os\_80020)

reference for all other types.⌋ ( SRS\_Os\_80020)

data transmission. ⌋ (SRS\_Os\_80020)

receiver), but different functions can be called in parallel.

not reentrant (if called from different runnable entities that belong to the same

OUT Data reference to be filled with the received data

numberOfBytesOUT (optional) data reference to be filled with the length of

semantic for a unidirectional communication between OS-Applications located on

<IocId> is a unique identifier that references a unidirectional 1:1 or N:1

the received data element in bytes.

)

None

*Service ID[hex]:* 0x23

*Parameters (in):* None

*Parameters (inout):*

⌋ ()

*General:*

parameter.

*Parameters:*

(SRS\_Os\_80020)

(SRS\_Os\_80020)

*Parameters (out):*

*Sync/Async:* Synchronous

174 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Description:* Performs an "explicit" sender-receiver transmission of data elements with "event"

Std\_ReturnType IOC\_E\_OK: Data was received successfully

**[SWS\_Os\_00743]** ⌈The IocReceive/IocRead function shall return IOC\_E\_OK if the data was received successfully in the OUT <Data> parameter. ⌋ (SRS\_Os\_80020)

**[SWS\_Os\_00745]** ⌈In case of "event" semantic an IOC\_E\_LOST\_DATA Overlayed Error shall be returned by the IocReceive function if the IOC communication

service refused an IocSend request from sender due to an internal buffer overflow.

The IocReadGroup API call is generated for "data" and the IocReceiveGroup

*Reentrancy:* This function is generated individually for each receiver. The individual function is

receiver), but different functions can be called in parallel.

not reentrant (if called from different runnable entities that belong to the same

OUT1 List of data references to be filled with the received data

numberOfBytesOUT1 (optional) data reference to be filled with the length of the received data element (OUT1) in bytes.

elements. The specified order of the parameter shall match to the specified order in the corresponding send function.

IOC\_E\_NO\_DATA: No data is available for reception.

IOC\_E\_LOST\_DATA: This Overlayed Error indicates that the IOC communication service refused an IOCSend request from sender due to an internal buffer overflow. There is no error in the data returned in parameter.

**[SWS\_Os\_00744]** ⌈In case of "event" semantic and if no data is available the

function IocReceive shall return IOC\_E\_NO\_DATA. ⌋ (SRS\_Os\_80020)

There is no error in the data returned in parameter. ⌋ (SRS\_Os\_80020)

*Syntax:* Std\_ReturnType IocReceiveGroup\_<IocId>(

[uint16\* numberOfBytesOUT1,]

[uint16\* numberOfBytesOUT2,]

<Data1> OUT1,

<Data2> OUT2,

OUT2 - numberOfBytesOUT2 -- -- --

**8.5.4.4 IocReceiveGroup/IocReadGroup**

*Service name:* IocReceiveGroup\_<IocId>

...

)

None

API call is generated for "events".

**[SWS\_Os\_00746]** ⌈

*Service ID[hex]:* 0x24

*Parameters (in):* None

*Parameters (inout):*

*Parameters (out):*

*Return value:*

*Sync/Async:* Synchronous

*Returned values:*

semantic for a unidirectional 1:1 communication between OS-Applications located

<IocId> is a unique identifier that references a unidirectional 1:1 communication

This API involves a group of data elements which values are specified in

on the same or on different cores.

involving many data elements.

*Syntax:* Std\_ReturnType IocReadGroup\_<IocId>( <Data1> OUT1,

<Data2> OUT2,

OUT2 - numberOfBytesOUT2 -- -- --

...

[uint16\* numberOfBytesOUT1,]

[uint16\* numberOfBytesOUT2,]

*Return value:* Std\_ReturnType IOC\_E\_OK: Data was received successfully

on the same or on different cores.

involving many data elements.

intra-core and inter-core communication. ⌋ (SRS\_Os\_80020)

*Description:* Performs an "explicit" sender-receiver transmission of data elements with a "data"

*Reentrancy:* This function is generated individually for each receiver. The individual function is

receiver), but different functions can be called in parallel.

not reentrant (if called from different runnable entities that belong to the same

OUT1 List of data references to be filled with the received data

numberOfBytesOUT1 (optional) data reference to be filled with the length of the received data element (OUT1) in bytes.

semantic for a unidirectional 1:1 communication between OS-Applications located

<IocId> is a unique identifier that references a unidirectional 1:1 communication

This API involves a group of data elements which values are specified in

elements. The specified order of the parameter shall match to the specified order in the corresponding send function.

parameter.

*Service name:* IocReadGroup\_<IocId>

)

None

parameter.

⌋ (SRS\_Os\_80020)

**[SWS\_Os\_91006]** ⌈

*Service ID[hex]:* 0x25

*Parameters (in):* None

*Parameters (inout):*

*Parameters (out):*

⌋ ()

*General:*

*Sync/Async:* Synchronous

175 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00747]** ⌈A successful call to the IocReceiveGroup/IocReadGroup function indicates that data has been received successfully in the given parameters.

The IocReceiveGroup/IocReadGroup function has to be generated in case of

176 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Return value:* Std\_ReturnType IOC\_E\_OK: Content of the queue was successfully deleted *Description:* In case of queued communication identified by the <IocId> in the function name,

**[SWS\_Os\_00748]** ⌈If the OsIocReceiverPullCB attribute is defined with a

data transmission. ⌋ (SRS\_Os\_80020)

safe for use. ⌋ (SRS\_Os\_80020)

parameter. ⌋ (SRS\_Os\_80020)

**8.5.4.5 IocEmptyQueue**

*Service name:* IocEmptyQueue\_<IocId>

)

None

void

*Syntax:* Std\_ReturnType IocEmptyQueue\_<IocId>(

**[SWS\_Os\_00754]** ⌈

*Service ID[hex]:* 0x26

*Parameters (in):* None

*Parameters (out):* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non reentrant

*Returned values:*

and by references for all other types.⌋ ()

*Parameters:*

callback function name, the IOC shall call this function on the receiving core for each

**[SWS\_Os\_00749]** ⌈In case of "data" semantic the IocReadGroup function shall

guarantee upon returning from execution that the references given in parameters are

**[SWS\_Os\_00804]**⌈ The OUT <DataN> parameters of the IocReceiveGroup/ IocReadGroup function shall be passed as pointer to the array base type for arrays

**[SWS\_Os\_00751]** ⌈The IocReceiveGroup/IocReadGroup function shall return IOC\_E\_OK if the data was received successfully in the list of references given in

**[SWS\_Os\_00752]** ⌈In case of "event" semantic and if no data is available the function IocReceiveGroup shall return IOC\_E\_NO\_DATA. ⌋ (SRS\_Os\_80020)

**[SWS\_Os\_00753]** ⌈In case of "event" semantic an IOC\_E\_LOST\_DATA Overlayed Error shall be returned by the IocReceiveGroup function if the IOC communication service refused an IocSendGroup request from sender due to an internal buffer overflow. There is no error in the data returned in parameter. ⌋ (SRS\_Os\_80020)

**[SWS\_Os\_00750]** ⌈The IocReceiveGroup/IocReadGroup function shall

always be able to deliver the last available datum. ⌋ (SRS\_Os\_80020)

the content of the IOC internal communication queue shall be deleted.

**[SWS\_Os\_00755]** ⌈The function IocEmptyQueue\_<IocId> shall be present for all

**[SWS\_Os\_00756]** ⌈The function IocEmptyQueue\_<IocId> shall delete all

In this chapter all interfaces required from other modules are listed.

The IocEmptyQueue should be generated in a more efficient way than an iterative

IOC elements with queued semantics. ⌋ (SRS\_Os\_80020)

contents from the associated data queue.

**8.6 Expected Interfaces**

<span id="page-176-1"></span>**8.6.1 Mandatory Interfaces**

<span id="page-176-2"></span>**8.6.2 Optional Interfaces**

**8.6.2.1 ReceiverPullCB**

*Service name:* <ReceiverPullCB>

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

)

None

*Syntax:* void <ReceiverPullCB>( void

**[SWS\_Os\_00757]** ⌈

*Service ID[hex]:* --

*Parameters (out):* None *Return value:* None

⌋ (SRS\_Os\_80020)

attribute. ⌋ (SRS\_Os\_80020)

*Parameters (inout):*

<span id="page-176-0"></span>call to an IocReceive function. ⌋ (SRS\_Os\_80020)

There are no mandatory interfaces for the IOC.

⌋ (SRS\_Os\_80020)

*General:*

177 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00758]** ⌈The <ReceiverPullCB> function name shall be defined within a configuration file for each IOC communication in the OsIocReceiverPullCB

*Description:* This callback function can be configured for the receiver of a communication. If

OsIocReceiverPullCB attribute to be called on data reception."

configured, IOC calls this callback on the receiving core for each data reception. <ReceiverPullCB> is the callback function name configured by the receiver in the

178 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00759]** ⌈The name of the callback shall be unique over the micro

Example: Rte\_IocReceiveCB\_<IocId>⌋ (SRS\_Os\_80020)

the access rights of the receiving OsApplication. ⌋ (SRS\_Os\_80020)

and unqueued communication semantic. ⌋ (SRS\_Os\_80020)

for the IOC user:

an IOC-ISR.

controller. For this purpose the following example can be considered as orientation

**[SWS\_Os\_00760]** ⌈The <ReceiverPullCB> function on the receiver side is using

Note: This means that such a callback cannot be reused by another OsApplication.

**[SWS\_Os\_00761]** ⌈This notification mechanism shall be supported for both queued

The owner of the <ReceiverPullCB> function shall pay attention that the execution time of the function shall not last too long. It shall be possible to call this function from

179 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

Hook functions are called by the operating system if specific conditions are met. They are provided by the user. Besides the ProtectionHook below, the hooks from [\[16\]](#page-17-5)

*Parameters (in):* Fatalerror The error which caused the call to the protection hook

PRO\_TERMINATETASKISR PRO\_TERMINATEAPPL

PRO\_SHUTDOWN

worst case execution time or violating against the memory protection.

*Description:* The protection hook is always called if a serious error occurs. E.g. exceeding the

 forcibly terminate the Task/Category 2 ISR which causes the problem OR forcibly terminate the OS-Application the Task/Category 2 ISR belong

**[SWS\_Os\_00308]** ⌈If ProtectionHook() returns an invalid value, the Operating System module shall take the same action as if no protection hook is configured. ⌋ ( )

**[SWS\_Os\_00542]** ⌈Availability of ProtectionHook(): Available in Scalability

after the protection hook.

PRO\_TERMINATEAPPL\_RESTART

The return value defines the action the OS shall take

ProtectionReturnType PRO\_IGNORE

Depending on the return value the Operating System module will either:

<span id="page-178-0"></span>**8.7 Hook functions**

<span id="page-178-1"></span>**8.7.1 Protection Hook**

*Service name:* ProtectionHook

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

)

None

(optional with restart) OR shutdown the system OR

**[SWS\_Os\_00538]** ⌈

*Service ID[hex]:* --

*Parameters (out):* None

do nothing

Classes 2, 3 and 4. ⌋ ( )

(see [7.8.2\)](#page-78-0)

*Parameters (inout):*

*Return value:*

⌋ ()

and/or extensions from [7.12](#page-116-3) may be called by the OS.

*Syntax:* ProtectionReturnType ProtectionHook( StatusType Fatalerror

180 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Description:* The application specific error hook is called whenever a Task or Category 2 ISR which belongs to the OS-Application causes an error.

If the general ErrorHook() is configured, the general ErrorHook() is called

before the application specific error hook is called (see [SWS\\_Os\\_00246\)](#page-117-2).

*Description:* The application specific startup hook is called during the start of the OS (after the

The application specific StartupHook is always called after the standard StartupHook() (see [SWS\\_Os\\_00236\)](#page-116-4) . If more than one OS-Application is configured which use startup hooks, the order of calls to the startup hooks of the different OS-

**[SWS\_Os\_00543]** ⌈Availability of StartupHook\_<App>(): Available in Scalability

user has started the OS via StartOS()).

<span id="page-179-0"></span>**8.7.2 Application specific StartupHook**

*Syntax:* void StartupHook\_<App>( void

*Service name:* StartupHook\_<App>

)

None

<span id="page-179-1"></span>**8.7.3 Application specific ErrorHook**

*Syntax:* void ErrorHook\_<App>(

StatusType Error

*Parameters (in):* Error The error which caused the call to the error hook

*Service name:* ErrorHook\_<App>

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

)

None

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

**[SWS\_Os\_00539]** ⌈

*Service ID[hex]:* --

*Parameters (out):* None *Return value:* None

Applications is not defined.

Classes 3 and 4. ⌋ ( )

**[SWS\_Os\_00540]** ⌈

*Service ID[hex]:* --

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋ ()

*Parameters (inout):*

⌋ ()

181 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

Type CounterType

Value {ecuc(Os/OsCounter)}

Kind ProvidedPort Interface OsService\_{Counter}

**[SWS\_Os\_00544]** ⌈Availability of ErrorHook\_<App>(): Available in Scalability

*Parameters (in):* Fatalerror The error which caused the action to shut down the operating system.

*Description:* The application specific shutdown hook is called whenever the system starts the

If the general ShutdownHook() is configured, the general ShutdownHook() is called after all application specific shutdown hook(s) are called (see [SWS\\_Os\\_00237\)](#page-117-3). If more OS-Applications with an application specific shutdown hook exist the order of calls to these application specific shutdown hooks is not

**[SWS\_Os\_00545]** ⌈Availability of ShutdownHook\_<App>(): Available in Scalability

Classes 3 and 4. ⌋ ( )

**[SWS\_Os\_00541]** ⌈

*Service ID[hex]:* --

*Parameters (out):* None *Return value:* None

<span id="page-180-1"></span>Classes 3 and 4. ⌋ ( )

**8.8 Service Interfaces**

<span id="page-180-2"></span>**8.8.1 Port interface of Os**

Port Defined Argument Value(s)

Name OsService

Description --

Variation --

*Parameters (inout):*

⌋ ()

defined.

**[]** ⌈

<span id="page-180-0"></span>**8.7.4 Application specific ShutdownHook**

*Syntax:* void ShutdownHook\_<App>(

StatusType Fatalerror

*Service name:* ShutdownHook\_<App>

)

None

shut down of itself.

182 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

⌋ ()

<span id="page-181-0"></span>**8.8.2 Client-Server-Interfaces**

Name OsService\_{Counter}

Variation ({ecuc(Os/OsCounter/OsSecondsPerTick)} != NULL)

1 E\_OS\_ACCESS

7 E\_OS\_STATE

8 E\_OS\_VALUE

0 E\_OK

3 E\_OS\_ID

Counter = {ecuc(Os/OsCounter.SHORT-NAME)}

This service reads the current count value of a counter (returning either the hardware timer ticks if counter is driven by hardware or the software ticks when user drives

Type TimeInMicrosecondsType

Variation --

E\_OK Operation successful

OsStatus.

Direction OUT

The <CounterID> was not valid

(development phase) shall be used.

Comment Contains the current tick value of the counter

The usage of this error value depends on the decision whether

standard (for production)or extended error checking

This can be configured by means of the ECUC parameter

**8.8.2.1 Os\_Service**

**[SWS\_Os\_00560]** ⌈

Possible Errors

Operations

Comments

Possible Errors

GetElapsedValue

GetCounterValue

Variation --

Parameters Value

counter).

E\_OS\_ID

Comment --

IsService true

Comment in: the previously read tick value of the counter

Comment The difference to the previous read value

Type TimeInMicrosecondsType

Type TimeInMicrosecondsType

out: the current tick value of the counter

183 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

Comments This service gets the number of ticks between the current tick value and a previously

Variation --

Variation --

E\_OK Operation successful

E\_OS\_ID The CounterID was not valid

E\_OS\_VALUE The given Value was not valid

Direction OUT

Direction INOUT

read tick value.

Value

ElapsedValue

**8.8.2.2 Implementation Data Types**

Kind Type

Derived from uint64

Name CounterType

Kind Type

Derived from uint32

Variation --

Description --

Variation --

Name TimeInMicrosecondsType

Description This data type identifies a counter.

**[SWS\_Os\_00794]** ⌈

**[SWS\_Os\_00786]** ⌈

Variation --

Parameters

Possible Errors

⌋ ()

⌋ ()

184 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

⌋ ()

> operating system

> > system call dispatcher

providing OS-Appl.

CallTrustedFunction(FunID,FunParPtr)

<trusted function>

<CheckAccess>

<Access Information>

E\_OS\_SERVICEID

E\_OK

185 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**Figure 9.1: System Call sequence chart**

The above sequence describes a call to the CallTrustedFunction service. It starts with a user who calls a service which requires itself a call to a trusted function. The service then packs the argument for the trusted function into a structure and calls CallTrustedFunction with the ID and the pointer as arguments. Afterwards the OS checks if the access to the requested service is valid. If no access is granted E\_OS\_SERVICEID is returned. Otherwise the trusted service itself is called and the

<span id="page-184-0"></span>**9 Sequence diagrams**

calling OS-Appl.

**sd Interactions**

<span id="page-184-1"></span>**9.1 Sequence chart for calling trusted functions**

<trusted function stub>

**alt Check permission**

[denied]

<trusted function stub>

[accepted]

<return value>

function checks the arguments for access right, etc.

**operating system**

ErrorHook (<Error>)

186 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

<span id="page-185-0"></span>**9.2 Sequence chart for usage of ErrorHook**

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

187 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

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

ShutdownOS

<span id="page-186-0"></span>**9.3 Sequence chart for ProtectionHook**

**sd Interactions**

**break** 

[protection error]

OS-Appl. <App> / Task / Category 2 ISR

StartupHook

188 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**OS-Appl. <App> operating system**

**Startup**

[system-/application-specific Startup Hook are configured]

**Normal Operation**

**Figure 9.4: StartupHook sequence chart**

The above sequence shows the flow of control during the startup of the OS. Like in OSEK OS the user calls the StartOS() service to start the OS. During the startup the startup hooks are called in the above order. The rest of the startup sequence is

StartupHook\_<App>

<span id="page-187-0"></span>**9.4 Sequence chart for StartupHook**

StartOS(<Mode>)

identical to the defined behaviour of OSEK OS.

**sd Interactions**

Initial

**alt** 

189 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

<span id="page-188-0"></span>**9.5 Sequence chart for ShutdownHook**

**sd Interactions**

**alt** 

to the caller.

**the IOC**

semantic).

<span id="page-188-2"></span>**9.6.1 LastIsBest communication**

The next sequence shows the behaviour in case of a shut down. The flow is the same as in OSEK OS with the exception that the shut down hooks of the OS-Applications are called before the general ShutdownHook is called. Note that the specific shutdown hooks of the application are not allowed to block, they must return

**OS-Appl. <App> operating system**

**Shutdown**

ShutdownHook\_<App>(<Error>)

ShutdownHook(<Error>)

Terminate Terminate

**Figure 9.5: ShutdownHook sequence chart**

<span id="page-188-1"></span>**9.6 Sequence diagrams of Sender Receiver communication over** 

The figure 11 shows a sequence of successful and failure cases in the interaction

between the IOC and the RTE in case of LastIstBest communication ("data"

[system-/application-specific Shutdown Hook are configured]

Rte\_Read\_<p>\_<o>(Rte\_Instance,

:RTE\_E\_OK

«module» RCV Core RTE :Rte

void\*)

Receiver Application (RCV Core)

190 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

sd Ioc LastIsBest

Sender Application (SND Core)

Rte\_Write\_<p>\_<o>(Std\_ReturnType,

«module» SND Core RTE :Rte

Rte\_Instance, void) IocWrite\_<IocId>[\_<SenderId>](<Data>, Std\_ReturnType)

:RTE\_E\_OK

The IOC reception buffer is copied into the buffer of the receiver application.

<span id="page-189-0"></span>**9.6.2 Queued communication without pull callback**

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

Receiver Application (RCV Core)

191 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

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

> «module» RCV Core RTE :Rte

> > Rte\_Receive\_<p>\_<o>(Rte\_Instance,

:RTE\_E\_OK

void\*)

RTE\_IocPullCB\_<IocId>()

:IOC\_E\_OK

:IOC\_E\_NO\_DATA :RTE\_E\_OK

IocReceive\_<IocId>(<Data>\*, Std\_ReturnType)

IocReceive\_<IocId>(<Data>\*, Std\_ReturnType)

Receiver Application (RCV Core)

192 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**Figure 14: IOC Queued Communication with callback** 

<span id="page-191-0"></span>**9.6.3 Queued communication with pull callback**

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

193 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

OsAppMode 1..\* OsAppMode is the object used to define ISO 17356-3

An OsAlarm may be used to asynchronously inform or activate a specific task. It is possible to start alarms automatically at

system start-up depending on the application mode.

<span id="page-192-0"></span>**10 Configuration Specification**

**10.1How to read this chapter**

define the rounding of specific parameters:

in the namefield of configuration parameters.

*SWS Item* **ECUC\_Os\_00396 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

*Module Name Os*

*Included Containers* 

*Post-Build Variant Support* false

OsAlarm 0..\*

Timeframes are "round down"

specification.

*SWS\_BSWGeneral.*

in chapters [7](#page-35-0) and 8.

<span id="page-192-4"></span>**10.2.1 Os**

<span id="page-192-2"></span>**10.1.1 Rules for paramters**

Os.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-192-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter

Chapter [10.2](#page-192-3) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

Some configuration parameters are configured as floating point values and sometimes these values must be rounded in order to be used. The following rules

The following chapters summarize all configuration parameters and their containers. Background information about the detailed meaning of the parameters can be found

For better readability OIL names of the 2.1 OS specification are given in curly braces

Execution times (for the timing protection) are "round down"

*Module Description* Configuration of the Os (Operating System) module.

<span id="page-192-3"></span>**10.2Containers and configuration parameters**

<span id="page-192-1"></span>Chapter [10.4](#page-239-1) specifies published information of the module Os.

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

*Description* This container specifies the parameters to set an event

*Description* Reference to the event that will be set by that alarm action

objects within API services.

OsApplication 0..\*

OsOS 1

OsPeripheralArea 0..65534

OsResource 0..\*

OsScheduleTable 0..\*

<span id="page-193-0"></span>**10.2.2 OsAlarmSetEvent**

*Configuration Parameters* 

*Multiplicity* 1

*SWS Item* **ECUC\_Os\_00016 :**  *Container Name* OsAlarmSetEvent

*SWS Item* **ECUC\_Os\_00017 :**  *Name* OsAlarmSetEventRef *Parent Container* OsAlarmSetEvent

*Type* Reference to [ OsEvent ]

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

194 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

195 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

<span id="page-194-0"></span>**10.2.3 OsAlarm**

*Description* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00003 :** 

*SWS Item* **ECUC\_Os\_00004 :** 

*SWS Item* **ECUC\_Os\_00005 :**  *Name* OsAlarmCounterRef

*Type* Reference to [ OsCounter ]

*Parent Container* OsAlarm

*Multiplicity* 1

*Name* OsAlarmAccessingApplication

*Type* Reference to [ OsApplication ]

*Container Name* OsAlarm

*Parent Container* OsAlarm

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* 

*Post-Build Variant* 

*Class* 

*Configuration Parameters* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00018 :**  *Name* OsAlarmSetEventTaskRef

*Type* Reference to [ OsTask ]

*Parent Container* OsAlarmSetEvent

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Reference to the task that will be activated by that event

*Link time* -- *Post-build time* --

depending on the application mode.

*Description* Reference to applications which have an access to this object.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to the assigned counter for that alarm

An OsAlarm may be used to asynchronously inform or activate a specific task. It is possible to start alarms automatically at system start-up

196 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Post-Build Variant Value* false

*Included Containers* 

<span id="page-195-0"></span>**10.2.4 OsAlarmAction**

*Container Choices* 

<span id="page-195-1"></span>**10.2.5 OsAlarmActivateTask**

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00007 :**  *Container Name* OsAlarmActivateTask

*SWS Item* **ECUC\_Os\_00008 :**  *Name* OsAlarmActivateTaskRef *Parent Container* OsAlarmActivateTask

*Type* Reference to [ OsTask ]

*Scope / Dependency* scope: local

OsAlarmAutostart 0..1

*SWS Item* **ECUC\_Os\_00006 :**  *Choice container Name* OsAlarmAction

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

expires.

*Container Name Multiplicity Scope / Dependency* 

*Link time* -- *Post-build time* --

mode.

OsAlarmAction 1 This container defines which type of notification is used when the alarm expires.

*Description* This container defines which type of notification is used when the alarm

OsAlarmActivateTask 0..1 This container specifies the parameters to activate a task. OsAlarmCallback 0..1 This container specifies the parameters to call a callback OS alarm action. OsAlarmIncrementCounter 0..1 This container specifies the parameters to increment a counter. OsAlarmSetEvent 0..1 This container specifies the parameters to set an event

*Description* This container specifies the parameters to activate a task.

*Description* Reference to the task that will be activated by that alarm action

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

If present this container defines if an alarm is started

automatically at system start-up depending on the application

197 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Description* Cycle time of a cyclic alarm in ticks. If the value is 0 than the alarm is not

<span id="page-196-0"></span>**10.2.6 OsAlarmAutostart**

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00011 :**  *Name* OsAlarmAutostartType *Parent Container* OsAlarmAutostart

*Type* EcucEnumerationParamDef

scope: local

cyclic.

*SWS Item* **ECUC\_Os\_00012 :**  *Name* OsAlarmCycleTime *Parent Container* OsAlarmAutostart

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Range* 0 ..

*Default value* --

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Os\_00009 :**  *Container Name* OsAlarmAutostart

*SWS Item* **ECUC\_Os\_00010 :**  *Name* OsAlarmAlarmTime *Parent Container* OsAlarmAutostart

*Type* EcucIntegerParamDef

0.

*Description* If present this container defines if an alarm is started automatically at

system start-up depending on the application mode.

*Description* The relative or absolute tick value when the alarm expires for the first time.

18446744073709551615

*Link time* -- *Post-build time* --

*Range* ABSOLUTE The alarm is started on startup via

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

18446744073709551615

*Value Configuration Class Pre-compile time* X All Variants

*Description* This specifies the type of autostart for the alarm..

Note that for an alarm which is RELATIVE the value must be at bigger than

SetAbsAlarm().

SetRelAlarm().

RELATIVE The alarm is started on startup via

198 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Post-Build Variant Value* false

*Multiplicity* 1..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00014 :**  *Container Name* OsAlarmCallback

*SWS Item* **ECUC\_Os\_00087 :**  *Name* OsAlarmCallbackName *Parent Container* OsAlarmCallback

*Type* EcucFunctionNameDef

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Multiplicity Configuration* 

*No Included Containers* 

<span id="page-197-0"></span>**10.2.7 OsAlarmCallback**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00013 :**  *Name* OsAlarmAppModeRef *Parent Container* OsAlarmAutostart

*Value Configuration Class Pre-compile time* X All Variants

performed

*Value Configuration Class Pre-compile time* X All Variants

*Type* Reference to [ OsAppMode ]

*Link time* -- *Post-build time* --

*Description* Reference to the application modes for which the AUTOSTART shall be

*Pre-compile time* X All Variants

*Description* This container specifies the parameters to call a callback OS alarm action.

*Description* Name of the function that is called when this alarm callback is triggered.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

199 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

dependency: Required for scalability class 3 and 4.

false: OS-Application is not trusted (default)

<span id="page-198-0"></span>**10.2.8 OsAlarmIncrementCounter**

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

<span id="page-198-1"></span>**10.2.9 OsApplication**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Os\_00395 :** 

*Description* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Os\_00114 :**  *Container Name* OsApplication

*SWS Item* **ECUC\_Os\_00115 :** 

*Type* EcucBooleanParamDef

*Name* OsTrusted *Parent Container* OsApplication

*SWS Item* **ECUC\_Os\_00302 :** 

*SWS Item* **ECUC\_Os\_00015 :** 

*Container Name* OsAlarmIncrementCounter

*Name* OsAlarmIncrementCounterRef *Parent Container* OsAlarmIncrementCounter

*Type* Reference to [ OsCounter ]

*Value Configuration Class Pre-compile time* X All Variants

*Description* This container specifies the parameters to increment a counter.

*Description* Reference to the counter that will be incremented by that alarm action

An AUTOSAR OS must be capable of supporting a collection of OS objects (tasks, interrupts, alarms, hooks etc.) that form a cohesive functional unit. This collection of objects is termed an OS-Application.

Access by other applications can be granted separately.

All objects which belong to the same OS-Application have access to each other. Access means to allow to use these objects within API services.

*Link time* -- *Post-build time* --

*Description* Parameter to specify if an OS-Application is trusted or not. true: OS-Application is trusted

> *Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* OsTrustedApplicationDelayTimingViolationCall

200 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Parent Container* OsApplication

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

protection or not.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Specifies the OsAlarms that belong to the OsApplication.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* References the OsCounters that belong to the OsApplication.

*Value Configuration Class Pre-compile time* X All Variants

write access is limited.

*Name* OsTrustedApplicationWithProtection

*Link time* -- *Post-build time* --

*Description* Parameter to specify if a trusted OS-Application is executed with memory

false: OS-Application has full write access (default)

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..\*

*SWS Item* **ECUC\_Os\_00234 :**  *Name* OsAppCounterRef *Parent Container* OsApplication

*Type* Reference to [ OsCounter ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Os\_00231 :**  *Name* OsAppAlarmRef *Parent Container* OsApplication

*Type* Reference to [ OsAlarm ]

*Default value* true *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* OsApplication

*SWS Item* **ECUC\_Os\_00394 :** 

*Type* EcucBooleanParamDef

*Description* Parameter to specify if a timing violation which occurs within an trusted

true: violation / call to ProtectionHook() is delayed

OS-Application is raised immediately of if it is delayed until the current task

true: OS-Application runs within a protected environment. This means that

returns to the calling OS-Application (return of CallTrustedFunction)

false: timing violation cause an immediate call to the ProtectionHook().

201 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Description* Reference to the Core Definition in the Ecuc Module where the CoreId is

defined. This reference is used to describe to which Core the

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Denotes which "EcucPartition" is implemented by this "OSApplication".

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* references which OsIsrs belong to the OsApplication

*Value Configuration Class Pre-compile time* X All Variants

OsApplication is bound.

*Type* Reference to [ EcucCoreDefinition ]

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant* 

*Class* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* OsApplication

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* 

*Post-Build Variant* 

*Class* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Os\_00392 :**  *Name* OsAppEcucPartitionRef

*SWS Item* **ECUC\_Os\_00221 :** 

*Type* Reference to [ OsIsr ]

*Name* OsAppIsrRef *Parent Container* OsApplication

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* OsApplication

*Multiplicity* 0..1

*Multiplicity* false

*Post-Build Variant* 

*SWS Item* **ECUC\_Os\_00393 :**  *Name* OsApplicationCoreRef

*Multiplicity Configuration* 

*Type* Reference to [ EcucPartition ]

*Multiplicity Configuration* 

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* References the OsScheduleTables that belong to the OsApplication.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* references which OsTasks belong to the OsApplication

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

protection hook requests it.

happened.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

202 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Description* Optionally one task of an OS-Application may be defined as Restart Task.

Multiplicity = 1: Restart Task is activated by the Operating System if the

Multiplicity = 0: No task is automatically started after a protection error

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* OsApplication

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Post-Build Variant* false

*SWS Item* **ECUC\_Os\_00120 :**  *Name* OsRestartTask *Parent Container* OsApplication

*Type* Reference to [ OsTask ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Os\_00116 :**  *Name* OsAppTaskRef *Parent Container* OsApplication

*Type* Reference to [ OsTask ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Os\_00230 :**  *Name* OsAppScheduleTableRef

*Type* Reference to [ OsScheduleTable ]

*Multiplicity Configuration* 

*Class* 

203 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Description* Select the OS-Application specific shutdown hook for the OS-Application.

*Pre-compile time* X All Variants

dependency: Required for scalability class 3 and 4.

0..\* Container to structure the configuration parameters of trusted

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

OsApplicationHooks 1 Container to structure the OS-Application-specific hooks

functions

*Description* Container to structure the OS-Application-specific hooks

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Multiplicity* 

*Class* 

n

*Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

<span id="page-202-0"></span>**10.2.10 OsApplicationHooks**

*SWS Item* **ECUC\_Os\_00020 :**  *Container Name* OsApplicationHooks

*SWS Item* **ECUC\_Os\_00213 :**  *Name* OsAppErrorHook *Parent Container* OsApplicationHooks

*Type* EcucBooleanParamDef

*Description* Select the OS-Application error hook.

true: Hook is called false: Hook is not called

*Value Configuration Class Pre-compile time* X All Variants

true: Hook is called false: Hook is not called

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

dependency: Required for scalability class 3 and 4.

*Multiplicity Configuration* 

*Included Containers* 

OsApplicationTrustedFunctio

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Os\_00125 :**  *Name* OsAppShutdownHook *Parent Container* OsApplicationHooks

*Type* EcucBooleanParamDef

dependency: Required for scalability class 3 and 4.

dependency: Required for scalability class 3 and 4.

*Description* Reference to the memory mapping containing details about the section

*Description* Select the OS-Application specific startup hook for the OS-Application.

true: Hook is called false: Hook is not called

*Value Configuration Class Pre-compile time* X All Variants

*Name* OsMemoryMappingCodeLocationRef

*Link time* -- *Post-build time* --

where the code is placed.

*Link time* -- *Post-build time* --

*Type* Foreign reference to [ SW-ADDR-METHOD ]

*Value Configuration Class Pre-compile time* X All Variants

204 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Description* Container to structure the configuration parameters of trusted functions

*Description* Trusted function (as part of a trusted OS-Application) available to other

describing that already.

OS-Applications. This also supersedes the ISO 17356-6 attribute TRUSTED in APPLICATION because the optionality of this parameter is

*Scope / Dependency* scope: ECU

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Post-Build Variant Value* false

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* --

*Scope / Dependency* scope: ECU

<span id="page-203-0"></span>**10.2.11 OsApplicationTrustedFunction**

*Container Name* OsApplicationTrustedFunction

*SWS Item* **ECUC\_Os\_00021 :** 

*SWS Item* **ECUC\_Os\_00254 :**  *Name* OsTrustedFunctionName *Parent Container* OsApplicationTrustedFunction

*Type* EcucFunctionNameDef

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Os\_00402 :** 

*Parent Container* OsApplicationHooks

*SWS Item* **ECUC\_Os\_00124 :**  *Name* OsAppStartupHook *Parent Container* OsApplicationHooks

*Type* EcucBooleanParamDef

205 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Description* Configuration information for the counters that belong to the OsApplication.

*Description* Maximum possible allowed value of the system counter in ticks.

*Link time* -- *Post-build time* --

18446744073709551615

*Value Configuration Class Pre-compile time* X All Variants

*regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*Description* 

<span id="page-204-0"></span>**10.2.12 OsAppMode**

*Configuration Parameters* 

<span id="page-204-1"></span>**10.2.13 OsCounter**

*Configuration Parameters* 

*Multiplicity* 1

*Range* 1 ..

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Os\_00026 :** 

*SWS Item* **ECUC\_Os\_00027 :** 

*Type* EcucIntegerParamDef

*Name* OsCounterMaxAllowedValue

*Container Name* OsCounter

*Parent Container* OsCounter

*Scope / Dependency* scope: local

*No Included Containers* 

*Scope / Dependency* scope: ECU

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

206 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Range* HARDWARE This counter is driven by some hardware

*Pre-compile time* X All Variants

SOFTWARE The counter is driven by some software

*SWS Item* **ECUC\_Os\_00028 :**  *Name* OsCounterMinCycle

*Type* EcucIntegerParamDef

*Description* The MINCYCLE attribute specifies the minimum allowed number of

18446744073709551615

*Link time* -- *Post-build time* --

*Description* The TICKSPERBASE attribute specifies the number of ticks required to

reach a counterspecific unit. The interpretation is implementation-specific.

e.g. a hardware timer unit.

which calls the IncrementCounter service.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* This parameter contains the natural type or unit of the counter.

*Link time* -- *Post-build time* --

counter ticks for a cyclic alarm linked to the counter.

*Parent Container* OsCounter

*Scope / Dependency* scope: local

*Parent Container* OsCounter

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00255 :**  *Name* OsCounterType *Parent Container* OsCounter

*Type* EcucEnumerationParamDef

scope: ECU

*Description* Time of one counter tick in seconds.

*SWS Item* **ECUC\_Os\_00030 :**  *Name* OsSecondsPerTick

*Type* EcucFloatParamDef

*Parent Container* OsCounter

*Multiplicity* 0..1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Os\_00029 :**  *Name* OsCounterTicksPerBase

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 1

*Range* 1 ..

*Default value* -- *Post-Build Variant Value* false

207 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

vendor specific extension.

nearest fitting tick value.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

This Container contains the information who will drive the

If the container does not exist (multiplicity=0) the timer is

If the container exists the OS can use the GPT interface to manage the timer. The user have to supply the GPT channel.

If the counter is driven by some other (external to the OS) source (like a TPU for example) this must be described as a

A time value will be converted to a timer tick value during generation and can later on accessed via the OsConstName. The conversation is done by rounding time values to the

Allows the user to define constants which can be e.g. used to

This configuration is only valid if the counter has

managed by the OS internally (OSINTERNAL).

compare time values with timer tick values.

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

*Range* [0 .. INF]

*Scope / Dependency* scope: ECU

*Parent Container* OsCounter

*Scope / Dependency* scope: local

OsDriver 0..1

OsTimeConstant 0..\*

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

*Class* 

*SWS Item* **ECUC\_Os\_00031 :** 

*Name* OsCounterAccessingApplication

*Type* Reference to [ OsApplication ]

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

208 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

timer. The user have to supply the GPT channel.

<span id="page-207-0"></span>**10.2.14 OsEvent**

*Configuration Parameters* 

*Multiplicity* 0..1

*Range* 0 ..

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Container Name* OsDriver

*SWS Item* **ECUC\_Os\_00371 :** 

*SWS Item* **ECUC\_Os\_00032 :**  *Name* OsGptChannelRef

*Description* Reference to the GPT channel.

*Parent Container* OsDriver

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*No Included Containers* 

<span id="page-207-1"></span>**10.2.15 OsDriver**

*Configuration Parameters* 

*Description* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Os\_00033 :** 

*SWS Item* **ECUC\_Os\_00034 :**  *Name* OsEventMask *Parent Container* OsEvent

*Type* EcucIntegerParamDef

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

18446744073709551615

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Container Name* OsEvent

209 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Type* Symbolic name reference to [ GptChannelConfiguration ]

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

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Post-Build Variant* 

*Class* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Container Name* OsHooks

*SWS Item* **ECUC\_Os\_00035 :** 

*SWS Item* **ECUC\_Os\_00036 :**  *Name* OsErrorHook *Parent Container* OsHooks

*Type* EcucBooleanParamDef

*Description* Error hook as defined by ISO 17356

*Multiplicity Configuration* 

*No Included Containers* 

<span id="page-208-0"></span>**10.2.16 OsHooks**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* OsHooks

*Scope / Dependency* scope: local

*Parent Container* OsHooks

*SWS Item* **ECUC\_Os\_00038 :**  *Name* OsPreTaskHook

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Os\_00037 :**  *Name* OsPostTaskHook

*Type* EcucBooleanParamDef

210 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

true: Hook is called false: Hook is not called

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

*Link time* -- *Post-build time* --

true: Protection hook is called on protection error

*Pre-compile time* X All Variants

dependency: Required for scalability class 2,3 and 4

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* OsHooks

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* OsHooks

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00040 :**  *Name* OsStartupHook *Parent Container* OsHooks

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*SWS Item* **ECUC\_Os\_00039 :**  *Name* OsShutdownHook

*Type* EcucBooleanParamDef

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Os\_00214 :**  *Name* OsProtectionHook

*Type* EcucBooleanParamDef

*Type* EcucBooleanParamDef

211 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* OsHooks

*Multiplicity* 0..1

*Post-Build Variant Value* false

*Container Name* OsIsr

*SWS Item* **ECUC\_Os\_00042 :**  *Name* OsIsrCategory

*Configuration Parameters* 

*Parent Container* OsIsr

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*No Included Containers* 

<span id="page-210-0"></span>**10.2.17 OsIsr**

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Os\_00041 :** 

*Type* EcucEnumerationParamDef

scope: local

*Type* Reference to [ OsResource ]

*SWS Item* **ECUC\_Os\_00043 :**  *Name* OsIsrResourceRef

*Parent Container* OsIsr

*Multiplicity* 0..\*

*Multiplicity* false

*Post-Build Variant* 

*Description* This attribute specifies the category of this ISR.

*SWS Item* **ECUC\_Os\_00402 :** 

*Value Configuration Class Pre-compile time* X All Variants

*Name* OsMemoryMappingCodeLocationRef

*Link time* -- *Post-build time* --

where the code is placed.

*Link time* -- *Post-build time* --

*Type* Foreign reference to [ SW-ADDR-METHOD ]

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to the memory mapping containing details about the section

*Description* The OsIsr container represents an ISO 17356 interrupt service routine.

CATEGORY\_2 Interrupt is of category 2

*Pre-compile time* X All Variants

*Range* CATEGORY\_1 Interrupt is of category 1

*Link time* -- *Post-build time* --

*Description* This reference defines the resources accessed by this ISR.

This container contains all parameters which are related to

If the container exists, the timing protection is used for this interrupt. If the container does not exist, the interrupt is not

supervised regarding timing violations.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

where the code is placed.

*Link time* -- *Post-build time* --

*Type* Foreign reference to [ SW-ADDR-METHOD ]

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to the memory mapping containing details about the section

timing protection

*Description* This container contains a list of times the interrupt uses resources.

the given resource (in seconds).

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter contains the maximum time the interrupt is allowed to hold

*Value Configuration Class Pre-compile time* X All Variants

*Name* OsMemoryMappingCodeLocationRef

*Container Name Multiplicity Scope / Dependency* 

212 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

dependency: Required for scalability class 2 and 4

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* OsIsr

*Multiplicity* 0..1

*Post-Build Variant Value* false

*Included Containers* 

*Scope / Dependency* scope: ECU

OsIsrTimingProtection 0..1

<span id="page-211-0"></span>**10.2.18 OsIsrResourceLock**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* [0 .. INF]

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Os\_00388 :**  *Container Name* OsIsrResourceLock

*SWS Item* **ECUC\_Os\_00389 :**  *Name* OsIsrResourceLockBudget

*Parent Container* OsIsrResourceLock

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Os\_00402 :** 

*Multiplicity Configuration* 

*Class* 

213 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Description* The parameter contains the maximum allowed execution time of the

*SWS Item* **ECUC\_Os\_00390 :** 

*Parent Container* OsIsrResourceLock

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF]

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Os\_00222 :**  *Name* OsIsrExecutionBudget *Parent Container* OsIsrTimingProtection

*Description* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

<span id="page-212-0"></span>**10.2.19 OsIsrTimingProtection**

*SWS Item* **ECUC\_Os\_00326 :**  *Container Name* OsIsrTimingProtection

*SWS Item* **ECUC\_Os\_00229 :** 

*Type* EcucFloatParamDef

*Name* OsIsrAllInterruptLockBudget *Parent Container* OsIsrTimingProtection

protection

violations.

seconds).

*Name* OsIsrResourceLockResourceRef

*Type* Reference to [ OsResource ]

*Description* Reference to the resource the locking time is depending on

*Link time* -- *Post-build time* --

dependency: Required for scalability class 2 and 4

*Description* This parameter contains the maximum time for which the ISR is allowed to

*Pre-compile time* X All Variants

dependency: Required for scalability class 2 and 4

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

This container contains all parameters which are related to timing

If the container exists, the timing protection is used for this interrupt. If the container does not exist, the interrupt is not supervised regarding timing

lock all interrupts (via SuspendAllInterrupts() or DisableAllInterrupts()) (in

*Value Configuration Class Pre-compile time* X All Variants

214 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Pre-compile time* X All Variants

interrupt (in seconds).

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

dependency: Required for scalability class 2 and 4

*Description* This parameter contains the maximum time for which the ISR is allowed to

*Pre-compile time* X All Variants

dependency: Required for scalability class 2 and 4

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This parameter contains the minimum inter-arrival time between successive interrupts (in seconds).

> *Link time* -- *Post-build time* --

> *Link time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

lock all Category 2 interrupts (via SuspendOSInterrupts()) (in seconds).

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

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

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF]

*SWS Item* **ECUC\_Os\_00223 :**  *Name* OsIsrTimeFrame *Parent Container* OsIsrTimingProtection

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Os\_00387 :** 

*Type* EcucFloatParamDef

*Name* OsIsrOsInterruptLockBudget *Parent Container* OsIsrTimingProtection

*Type* EcucFloatParamDef

215 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

SC2 -- SC3 -- SC4 --

*Description* A scalability class for each System Object "OS" has to be selected. In order to

customize the operating system to the needs of the user and to take full advantage of the processor features the operating system can be scaled according to the

If the scalability class is omitted this translates to the OIL AUTO mechanism.

*Post-build time* --

OsIsrResourceLock 0..\* This container contains a list of times the interrupt uses resources.

dependency: Required for scalability class 2 and 4

Per CPU exactly one OS object has to be defined.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

The OS uses the value internally. It depends on the ECU HW.

OS is the object used to define ISO 17356-3 properties for an ISO 17356

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Os\_00044 :** 

*SWS Item* **ECUC\_Os\_01019 :**  *Name* OsNumberOfCores

*Type* EcucIntegerParamDef

*Container Name* OsOS

*Parent Container* OsOS

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Parent Container* OsOS

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00259 :**  *Name* OsScalabilityClass

scalability classes.

*Range* SC1 --

*Type* EcucEnumerationParamDef

*Configuration Parameters* 

*Container Name Multiplicity Scope / Dependency* 

application.

*Description* Maximum number of cores that are controlled by the OS.

*Included Containers* 

<span id="page-214-0"></span>**10.2.20 OsOS**

*Description* 

216 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Select stack monitoring of Tasks/Category 2 ISRs true: Stacks are monitored false: Stacks are not monitored

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

STANDARD --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* The Status attribute specifies whether a system with standard or extended status

*Pre-compile time* X All Variants

has to be used. Automatic assignment is not supported for this attribute.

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

*Description* As defined by ISO 17356

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Os\_00047 :**  *Name* OsUseGetServiceId

*Parent Container* OsOS

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00048 :**  *Name* OsUseParameterAccess

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* EXTENDED --

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

217 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Parent Container* OsOS

*Scope / Dependency* scope: local

*Parent Container* OsOS

*Multiplicity* 1

*Included Containers* 

*Post-Build Variant* 

*Class* 

*Default value* true *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-216-0"></span>**10.2.21 OsPeripheralArea**

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 ..

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Os\_00397 :**  *Container Name* OsPeripheralArea

*SWS Item* **ECUC\_Os\_00400 :** 

*Type* EcucIntegerParamDef

*Parent Container* OsPeripheralArea

*Name* OsPeripheralAreaEndAddress

*Description* Last valid address of a peripheral area.

*SWS Item* **ECUC\_Os\_00049 :**  *Name* OsUseResScheduler

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Description* As defined by ISO 17356

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Link time* -- *Post-build time* --

*Description* The OsUseResScheduler attribute defines whether the resource

*Link time* -- *Post-build time* --

OsHooks 1 Container to structure all hooks belonging to the OS

*Description* Container to structure the configuration parameters of one peripheral area.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

18446744073709551615

*Value Configuration Class Pre-compile time* X All Variants

The container short name can be used to access this area.

RES\_SCHEDULER is used within the application.

218 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

sequence, memory or any hardware area.

An OsResource object is used to co-ordinate the concurrent access by tasks and ISRs to a shared resource, e.g. the scheduler, any program

*Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

18446744073709551615

18446744073709551615

*Link time* -- *Post-build time* --

*Description* Reference to application which have access to this object.

*Value Configuration Class Pre-compile time* X All Variants

*Name* OsPeripheralAreaAccessingApplication

*Type* Reference to [ OsApplication ]

*Scope / Dependency* scope: local

*Multiplicity* 1

*Range* 0 ..

*Default value* -- *Post-Build Variant Value* false *Scope / Dependency* scope: local

*Multiplicity* 1

*Range* 0 ..

*Multiplicity* false

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false *Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00401 :** 

*Parent Container* OsPeripheralArea

*SWS Item* **ECUC\_Os\_00252 :**  *Container Name* OsResource

*Default value* --

*Post-Build Variant* 

*Post-Build Variant* 

*Description* 

*No Included Containers* 

<span id="page-217-0"></span>**10.2.22 OsResource**

*Configuration Parameters* 

*SWS Item* **ECUC\_Os\_00398 :**  *Name* OsPeripheralAreaId *Parent Container* OsPeripheralArea *Description* Id of peripheral area.

*SWS Item* **ECUC\_Os\_00399 :** 

*Parent Container* OsPeripheralArea

*Type* EcucIntegerParamDef

*Name* OsPeripheralAreaStartAddress

*Description* First valid address of a peripheral area.

second name for a existing resource).

219 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*SWS Item* **ECUC\_Os\_00050 :**  *Name* OsResourceProperty

*Description* This specifies the type of the resource.

*Range* INTERNAL The resource is an internal resource.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Reference to applications which have an access to this object.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* The link to the resource. Must be valid if OsResourceProperty is LINKED.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

If OsResourceProperty is not LINKED the value is ignored.

LINKED The resource is a linked resource (a

STANDARD The resource is a standard resource.

*Type* EcucEnumerationParamDef

scope: local

*Name* OsResourceAccessingApplication

*Type* Reference to [ OsApplication ]

*SWS Item* **ECUC\_Os\_00051 :** 

*Parent Container* OsResource

*Scope / Dependency* scope: local

*Parent Container* OsResource

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Os\_00052 :** 

*Name* OsResourceLinkedResourceRef

*Type* Reference to [ OsResource ]

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Parent Container* OsResource

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

An OsScheduleTable addresses the synchronization issue by providing an encapsulation of a statically defined set of alarms that cannot be modified

220 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

<span id="page-219-0"></span>**10.2.23 OsScheduleTable**

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00144 :** 

*Type* EcucBooleanParamDef

*Parent Container* OsScheduleTable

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

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Os\_00145 :** 

*Parent Container* OsScheduleTable

*Name* OsScheduleTableCounterRef

*Type* Reference to [ OsCounter ]

*SWS Item* **ECUC\_Os\_00141 :**  *Container Name* OsScheduleTable

*SWS Item* **ECUC\_Os\_00053 :**  *Name* OsScheduleTableDuration

*Type* EcucIntegerParamDef

*Parent Container* OsScheduleTable

at runtime.

*Description* This parameter defines the modulus of the schedule table (in ticks).

18446744073709551615

*Link time* -- *Post-build time* --

*Description* true: first expiry point on the schedule table shall be processed at final

expiry point delay ticks after the final expiry point is processed.

false: the schedule table processing stops when the final expiry point is

*Value Configuration Class Pre-compile time* X All Variants

221 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Range* ABSOLUTE The schedule table is started during startup

*SWS Item* **ECUC\_Os\_00054 :** 

*Parent Container* OsScheduleTable

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

OsScheduleTableAutostart 0..1

<span id="page-220-0"></span>**10.2.24 OsScheduleTableAutostart**

*SWS Item* **ECUC\_Os\_00335 :** 

*Name* OsScheduleTableAutostartType *Parent Container* OsScheduleTableAutostart

*Type* EcucEnumerationParamDef

*Description* This specifies the type of the autostart for the schedule table.

*Container Name* OsScheduleTableAutostart

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*SWS Item* **ECUC\_Os\_00056 :** 

*Class* 

*Name* OsSchTblAccessingApplication

*Type* Reference to [ OsApplication ]

*Description* Reference to applications which have an access to this object.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Pre-compile time* X All Variants

schedule tables during runtime.

to the API calls to start schedule tables during runtime.

RELATIVE The schedule table is started during startup

SYNCHRON The schedule table is started during startup

service.

OsScheduleTableExpiryPoint 1..\* The point on a Schedule Table at which the OS activates tasks and/or sets events OsScheduleTableSync 0..1 This container specifies the synchronization parameters of the schedule table.

This container specifies if and how the schedule table is started on startup of the Operating System. The options to start a schedule table correspond to the API calls to start

This container specifies if and how the schedule table is started on startup of the Operating System. The options to start a schedule table correspond

with the StartScheduleTableAbs() service.

with the StartScheduleTableRel() service.

with the StartScheduleTableSynchron()

222 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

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

scope: local

*SWS Item* **ECUC\_Os\_00057 :** 

*Type* EcucIntegerParamDef

*Multiplicity* 0..1

*Range* 0 ..

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 1..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

<span id="page-221-0"></span>**10.2.25 OsScheduleTableEventSetting**

*Container Name* OsScheduleTableEventSetting

*Description* Event that is triggered by that schedule table.

*SWS Item* **ECUC\_Os\_00059 :** 

*Multiplicity Configuration* 

*No Included Containers* 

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

*Value* 

*Class* 

*Scope / Dependency* 

*Configuration* 

223 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

OsScheduleTableEventSetting 0..\* Event that is triggered by that schedule table.

*Configuration Parameters* 

*Multiplicity* 1

*Description* -- *Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 ..

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* 

*Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00061 :** 

*Type* Reference to [ OsTask ]

<span id="page-222-0"></span>**10.2.26 OsScheduleTableExpiryPoint**

*Container Name* OsScheduleTableExpiryPoint

*Name* OsScheduleTblExpPointOffset *Parent Container* OsScheduleTableExpiryPoint

events

*SWS Item* **ECUC\_Os\_00143 :** 

*SWS Item* **ECUC\_Os\_00062 :** 

*Type* EcucIntegerParamDef

*Name* OsScheduleTableSetEventTaskRef *Parent Container* OsScheduleTableEventSetting

*SWS Item* **ECUC\_Os\_00060 :** 

*Type* Reference to [ OsEvent ]

*Name* OsScheduleTableSetEventRef *Parent Container* OsScheduleTableEventSetting

*Description* Reference to event that will be set by action

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* The point on a Schedule Table at which the OS activates tasks and/or sets

*Description* The offset from zero (in ticks) at which the expiry point is to be processed.

18446744073709551615

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

224 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Description* The maximum negative adjustment that can be made to the expiry point

*Description* The maximum positive adjustment that can be made to the expiry point

OsScheduleTableTaskActivation 0..\* Task that is triggered by that schedule table.

<sup>t</sup>0..1 Adjustable expiry point

*Description* Task that is triggered by that schedule table.

*Description* Reference to task that will be activated by action

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-223-0"></span>**10.2.27 OsScheduleTableTaskActivation**

*Container Name* OsScheduleTableTaskActivation

*Name* OsScheduleTableActivateTaskRef *Parent Container* OsScheduleTableTaskActivation

*SWS Item* **ECUC\_Os\_00066 :** 

*SWS Item* **ECUC\_Os\_00067 :** 

*Type* Reference to [ OsTask ]

<span id="page-223-1"></span>**10.2.28 OsScheduleTblAdjustableExpPoint**

*Name* OsScheduleTableMaxLengthen *Parent Container* OsScheduleTblAdjustableExpPoint

offset (in ticks).

*Value Configuration Class Pre-compile time* X All Variants

offset (in ticks).

18446744073709551615

*Link time* -- *Post-build time* --

*Container Name* OsScheduleTblAdjustableExpPoint

*SWS Item* **ECUC\_Os\_00068 :** 

*SWS Item* **ECUC\_Os\_00069 :** 

*Type* EcucIntegerParamDef

*Description* Adjustable expiry point

OsScheduleTblAdjustableExpPoin

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00070 :** 

*Name* OsScheduleTableMaxShorten *Parent Container* OsScheduleTblAdjustableExpPoint

*Default value* -- *Post-Build Variant Value* false

*Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

225 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

IMPLICIT The counter driving the schedule table is

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: local

<span id="page-224-0"></span>**10.2.29 OsScheduleTableSync**

*SWS Item* **ECUC\_Os\_00063 :**  *Container Name* OsScheduleTableSync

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

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Os\_00065 :** 

*Name* OsScheduleTblSyncStrategy *Parent Container* OsScheduleTableSync

implicit.

*Type* EcucEnumerationParamDef

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Post-Build Variant* 

*Class* 

*Type* EcucIntegerParamDef

18446744073709551615

*Link time* -- *Post-build time* --

*Description* This container specifies the synchronization parameters of the schedule

*Description* This configuration is only valid if the explicit synchronization is used.

*Pre-compile time* X All Variants

18446744073709551615

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* AUTOSAR OS provides support for synchronization in two ways: explicit and

*Range* EXPLICIT The schedule table is driven by an OS

counter but processing needs to be synchronized with a different counter which is not an OS counter object.

the counter with which synchronisation is

*Value Configuration Class Pre-compile time* X All Variants

required.

NONE No support for synchronisation.

*Pre-compile time* X All Variants

*Description* An OsSpinlock object is used to co-ordinate concurrent access by

*Description* Lock method which is used when a spinlock is taken. Note that it is possible that a

*Pre-compile time* X All Variants

LOCK\_CAT2\_INTERRUPTS -- LOCK\_NOTHING -- LOCK\_WITH\_RES\_SCHEDULER --

*Link time* -- *Post-build time* --

*Description* Reference to OsApplications that have an access to this object.

*Link time* --

TASKs/ISR2s on different cores to a shared resource.

user (e.g. a Task) might hold more than one spinlock. In this case the last lock taken is forced to use at least a lock methode which locks as strong as the current one.

*Link time* -- *Post-build time* --

*Default value* NONE

*No Included Containers* 

<span id="page-225-0"></span>**10.2.30 OsSpinlock**

*Configuration Parameters* 

*Parent Container* OsSpinlock

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency*  scope: ECU

*SWS Item* **ECUC\_Os\_00258 :** 

*Container Name* OsSpinlock

*SWS Item* **ECUC\_Os\_01038 :**  *Name* OsSpinlockLockMethod

*Default value* LOCK\_NOTHING

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Os\_01021 :** 

*Parent Container* OsSpinlock

*Multiplicity* 1..\*

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Name* OsSpinlockAccessingApplication

*Type* Reference to [ OsApplication ]

*Range* LOCK\_ALL\_INTERRUPTS --

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

226 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Pre-compile time* X All Variants

227 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Description* This attribute defines the maximum number of queued activation requests

for the task. A value equal to "1" means that at any time only a single activation is permitted for this task. Note that the value must be a natural

*Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to OsApplications that have an access to this object.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

To check whether a spinlock can be occupied (in a nested way) without any danger of deadlock, a linked list of spinlocks can be defined. A spinlock can only be occupied in the order of the linked list. It is allowed to

If no linked list is specified, spinlocks cannot be nested.

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

skip a spinlock.

*Value Configuration Class Pre-compile time* X All Variants

*Description* This container represents an ISO 17356 task.

number starting at 1.

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Parent Container* OsSpinlock

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00073 :** 

*SWS Item* **ECUC\_Os\_00074 :**  *Name* OsTaskActivation

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Container Name* OsTask

*Parent Container* OsTask

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*No Included Containers* 

<span id="page-226-0"></span>**10.2.31 OsTask**

*Configuration Parameters* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Os\_01022 :**  *Name* OsSpinlockSuccessor

*Type* Reference to [ OsSpinlock ]

228 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Parent Container* OsTask

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_00076 :**  *Name* OsTaskSchedule

*Type* EcucEnumerationParamDef

scope: local

*Name* OsMemoryMappingCodeLocationRef

*SWS Item* **ECUC\_Os\_00402 :** 

*Parent Container* OsTask

*Multiplicity* 0..1

*Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* OsTask

*Multiplicity* 0..\*

*SWS Item* **ECUC\_Os\_00077 :** 

*Name* OsTaskAccessingApplication

*SWS Item* **ECUC\_Os\_00075 :**  *Name* OsTaskPriority *Parent Container* OsTask

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Description* The priority of a task is defined by the value of this attribute. This value has

ordering of the tasks.

*Value Configuration Class Pre-compile time* X All Variants

correspond to higher priorities.

*Link time* -- *Post-build time* --

*Description* The OsTaskSchedule attribute defines the preemptability of the task.

*Range* FULL Task is preemptable.

*Link time* -- *Post-build time* --

where the code is placed.

*Link time* -- *Post-build time* --

*Description* Reference to applications which have an access to this object.

*Type* Foreign reference to [ SW-ADDR-METHOD ]

*Value Configuration Class Pre-compile time* X All Variants

to be understood as a relative value, i.e. the values show only the relative

ISO 17356-3 defines the lowest priority as zero (0); larger values

If this attribute is set to NON, no internal resources may be assigned to this task.

NON Task is not preemptable.

*Pre-compile time* X All Variants

*Description* Reference to the memory mapping containing details about the section

229 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

OsTaskTimingProtection 0..1 This container contains all parameters regarding timing

application modes.

*Type* Reference to [ OsApplication ]

*Pre-compile time* X All Variants

*Description* This reference defines the list of events the extended task may react on.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

This container determines whether the task is activated during

If the task shall be activated during the system start-up, this container is present and holds the references to the application

the system start-up procedure or not for some specific

modes in which the task is auto-started.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This reference defines a list of resources accessed by this task.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant* 

*Class* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* OsTask

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* OsTask

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

OsTaskAutostart 0..1

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

*Class* 

*SWS Item* **ECUC\_Os\_00079 :**  *Name* OsTaskResourceRef

*Type* Reference to [ OsResource ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Os\_00078 :**  *Name* OsTaskEventRef

*Type* Reference to [ OsEvent ]

*Multiplicity Configuration* 

protection of the task.

*Description* Reference to application modes in which that task is activated on startup of

*Pre-compile time* X All Variants

*Description* This container contains the worst case time between getting and releasing

*Description* This parameter contains the maximum time the task is allowed to lock the

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

a given resource (in seconds).

resource (in seconds)

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

This container determines whether the task is activated during the system

If the task shall be activated during the system start-up, this container is present and holds the references to the application modes in which the

start-up procedure or not for some specific application modes.

<span id="page-229-0"></span>**10.2.32 OsTaskAutostart**

*Description* 

*Configuration Parameters* 

*Multiplicity* 1..\*

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* 

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* [0 .. INF]

<span id="page-229-1"></span>**10.2.33 OsTaskResourceLock**

*SWS Item* **ECUC\_Os\_00082 :**  *Container Name* OsTaskResourceLock

*SWS Item* **ECUC\_Os\_00083 :** 

*Parent Container* OsTaskResourceLock

*Type* EcucFloatParamDef

*Name* OsTaskResourceLockBudget

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Os\_00080 :**  *Container Name* OsTaskAutostart

*SWS Item* **ECUC\_Os\_00081 :**  *Name* OsTaskAppModeRef *Parent Container* OsTaskAutostart

task is auto-started.

the OS

*Type* Reference to [ OsAppMode ]

230 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

231 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Description* This parameter contains the maximum allowed execution time of the task

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

dependency: Required for scalability class 2 and 4

dependency: Required for scalability class 2 and 4

*Description* This container contains all parameters regarding timing protection of the

*Description* This parameter contains the maximum time for which the task is allowed to

*Pre-compile time* X All Variants

dependency: Required for scalability class 2 and 4

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

lock all interrupts (via SuspendAllInterrupts() or DisableAllInterrupts()) (in

*Scope / Dependency* scope: ECU

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF]

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Os\_00185 :**  *Name* OsTaskExecutionBudget *Parent Container* OsTaskTimingProtection

*Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

<span id="page-230-0"></span>**10.2.34 OsTaskTimingProtection**

*SWS Item* **ECUC\_Os\_00325 :**  *Container Name* OsTaskTimingProtection

*SWS Item* **ECUC\_Os\_00085 :** 

*Type* EcucFloatParamDef

task.

*Name* OsTaskAllInterruptLockBudget *Parent Container* OsTaskTimingProtection

seconds).

*SWS Item* **ECUC\_Os\_00084 :** 

*Parent Container* OsTaskResourceLock

*Type* Reference to [ OsResource ]

*Name* OsTaskResourceLockResourceRef

*Description* Reference to the resource used by the task

*Value Configuration Class Pre-compile time* X All Variants

232 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Link time* --

*Pre-compile time* X All Variants

(in seconds).

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

dependency: Required for scalability class 2 and 4

*Description* This parameter contains the maximum time for which the task is allowed to

*Pre-compile time* X All Variants

dependency: Required for scalability class 2 and 4

*Description* The minimum inter-arrival time between activations and/or releases of a

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

task (in seconds).

*Value Configuration Class Pre-compile time* X All Variants

lock all Category 2 interrupts (via SuspendOSInterrupts()) (in seconds).

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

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

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF]

*SWS Item* **ECUC\_Os\_00391 :**  *Name* OsTaskTimeFrame *Parent Container* OsTaskTimingProtection

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Os\_00086 :** 

*Type* EcucFloatParamDef

*Name* OsTaskOsInterruptLockBudget *Parent Container* OsTaskTimingProtection

*Type* EcucFloatParamDef

233 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

<span id="page-232-1"></span>**10.3 Containers and configuration parameter extensions of the** 

This section describes the content of the IOC Configuration Description that is

*Description* Configuration of the IOC (Inter OS Application Communicator).

*Post-build time* --

time values with timer tick values.

*Description* This parameter contains the value of the constant in seconds.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

dependency: Only available in scalability class 2 and 4

rounding time values to the nearest fitting tick value.

and releasing a given resource (in seconds).

Allows the user to define constants which can be e.g. used to compare

A time value will be converted to a timer tick value during generation and can later on accessed via the OsConstName. The conversation is done by

OsTaskResourceLock 0..\* This container contains the worst case time between getting

*Scope / Dependency* scope: ECU

<span id="page-232-0"></span>**10.2.35 OsTimeConstant**

*SWS Item* **ECUC\_Os\_00386 :**  *Container Name* OsTimeConstant

*SWS Item* **ECUC\_Os\_00002 :**  *Name* OsTimeValue *Parent Container* OsTimeConstant

*Type* EcucFloatParamDef

*Container Name Multiplicity Scope / Dependency* 

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

**IOC**

<span id="page-232-2"></span>**10.3.1 OsIoc**

*Range* [0 .. INF]

*Scope / Dependency* scope: ECU

needed for the generation of the IOC API.

*SWS Item* **ECUC\_Os\_01000 :** 

*Container Name* OsIoc

*Configuration Parameters* 

*Included Containers* 

Representation of a 1:1 or N:1 or N:M (unqueued only)

communication between software parts located in different OS-Applications that are bound to the same or to different cores. The name shall begin with the name of the sending software service and be followed by a unique identifier delivered by the sending software service. In the case of RTE as user attention shall be paid on the fact that uniqueness for identifier names has to be reached over ports, data elements, object instances and maybe additional identification properties (E.g. Case 1:N

234 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Link time* --

*Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

mapping to 1:1).

<NameSpace>\_UniqueID

Representation of a 1:1 or N:1 or N:M (unqueued only) communication between software parts located in different OS-Applications that are bound

The name shall begin with the name of the sending software service and be followed by a unique identifier delivered by the sending software service. In the case of RTE as user attention shall be paid on the fact that uniqueness for identifier names has to be reached over ports, data elements, object instances and maybe additional identification properties

This configuration information shall allow the optimization of the needed memory for communications requiring buffers within the RTE and within

Example:

to the same or to different cores.

(E.g. Case 1:N mapping to 1:1).

a queued communication.

<NameSpace>\_UniqueID

*Description* This attribute defines the size of the IOC internal queue to be allocated for

Example:

the IOC.

OsIocCommunication 0..\*

<span id="page-233-0"></span>**10.3.2 OsIocCommunication**

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Os\_01003 :**  *Container Name* OsIocCommunication

*SWS Item* **ECUC\_Os\_01001 :**  *Name* OsIocBufferLength *Parent Container* OsIocCommunication

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

Representation of receiver properties for one communication. For each OsIocCommunication one (1:1) or many receivers (N:M) have to be defined. This container should be instantiated

Representation of sender properties for one communication. For each OsIocCommunication one (1:1) or many senders (N:1 or N:M) have to be defined. Multiplicity > 1 (N:1 or N:M

communication) is only allowed for Multiplicity of

This container should be instantiated within an

Representation of sender properties for one communication. For each OsIocCommunication one (1:1) or many senders (N:1 or N:M) have to be defined. Multiplicity > 1 (N:1 or N:M communication) is only allowed for

This container should be instantiated within an OsIocCommunication.

FUNCTION Communication is implemented as a

MACRO Communication is implemented as a

function is used.

function

macro

235 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Post-build time* --

*Link time* -- *Post-build time* --

OsIocDataProperties 1..\* Data properties of the data to be transferred on the IOC

communication channel.

OsIocDataTypeRef = 1.

OsIocCommunication.

Multiplicity of OsIocDataTypeRef = 1.

*Description* This parameter is used to select whether this communication is implemented as a

*Range* DO\_NOT\_CARE It is not defined whether a macro or a

within an OsIocCommunication.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Scope / Dependency* scope: local

OsIocReceiverProperties 1..\*

OsIocSenderProperties 1..\*

<span id="page-234-0"></span>**10.3.3 OsIocSenderProperties**

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Class* 

*SWS Item* **ECUC\_Os\_01036 :** 

*Default value* DO\_NOT\_CARE

*Parent Container* OsIocSenderProperties

*Type* EcucEnumerationParamDef

*Name* OsIocFunctionImplementationKind

macro or as a function.

*SWS Item* **ECUC\_Os\_01015 :**  *Container Name* OsIocSenderProperties

*Included Containers* 

236 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Description* Representation of a sender in a N:1 or N:M communication to distinguish

*Pre-compile time* X All Variants

*Description* This attribute is a reference to the sending OS-Application instance defined

communication has to be realized

This information shall allows the generator to get additional information

The core identifiers to find out if an intra or an inter core

 The protection properties of the communicating OS-Applications to find out which protection boundaries have to be crossed.

Interrupt details in case of cross core notification to realize over

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

in the configuration file of the OS.

IRQs

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

necessary for the code generation like:

This parameter does not exist in 1:1 communication.

*Link time* -- *Post-build time* --

between senders.

*Value Configuration Class Pre-compile time* X All Variants

scope: local

*SWS Item* **ECUC\_Os\_01016 :**  *Name* OsIocSenderId

*Multiplicity* 0..1

*Post-Build Variant* 

*Class* 

*Range* 0 .. 255 *Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Os\_01014 :** 

*Parent Container* OsIocSenderProperties

*Name* OsIocSendingOsApplicationRef

*Type* Reference to [ OsApplication ]

*Multiplicity Configuration* 

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* OsIocSenderProperties

*Type* EcucIntegerParamDef

*Value* 

*Class* 

*Scope / Dependency* 

*Configuration* 

Representation of receiver properties for one communication. For each OsIocCommunication one (1:1) or many receivers (N:M) have to be

function is used.

function

macro

In case of non existence of this attribute no ReceiverPullCB notification shall be applied by the IOC. The name of the function shall begin with the name of the receiving module, followed with a callback name and followed

If this attribute does not exist, it means that no ReceiverPullCB shall be called (No notification from IOC is required). If this attribute exists the IOC

defined. This container should be instantiated within an

FUNCTION Communication is implemented as a

MACRO Communication is implemented as a

*Description* This parameter is used to select whether this communication is implemented as a

*Range* DO\_NOT\_CARE It is not defined whether a macro or a

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* This attribute defines the name of a callback function that the IOC shall call on the receiving core for each data reception.

Example: void RTE\_ReceiverPullCB\_RTE25 (void).

shall call the callback function on the receiving core.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

OsIocCommunication.

237 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

<span id="page-236-0"></span>**10.3.4 OsIocReceiverProperties**

*SWS Item* **ECUC\_Os\_01037 :** 

*Default value* DO\_NOT\_CARE

*Parent Container* OsIocReceiverProperties

*Type* EcucEnumerationParamDef

scope: local

by the IocId.

*SWS Item* **ECUC\_Os\_01010 :**  *Name* OsIocReceiverPullCB *Parent Container* OsIocReceiverProperties

*Type* EcucFunctionNameDef

*Multiplicity* 0..1

*Default value* - *maxLength* --

*Name* OsIocFunctionImplementationKind

macro or as a function.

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

*SWS Item* **ECUC\_Os\_01017 :**  *Container Name* OsIocReceiverProperties

238 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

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

*minLength* - *regularExpression* --

*Multiplicity Configuration* 

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Range* 0 .. 255

*Post-Build Variant Value* false

<span id="page-237-0"></span>**10.3.5 OsIocDataProperties**

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_01023 :**  *Container Name* OsIocDataProperties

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

239 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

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

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

channel.

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Os\_01005 :**  *Name* OsIocDataTypeRef *Parent Container* OsIocDataProperties

*Multiplicity Configuration* 

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Os\_01024 :**  *Name* OsIocInitValue *Parent Container* OsIocDataProperties

*Type* EcucStringParamDef

*Post-Build Variant* 

*Class* 

240 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

<span id="page-239-1"></span><span id="page-239-0"></span>**10.4 Published Information**

> «executable» executable program

operating system

generates/configures

(output-) section

1

1..\*

241 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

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

<span id="page-240-0"></span>**11 Generation of the OS**

<span id="page-240-1"></span>**11.1Read in configuration** 

<span id="page-240-2"></span>**11.2Consistency check**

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

242 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00045]** ⌈If timing protection is configured together with OSEK OS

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

Category 1 interrupts, the consistency check shall issue a warning. ⌋ ( )

PostTaskHook the consistency check shall issue a warning. ⌋ ( )

OS-Application the consistency check shall issue an error. ⌋ ( )

SC4 the consistency check shall issue an error. ⌋ ( )

task, the consistency check shall issue an error. ⌋ ( )

access to the task, the consistency check shall issue an error. ⌋ ( )

issue an error⌋ ( )

issue an error. ⌋ ( )

a warning.. ⌋ ( )

error. ⌋ ( )

**[SWS\_Os\_00562]** ⌈If timing protection is configured together with Pre- or

243 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

**[SWS\_Os\_00461]** ⌈If OsScalabilityClass is SC2, SC3 or SC4 AND Alarm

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

Callbacks are configured the conistency check shall isuue an error. ⌋ ( )

<span id="page-242-0"></span>**11.3Generating operating system**

containing the interrupt vector table. ⌋ (SRS\_Os\_11019)

( )

(SRS\_Frt\_00047)

3

5

244 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

In OSEK OS, PreTask & PostTask Hooks run at the level of the OS with unrestricted access rights and therefore must be trusted. It is strongly recommended that these hook routines are only used during debugging and are not used in a final product.

When an OS-Application is killed the shutdown and startup hooks of the OS-Application are not called. Cleanup of OS-Application specific data can be done in

All application-specific hook functions (startup, shutdown and error) must return

Address checking shall be done before data is accessed. Special care must be taken if parameters passed by reference point to the stack space of a task or interrupt, because this address space might no longer belong to the task or interrupt when the

The following code fragment shows an example how a trusted function is called and

<span id="page-243-0"></span>**12 Application Notes**

(blocking or endless loops are not acceptable).

<span id="page-243-2"></span>**12.2 Providing Trusted Functions**

how the checks should be done.

<span id="page-243-1"></span>**12.1 Hooks**

the restart task.

address is used.

245 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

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

struct parameter\_struct local\_struct;

 return(FUNCTION\_DOES\_NOT\_EXIST); return(local\_struct.return\_value);

 local\_struct.name1 = parameter1; local\_struct.name2 = parameter2;

246 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

Trusted OS-Applications can be permitted access to IO space. As software components can not be allowed direct access to the hardware, software components

Note: Since the service of CallTrustedFunction() is very generic, it is needed to define a stub-interface which does the packing and unpacking of the arguments (as the example show). Depending on the implementation the stub interface may be

(partly) generated by the generation tool.

/\* error handling \*/

<span id="page-245-0"></span>**12.3 Software Components and OS-Applications**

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

247 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

Schedule tables in the AUTOSAR OS may be synchronized with a global (network)

1. Using the FlexRay interface's services for controlling timer interrupts related to global time to provide a "hardware" counter tick source to drive the processing

can not be trusted OS-Applications because this would violate this protection feature.

The AUTOSAR Virtual Function Bus (VFB) specification places no restrictions on how runnables from software components are mapped to OS tasks. However, the protection mechanisms in AUTOSAR OS apply only to OS managed objects. This

If runnables need to be protected they must therefore be allocated to different tasks

If multiple software components from the same application are to reside on the same processor, then, assuming protection is required between applications (or parts thereof) on the same processor, this rule could be modified to relax the scope of

If an OS-Application is killed and the restart task is activated it can not assume that the startup of the OS-Application has finished. Maybe the fault happened in the

The OS currently assumes that the global time synchronization is done by the user (unless implicit synchronization is used). This allows maximum flexibility regarding the time source. For synchronization with e.g. FlexRay some glue code may be

application startup hook and no task of the application was started so far.

necessary which transfer the information from the time source to the OS.

*"When allocating runnables to tasks, only allocate runnables from the same* 

*"When allocating runnables to tasks, only allocate runnables from the same* 

The configuration process must ensure that this is the case.

Are not protected from each other at runtime

*software component into the same task."*

*application into the same task."*

<span id="page-246-0"></span>**12.4 Global Time Synchronization**

<span id="page-246-1"></span>**12.5 Working with FlexRay**

time provided by FlexRay in essentially two ways:

of a schedule table (implicit synchronization)

Share the same protection boundary

means that all runnables in a task:

and those tasks protected accordingly.

A simple rule can suffice:

protection to the application:

2. Using the FlexRay interface's service for accessing the current global time and passing this into the OS through the SyncScheduleTable() OS service call

In FlexRay time is presented as a tuple of a Cycle and a MacrotickOffset within the

In AUTOSAR OS a schedule table is associated with an underlying counter that has a notion of ticks. It is therefore possible to synchronize with either the Cycle or the tuple of Cycle/MacrotickOffset to give the resolution of synchronization required by

If Cycle only resolution is required then an OS COUNTER object should be configured to have a OsCounterMaxAllowedValue equal to the maximum number of Cycles. If Cycle/MacrotickOffset is required then an OS COUNTER object should be configured with a OsCounterMaxAllowedValue of the maximum number of Cycles multiplied by the MacrotickOffset. This provides the OS with a time base against

Synchronization between the OS and an external global time source is provided by telling the OS the global time through the SyncScheduleTable() service call. This call takes a scalar parameter of TickType so to interface this to FlexRay's representation of time a small conversion needs to be done. The following example assumes a

SyncScheduleTable(Tbl, ((OSTIME(Cycle) << 16)+(OSTIME(Macrotick))));

Telling the ScheduleTable that GlobalTime can be done when the application detects that the FlexRay controller has lost synchronization with the network (by polling the controller sync status). The following code indicates how this can be used to force an associated ScheduleTable into the SCHEDULETABLE\_RUNNING state from the

if (FrIf\_GetSyncState(Controller, &CurrentSyncStatus) == E\_OK) {

Of course, other actions are possible here, like stopping the ScheduleTable, as best

Cycle of 255 with 65535 Macroticks per Cycle. TickType is at least 24-bits wide.

FrIf\_GetGlobalTime(Controller, &Cycle, &Macrotick);

cycle. Cycle is an 8-bit value and MacrotickOffset is a 16-bit value.

This section looks at the second option only.

which a ScheduleTable can be synchronized.

#define OSTIME(x) (TickType)(x);

SCHEDULETABLE\_RUNNING\_AND\_SYNCHRONOUS state.

Fr\_SyncStateType CurrentSyncStatus;

SetScheduleTableAsync(Table);

<span id="page-247-0"></span>**12.6Migration from OIL to XML**

or between different tools during development.

if (CurrentSyncStatus == FR\_ASYNC ) {

the application.

 } }

fits user requirements.

248 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

This version of the AUTOSAR OS specification does not directly support the configuration via OIL. The support for OIL was dropped in favour of XML because XML is the standard configuration language in AUTOSAR and is essential if configuration data has to be imported / exported from / to other AUTOSAR modules

249 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

Application to whom the Task belongs (if existant) and the used stack.

Since OIL and XML are both ASCII formats a tool vendor may offer a possibility to import (old) OIL files and to store them as (AUTOSAR OS) XML files. Currently all

Note that for showing conformance to the OSEK OS specification, each OSEK OS vendor must support OIL. This means that practically each AUTOSAR OS vendor will offer some sort of import of OIL configurations – at least to show the OSEK OS

As stated in [7.1.2.1](#page-35-4) AUTOSAR OS treats RES\_SCHEDULER as a normal resource. If you have legacy code which is migrated to AUTOSAR OS please take care of the

 In OSEK OS there is no need to configure the RES\_SCHEDULER in the OIL file. If you migrate to AUTOSAR OS the configuration is done in XML and each resource must be properly configured. The easiest way to do this is to configure a resource RES\_SCHEDULER in XML (OsResource) and allow any Task in your

Avoid that ISRs are using the RES\_SCHEDULER. In OSEK OS this is also not

 Make the RES\_SCHEDULER a STANDARD resource (at least not an INTERNAL resource). The symbol RES\_SCHEDULER must be present which is not the case if

 If you are using OS-Applications, the RES\_SCHEDULER should belong to a trusted OS-Application. Tasks of other OS-Applications should be configured to have the

For the AUTOSAR OS the following information may be useful for users and should

General information about how to retrieve the current (active) Task or ISR and

For ISRs: Information about the name of interrupts, their mapping to the ISR

 For Tasks: Information about the name of the Task, its identifier, the task state, the possible priorities, the event mask (if its an extended task), the OS-

 For Resources: Information about the name of the Resource, its mapping to the identifier, its priority and the current owner (the Task/ISR which currently

be considert for debug support (and may be published, e.g. in the BSWMD):

identifier, the associated hardware and the used stack(s).

known vendors support at least the import of existing OIL configurations.

<span id="page-248-0"></span>**12.7Migrating RES\_SCHEDULER in AUTOSAR OS**

.

conformance.

following aspects:

possible.

system to use this resource<sup>7</sup>

right to access the resource.

holds the Resource)

 7

<span id="page-248-1"></span>**12.8Debug support**

the resource is an INTERNAL resource.

their (current) priority and (current) stack.

This work can be done automatically by a configuration tool duirng importing an OIL file

 For Alarms: Information about the name of the Alarm, its mapping to the identifier, the counter to whom it belong, the action which is executed on expiry and the current state (running or stopped). In running state the next

For Counters: Information about the name of the Counter, its mapping to the

 For Schdule Tables: Information about the name of the Schedule Table, its mapping to the identifier, its current state and the next expiry point (if the table

 For OS-Applications: Information about the name of the OS-Application, its mapping to the identifier, its current state and the memory sections assigned

User documentation should contain information about the implemeted debug

Peripheral protection requires configuration on the core level usually conditioned by a supervisor access. For this reason the task of the peripheral protection is assigned to

When using the memory protection unit, it is reasonable if two or more protected region descriptors are available for peripheral protection mechanism. The region descriptors shall be programmed to allow access to those peripherals the current OS-Application shall work with. The defined regions shall cover all memory mapped configuration registers for the periphiherals to be protected. The advantage of using the MPU is that the configuration is the same as for memory protection. One of the disadvantages of this method is that it could be impossilbe to cover all peripheral control registers with available MPU region descriptors. The number of such

Beware that using this method may have implication to the linker file of the project

Second method is using a dedicated register protection schema. This method shall allow to precisely select peripherals for every OS Application. However the number of peripherals may make the register protection implementation rather bulky. Therefore it is advisable to reduce the number of protected peripherals to a reasonable value.

For both methods the configuration shall be placed into custom OS Application properties. The configuration shall be active when a task (or ISR) of a particular OS

expiry in ticks and the possible cycle time shall be also published.

identifier, its associated alarms and the current counter value.

is running).

features.

the OS module.

- using MPU

descriptors is typically low.

software configuration.

Application is running.

to it (if memory protection is used).

<span id="page-249-0"></span>**12.9 Integration hints for peripheral protection**

Peripheral protection may be implemented in two ways

- using dedicated peripheral protection units of the target MCU.

250 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

251 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

Please note that some of these actions need to be performed even if an OSApplication is merely terminated and not restarted. For example, it may still be necessary to stop all signals and signal groups used by the OSApplication.

<span id="page-250-0"></span>**12.10 Termination of OSApplications**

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

252 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

Consequently, in such a case it is necessary to activate the restart task to perform the necessary cleanup even if the OSApplication is only terminated and not restarted. Calling TerminateApplication(<ownappid>,NO\_RESTART) in the restart task will

finally set the OSApplication to APPLICATION\_TERMINATED.

253 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

The notation of possible error codes resulting from server calls follows the approach in the meta-model. It is a matter of the RTE specification [\[9\],](#page-16-6) how those error codes

<span id="page-252-0"></span>**13 AUTOSAR Service implemented by the OS** 

This chapter is an addition to the specification of the Operating System. Whereas the other parts of the specification define the behavior and the C-interfaces of the OS module, this chapter formally specifies the corresponding AUTOSAR Service in terms of the SWC Template. The interfaces described here will be visible on the VFB and are used by the RTE generator to create the glue code between the application

The AUTOSAR Operating System is normally not used directly by SWCs. Even the other BSW modules which are below the RTE are using the BSW Scheduler to have access to OS services. The BSW Scheduler of course uses the OS to implement its

Nevertheless there is one case where it makes sense to allow SWCs access to

A service to get the current value of a – hardware or software – counter

Since the number of timers in an ECU is limited it make sense to share these units across several SWCs. The functionality of the timer services of the OS

A service which calculates the time difference between the current timer value

 Both services will return real time values instead of ticks. This limits the access to the services to those counters which are counting time. Other counters e.g.

<span id="page-252-1"></span>**13.1Scope of this Chapter**

software (SWC) and the OS.

features, e.g. critical sections.

The following definitions are interpreted to be in

<span id="page-252-3"></span>ARPackage AUTOSAR/Services/Os

which are offered to the SWCs are:

will be passed via the actual API.

and a given (previouls read) timer value

counting errors or angles are not accessible.

The detailed port interface can be found in chapter [8.8.](#page-180-1)

<span id="page-252-4"></span>**13.3Specification of the Ports and Port Interfaces**

<span id="page-252-2"></span>**13.1.1 Package**

**13.2 Overview**

services of the OS: Timer services

254 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

<span id="page-253-0"></span>**14 Outlook on Memory Protection Configuration**

chapter 8.2 of »Specification of Memory Mapping«, Version 1.0.1).

symbols) in the specification mentioned above.

section (Task/ISR or OS-Application) in separate files.

global data, and one segment for code.

the configuration might work.

file).

<span id="page-253-1"></span>**14.1Configuration Approach**

As stated before, memory protection configuration is not standardized yet.

Nevertheless it seems helpful to contribute a recommendation in this chapter, how

Both, SW-Components and BSW modules, map code and variables to dedicated, disjoined memory sections (see meta-class»ObjectFileSection« in chapter 7.3 of »Software Component Template«, Version 2.0.1, and »module specific sections« in

This essential precondition (avoid an inseparable conglomeration of variables in the default section) can be used to support configuration of memory protection domains:

1. The generator can save for each OS-Application a (processor-specific) maximum number of output sections for data in a file (to be used in the linker

2. The generator can uniquely identify the address spaces of the data output sections with symbols using the naming convention (see »memory allocation keywords« \_STOP\_SEC\_VAR and \_START\_SEC\_VAR for start and stop

The input data sections in the object files of an OS-Application can then be assigned to the output sections (with potential tool support). Usually, this is one segment for

To archieve portability, the user shall group all variables belonging to a private data

255 of 255 Document ID 034: AUTOSAR\_SWS\_OS - AUTOSAR confidential -

<span id="page-254-0"></span>**15 Not applicable requirements**

SRS\_Frt\_00032)

**[SWS\_Os\_00767]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00170, SRS\_BSW\_00419, SRS\_BSW\_00381, SRS\_BSW\_00412, SRS\_BSW\_00383, SRS\_BSW\_00384, SRS\_BSW\_00375, SRS\_BSW\_00406, SRS\_BSW\_00168, SRS\_BSW\_00407, SRS\_BSW\_00423, SRS\_BSW\_00337, SRS\_BSW\_00369, SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00409, SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_00437, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00415, SRS\_BSW\_00325, SRS\_BSW\_00342, SRS\_BSW\_00007, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00441, SRS\_BSW\_00305, SRS\_BSW\_00307, SRS\_BSW\_00310, SRS\_BSW\_00373, SRS\_BSW\_00327, SRS\_BSW\_00335, SRS\_BSW\_00350, SRS\_BSW\_00410, SRS\_BSW\_00411, SRS\_BSW\_00314, SRS\_BSW\_00361, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00439, SRS\_BSW\_00357, SRS\_BSW\_00377, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00358, SRS\_BSW\_00414, SRS\_BSW\_00440, SRS\_BSW\_00330, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00374, SRS\_BSW\_00379, SRS\_BSW\_00003, SRS\_BSW\_00318, SRS\_BSW\_00321, SRS\_BSW\_00334,