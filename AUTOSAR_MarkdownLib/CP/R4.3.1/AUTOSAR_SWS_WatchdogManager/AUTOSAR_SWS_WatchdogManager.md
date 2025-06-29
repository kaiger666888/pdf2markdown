Correction in development errors.

Renaming of default error to

Deprecated features removed

Removed duplicate type definitions

Debugging support marked as

Fixed handling of development

Introduced of the modeling of

Addition of the OS counters for

Fixed data types for Supervised

Entity and Checkpoint types (uint16)

deadline monitoring

 Several minor corrections throughout the document

Reformulated some requirements to

development errors.

 Service interfaces modified/corrected

Several minor fixes.

Several minor fixes.

system services

constraints Minor corrections

obsolete

errors.

1 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of Watchdog

Manager

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

2017-12-08 4.3.1 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 080

**Document Status** Final

**Part of Standard Release** 4.3.1

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

Minor fixes (mode switching,

Editorial changes

documentation

requirements

traceability

chapters

SWS\_BSWGeneral New indexing scheme for

dependencies to other modules) Quality corrections in the document (e.g. formatting of requirements)

Removed chapter(s) on change

Reworked according to the new

 Clarification in Deadline Supervision Minor corrections in Specification of the Ports and Port Interfaces

Added a method to read after restart

Clarified ambigious statements and

 Provided more details what WdgM functions do and in which sequence

resolved contradicting ones

Corrected several bugs

Include file structure changed

which SE caused the reset: WdgM\_GetFirstExpiredSEID. New template with requirements

 Streamlined the used terms Reorganized structure of some

2 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Release Management

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

New concept of windowed

New supervision functions, Logical

 Split of the supervision status into local and global supervision status

 New concept of Defensive Behavior New failure recovery concept for partition (application) restart

 Added GPT as activation source for operation during Startup, Shutdown,

 Restructured module configuration Generated APIs from BSW UML

Generated configuration from Meta

Document meta information

Small layout adaptations made

 New concept for activation and deactivation of supervision

Legal disclaimer revised

Legal disclaimer revised

Extended mode concept

and Sleep

model

Model

extended

Supervision and Deadline

watchdogs

Supervision

3 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

 New chapter "Specification of the ports and port interfaces" added

New feature added : active reset as

 New behavior of Deinit function : triggering of the Watchdog Driver

Default mode for the Watchdog

 Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

Manager when SetMode service

from "AUTOSAR Services"

document

added

fails

Initial release

optional behavior

4 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

5 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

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

10.1.2 [Runtime Configuration Parameters.......................................................](#page-102-3) 103 10.1.3 Precompile Options [..............................................................................](#page-102-4) 103 10.2 [Containers and Configuration Parameters](#page-102-5) ............................................. 103 10.2.1 Variants [................................................................................................](#page-103-0) 104 10.2.2 WdgM [...................................................................................................](#page-103-1) 104 10.2.3 [WdgMGeneral.......................................................................................](#page-103-2) 104 10.2.4 WdgMSupervisedEntity [........................................................................](#page-106-0) 107 10.2.5 WdgMCheckpoint [.................................................................................](#page-109-0) 110 10.2.6 [WdgMInternalTransition........................................................................](#page-110-0) 111 10.2.7 WdgMWatchdog [...................................................................................](#page-111-0) 112 10.2.8 [WdgMConfigSet....................................................................................](#page-112-0) 113 10.2.9 [WdgMDemEventParameterRefs...........................................................](#page-113-0) 114 10.2.10 WdgMMode [.....................................................................................](#page-114-0) 115 10.2.11 [WdgMAliveSupervision....................................................................](#page-117-0) 118 10.2.12 WdgMDeadlineSupervision [.............................................................](#page-119-0) 120 10.2.13 [WdgMExternalLogicalSupervision](#page-120-0) ................................................... 121 10.2.14 WdgMExternalTransition [.................................................................](#page-121-0) 122 10.2.15 [WdgMTrigger...................................................................................](#page-122-0) 123 10.2.16 WdgMLocalStatusParams [...............................................................](#page-124-0) 125 10.3 [Published Information.............................................................................](#page-125-0) 126

11 [Annex A: Example Implementation of Alive Supervision Algorithm](#page-126-0) ............. 127

12 Not applicable requirements [........................................................................](#page-130-0) 131

[Figure 1: File include structure for the Watchdog Manager](#page-19-3) ...................................... 20 [Figure 2: Overview of Watchdog Manager Supervision............................................](#page-31-0) 32 Figure 3: Local Supervision Status [...........................................................................](#page-33-0) 34 Figure 4: Global Supervision Status [.........................................................................](#page-37-0) 38 [Figure 5: Simplest Alive Supervision Checkpoint Configuration](#page-41-0) ............................... 42 [Figure 6: Multiple Checkpoints for Alive Supervision in one Supervised Entity](#page-42-0) ........ 43 [Figure 7: Simplest Deadline Supervision Configuration............................................](#page-45-0) 46 [Figure 8: Multiple Transitions for Deadline Supervision in one Supervised Entity](#page-46-0) .... 47 Figure 9: Example Control Flow Graph [....................................................................](#page-50-0) 51 [Figure 10: Abstracted Example Control Flow Graph](#page-51-0) ................................................ 52 [Figure 11: Two Supervised Entities with their Checkpoints and Internal Transitions](#page-64-0) 65 [Figure 12: Two Supervised Entities with a External Transition.................................](#page-66-0) 67 [Figure 13: Expected Interfaces.................................................................................](#page-84-2) 85 [Figure 14: Example of SW-Cs connected to the Watchdog Manager via service ports](#page-91-0) [..........................................................................................................................](#page-91-0) 92 [Figure 15: Example of SW-Cs connected to the Watchdog Manager via service ports](#page-98-0)  and mode ports [.................................................................................................](#page-98-0) 99 [Figure 16: Initialization of the Watchdog Manager module.....................................](#page-101-2) 102

**List of Figures**

11.1 [Scenario A..............................................................................................](#page-127-0) 128 11.2 [Scenario B..............................................................................................](#page-128-0) 129

8 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

9 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

Figure 17: Configuration Module WdgM [.................................................................](#page-103-3) 104 [Figure 18: Configuration Container WdgMGeneral.................................................](#page-106-1) 107 [Figure 19: Configuration Container WdgMSupervisedEntity](#page-109-1) .................................. 110 [Figure 20: Configuration Container WdgMCheckpoint](#page-110-1) ........................................... 111 [Figure 21: Configuration Container WdgMInternalTransition..................................](#page-111-1) 112 [Figure 22: Configuration Container WdgMWatchdog](#page-112-1) ............................................. 113 [Figure 23: Configuration Container WdgMConfigSet..............................................](#page-113-1) 114 [Figure 24: Configuration Container WdgMMode](#page-116-0) .................................................... 117 [Figure 25: Configuration Container WdgMAliveSupervision...................................](#page-118-0) 119 [Figure 26: Configuration Container WdgMDeadlineSupervision.............................](#page-120-1) 121 [Figure 27: Configuration Container WdgMExternalLogicalSupervision](#page-121-1) .................. 122 [Figure 28: Configuration Container WdgMExternalTransition.................................](#page-122-1) 123 [Figure 29: Configuration Container WdgMTrigger..................................................](#page-124-1) 125 [Figure 30: Configuration Container WdgMLocalStatusParams](#page-125-1) .............................. 126 [Figure 31: Alive-supervision algorithm –](#page-128-1) Scenario A .............................................. 129 Figure 32: Alive Supervision algorithm – [Scenario B..............................................](#page-129-0) 130

10 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

<span id="page-9-0"></span>**1 Introduction and Functional Overview**

standardized basic software architecture of AUTOSAR.

The watchdog Manager provides three mechanisms:

2. Deadline supervision – for aperiodic software

<span id="page-9-1"></span>**1.1 Supervised Entities and Checkpoints**

Watchdog Manager when they have reached a *Checkpoint*.

the triggering of hardware watchdog entities.

actions to recover from this failure.

sequence.

of the developer.

The Watchdog Manager is a basic software module at the service layer of the

The Watchdog Manager is able to supervise the program execution abstracting from

The Watchdog Manager supervises the execution of a configurable number of socalled *Supervised Entities*. When it detects a violation of the configured temporal and/or logical constraints on program execution, it takes a number of configurable

3. Logical supervision – for supervision of the correctness of the execution

The Watchdog Manager supervises the execution of software. The logical units of supervision are Supervised Entities. There is no fixed relationship between *Supervised Entities* and the architectural building blocks in AUTOSAR, i.e., SW-Cs, CDDs, RTE, BSW modules, but typically a *Supervised Entity* may represent one SW-Cs or a Runnable within an SW-C, a BSW module or CDD depending on the choice

Important places in a *Supervised Entity* are defined as *Checkpoints*. The code of *Supervised Entities* is interlaced with the calls of Watchdog Manger that report to the

Each *Supervised Entity* has one or more *Checkpoints*. The Checkpoints and Transitions between the Checkpoints of a Supervised Entity form a *Graph*. This Graph is called Internal Graph. Moreover, Checkpoints from different Supervised Entities may also be connected by External Transition, forming an External Graph.

A Graph may have one or more initial Checkpoints and one or more final Checkpoints. Any sequence of starting with any initial checkpoint and finishing with any final checkpoint is correct (assuming that the checkpoints belong to the same

Within the Watchdog Manager settings it is possible to configure the required timing

At runtime, Watchdog Manager verifies if the configured Graphs are executed. This is called Logical Supervision. Watchdog Manager verifies also the timing of Checkpoints and Transitions. The mechanism for periodic Checkpoints is called Alive

There can be several External Graphs in each Watchdog Manager mode.

Graph). After the final Checkpoint, any initial Checkpoint can be reported.

Supervision and for aperiodic Checkpoints it is called Deadline Supervision.

of Checkpoints as well as the allowed External and Internal Graphs.

1. Alive supervision – for supervision of timing of periodic software

11 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

Logical supervision is a fundamental technique for checking the correct execution of embedded system software. Please refer to the safety standards (IEC 61508 or

The granularity of *Checkpoints* is not fixed by the Watchdog Manager. Few coarsegrained *Checkpoints* limit the detection abilities of the Watchdog Manager. For example, if an application SW-C only has one *Checkpoint* that indicates that a cyclic Runnable has been started, then the Watchdog Manager is only capable of detecting that this Runnable is re-started and check the timing constraints. In contrast, if that SW-C has *Checkpoints* at each block and branch in the Runnable the Watchdog Manager may also detect failures in the control flow of that SW-C. High granularity of *Checkpoints* causes a complex and large configuration of the Watchdog Manager.

The three supervision mechanisms supervise each supervised entity. A Supervised Entity may have one, two or three mechanisms enabled. Based on the results from each of enabled mechanisms, the status of the Supervised Entity (called Local

When the status of each Supervised Entity is determined, then based on each Local Supervision Status, the status of the whole MCU is determined (called Global

Periodic *Supervised Entities* have constraints on the number of times they are executed within a given time span. By means of Alive Supervision, Watchdog Manager checks periodically if the Checkpoints of a Supervised Entity have been reached within the given limits. This means that Watchdog Manger checks if a

Aperiodic or episodical *Supervised Entities* have individual constraints on the timing between two *Checkpoints*. By means of Deadline Supervision, Watchdog Manager checks the timing of transitions between two *Checkpoints* of a *Supervised Entity*. This means that Watchodog Manager checks if some steps in a Supervised Entity

<span id="page-10-0"></span>**1.2 Interaction of Supervision Mechanisms**

<span id="page-10-3"></span>*Supervised Entity* is run not too frequently or not too rarely.

take a time that is within the configured minimum and maximum

ISO26262) when logical supervision is required.

Status) is computed.

<span id="page-10-1"></span>Supervision Status).

**1.3 Supervision Functions**

<span id="page-10-2"></span>**1.3.1 Alive Supervision**

**1.3.2 Deadline Supervision**

<span id="page-10-4"></span>**1.3.3 Logical Supervision**

Logical supervision focuses on control flow errors, which cause a divergence from the valid (i.e. coded/compiled) program sequence during the error-free execution of the application. An incorrect control flow occurs if one or more program instructions are processed either in the incorrect sequence or are not even processed at all. Control flow errors can lead to data corruption, microcontroller resets, or fail-silence

For the control flow graph this implies that every time the *Supervised Entity* reports a new *Checkpoint*, it must be verified that there is a Transition configured between the

Watchdog Manager communicates with Watchdog Interface to control the hardware

In contrast to versions V1.x.y, the Watchdog Manager is no longer responsible for triggering the hardware watchdog via the Watchdog Interface and the Watchdog Driver. Instead, the Watchdog Manager reports via the Watchdog Interface a triggering condition to the Watchdog Driver. The Watchdog Driver is then responsible for triggering the hardware watchdog with the right timing for as long as the condition is true. The triggering condition is a counter value that the Watchdog Manager sets cyclically. The Watchdog Driver decrements this counter every time it triggers the hardware watchdog. When the counter reaches 0, the Watchdog Driver stops triggering the hardware watchdog. Therefore, when the Watchdog Manager fails to execute, this automatically causes a watchdog reset (after the time needed to

When the *Supervised Entities* are not correctly evaluated due to a programming error or memory failure in the Watchdog Manager itself, it may still happen that the Watchdog Manager erroneously sets the triggering condition and no watchdog reset will be caused. Therefore, it may be needed to use Supervised Entities and Checkpoints (or some other internal supervision mechanism) within Watchdog

Depending on the Local Supervision Status of each Supervised Entity and on the Global Supervision Status, the Watchdog Manager initiates a number of mechanisms to recover from supervision failures. These range from local error recovery within the

decrement the counter plus the timeout value of HW watchdog).

<span id="page-11-1"></span>Manager itself, while avoiding recursion in Watchdog Manager.

<span id="page-11-2"></span>*Supervised Entity* to a global reset of the ECU.

**1.5.1 Error Handling in the Supervised Entity**

violations.

watchdog.

<span id="page-11-0"></span>previous *Checkpoint* and the reported one.

**1.4 Watchdog Handling**

**1.5 Error Handling**

failure.

12 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

In case the Supervised Entity is an SW-C or a CDD, then the Watchdog Manager may inform the Supervised Entity about supervision failures via the RTE Mode mechanism. The Supervised Entity may then take its actions to recover from that

The Watchdog Manager may register an entry with the Diagnostic Event Manager (DEM) when it detects a supervision failure. A Supervised Entity may take recovery

If the Watchdog Manager module detects a supervision failure in a *Supervised Entity* which is located in a non-trusted partition, the Watchdog Manager module may

The Watchdog Manager indicates to the Watchdog Interface when Watchdog Interface shall no longer trigger the hardware watchdog. After the timeout of the hardware watchdog, the hardware watchdog resets the ECU or the MCU. This leads to a re-initialization of the ECU and/or MCU hardware and the complete

In case an immediate, global reaction to the supervision failure is necessary, the Watchdog Manager may directly cause an MCU reset. This will lead to a reinitialization of the MCU hardware and the complete software. Usually, a MCU reset

MCU reset and watchdog reset are two mostly equivalent mechanisms for systemlevel error reaction. In safety-related systems, it is recommended to use both of them in parallel. By this means, the two mechanisms make a "redundant shutdown path".

Note that a MCU reset is not available on some types of micro controllers.

<span id="page-12-0"></span>actions based on that error entry.

<span id="page-12-1"></span>request a partition shutdown by calling the BswM.

will not re-initialize the rest of the ECU hardware.

**1.5.3 Reset by Hardware Watchdog**

**1.5.2 Partition Shutdown**

<span id="page-12-2"></span>reinitialization of software.

**1.5.4 Immediate MCU Reset**

13 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

Manager in context of a *Checkpoint* to track and

*Supervised Entity* to signal its aliveness to the

executed sufficiently often and not too often (including

between two *Checkpoints* are lower then a given upper

configured and which is a starting point for a particular

configured and which is a ending point for a particular

It is possible that a Checkpoint is both a Deadline Start Checkpoint and Deadline End Checkpoint – if Deadline

failed its two escalation steps (*Alive Counter* fails the expected amount of *Alive Indications* (including tolerances) more often than the allowed amount of

detected deviation (including tolerances) between the *Alive Counter* and the expected amount of *Alive* 

the activity is reported to the Watchdog Manager.

handle its amount of *Alive Indications*.

14 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

*Indications*.

Alive Counter An independent data resource in the Watchdog

Alive Indication An indication provided by a *Checkpoint* of a

Alive Supervision Kind of supervision that checks if a *Supervised Entity* 

Deadline Supervision Kind of supervision that checks if the execution time

Deadline Start Checkpoint A Checkpoint for which Deadline Supervision is

Deadline End Checkpoint A Checkpoint for which Deadline Supervision is

Expired Supervision Cycle A *Supervision Cycle* where the alive-supervision has

Failed Supervision Reference Cycle A *Supervision Reference Cycle* that ends with a

tolerances). Checkpoint A point in the control flow of a *Supervised Entity* where

Watchdog Manager.

execution time limit.

Deadline Supervision.

Deadline Supervision.

Supervision is chained.

failed reference cycles).

<span id="page-13-0"></span>**2 Acronyms, Abbreviations and Terms**

*Description*

BswM Basic Software Mode Manager DEM Diagnostic Event Manager DET Default Error Tracer

FiM Function Inhibition Manager EAI Expected Alive Indications EcuM ECU State Manager

*Term Description*

MCU Micro Controller Unit OS Operating System SC Supervision Cycle SE Supervised Entity SW-C Software Component RTE Runtime Environment WdgM Watchdog Manager

*Abbreviation / Acronym* 

AI Alive Indication BSW Basic Software

HW Hardware ID Identifier

where at least one of Checkpoints is an Initial Checkpoint. There is a path (through Transitions)

*Checkpoints*, where the *Checkpoints* belong to

software (*Supervised Entity* or set of *Supervised Entities)* is executed in the sequence defined by the

Entity. Its configuration is mode-independent and can be disabled by disabling the corresponding Supervised

machines that are running in the vehicle that are relevant to a particular entity, e.g. a SW-C, a BSW

In its lifetime, an entity changes between a set of mutually exclusive modes. These changes are triggered by environmental data, e.g. signal reception,

In the context of the Watchdog Manager a mode is defined by a set of configuration options. The set of Supervised Entities to be supervised may vary from

the Watchdog Manager. Each *Supervised Entity* has exactly one identifier. A *Supervised Entity* denotes a collection of *Checkpoints* within a Software Component or Basic Software Module. There may be zero, one or more *Supervised Entities* in a Software Component or

*Supervised Entity* which is updated by the Watchdog Manager during each supervision cycle and which is used by the alive-supervision algorithm to perform the

cyclic Alive Supervision is performed. This is done by

reference by the Alive Supervision to perform the check of counted *Alive Indications* (individually for each

check against counted *Alive Indications*.

the main function of Watchdog Manager.

between any two Checkpoints of the Graph

Entity. Its configuration is mode-dependent.

supervision of a single *Supervised Entity*.

programmer (by the developed code).

*Checkpoints* of a Supervised Entity.

module, an application, a whole vehicle

15 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

*Term Description*

Global Supervision Status Status that summarizes the *Local Supervision Status*

Graph A set of Checkpoints connected through Transitions,

External Graph Graph that may involve more than one Supervised

External Transition An *External Transition* is a transition between two

Local Supervision Status Status that represents the current result of alive-

Logical Supervision Kind of online supervision of software that checks if the

Internal Graph Graph that may not span over several Supervised

Entity. Internal Transition An Internal Transition is a transition between two

Mode A mode is a certain set of states of the various state

operation invocation.

Basic Software Module.

within an Application.

mode to mode. Supervised Entity A software entity which is included in the supervision of

Supervised Entity Identifier An Identifier that identifies uniquely a *Supervised Entity*

Supervision Counter An independent data resource in context of a

Supervision Cycle The time period of Watchdog Manager, where the

Supervision Reference Cycle The amount of *Supervision Cycles* to be used as

*Supervised Entity*).

of all *Supervised Entities*.

different *Supervised Entities*.

16 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[9\]](#page-15-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-15-0"></span>**3 Related Documentation**

[1] Layered Software Architecture

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] General Requirements on Basic Software Modules

AUTOSAR\_SRS\_ModeManagement.pdf

AUTOSAR\_SWS\_ECUStateManager.pdf

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

<span id="page-15-3"></span>[9] AUTOSAR General Specification for Basic Software Modules

[7] Basic Software Module Description Template

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

required specification for Watchdog Manager.

BSW General), which is also valid for Watchdog Manager.

AUTOSAR\_SWS\_PlatformTypes.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

[3] Requirements on Mode Management

[4] Specification of Platform Types

AUTOSAR\_SWS\_RTE.pdf

[8] List of Basic Software Modules

<span id="page-15-2"></span>**3.2 Related specification**

<span id="page-15-4"></span>[6] Specification of ECU State Manager

<span id="page-15-5"></span>[5] Specification of RTE

<span id="page-15-1"></span>**3.1 Input Documents**

17 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

<span id="page-16-0"></span>**4 Constraints and Assumptions**

<span id="page-16-1"></span>**4.1 Limitations and conditions of use**

removed in upcoming versions of this document:

does not support the following:

more than one task.

End Checkpoint is not reported at all).

function of Watchdog Manager for this.

This means that:

Manager.

supported.

Further limitations:

Supervision Entity.

IDs.

The main limitations of Watchdog Manager design are as follows. They may be

o No checkpoint shall belong to two external graphs, o No checkpoint shall belong to two internal graphs,

 For Logical Supervision, Watchdog manager does not support any overlapping graphs - a checkpoint shall belong to maximum one Graph. This is required to be able to allocate a received Checkpoint notification to a Graph.

o No checkpoint shall belong to one internal and one external graphs.

o Logical Supervision of functions of BSW modules that are executed in

 Watchdog Manager does not support Logical Supervision of concurrently executed Supervised Entities, because it follows only one instance of a Graph at a time. This means that the current specification of Watchdog Manager

Libraries cannot call BSWs, so libraries cannot be supervised by Watchdog

It is not standardized how BSW modules are identified with Supervised Entity

 The Deadline Supervision has a weakness: it only detects the delays (when the End Checkpoint is reported), but it does not detect the timeouts (when the

The nesting of Deadline Supervision (i.e. start 1, start 2, end 2, end 1) is not

 The Alive Supervision function with more than one checkpoint per Supervised Entity is not consistently specified within the document. For now it is recommended to support only one alive supervision checkpoint per

 In order to shutdown or restart (as error reaction) a partition containing Supervised Entities, the integrator code (OS Application's restart task) must deactivate (or deactivate + activate) all Supervised Entities of the involved partition, by calling available functions of Watchdog Manager. This is a bit complex, in future releases of this document it is considered to add a new

 The Watchdog Manager does not encapsulate the Watchdog Driver initialization. The Watchdog Driver initialization will be performed by the ECU

 The Watchdog Manager is initialized after the OS has been started. Hence, it cannot be responsible for controlling the Watchdog Driver earlier in the startup process. Usually, it is sufficient to configure a large enough initial timeout in the Watchdog Driver to bridge the gap between Watchdog Driver and Watchdog Manager initialization. Alternatively, the Integrator may use ECU

 The Watchdog Manager is de-initialized before the OS shutdown. Hence, it cannot be responsible for controlling the Watchdog Driver later in the shutdown process. Usually, it is sufficient to configure a large enough final timeout that is set when the Watchdog Manager is de-initialized. This allows bridging the gap between Watchdog Manager de-initialization and system power-off or resetting. Alternatively, the Integrator may use ECU State

 For ECUs which implement sleep modes, if the hardware watchdog remains active in these sleep modes, its triggering shall also be handled by the ECU

 The error recovery mechanism "Immediate MCU Reset" is available only on microcontrollers that are able to perform a reset by using the hardware feature

o Periodic invocation of WdgM\_MainFunction preferrably by AUTOSAR scheduler; during startup the invocation may be done by another

 A Supervised Entity with all its Checkpoints may belong to only one OS-Application (at most). Because OS-application can run on one core only,

The following is neded for the operation of WdgM supervision:

o Initialized WdgM (done by calling WdgM\_Init)

therefore one specific Supervised Entity may run at one core.

o Initialized OS (because of possible usage of OSCounter)

State Manager [\[6\]](#page-15-4) early in the startup process.

State Manager facilities (callouts).

Manager facilities (callouts).

State Manager.

of the microcontroller.

module.

<span id="page-17-0"></span>**4.2 Applicability to Car Domains**

No restriction

o Initialized Wdg Interface,

18 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

19 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

<span id="page-18-0"></span>**5 Dependencies to Other Modules**

The Watchdog Manager module is responsible for changing the mode of the Watchdog Driver and for reporting to the Watchdog Driver the condition to trigger the hardware watchdog. The services of the Watchdog Driver are accessed via the Watchdog Interface which allows addressing multiple

The ECU State Manager is responsible for initializing, de-initializing of the Watchdog Manager module and for triggering the hardware watchdog in sleep

The Watchdog Manager module may perform an immediate reset of the ECU in case of a supervision failure. This reset service is provided by the MCU

If development error detection is enabled, the Watchdog Manager module

The Watchdog Manager may notify the Diagnostic Event Manager about

The BSW Scheduler is responsible for calling the scheduled functions of the Watchdog Manager module. The Watchdog Manager module uses the

The Runtime Environment is responsible for propagating *Checkpoint* information from *Supervised Entities* in SW-Cs or in CDDs to the Watchdog Manager module. The Watchdog Manager module uses the services of the Runtime Environment to inform SW-Cs about changes in the supervision status. BSW Modules can call the Watchdog Manager module without using

The Basic Software Mode Manager is responsible for restarting a non-trusted partition. A Supervised Entity can be associated to an OS Application. If the supervision of the Supervised Entity fails, the Watchdog Manager requests a

The Operating System is used by Watchog Manager to provide the timestamp.

informs the Default Error Tracer about detected development errors.

detected functional / production-code relevant errors.

services of the BSW Scheduler to implement critical sections.

Watchdog Interface (WdgIf)

watchdog instances. ECU State Manager (EcuM)

Micro Controller Unit Driver (Mcu)

Diagnostic Event Manager (Dem)

modes.

driver.

Default Error Tracer (Det)

BSW Scheduler (SchM)

Runtime Environment (Rte)

BSW Mode Manager (BswM)

Operating system (OS)

restart of the corresponding partition.

RTE.

20 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**Figure 1: File include structure for the Watchdog Manager**

<span id="page-19-3"></span>Gray boxes are optional.⌋ (SRS\_BSW\_00301, SRS\_BSW\_00346, SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00381,

<span id="page-19-2"></span>For details refer to the chapter 5.1.6 "Code file structure" in *SWS\_BSWGeneral.*

defined or included via in Rte\_WdgM\_Type.h.⌋ (SRS\_BSW\_00447)

**[SWS\_WdgM\_00014]**⌈ The file include structure shall be as follows:

**[SWS\_WdgM\_00369]**⌈ The module header file WdgM.h shall include Rte\_WdgM\_Type.h to include the types which are common used by BSW Modules and Software Components. WdgM.h file shall only contain types, that are not already

<span id="page-19-0"></span>**5.1 File Structure**

<span id="page-19-1"></span>**5.1.1 Code File Structure**

**5.1.2 Header File Structure**

SRS\_BSW\_00383, SRS\_BSW\_00409, SRS\_BSW\_00412, SRS\_BSW\_00415,

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

<span id="page-20-0"></span>SRS\_BSW\_00158)

**5.2 Version Check**

21 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

22 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

<span id="page-21-0"></span>**6 Requirements Traceability**

SRS\_BSW\_00005 Modules of the µC

SRS\_BSW\_00006 The source code of

SRS\_BSW\_00007 All Basic SW Modules

SRS\_BSW\_00009 All Basic SW Modules

SRS\_BSW\_00010 The memory

SRS\_BSW\_00158 All modules of the

SRS\_BSW\_00160 Configuration files of

SRS\_BSW\_00161 The AUTOSAR Basic

SRS\_BSW\_00162 The AUTOSAR Basic

layer

beings

interfaces

dependent.

Standard.

standard.

platforms.

**Requirement Description Satisfied by**

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00014

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

Abstraction Layer (MCAL) may not have hard coded horizontal

software modules above the µC Abstraction Layer (MCAL) shall not be processor and compiler

written in C language shall conform to the MISRA C 2012

shall be documented according to a common

consumption of all Basic SW Modules shall be documented for a defined configuration for all supported

AUTOSAR Basic Software shall strictly separate configuration from implementation

AUTOSAR Basic SW module shall be readable for human

Software shall provide a

abstraction layer which provides a standardized interface to higher

Software shall provide a hardware abstraction

microcontroller

software layers

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00104

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00014

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

23 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

SRS\_BSW\_00164 The Implementation of

SRS\_BSW\_00167 All AUTOSAR Basic

SRS\_BSW\_00168 SW components shall

SRS\_BSW\_00170 The AUTOSAR SW

SRS\_BSW\_00171 Optional functionality of

SRS\_BSW\_00172 The scheduling strategy

SRS\_BSW\_00300 All AUTOSAR Basic

SRS\_BSW\_00301 All AUTOSAR Basic

SRS\_BSW\_00304 All AUTOSAR Basic

SRS\_BSW\_00306 AUTOSAR Basic

SRS\_BSW\_00307 Global variables

checks

demands

compile-time

system

interrupt service routines shall be done by the Operating System, complex drivers or modules

Software Modules shall provide configuration rules and constraints to enable plausibility

be tested by a function defined in a common API in the Basis-SW

Components shall provide information about their dependency from faults, signal qualities, driver

a Basic-SW component that is not required in the ECU shall be configurable at pre-

that is built inside the Basic Software Modules shall be compatible with the strategy used in the

Software Modules shall be identified by an unambiguous name

Software Modules shall only import the necessary information

Software Modules shall use the following data types instead of native

Software Modules shall be compiler and platform independent

naming convention

C data types

SWS\_WdgM\_00154, SWS\_WdgM\_00159, SWS\_WdgM\_00168, SWS\_WdgM\_00169, SWS\_WdgM\_00175, SWS\_WdgM\_00261,

SWS\_WdgM\_00010, SWS\_WdgM\_00020, SWS\_WdgM\_00021, SWS\_WdgM\_00030, SWS\_WdgM\_00031, SWS\_WdgM\_00039, SWS\_WdgM\_00172, SWS\_WdgM\_00173, SWS\_WdgM\_00176, SWS\_WdgM\_00253, SWS\_WdgM\_00254, SWS\_WdgM\_00256, SWS\_WdgM\_00257, SWS\_WdgM\_00258, SWS\_WdgM\_00270, SWS\_WdgM\_00278, SWS\_WdgM\_00279, SWS\_WdgM\_00284, SWS\_WdgM\_00288, SWS\_WdgM\_00388, SWS\_WdgM\_00389, SWS\_WdgM\_00390, SWS\_WdgM\_00392, SWS\_WdgM\_00393, SWS\_WdgM\_00394, SWS\_WdgM\_00395, SWS\_WdgM\_00396, SWS\_WdgM\_00397,

SWS\_WdgM\_00004, SWS\_WdgM\_00375,

SWS\_WdgM\_00376, SWS\_WdgM\_00402

SWS\_WdgM\_00263, SWS\_WdgM\_00264

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00401

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SRS\_BSW\_00310 API naming convention SWS\_WdgM\_00151, SWS\_WdgM\_00153,

24 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

SRS\_BSW\_00308 AUTOSAR Basic

SRS\_BSW\_00309 All AUTOSAR Basic

SRS\_BSW\_00312 Shared code shall be

SRS\_BSW\_00314 All internal driver

SRS\_BSW\_00321 The version numbers of

SRS\_BSW\_00323 All AUTOSAR Basic

SRS\_BSW\_00325 The runtime of interrupt

SRS\_BSW\_00327 Error values naming

SRS\_BSW\_00328 All AUTOSAR Basic

short

code

convention

reentrant

service routine

the C file

Software Modules shall not define global data in their header files, but in

Software Modules shall indicate all global data with read-only purposes by explicitly assigning the const keyword

modules shall separate the interrupt frame definition from the

AUTOSAR Basic Software Modules shall be enumerated according specific rules

Software Modules shall check passed API parameters for validity

service routines and functions that are running in interrupt context shall be kept

Software Modules shall avoid the duplication of

SWS\_WdgM\_00004, SWS\_WdgM\_00375,

SWS\_WdgM\_00376, SWS\_WdgM\_00402

SWS\_WdgM\_00129, SWS\_WdgM\_00142

SWS\_WdgM\_00025, SWS\_WdgM\_00104

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00261

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00014

SWS\_WdgM\_00345

SWS\_WdgM\_00014

25 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

SRS\_BSW\_00333 For each callback

not

SRS\_BSW\_00334 All Basic Software

SRS\_BSW\_00335 Status values naming

SRS\_BSW\_00336 Basic SW module shall

SRS\_BSW\_00337 Classification of

SRS\_BSW\_00339 Reporting of production

SRS\_BSW\_00341 Module documentation

SRS\_BSW\_00342 It shall be possible to

SRS\_BSW\_00343 The unit of time for

SRS\_BSW\_00344 BSW Modules shall

SRS\_BSW\_00345 BSW Modules shall

SRS\_BSW\_00346 All AUTOSAR Basic

SRS\_BSW\_00347 A Naming seperation of

SRS\_BSW\_00348 All AUTOSAR standard

place

time unit

configuration

configuration

convention

function it shall be specified if it is called from interrupt context or

Modules shall provide an XML file that contains the meta data

be able to shutdown

development errors

relevant error status

shall contains all needed informations

create an AUTOSAR ECU out of modules provided as source code and modules provided as object code, even mixed

specification and configuration of Basic SW modules shall be preferably in physical

support link-time

support pre-compile

Software Modules shall provide at least a basic set of module files

different instances of BSW drivers shall be in

types and constants shall be placed and organized in a standard

type header file

SWS\_WdgM\_00014

SWS\_WdgM\_00011

SWS\_WdgM\_00151

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00014

SWS\_WdgM\_00345

SWS\_WdgM\_00159

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00014

26 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

SRS\_BSW\_00353 All integer type

SRS\_BSW\_00357 For success/failure of

SRS\_BSW\_00358 The return type of init()

SRS\_BSW\_00359 All AUTOSAR Basic

SRS\_BSW\_00360 AUTOSAR Basic

SRS\_BSW\_00361 All mappings of not

SRS\_BSW\_00371 The passing of function

SRS\_BSW\_00373 The main processing

SRS\_BSW\_00375 Basic Software

SRS\_BSW\_00377 A Basic Software

SRS\_BSW\_00378 AUTOSAR shall

SRS\_BSW\_00381 The pre-compile time

definitions of target and compiler specific scope shall be placed and organized in a single

an API call a standard return type shall be

functions implemented by AUTOSAR Basic Software Modules shall

Software Modules callback functions shall avoid return types other than void if possible

Software Modules callback functions are allowed to have

standardized keywords of compiler specific scope shall be placed and organized in a compiler specific type and keyword header

pointers as API parameter is forbidden for all AUTOSAR Basic Software Modules

function of each AUTOSAR Basic Software Module shall be named according the defined convention

Modules shall report

Module can return a module specific types

provide a boolean type

parameters shall be placed into a separate

wake-up reasons

type header

defined

be void

parameters

SWS\_WdgM\_00004, SWS\_WdgM\_00375,

SWS\_WdgM\_00376, SWS\_WdgM\_00402

SWS\_WdgM\_00021, SWS\_WdgM\_00039

SWS\_WdgM\_00014

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00014

SWS\_WdgM\_00014

SWS\_WdgM\_00345

SWS\_WdgM\_00014

SWS\_WdgM\_00345

27 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

configuration header file

Module specifications shall specify which other configuration files from other modules they use at least in the

the configuration for detecting an error

configuration is achieved on object code basis in the stage after compiling and

support multiple configuration sets

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is

error ID symbols are defined by the Dem module and shall be retrieved by the other BSW modules from Dem configuration

parameters shall be placed into a separate

accessing of the instances of BSW modules shall be done

provided exclusively for one module shall be separated into a dedicated header file

modules to be initialized shall be configurable

SRS\_BSW\_00383 The Basic Software

SRS\_BSW\_00385 List possible error

SRS\_BSW\_00386 The BSW shall specify

SRS\_BSW\_00398 The link-time

SRS\_BSW\_00405 BSW Modules shall

SRS\_BSW\_00406 A static status variable

SRS\_BSW\_00409 All production code

SRS\_BSW\_00412 References to c-

SRS\_BSW\_00413 An index-based

SRS\_BSW\_00415 Interfaces which are

SRS\_BSW\_00416 The sequence of

h-file

configuration

called

description

notifications

before linking

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

28 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

SRS\_BSW\_00417 Software which is not

SRS\_BSW\_00422 Pre-de-bouncing of

SRS\_BSW\_00423 BSW modules with

SRS\_BSW\_00424 BSW module main

SRS\_BSW\_00425 The BSW module

SRS\_BSW\_00426 BSW Modules shall

SRS\_BSW\_00427 ISR functions shall be

SRS\_BSW\_00428 A BSW module shall

SRS\_BSW\_00429 Access to OS is

SRS\_BSW\_00432 Modules should have

SRS\_BSW\_00433 Main processing

SRS\_BSW\_00437 Memory mapping shall

sequence

restricted

Scheduler

part of the SW-C shall report error events only after the DEM is fully

error status information is done within the DEM

AUTOSAR interfaces shall be describable with the means of the

processing functions shall not be allowed to

description template shall provide means to model the defined trigger conditions of schedulable objects

ensure data consistency of data which is shared between BSW modules

defined and documented in the BSW module description template

state if its main processing function(s) has to be executed in a specific order or

separate main processing functions for read/receive and write/transmit data path

functions are only allowed to be called from task bodies provided by the BSW

provide the possibility to

SW-C Template

enter a wait state

operational.

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00369

SWS\_WdgM\_00002

SWS\_WdgM\_00151

SWS\_WdgM\_00214

SWS\_WdgM\_00083

SWS\_WdgM\_00145

SWS\_WdgM\_00042, SWS\_WdgM\_00085

SWS\_WdgM\_00030, SWS\_WdgM\_00031

SWS\_WdgM\_00139, SWS\_WdgM\_00154

SWS\_WdgM\_00018, SWS\_WdgM\_00135,

SWS\_WdgM\_00063, SWS\_WdgM\_00074, SWS\_WdgM\_00076, SWS\_WdgM\_00077, SWS\_WdgM\_00078, SWS\_WdgM\_00083, SWS\_WdgM\_00098, SWS\_WdgM\_00115, SWS\_WdgM\_00117, SWS\_WdgM\_00213,

29 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

define RAM segments which are not to be initialized during startup

invocation by the BSW module shall follow the signature provided by RTE to invoke servers

file structure of BSW Modules Implementing

Manager shall support multiple watchdog

supervised by the Watchdog Manager shall be configurable at

Manager shall provide an initialization service

prohibit the disabling of

shall provide a service interface, to select a mode of the Watchdog

Manager shall cyclically check the periodicity of the supervised entities

Manager shall set the triggering condition during inactive

Manager shall support Post build time and mode dependent selectable configuration sets for the Watchdog

pre-compile time

to handle interrupts

via Rte\_Call API

Autosar Service

instances

SRS\_BSW\_00439 Enable BSW modules

SRS\_BSW\_00440 The callback function

SRS\_BSW\_00447 Standardizing Include

SRS\_ModeMgm\_09028 The Watchdog

SRS\_ModeMgm\_09106 The list of entities

SRS\_ModeMgm\_09107 The Watchdog

SRS\_ModeMgm\_09109 It shall be possible to

SRS\_ModeMgm\_09110 The watchdog Manager

SRS\_ModeMgm\_09112 The Watchdog

SRS\_ModeMgm\_09143 The Watchdog

SRS\_ModeMgm\_09158 The Watchdog

watchdog

Manager

monitoring

Manager

SWS\_WdgM\_00148, SWS\_WdgM\_00150

SWS\_WdgM\_00077, SWS\_WdgM\_00215,

SWS\_WdgM\_00133, SWS\_WdgM\_00134,

SWS\_WdgM\_00246, SWS\_WdgM\_00252, SWS\_WdgM\_00271, SWS\_WdgM\_00273,

SWS\_WdgM\_00246, SWS\_WdgM\_00252, SWS\_WdgM\_00271, SWS\_WdgM\_00273,

SWS\_WdgM\_00148, SWS\_WdgM\_00150

SWS\_WdgM\_00219, SWS\_WdgM\_00220

SWS\_WdgM\_CONSTR\_6500

SWS\_WdgM\_00274

SWS\_WdgM\_00274

SWS\_WdgM\_00223

SWS\_WdgM\_00264

SWS\_WdgM\_00129

SWS\_WdgM\_00223

SWS\_WdgM\_00150

30 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

SRS\_ModeMgm\_09159 The Watchdog

SRS\_ModeMgm\_09160 The Watchdog

SRS\_ModeMgm\_09161 The Watchdog

SRS\_ModeMgm\_09162 The Watchdog

SRS\_ModeMgm\_09163 It shall be possible to

SRS\_ModeMgm\_09169 The Watchdog

SRS\_ModeMgm\_09221 The Watchdog

SRS\_ModeMgm\_09222 The Watchdog

SRS\_ModeMgm\_09225 The Watchdog

SRS\_ModeMgm\_09226 The Watchdog

SRS\_ModeMgm\_09232 The Watchdog

MCU

reset

Manager shall report failure of temporal or program flow monitoring to DEM

Manager shall provide the indication of failed temporal monitoring

Manager shall reset the triggering condition in the Watchdog Driver in Case of temporal failure

Manager shall be able to notify the software of an upcoming watchdog

configure a delay before provoking a

Manager shall be able to immediately reset the

Manager shall check the correct sequence of code execution in supervised entities

Manager shall provide a service allowing the Update logical program

Manager shall provide the indication of failed logical monitoring

Manager shall reset reset the triggering condition in the Watchdog Driver in Case of logical program

Manager shall provide a service to cause a

flow monitoring

flow violation

watchdog reset

watchdog reset

31 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

<span id="page-30-0"></span>**7 Functional Specification**

The available supervision functions are:

one from Logical Supervision).

result.

result.

or internal graph.

 Alive Supervision (see Chapter [7.1.5\)](#page-40-0) Deadline Supervision (see Chapter [7.1.6\)](#page-44-0) Logical Supervision (see Chapter [7.1.7\)](#page-49-0)

**7.1 Interaction of Supervision Functions**

<span id="page-30-1"></span>the Watchdog Manager module.

<span id="page-30-2"></span>**7.1.1 Overview**

combination of them.

This chapter presents the specification details of the internal functional behavior of

*Supervised Entities* are the units of supervision for the Watchdog Manager module. Each *Supervised Entity* can be supervised by a different supervision function or a

Each of three Supervision Functions results with a list of *Results of Supervision Function* for each *Supervised Entity* (highlighted in Blue on [Figure 2\)](#page-31-0), where each *Result* is either correct or incorrect. At Watchdog Manager initialization, all the R*esults* are set to correct. This means that for every Supervised Entity there are three partial results (one from Alive Supervision, one from Deadline Supervision and

In a given mode, each Supervised entity may have zero, one or more Alive Supervisions (WdgMAliveSupervision), each having one correct/incorrect

In a given mode, each Supervised entity may have zero, one or more Deadline Supervisions (WdgMDeadlineSupervision), each having one correct/incorrect

In a given mode, each Supervised entity may have zero, one or more Logical Supervisions (i.e. graphs) configured (WdgMExternalLogicalSupervision for one External Graph, a set of WdgMInternalTransition-s for one Internal Graph), each having one correct/incorrect result. Each Logical Supervision is for one external

In case there are zero active supervisions in a given mode, then MainFunction sees

Based on the results of *Supervisions Functions* (correct/incorrect), the *Local Status* of each Supervision Entity (highlighted in Green on [Figure 2\)](#page-31-0) is determined by

no EXPIRED local stati, so WdgIf\_SetTriggerCondition can be invoked.

means of the *Local Supervision Status* state machine (see Chapter [7.1.2\)](#page-32-0).

For each SE

Alive Supervision

Result of each Alive Supervision of SE (correct/incorrect)

Determine the Local Supervision Status of SE

> Local Supervision Status of SE (state)

Determine Global Supervision Status

Global Supervision Status (state)

Handle errors

Set condition for HW watchdog triggering

Based on *Local Supervision Status* of each Supervised Entity, the *Global Supervision Status* highlighted in Red on [Figure 2\)](#page-31-0) is determined by means of *Global Supervision* 

Based on the Global Supervision Status, the error handling (see Chapter [7.2\)](#page-56-0) and

of SE Deadline

Alive Indication Counters

Result of each Deadline Supervision of SE (correct/incorrect)

Result of each Logical Supervision of SE (correct/incorrect)

SE context OS Scheduler context

WdgM\_CheckpointReached() WdgM\_MainFunction()

*Status* state machine (see Chapter [7.1.4\)](#page-36-0)*.*

Supervision of SE

Increment Alive Indication Counter of Checkpoint

> Logical Supervision of SE

watchdog handling (see Chapter [7.2\)](#page-56-0) take place.

<span id="page-31-0"></span>32 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**Figure 2: Overview of Watchdog Manager Supervision**

The determination of supervision result for *Deadline Supervision* and *Logical Supervision* is executed within the function WdgM\_CheckpointReached. During one execution of this function, it updates the result for one particular *Supervision Entity*

The determination of supervision result for *Alive Supervision* is executed within the function WdgM\_MainFunction. During one execution of this function, it updates the

**[SWS\_WdgM\_CONSTR\_6510]**⌈ The following shall be available for the operation

**[SWS\_WdgM\_CONSTR\_6511]**⌈ It shall be ensured by the callers of WdgM module, that the functions WdgM\_DeInit, WdgM\_Init and WdgM\_SetMode are not invoked

This can be achieved by the integrator by means of appropriate coordination of

*Supervised Entities* are be defined within the container WdgMGeneral. (see WdgMSupervisedEntity [\[ECUC\\_WdgM\\_00303\]](#page-106-2)). Supervised Entities contain

The Local Supervision Status state machine determines the status of the Supervised

2. Current values of: result of Alive Supervision, result of Deadline Supervision,

The change in the Local Status state machine is done by function WdgM\_MainFunction. The state machine is initialized by the function WdgM\_Init.

For the *Alive Supervision*, the state machine provides fault tolerance by means of the state WDGM\_LOCAL\_STATUS\_FAILED and the configuration parameter WdgMFailedSupervisionRefCycleTol, allowing some failed reference cycles of

3. initialized WdgM - by invocation of WdgM\_Init() function.⌋ ()

Results of *Alive Supervision* for all *Supervised Entities*.

supervision functions of Watchdog Manager: 1. availability of initialized Wdg Interface,

2. availability of initialized OS,

concurrently to WdgM\_MainFunction.⌋ ()

**7.1.2 Core Configurable Parameters**

*Checkpoints* (see WdgMCheckpoint).

Entity. This is done based on the following:

result of Logical Supervision.

*Supervision Status* of each *Supervised Entity*.⌋ ()

1. Previous value of the Local Supervision Status,

<span id="page-32-1"></span>**7.1.3 Local Supervision Status**

deadline and

<span id="page-32-0"></span>initialization and task scheduling.

only.

33 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**[SWS\_WdgM\_00200]**⌈ The Watchdog Manager module shall track the *Local* 

WDGM\_LOCAL\_STATUS\_DEACTIVATED

(8)

34 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**[SWS\_WdgM\_00269]**⌈ If the function WdgM\_Init is successfully called, then for each Supervised Entity that is not referenced from the Initial Mode

WDGM\_LOCAL\_STATUS\_OK. (see Transition (10) in Figure 2).⌋ ()

**Figure 3: Local Supervision Status**

<span id="page-33-0"></span>For the transitions between the states of the *Local Supervision Status* the following

**[SWS\_WdgM\_00268]**⌈ If the function WdgM\_Init is successfully called, then for each Supervised Entity that is referenced from the Initial Mode (WdgMInitialMode) (i.e. each Supervised Entity that is activated in the initial mode), the function WdgM\_Init shall set the Local Supervision Status for this Supervised Entity to

[Figure 3](#page-33-0) shows the state machine for *Local Supervision Status* of a *Supervised Entity*

(10) (11)

(12)

(4)

(9)

(7)

WDGM\_LOCAL\_STATUS\_FAILED

with all possible states.

(1)

WDGM\_LOCAL\_STATUS\_OK

(3)

(6)

(5)

WDGM\_LOCAL\_STATUS\_EXPIRED

(2)

rules apply:

35 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

(WdgMInitialMode), the function WdgM\_Init shall set the Local Supervision Status for this Supervised Entity to WDGM\_LOCAL\_STATUS\_DEACTIVATED (see

If the function WdgM\_Init is successfully called and the parameter WdgMInitialMode [\[ECUC\\_WdgM\\_00336\]](#page-112-2) of this *Supervised Entity* in WdgMInitialMode is **not** configured to WDGM\_LOCAL\_STATUS\_OK then the Watchdog Manager module shall set the *Local Supervision Status* for this *Supervised Entity* to WDGM\_LOCAL\_STATUS\_DEACTIVATED. (see Transition (11) in [Figure 3\)](#page-33-0)⌋ ()

**[SWS\_WdgM\_00201]**⌈ If all values in three sets of results of Supervision (results of Alive Supervision, results of Deadline Supervision, results of Logical Supervision) for the *Supervised Entity* are correct and the *Supervised Entity* was in *Local Supervision Status* WDGM\_LOCAL\_STATUS\_OK, then the function WdgM\_MainFunction shall leave the *Supervised Entity* in the *Local Supervision* 

**[SWS\_WdgM\_00202]**⌈ If the *Supervised Entity* was in *Local Supervision Status*

1. (At least one result of Alive Supervision of the *Supervised Entity* is incorrect and a Failure Tolerance of zero is configured (see configuration parameter WdgMFailedAliveSupervisionRefCycleTol

2. If the result of at least one Deadline Supervision of the *Supervised Entity* or the result of at least one Logical supervision of the *Supervised Entity* is

THEN the function WdgM\_MainFunction shall change the *Local Supervision Status*

The below requirements shows the important difference of Alive Supervision versus Deadline and Logical Supervision: the Alive Supervision has an error tolerance for

**[SWS\_WdgM\_00203]**⌈ If the *Supervised Entity* was in *Local Supervision Status*

1. (If the result of at least one Alive Supervision of the *Supervised Entity* is incorrect and a Failure Tolerance greater than zero is configured (see configuration parameter WdgMFailedAliveSupervisionRefCycleTol

2. If all the results of Deadline Supervision of the *Supervised Entity* and all results of Logical supervision of the *Supervised Entity* are correct),

to WDGM\_LOCAL\_STATUS\_EXPIRED (see Transition (2) in [Figure 3\)](#page-33-0).⌋ ()

*Status* WDGM\_LOCAL\_STATUS\_OK (see Transition (1) in [Figure 3\)](#page-33-0).⌋ ()

Transition (11) in Figure 2).

WDGM\_LOCAL\_STATUS\_OK AND:

incorrect),

failed reference cycles.

WDGM\_LOCAL\_STATUS\_OK AND:

[\[ECUC\\_WdgM\\_00327\]](#page-124-2)) AND

[\[ECUC\\_WdgM\\_00327\]](#page-124-2)) OR

36 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

THEN the function WdgM\_MainFunction shall change the *Local Supervision Status* to WDGM\_LOCAL\_STATUS\_FAILED and increment the counter for failed supervision

**[SWS\_WdgM\_00204]**⌈ If the *Supervised Entity* was in *Local Supervision Status*

1. (If the result of at least one Alive Supervision is incorrect and the *counter for failed supervision reference cycles* does not exceed the configured Failure Tolerance (see parameter WdgMFailedAliveSupervisionRefCycleTol

2. If all the results of Deadline Supervisions of the *Supervised Entity* and all the

result of Logical Supervision of the *Supervised Entity* are correct),

THEN the function WdgM\_MainFunction shall keep the *Local Supervision Status* in WDGM\_LOCAL\_STATUS\_FAILED and increment the counter for failed supervision

**[SWS\_WdgM\_00300]**⌈ If the *Supervised Entity* was in *Local Supervision Status*

and the counter for failed supervision reference cycles is > 1) AND

result of Logical supervision of the *Supervised Entity* are correct),

THEN the function WdgM\_MainFunction shall keep the *Local Supervision Status* in WDGM\_LOCAL\_STATUS\_FAILED and decrement the *counter for failed supervision* 

**[SWS\_WdgM\_00205]**⌈ If the *Supervised Entity* was in *Local Supervision Status*

and the *counter for failed supervision reference cycles* equals 1) AND

results of Logical supervision of the *Supervised Entity* are correct),

THEN the function WdgM\_MainFunction shall change the *Local Supervision Status* to WDGM\_LOCAL\_STATUS\_OK and decrement the *counter for failed supervision* 

**[SWS\_WdgM\_00206]**⌈ If the *Supervised Entity* was in *Local Supervision Status*

1. (If at least one result of Alive Supervision is incorrect and the *counter for failed supervision reference cycles* exceeds the configured Failure Tolerance (see configuration parameter

1. (If all the results of Alive Supervision of the *Supervised Entity* are correct

2. If all the results of Deadline Supervisions of the *Supervised Entity* and all the

1. (If all the results of Alive Supervision of the *Supervised Entity* are correct

2. If all the result of Deadline Supervision of the *Supervised Entity* and all the

reference cycles (see Transition (3) in [Figure 3\)](#page-33-0).⌋ ()

reference cycles (see Transition (4) in [Figure 3\)](#page-33-0).⌋ ()

*reference cycles* (see Transition (4) in [Figure 3\)](#page-33-0).⌋ ()

*reference cycles* (see Transition (5) in [Figure 3\)](#page-33-0).⌋ ()

WDGM\_LOCAL\_STATUS\_FAILED AND:

[\[ECUC\\_WdgM\\_00327\]](#page-124-2)) AND

WDGM\_LOCAL\_STATUS\_FAILED AND:

WDGM\_LOCAL\_STATUS\_FAILED AND:

WDGM\_LOCAL\_STATUS\_FAILED AND:

WdgMFailedAliveSupervisionRefCycleTol [\[ECUC\\_WdgM\\_00327\]](#page-124-2))

2. If at least one result of Deadline Supervision of the *Supervised Entity* or at least one the result of Logical supervision of the *Supervised Entity* is

THEN the function WdgM\_MainFunction shall change the *Local Supervision Status*

**[SWS\_WdgM\_00207]**⌈ If the *Supervised Entity* was in *Local Supervision Status* WDGM\_LOCAL\_STATUS\_OK and if a call of WdgM\_SetMode switches to a mode which deactivates the *Supervised Entity* (see [\[SWS\\_WdgM\\_00283\]](#page-62-2)), then the Watchdog Manager module shall change the *Local Supervision Status* to

**[SWS\_WdgM\_00291]**⌈ If the *Supervised Entity* was in *Local Supervision Status* WDGM\_LOCAL\_STATUS\_FAILED and if a call of WdgM\_SetMode switches to a mode in which the *Supervised Entity* is Deactivated (see [\[SWS\\_WdgM\\_00283\]](#page-62-2)), then the Watchdog Manager module shall change the *Local Supervision Status* to

Note that the above requirement is only applicable for the WDGM\_LOCAL\_STATUS\_FAILED status, but not for

**[SWS\_WdgM\_00208]**⌈ If the *Supervised Entity* was in the *Local Supervision Status* WDGM\_LOCAL\_STATUS\_DEACTIVATED, the functions WdgM\_CheckpointReached and WdgM\_MainFunction shall not perform any *Supervision Functions* for this *Supervised Entity* and leave the *Local Supervision Status* in the state

**[SWS\_WdgM\_00209]**⌈ If the *Supervised Entity* was in *Local Supervision Status* WDGM\_LOCAL\_STATUS\_DEACTIVATED and if a call of WdgM\_SetMode switches to a mode in which the *Supervised Entity* is active (see [\[SWS\\_WdgM\\_00282\]](#page-62-3)), then the Watchdog Manager module shall change the *Local Supervision Status* to

to WDGM\_LOCAL\_STATUS\_EXPIRED (see Transition (6) in [Figure 3\)](#page-33-0).⌋ ()

WDGM\_LOCAL\_STATUS\_DEACTIVATED (see Transition (7) in [Figure 3\)](#page-33-0).⌋ ()

WDGM\_LOCAL\_STATUS\_DEACTIVATED (see Transition (12) in [Figure 3\)](#page-33-0).⌋ ()

WDGM\_LOCAL\_STATUS\_DEACTIVATED. (see Transition (8) in [Figure 3\)](#page-33-0)⌋ ()

<span id="page-36-0"></span>WDGM\_LOCAL\_STATUS\_OK. (see Transition (9) in [Figure 3\)](#page-33-0)⌋ ()

value. [Figure 4](#page-37-0) shows the values and *Transitions* between them.

OR

incorrect),

WDGM\_LOCAL\_STATUS\_EXPIRED.

**7.1.4 Global Supervision Status**

Supervision Status is computed.

37 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

Based on the Local Supervision Status of all Supervised Entities, the Global

The *Global Supervision Status* has similar values as the *Local Supervision Status*. The main differences are the addition of the WDGM\_GLOBAL\_STATUS\_STOPPED

38 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

WDGM\_GLOBAL\_STATUS\_OK

(14)

(13)

[\[ECUC\\_WdgM\\_00329\]](#page-114-1)).

(1)

WDGM\_GLOBAL\_STATUS\_DEACTIVATED

(18)

WDGM\_GLOBAL\_STATUS\_FAILED

(2)

(3)

(4)

(15)

(5)

(8)

**Figure 4: Global Supervision Status**

<span id="page-37-0"></span>**[SWS\_WdgM\_00213]**⌈ The Watchdog Manager module shall have one *Global* 

**[SWS\_WdgM\_00387]**⌈ Global Supervision Status shall be statically initialized with WDGM\_GLOBAL\_STATUS\_DEACTIVATED (see Transition (18) in Figure 4). ⌋ ()

The Watchdog Manager module provides a feature to postpone the error reaction (the error reaction being not setting a correct trigger condition) for a configurable amount of time measured in multiples of the Supervision Cycle (Supervision cycle is the period at which Wdgm\_MainFunction is called), named Expired Supervision Tolerance (see configuration parameter WdgMExpiredSupervisionCycleTol

*Supervision Status* for the whole monitored software.⌋ (SRS\_ModeMgm\_09112)

(7)

(16) (6)

WDGM\_GLOBAL\_STATUS\_EXPIRED

(9)

WDGM\_GLOBAL\_STATUS\_STOPPED

(10)

(12)

(11)

AUTOSAR CP Release 4.3.1

(17)

The Expired Supervision Tolerance is implemented within the state machine of the Global Supervision Status. The defined state machine is in the state

**[SWS\_WdgM\_00214]**⌈ The function Wdgm\_MainFunction shall calculate the *Global Supervision Status* in every Supervision cycle. The function shall compute the

The cyclic update of *Global Supervision Status* is necessary to trigger the timely transition from WDGM\_GLOBAL\_STATUS\_EXPIRED to

**[SWS\_WdgM\_00285]**⌈ If the function *WdgM\_Init* [SWS\_WdgM\_00151] was successfully called then the function shall change the *Global Supervision Status* to

**[SWS\_WdgM\_00286]**⌈ If the *Global Supervision Status* was WDGM\_GLOBAL\_STATUS\_OK and the function *WdgM\_DeInit* [SWS\_WdgM\_00261] is successfully called, then the function shall change the *Global Supervision Status* to WDGM\_GLOBAL\_STATUS\_DEACTIVATED (see

Warning: an deactivation of WdgM when it is in states WDGM\_GLOBAL\_STATUS\_EXPIRED or WDGM\_GLOBAL\_STATUS\_STOPPED

**[SWS\_WdgM\_00078]**⌈ If the *Global Supervision Status* was WDGM\_GLOBAL\_STATUS\_OK and the *Local Supervision Status* of all *Supervised Entities* are either WDGM\_LOCAL\_STATUS\_OK or WDGM\_LOCAL\_STATUS\_DEACTIVATED then the function Wdgm\_MainFunction shall keep the *Global Supervision Status* WDGM\_GLOBAL\_STATUS\_OK (see

**[SWS\_WdgM\_00076]**⌈ If the *Global Supervision Status* was WDGM\_GLOBAL\_STATUS\_OK, the *Local Supervision Status* of at least one *Supervised Entity* is WDGM\_LOCAL\_STATUS\_FAILED, and no *Supervised Entity* is in *Local Supervision Status* WDGM\_LOCAL\_STATUS\_EXPIRED, then the function Wdgm\_MainFunction shall change the *Global Supervision Status* to WDGM\_GLOBAL\_STATUS\_FAILED (see Transition (2) in [Figure](#page-37-0) 

WDGM\_GLOBAL\_STATUS\_EXPIRED while the blocking is postponed.

Global Supervision Cycle after it computed every *Local Supervision Status*.

WDGM\_GLOBAL\_STATUS\_STOPPED.⌋ (SRS\_ModeMgm\_09112)

WDGM\_GLOBAL\_STATUS\_OK (see Transition (13) in Figure 4).⌋ ()

Transitions (14), (15), (16) and (17) in Figure 4).⌋ ()

Transition (1) in [Figure 4\)](#page-37-0).⌋ (SRS\_ModeMgm\_09112)

can hinder error reporting or error reaction.

[4\)](#page-37-0).⌋ (SRS\_ModeMgm\_09112)

writing the error cause, writing NVRAM data.

Following rules shall be used to calculate the *Global Supervision Status*:

39 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**[SWS\_WdgM\_00215]**⌈ If the *Global Supervision Status* was WDGM\_GLOBAL\_STATUS\_OK, the *Local Supervision Status* of at least one

The Watchdog Manager module supports a feature to delay the error reaction (switching to WDGM\_LOCAL\_STATUS\_EXPIRED) for a configurable amount of time. This could be used to allow clean-up activities before a watchdog reset, e.g.

*Supervised Entity* is WDGM\_LOCAL\_STATUS\_EXPIRED, and the Expired Supervision Tolerance is configured to a value larger than zero (see configuration parameter WdgMExpiredSupervisionCycleTol [\[ECUC\\_WdgM\\_00329\]](#page-114-1)), then function Wdgm\_MainFunction shall change the *Global Supervision Status* to WDGM\_GLOBAL\_STATUS\_EXPIRED (see Transition (3) in [Figure](#page-37-0) 

**[SWS\_WdgM\_00216]**⌈ If the *Global Supervision Status* was WDGM\_GLOBAL\_STATUS\_OK, the *Local Supervision Status* of at least one *Supervised Entity* is WDGM\_LOCAL\_STATUS\_EXPIRED, and the Expired Supervision Tolerance is configured to zero (see configuration parameter WdgMExpiredSupervisionCycleTol [\[ECUC\\_WdgM\\_00329\]](#page-114-1)), then the function Wdgm\_MainFunction shall change the *Global Supervision Status* to

**[SWS\_WdgM\_00217]**⌈ If the *Global Supervision Status* was WDGM\_GLOBAL\_STATUS\_FAILED, the *Local Supervision Status* of at least one *Supervised Entity* is WDGM\_LOCAL\_STATUS\_FAILED, and no *Supervised Entity* is in *Local Supervision Status* WDGM\_LOCAL\_STATUS\_EXPIRED, then function Wdgm\_MainFunction shall remain in *Global Supervision Status*

**[SWS\_WdgM\_00218]**⌈ If the *Global Supervision Status* was WDGM\_GLOBAL\_STATUS\_FAILED and the *Local Supervision Status* of all *Supervised Entities* is either WDGM\_LOCAL\_STATUS\_OK or WDGM\_LOCAL\_STATUS\_DEACTIVATED then function Wdgm\_MainFunction shall change the *Global Supervision Status* to WDGM\_GLOBAL\_STATUS\_OK (see

**[SWS\_WdgM\_00077]**⌈ If the *Global Supervision Status* was WDGM\_GLOBAL\_STATUS\_FAILED, the *Local Supervision Status* of at least one *Supervised Entity* is WDGM\_LOCAL\_STATUS\_EXPIRED, and the Expired Supervision Tolerance is configured to a value larger than zero (see configuration parameter WdgMExpiredSupervisionCycleTol [\[ECUC\\_WdgM\\_00329\]](#page-114-1)), then function Wdgm\_MainFunction shall change the *Global Supervision Status* to WDGM\_GLOBAL\_STATUS\_EXPIRED (see Transition (7) in [Figure](#page-37-0) 

**[SWS\_WdgM\_00117]**⌈ If the *Global Supervision Status* was WDGM\_GLOBAL\_STATUS\_FAILED, the *Local Supervision Status* of at least one *Supervised Entity* is WDGM\_LOCAL\_STATUS\_EXPIRED, and the Expired Supervision Tolerance is configured to zero (see configuration parameter WdgMExpiredSupervisionCycleTol [\[ECUC\\_WdgM\\_00329\]](#page-114-1)), then function Wdgm\_MainFunction shall change the *Global Supervision Status* to WDGM\_GLOBAL\_STATUS\_STOPPED (see Transition (8) in [Figure](#page-37-0) 

WDGM\_GLOBAL\_STATUS\_STOPPED (see Transition (4) in [Figure 4\)](#page-37-0).⌋ ()

WDGM\_GLOBAL\_STATUS\_FAILED. (see Transition (5) in [Figure 4\)](#page-37-0)⌋ ()

[4\)](#page-37-0).⌋ (SRS\_ModeMgm\_09112, SRS\_ModeMgm\_09163)

[4\)](#page-37-0).⌋ (SRS\_ModeMgm\_09163)

Transition (6) in [Figure 4\)](#page-37-0).⌋ ()

[4\)](#page-37-0).⌋ (SRS\_ModeMgm\_09112)

40 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**[SWS\_WdgM\_00219]**⌈ If the *Global Supervision Status* was WDGM\_GLOBAL\_STATUS\_EXPIRED, the *Local Supervision Status* of at least one

*Supervised Entity* is WDGM\_LOCAL\_STATUS\_EXPIRED, and the Expired Cycle Counter is less or equal to the configured Expired Supervision Tolerance (see configuration parameter WdgMExpiredSupervisionCycleTol [\[ECUC\\_WdgM\\_00329\]](#page-114-1)), then function Wdgm\_MainFunction shall keep *Global Supervision Status* WDGM\_GLOBAL\_STATUS\_EXPIRED and increment the Expired Cycle Counter (see Transition (9) in [Figure 4\)](#page-37-0).⌋ (SRS\_ModeMgm\_09163)

**[SWS\_WdgM\_00220]**⌈ If the *Global Supervision Status* was WDGM\_GLOBAL\_STATUS\_EXPIRED, the *Local Supervision Status* of at least one *Supervised Entity* is WDGM\_LOCAL\_STATUS\_EXPIRED, and the Expired Cycle Counter is larger than the configured Expired Supervision Tolerance (see configuration parameter WdgMExpiredSupervisionCycleTol [\[ECUC\\_WdgM\\_00329\]](#page-114-1)), then function Wdgm\_MainFunction shall change the *Global Supervision Status* to WDGM\_GLOBAL\_STATUS\_STOPPED (see Transition

**[SWS\_WdgM\_00221]**⌈ If the *Global Supervision Status* was WDGM\_GLOBAL\_STATUS\_STOPPED, then function Wdgm\_MainFunction shall remain in *Global Supervision Status* WDGM\_GLOBAL\_STATUS\_STOPPED (see

<span id="page-40-1"></span>**[SWS\_WdgM\_00139]**⌈ If a call to WdgIf\_SetMode fails (see chapter [7.4.2\)](#page-61-0), function shall assume a global supervision failure and set the *Global Supervision Status* to WDGM\_GLOBAL\_STATUS\_STOPPED. (see Transition (12) in Figure 9)

This is the final state and the failure recovery mechanisms will be started. Usually a watchdog reset will occur after the hardware watchdog has expired. Supervision

*Alive Supervision* is one of the supervision functions of the Watchdog Manager module. The *Alive Supervision* offers a mechanism to periodically check the execution reliability of one or several *Supervised Entities*. This mechanism supports

To provide *Alive Supervision*, the Checkpoints and their timing constraints need to be configured. The simplest configuration for *Alive Supervision* is one *Checkpoint*

a check of cyclic timing constraints of independent *Supervised Entities*.

(10) in [Figure 4\)](#page-37-0).⌋ (SRS\_ModeMgm\_09163)

Transition (11) in [Figure 4\)](#page-37-0).⌋ ()

⌋ (SRS\_ModeMgm\_09110)

**7.1.5 Alive Supervision**

**7.1.5.1 Alive Supervision Configuration**

without any *Transitions*, as shown in [Figure 5.](#page-41-0)

<span id="page-40-0"></span>Functions

41 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

42 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

SE3

CP3-1

+ WdgMExpectedAliveIndications

+ WdgMSupervisionReferenceCycle

**Figure 5: Simplest Alive Supervision Checkpoint Configuration**

<span id="page-41-0"></span>The above configuration provides backward compatibility to *Alive Supervision* as defined in versions before v2.0.0 of the Watchdog Manager module, where each

Moreover, it is also possible to have more than one *Checkpoint* as shown in [Figure 6.](#page-42-0)

+ WdgMMaxMargin + WdgMMinMargin

*Supervised Entity* could be supervised with one set of parameters only.

43 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

WdgMSupervisionReferenceCycle [\[ECUC\\_WdgM\\_00310\]](#page-118-1).

SE3

CP3-1

+ WdgMExpectedAliveIndications

+ WdgMSupervisionReferenceCycle

CP3-2

+ WdgMExpectedAliveIndications

+ WdgMSupervisionReferenceCycle

CP3-3

+ WdgMExpectedAliveIndications

+ WdgMSupervisionReferenceCycle

**Figure 6: Multiple Checkpoints for Alive Supervision in one Supervised Entity**

<span id="page-42-0"></span>Each *Checkpoint* has its own set of *Alive Supervision Parameters*. *Transitions* are not used by *Alive Supervision*. Although each *Checkpoint* has its own parameters, it is the *Supervised Entity* for which status is determined based on the frequency of

The parameters of the *Alive Supervision* (see WdgMAliveSupervision) depend on the Watchog Manager *Mode* and are defined for per *Checkpoint* (and not globally for

None, some, or all of the *Checkpoints* of a *Supervised Entity* can be configured for *Alive Supervision* in a given *Mode*. Moreover, in each Mode the Alive Supervision

The WdgMExpectedAliveInidications [\[ECUC\\_WdgM\\_00311\]](#page-117-1) (EAI) specifies the amount of expected alive indications from a given Checkpoint, within a fixed period of supervision cycles. The period length is defined by

+ WdgMMaxMargin + WdgMMinMargin

+ WdgMMaxMargin + WdgMMinMargin

+ WdgMMaxMargin + WdgMMinMargin

Checkpoints.

the whole *Supervised Entity*).

options of Checkpoints can be different.

An acceptable negative variation (WdgMMinMargin [\[ECUC\\_WdgM\\_00312\]](#page-117-2)) and acceptable positive variation (WdgMMaxMargin [\[ECUC\\_WdgM\\_00313\]](#page-117-3)) can be

The Watchdog Manager module has to support a configurable amount of independent *Supervised Entities*. As a consequence the following general issue has

**[SWS\_WdgM\_00085]**⌈ The Watchdog Manager module shall derive the required number of independent data resources to perform the Alive Supervision within the Watchdog Manager module from the number of *Supervised Entities*, number of

Examples of independent data resources in context of the Watchdog Manager module are: *alive counters*, *supervision cycles* counters, *failed supervision reference* 

To send an *Alive Indication*, a *Supervised Entity* invokes the function WdgM\_CheckpointReached, which results with incrementation of an *Alive Counter*

This Main Function is executed by the AUTOSAR Scheduler with the period defined by the configuration parameter Supervision Cycle (see WdgMSupervisionCycle). The cyclic examination of the Counter of each Checkpoint of a Supervised Entity by the Main Function happens at every Supervision Reference Cycle (which is a

The Supervision Cycle (see WdgMSupervisionCycle) is the property of the Watchdog Manager mode. This means that in a given mode, the function WdgM\_MainFunction is executed with a given period. In contrary, the Supervision Reference Cycle (see WdgMSupervisionReferenceCycle) is the property of an

**[SWS\_WdgM\_00098]**⌈ The function WdgM\_MainFunction shall perform for each *Alive Supervision* (WdgMAliveSupervision) configured in the active Mode, the examination of the A*live Counter* of each Checkpoint of the Supervised Entity. The examination shall be done at the period WdgMSupervisionReferenceCycle of the corresponding *Alive Supervision*(WdgMAliveSupervision). During the intermediate *Supervision Cycles* (see WdgMSupervisionCycle) *of the Alive Supervision,* the function WdgM\_MainFunction shall not perform the examination of

Alive Supervision of a Checkpoint in a given Watchdog Manager mode.

*WdgMModes* and their *WdgMAliveSupervisions.*⌋ (SRS\_ModeMgm\_09106)

*cycles* counters, *expired supervision cycles* counters, *Local Supervision Status*.

configured.

to be considered.

for the *Checkpoint*.

**7.1.5.2 Alive Supervision Algorithm**

multiple of Supervision Cycle).

*Alive Counters*.⌋ (SRS\_ModeMgm\_09112)

44 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**[SWS\_WdgM\_00074]**⌈ The function WdgM\_MainFunction shall examine an Alive Counter by checking if it is within the allowed tolerance (Expected – Min Margin; Expected + Max Margin) (see WdgMExpectedAliveIndications

[\[ECUC\\_WdgM\\_00311\]](#page-117-1), WdgMMinMargin,

If any *Checkpoint* of a *Supervised Entity* fails the examination, then the result of Alive

**[SWS\_WdgM\_00115]**⌈ If the function WdgM\_MainFunction detects a deviation between the counted *Alive Indications* and the expected amount of *alive indications* [\[ECUC\\_WdgM\\_00311\]](#page-117-1) (including tolerance margins [\[ECUC\\_WdgM\\_00312\]](#page-117-2), [\[ECUC\\_WdgM\\_00313\]](#page-117-3)) for any *Checkpoint* of a *Supervised Entity*, then *Alive Supervision* at this *Supervision Reference Cycle* for this *Supervised Entity* shall be defined as incorrect. Otherwise, it shall be defined as correct.

If a checkpoint is not Alive-Supervised in a mode, then it is ignored by Watchdog

**[SWS\_WdgM\_00083]**⌈ The function WdgM\_MainFunction shall not perform the examination of the *Alive Counter of a Checkpoint* if no corresponding *Alive Supervision* (WdgMAliveSupervision) is defined in the active Watchdog Manager

Deadline Supervision checks the timing constraints of non-cyclic *Supervised Entities*. In these *Supervised Entities*, a certain event happens and a following event happens within a given time span. This time span can have a maximum and minimum

For every *Deadline Supervision*, two *Checkpoints* connected by a *Transition* are configured. The *Deadline* is attached to the *Transition* from the start *Checkpoint* to the end *Checkpoint*. The simplest *Deadline Supervision* configuration contains two

WdgMMaxMargin)*.*⌋ (SRS\_ModeMgm\_09112)

⌋ (SRS\_ModeMgm\_09112)

<span id="page-44-0"></span>**7.1.6 Deadline Supervision**

**7.1.6.1 Deadline Supervision Configuration**

*Checkpoints* and one Transition, as shown in [Figure 7.](#page-45-0)

deadline (time window).

Manager.

Supervision for the Supervised Entity is set to incorrect.

Mode.⌋ (SRS\_ModeMgm\_09112, SRS\_ModeMgm\_09143)

45 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

46 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

SE4

CP4-1

CP4-2

**Figure 7: Simplest Deadline Supervision Configuration**

<span id="page-45-0"></span>More than one *Transition* can be defined in a *Supervised Entity*. The *Transitions* and *Checkpoints* do not have to form a closed graph. Since only the start and end *Checkpoints* are considered by this Supervision Function, there can be independent

graphs, as shown in [Figure 8.](#page-46-0) Moreover, the Checkpoints can be chained.

+ WdgMDeadlineMin,+ WdgMDeadlineMax

CP4-3

CP4-4

+ WdgMDeadlineMin,+ WdgMDeadlineMax

47 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**[SWS\_WdgM\_00293]**⌈ The Watchdog Manager module shall derive the required number of independent data resources to perform the Deadline Supervision within the Watchdog Manager module from the number of *Supervised Entities*, number of

**Figure 8: Multiple Transitions for Deadline Supervision in one Supervised Entity**

The parameters of the Deadline Supervision (see WdgMDeadlineSupervision) depend on the Watchog Manager *Mode* (WdgMMode) and are defined for per a set of two *Checkpoints*. None, some, or all of the *Checkpoints* of a Supervised Entity can

A *Deadline Supervision* is defined as a set of *Transitions* with time constraints. A *Transition* is defined as two references to two Checkpoints, called *Deadline Start Checkpoint* and *Deadline End Checkpoint* (WdgMDeadlineStartRef and WdgMDeadlineEndRef). A *Transition* has minimum and maximum time ( WdgMDeadlineMin [\[ECUC\\_WdgM\\_00317\]](#page-119-1), WdgMDeadlineMax

<span id="page-46-0"></span>The configuration of Deadline Supervision is similar to the one of Alive Supervision.

SE4

CP4-1

CP4-2

+ WdgMDeadlineMin,+ WdgMDeadlineMax

CP4-5

[\[ECUC\\_WdgM\\_00318\]](#page-119-2)).

be configured for *Deadline Supervision* in a given *Mode*.

*WdgMModes* and their *WdgMAliveSupervisions.*⌋ ()

+WdgMDeadlineMin, +WdgMDeadlineMax

48 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**7.1.6.2 Deadline Supervision Algorithm**

(OsCounterAccessingApplication).

Checkpoints set their timestamps to 0.⌋ ()

Supervised Entity.⌋ ()

parameter. ⌋ ()

*Supervision*.

the time when that Checkpoint has been reached.

each Supervised Entity, an OS counter is configured.

For each *Deadline Start Checkpoints* (i.e. Checkpoint referenced by WdgMDeadlineStartRef), Watchdog Manager has a timestamp variable storing

A timestamp variable for deadline supervision is obtained by reading OS tick. For

An OS counter can be shared between Supervised Entities, or a separate OS counter can be used for each Supervised Entity (implementation-specific). In case OS-Applications/partitioning is used and a counter is shared across Supervised Entities belonging to different OS-applications, then the list of allowed OS-Applications to access the counter needs to be configured

**[SWS\_WdgM\_00373]**⌈ To determine the timestamp and to compute the timestamp differences, the function WdgM\_CheckpointReached shall use OS function GetElapsedTime, using as 1st parameter the CounterID that is configured for the

The timestamps are in ticks. However, the Watchdog deadline configuration is in

**[SWS\_WdgM\_00374]**⌈ For scaling of timestamp difference to the limit values (WdgMDeadlineMin and WdgMDeadlineMax) (see SWS\_WdgM\_00294), the function WdgM\_CheckpointReached shall use OsSecondsPerTick configuration

During the initialization, all the timestamps of *Deadline Start Checkpoints* (i.e.

**[SWS\_WdgM\_00298]**⌈ The function WdgM\_Init shall for all Deadline Start

When a *Deadline Start Checkpoint* (i.e. Checkpoint referenced by WdgMDeadlineStartRef) is reached, a *Supervised Entity* invokes the function WdgM\_CheckpointReached, which results with the execution of *Deadline* 

**[SWS\_WdgM\_00228]**⌈ When the *Deadline Start Checkpoint* is reached and this *Checkpoint* is referenced in the active *Mode,* then the function WdgM\_CheckpointReached shall record the current timestamp under the timestamp of the reached *Deadline Start Checkpoint*. The current timestamp shall be

Checkpoint referenced by WdgMDeadlineStartRef) are cleared – set to 0.

seconds. The scaling between ticks and seconds is configured in OS.

used as the reference to examining the time of the corresponding Deadline End

The function WdgM\_CheckpointReached shall determine the current timestamp by

SWS\_WdgM\_00228 means that the timestamp of the reached *Deadline Start Checkpoint* is overwritten by the current timestamp, regardless of the value (just before the overwriting) of the reached *Deadline Start Checkpoint.* Moreover, SWS\_WdgM\_00228 means that it is not considered as an error by Deadline Supervision if a given *Deadline Start Checkpoint* is reached several times without reaching the corresponding *Deadline End Checkpoint* (each time the timestamp is

**[SWS\_WdgM\_00229]**⌈ When the *Deadline End Checkpoint* is reached and this *Checkpoint* is referenced in the active *Mode*, and timestamp of the corresponding Deadline Start Checkpoint is <>0, then the function WdgM\_CheckpointReached shall measure the time difference between current timestamp and the corresponding *Deadline Start Checkpoint* timestamp. Then, the function shall clear (i.e. set to 0) the

SWS\_WdgM\_00229 means that the error is not detected if the *Deadline End Checkpoint* is never reached (because the *Deadline End Checkpoint* is needed to

**[SWS\_WdgM\_00354]**⌈ When the *Deadline End Checkpoint* is reached and this *Checkpoint* is referenced in the active *Mode*, and timestamp of the corresponding Deadline Start Checkpoint is =0, then the function WdgM\_CheckpointReached

SWS\_WdgM\_00354 means that it is not considered as an error by Deadline Supervision if a given *Deadline End Checkpoint* is reached several times in a

**[SWS\_WdgM\_00294]**⌈ If the measured time difference (see SWS\_WdgM\_00229) is not within the minimum and the maximum limits (WdgMDeadlineMin and WdgMDeadlineMax), then the function WdgM\_CheckpointReached shall define the result of Deadline Supervision for this Supervised Entity as incorrect. Otherwise, it

**[SWS\_WdgM\_00299]**⌈ For any reported *Checkpoint* that is neither a *Deadline Start Checkpoint* nor a *Deadline End Checkpoint*, the function WdgM\_CheckpointReached [SWS\_WdgM\_00263] shall ignore this *Checkpoint* and not update the result of the Deadline Supervision for the *Supervised Entity*.⌋ ()

timestamp of the corresponding *Deadline Start Checkpoint*.⌋ ()

shall exit with success (without measuring the time difference).⌋ ()

Checkpoint.⌋ ()

just updated).

sequence.

invoking the OS functions ()

measure the time difference).

shall be defined as correct. ⌋ ()

49 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

50 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

Logical Supervision checks if the code of *Supervised Entities* is executed in the

For every *Logical Supervision*, there is a graph of *Checkpoints* connected by *Transitions*. The graph abstracts the behavior of the *Supervised Entity* for the

As an example for a *Supervised Entity*, let us consider the following code fragment,

This *Supervised Entity* can be represented by the *Graph* shown by [Figure 9.](#page-50-0)

<span id="page-49-0"></span>**7.1.7 Logical Supervision**

Watchdog Manager module.

**7.1.7.1 Alive Supervision Configuration**

which contains the *Checkpoints* CP0-0 to CP0-6.

correct sequence.

CP0-0 i = 0;

CP0-5 i++;

CP0-4

CP0-6 }

CP0-1 while(i < n) {

else

CP0-2 if (a[i] < b[i]) CP0-3 a[i] = b[i];

a[i] = 0;

51 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

SE0

CP0-0

CP0-1

CP0-2

CP0-3 CP0-4

CP0-5

CP0-6

**Figure 9: Example Control Flow Graph**

<span id="page-50-0"></span>A more abstract view of the *Supervised Entity* is given by the *Graph* shown in [Figure](#page-51-0) 

[10,](#page-51-0) where the *Checkpoint* CP0-1 represents the complete while loop.

52 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

SE0

CP0-0

CP0-1

CP0-6

**Figure 10: Abstracted Example Control Flow Graph**

<span id="page-51-0"></span>There are two types of Graphs for *Logical Supervision*. Firstly, there is an *Internal Graph*, in which all the *Checkpoints* belong to the same *Supervised Entity* and the *Checkpoints* are connected by *Internal Transitions*. There can be zero or one *Internal* 

Second, there is an *External Graph*, in which at least two *Checkpoints* belong to different Supervised Entities. The checkpoints are connected with *External* 

There are two types of *Graphs* for *Logical Supervision*. The main difference of the *Internal* and *External Graph* is that *Internal Graph* is a property of a *Supervised Entity* (it does not depend on *Watchdog Manager Mode*), whereas the *External Graph* is

The parameters of the *Logical Supervision* for *Internal Graphs* are *Internal Transitions* (see WdgMInternalTransition), which are contained in a *Supervised Entity* (WdgMSupervisedEntity). Each *Internal Transition* connects two *Checkpoints*. This means that all the modes share the same Internal Transitions. It is only possible to deactivate a Supervised Entity in a mode, which makes its Logical

*Graphs* per *Supervised Entity*.

Supervision of internal transitions inactive.

*Transitions*.

*Mode* dependent.

The parameters of the *External Graphs* (see WdgMExternalLogicalSupervision) are contained in a *Mode* (WdgMMode).

**[SWS\_WdgM\_00366]**⌈ The Watchdog Manager module shall derive the required number of independent data resources to perform the *Logical Supervision* within the Watchdog Manager module from the number of *Supervised Entities*, number of *WdgMModes* and their *WdgMExternalLogicalSupervisions and* 

Immediately after initialization of the Watchdog Manager there has not yet been a *Checkpoint* reported, i.e. the *Supervised Entity* is passive. This information is held in

Each Internal Graph represents as well one *Logical Supervision*. Assuming N internal graphs, this means that a Supervised Entity has N results from Logical Supervision

Each External Graph represents one *Logical Supervision*, but it spans across possibly several Supervised Entities. Assuming M External Graphs that cross a Supervised Entity, this results with M results from the Logical Supervision for the

**[SWS\_WdgM\_00271]**⌈ The Watchdog Manager module shall maintain for each

**[SWS\_WdgM\_00296]**⌈ The function WdgM\_Init shall be set the Activity Flag for

Each Graph may have one or more *Initial Checkpoints*. *Initial Checkpoints* are

To notify reaching a *Checkpoint*, a *Supervised Entity* invokes the function WdgM\_CheckpointReached, which results with execution of *Logical Supervision*

To verify if transitions are valid, the algorithm needs to store the most recently reached Checkpoint. For every *External* and *Internal Graph*, the Watchdog Manger

Because a *Checkpoint* can belong to only one *Graph*, the function WdgM\_CheckpointReached is able to identify to which *Graph* a *Checkpoint*

**[SWS\_WdgM\_00295]**⌈ The function WdgM\_CheckpointReached shall identify to

Graph an *Activity Flag*.⌋ (SRS\_ModeMgm\_09221, SRS\_ModeMgm\_09222)

The Checkpoints exist irrespective if they are connected by any transitions.

Each *External Transition* connects two *Checkpoints*.

*WdgMInternalTransitions.*⌋ ()

for the Supervised Entity.

each Graph to false. ⌋ ()

*Checkpoints* with which a *Graph* can start.

stores the most recently reached *Checkpoint*.

which one *Graph* a reached *Checkpoint* belongs.⌋ ()

Supervised Entity.

algorithm.

belongs.

**7.1.7.2 Logical Supervision Algorithm**

the *Activity Flag* (one flag per *Graph*).

53 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**[SWS\_WdgM\_00246]**⌈ The function WdgM\_CheckpointReached shall store for each *External Graph* and for each *Internal Graph* the *Checkpoint* that has been most recently reported by a *Supervised Entity* (see WdgM\_CheckpointReached

If the Activity Flag for a Graph is true, the function WdgM\_CheckpointReached checks for each new *Checkpoint* if the Transition between the stored *Checkpoint* and the newly reported *Checkpoint* is allowed.⌋ (SRS\_ModeMgm\_09221,

**[SWS\_WdgM\_00274]**⌈ The function WdgM\_CheckpointReached [SWS\_WdgM\_00263] shall verify if the reported Checkpoint belonging to an *Internal* 

1. If the Activity Flag for the Graph of the reported Checkpoint is false, then:

a. If the Checkpoint is an Initial Checkpoint (WdgMInternalCheckpointInitialRef) the result of *Logical Supervision* for the *Supervised Entity* is correct, otherwise

a. If the reported *Checkpoint* is a successor of the stored *Checkpoint* within the Graph of the reported *Checkpoint* (this means there is an WdgMInternalTransition with WdgMInternalTransitionSourceRef and WdgMInternalTransitionDestRef), then the result of this *Logical Supervision* of the *Supervised Entity* is correct, otherwise

incorrect.⌋ (SRS\_ModeMgm\_09221, SRS\_ModeMgm\_09222)

a. If the *Checkpoint* is an *Initial Checkpoint* (WdgMExternalCheckpointInitialRef), then the result of this Logical Supervision within the S*upervised Entity* of the reported

a. If the reported *Checkpoint* is a successor of the stored *Checkpoint* within the *Graph* of the reported *Checkpoint* (this means there is an WdgMExternalTransition with WdgMExternalTransitionSourceRef and WdgMExternalTransitionDestRef), then the result of this *Logical Supervision* for *Supervised Entity* of the reported *Checkpoint* is

**[SWS\_WdgM\_00252]**⌈ The function WdgM\_CheckpointReached [SWS\_WdgM\_00263] shall verify if the reported Checkpoint belonging to an *External*

1. If the Activity Flag for the Graph of the reported Checkpoint is false, then:

A similar check takes place for Checkpoints belonging to External Graphs.

*Checkpoint* is correct, otherwise incorrect.

[SWS\_WdgM\_00263]).

SRS\_ModeMgm\_09222)

*Graph* is a correct one by the following checks:

incorrect.

2. else (i.e. *Activity Flag* is true), then:

*Graph* is a correct one by the following checks:

2. Else (i.e. activity Flag is true), then:

correct, otherwise incorrect.

54 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

The above requirement means that in case of an incorrect external transition, the *Supervised Entity* that is considered as erroneous is the one that reported the

If a Checkpoint is one of the initial *Checkpoints* of a *Graph*, then the *Graph* is set as

**[SWS\_WdgM\_00332]**⌈ If the function WdgM\_CheckpointReached the result correct, and the Checkpoint is defined as a initial one, then the function WdgM\_CheckpointReached shall set the Activity Flag of the corresponding graph

**[SWS\_WdgM\_00331]**⌈ If the function WdgM\_CheckpointReached the result correct, and the Checkpoint is defined as a final one, then the function WdgM\_CheckpointReached shall set the Activity Flag of the corresponding graph

A Checkpoint can belong to either Internal or External Graph, this means that either the check defined in **SWS\_WdgM\_00274** or the one in **SWS\_WdgM\_00252** is executed. This means that in any execution of WdgM\_CheckpointReached, if the reported checkpoint belongs to any Internal or External Graphs, the function can set the result of the Logical Supervision of one *Supervised Entity* to correct or

If the reported Checkpoint does not belong to any Graph, then the result of Logical Supervision is not be updated. This is because the checkpoint may be used by other

**[SWS\_WdgM\_00297]**⌈ For any reported *Checkpoint* that does not belong to any *Graph*, the function WdgM\_CheckpointReached [SWS\_WdgM\_00263] shall ignore it and not update the result of the Logical Supervision for the *Supervised Entity*.⌋ ()

**[SWS\_WdgM\_00273]**⌈ If the function WdgM\_CheckpointReached determines that the result of the Logical Supervision for the given Checkpoint is true, and the Checkpoint is the initial one (WdgMInternalCheckpointInitialRef), then shall set the Activity Flag of the *Graph* corresponding to the *Checkpoint* to

After a final checkpoint, the only possible are initial checkpoints.⌋()

incorrect *Checkpoint*.⌋ (SRS\_ModeMgm\_09221, SRS\_ModeMgm\_09222)

active.

to true.⌋ ()

to false.

incorrect.

The reverse applies for the final Checkpoint.

Supervision Functions (Alive or Deadline).

true.⌋ (SRS\_ModeMgm\_09221, SRS\_ModeMgm\_09222)

55 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**[SWS\_WdgM\_00329]**⌈ If the function WdgM\_CheckpointReached determines that the result of the Logical Supervision for the given Checkpoint is true, and the

Checkpoint is the initial one (WdgMInternalCheckpointFinalRef), then shall set

the Activity Flag of the *Graph* corresponding to the *Checkpoint* to true.⌋ ()

56 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

57 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

<span id="page-56-0"></span>**7.2 Error Handling / Failure Recovery**

**7.2.1 RTE Mode Mechanism Notifications**

<span id="page-56-1"></span>Entity to a global reset of the ECU.

[\[SWS\\_WdgM\\_00198\]](#page-99-1)).

based on that error entry.

The Watchdog Manager module initiates a number of mechanisms to recover from supervision failures. These range from local error recovery within the Supervised

The Watchdog Manager module informs SW-Cs and CDDs about supervision failures via the RTE Mode mechanism. The SW-C and CDDs can then take its actions to recover from that failure. (see [\[SWS\\_WdgM\\_00197\]](#page-99-0),

The Watchdog Manager module registers an entry with the Diagnostic Event Manager (DEM) when Watchdog Manages reaches the state WDGM\_GLOBAL\_STATUS\_STOPPED. An SW-C or a CDD can take recovery actions

**[SWS\_WdgM\_00129]**⌈ When the *Global Supervision Status* has reached WDGM\_GLOBAL\_STATUS\_STOPPED and if the configuration parameter WdgMDemStoppedSupervisionReport is set to TRUE, the Watchdog Manager module report an error status WDGM\_E\_SUPERVISION to the

If the Watchdog Manager module detects a supervision failure for a *Supervised Entity* that is located in a non-trusted partition it can restart/shutdown that partition by

**[SWS\_WdgM\_00225]**⌈ If the *Local Supervision Status* of a *Supervised Entity* changes to WDGM\_LOCAL\_STATUS\_FAILED and this *Supervised Entity* has a corresponding OS Application configured (see configuration parameter WdgMOsApplicationRef [\[ECUC\\_WdgM\\_00346\]](#page-108-0)), then the Watchdog Manager module shall call the API function BswM\_WdgM\_RequestPartitionReset of the Basic Software Mode Manager module to request a restart/shutdown of the

<span id="page-56-2"></span>**7.2.2 Report to DEM in WDGM\_GLOBAL\_STATUS\_STOPPED**

DEM.⌋ (SRS\_BSW\_00339, SRS\_ModeMgm\_09159)

<span id="page-56-3"></span>**7.2.3 Partition Restart / Shutdown**

terminating the corresponding OS Application.

corresponding partition for the configured OS Application.⌋ ()

58 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

<span id="page-57-0"></span>**7.2.4 Not Setting the Watchdog Trigger Condition**

<span id="page-57-1"></span>See chapter [7.3.2](#page-58-2) for the corresponding requirements.

**7.2.5 MCU Reset**

reset of the MCU.

module.⌋ (SRS\_ModeMgm\_09169)

mechanism.⌋ (SRS\_ModeMgm\_09169)

SRS\_ModeMgm\_09169)

timeout of the hardware watchdog, it will cause a reset of the ECU.

In the state WDGM\_GLOBAL\_STATUS\_STOPPED, the Watchdog Manager module stops setting the trigger condition to Watchdog Interface. As a result, after the

For applications which need a microcontroller reset as soon as an unrecoverable supervision failure is detected, or to have the independent shutdown path from the Hardware Watchdog, the Watchdog Manager module can perform an immediate

**[SWS\_WdgM\_00133]**⌈ If the configuration parameter WdgMImmediateReset [\[ECUC\\_WdgM\\_00339\]](#page-104-0) is set to TRUE and the *Global Supervision Status* has reached the state WDGM\_GLOBAL\_STATUS\_STOPPED, the Watchdog Manager module shall call the MCU service Mcu\_PerformReset on the MCU Driver

**[SWS\_WdgM\_CONSTR\_6500] Interface provision in MCU driver** ⌈ The parameter WdgMImmediateReset [\[ECUC\\_WdgM\\_00339\]](#page-104-0) may only be set to TRUE if the McuPerformResetApi (defined in SWS\_Mcu\_Driver) is set to TRUE.⌋ (

**[SWS\_WdgM\_00134]**⌈ In case of an immediate MCU reset, the Watchdog Manager module shall not provide a notification to the application via the RTE mode

59 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

The handling of watchdogs is an important feature of the Watchdog Manager module. It prevents the ECU from resets by expired hardware watchdog instances

Usually hardware watchdogs have their own timing constraints and the trigger for each watchdog instance must be performed cyclically within a maximum time span or within a defined time window according to the timing constraints of the corresponding watchdog instance. If the trigger does not occur, the corresponding hardware

The actual timing of watchdog triggering is encapsulated in the Watchdog Driver. The Watchdog Manager only sets via the Watchdog Interface a triggering condition that

Some hardware platforms can be designed to have multiple watchdog instances (i.e.

**[SWS\_WdgM\_00002]**⌈ The Watchdog Manager module shall support the parallel

The Watchdog Manager module uses the service WdgIf\_SetTriggerCondition of the Watchdog Interface modules to set (update) the trigger condition of the watchdogs. This service requires the watchdog device index and the timeout/counter as a

**[SWS\_WdgM\_00223]**⌈ The Watchdog Manager module shall update the trigger condition every time the Global Supervision Status has been recomputed. The following rules shall be used to derive the decision, how to set the triggering

1. For the states WDGM\_GLOBAL\_STATUS\_OK, WDGM\_GLOBAL\_STATUS\_FAILED and WDGM\_GLOBAL\_STATUS\_EXPIRED, the function WdgM\_MainFunction

2. For the state WDGM\_GLOBAL\_STATUS\_STOPPED, the function WdgM\_MainFunction shall set the trigger condition to 0, which results in a

3. For the state WDGM\_GLOBAL\_STATUS\_DEACTIVATED, the function WdgM\_MainFunction shall not perform setting of the trigger condition (because this state means that the Watchdog Manager module is not properly

parameter (see configuration parameter WdgMTrigger [\[ECUC\\_WdgM\\_00331\]](#page-122-2)).

<span id="page-58-0"></span>**7.3 Watchdog Handling**

while program execution is running properly.

<span id="page-58-1"></span>instructs the Watchdog Driver to continue triggering.

**7.3.1 Support for Multiple Watchdog Instances**

an internal and an external watchdog in parallel).

**7.3.2 Setting the Trigger Conditions**

condition:

<span id="page-58-2"></span>usage of multiple watchdogs.⌋ (SRS\_ModeMgm\_09028)

shall set correctly the trigger conditions.

⌋ (SRS\_ModeMgm\_09161, SRS\_ModeMgm\_09226)

reset through HW watchdog(s).

initialized).

watchdog instance will cause a reset.

**[SWS\_WdgM\_00119]**⌈ If the *Global Supervision Status* has recomputed as WDGM\_GLOBAL\_STATUS\_OK, then the Watchdog Manager module shall call WdgIf\_SetTriggerCondition for all watchdogs not configured as WDGIF\_OFF\_MODE [\[ECUC\\_WdgM\\_00332\]](#page-123-0) with <parameter for id> set to WdgMWatchdogDeviceRef [\[ECUC\\_WdgM\\_00348\]](#page-111-2) and <parameter for trigger

**[SWS\_WdgM\_00120]**⌈ If the *Global Supervision Status* has recomputed as WDGM\_GLOBAL\_STATUS\_FAILED, then the Watchdog Manager module shall call WdgIf\_SetTriggerCondition for all watchdogs not configured as WDGIF\_OFF\_MODE [\[ECUC\\_WdgM\\_00332\]](#page-123-0) with <parameter for id> set to WdgMWatchdogDeviceRef [\[ECUC\\_WdgM\\_00348\]](#page-111-2) and <parameter for trigger

**[SWS\_WdgM\_00121]**⌈ If the *Global Supervision Status* has recomputed as WDGM\_GLOBAL\_STATUS\_EXPIRED, then the Watchdog Manager module shall call WdgIf\_SetTriggerCondition for all watchdogs not configured as WDGIF\_OFF\_MODE [\[ECUC\\_WdgM\\_00332\]](#page-123-0) with <parameter for id> set to WdgMWatchdogDeviceRef [\[ECUC\\_WdgM\\_00348\]](#page-111-2) and <parameter for trigger

**[SWS\_WdgM\_00122]**⌈ If the *Global Supervision Status* has recomputed as WDGM\_GLOBAL\_STATUS\_STOPPED, then the Watchdog Manager module shall call WdgIf\_SetTriggerCondition for all watchdogs not configured as WDGIF\_OFF\_MODE [\[ECUC\\_WdgM\\_00332\]](#page-123-0) with <parameter for id> set to WdgMWatchdogDeviceRef [\[ECUC\\_WdgM\\_00348\]](#page-111-2) and <parameter for trigger

Setting the trigger condition to zero will immediately prevent the Watchdog Driver

Further parameters of the watchdog triggering are configurable and on the current

condition> set to WdgMTriggerCondition [\[ECUC\\_WdgM\\_00333\]](#page-122-3).⌋ ()

condition> set to WdgMTriggerCondition [\[ECUC\\_WdgM\\_00333\]](#page-122-3).⌋ ()

condition> set to WdgMTriggerCondition [\[ECUC\\_WdgM\\_00333\]](#page-122-3).⌋ ()

condition> set to zero.⌋ ()

**7.3.4 Runtime Errors**

There are no runtime errors.

**7.3.3 Configurable Parameters**

<span id="page-59-1"></span>mode of the Watchdog Manager module.

**[SWS\_WdgM\_00383]** ⌈ Runtime Error Types

<span id="page-59-0"></span>module from triggering the hardware watchdog.

60 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

*Type of error Related error code Value [hex]*

61 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

Executing a mode switch is possible when the Watchdog Manager module is in the state WDGM\_GLOBAL\_STATUS\_OK or WDGM\_GLOBAL\_STATUS\_FAILED. In other modes the function WdgM\_SetMode has no effect (see [SWS\_WdgM\_00145]).

The function WdgM\_SetMode (see [SWS\_WdgM\_00154]) is used to switch between different modes. The modes are statically configured and contained in the Watchdog

**[SWS\_WdgM\_00182]**⌈ If the current global status is WDGM\_GLOBAL\_STATUS\_OK or WDGM\_GLOBAL\_STATUS\_FAILED then for each Supervised Entity that is activated in the new mode (passed to function WdgM\_SetMode as parameter), the

Switching to the mode where a Supervised Entity is deactivated clears also errors

**[SWS\_WdgM\_00315]**⌈ If the current global status is WDGM\_GLOBAL\_STATUS\_OK or WDGM\_GLOBAL\_STATUS\_FAILED then for each Supervised Entity that is deactivated in the new mode (passed to function WdgM\_SetMode as parameter), the function WdgM\_SetMode shall change the state of the Supervised Entity to WDGM\_LOCAL\_STATUS\_DEACTIVATED; It shall set its Results of Active, Deadline and Logical Supervision to correct; It shall also clear its failed reference cycle counter

A mode switch changes the supervision parameters of the *Supervised Entities*.

function WdgM\_SetMode shall retain the current state of the Supervised Entity.

that had resulted with the WDGM\_GLOBAL\_STATUS\_FAILED status.⌋ ()

⌋ ( )

⌋ ( )

to 0.⌋ ()

<span id="page-60-0"></span>**7.3.5 Transient Faults**

There are no transient faults.

<span id="page-60-1"></span>**7.4 Switching Modes**

<span id="page-60-2"></span>**7.4.1 Effect on Supervision Status**

Manager module configuration set.

**[SWS\_WdgM\_00384]**⌈ Transient Faults Types

*Type of error Related error code Value [hex]*

**[SWS\_WdgM\_00316]**⌈ If the current global status is not WDGM\_GLOBAL\_STATUS\_OK nor WDGM\_GLOBAL\_STATUS\_FAILED then the

**[SWS\_WdgM\_00186]**⌈ If function WdgM\_SetMode (see [SWS\_WdgM\_00154]) is called, the Watchdog Manager module shall apply the configured watchdog mode parameters (see WdgMWatchdogMode [\[ECUC\\_WdgM\\_00332\]](#page-123-0)) to each watchdog by

Note: If a call to WdgIf\_SetMode service fails, the Watchdog Manager module assumes a global supervision failure and set the Global Supervision Status to WDGM\_GLOBAL\_STATUS\_STOPPED (see [\[SWS\\_WdgM\\_00139\]](#page-40-1)). This will cause a reset, either when the first watchdog expires or immediately, if an immediate reset

There is also the possibility to forbid switching off the watchdogs (see

When the ECU State Manager enters SLEEP state it activates the sleep mode and

The WdgM\_DeInit (see [SWS\_WdgM\_00261]) updates the trigger conditions via a watchdog manager mode switch to a sleep mode defined by the integrator and deinitializes the Watchdog Manager module. The mode switch is needed to update the watchdogs trigger conditions of all running watchdogs to a timeout that allows the rest of the shutdown to be executed without a watchdog reset. This is needed as a

While the ECU is in SLEEP state, the normal execution of code and therefore also of the Watchdog Manager module is suspended. If the hardware watchdogs cannot or shall not be deactivated during SLEEP, this would inevitably lead to a watchdog

Thus the watchdogs have to be triggered at some time during SLEEP. BSW components which are still in-service (like the BswM or the EcuM) have to care about the triggering of the hardware watchdogs while the Watchdog Manager module

is deactivated. The Integrator has to configure the needed modes accordingly.

function WdgM\_SetMode shall return without doing any actions.⌋ ()

A mode switch also changes the parameters for watchdog triggering.

<span id="page-61-0"></span>**7.4.2 Effect on Watchdogs**

<span id="page-61-1"></span>[\[SWS\\_WdgM\\_00031\]](#page-75-1)).

reset.

calling the WdgIf\_SetMode service.⌋ ()

of the Watchdog Manager module is configured.

consequence of the concept "Windowed Watchdogs".

**7.4.3 Watchdog Handling during Sleep**

calls the service WdgM\_DeInit.

62 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

63 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

<span id="page-62-0"></span>**7.5 Watchdog Manager Configuration**

<span id="page-62-1"></span>**7.5.1 Mode-independent Supervision Settings**

To support portability of SW-Cs across platforms, the Watchdog Manager module needs to be adapted to the amount of *Supervised Entities* located on the respective

**[SWS\_WdgM\_CONSTR\_6502]**⌈ A unique *Supervised Entity* identifier for each *Supervised Entity* is provided in configuration parameter WdgMSupervisedEntityID (see [\[ECUC\\_WdgM\\_00304\]](#page-106-3)). The Identifier shall be unique in the scope of the

**[SWS\_WdgM\_CONSTR\_6503]**⌈ Each BSW module shall use its module ID as the

**[SWS\_WdgM\_CONSTR\_6504]**⌈ No SW-Cs shall have as Supervised Entity ID a

The *Supervised Entities* and *Checkpoints* exist irrespective of *Modes*. On the other side, the Supervision Functions exist partially irrespective of Modes, and partially

<span id="page-62-3"></span>**[SWS\_WdgM\_00282]**⌈ In order to have a Supervised Entity with supervision activated in a given mode (in short: Activated Supervised Entity), the following shall

1. The Supervised Entity shall be referenced from the Mode (see WdgMMode WdgMLocalStatusParams WdgMLocalStatusSupervisedEntityRef

2. At least one of mode-dependent settings of Supervision Functions shall be set

<span id="page-62-2"></span>**[SWS\_WdgM\_00283]**⌈ In order to have a Supervised Entity with supervision deactivated in a given mode (in short: Deactivated Supervised Entity), the following

WdgMLocalStatusSupervisedEntityRef WdgMSupervised Entity AND 2. No mode-dependent settings of Supervision Functions shall be set for the

given mode (Alive, Deadline, Logical for external graphs)

1. The Supervised Entity shall not be referenced from the Mode (see WdgMMode WdgMLocalStatusParams

for the given mode (Alive, Deadline, Logical for external graphs)⌋ ()

value of any BSW Module ID, regardless which BSW Modules are deployed.⌋ ()

**7.5.1.1 Supervised Entity**

Watchdog Manager module.⌋ ()

Supervised Entity ID.⌋ ()

dependent on Modes.

WdgMSupervised Entity AND

be fulfilled:

shall be fulfilled:

ECU.

Because the Logical supervision for internal graphs is a property of a Supervised Entity, the configuration of Logical supervision for internal graphs do not impact the

*Supervised Entities* can reside in trusted or non-trusted partitions. Each non-trusted partition has its memory access isolated so that its failure does not corrupt the memory of other partitions of the MCU. The partition can be terminated and restarted independently. Each partition corresponds one-to-one to and OS-Application,

If a *Supervised Entity* has an OS-Application configured, the Watchdog Manager module requests a restart of the corresponding partition when the *Local Supervision Status* WDGM\_LOCAL\_STATUS\_FAILED for that *Supervised Entity* is reached. (see

To enable partition restart, the Supervised Entity need to refer to an OS Application

[**SWS\_WdgM\_CONSTR\_6501**] **Only non-trusted OS-Application can be restarted** ⌈ WdgMOsApplicationRef shall not point to a trusted OS-Application (i.e. where

Each *Supervised Entity* can have a configured control flow that is supervised by Watchdog Manager. This control flow is abstracted by its *Checkpoints* and *Transitions* (see [\[ECUC\\_WdgM\\_00303\]](#page-106-2)). One of the *Checkpoints* is marked as the

**[SWS\_WdgM\_CONSTR\_6506]**⌈ Internal Transition*s* (see WdgMInternalTransition) in a *Supervised Entity* shall not connect *Checkpoints* that do not both belong to the

To switch on and off the Logical Supervision of an Internal Graph depending on the mode, it is needed to reference (or respectively do not reference) the Supervised

It is possible to have only zero, one or more Internal Graphs per Supervised Entity. Moreover, not all Checkpoints of a Supervised Entity need to be monitored. However, no checkpoint may belong to more than one Graph. This is because it is assumed that each Graph can be executed concurrently and in case of overlaps, there are no

(see WdgMOsApplicationRef). The OS Application must be non-trusted.

deactivation/activation status of Supervised Entity.⌋ ()

**7.5.1.2 OS Application**

managed by AUTOSAR OS.

OsTrusted the of OsApplication is TRUE).⌋ ()

**7.5.1.3 Logical Supervision of Internal Graphs**

Entity from each mode (see WdgMLocalStatusParams).

initial one (see [\[ECUC\\_WdgM\\_00323\]](#page-121-2)).

same *Supervised Entity*.⌋ ()

chapter [7.2.3\)](#page-56-3).

64 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

means to differentiate to which Graph a given Checkpoint would belong.

**[SWS\_WdgM\_CONSTR\_6507]**⌈ A Checkpoint shall not belong to more than one

**[SWS\_WdgM\_CONSTR\_6508]**⌈ A Checkpoint shall not belong to an External Graph

The Internal Transition*s* and Internal Graphs are a property of *Supervised Entity*. These Internal Transition*s* depend only on the control flow within the *Supervised Entity*. Thus, the developer of an SW-C or BSW module that contains the *Supervised Entity* can deliver this configuration of *Checkpoints* and Internal Transition*s* independently of other *Supervised Entities*. [Figure 11](#page-64-0) shows a configuration of two independently *Supervised Entities*, with independently configured Internal Graphs.

SE1 SE2

and to an Internal Graph; this applies across all modes.⌋ ()

CP1-1

CP1-2 CP1-3

CP1-4

*Internal Graph*.⌋ ()

65 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

<span id="page-64-0"></span>**Figure 11: Two Supervised Entities with their Checkpoints and Internal Transitions**

AUTOSAR CP Release 4.3.1

CP2-1

CP2-2

66 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

Changing the mode of the Watchdog Manager module also leads to changed conditions for handling the watchdogs, such as different watchdog modes. Therefore the Watchdog Manager module provides for each configured mode and for each watchdog a number of statically configured watchdog parameters (see WdgMTrigger

**[SWS\_WdgM\_00181]**⌈ For each watchdog instance, the watchdog mode shall be

The corresponding watchdog can be disabled by configuring the watchdog mode to

The Watchdog Manager module has a set of statically configured supervision parameters for each configured mode (WdgMMode [\[ECUC\\_WdgM\\_00335\]](#page-114-2)) and for

There are also *Transitions* that cross the boundaries of *Supervised Entities*. These *External Transitions* appear when the Watchdog Manager module should also supervise the execution sequence of multiple *Supervised Entities*. The External

Thus, *External Transitions* have to be configured independently from the *Internal Transitions* and only in the context of Logical Supervision. (see

When we integrate the two *Supervised Entities* from [Figure 11,](#page-64-0) we can for example decide that *Supervised Entity* SE1 must always be executed to *Checkpoint* CP1-4 and then *Supervised Entity* SE2 has to start execution at *Checkpoint* CP2-1. Then it is necessary to configure a Transition from CP1-4 to CP2-1. This Transition does

There is a significant difference in configuring internal and external transitions. An internal transition belongs to one Supervised Entity and it does not depend on the Watchdog Manager modes. One can configure to activate/deactivate an SE in a given mode by referencing it from the mode. However, it is not possible to have different transitions or checkpoints within the same SE depending on the mode. In contrary, external transitions are contained in a particular Watchdog Manager mode. There can be several external transition graphs per mode. In case two different modes have same global graphs of global transitions, then they need to be

each *Supervised Entity* that is expected to be supervised in the given mode.

WdgMExternalLogicalSupervision [\[ECUC\\_WdgM\\_00319\]](#page-120-2))

neither belong to SE1 nor to SE2. Figure 6 shows the External Transition.

**7.5.2.2 Logical Supervision of External Graphs**

Transitions form External Graphs.

statically configured and represented by the parameter WdgMWatchdogMode.⌋ ()

<span id="page-65-0"></span>**7.5.2 Mode-Dependent Parameters**

**7.5.2.1 Mode**

[\[ECUC\\_WdgM\\_00331\]](#page-122-2)).

WDG\_OFF\_MODE.

duplicated.

SE1 SE2

CP1-1

CP1-2 CP1-3

CP1-4

Watchdog Manager Mode (see [\[ECUC\\_WdgM\\_00319\]](#page-120-2)).

[\[ECUC\\_WdgM\\_00335\]](#page-114-2)) is defined by:

[\[ECUC\\_WdgM\\_00319\]](#page-120-2)),

WdgMTrigger [\[ECUC\\_WdgM\\_00331\]](#page-122-2))

67 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

Different modes are needed for different phases in the ECU life cycle. E.g. one mode is active during startup and shutdown, another during normal operation and yet another during sleep. Even during normal operation, multiple modes could be

**Figure 12: Two Supervised Entities with a External Transition** 

<span id="page-66-0"></span>The start points (see [\[ECUC\\_WdgM\\_00324\]](#page-120-3)), endpoints (see [\[ECUC\\_WdgM\\_00323\]](#page-121-2)) and the *External Transitions* are configured for each

The Watchdog Manager module supports a number of different modes (see WdgMConfigSet [\[ECUC\\_WdgM\\_00337\]](#page-112-3)) of operation. Each mode (see WdgMMode

the set of *Activated Supervised Entities* (see [\[SWS\\_WdgM\\_00282\]](#page-62-3)) and their

 the supervision functions (see WdgMAliveSupervision [\[ECUC\\_WdgM\\_00308\]](#page-117-4), WdgMDeadlineSupervision [\[ECUC\\_WdgM\\_00314\]](#page-119-3), WdgMProgramFlow- Supervision

the set of watchdogs to have their trigger condition updated (see

parameters (see WdgMLocalStatusParams [\[ECUC\\_WdgM\\_00325\]](#page-124-3)),

AUTOSAR CP Release 4.3.1

CP2-1

CP2-2

needed: when multiple applications run on the same ECU, one application could be shutdown already and require no supervision, while another application still runs and

**[SWS\_WdgM\_00178]**⌈ Each mode of the Watchdog Manager module has an

**[SWS\_WdgM\_00179]**⌈ The Watchdog Manager module has one initial mode WdgMMInitialMode [\[ECUC\\_WdgM\\_00336\]](#page-112-2) which shall be activated when it is

**[SWS\_WdgM\_CONSTR\_6509]**⌈ In a given mode, a Checkpoint shall not belong to

The timing constraints of each *Checkpoint* are represented by configurable parameters of the Watchdog Manager module (see WdgMAliveSupervision [\[ECUC\\_WdgM\\_00308\]](#page-117-4)). Although the timing constraints are defined for a Checkpoint, the Watchdog Manager determines the result of the Alive Supervision for

The acceptable amount of *failed supervision reference cycles* is based on application context of each *Supervised Entity*. Therefore the individual thresholds to check if *Alive Supervision* of the corresponding *Supervised Entity* has failed finally, needs to be a configurable parameter (see WdgMFailedSupervisionRefCycleTol

When the *Alive Supervision* has reached expired conditions by any *Local Supervision Status*, this will make recovery obsolete. As a consequence the watchdog triggering will be stopped, but to ensure a certain time-period for any further reactions on this condition, the blocking of watchdog triggering could be postponed for an amount of consecutive *supervision cycles* (see WdgMExpiredSupervisionCycleTol

**[SWS\_WdgM\_CONSTR\_6505]**⌈ Deadline Supervision (WdgMDeadlineSupervision) of a Supervised Entity shall refer to Checkpoints (WdgMDeadlineStartRef, WdgMDeadlineEndRef) that both belong to that Supervised Entity. In other words,

any of the referred Checkpoints shall not belong to other Supervised Entities.⌋ ()

more than one Deadline Supervision (WdgMDeadlineSupervision) defined.⌋ ()

identifier (see WdgMModeId [\[ECUC\\_WdgM\\_00307\]](#page-114-3)) which shall be unique.⌋ ()

needs to be supervised.

The external Graphs cannot overlap.

more than one *External Graph*.⌋ ()

**7.5.2.3 Alive Supervision**

the whole Supervised Entity.

[\[ECUC\\_WdgM\\_00327\]](#page-124-2)).

[\[ECUC\\_WdgM\\_00329\]](#page-114-1)).

**7.5.2.4 Deadline Supervision**

initialized.⌋ ()

68 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**[SWS\_WdgM\_CONSTR\_6512]**⌈ Any ordered set of two Checkpoints shall not have

WDGM\_E\_NO\_INIT 0x10

WDGM\_E\_NO\_DEINIT 0x1A

WDGM\_E\_PARAM\_CONFIG 0x11

WDGM\_E\_PARAM\_MODE 0x12

WDGM\_E\_PARAM\_SEID 0x13

WDGM\_E\_AMBIGIOUS 0x18

WDGM\_E\_DISABLE\_NOT\_ALLOWED 0x15

WDGM\_E\_SEDEACTIVATED 0x19

69 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**[SWS\_WdgM\_00402]**⌈ The Watchdog Manager module shall be able to detect the

*Type or error Related error code Value*

**[SWS\_WdgM\_00004]**⌈ The Watchdog Manager module shall be able to detect the

*Type or error Related error code Value*

API service called with a null pointer parameter WDGM\_E\_INV\_POINTER 0x14 API service used with an invalid CheckpointId. WDGM\_E\_CPID 0x16

<span id="page-68-2"></span>⌋ (SRS\_BSW\_00327, SRS\_BSW\_00337, SRS\_BSW\_00385)

<span id="page-68-3"></span>⌋ (SRS\_BSW\_00327, SRS\_BSW\_00337, SRS\_BSW\_00385)

<span id="page-68-0"></span>**7.6 Error classification**

<span id="page-68-1"></span>**7.6.1 Development Errors**

following development errors:

module initialization)

erroneous configuration set.

entity identifier" parameter

**7.6.2 Runtime Errors**

following runtime errors:

current Watchdog Manager mode.

<span id="page-68-4"></span>There are no transient faults.

**7.6.4 Production Errors**

There are no production errors.

**7.6.3 Transient Faults**

safety-related systems)

status is not

parameter

Entity.

API service used in wrong context (without

API service used in wrong context - WdgM\_Init called when module is not deinitialized (global

WDGM\_GLOBAL\_STATUS\_DEACTIVATED)

API service Wdg\_Init was called with an

API service called with wrong "mode"

API service called with wrong "supervised

Function WdgM\_UpdateAliveIndication cannot determine the Checkpoint, because there are more than one alive supervisions configured in the current mode for the given Supervised

Disabling of watchdog not allowed (e.g. in

API service used with a checkpoint of a Supervised Entity that is deactivated in the

70 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

<span id="page-69-0"></span>**7.6.5 Extended Production Errors**

*Error Name:* WDGM\_E\_SUPERVISION

occur.

*Time Required:* depending on configuration of WdgM *Monitor Frequency* periodic supervision within WdgM

*Error Name:* WDGM\_E\_SET\_MODE

*Short Description:* Watchdog drivers' mode switch has failed

*Detection Criteria:* Fail Error during mode switch

*Time Required:* detected immediately during mode switch

⌋ (SRS\_BSW\_00327, SRS\_BSW\_00337, SRS\_BSW\_00385)

triggered.

error has occurred.

⌋ (SRS\_BSW\_00327, SRS\_BSW\_00337, SRS\_BSW\_00385)

**[SWS\_WdgM\_00375]**⌈

*Detection Criteria:*

*Secondary Parameters:* -

**[SWS\_WdgM\_00376]**⌈

*Secondary Parameters:* -

The Watchdog Manager module detects the following extended production errors:

*Long Description:* Supervision has failed (Global Supervision Status has reached

*Long Description:* This extended production error indicates that during the mode switch, an

Pass No error during mode switch -

*Monitor Frequency* Aperiodic - the detection (supervision) occurs only if the mode switch is

reached, the reset will occur.

reached, the reset will occur.

WDGM\_GLOBAL\_STATUS\_STOPPED) and a watchdog reset will

Fail WDGM\_GLOBAL\_STATUS\_STOPPED has been

Pass WDGM\_GLOBAL\_STATUS\_STOPPED has not been

*Short Description:* Supervision has failed and a watchdog reset will occur

71 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

<span id="page-70-0"></span>**8 API Specification**

The following data types are used by Watchdog Manager module.

<span id="page-70-3"></span>The following Data Types are used for the functions defined in this specification.

variant.

initialization function for configuration.

structure depends on the selected configuration variant.

*Description:* This structure contains all post-build configurable parameters of the Watchdog

**[SWS\_WdgM\_00042]**⌈ The structure WdgM\_ConfigType shall contain all post-build configurable parameters of the Watchdog Manager module. The exact content of this

See Chapter [10.2](#page-102-5) for information on configuration

Manager. A pointer to this structure is passed to the Watchdog Manager

The contents of this structure depends on the configuration

Dem\_EventStatusType

Std\_VersionInfoType

CounterType StatusType TickRefType

<span id="page-70-1"></span>**8.1 Imported Types**

**[SWS\_WdgM\_00011]** ⌈

*Module Imported Type* Dem Dem\_EventIdType

Os ApplicationType

Std\_Types Std\_ReturnType

WdgIf WdgIf\_ModeType

<span id="page-70-2"></span>⌋ (SRS\_BSW\_00357)

**8.2 Type Definitions**

**8.2.1 WdgM\_ConfigType**

*Type:* Structure

*Name:* WdgM\_ConfigType

*Range:* implementation

parameters.⌋ (SRS\_ModeMgm\_09106)

specific

**[SWS\_WdgM\_00355]** ⌈

⌋ ()

72 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

WDGM\_GLOBAL\_STATUS\_DEACTIVATED.⌋ (SRS\_BSW\_00323)

<span id="page-71-0"></span>**8.3 Function Definitions**

*Syntax:* void WdgM\_Init(

)

None

WdgM\_DeInit() and then WdgM\_Init().

*Description:* Initializes the Watchdog Manager.

const WdgM\_ConfigType\* ConfigPtr

*Parameters (in):* ConfigPtr Pointer to post-build configuration data

⌋ (SRS\_BSW\_00310, SRS\_BSW\_00358, SRS\_ModeMgm\_09107)

the Watchdog Manager module.⌋ (SRS\_ModeMgm\_09107)

This function initializes the Watchdog Manager. After execution of this function, supervision is activated according to the list of *Supervised Entities* defined in the

To perform a module reinitialization (e.g. after error), the caller can invoke

**[SWS\_WdgM\_00018]**⌈ The function WdgM\_Init shall initialize all module variables (global and static) of the Watchdog Manager module.⌋ (SRS\_ModeMgm\_09107)

**[SWS\_WdgM\_00135]**⌈ The function WdgM\_Init shall establish the initial mode of

The behavior in case the initial mode cannot be established is described in

There are optional checks that are executed if and only if WdgMDevErrorDetect is

**[SWS\_WdgM\_00389]**⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) is enabled: The function WdgM\_Init shall report the error to default error tracer with error code WDGM\_E\_NO\_INIT, without any further effect, if the Watchdog Manager is in

<span id="page-71-1"></span>**8.3.1 WdgM\_Init**

**[SWS\_WdgM\_00151]** ⌈ *Service name:* WdgM\_Init

*Service ID[hex]:* 0x00

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

initial mode.

[SWS\\_WdgM\\_00139.](#page-40-1)

enabled.

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

73 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**[SWS\_WdgM\_00390]**⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) is disabled: The function WdgM\_Init shall return without any effect if the Watchdog Manager is not in

**[SWS\_WdgM\_00010]**⌈ If the WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) switch is enabled and the configuration variant is VARIANT-POST-BUILD, the function WdgM\_Init shall check the contents of the given configuration set for being within the allowed boundaries. If the function WdgM\_Init detects an error, then it shall not execute the initialization of the Watchdog Manager module and it shall report the error code WDGM\_E\_PARAM\_CONFIG to the Det\_ReportError service of the

**[SWS\_WdgM\_00030]**⌈ If the WdgMOffModeEnabled [\[ECUC\\_WdgM\\_00340\]](#page-104-2) switch is **not** enabled, and the initial mode provided by the configuration (ConfigPtr) will disable the watchdog (WDGIF\_OFF\_MODE) then the function WdgM\_Init shall not execute the initialization routine and if the WdgMDevErrorDetect switch is enabled, the function WdgM\_Init shall report development error code WDGM\_E\_DISABLE\_NOT\_ALLOWED to the Det\_ReportError service of the Default

**[SWS\_WdgM\_00370]**⌈ The function WdgM\_Init shall clear from the non-initialized RAM the double-inverse value storing the SEID that first reached the EXIRED state.

WDGM\_GLOBAL\_STATUS\_DEACTIVATED.⌋ (SRS\_BSW\_00323)

Default Error Tracer.⌋ (SRS\_BSW\_00323)

See *[8.3.10](#page-81-0)* for more information.⌋ ()

<span id="page-72-0"></span>**8.3.2 WdgM\_DeInit**

**[SWS\_WdgM\_00261]** ⌈

*Service ID[hex]:* 0x01

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Service name:* WdgM\_DeInit

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* void WdgM\_DeInit(

)

None

⌋ (SRS\_BSW\_00310, SRS\_BSW\_00336)

*Description:* De-initializes the Watchdog Manager.

void

Error Tracer.⌋ (SRS\_BSW\_00323, SRS\_ModeMgm\_09109)

This function deinitializes the Watchdog Manager module and updates the trigger conditions of all Watchdog Drivers via a mode switch (see [SWS\_WdgM\_00154]).

Note this service is needed as a consequence of the concept "Windowed Watchdogs". Before the Watchdog Manager module stops working, it has to set the trigger conditions of all running watchdogs to a timeout that allows the rest of the

There are optional checks that are executed if and only if WdgMDevErrorDetect is

**[SWS\_WdgM\_00288]**⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) is enabled: The function WdgM\_DeInit shall report the error to default error tracer with error code WDGM\_E\_NO\_INIT, without any further effect, if the Watchdog Manager is in

**[SWS\_WdgM\_00388]**⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) is disabled: The function WdgM\_DeInit shall return without any effect if the Watchdog Manager is in

WDGM\_GLOBAL\_STATUS\_DEACTIVATED.⌋ (SRS\_BSW\_00323)

WDGM\_GLOBAL\_STATUS\_DEACTIVATED.⌋ (SRS\_BSW\_00323)

Std\_VersionInfoType\* VersionInfo

shutdown to be executed without a watchdog reset.

enabled.

<span id="page-73-0"></span>**8.3.3 WdgM\_GetVersionInfo**

*Service name:* WdgM\_GetVersionInfo

)

None

*Description:* Returns the version information of this module.

*Syntax:* void WdgM\_GetVersionInfo(

**[SWS\_WdgM\_00153]** ⌈

*Service ID[hex]:* 0x02

*Return value:* None

⌋ (SRS\_BSW\_00310)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

74 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

*Parameters (out):* VersionInfo Pointer to where to store the version information of the module WdgM.

**[SWS\_WdgM\_00256]**⌈ If the WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) switch is enabled, the function WdgM\_GetVersionInfo shall check if a NULL pointer is passed for the VersionInfo parameter. In case of an error the remaining function WdgM\_GetVersionInfo shall not be executed and the function WdgM\_GetVersionInfo shall report development error code

WDGM\_E\_INV\_POINTER to the Det\_ReportError service of the Default Error

<span id="page-74-0"></span>Tracer.⌋ (SRS\_BSW\_00323)

**8.3.4 WdgM\_SetMode**

**[SWS\_WdgM\_00154]** ⌈

*Service ID[hex]:* 0x03

*Parameters (out):* None

described in chapter [7.4.](#page-60-1)

*Parameters (inout):*

enabled.

*Service name:* WdgM\_SetMode

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

)

None

*Syntax:* Std\_ReturnType WdgM\_SetMode(

WdgM\_ModeType Mode

*Description:* Sets the current mode of Watchdog Manager.

WDGM\_GLOBAL\_STATUS\_FAILED.⌋ (SRS\_ModeMgm\_09158)

⌋ (SRS\_BSW\_00310, SRS\_ModeMgm\_09110)

WDGM\_E\_SET\_MODE.⌋ (SRS\_BSW\_00339)

WDGM\_E\_PARAM\_MODE.⌋ (SRS\_BSW\_00323)

*Parameters (in):* Mode One of the configured Watchdog Manager modes.

*Return value:* Std\_ReturnType E\_OK: Successfully changed to the new mode

The behavior of this service and the corresponding functional requirements are

**[SWS\_WdgM\_00145]**⌈ The Watchdog Manager module shall only execute the service [WdgM\\_SetMode](#page-74-0) if the *Global Supervision Status* is equal to [WDGM\_GLOBAL\_STATUS\_OK or

**[SWS\_WdgM\_00142]**⌈ If the function WdgM\_SetMode [SWS\_WdgM\_00154] fails because a call to WdgIf\_SetMode service fails [SWS\_WdgM\_00139], the Watchdog Manager shall report to the Diagnostic Event Manager an error with the value

There are optional checks that are executed if and only if WdgMDevErrorDetect is

**[SWS\_WdgM\_00020]**⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) is enabled, the parameter Mode shall be checked for being in the allowed range. In case of an error, the mode switch shall not be executed and the error shall be reported to the Default Error Tracer with the value

E\_NOT\_OK: Changing to the new mode failed

75 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

76 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**[SWS\_WdgM\_00170]**⌈ The WdgM\_GetMode service shall return the currently active mode of the Watchdog Manager. If the WdgM\_SetMode service is active while this

E\_NOT\_OK: Returning current mode failed

**[SWS\_WdgM\_00021]**⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) is enabled: The function WdgM\_SetMode shall report the error to default error tracer with error code WDGM\_E\_NO\_INIT, without any further effect, if the Watchdog Manager is in WDGM\_GLOBAL\_STATUS\_DEACTIVATED.⌋ (

**[SWS\_WdgM\_00392]**⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) is disabled: The function WdgM\_SetMode shall return without any effect if the Watchdog Manager is in

<span id="page-75-1"></span>**[SWS\_WdgM\_00031]**⌈ If disabling the watchdog is not allowed by setting the parameter WdgMOffModeEnabled [\[ECUC\\_WdgM\\_00340\]](#page-104-2) to FALSE, the routine shall check if the requested mode would disable the watchdog

2. If the configuration parameter WdgMDevErrorDetect is enabled, the error shall be reported to the Default Error Tracer with the error code WDGM\_E\_DISABLE\_NOT\_ALLOWED, otherwise (i.e. parameter WdgMDevErrorDetect is disabled) the routine shall return the value

(WDGIF\_OFF\_MODE). In this case (i.e. it would disable while it is not allowed),

E\_NOT\_OK. ⌋ (SRS\_BSW\_00323, SRS\_ModeMgm\_09109)

*Parameters (out):* Mode Current mode of the Watchdog Manager. *Return value:* Std\_ReturnType E\_OK: Current mode successfully returned

WDGM\_GLOBAL\_STATUS\_DEACTIVATED.⌋ (SRS\_BSW\_00323)

SRS\_BSW\_00323, SRS\_BSW\_00406)

1. The mode switch shall not be executed.

*Syntax:* Std\_ReturnType WdgM\_GetMode(

WdgM\_ModeType\* Mode

*Description:* Returns the current mode of the Watchdog Manager.

<span id="page-75-0"></span>**8.3.5 WdgM\_GetMode**

**[SWS\_WdgM\_00168]** ⌈

*Service ID[hex]:* 0x0b

⌋ (SRS\_BSW\_00310)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

*Service name:* WdgM\_GetMode

)

None

service is called, WdgM\_GetMode shall return the previously active mode as long as

There are optional checks that are executed if and only if WdgMDevErrorDetect is

**[SWS\_WdgM\_00253]**⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) is enabled: The function WdgM\_GetMode shall report the error to default error tracer with error code WDGM\_E\_NO\_INIT, without any further effect, if the Watchdog Manager is in WDGM\_GLOBAL\_STATUS\_DEACTIVATED.⌋ (

**[SWS\_WdgM\_00395]**⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) is disabled: The function WdgM\_GetMode shall return without any effect if the Watchdog Manager is in

**[SWS\_WdgM\_00254]**⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) is enabled, the routine shall check if NULL pointers are passed for OUT parameters. In case of an error, the service shall not be executed and the error shall be reported to the Default Error Tracer with the error code

WDGM\_GLOBAL\_STATUS\_DEACTIVATED.⌋ (SRS\_BSW\_00323)

WDGM\_E\_INV\_POINTER.⌋ (SRS\_BSW\_00323)

<span id="page-76-0"></span>**8.3.6 WdgM\_CheckpointReached**

)

None

has been reached.

*Service name:* WdgM\_CheckpointReached

*Syntax:* Std\_ReturnType WdgM\_CheckpointReached(

 WdgM\_SupervisedEntityIdType SEID, WdgM\_CheckpointIdType CheckpointID

been reached.

*Return value:* Std\_ReturnType E\_OK: Successfully updated alive counter

**[SWS\_WdgM\_00263]** ⌈

*Service ID[hex]:* 0x0e

*Parameters (out):* None

⌋ (SRS\_BSW\_00310)

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

the new mode has not been completely activated.⌋ ()

enabled.

SRS\_BSW\_00323)

77 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

E\_NOT\_OK: Update failed *Description:* Indicates to the Watchdog Manager that a Checkpoint within a Supervised Entity

SEID Identifier of the Supervised Entity that reports a Checkpoint. CheckpointID Identifier of the Checkpoint within a Supervised Entity that has

78 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**[SWS\_WdgM\_00396]**⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) is disabled: The function WdgM\_CheckpointReached shall

**[SWS\_WdgM\_00321]**⌈ The function WdgM\_CheckpointReached() shall increment

**[SWS\_WdgM\_00322]**⌈ The function WdgM\_CheckpointReached() shall perform the Deadline Supervision for the reported Supervised Entity using the reported Checkpoint. The output shall be an updated result of Deadline Supervision for the

**[SWS\_WdgM\_00323]**⌈ The function WdgM\_CheckpointReached() shall perform the Logical Supervision for the reported Supervised Entity using the reported Checkpoint. The output shall be an updated result of Logical Supervision for the

There are optional checks that are executed if and only if WdgMDevErrorDetect is

**[SWS\_WdgM\_00393]**⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) is enabled: The function WdgM\_SetMode shall report the error to default error tracer with error code WDGM\_E\_NO\_INIT, without any further effect, if the Watchdog Manager is in

**[SWS\_WdgM\_00394]**⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) is disabled: The function WdgM\_SetMode shall return without any effect if the Watchdog Manager is in

**[SWS\_WdgM\_00278]**⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) is enabled, the parameter SEId shall be checked for being in the list of the entities under control of the Watchdog Manager. In case of an error, the service shall not be executed and the error shall be reported to the Default Error

**[SWS\_WdgM\_00279]**⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) is enabled: The function WdgM\_CheckpointReached shall report the error to default error tracer with error code WDGM\_E\_NO\_INIT, without any further effect, if the Watchdog Manager is in

WDGM\_GLOBAL\_STATUS\_DEACTIVATED.⌋ (SRS\_BSW\_00323)

WDGM\_GLOBAL\_STATUS\_DEACTIVATED.⌋ (SRS\_BSW\_00323)

Tracer with the error code WDGM\_E\_PARAM\_SEID.⌋ (SRS\_BSW\_00323)

WDGM\_GLOBAL\_STATUS\_DEACTIVATED.⌋ ( SRS\_BSW\_00323)

the alive counter of reported Checkpoint.⌋ ()

Supervised Entity.⌋ ()

Supervised Entity.⌋ ()

enabled.

79 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

return without any effect if the Watchdog Manager is in

**[SWS\_WdgM\_00284]**⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) is enabled, the routine shall check if the parameter CheckpointID is within the set of *Checkpoints* (see [\[ECUC\\_WdgM\\_00303\]](#page-106-2)) associated with the *Supervised Entity* given by the parameter SEID. In case of an error, the service shall not be executed and the error shall be reported to the Default

**[SWS\_WdgM\_00319]**⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) is enabled, the routine shall check if Supervised Entity to which the parameter CheckpointID belongs, is activated in the current mode. In case of an error (i.e. the Supervised Entity is deactivated in the current mode), the service shall not be executed and the error shall be reported to the Default Error Tracer with

WDGM\_GLOBAL\_STATUS\_DEACTIVATED.⌋ (SRS\_BSW\_00323)

Error Tracer with the error code WDGM\_E\_CPID.⌋ (SRS\_BSW\_00323)

the error code WDGM\_E\_SEDEACTIVATED.⌋ ()

*Syntax:* Std\_ReturnType WdgM\_GetLocalStatus(

 WdgM\_SupervisedEntityIdType SEID, WdgM\_LocalStatusType\* Status

be returned.

*Parameters (out):* Status Supervision status of the given supervised entity.

*Description:* Returns the supervision status of an individual Supervised Entity.

individual supervision status of the given *Supervised Entity*.⌋ ()

*Return value:* Std\_ReturnType E\_OK: Current supervision status successfully returned

*Parameters (in):* SEID Identifier of the supervised entity whose supervision status shall

**[SWS\_WdgM\_00171]**⌈ The WdgM\_GetLocalStatus service shall return the

There are optional checks that are executed if and only if WdgMDevErrorDetect is

**[SWS\_WdgM\_00172]**⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) is enabled, the parameter SEId shall be checked for being in the list of entities under control of the Watchdog Manager. In case of an error, the

E\_NOT\_OK: Returning current supervision status failed

<span id="page-78-0"></span>**8.3.7 WdgM\_GetLocalStatus**

*Service name:* WdgM\_GetLocalStatus

)

None

**[SWS\_WdgM\_00169]** ⌈

*Service ID[hex]:* 0x0c

⌋ (SRS\_BSW\_00310)

*Parameters (inout):*

enabled.

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

service shall not be executed and the error shall be reported to the Default Error

**[SWS\_WdgM\_00257]**⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) is enabled, the routine shall check if NULL pointers are passed for OUT parameters. In case of an error, the service shall not be executed and the error shall be reported to the Default Error Tracer with the error code

**[SWS\_WdgM\_00173]**⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) is enabled: The function WdgM\_GetLocalStatus shall report the error to default error tracer with error code WDGM\_E\_NO\_INIT, without any further effect, if the Watchdog Manager is in

**[SWS\_WdgM\_00397]** ⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) is disabled: The function WdgM\_GetLocalStatus shall return without any effect if the Watchdog Manager is in

Tracer with the error code WDGM\_E\_PARAM\_SEID.⌋ (SRS\_BSW\_00323)

WDGM\_GLOBAL\_STATUS\_DEACTIVATED.⌋ ( SRS\_BSW\_00323)

WDGM\_GLOBAL\_STATUS\_DEACTIVATED.⌋ (SRS\_BSW\_00323)

WdgM\_GlobalStatusType\* Status

*Parameters (out):* Status Global supervision status of the Watchdog Manager. *Return value:* Std\_ReturnType E\_OK: Current supervision status successfully returned

*Description:* Returns the global supervision status of the Watchdog Manager.

E\_NOT\_OK: Returning current supervision status failed

*Syntax:* Std\_ReturnType WdgM\_GetGlobalStatus(

WDGM\_E\_INV\_POINTER.⌋ (SRS\_BSW\_00323)

<span id="page-79-0"></span>**8.3.8 WdgM\_GetGlobalStatus**

*Service name:* WdgM\_GetGlobalStatus

)

None

**[SWS\_WdgM\_00175]** ⌈

*Service ID[hex]:* 0x0d

⌋ (SRS\_BSW\_00310)

invalid pointer) and return.⌋ ()

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

80 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**[SWS\_WdgM\_00344]**⌈ If development error detection for the Watchdog Manager module is enabled, then the function WdgM\_GetGlobalStatus shall check whether the parameter Status is a NULL pointer (NULL\_PTR). If Status is a NULL pointer, then the function shall raise the development error WDGM\_E\_INV\_POINTER (i.e.

81 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**[SWS\_WdgM\_00232]**⌈ When this service is called, the Watchdog Manager shall set

**[SWS\_WdgM\_00233]**⌈ After this service has been called, the Watchdog Manager

When this API has been called, *Global Supervision Status* is not considered

There are optional checks that are executed if and only if WdgMDevErrorDetect is

**[SWS\_WdgM\_00258]**⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) is enabled, the routine shall check if NULL pointers are passed for OUT parameters. In case of an error, the service shall not be executed and the error shall be reported to the Default Error Tracer with the error code

**[SWS\_WdgM\_00176]**⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) is enabled, the routine shall check if the Watchdog Manager is initialized. In case of an error, the service shall not be executed and the error shall be reported to the Default Error Tracer with the error code

WDGM\_E\_INV\_POINTER.⌋ (SRS\_BSW\_00323)

WDGM\_E\_NO\_INIT.⌋ (SRS\_BSW\_00323)

<span id="page-80-0"></span>**8.3.9 WdgM\_PerformReset**

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* WdgM\_PerformReset

)

None

⌋ (SRS\_BSW\_00310, SRS\_ModeMgm\_09232)

shall not update the trigger condition anymore.⌋ ()

*Description:* Instructs the Watchdog Manager to cause a watchdog reset.

the trigger condition for all configured Watchdog Drivers to 0 (zero).⌋ ()

Thereby, the hardware watchdogs will cause an external hardware reset.

*Syntax:* void WdgM\_PerformReset( void

**[SWS\_WdgM\_00264]** ⌈

*Service ID[hex]:* 0x0f

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

anymore.

enabled.

There are optional checks that are executed if and only if WdgMDevErrorDetect is

**[SWS\_WdgM\_00270]**⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) is enabled: The function WdgM\_PerformReset shall report the error to default error tracer with error code WDGM\_E\_NO\_INIT, without any further effect, if the Watchdog Manager is in

**[SWS\_WdgM\_00401]** ⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) is disabled: The function WdgM\_PerformReset shall return without any effect if the Watchdog Manager is in

WDGM\_GLOBAL\_STATUS\_DEACTIVATED.⌋ ( SRS\_BSW\_00323)

WDGM\_GLOBAL\_STATUS\_DEACTIVATED.⌋ (SRS\_BSW\_00323)

*Syntax:* Std\_ReturnType WdgM\_GetFirstExpiredSEID(

*Return value:* Std\_ReturnType E\_OK: SEID successfully returned

WdgM\_SupervisedEntityIdType\* SEID

*Parameters (out):* SEID Identifier of the supervised entity that first reached the state

*Description:* Returns SEID that first reached the state WDGM\_LOCAL\_STATUS\_EXPIRED.

**[SWS\_WdgM\_00347]**⌈ If development error detection for the Watchdog Manager module is enabled, then the function WdgM\_GetFirstExpiredSEID() shall check whether the parameter SEID is a NULL pointer (NULL\_PTR). If Status is a NULL pointer, then the function shall raise the development error WDGM\_E\_INV\_POINTER

WDGM\_LOCAL\_STATUS\_EXPIRED.

E\_NOT\_OK: Error when returning the SEID

<span id="page-81-0"></span>**8.3.10 WdgM\_GetFirstExpiredSEID**

)

None

(i.e. invalid pointer) and return.⌋ ()

available before WdgM\_Init.⌋ ()

*Service name:* WdgM\_GetFirstExpiredSEID

**[SWS\_WdgM\_00346]** ⌈

*Service ID[hex]:* 0x10

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

enabled.

82 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**[SWS\_WdgM\_00348]**⌈ The function WdgM\_GetFirstExpiredSEID() shall be

**[SWS\_WdgM\_00349]**⌈ The function WdgM\_GetFirstExpiredSEID() shall read the SEID from non-initialized RAM location, stored as a double-inverse value. In case the value and the inverse value do not correspond to each other, then the function shall return E\_NOT\_OK and shall write 0 to \*SEID. In case the value and the inverse value correspond, the function shall return E\_OK and set write the read value to

<span id="page-82-0"></span>\*SEID.⌋ ()

<span id="page-82-1"></span>Not Applicable

**8.4 Call-back Notifications**

**8.5 Scheduled Functions**

**8.5.1 WdgM\_MainFunction**

*Service name:* WdgM\_MainFunction

)

*Syntax:* void WdgM\_MainFunction( void

⌋ (SRS\_BSW\_00310, SRS\_BSW\_00373)

**[SWS\_WdgM\_00159]** ⌈

*Service ID[hex]:* 0x08

Supervision status.⌋ ()

<span id="page-82-2"></span>These functions are directly called by Basic Software Scheduler.

*Description:* Performs the processing of the cyclic Watchdog Manager jobs.

**[SWS\_WdgM\_00324]**⌈ The function WdgM\_MainFunction()shall perform the Alive Supervision for the reported *Supervised Entity* using the reported *Checkpoint*. The input of this function shall be the *Alive Counters* of the *Checkpoint*. The output of this

**[SWS\_WdgM\_00325]**⌈ Based on the results from Alive, Deadline and Logical Supervision, for each activated Supervised Entity the function

**[SWS\_WdgM\_00351]**⌈ For the first Supervised Entity that switched to the state WDGM\_LOCAL\_STATUS\_EXPIRED since the last time WdgM\_Init() was called, the function WdgM\_MainFunction() shall store the SEID of that supervised entity in a

function shall be the *Results* of *Alive Supervision* for the *Supervised Entity*.⌋ ()

WdgM\_MainFunction() shall determine the Local Supervision Status.⌋ ()

non-initialized RAM, as a double-inverted value (i.e. SEID and ~SEID).⌋ ()

83 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**[SWS\_WdgM\_00326]**⌈ Based on the Local Supervision Status of each activated Supervised Entity, the function WdgM\_MainFunction() shall determine the Global

84 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**[SWS\_WdgM\_00327]**⌈ Based on the Local Supervision status of each Supervision Status and the Global Supervision Status, the function WdgM\_MainFunction()

**[SWS\_WdgM\_00328]**⌈ Based on the Global Supervision Status, the function WdgM\_MainFunction() shall call set correspondingly the trigger condition of

**[SWS\_WdgM\_00063]**⌈ If the *Global Supervision Status* is not in the state WDGM\_GLOBAL\_STATUS\_DEACTIVATED, then the WdgM\_MainFunction() shall be executed according to the configured *Supervision Cycle* (see

If a *Supervised Entity* finishes in a deadlock and does not exit, it could be that the watchdog manager main function is not called and therefore they do not detect the failed supervised entity. Therefore the tasks containing the main function shall be separated from the tasks containing *Supervised Entities* that are supervised by the

**[SWS\_WdgM\_00275]**⌈ The OS task which is executing the main function WdgM\_MainFunction shall be separated from the OS task(s) calling any function

**[SWS\_WdgM\_00039]**⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-104-1) is enabled, the routine shall check if the Watchdog Manager is initialized. In case of an error, the main function shall not be executed and the development error shall be reported to the Default Error Tracer with the error code

WdgMSupervisionCycle [\[ECUC\\_WdgM\\_00330\]](#page-115-0)).⌋ (SRS\_ModeMgm\_09112)

shall manage the corresponding error handling.⌋ ()

Watchdog Interface modules.⌋ ()

Watchdog Manager Module.

<span id="page-83-0"></span>**8.6 Expected Interfaces**

from a Supervised Entity under supervision.⌋ ()

WDGM\_E\_NO\_INIT.⌋ (SRS\_BSW\_00323, SRS\_BSW\_00406)

In this chapter all interfaces required from other modules are listed.

85 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

BswM\_WdgM\_RequestPartitionReset Function called by WdgM to request a partition reset. Dem\_SetEventStatus Called by SW-Cs or BSW modules to report monitor status

This chapter defines all interfaces which are required to fulfill an optional functionality

«module» WdgM

«mandatory»

Det\_ReportRuntimeError

<span id="page-84-2"></span><span id="page-84-0"></span>**8.6.1 Mandatory Interfaces**

*API function Description*

**[SWS\_WdgM\_00161]** ⌈

**8.6.2 Optional Interfaces**

**[SWS\_WdgM\_00162]** ⌈

*API function Description*

of the module.

the module.

<span id="page-84-1"></span>⌋ ()

AUTOSAR CP Release 4.3.1

WdgIf

GetElapsedValue

Mcu\_PerformReset

BswM\_WdgM\_RequestPartitionReset

Det\_ReportError

Dem\_SetEventStatus

«optional»

Wdg\_SetTriggerCondition of the corresponding Watchdog Driver.

**Figure 13: Expected Interfaces**

This chapter defines all interfaces, which are required to fulfill the core functionality of

Det\_ReportRuntimeError Service to report runtime errors. If a callout has been configured then

WdgIf\_SetMode Map the service WdgIf\_SetMode to the service Wdg\_SetMode of the corresponding Watchdog Driver. WdgIf\_SetTriggerCondition Map the service WdgIf\_SetTriggerCondition to the service

GetElapsedValue This service gets the number of ticks between the current tick value and

this callout shall be called.

a previously read tick value.

«optional»

«optional»

«optional»

«mandatory»

«mandatory»

information to the Dem. BSW modules calling

Det\_ReportError Service to report development errors.

⌋ ()

<span id="page-85-1"></span>Not Applicable

Not Applicable

<span id="page-85-0"></span>**8.6.3 Configurable Interfaces**

**8.6.4 Job End Notification**

Mcu\_PerformReset The service performs a microcontroller reset.

Dem\_SetEventStatus can safely ignore the return value.

86 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

87 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

1. ID to identify a *Supervised Entity* (as port defined argument value) and

The information passed between the application and the service are:

This chapter specifies the AUTOSAR Interfaces which are provided by the Watchdog Manager module. The SW-C description of the Watchdog Manager Service will define the Watchdog Manager ports available to SW-Cs and CDDs. Each AUTOSAR SW-C or CDD that uses the service must contain service ports in its own description. These ports are typed with the same interfaces and have to be connected to the ports of the Watchdog Manager module, so that the RTE can generate the

The *Local Supervision Status* and the *Global Supervision Status* of the Watchdog Manager module are reported to SW-Cs and CDDs through mode ports. An SW-C and CDD can define its own mode port with the same interface as the mode ports of the Watchdog Manager module. Afterwards the SW-C or CDD can query the status and will be informed of status changes via the mode port. In addition, the SW-C can define Runnables that are started or stopped by the RTE because of status changes.

BSW modules should call the API functions directly and taking into account the

To reduce the number of ports provided by the Watchdog Manager module all interfaces between SW-Cs / CDD and the service are modeled as Client/Server communication. To report *Checkpoints* the sender-receiver paradigm may seem more appropriate, but this kind of modeling would double the number of ports.

The unique *Supervised Entity* IDs are used to identify the *Supervised Entities* within an ECU. In order to keep the application code independent of the configuration of ECU-dependent *Supervised Entity* IDs, the IDs used by SW-Cs and CDDs are not modeled explicitly as data elements to be passed between SW-C and service. These IDs are modeled as "port defined argument values" of the Provide Ports of the Watchdog Manager module. As a consequence, the *Supervised Entity* IDs will not show up as arguments in the operations of the client-server interface. As a further consequence for this approach, there will be separate ports for each *Supervised* 

Therefore also for this functionality the Client/Server paradigm has been chosen.

<span id="page-86-0"></span>**8.7 Service Interfaces**

<span id="page-86-1"></span>mapping by RTE.

*Entity*.

**8.7.1.2 Data Types**

2. ID to indentify a *Checkpoint*.

**8.7.1.1 General Approach**

appropriate IDs and the required symbols.

**8.7.1 Ports and Port Interface for Supervision** 

The range of valid IDs depends on the number of

The range of valid IDs depends on the maximum number of configured Checkpoints within all configured

configured Supervised Entities.

88 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

The type for this *Supervised Entity Identifier* shall be based on the type *[WdgM\\_SupervisedEntityIdType](#page-71-0)*. This type is defined as uint16. Therefore the

Description This type identifies an individual Supervised Entity for the Watchdog Manager.

⌋ ()

The type for this *Checkpoint Identifier* shall be based on the type *[WdgM\\_CheckpointIdType](#page-87-0)*. This type is defined as uint16. Therefore the following

> This type identifies a Checkpoint in the context of a Supervised Entity for the Watchdog Manager. Note that an individual Checkpoint can only be identified by the pair of

> > Supervised Entities.

⌋ ()

Beware, that the *Checkpoint* ID by itself is not unique. Only the pair of *Supervised* 

following type description is required:

Name WdgM\_SupervisedEntityIdType

Range 0-<Number of Supervised Entities>

type description is required:

Name WdgM\_CheckpointIdType

Range 0-<Maximum number of Checkpoints>

Supervised Entity ID and Checkpoint ID.

*Entity* ID and *Checkpoint* ID uniquely identifies a *Checkpoint*.

<span id="page-87-0"></span>**[SWS\_WdgM\_00357]** ⌈

Kind Type

from uint16

Derived

Description

Variation --

**[SWS\_WdgM\_00356]** ⌈

Kind Type

from uint16

Variation --

Derived

89 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

All operations are put into two interfaces (one with operations specific for an

0 E\_OK

1 E\_NOT\_OK

Comments Indicates to the Watchdog Manager that a Checkpoint within a Supervised Entity has

⌋ ()

E\_OK Operation successful

0 E\_OK

Comments Returns the supervision status of an individual Supervised Entity.

1 E\_NOT\_OK

E\_NOT\_OK --

Name WdgM\_LocalSupervisionStatus

indivisual Supervised Entity, and one for global WdgM operations).

Name WdgM\_LocalSupervision

**8.7.1.3 Port Interfaces**

**[SWS\_WdgM\_00333]** ⌈

Possible Errors

CheckpointReached

Variation --

**[SWS\_WdgM\_91004]** ⌈

Possible Errors

GetLocalStatus

Variation --

Operations

Comment --

Variation --

IsService true

Possible Errors

Operations

Comment --

Variation --

IsService true

been reached.

Comment Supervision status of the given supervised entity.

Type WdgM\_LocalStatusType

⌋ ()

0 E\_OK

Comments Returns SEID that first reached the state WDGM\_LOCAL\_STATUS\_EXPIRED.

Variation --

E\_OK Operation successful

E\_NOT\_OK --

Direction OUT

Comments Returns the global supervision status of the Watchdog Manager.

Type WdgM\_SupervisedEntityIdType

1 E\_NOT\_OK

Comment Identifier of the supervised entity that first reached the state

WDGM\_LOCAL\_STATUS\_EXPIRED.

Variation --

E\_OK Operation successful

E\_NOT\_OK --

Name WdgM\_GlobalSupervision

Direction OUT

90 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

Parameters Status

**[SWS\_WdgM\_91001]** ⌈

Comment --

Variation --

IsService true

Possible Errors

Possible Errors

GetFirstExpiredSEID

Variation --

Parameters SEID

Possible Errors

GetGlobalStatus

Variation --

Operations

Comment Global supervision status of the Watchdog Manager.

Comment Current mode of the Watchdog Manager.

Type WdgM\_ModeType

Type WdgM\_GlobalStatusType

Variation --

E\_OK Operation successful

Comments Returns the current mode of the Watchdog Manager.

Variation --

E\_OK Operation successful

Comments Sets the current mode of Watchdog Manager.

Direction OUT

Comments Instructs the Watchdog Manager to cause a watchdog reset.

E\_NOT\_OK --

E\_NOT\_OK --

Direction OUT

91 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

Type WdgM\_ModeType

Variation --

Direction IN

E\_OK Operation successful

E\_NOT\_OK --

Comment One of the configured Watchdog Manager modes.

Parameters Status

Possible Errors

GetMode

Possible Errors

PerformReset

Variation --

Variation --

Parameters Mode

SetMode

Possible Errors

Variation --

Parameters Mode

:WdgM

alive000

alive001

alive002 alive003

alive004

⌋ ()

Compared to the API, the "WdgM\_" prefix in the names is not required, because the names given here will show up in the XML not globally but as part of an interface

[Figure 14](#page-91-0) shows how AUTOSAR Software components (single or multiple instances) are connected via service ports to the Watchdog Manager module. On the left side, there are two instances (swc1 and swc2) of component SWC Type A and one

description.

**8.7.1.4 Service Ports**

instance (swc3) of component SWC Type B.

se1 se2

se1 se2

se

swc1 :SWC Type A

swc2 :SWC Type A

swc3 :SWC Type B

*Entity* associated with that application.

92 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**[SWS\_WdgM\_00146]**⌈ The Watchdog Manager module shall provide a single

service port for *Supervision* for each *Supervised Entity* that is configured.

WdgM\_LocalSupervision

<span id="page-91-0"></span>**Figure 14: Example of SW-Cs connected to the Watchdog Manager via service ports**

On the Watchdog Manager side, there is one port per *Supervised Entity* providing all the services of the interface WdgM\_AliveSupervision described above. Each *Supervised Entity* has one port for requiring those services for each *Supervised* 

WdgM\_LocalSupervision

WdgM\_LocalSupervision

WdgM\_LocalSupervision

WdgM\_LocalSupervision

To be able to match an *Supervision* port with its corresponding mode port for Status

The *Local Supervision* ports of the Watchdog Manager module is named as follows:

Description This port provides the Supervision interface of one Supervised Entity Checkpoint to

Value {ecuc(WdgM/WdgMGeneral/WdgMSupervisedEntity/ WdgMSupervisedEntityId.value)}

Value ecuc{WdgM/WdgMGeneral/WdgMSupervisedEntity/

WdgMSupervisedEntity.SHORT-NAME)}\_{ecuc(WdgM/WdgMGeneral/

WdgMSupervisedEntity/WdgMCheckpoint.SHORT-NAME)}

Kind ProvidedPort Interface WdgM\_LocalSupervisionStatus

⌋ ()

Description This port provides the Supervision status interface of one Supervised Entity to

Variation SupervisedEntityName = {ecuc(WdgM/WdgMGeneral/WdgMSupervisedEntity.

⌋ ()

The *Global Supervision* ports of the Watchdog Manager module is named as follows:

Value {ecuc(WdgM/WdgMGeneral/WdgMSupervisedEntity/ WdgMSupervisedEntityId.value)}

Type WdgM\_SupervisedEntityIdType

WdgMCheckpoint/WdgMCheckpointId}

SupervisedEntityCheckpointName = {ecuc(WdgM/WdgMGeneral/

Reporting, a naming convention is necessary.⌋ ()

Name localSupervision\_{SupervisedEntityCheckpointName}

Kind ProvidedPort Interface WdgM\_LocalSupervision

Type WdgM\_CheckpointIdType

Name localSupervisonStatus\_{SupervisedEntityName}

a SWC.

SHORT-NAME)}

Type WdgM\_SupervisedEntityIdType

**[SWS\_WdgM\_00147]** ⌈

Port Defined Argument Value(s)

Variation

**[SWS\_WdgM\_91003]** ⌈

Port Defined Argument Value(s)

**[SWS\_WdgM\_91002]** ⌈

Name globalSupervision

a SWC.

93 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

Kind ProvidedPort Interface WdgM\_GlobalSupervision

Description This port provides the Global Supervision interface of the WdgM.

94 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

⌋ ()

To control the state-dependent behavior of SW-Cs and CDDs, the RTE provides the mechanism of mode ports. A mode manager can switch between different modes that are defined in the mode port. The SW-C / CDD that connects to the mode port

The SW-C / CDD can declare Runnables that are started or stopped by the

According to RTE Specification [\[5\]](#page-15-5) a mode port has a ModeSwitchInterface. The mode manager, here the Watchdog Manager module, is the sender and the SW-Cs

The Watchdog Manager module uses mode ports to provide two kinds of information: First, it provides the *Local Supervision Status* of each *Supervised Entity*. Therefore, the Watchdog Manager module has a mode port for each

 Second, the Watchdog Manager module provides the *Global Supervision Status* which reflects the combined *Supervision Status* of all *Supervised* 

The mode declaration group WdgM\_Mode represents the modes of the Watchdog

<span id="page-93-0"></span>The *Supervision* service does not return any service specific error codes.

The SW-C / CDD can query the current mode via the mode port.

*Entities*. Therefore, it has one additional mode port.

Manager module that will be notified to the SW-Cs / CDDs and the RTE.

**8.7.2 Ports and Port Interface for Status Reporting**

Variation --

**8.7.1.5 Error Codes**

**8.7.2.1 General Approach**

are the receivers.

**8.7.2.2 Data Types**

**[SWS\_WdgM\_00334]** ⌈

Name WdgM\_Mode

Kind ModeDeclarationGroup

Category EXPLICIT\_ORDER

Initial mode SUPERVISION\_OK

*Supervised Entity*.

can use the mode information in two ways:

RTE because of mode changes.

SUPERVISION\_OK 0

SUPERVISION\_FAILED 1

SUPERVISION\_EXPIRED 2

SUPERVISION\_STOPPED 3

SUPERVISION\_DEACTIVATED 4

The category of ModeDeclarationGroup WdgM\_Mode is EXPLICIT\_ORDER, The attribute value for the ModeDeclaration are set as following:

"SUPERVISION\_OK" = 0 "SUPERVISION\_FAILED" = 1 "SUPERVISION\_EXPIRED" = 2 "SUPERVISION\_STOPPED" = 3 "SUPERVISION\_DEACTIVATED" = 4

The onTransitionValue is defined as 255

⌋ ()

Description This type shall be used for variables that represent the current status of supervision for

95 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

On transition value 255

Modes

Description

**[SWS\_WdgM\_00359]** ⌈

Kind Type

from uint8

Derived

Range

Name WdgM\_LocalStatusType

individual Supervised Entities.

WDGM\_LOCAL\_STATUS\_OK 0

WDGM\_LOCAL\_STATUS\_FAILED 1

WDGM\_LOCAL\_STATUS\_EXPIRED 2

AUTOSAR CP Release 4.3.1

The supervision of this Supervised Entity has not shown any failures.

The supervision of this Supervised Entity has failed but can still be "healed". I.e., if the Supervised Entity returns to a normal behavior, its supervision state will also return to WDGM\_LOCAL\_STATUS\_OK.

Furthermore, the number of times that the supervision has failed has not yet exceeded a configurable limit. When this limit has been exceeded the state will change to WDGM\_LOCAL\_STATUS\_EXPIRED.

The supervision of this Supervised Entity has failed permanently. This

state cannot be left.

WDGM\_LOCAL\_STATUS\_DEACTIVATED 4

⌋ ()

Description This type shall be used for variables that represent the global supervision status of the

Variation --

**[SWS\_WdgM\_00360]** ⌈

Kind Type

from uint8

Derived

Range

Variation --

**[SWS\_WdgM\_00358]** ⌈

Kind Type

from uint8

Derived

Name WdgM\_ModeType

Manager.

Name WdgM\_GlobalStatusType

Watchdog Manager module.

WDGM\_GLOBAL\_STATUS\_OK 0

WDGM\_GLOBAL\_STATUS\_FAILED 1

WDGM\_GLOBAL\_STATUS\_EXPIRED 2

WDGM\_GLOBAL\_STATUS\_STOPPED 3

WDGM\_GLOBAL\_STATUS\_DEACTIVATED 4

96 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

Range 0-<Number of The actual upper limit depends on the number of configured

Description This type distinguishes the different modes that were configured for the Watchdog

⌋ ()

AUTOSAR CP Release 4.3.1

The supervision of this Supervised

Supervision did not show any

Supervision has failed but is still within the limit of allowed failures.

Supervision has failed, the allowed limit of failures has been exceeded, but the Watchdog Driver has not yet been instructed to stop triggering.

Supervision has failed, the allowed limit of failures has been exceeded, and the Watchdog Driver has been instructed to stop triggering. A watchdog reset is about to happen.

WdgM is not initialized and therefore will not manage the watchdogs.

failures.

Entity is temporarily disabled.

97 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

⌋ (SRS\_ModeMgm\_09160, SRS\_ModeMgm\_09225, SRS\_ModeMgm\_09162)

The reason for defining two different interfaces is the way these interfaces are used. For the WdgM\_GlobalMode interfaces the Watchdog Manager module provides only one single port with that interface. By contrast, for the WdgM\_LocalMode interface the Watchdog Manager module provides as many ports as there are *Supervised Entities*. In order to access these ports efficiently, the Indirect Port API of the RTE can be used. This API provides a list of all ports that have the same interface, e.g.:

Modes> modes for Watchdog Manager.

Kind ProvidedPort Interface WdgM\_LocalMode

WdgMSupervisedEntityId.SHORT-NAME)}

that is combined from all individual *Supervised Entities*.

⌋ ()

There are two different interfaces to indicate changes in the Supervision Status to

The interface WdgM\_LocalMode is used to signal the *Local Supervision Status* of a

Variation SupervisedEntityName = {ecuc(WdgM/WdgMGeneral/WdgMSupervisedEntity/

⌋ ()

The interface WdgM\_GlobalMode is used to signal the *Global Supervision Status*

Kind ProvidedPort Interface WdgM\_GlobalMode

Variation --

**8.7.2.3 Port Interfaces**

single *Supervised Entity*.

**[SWS\_WdgM\_00149]** ⌈

**[SWS\_WdgM\_00150]** ⌈

Description --

Variation --

Name globalmode

Description --

interested SW-Cs / CDDs and the RTE.

Name mode\_{SupervisedEntityName}

98 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

\* Called within WdgM. Reports the status/mode of the SE

ph[se].Switch\_currentMode(RTE\_MODE\_WdgM\_Mode\_SUPERVISION\_OK);

To avoid that the mode port for the *Global Supervision Status* shows up in this list, this port uses a different interface, i.e. WdgM\_GlobalMode instead of

[Figure 15](#page-98-0) shows how AUTOSAR Software components (single or multiple instances) are connected via mode and service ports to the Watchdog Manager module. On the left side, there are two instances (swc1 and swc2) of component SWC Type A and one instance (swc3) of component SWC Type B. Each component is connected to the mode ports that correspond to its own *Supervised Entities*. In addition swc3 is connected to the global mode port and can therefore react to changes in the

Rte\_Ports\_WdgM\_LocalMode\_P();

void WdgM\_NotifyOKToSE(WdgM\_SupervisedEntityIdType se)

\* to SW-Cs / CDDs through Rte

Rte\_PortHandle\_WdgM\_LocalMode\_P ph =

combined supervision status of all *Supervised Entities*.

/\*\*

\*/

{

}

WdgM\_LocalMode.

**8.7.2.4 Mode Ports**

:WdgM

alive000

mode000

alive001

mode001

alive002

mode002

alive003

mode003

alive004

mode004

globalMode

99 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

WdM\_LocalMode

WdgM\_GlobalMode

<span id="page-98-0"></span>**Figure 15: Example of SW-Cs connected to the Watchdog Manager via service ports and mode ports**

**[SWS\_WdgM\_00148]**⌈ The Watchdog Manager module shall provide a single mode port for reporting the *Local Supervision Status* of each *Supervised Entity* that is

To be able to match a Supervision port with its corresponding mode port for Status Reporting, a naming convention is necessary.⌋ (SRS\_ModeMgm\_09160,

The Watchdog Manager provides mode ports for reporting the Supervision Status of

WdgM\_LocalSupervision

WdM\_LocalMode

WdgM\_LocalSupervision

WdM\_LocalMode

WdgM\_LocalSupervision

WdM\_LocalMode

WdgM\_LocalSupervision

WdM\_LocalMode

WdgM\_LocalSupervision

swc1 :SWC Type A

swc2 :SWC Type A

swc3 :SWC Type B

configured.

SRS\_ModeMgm\_09225)

each *Supervised Entity*:

**[SWS\_WdgM\_00149]** ⌈

se1

se2

se1

se1Mode se2

se2Mode

ecuMode

seMode

se

This results in one mode port per *Supervised Entity*.

se1Mode

se2Mode

100 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

Name mode\_{SupervisedEntityName}

Description --

*Supervision Status*:

**[SWS\_WdgM\_00150]** ⌈

Description --

Variation --

Name globalmode

Kind ProvidedPort Interface WdgM\_LocalMode

WdgMSupervisedEntityId.SHORT-NAME)}

Variation SupervisedEntityName = {ecuc(WdgM/WdgMGeneral/WdgMSupervisedEntity/

⌋ ()

<span id="page-99-0"></span>**[SWS\_WdgM\_00197]**⌈ When the *Local Supervision Status* of a single *Supervised Entity* changes, the Watchdog Manager module shall report that change via the

The Watchdog Manager module provides one mode port for reporting the *Global* 

⌋ (SRS\_ModeMgm\_09160, SRS\_ModeMgm\_09225, SRS\_ModeMgm\_09162)

<span id="page-99-1"></span>**[SWS\_WdgM\_00198]**⌈ When the *Global Supervision Status* changes, the Watchdog

**[SWS\_WdgM\_00199]**⌈ After computing the *Global Supervision Status* from all *Local Supervision Status*, the Watchdog Manager module shall report any change in the

The resulting behavior is that first all changes in *Local Supervision Status* are reported. Afterwards the *Global Supervision Status* is reported only once and only if it

For instance, if in one supervision cycle SE1 goes from WDGM\_LOCAL\_STATUS\_OK to WDGM\_LOCAL\_STATUS\_FAILED, WDGM\_LOCAL\_STATUS\_FAILED is reported on the local mode port for SE1. In the same supervision cycle SE2 goes from WDGM\_LOCAL\_STATUS\_OK to WDGM\_LOCAL\_STATUS\_EXPIRED directly, WDGM\_LOCAL\_STATUS\_EXPIRED is reported on the local mode port for SE2. The resulting *Global Supervision Status* in this supervision cycle changes from WDGM\_GLOBAL\_STATUS\_OK to WDGM\_GLOBAL\_STATUS\_EXPIRED and only WDGM\_GLOBAL\_STATUS\_EXPIRED is reported on the global mode port. In that

mode port for that *Supervised Entity* immediately after it has been recognized.⌋ ()

Kind ProvidedPort Interface WdgM\_GlobalMode

Manager module shall report that change via the global mode port.⌋ ()

resulting *Global Supervision Status* only once.⌋ ()

changed due to the individual changes.

example WDGM\_GLOBAL\_STATUS\_FAILED is not reported on the global mode port, because it was only an intermediate state while evaluating a subset of

*Supervised Entities*.

101 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

After the initialization of the OS the EcuM should

WdgIf\_SetMode(Std\_ReturnType, uint8, WdgIf\_ModeType)

initialize the Watchdog Manager.

102 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

This chapter shows the interactions between the Watchdog Manager and other BSW

The diagram shows the initialization of the Watchdog Manager module. The initialization should be done at a late phase of ECU initialization after the initialization

:EcuM :WdgM :WdgIf

WdgM\_ConfigType\*) WdgM\_SetMode(Std\_ReturnType,

WdgM\_ModeType)

<span id="page-101-2"></span>**Figure 16: Initialization of the Watchdog Manager module**

<span id="page-101-0"></span>**9 Sequence Diagrams**

**9.1 Initialization**

of the OS.

<span id="page-101-1"></span>modules as well as supervised entities.

WdgM\_Init(const

103 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

Within this chapter, you find a brief introduction of terms, which are used to differentiate type of configuration parameters. In the subchapter you find concrete

For details refer to the chapter 10.1 "Introduction to configuration specification" in

**[SWS\_WdgM\_00025]**⌈ The parameters of the Watchdog Manager module that shall minimally be configurable at system generation and / or system compile time (precompile) shall be located in the module's configuration header file

**[SWS\_WdgM\_00029]**⌈ The parameters of the Watchdog Manager module that shall be configurable at post-build time shall be located in an external data structure of type WdgM\_ConfigType. The type declaration shall be located in the file

**[SWS\_WdgM\_00104]**⌈ The precompile options shall be used for code implementations that are not directly generated out of code generators. Therefore the precompile options support the optimization of re-used sourcecode-file of the Watchdog Manager module according to settings of static configuration. They should be located at the module's configuration header file

specification issue for parameters in Watchdog Manager context.

<span id="page-102-0"></span>**10 Configuration Specification**

<span id="page-102-1"></span>**10.1Parameter Differentiation**

**10.1.1 Static Configuration Parameters**

**10.1.2 Runtime Configuration Parameters**

<span id="page-102-5"></span>WdgM\_Cfg.h⌋ (SRS\_BSW\_00345, SRS\_BSW\_00171)

**10.2Containers and Configuration Parameters**

The following variants are supported by Watchdog Manager module:

<span id="page-102-3"></span>WdgM\_Cfg.h.⌋ (SRS\_BSW\_00345)

<span id="page-102-2"></span>*SWS\_BSWGeneral.*

<span id="page-102-4"></span>WdgM.h.⌋ ()

**10.1.3 Precompile Options**

WdgMGeneral : EcucParamConfContainerDef

WdgMConfigSet : EcucParamConfContainerDef

104 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

state WDGM\_GLOBAL\_STATUS\_STOPPED.

true: A notification to DEM is sent if the Watchdog Manager reaches the

<span id="page-103-0"></span>**10.2.1 Variants**

**10.2.2 WdgM**

*Included Containers* 

<span id="page-103-1"></span>For details refer to the chapter 10.1.2 "Variants" in *SWS\_BSWGeneral.*

*Module Description* Configuration of the WdgM (Watchdog Manager) module.

WdgM.

WdgMConfigSet 1 This container describes one of multiple configuration sets of

WdgMGeneral 1 Container defines all general configuration parameters of the Watchdog Manager.

+container

**Figure 17: Configuration Module WdgM**

*Description* Container defines all general configuration parameters of the Watchdog

+container

*Supported Config Variants* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

*SWS Item* **ECUC\_WdgM\_00001 :** 

*Container Name Multiplicity Scope / Dependency* 

*Module Name WdgM*

*Post-Build Variant Support* true

WdgM :EcucModuleDef

upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-103-3"></span><span id="page-103-2"></span>**10.2.3 WdgMGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*SWS Item* **ECUC\_WdgM\_00300 :** 

*SWS Item* **ECUC\_WdgM\_00338 :** 

Manager.

*Name* WdgMDemStoppedSupervisionReport

*Description* Parameter to enable/disable the error reporting to DEM.

false: The notification is disabled.

*Container Name* WdgMGeneral

*Parent Container* WdgMGeneral

105 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_WdgM\_00301 :**  *Name* WdgMDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_WdgM\_00339 :**  *Name* WdgMImmediateReset

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_WdgM\_00340 :**  *Name* WdgMOffModeEnabled

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-104-0"></span>*Link time* -- *Post-build time* --

alive-supervision failure.

*Value Configuration Class Pre-compile time* X All Variants

watchdog driver.

*Value Configuration Class Pre-compile time* X All Variants

true: Immediate reset is enabled false: Immediate reset is disabled

<span id="page-104-2"></span>*Link time* -- *Post-build time* --

*Description* This parameter enables/disables the selection of the "OffMode" of the

true: "OffMode" selection is allowed false: "OffMode" selection is disallowed

*Link time* -- *Post-build time* --

*Description* This parameter enables/disablse the immediate reset feature in case of

<span id="page-104-1"></span>*Link time* -- *Post-build time* --

*Description* Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* WdgMGeneral

*Scope / Dependency* scope: local

*Parent Container* WdgMGeneral

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* WdgMGeneral

106 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

*SWS Item* **ECUC\_WdgM\_00302 :**  *Name* WdgMVersionInfoApi *Parent Container* WdgMGeneral

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Included Containers* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

WdgMSupervisedEntity 0..65535

WdgMWatchdog 0..255

segments.

true: API is enabled false: API is disabled

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Description* Preprocessor switch to enable/disable the existence of the API

*Link time* -- *Post-build time* --

Manager.

Watchdog Manager.

WdgM\_GetVersionInfo. Shall be used to remove unneeded code

This container collects all common (mode-independent) parameters of a Supervised Entity to be supervised by the

This container collects all common (mode-independent) parameters of a Watchdog to be triggered by the Watchdog

WdgMVersionInfoApi : EcucBooleanParamDef

defaultValue = false

WdgMDevErrorDetect : EcucBooleanParamDef

defaultValue = false

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

**Figure 18: Configuration Container WdgMGeneral**

+subContainer

WdgMImmediateReset : EcucBooleanParamDef

WdgMOffModeEnabled : EcucBooleanParamDef

WdgMSupervisedEntity : EcucParamConfContainerDef

> upperMultiplicity = 65535 lowerMultiplicity = 0

WdgMWatchdog : EcucParamConfContainerDef

> upperMultiplicity = 255 lowerMultiplicity = 0

WdgMDemStoppedSupervisionReport : EcucBooleanParamDef

107 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

*Description* This container collects all common (mode-independent) parameters of a

<span id="page-106-3"></span><span id="page-106-2"></span>Supervised Entity to be supervised by the Watchdog Manager.

WdgMGeneral : EcucParamConfContainerDef

<span id="page-106-1"></span><span id="page-106-0"></span>**10.2.4 WdgMSupervisedEntity**

*Configuration Parameters* 

*SWS Item* **ECUC\_WdgM\_00303 :**  *Container Name* WdgMSupervisedEntity

*SWS Item* **ECUC\_WdgM\_00304 :**  *Name* WdgMSupervisedEntityId *Parent Container* WdgMSupervisedEntity

*Description* This parameter shall contain the unique identifier of the supervised entity.

*Description* Denotes in which "EcucPartition" the supervised entity is executed. When

*Pre-compile time* X All Variants

the partition is stopped, the supervised entity shall be de-activated in the

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

WdgM to avoid an ECU reset.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This is the reference to the initial Checkpoint for this Supervised Entity.

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ WdgMCheckpoint ]

*Type* Symbolic name reference to [ WdgMCheckpoint ]

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 1..65535

*Scope / Dependency* scope: local

*Multiplicity* 1..65535

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Class* 

*Post-Build Variant Value* false

*SWS Item* **ECUC\_WdgM\_00343 :** 

*Parent Container* WdgMSupervisedEntity

*SWS Item* **ECUC\_WdgM\_00344 :** 

*Parent Container* WdgMSupervisedEntity

*Name* WdgMInternallCheckpointFinalRef

*Name* WdgMInternalCheckpointInitialRef

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Class* 

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_WdgM\_00360 :**  *Name* WdgMEcucPartitionRef *Parent Container* WdgMSupervisedEntity

*Type* Reference to [ EcucPartition ]

108 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Link time* --

*Pre-compile time* X All Variants

*Description* This is the reference to the final Checkpoint(s) for this Supervised Entity.

109 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

<span id="page-108-0"></span>*Post-build time* --

*Description* Optional reference to an OS Application. Beware, the Watchdog Manager

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* OS counter used by Watchdog Manager to perform the deadline supervision of the Supervised Entity.

> *Link time* -- *Post-build time* --

> *Link time* -- *Post-build time* --

WdgMCheckpoint 1..65535 This container collects all Checkpoints of this Supervised

WdgMInternalTransition 0..65535 This container defines the graph of Internal Transitions within this Supervised Entity.

Entity. Each Supervised Entity has at least one Checkpoint.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

corresponding Supervised Entity reaches WDGM\_LOCAL\_STATUS\_FAILED.

module will trigger a partition restart of this OS Application when the

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* 

*Included Containers* 

*SWS Item* **ECUC\_WdgM\_00361 :**  *Name* WdgMOSCounter *Parent Container* WdgMSupervisedEntity

*Type* Reference to [ OsCounter ]

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Class* 

*Class* 

*SWS Item* **ECUC\_WdgM\_00346 :**  *Name* WdgMOsApplicationRef *Parent Container* WdgMSupervisedEntity

*Type* Reference to [ OsApplication ]

WdgMCheckpoint : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+subContainer +parameter

OsApplication : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0 *(from OS)*

EcucPartition : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* *(from EcucPartition)*

OsCounter : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* *(from OS)*

110 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

WdgMSupervisedEntity : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

WdgMSupervisedEntityId : EcucIntegerParamDef symbolicNameValue = true max = 65535 min = 0

WdgMInternalCheckpointInitialRef : EcucSymbolicNameReferenceDef lowerMultiplicity = 1 upperMultiplicity = 65535 WdgMInternallCheckpointFinalRef : EcucSymbolicNameReferenceDef lowerMultiplicity = 1 upperMultiplicity = 65535 WdgMInternalTransition : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

+reference +destination

+reference +destination

WdgMOsApplicationRef : EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference +destination

+subContainer

<span id="page-109-1"></span><span id="page-109-0"></span>**10.2.5 WdgMCheckpoint**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_WdgM\_00305 :**  *Container Name* WdgMCheckpoint

*SWS Item* **ECUC\_WdgM\_00306 :**  *Name* WdgMCheckpointId *Parent Container* WdgMCheckpoint

+parameter

WdgMEcucPartitionRef : EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference +destination

WdgMOSCounter : EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+destination +reference

**Figure 19: Configuration Container WdgMSupervisedEntity**

*Description* This container collects all Checkpoints of this Supervised Entity. Each Supervised Entity has at least one Checkpoint.

*Description* This parameter shall contain the unique identifier of Checkpoint.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

AUTOSAR CP Release 4.3.1

WdgMCheckpointId : EcucIntegerParamDef symbolicNameValue = true max = 65535 min = 0

WdgMCheckpointId : EcucIntegerParamDef

max = 65535 min = 0

+parameter

**Figure 20: Configuration Container WdgMCheckpoint**

*Description* This container defines the graph of Internal Transitions within this

within this Supervised Entity.

*Link time* -- *Post-build time* --

*Description* This is the reference to the destination Checkpoint of a Internal Transition

Supervised Entity.

*Type* Symbolic name reference to [ WdgMCheckpoint ]

*Value Configuration Class Pre-compile time* X All Variants

symbolicNameValue = true

111 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

*Description* This is the reference to the source Checkpoint of a Internal Transition

within this Supervised Entity.

*Link time* --

*Type* Symbolic name reference to [ WdgMCheckpoint ]

*Value Configuration Class Pre-compile time* X All Variants

*No Included Containers* 

WdgMCheckpoint : EcucParamConfContainerDef

> upperMultiplicity = 65535 lowerMultiplicity = 1

<span id="page-110-1"></span><span id="page-110-0"></span>**10.2.6 WdgMInternalTransition**

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Post-Build Variant Value* false

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_WdgM\_00345 :**  *Container Name* WdgMInternalTransition

*SWS Item* **ECUC\_WdgM\_00351 :** 

*Parent Container* WdgMInternalTransition

*SWS Item* **ECUC\_WdgM\_00350 :** 

*Parent Container* WdgMInternalTransition

*Name* WdgMInternalTransitionSourceRef

*Name* WdgMInternalTransitionDestRef

+destination

+destination

112 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

referenced container WdgIfDevice, the parameter WdgIfDeviceIndex

contains the Index parameter that WdgM has to use for WdgIf\_SetTriggerCondition calls for that watchdog instance.

*Post-build time* --

WdgMInternalTransitionSourceRef : EcucSymbolicNameReferenceDef

WdgMInternalTransitionDestRef : EcucSymbolicNameReferenceDef

<span id="page-111-1"></span>**Figure 21: Configuration Container WdgMInternalTransition**

*Description* This container collects all common (mode-independent) parameters of a

*Description* This parameter shall contain the name of the watchdog instance.

*Link time* -- *Post-build time* --

*Description* Reference to one device container of Watchdog Interface. In the

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ WdgIfDevice ]

<span id="page-111-2"></span>Watchdog to be triggered by the Watchdog Manager.

+reference

+reference

*Scope / Dependency* scope: local

*No Included Containers* 

WdgMInternalTransition : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

<span id="page-111-0"></span>**10.2.7 WdgMWatchdog**

*Configuration Parameters*

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* false

*SWS Item* **ECUC\_WdgM\_00347 :**  *Container Name* WdgMWatchdog

*SWS Item* **ECUC\_WdgM\_00348 :**  *Name* WdgMWatchdogName *Parent Container* WdgMWatchdog

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Parent Container* WdgMWatchdog

*SWS Item* **ECUC\_WdgM\_00349 :**  *Name* WdgMWatchdogDeviceRef AUTOSAR CP Release 4.3.1

WdgMCheckpoint : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

113 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

<span id="page-112-2"></span>*Post-build time* X VARIANT-POST-BUILD

0..1 Container for the references to DemEventParameter elements which shall be invoked using the API

*Value Configuration Class Pre-compile time* X All Variants

+parameter

+reference

*Scope / Dependency* scope: local

*No Included Containers* 

WdgMWatchdog : EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

<span id="page-112-1"></span><span id="page-112-0"></span>**10.2.8 WdgMConfigSet**

*Configuration Parameters* 

*Multiplicity* 1

*Included Containers* 

s

WdgMDemEventParameterRef

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_WdgM\_00337 :**  *Container Name* WdgMConfigSet

*SWS Item* **ECUC\_WdgM\_00336 :**  *Name* WdgMInitialMode *Parent Container* WdgMConfigSet

*Type* Symbolic name reference to [ WdgMMode ]

*Container Name Multiplicity Scope / Dependency* 

*Link time* -- *Post-build time* --

> WdgMWatchdogName : EcucStringParamDef

WdgMWatchdogDeviceRef : EcucSymbolicNameReferenceDef

WdgIfDevice : EcucParamConfContainerDef

<span id="page-112-3"></span>**Figure 22: Configuration Container WdgMWatchdog**

*Description* This container describes one of multiple configuration sets of WdgM.

*Description* The mode that the Watchdog Manager is in after it has been initialized.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

upperMultiplicity = \* lowerMultiplicity = 1 *(from WdgInterface)*

+destination

AUTOSAR CP Release 4.3.1

WdgIfDeviceIndex : EcucIntegerParamDef symbolicNameValue = true

*(from WdgInterface)*

min = 0 max = 255

+parameter

Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced

be extended by vendor-specific error references.

WDGM\_E\_SET\_MODE : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 WDGM\_E\_SUPERVISION : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference +destination

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

error "Watchdog drivers' mode switch has failed" has occurred.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

error occurs. The EventId is taken from the referenced

+reference +destination

WdgMMode 1..255 The container describes one of several modes of the

**Figure 23: Configuration Container WdgMConfigSet**

WdgMMode : EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 1

+destination

WdgMInitialMode : EcucSymbolicNameReferenceDef

+reference

+subContainer

<span id="page-113-1"></span><span id="page-113-0"></span>**10.2.9 WdgMDemEventParameterRefs**

*SWS Item* **ECUC\_WdgM\_00353 :** 

*SWS Item* **ECUC\_WdgM\_00355 :**  *Name* WDGM\_E\_SET\_MODE

*Parent Container* WdgMDemEventParameterRefs

*Container Name* WdgMDemEventParameterRefs

specific error references.

*Type* Symbolic name reference to [ DemEventParameter ]

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

+subContainer

WdgMDemEventParameterRefs : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

WdgMConfigSet : EcucParamConfContainerDef

*Description* 

*Class* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

Watchdog Manager.

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can

114 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

*Description* Reference to the DemEventParameter which shall be issued when the

AUTOSAR CP Release 4.3.1

DemEventParameter : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

*(from Dem)*

*Post-build time* X VARIANT-POST-BUILD

error "Supervision has failed (Global Supervision Status has reached WDGM\_GLOBAL\_STATUS\_STOPPED) and a watchdog reset will occur"

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

<span id="page-114-2"></span>*Post-build time* X VARIANT-POST-BUILD

*Description* Reference to the DemEventParameter which shall be issued when the

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Container Name* WdgMMode

*Parent Container* WdgMMode

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Name* WdgMModeId *Parent Container* WdgMMode

*SWS Item* **ECUC\_WdgM\_00335 :** 

*SWS Item* **ECUC\_WdgM\_00329 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WdgM\_00307 :** 

*Name* WdgMExpiredSupervisionCycleTol

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

<span id="page-114-0"></span>*No Included Containers* 

**10.2.10 WdgMMode**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Class* 

*SWS Item* **ECUC\_WdgM\_00362 :**  *Name* WDGM\_E\_SUPERVISION *Parent Container* WdgMDemEventParameterRefs

has occurred.

*Type* Symbolic name reference to [ DemEventParameter ]

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* The container describes one of several modes of the Watchdog Manager.

*Description* This parameter shall be used to define a value that fixes the amount of

REACHED THE STATE EXPIRED.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

<span id="page-114-1"></span>expired supervision cycles for how long the blocking of watchdog triggering shall be postponed, AFTER THE GLOBAL SUPERVISION STATUS HAS

115 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

*Description* This parameter fixes the identifier for the mode. This identifier is for

<span id="page-114-3"></span>*Post-build time* X VARIANT-POST-BUILD

instance passed as a parameter to the WdgM\_SetMode service.

This container collects all configuration parameters of Alive-Supervision of one Checkpoint. Note that each Checkpoint may have different parameters. For example, it

may have different min and max margin.

Local Status of a Supervised Entity.

triggering of hardware watchdogs.

Deadline Supervision for a Supervised Entity.

0..65535 This container collects all configuration parameters for Logical Supervision for one external graph.

116 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-115-0"></span>*Link time* -- *Post-build time* --

*Description* This parameter defines the schedule period of the main function

*Link time* -- *Post-build time* --

WdgMDeadlineSupervision 0..65535 This container collects all configuration parameters for

WdgMLocalStatusParams 0..65535 This container collects all configuration parameters for the

WdgMTrigger 0..255 This container collects all configuration parameters for the

WdgM\_MainFunction.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

Unit: [s]

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* WdgMMode

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

n

*Range* ]0 .. INF[

*Scope / Dependency* scope: ECU

WdgMAliveSupervision 0..65535

WdgMExternalLogicalSupervisio

*SWS Item* **ECUC\_WdgM\_00330 :**  *Name* WdgMSupervisionCycle

*Type* EcucFloatParamDef

WdgMModeId :EcucIntegerParamDef

symbolicNameValue = true

upperMultiplicity = 65535 lowerMultiplicity = 0

upperMultiplicity = 65535 lowerMultiplicity = 0

WdgMAliveSupervision : EcucParamConfContainerDef

WdgMDeadlineSupervision : EcucParamConfContainerDef

WdgMTrigger : EcucParamConfContainerDef

WdgMSupervisionCycle : EcucFloatParamDef

WdgMExpiredSupervisionCycleTol : EcucIntegerParamDef

WdgMLocalStatusParams : EcucParamConfContainerDef

WdgMExternalLogicalSupervision : EcucParamConfContainerDef

upperMultiplicity = 65535 lowerMultiplicity = 0

upperMultiplicity = 65535 lowerMultiplicity = 0

lowerMultiplicity = 0 upperMultiplicity = 255

min = 0 max = 65535

min = 0 max = INF

max = 255 min = 0

<span id="page-116-0"></span>117 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**Figure 24: Configuration Container WdgMMode**

+subContainer

+parameter

+parameter

+subContainer

+subContainer

+subContainer

+subContainer

+parameter

WdgMMode : EcucParamConfContainerDef

upperMultiplicity = 255 lowerMultiplicity = 1

<span id="page-117-4"></span>This container collects all configuration parameters of Alive-Supervision of

Checkpoint within the referenced amount of defined supervision cycles

that are acceptable to be additional to the expected alive indications within

that are acceptable to be missed from the expected alive indications within

<span id="page-117-3"></span>*Post-build time* X VARIANT-POST-BUILD

<span id="page-117-2"></span>*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

<span id="page-117-1"></span>one Checkpoint. Note that each Checkpoint may have different parameters. For example, it may have different min and max margin.

*Description* This parameter contains the amount of expected alive indications of the

*Description* This parameter contains the amount of alive indications of the Checkpoint

the corresponding supervision reference cycle.

according to corresponding SE.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

118 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This parameter contains the amount of alive indications of the Checkpoint

the corresponding supervision reference cycle.

<span id="page-117-0"></span>**10.2.11 WdgMAliveSupervision**

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_WdgM\_00308 :**  *Container Name* WdgMAliveSupervision

*SWS Item* **ECUC\_WdgM\_00311 :** 

*Parent Container* WdgMAliveSupervision

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WdgM\_00313 :**  *Name* WdgMMaxMargin *Parent Container* WdgMAliveSupervision

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WdgM\_00312 :**  *Name* WdgMMinMargin *Parent Container* WdgMAliveSupervision

*Type* EcucIntegerParamDef

*Name* WdgMExpectedAliveIndications

<span id="page-118-0"></span>119 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**Figure 25: Configuration Container WdgMAliveSupervision**

WdgMExpectedAliveIndications : EcucIntegerParamDef

WdgMMinMargin : EcucIntegerParamDef

WdgMMaxMargin : EcucIntegerParamDef

WdgMSupervisionReferenceCycle : EcucIntegerParamDef

WdgMAliveSupervisionCheckpointRef : EcucSymbolicNameReferenceDef

min = 0 max = 65535

min = 0 max = 255

+parameter

+parameter

+parameter

+parameter

+reference

min = 0 max = 255

min = 1 max = 65535

*SWS Item* **ECUC\_WdgM\_00310 :** 

*Parent Container* WdgMAliveSupervision

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WdgM\_00309 :** 

*Parent Container* WdgMAliveSupervision

*Name* WdgMAliveSupervisionCheckpointRef

supervised.

*Type* Symbolic name reference to [ WdgMCheckpoint ]

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*No Included Containers* 

WdgMAliveSupervision : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*Name* WdgMSupervisionReferenceCycle

*Description* This parameter shall contain the amount of supervision cycles to be used

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Reference to Checkpoint within a Supervised Entity that shall be

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

<span id="page-118-1"></span>as reference by the alive-supervision mechanism to perform the checkup

with counted alive indications according to corresponding SE.

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

AUTOSAR CP Release 4.3.1

WdgMCheckpoint : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

120 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

*Description* This is the reference to the stop Checkpoint for Deadline Supervision.

<span id="page-119-0"></span>**10.2.12 WdgMDeadlineSupervision**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_WdgM\_00314 :**  *Container Name* WdgMDeadlineSupervision

*SWS Item* **ECUC\_WdgM\_00318 :**  *Name* WdgMDeadlineMax

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_WdgM\_00317 :**  *Name* WdgMDeadlineMin

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_WdgM\_00315 :**  *Name* WdgMDeadlineStartRef *Parent Container* WdgMDeadlineSupervision

*SWS Item* **ECUC\_WdgM\_00316 :**  *Name* WdgMDeadlineStopRef *Parent Container* WdgMDeadlineSupervision

*Parent Container* WdgMDeadlineSupervision

Unit: [s]

*Parent Container* WdgMDeadlineSupervision

Unit: [s]

*Description* This container collects all configuration parameters for Deadline Supervision for a Supervised Entity.

<span id="page-119-3"></span><span id="page-119-2"></span>considered to be met.

considered to be met.

*Type* Symbolic name reference to [ WdgMCheckpoint ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This is the reference to the start Checkpoint for Deadline Supervision.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This parameter contains the longest time span after which the deadline is

*Description* This parameter contains the shortest time span after which the deadline is

<span id="page-119-1"></span>*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

+destination

+destination

121 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Multiplicity* 1

*No Included Containers* 

WdgMDeadlineSupervision : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Type* Symbolic name reference to [ WdgMCheckpoint ]

+reference

+reference

+parameter

<span id="page-120-1"></span><span id="page-120-0"></span>**10.2.13 WdgMExternalLogicalSupervision**

*Container Name* WdgMExternalLogicalSupervision

*Name* WdgMExternalCheckpointFinalRef *Parent Container* WdgMExternalLogicalSupervision

<span id="page-120-3"></span><span id="page-120-2"></span>for one external graph.

*Type* Symbolic name reference to [ WdgMCheckpoint ]

*SWS Item* **ECUC\_WdgM\_00319 :** 

*SWS Item* **ECUC\_WdgM\_00324 :** 

*Configuration Parameters* 

*Multiplicity* 1..65535

*Scope / Dependency* scope: local

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

+parameter

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Post-build time* X VARIANT-POST-BUILD

WdgMDeadlineStartRef : EcucSymbolicNameReferenceDef

WdgMDeadlineStopRef : EcucSymbolicNameReferenceDef

WdgMDeadlineMin : EcucFloatParamDef

WdgMDeadlineMax : EcucFloatParamDef

**Figure 26: Configuration Container WdgMDeadlineSupervision**

*Description* This container collects all configuration parameters for Logical Supervision

*Description* This is the reference to the final Checkpoint(s) for this External Graph.

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

min = 0 max = INF

min = 0 max = INF AUTOSAR CP Release 4.3.1

WdgMCheckpoint : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

122 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

*Description* This container collects the Checkpoints for an External Transition across

Supervised Entities.

*SWS Item* **ECUC\_WdgM\_00323 :** 

*Multiplicity* 1..65535

*Scope / Dependency* scope: local

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Included Containers* 

WdgMExternalLogicalSupervision : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

*Class* 

*Name* WdgMExternalCheckpointInitialRef *Parent Container* WdgMExternalLogicalSupervision

*Container Name Multiplicity Scope / Dependency* 

+reference

+subContainer

+reference

<span id="page-121-0"></span>**10.2.14 WdgMExternalTransition**

*Configuration Parameters* 

*SWS Item* **ECUC\_WdgM\_00320 :**  *Container Name* WdgMExternalTransition

*SWS Item* **ECUC\_WdgM\_00322 :** 

*Parent Container* WdgMExternalTransition

*Name* WdgMExternalTransitionDestRef

*Type* Symbolic name reference to [ WdgMCheckpoint ]

*Description* This is the reference to the initial Checkpoint(s) for this External Graph.

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

WdgMExternalTransition 0..65535 This container collects the Checkpoints for an External

WdgMExternalTransition : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

> lowerMultiplicity = 1 upperMultiplicity = 65535

lowerMultiplicity = 1 upperMultiplicity = 65535

WdgMExternalCheckpointInitialRef : EcucSymbolicNameReferenceDef

WdgMExternalCheckpointFinalRef : EcucSymbolicNameReferenceDef

<span id="page-121-1"></span>**Figure 27: Configuration Container WdgMExternalLogicalSupervision**

<span id="page-121-2"></span>*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

Transition across Supervised Entities.

AUTOSAR CP Release 4.3.1

WdgMCheckpoint : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

+destination

123 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

WdgIf\_SetTriggerCondition for this watchdog.

*Description* This is the reference to the destination Checkpoint of an External

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This is the reference to the source Checkpoint of an External Transition.

WdgMExternalTransitionSourceRef : EcucSymbolicNameReferenceDef

WdgMExternalTransitionDestRef : EcucSymbolicNameReferenceDef

**Figure 28: Configuration Container WdgMExternalTransition**

*Description* This container collects all configuration parameters for the triggering of

<span id="page-122-3"></span><span id="page-122-2"></span>hardware watchdogs.

*Description* This parameter shall contain the value that is passed to

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

Transition.

*Type* Symbolic name reference to [ WdgMCheckpoint ]

*Type* Symbolic name reference to [ WdgMCheckpoint ]

+reference

+reference

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

WdgMExternalTransition : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

<span id="page-122-1"></span><span id="page-122-0"></span>**10.2.15 WdgMTrigger**

*Configuration Parameters* 

*Multiplicity* 1

*SWS Item* **ECUC\_WdgM\_00331 :** 

*SWS Item* **ECUC\_WdgM\_00333 :**  *Name* WdgMTriggerConditionValue

*Container Name* WdgMTrigger

*Parent Container* WdgMTrigger

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_WdgM\_00321 :** 

*Parent Container* WdgMExternalTransition

*Name* WdgMExternalTransitionSourceRef

AUTOSAR CP Release 4.3.1

WdgMCheckpoint : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

+destination

124 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

*Type* EcucIntegerParamDef

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

> <span id="page-123-0"></span>watchdog in this Watchdog Manager mode. Implementation Type: WdgIf\_ModeType

WDGIF\_OFF\_MODE -- WDGIF\_SLOW\_MODE --

*Link time* --

*Description* This parameter is a reference to the configured watchdog.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This parameter contains the watchdog mode that shall be used for the referenced

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*Parent Container* WdgMTrigger

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope /* 

*Configuration* 

*Dependency* 

*Value* 

*Class* 

*SWS Item* **ECUC\_WdgM\_00332 :**  *Name* WdgMWatchdogMode

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_WdgM\_00334 :**  *Name* WdgMTriggerWatchdogRef

*Type* Reference to [ WdgMWatchdog ]

*Parent Container* WdgMTrigger

*Scope / Dependency* scope: local

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Range* WDGIF\_FAST\_MODE --

*Default value* -- *Post-Build Variant Value* true

+literal

+literal

+literal

+parameter

125 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

*Description* This is the reference to the Supervised Entity for which the Local Status

WdgMWatchdog : EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

+destination

**Figure 29: Configuration Container WdgMTrigger**

*Description* This container collects all configuration parameters for the Local Status of

*Description* This parameter shall contain the acceptable amount of reference cycles

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

parameters are specified.

with incorrect/failed alive supervisions for this Supervised Entity.

*Post-build time* X VARIANT-POST-BUILD

<span id="page-124-3"></span><span id="page-124-2"></span>a Supervised Entity.

*Name* WdgMFailedAliveSupervisionRefCycleTol

WdgMTriggerWatchdogRef : EcucSymbolicNameReferenceDef

WdgMTriggerConditionValue : EcucIntegerParamDef

WdgMWatchdogMode : EcucEnumerationParamDef

min = 1 max = 65535

+parameter

+parameter

+reference

<span id="page-124-1"></span><span id="page-124-0"></span>**10.2.16 WdgMLocalStatusParams**

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_WdgM\_00325 :**  *Container Name* WdgMLocalStatusParams

*SWS Item* **ECUC\_WdgM\_00327 :** 

*Parent Container* WdgMLocalStatusParams

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WdgM\_00326 :** 

*Parent Container* WdgMLocalStatusParams

*Name* WdgMLocalStatusSupervisedEntityRef

WdgMTrigger : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 255

AUTOSAR CP Release 4.3.1

WDGIF\_FAST\_MODE : EcucEnumerationLiteralDef

WDGIF\_OFF\_MODE : EcucEnumerationLiteralDef

WDGIF\_SLOW\_MODE : EcucEnumerationLiteralDef

WdgMWatchdogName : EcucStringParamDef symbolicNameValue = true

126 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

*Multiplicity* 1

*No Included Containers* 

WdgMLocalStatusParams : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-125-0"></span>**10.3Published Information**

*Type* Symbolic name reference to [ WdgMSupervisedEntity ]

min = 0 max = 255

+parameter

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Post-build time* X VARIANT-POST-BUILD

WdgMFailedAliveSupervisionRefCycleTol : EcucIntegerParamDef

<span id="page-125-1"></span>**Figure 30: Configuration Container WdgMLocalStatusParams**

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

WdgMLocalStatusSupervisedEntityRef : EcucSymbolicNameReferenceDef +reference +destination

AUTOSAR CP Release 4.3.1

WdgMSupervisedEntity : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

127 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

Note that f(EAI, SRC) has a constant value and can be preliminary computed if EAI

<span id="page-126-0"></span>**11 Annex A: Example Implementation of Alive Supervision** 

For the *Alive Supervision*, an algorithm to detect mismatching timing constraints of the *Checkpoints* is provided in order to clearly define the parameters needed for the

Doing this with incremental *alive counters* for the *Checkpoints* brings up a representation of aliveness by a counted number of *alive indications* in relationship

A) The *alive indications* of a *Checkpoint* are expected to occur at least one time within one *supervision cycle*. The number of *alive indications (AI)* within one

B) The *alive indication* of a *Checkpoint* is expected to occur less often than the *supervision cycle*. The number of *supervision cycles (SC)* between two *alive* 

We also need the parameter WdgMExpectedAliveIndications [\[ECUC\\_WdgM\\_00311\]](#page-117-1) (EAI) which represents the expected amount of *alive indications* of the *Checkpoint* within the referenced amount of *supervision cycles* also called *supervision reference cycle* [\[ECUC\\_WdgM\\_00310\]](#page-118-1) (SRC). The value of this parameter should have been determined during the design phase and defined by

To avoid the detection of too many supervision errors for the *Checkpoints*, there are parameters WdgMMinMargin [\[ECUC\\_WdgM\\_00312\]](#page-117-2) and WdgMMaxMargin

WdgMMinMargin represents the allowed number of missing executions of the

WdgMMaxMargin represents the allowed number of additional executions of the

With this approach, it must be possible to deal with two different scenarios:

To cope with these two scenarios, it is necessary to count both AI and SC.

[\[ECUC\\_WdgM\\_00313\]](#page-117-3) to define tolerances on the timing constraints.

(n (AI) – n (SC) + f(EAI, SRC) <= WdgMMaxMargin ) and

(n (AI) – n (SC) + f(EAI, SRC) >= - WdgMMinMargin ),

**Algorithm**

with the *Alive Supervision* period.

*indications (AI)* has to be counted.

Therefore the algorithm becomes:

where the function f is defined as

f(EAI, SRC) = SRC - EAI .

and SRC are constant.

*supervision cycle (SC)* shall be counted.

*Alive Supervision*.

configuration.

*Checkpoint*.

*Checkpoint*.

128 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

The *alive indications* (AI) of a *Checkpoint* are expected to occur at least one time

Example: 2 alive indications are expected in one supervision cycle which represents

When SC occurs, the number of supervision cycles is incremented (n (SC) = 1) and the regularly checkup is performed during each supervision cycle (supervision

After performing the check, the current numbers of alive indications and supervision

For our examples, Max and Min margins are set to 0 for more simplicity, so the

This brings the compare algorithm to a negative result if not enough alive indications occurred before the supervision cycle. If the number of alive indications fits exactly to the expected number the result is 0. If more alive indications have occurred, the

The result of the algorithm represents exactly the number of "extra" alive indications

the supervision reference cycle then the value of f(EAI, SRC) is:

reference cycle = 1 supervision cycle) with the algorithm.

<span id="page-127-0"></span>**11.1Scenario A**

within one *supervision cycle*.

f(EAI, SRC) = 1 - 2 = -1

cycles are reset.

algorithm used is

n (AI) – n (SC) + f(EAI, SRC) = 0.

within the last supervision cycle.

number is bigger than 0.

129 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

reset of the *alive counter* and *supervision counter* after this compare-operation.

**Figure 31: Alive-supervision algorithm – Scenario A**

cycle 1

cycle 2

cycle 3

cycle 4

n(AI) - n (SC) + f(EAI) = 2 - 1 - 1 = 0

continuous alivness t

missing Alive Indication for SE (A)

n(AI) - n(SC) + f(EAI) = 2 - 1 - 1 = 0

n(AI) - n(SC) + f(EAI) = 1 - 1 - 1 = -1

n(AI) - n(SC) + f(EAI) = 3 - 1 - 1 = 1

SC 1 SC 2 SC 3

CYCLE 1 : CYCLE 2 : CYCLE 3 : CYCLE 4 :

reset alive counter and supervision counter

The *supervision cycle* is expected more often than the *alive indication*. In this case, we have to count the *supervision cycles*, which have occurred, until the *alive counter* is incremented again. The check of aliveness should be performed during each

The *alive indication* must occur at least within a predefined number of *supervision* 

Example: one *alive indication* is expected within 2 *supervision cycles* (*supervision* 

The *alive counter* has to be incremented by 1 with every *alive indication*. Aliveness should be evaluated in the *supervision cycle* corresponding to the *supervision reference cycle*. The compare-conditions of the algorithm remain in the same manner, but the detected incrementation of the *alive counter* should also invoke a

*supervision reference cycle* and the same algorithm should be used:

*cycles* which represent the *supervision reference cycle*.

**scenario A : one or several alive indications within one** 

t (WdgM\_MainFunction ) T (SC) Alive Indications for SE (A)

<span id="page-128-0"></span>**11.2Scenario B**

<span id="page-128-1"></span>supervision cycle ;

**supervision cycle**

5 n (AI)

n (SC)

n

perform check of alive counter (reference cycle )

n () : counted number of AI : alive indications SC : supervision cycle

f(EAI) : -expected n(AI) + 1 = -1

MinMargin = MaxMargin = 0

supervision reference cycle = 1 SC

in this example : expected n(AI) = 2 ; 2 expected alive indications within one

= - 1

1 3

2 4

n (AI) – n (SC) + f(EAI, SRC) = 0

f(EAI, SRC) = 2 – 1 = +1

*reference cycle* = 2 *supervision cycles*):

AUTOSAR CP Release 4.3.1

t

t

o.k. o.k.

**...**

SC 4

corrupted aliveness recovering aliveness corrupted

**not o.k.**

**not o.k.**

130 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

**Figure 32: Alive Supervision algorithm – Scenario B**

CYCLE 3 : n(AI) - n (SC) + f(EAI) =1 - 2 + 1 = 0 cycle 3 cycle 3

CYCLE 5 : n(AI) - n (SC) + f(EAI) =0 - 2 + 1 = -1

cycle 5 cycle 5

CYCLE 7 : n(AI) - n (SC) + f(EAI) = 0 - 1 + 1 = 0

cycle 7 cycle 7

n(AI) - n (SC) + f(EAI) =1 - 2 + 1 = 0 cycle 1 cycle 1

continuous aliveness corrupted aliveness

CYCLE 1 :

missing Alive Indication for SE(B)

reset supervision counter (caused by detected corruption ) and alive counter

t (WdgM\_MainFunction\_ AliveSupervision)

n

n () : counted number of AI : alive indication SC : supervision cycle f(EAI) :expected n(SC)

supervision reference cycle = 2 SC

MinMargin = MaxMargin = 0

in this example : expected n(SC) = 2 ;

- 1 = 1

<span id="page-129-0"></span>max. 2 expected supervision cycles, before AI must occur ;

perform check of alive counter (reference cycle)

T (SC) Alive Indications for SE(B)

**scenario B : alive indication period longer than one supervision cycle**

reset supervision counter (caused by Alive indication ) and alive counter

n(AI) n (SC)

SC 1 SC 2

AUTOSAR CP Release 4.3.1

t

t

**...**

o.k.

o.k.

o.k.

aliveness continuous aliveness t

recovering

SC 3 SC 4 SC 5 SC 6 SC 7

**not o.k.**

131 of 131 Document ID 080: AUTOSAR\_SWS\_WatchdogManager - AUTOSAR confidential -

<span id="page-130-0"></span>**12 Not applicable requirements**

SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00172)

**[SWS\_WdgM\_00345]**⌈ These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00300, SRS\_BSW\_00304, SRS\_BSW\_00306, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00312, SRS\_BSW\_00314, SRS\_BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_00328, SRS\_BSW\_00333, SRS\_BSW\_00334, SRS\_BSW\_00335, SRS\_BSW\_00422, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00344, SRS\_BSW\_00347, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00440, SRS\_BSW\_00371, SRS\_BSW\_00375, SRS\_BSW\_00377, SRS\_BSW\_00378, SRS\_BSW\_00386, SRS\_BSW\_00398, SRS\_BSW\_00405, SRS\_BSW\_00413, SRS\_BSW\_00416, SRS\_BSW\_00437, SRS\_BSW\_00417, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00439, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00167,