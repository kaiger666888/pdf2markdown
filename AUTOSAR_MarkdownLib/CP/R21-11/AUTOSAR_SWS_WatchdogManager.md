Resolved inconsistency regarding determination of Supervised Entity ID values, between SWS WdgM and

Set "Partition Restart / Shutdown"

 Removed the redundant parameter WdgMDemStoppedSupervisionRep

 Extended to support supervision for Clustered Software Architecture (Classic Platform Flexibility), incl. support of multiple main functions

Clarified the meaning of thresholds

Updated the structure and tables of

WdgMDeadlineMin and WdgMDeadlineMax

Editorial/Minor Corrections

the error sections

feature to obsolete

1 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**Document Change History**

**Document Title** Specification of Watchdog

Manager

TPS

ort

**Date Release Changed by Change Description**

Release Management

Release Management

2021-11-25 R21-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 80

2020-11-30 R20-11 AUTOSAR

Enhancement of Deadline

Correction/Clarification of

detection

init)

configurations

Final to published

Header File Cleanup

Editorial changes

Supervision to support timeout

Supervision Algorithms and their

(incl. failed WdgIf\_SetMode during

Clarification of startup behaviour

 Corrected/Changed/Added Error Codes and other editorial issues Changed Document Status from

EcuPartition vs. OSApplication

Renaming of default error to

Deprecated features removed

Removed duplicate type definitions

Debugging support marked as

Fixed handling of development

Introduced of the modeling of

Reformulated some requirements to

development errors.

 Service interfaces modified/corrected

Several minor fixes.

Several minor fixes.

system services

constraints Minor corrections

obsolete

errors.

Correction in development errors.

2 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

Addition of the OS counters for

Fixed data types for Supervised

Entity and Checkpoint types (uint16)

deadline monitoring

 Several minor corrections throughout the document

Editorial changes

documentation

requirements

traceability

chapters

SWS\_BSWGeneral New indexing scheme for

Minor fixes (mode switching,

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

3 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Administration

Administration

Administration

2014-03-31 4.1.3 AUTOSAR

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

4 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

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

 Default mode for the Watchdog Manager when SetMode service

 Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

from "AUTOSAR Services"

document

added

fails

Initial release

optional behavior

5 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

6 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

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

10.1.2 [Runtime Configuration Parameters.....................................................125](#page-124-3) 10.1.3 Precompile Options [.............................................................................125](#page-124-4) 10.2 [Containers and Configuration Parameters..............................................125](#page-124-5) 10.2.1 [Variants................................................................................................125](#page-124-6) 10.2.2 WdgM [..................................................................................................126](#page-125-0) 10.2.3 WdgMGeneral [.....................................................................................126](#page-125-1) 10.2.4 WdgMSupervisedEntity [.......................................................................130](#page-129-0) 10.2.5 WdgMCheckpoint [................................................................................133](#page-132-0) 10.2.6 WdgMInternalTransition [......................................................................134](#page-133-0) 10.2.7 [WdgMWatchdog..................................................................................135](#page-134-0) 10.2.8 WdgMConfigSet [..................................................................................136](#page-135-0) 10.2.9 [WdgMDemEventParameterRefs.........................................................137](#page-136-0) 10.2.10 WdgMMode [.........................................................................................138](#page-137-0) 10.2.11 WdgMAliveSupervision [.......................................................................140](#page-139-0) 10.2.12 [WdgMDeadlineSupervision.................................................................142](#page-141-0) 10.2.13 WdgMExternalLogicalSupervision [......................................................144](#page-143-0) 10.2.14 WdgMExternalTransition [.....................................................................146](#page-145-0) 10.2.15 [WdgMTrigger.......................................................................................147](#page-146-0) 10.2.16 [WdgMLocalStatusParams...................................................................149](#page-148-0) 10.2.17 [WdgMMainFunction.............................................................................150](#page-149-0) 10.2.18 [WdgMMainFunctionModeProps..........................................................151](#page-150-0) 10.2.19 WdgMCrossClusterTransition [.............................................................152](#page-151-0) 10.2.20 WdgMTransitionProxy [.........................................................................153](#page-152-0) 10.2.21 [WdgMBaseSocket...............................................................................154](#page-153-0) 10.3 [Published Information..............................................................................156](#page-155-0)

9 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

[Figure 11: Two Supervised Entities with an External Transition](#page-77-0) ................................78 [Figure 12: Overview of Watchdog Manager with Software Clustering.......................81](#page-80-1)

[Transitions..................................................................................................76](#page-75-1)

[Figure 10: Two Supervised Entities with their Checkpoints and Internal](#page-75-1) 

11 [Annex A: Example Implementation of Alive Supervision Algorithm](#page-156-0) ..................157

12 Not applicable requirements [..............................................................................161](#page-160-0)

[Figure 1: Overview of Watchdog Manager Supervision](#page-40-0) .............................................41 Figure 2: Local Supervision Status [.............................................................................44](#page-43-0) Figure 3: Global Supervision Status [...........................................................................48](#page-47-1) [Figure 4: Simplest Alive Supervision Checkpoint Configuration](#page-52-0) ................................53 [Figure 5: Multiple Checkpoints for Alive Supervision in one Supervised Entity](#page-53-0) .........54 [Figure 6: Simplest Deadline Supervision Configuration](#page-56-0) .............................................57 [Figure 7: Multiple Transitions for Deadline Supervision in one Supervised Entity.....58](#page-57-0) [Figure 8: Example Control Flow Graph.......................................................................63](#page-62-0) [Figure 9: Abstracted Example Control Flow Graph](#page-63-0) ....................................................64

**List of Figures**

11.1 Scenario A [...............................................................................................158](#page-157-0) 11.2 Scenario B [...............................................................................................159](#page-158-0)

10 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

Figure 13: Expected Interfaces [.................................................................................105](#page-104-2)

[Figure 16: Initialization of the Watchdog Manager module](#page-123-2) ......................................124 Figure 17: Configuration Module WdgM [...................................................................126](#page-125-2) [Figure 18: Configuration Container WdgMGeneral](#page-129-1) ..................................................130 [Figure 19: Configuration Container WdgMSupervisedEntity....................................133](#page-132-1) [Figure 20: Configuration Container WdgMCheckpoint](#page-133-1) .............................................134 [Figure 21: Configuration Container WdgMInternalTransition](#page-134-1) ...................................135 [Figure 22: Configuration Container WdgMWatchdog...............................................136](#page-135-1) [Figure 23: Configuration Container WdgMConfigSet](#page-136-1) ...............................................137 [Figure 24: Configuration Container WdgMMode](#page-139-1) ......................................................140 [Figure 25: Configuration Container WdgMAliveSupervision](#page-141-1) ....................................142 [Figure 26: Configuration Container WdgMDeadlineSupervision..............................144](#page-143-1) [Figure 27: Configuration Container WdgMExternalLogicalSupervision](#page-145-1) ...................146 [Figure 28: Configuration Container WdgMExternalTransition..................................147](#page-146-1) [Figure 29: Configuration Container WdgMTrigger....................................................148](#page-147-0) [Figure 30: Configuration Container WdgMLocalStatusParams................................149](#page-148-1) [Figure 31: Configuration Container WdgMMainFunction](#page-149-1) .........................................150

[ports..........................................................................................................114](#page-113-0)

ports and mode ports [...............................................................................121](#page-120-0)

[Figure 14: Example of SW-Cs connected to the Watchdog Manager via service](#page-113-0) 

[Figure 15: Example of SW-Cs connected to the Watchdog Manager via service](#page-120-0) 

[Figure 32: Configuration Container WdgMCrossClusterTransition \(for Clustered](#page-152-1) 

[Figure 33: Configuration Container WdgMBaseSocket \(for Clustered Software](#page-154-0) 

Figure 34: Alive-supervision algorithm – [Scenario A................................................159](#page-158-1) [Figure 35: Alive Supervision algorithm –](#page-159-0) Scenario B ...............................................160

[Software Architecture\)..............................................................................153](#page-152-1)

[Architecture\).............................................................................................155](#page-154-0)

11 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

<span id="page-10-0"></span>**1 Introduction and Functional Overview**

standardized basic software architecture of AUTOSAR.

The watchdog Manager provides three mechanisms:

<span id="page-10-1"></span>**1.1 Supervised Entities and Checkpoints**

the triggering of hardware watchdog entities.

actions to recover from this failure.

sequence.

The Watchdog Manager is a basic software module at the service layer of the

The Watchdog Manager is able to supervise the program execution abstracting from

The Watchdog Manager supervises the execution of a configurable number of socalled *Supervised Entities*. When it detects a violation of the configured temporal and/or logical constraints on program execution, it takes a number of configurable

1. *Alive Supervision* – for supervision of timing of *periodic* software

2. *Deadline Supervision* – for supervision of timing of *aperiodic* software

3. *Logical Supervision* – for supervision of the correctness of the execution

The Watchdog Manager supervises the execution of software. The logical units of supervision are *Supervised Entities*. There is no fixed relationship between *Supervised Entities* and the architectural building blocks in AUTOSAR, i.e., SW-Cs, CDDs, RTE, BSW modules, but typically a *Supervised Entity* may represent one SW-C Prototype or one or more Runnable Entities within a SW-C Prototype, a BSW

Important places in a *Supervised Entity* are defined as *Checkpoints*. The code of *Supervised Entities* is interlaced with the calls of Watchdog Manager that report to

Each *Supervised Entity* has one or more *Checkpoints*. The *Checkpoints* and *Transitions* between the *Checkpoints* of a *Supervised Entity* form a *Graph*. This *Graph* is called *Internal Graph*. Moreover, *Checkpoints* from different *Supervised Entities* may also be connected by *External Transition*, forming an *External Graph*.

A *Graph* may have one or more *Initial Checkpoints* and one or more *Final Checkpoints*. Any sequence of starting with any *Initial Checkpoint* and finishing with any *Final Checkpoint* is correct (assuming that the checkpoints belong to the same

Within the Watchdog Manager configurations, it is possible to configure the required

At runtime, Watchdog Manager verifies if the configured *Graphs* are executed. This is called *Logical Supervision*. Watchdog Manager also verifies the timing of *Checkpoints* and *Transitions*. The mechanism for periodic *Checkpoints* is called *Alive* 

module instance or CDD instance depending on the choice of the developer.

There can be several *External Graphs* in each Watchdog Manager *Mode*.

*Graph*). After the *Final Checkpoint*, any *Initial Checkpoint* can be reported.

timing of *Checkpoints* as well as the allowed *External* and *Internal Graphs*.

*Supervision* and for aperiodic *Checkpoints* it is called *Deadline Supervision*.

the Watchdog Manager when they have reached a *Checkpoint*.

12 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

The granularity of *Checkpoints* is not fixed by the Watchdog Manager. Few coarsegrained *Checkpoints* limit the detection abilities of the Watchdog Manager. For example, if an application SW-C only has one *Checkpoint* that indicates that a cyclic Runnable has been started, then the Watchdog Manager is only capable of detecting that this Runnable is re-started and check the timing constraints. In contrast, if that SW-C has *Checkpoints* at each block and branch in the Runnable the Watchdog Manager may also detect failures in the control flow of that SW-C. High granularity of *Checkpoints* causes a complex and large configuration of the Watchdog Manager.

The three supervision mechanisms supervise each *Supervised Entity*. A *Supervised Entity* may have one, two or three mechanisms enabled. Based on the results from each of enabled mechanisms, the status of the *Supervised Entity* (called *Local* 

When the status of each *Supervised Entity* is determined, then based on each *Local Supervision Status*, the status of the whole MCU is determined (called *Global* 

Periodic *Supervised Entities* have constraints on the number of times they are executed within a given time span. By means of *Alive Supervision*, Watchdog Manager checks periodically if the *Checkpoints* of a *Supervised Entity* have been reached within the given limits. This means that Watchdog Manger checks if a

Aperiodic or episodical *Supervised Entities* have individual constraints on the timing between two *Checkpoints*. By means of *Deadline Supervision*, Watchdog Manager checks the timing of transitions between two *Checkpoints* of a *Supervised Entity*. This means that Watchdog Manager checks if some steps in a *Supervised Entity* take a time that is within the configured minimum and maximum values. Watchdog

<span id="page-11-0"></span>**1.2 Interaction of Supervision Mechanisms**

<span id="page-11-3"></span>*Supervised Entity* is run not too frequently or not too rarely.

Manager also detects no arrival to the second *Checkpoint*.

*Supervision* Status) is computed.

**1.3 Supervision Functions**

<span id="page-11-2"></span>**1.3.1 Alive Supervision**

**1.3.2 Deadline Supervision**

<span id="page-11-1"></span>*Supervision Status*).

13 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

Depending on the *Local Supervision* Status of each *Supervised Entity* and on the *Global Supervision Status*, the Watchdog Manager initiates a number of mechanisms to recover from supervision failures. These range from local error recovery within the

*Logical Supervision* is a fundamental technique for checking the correct execution of embedded system software. Please refer to the safety standards (IEC 61508 or ISO

*Logical Supervision* focuses on control flow errors, which cause a divergence from the valid (i.e. coded/compiled) program sequence during the error-free execution of the application. An incorrect control flow occurs if one or more program instructions are processed either in the incorrect sequence or are not even processed at all. Control flow errors can lead to data corruption, microcontroller resets, or fail-silence

For the control flow graph this implies that every time the *Supervised Entity* reports a new *Checkpoint*, it must be verified that there is a *Transition* configured between the

Watchdog Manager communicates with Watchdog Interface to control the hardware

In contrast to versions V1.x.y (before R4.0.1), the Watchdog Manager is no longer responsible for triggering the hardware watchdog via the Watchdog Interface and the Watchdog Driver. Instead, the Watchdog Manager reports via the Watchdog Interface a triggering condition to the Watchdog Driver. The Watchdog Driver is then responsible for triggering the hardware watchdog with the right timing for as long as the condition is true. The triggering condition is a counter value that the Watchdog Manager sets cyclically. The Watchdog Driver decrements this counter every time it triggers the hardware watchdog. When the counter reaches 0, the Watchdog Driver stops triggering the hardware watchdog. Therefore, when the Watchdog Manager fails to execute, this automatically causes a watchdog reset (after the time needed to

When the *Supervised Entities* are not correctly evaluated due to a programming error or memory failure in the Watchdog Manager itself, it may still happen that the Watchdog Manager erroneously sets the triggering condition and no watchdog reset will be caused. Therefore, it may be needed to use *Supervised Entities* and *Checkpoints* (or some other internal supervision mechanism) within Watchdog

decrement the counter plus the timeout value of HW watchdog).

<span id="page-12-2"></span>Manager itself, while avoiding recursion in Watchdog Manager.

*Supervised Entity* to a global reset of the ECU.

<span id="page-12-0"></span>**1.3.3 Logical Supervision**

violations.

watchdog.

26262) when *Logical Supervision* is required.

<span id="page-12-1"></span>previous *Checkpoint* and the reported one.

**1.4 Watchdog Handling**

**1.5 Error Handling**

14 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

The Watchdog Manager indicates to the Watchdog Interface when Watchdog Interface shall no longer trigger the hardware watchdog. After the timeout of the hardware watchdog, the hardware watchdog resets the ECU or the MCU. This leads to a re-initialization of the ECU and/or MCU hardware and the complete

<span id="page-13-0"></span>**1.5.1 Error Handling in the Supervised Entity**

**1.5.2 Partition Shutdown / Restart {Obsolete}**

reasons (note: the list is not exhaustive):

strong needs for it within AUTOSAR.

<span id="page-13-1"></span>actions based on that error entry.

behavior, for example:

<span id="page-13-2"></span>**1.5.3 Reset by Hardware Watchdog**

reinitialization of software.

failure.

In case the *Supervised Entity* is an SW-C or a CDD, then the Watchdog Manager may inform the *Supervised Entity* about supervision failures via the RTE Mode mechanism. The *Supervised Entity* may then take its actions to recover from that

The Watchdog Manager may register an entry with the Diagnostic Event Manager (DEM) when it detects a supervision failure. A *Supervised Entity* may take recovery

Partition Shutdown / Restart (as one of recovery actions) was introduced in R4.0.1, but set to obsolete at R21-11 (to be removed in later releases), due to following

It has been not used nor implemented in real production vehicles, and there's no

 In a fail operational case, typically the ECU enters a degraded mode. This can be realized by switching to a limited scheduling (ex. by mode disabling)

 Partition Shutdown can happen at any time, regardless of other BSW's behavior (ex. before completion of Diagnostic Event storage to NVRAM

 For Multipartition Distribution of BSW, behavior of each BSW (and each of master and satellite) around restart (before, during and after restart) has

 The transitional behavior is not specified (e.g. when the partition which contains a Master BSW was shut down and is not restarted yet, its service can be triggered by other partition via one of its Satellite BSWs).

 The notifications to each BSW is missing for indicating partition shutdown and restart was made. It will be necessary to confirm successful partition

restart (partition restart may fail due to latent fault etc.).

 Current AUTOSAR CP Architecture (RTE and whole BSWs incl. WdgM) has not been aligned to make it usable with Partition Shutdown/Restart in consistent

In a fail silent case, typically the whole ECU will be restarted

resulting from configured WdgM Recovery Action).

been totally undeveloped, for example:

15 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

In case an immediate, global reaction to the supervision failure is necessary, the Watchdog Manager may directly cause an MCU reset. This will lead to a reinitialization of the MCU hardware and the complete software. Usually, a MCU reset

MCU reset and watchdog reset are two mostly equivalent mechanisms for systemlevel error reaction. In safety-related systems, it is recommended to use both of them in parallel. By this means, the two mechanisms make a "redundant shutdown path".

Note that a MCU reset is not available on some types of micro controllers.

<span id="page-14-0"></span>**1.5.4 Immediate MCU Reset**

will not re-initialize the rest of the ECU hardware.

Manager in context of a *Checkpoint* to track and

*Supervised Entity* to signal its aliveness to the

executed sufficiently often and not too often (including

between two *Checkpoints* are lower than a given upper

configured and which is a starting point for a particular

configured and which is an ending point for a particular

It is possible that a *Checkpoint* is both a *Deadline Start Checkpoint* and *Deadline End Checkpoint* – if *Deadline* 

failed its two escalation steps (*Alive Counter* fails the expected amount of *Alive Indications* (including tolerances) more often than the allowed amount of

detected deviation (including tolerances) between the

the activity is reported to the Watchdog Manager.

handle its amount of *Alive Indications*.

16 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

Failed Supervision Reference Cycle A *Supervision Reference Cycle* that ends with a

Alive Counter An independent data resource in the Watchdog

Alive Indication An indication provided by a *Checkpoint* of a

Alive Supervision Kind of supervision that checks if a *Supervised Entity* 

Deadline Supervision Kind of supervision that checks if the execution time

Deadline Start Checkpoint A *Checkpoint* for which *Deadline Supervision* is

Deadline End Checkpoint A *Checkpoint* for which *Deadline Supervision* is

Expired Supervision Cycle A *Supervision Cycle* where the *Alive Supervision* has

tolerances). Checkpoint A point in the control flow of a *Supervised Entity* where

Watchdog Manager.

execution time limit.

*Deadline Supervision*.

*Deadline Supervision*.

*Supervision* is chained.

failed reference cycles).

<span id="page-15-0"></span>**2 Acronyms, Abbreviations and Terms**

*Description*

BswM Basic Software Mode Manager DEM Diagnostic Event Manager DET Default Error Tracer EAI Expected Alive Indications EcuM ECU State Manager

FiM Function Inhibition Manager

SRC Supervision Reference Cycle

*Term Description*

MCU Micro Controller Unit OS Operating System SC Supervision Cycle SE Supervised Entity

SW-C Software Component SWCL Software Cluster RTE Runtime Environment WdgM Watchdog Manager

*Abbreviation / Acronym* 

AI Alive Indication BSW Basic Software

HW Hardware ID Identifier

*Alive Counter* and the expected amount of *Alive* 

where at least one of *Checkpoints* is an *Initial Checkpoint*. There is a path (through *Transitions*)

multiple Software Clusters for Clustered Software Architecture. Its configuration is mode-dependent (controlled by Host SWCL) and has dedicated

Note: *External Graph* within one Software Cluster can be modelled without the configuration structure

*Checkpoints*, where the *Checkpoints* belong to

software (*Supervised Entity* or set of *Supervised Entities)* is executed in the sequence defined by the

*Entity*. Its configuration is mode-independent and can be disabled by disabling the corresponding *Supervised* 

machines that are running in the vehicle that are relevant to a particular entity, e.g. a SW-C, a BSW

In its lifetime, an entity changes between a set of mutually exclusive modes. These changes are triggered by environmental data, e.g. signal reception,

In the context of the Watchdog Manager a mode is defined by a set of configuration options. The set of *Supervised Entities* to be supervised may vary from

the Watchdog Manager. Each *Supervised Entity* has exactly one identifier. A *Supervised Entity* denotes a collection of *Checkpoints* within an instance of Software Component Types or Basic Software Modules. There may be zero, one or more *Supervised Entities* in an instance of Software Component Types

*Supervised Entity* which is updated by the Watchdog Manager during each *Supervision Cycle* and which is

between any two *Checkpoints* of the *Graph*.

Entity. Its configuration is mode-dependent.

dedicated for clustered software architecture.

supervision of a single *Supervised Entity*.

programmer (by the developed code).

*Checkpoints* of a *Supervised Entity*.

module, an application, a whole vehicle

configuration structure additionally.

different *Supervised Entities*.

*Indications*. Global Supervision Status Status that summarizes the *Local Supervision Status*

Graph A set of *Checkpoints* connected through *Transitions*,

External Graph *Graph* that may involve more than one Supervised

Cross-Cluster External Graph A special kind of *External Graph* that spans over

External Transition An *External Transition* is a transition between two

Local Supervision Status Status that represents the current result of alive-

Logical Supervision Kind of online supervision of software that checks if the

Internal Graph *Graph* that may not span over several *Supervised* 

*Entity*. Internal Transition An *Internal Transition* is a transition between two

Mode A mode is a certain set of states of the various state

operation invocation.

or Basic Software Modules.

within an Application.

mode to mode. Supervised Entity A software entity which is included in the supervision of

of all *Supervised Entities*.

17 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

Supervised Entity Identifier An Identifier that identifies uniquely a *Supervised Entity*

Supervision Counter An independent data resource in context of a

*Term Description*

used by the *Alive Supervision* algorithm to perform the

Watchdog Manager, where the cyclic *Alive Supervision* is performed. And it's also the interval for updating *Global Supervision Status* and execution of resulting Recovery Actions. This is done in every call of the Main Function of belonging Watchdog Manager and mode-dependent (may vary when swiching mode).

reference by the *Alive Supervision* to perform the check of counted *Alive Indications* (individually for each

check against counted *Alive Indications*.

*Supervised Entity*) and mode-dependent.

Supervision Cycle The time base of *Supervision Reference Cycle* of

Supervision Reference Cycle The amount of *Supervision Cycles* to be used as

18 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Term Description*

19 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

AUTOSAR provides a General Specification on Basic Software modules [\[9\]](#page-18-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-18-0"></span>**3 Related Documentation**

[1] Layered Software Architecture

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] General Requirements on Basic Software Modules

AUTOSAR\_SRS\_ModeManagement.pdf

AUTOSAR\_SWS\_ECUStateManager.pdf

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

<span id="page-18-3"></span>[9] AUTOSAR General Specification for Basic Software Modules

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

<span id="page-18-2"></span>**3.2 Related specification**

<span id="page-18-4"></span>[6] Specification of ECU State Manager

<span id="page-18-5"></span>[5] Specification of RTE

<span id="page-18-1"></span>**3.1 Input Documents**

20 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

<span id="page-19-0"></span>**4 Constraints and Assumptions**

<span id="page-19-1"></span>**4.1 Limitations and conditions of use**

removed in upcoming versions of this document:

function of Watchdog Manager for this.

State Manager facilities (callouts).

Manager facilities (callouts).

in this release.

Manager.

supported.

Further limitations:

Manager.

*Supervised Entity*.

The main limitations of Watchdog Manager design are as follows. They may be

 **{DRAFT}** Handling of unconnected transition proxies for *Logical Supervision* based on *Cross-Cluster External Graph* by Watchdog Manager is unspecified

As libraries cannot call BSWs, libraries cannot be supervised by Watchdog

The nesting of *Deadline Supervision* (i.e. start 1, start 2, end 2, end 1) is not

 The *Alive Supervision* function with more than one *Checkpoint* per *Supervised Entity* is not consistently specified within the document. For now, it is recommended to support only one *Alive Supervision Checkpoint* per

 **{Obsolete}** In order to shutdown or restart (as error reaction) a partition containing *Supervised Entities*, the integrator code (OS Application's restart task) must deactivate (or deactivate + activate) all *Supervised Entities* of the involved partition, by calling available functions of Watchdog Manager. This is a bit complex, in future releases of this document it is considered to add a new

 The Watchdog Manager does not encapsulate the Watchdog Driver initialization. The Watchdog Driver must be initialized by the ECU State Manager [\[6\]](#page-18-4) in the startup process before the initialization of the Watchdog

 The Watchdog Manager is initialized after the OS has been started. Hence, it cannot be responsible for controlling the Watchdog Driver earlier in the startup process. Usually, it is sufficient to configure a large enough initial timeout in the Watchdog Driver to bridge the gap between Watchdog Driver and Watchdog Manager initialization. Alternatively, the Integrator may use ECU

 The Watchdog Manager is de-initialized before the OS shutdown. Hence, it cannot be responsible for controlling the Watchdog Driver later in the shutdown process. Usually, it is sufficient to configure a large enough final timeout that is set when the Watchdog Manager is de-initialized. This allows bridging the gap between Watchdog Manager de-initialization and system power-off or resetting. Alternatively, the Integrator may use ECU State

**{DRAFT}** A *Supervised Entity* cannot span over multiple EcucPartitions.

 For ECUs which implement sleep modes, if the hardware watchdog remains active in these sleep modes, its triggering shall also be handled by the ECU

 The error recovery mechanism "Immediate MCU Reset" is available only on microcontrollers that are able to perform a reset by using the hardware feature

All of following conditions must be met for the expected operation of WdgM

o Periodic invocation of WdgM\_MainFunction preferably by AUTOSAR BSW scheduler; during startup the invocation may be done by another

 Note: The deviations/jitters on the periodic call of WdgM\_MainFunction will lead to a potential risk of delayed detection in both *Alive Supervision* and *Deadline Supervision* (timeout detection part) and false/missed detection in *Alive* 

 Note: Any blocking of this periodic invocation will cause loss of *Deadline Supervision* (timeout detection part), *Alive Supervision*, all state transition of both L*ocal/Global Supervision Status* and resulting Error Handling mechanisms to recover from supervision failures, except the last resort "Reset by Hardware Watchdog" due to the loss of the Watchdog Handling (no trigger to the

o Initialized OS (because of possible usage of OsCounter)

o Initialized WdgM (done by calling WdgM\_Init)

hardware instance via WdgIf).

therefore one specific *Supervised Entity* may run at one core.

*Supervised Entities* which are running in Category 2 ISRs.

 A *Supervised Entity* with all its *Checkpoints* may belong to only one OS-Application (at most). Because OS-application can run on one core only,

 The *Deadline Supervision* (timeout detection part) and *Alive Supervision* is highly depending on the periodic invocation of WdgM\_MainFunction: the periodicity shall be chosen carefully according to the requested value of the

 **{DRAFT}** The result of WdgM\_GetFirstExpiredSEID in software architecture with multi-partition configuration may be not fully reliable, depending on implementation (at least, it cannot be achieved without reliable and common time stamping over partitions, but it will not to be standardized).

Watchdog Manager cannot detect timeout of *Deadline Supervision* for the

o Rationale: A deadlock of Runnable Entities which are running in Category 2 ISR blocks the execution of WdgM\_MainFunction on Task

State Manager.

supervision:

of the microcontroller.

module.

timeout detection.

level.

o Initialized Wdg Interface,

*Supervision*.

21 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

22 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

<span id="page-21-0"></span>**4.2 Applicability to Car Domains**

No restriction

23 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

<span id="page-22-0"></span>**5 Dependencies to Other Modules**

The Watchdog Manager module is responsible for changing the mode of the Watchdog Driver and for reporting to the Watchdog Driver the condition to trigger the hardware watchdog. The services of the Watchdog Driver are accessed via the Watchdog Interface which allows addressing multiple

The ECU State Manager is responsible for initializing, de-initializing of the Watchdog Manager module and for triggering the hardware watchdog in sleep

The Watchdog Manager module may perform an immediate reset of the ECU in case of a supervision failure. This reset service is provided by the MCU

If development error detection is enabled, the Watchdog Manager module

The Watchdog Manager may notify the Diagnostic Event Manager about

The BSW Scheduler is responsible for calling the scheduled functions of the Watchdog Manager module. The Watchdog Manager module uses the

The Runtime Environment is responsible for propagating *Checkpoint* information from *Supervised Entities* in SW-Cs or in CDDs to the Watchdog Manager module. The Watchdog Manager module uses the services of the Runtime Environment to inform SW-Cs about changes in the supervision status. BSW Modules can call the Watchdog Manager module without using

**{Obsolete}** The Basic Software Mode Manager is responsible for restarting a non-trusted partition. A *Supervised Entity* can be associated to an OS Application. If the supervision of the *Supervised Entity* fails, the Watchdog

The Operating System is used by Watchdog Manager to provide the

SwCluC (introduced by Classic Platform Flexility Concept) can establish internal connection of WdgM over SWCLs, by means of Binary Manifests. Note that, inter-EcucPartition connection within a WdgM will be established without SwCluC, as it's a part of BSW Multicore Distribution Concept and its way for implementation is not standardized (one of typical implementation

informs the Default Error Tracer about detected development errors.

detected functional / production-code relevant errors.

services of the BSW Scheduler to implement critical sections.

Manager requests a restart of the corresponding partition.

Watchdog Interface (WdgIf)

watchdog instances. ECU State Manager (EcuM)

Micro Controller Unit Driver (Mcu)

Diagnostic Event Manager (Dem)

modes.

driver.

Default Error Tracer (Det)

BSW Scheduler (SchM)

Runtime Environment (Rte)

**{Obsolete}** BSW Mode Manager (BswM)

{DRAFT} Software Cluster Connector (SwCluC)

method is master-satellite pattern).

RTE.

Operating system (OS)

timestamp.

24 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

<span id="page-23-2"></span>For details refer to the chapter 5.1.6 "Code file structure" in *SWS\_BSWGeneral.*

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

<span id="page-23-0"></span>**5.1 File Structure**

<span id="page-23-1"></span>**5.1.1 Code File Structure**

**5.2 Version Check**

SWS\_WdgM\_00322, SWS\_WdgM\_00373, SWS\_WdgM\_00374, SWS\_WdgM\_00403,

SWS\_WdgM\_00404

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

SWS\_WdgM\_00018, SWS\_WdgM\_00135, SWS\_WdgM\_00268, SWS\_WdgM\_00269, SWS\_WdgM\_00285, SWS\_WdgM\_00296, SWS\_WdgM\_00298, SWS\_WdgM\_00370

25 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

<span id="page-24-0"></span>**6 Requirements Traceability**

RS\_HM\_09235 Health Monitoring shall

SRS\_BSW\_00003 All software modules shall

SRS\_BSW\_00004 All Basic SW Modules shall

SRS\_BSW\_00005 Modules of the µC

SRS\_BSW\_00006 The source code of

SRS\_BSW\_00007 All Basic SW Modules

SRS\_BSW\_00009 All Basic SW Modules shall

SRS\_BSW\_00010 The memory consumption

SRS\_BSW\_00101 The Basic Software Module

SRS\_BSW\_00159 All modules of the

SRS\_BSW\_00160 Configuration files of

SRS\_BSW\_00161 The AUTOSAR Basic

function

configuration

for human beings

dependent.

2012 Standard.

Supervision

**Requirement Description Satisfied by**

provide a Deadline

provide version and identification information

perform a pre-processor check of the versions of all

Abstraction Layer (MCAL) may not have hard coded

software modules above the µC Abstraction Layer (MCAL) shall not be processor and compiler

written in C language shall conform to the MISRA C

be documented according to a common standard.

of all Basic SW Modules shall be documented for a defined configuration for all

shall be able to initialize variables and hardware in a separate initialization

AUTOSAR Basic Software shall support a tool based

AUTOSAR Basic SW module shall be readable

Software shall provide a microcontroller abstraction

supported platforms.

imported include files

horizontal interfaces

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00104

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

26 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

layer which provides a standardized interface to higher software layers

Software shall provide a hardware abstraction layer

interrupt service routines shall be done by the Operating System, complex

Software Modules shall provide configuration rules and constraints to enable

tested by a function defined in a common API in the

Components shall provide information about their dependency from faults, signal qualities, driver

Basic-SW component that is not required in the ECU shall be configurable at pre-

that is built inside the Basic Software Modules shall be compatible with the strategy

Software Modules shall be identified by an

Software Modules shall only import the necessary

Software Modules shall only export information needed

Software Modules shall use only AUTOSAR data types instead of native C data

drivers or modules

plausibility checks

SRS\_BSW\_00162 The AUTOSAR Basic

SRS\_BSW\_00164 The Implementation of

SRS\_BSW\_00167 All AUTOSAR Basic

SRS\_BSW\_00168 SW components shall be

SRS\_BSW\_00170 The AUTOSAR SW

SRS\_BSW\_00171 Optional functionality of a

SRS\_BSW\_00172 The scheduling strategy

SRS\_BSW\_00300 All AUTOSAR Basic

SRS\_BSW\_00301 All AUTOSAR Basic

SRS\_BSW\_00302 All AUTOSAR Basic

SRS\_BSW\_00304 All AUTOSAR Basic

types

information

by other modules

Basis-SW

demands

compile-time

used in the system

unambiguous name

SWS\_WdgM\_00154, SWS\_WdgM\_00159, SWS\_WdgM\_00168, SWS\_WdgM\_00169, SWS\_WdgM\_00175, SWS\_WdgM\_00261, SWS\_WdgM\_00263, SWS\_WdgM\_00264

SWS\_WdgM\_00010, SWS\_WdgM\_00020, SWS\_WdgM\_00021, SWS\_WdgM\_00030, SWS\_WdgM\_00031, SWS\_WdgM\_00039, SWS\_WdgM\_00172, SWS\_WdgM\_00173, SWS\_WdgM\_00176, SWS\_WdgM\_00253, SWS\_WdgM\_00254, SWS\_WdgM\_00256, SWS\_WdgM\_00257, SWS\_WdgM\_00258, SWS\_WdgM\_00270, SWS\_WdgM\_00278, SWS\_WdgM\_00279, SWS\_WdgM\_00284, SWS\_WdgM\_00288, SWS\_WdgM\_00388, SWS\_WdgM\_00389, SWS\_WdgM\_00390, SWS\_WdgM\_00392, SWS\_WdgM\_00393, SWS\_WdgM\_00394, SWS\_WdgM\_00395, SWS\_WdgM\_00396, SWS\_WdgM\_00397,

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00401

SWS\_WdgM\_00345

27 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

SRS\_BSW\_00305 Data types naming

SRS\_BSW\_00306 AUTOSAR Basic Software

SRS\_BSW\_00307 Global variables naming

SRS\_BSW\_00308 AUTOSAR Basic Software

SRS\_BSW\_00309 All AUTOSAR Basic

SRS\_BSW\_00312 Shared code shall be reentrant

SRS\_BSW\_00314 All internal driver modules

SRS\_BSW\_00318 Each AUTOSAR Basic

SRS\_BSW\_00321 The version numbers of

SRS\_BSW\_00323 All AUTOSAR Basic

SRS\_BSW\_00325 The runtime of interrupt

convention

convention

Modules shall be compiler and platform independent

Modules shall not define global data in their header

Software Modules shall indicate all global data with read-only purposes by explicitly assigning the

shall separate the interrupt frame definition from the

Software Module file shall provide version numbers in

AUTOSAR Basic Software Modules shall be enumerated according

Software Modules shall check passed API parameters for validity

service routines and

SRS\_BSW\_00310 API naming convention SWS\_WdgM\_00151, SWS\_WdgM\_00153,

files, but in the C file

const keyword

service routine

the header file

specific rules

SWS\_WdgM\_00004, SWS\_WdgM\_00375,

SWS\_WdgM\_00004, SWS\_WdgM\_00375,

SWS\_WdgM\_00129, SWS\_WdgM\_00142,

SWS\_WdgM\_00402

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00261

SWS\_WdgM\_00402

SWS\_WdgM\_00408

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00025, SWS\_WdgM\_00104

28 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

functions that are running in interrupt context shall be

Software Modules shall avoid the duplication of

macros instead of functions where source code is used

shall strictly separate error and status information

shall be specified if it is called from interrupt context

shall provide an XML file that contains the meta data

and runtime is critical

kept short

convention

SRS\_BSW\_00327 Error values naming

SRS\_BSW\_00328 All AUTOSAR Basic

code

SRS\_BSW\_00330 It shall be allowed to use

SRS\_BSW\_00331 All Basic Software Modules

SRS\_BSW\_00333 For each callback function it

or not

SRS\_BSW\_00334 All Basic Software Modules

SRS\_BSW\_00335 Status values naming

SRS\_BSW\_00336 Basic SW module shall be

SRS\_BSW\_00337 Classification of

SRS\_BSW\_00339 Reporting of production

SRS\_BSW\_00341 Module documentation shall

SRS\_BSW\_00342 It shall be possible to create

SRS\_BSW\_00343 The unit of time for

SRS\_BSW\_00344 BSW Modules shall support

SRS\_BSW\_00345 BSW Modules shall support

SRS\_BSW\_00346 All AUTOSAR Basic

informations

even mixed

convention

able to shutdown

development errors

relevant error status

contains all needed

an AUTOSAR ECU out of modules provided as source code and modules provided as object code,

specification and configuration of Basic SW modules shall be preferably

in physical time unit

link-time configuration

pre-compile configuration

Software Modules shall

SWS\_WdgM\_00010, SWS\_WdgM\_00020, SWS\_WdgM\_00021, SWS\_WdgM\_00039, SWS\_WdgM\_00172, SWS\_WdgM\_00173, SWS\_WdgM\_00176, SWS\_WdgM\_00253, SWS\_WdgM\_00254, SWS\_WdgM\_00256, SWS\_WdgM\_00257, SWS\_WdgM\_00258, SWS\_WdgM\_00270, SWS\_WdgM\_00278, SWS\_WdgM\_00279, SWS\_WdgM\_00284, SWS\_WdgM\_00288, SWS\_WdgM\_00388, SWS\_WdgM\_00389, SWS\_WdgM\_00390, SWS\_WdgM\_00392, SWS\_WdgM\_00393, SWS\_WdgM\_00394, SWS\_WdgM\_00395, SWS\_WdgM\_00396, SWS\_WdgM\_00397,

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00401

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00011

SWS\_WdgM\_00151

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

29 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

provide at least a basic set

different instances of BSW drivers shall be in place

types and constants shall be placed and organized in a standard type header file

Software Modules shall allow the enabling/disabling of detection and reporting of

specific methods to map

of target and compiler specific scope shall be placed and organized in a

API call a standard return

functions implemented by AUTOSAR Basic Software Modules shall be void

Software Modules callback functions shall avoid return types other than void if

Modules callback functions are allowed to have

standardized keywords of compiler specific scope shall be placed and organized in a compiler specific type and keyword

single type header

type shall be defined

development errors.

of module files

SRS\_BSW\_00347 A Naming seperation of

SRS\_BSW\_00348 All AUTOSAR standard

SRS\_BSW\_00350 All AUTOSAR Basic

SRS\_BSW\_00351 Encapsulation of compiler

SRS\_BSW\_00353 All integer type definitions

SRS\_BSW\_00357 For success/failure of an

SRS\_BSW\_00358 The return type of init()

SRS\_BSW\_00359 All AUTOSAR Basic

SRS\_BSW\_00360 AUTOSAR Basic Software

SRS\_BSW\_00361 All mappings of not

header

possible

parameters

objects

SWS\_WdgM\_00345

SWS\_WdgM\_00159

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00402

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00004, SWS\_WdgM\_00375,

30 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

SRS\_BSW\_00369 All AUTOSAR Basic

SRS\_BSW\_00373 The main processing

SRS\_BSW\_00374 All Basic Software Modules

SRS\_BSW\_00375 Basic Software Modules

SRS\_BSW\_00377 A Basic Software Module

SRS\_BSW\_00378 AUTOSAR shall provide a

SRS\_BSW\_00379 All software modules shall

file.

SRS\_BSW\_00380 Configuration parameters

SRS\_BSW\_00383 The Basic Software Module

SRS\_BSW\_00384 The Basic Software Module

require

notifications

SRS\_BSW\_00385 List possible error

SRS\_BSW\_00386 The BSW shall specify the

SRS\_BSW\_00388 Containers shall be used to

SRS\_BSW\_00389 Containers shall have names

an error

reasons

specific types

boolean type

separate c-files

description

Software Modules shall not return specific development error codes via the API

function of each AUTOSAR Basic Software Module shall be named according the defined convention

shall provide a readable module vendor identification

shall report wake-up

can return a module

provide a module identifier in the header file and in the module XML description

being stored in memory shall be placed into

specifications shall specify which other configuration files from other modules they use at least in the

specifications shall specify at least in the description which other modules they

configuration for detecting

group configuration parameters that are defined

for the same object

SRS\_BSW\_00390 Parameter content shall be SWS\_WdgM\_00345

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

SWS\_WdgM\_00345

SWS\_WdgM\_00345

31 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

unique within the module

specifications shall specify the scope of the configuration parameters

specifications shall list all configuration parameter

specifications shall specify the supported configuration classes for changing values and multiplicities for each

parameters in pre-compile time are fixed before

is achieved on object code basis in the stage after compiling and before linking

located in a separate segment and shall be

from multiple sets of parameters after code has been loaded and started

instances of configuration parameters shall be

specifications shall specify for each

whether it supports different values or multiplicity in different configuration sets

loaded after the code

parameter/container

compilation starts

SRS\_BSW\_00392 Parameters shall have a type

SRS\_BSW\_00393 Parameters shall have a range

SRS\_BSW\_00394 The Basic Software Module

SRS\_BSW\_00395 The Basic Software Module

SRS\_BSW\_00396 The Basic Software Module

SRS\_BSW\_00397 The configuration

SRS\_BSW\_00398 The link-time configuration

SRS\_BSW\_00399 Parameter-sets shall be

SRS\_BSW\_00400 Parameter shall be selected

SRS\_BSW\_00401 Documentation of multiple

SRS\_BSW\_00402 Each module shall provide

SRS\_BSW\_00403 The Basic Software Module

SRS\_BSW\_00404 BSW Modules shall support

SRS\_BSW\_00405 BSW Modules shall support

available

version information

parameter/container

post-build configuration

multiple configuration sets

dependencies

SWS\_WdgM\_00021, SWS\_WdgM\_00039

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

32 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

SRS\_BSW\_00406 A static status variable

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00408 All AUTOSAR Basic

SRS\_BSW\_00409 All production code error ID

SRS\_BSW\_00410 Compiler switches shall

SRS\_BSW\_00411 All AUTOSAR Basic

SRS\_BSW\_00413 An index-based accessing

SRS\_BSW\_00414 Init functions shall have a

SRS\_BSW\_00415 Interfaces which are

SRS\_BSW\_00416 The sequence of modules

SRS\_BSW\_00417 Software which is not part

SRS\_BSW\_00419 If a pre-compile time

parameter

configurable

separate c-file

configuration

have defined values

existence of the API

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW

provide a function to read out the version information of a dedicated module

Software Modules configuration parameters shall be named according to a specific naming rule

symbols are defined by the Dem module and shall be retrieved by the other BSW modules from Dem

Software Modules shall apply a naming rule for enabling/disabling the

of the instances of BSW modules shall be done

pointer to a configuration structure as single

provided exclusively for one module shall be separated into a dedicated header file

to be initialized shall be

of the SW-C shall report error events only after the DEM is fully operational.

configuration parameter is implemented as "const" it should be placed into a

SRS\_BSW\_00422 Pre-de-bouncing of error SWS\_WdgM\_00345

module is called

implementation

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

33 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

status information is done

AUTOSAR interfaces shall be describable with the means of the SW-C

processing functions shall not be allowed to enter a

description template shall provide means to model the defined trigger conditions of

data consistency of data which is shared between

defined and documented in the BSW module

its main processing function(s) has to be executed in a specific order

SRS\_BSW\_00429 Access to OS is restricted SWS\_WdgM\_00345

separate main processing functions for read/receive and write/transmit data path

are only allowed to be called from task bodies provided by the BSW

provide the possibility to define RAM segments which are not to be initialized during startup

invocation by the BSW module shall follow the signature provided by RTE to invoke servers via

defined in a structure

handle interrupts

schedulable objects

description template

BSW modules

or sequence

within the DEM

SRS\_BSW\_00423 BSW modules with

SRS\_BSW\_00424 BSW module main

SRS\_BSW\_00425 The BSW module

SRS\_BSW\_00426 BSW Modules shall ensure

SRS\_BSW\_00427 ISR functions shall be

SRS\_BSW\_00428 A BSW module shall state if

SRS\_BSW\_00432 Modules should have

SRS\_BSW\_00433 Main processing functions

SRS\_BSW\_00437 Memory mapping shall

SRS\_BSW\_00438 Configuration data shall be

SRS\_BSW\_00439 Enable BSW modules to

SRS\_BSW\_00440 The callback function

Scheduler

Template

wait state

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00408

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00406, SWS\_WdgM\_00407

SWS\_WdgM\_00030, SWS\_WdgM\_00031, SWS\_WdgM\_00142, SWS\_WdgM\_00319

SWS\_WdgM\_00129, SWS\_WdgM\_00375,

34 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

Rte\_Call API

macro and function

structure of BSW Modules Implementing Autosar

contain requirements from

Autosar Application Software shall return a

initialized module shall

protected if concurrent access to these registers

without a parameter of

DATA\_REFERENCE shall

defined in order to harmonize BSW Modules

Application software components shall be invoked by the Basis SW

concurrently execute a service offered by a BSW module in different

SRS\_BSW\_00460 Reentrancy Levels SWS\_WdgM\_00345

modules shall satisfy all interfaces requested by the

Interfaces shall have unique

SRS\_BSW\_00441 Naming convention for type,

SRS\_BSW\_00447 Standardizing Include file

SRS\_BSW\_00448 Module SWS shall not

SRS\_BSW\_00449 BSW Service APIs used by

SRS\_BSW\_00450 A Main function of a un-

SRS\_BSW\_00451 Hardware registers shall be

occur

SRS\_BSW\_00452 Classification of runtime errors

SRS\_BSW\_00453 BSW Modules shall be

SRS\_BSW\_00454 An alternative interface

SRS\_BSW\_00456 A Header file shall be

SRS\_BSW\_00457 Callback functions of

SRS\_BSW\_00458 Classification of production errors

SRS\_BSW\_00459 It shall be possible to

SRS\_BSW\_00461 Modules called by generic

SRS\_BSW\_00462 All Standardized Autosar

partitions

generic module

harmonized

category

be available.

Service

Other Modules

Std\_ReturnType

return immediately

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00408

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00004

SWS\_WdgM\_00004

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00129, SWS\_WdgM\_00408

SWS\_WdgM\_00129, SWS\_WdgM\_00408

35 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

requirement Id / number

considered case sensitive regardless of the filesystem in which they are used

name any two files so that they only differ by the cases

shall only be called by

of production errors and extended production errors

production error detection

detection of production errors - the ability to heal from previously detected

production errors with the

AUTOSAR BSW modules shall be specified in C99

request from external

selection errors shall follow

Informationfunction shall

buffer alignments internally

SRS\_BSW\_00484 Input parameters of scalar SWS\_WdgM\_00345

follow a naming rule

follow a naming rule

a naming rule

callout prototypes

of their letters

production errors

BswM or EcuM

production errors

same root cause.

SRS\_BSW\_00463 Naming convention of

SRS\_BSW\_00464 File names shall be

SRS\_BSW\_00465 It shall not be allowed to

SRS\_BSW\_00466 Classification of extended

SRS\_BSW\_00467 The init / deinit services

SRS\_BSW\_00469 Fault detection and healing

SRS\_BSW\_00470 Execution frequency of

SRS\_BSW\_00471 Do not cause dead-locks on

SRS\_BSW\_00472 Avoid detection of two

SRS\_BSW\_00473 Classification of transient faults

SRS\_BSW\_00477 The functional interfaces of

SRS\_BSW\_00478 Timing limits of main functions

SRS\_BSW\_00479 Interfaces for handling

SRS\_BSW\_00480 NullPointer Errors shall

SRS\_BSW\_00481 Invalid configuration set

SRS\_BSW\_00482 Get Version

SRS\_BSW\_00483 BSW Modules shall handle

devices

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00004

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00345

SWS\_WdgM\_00002

SWS\_WdgM\_00085

SWS\_WdgM\_00151

SWS\_WdgM\_00018, SWS\_WdgM\_00135,

SWS\_WdgM\_00030, SWS\_WdgM\_00031

SWS\_WdgM\_00139, SWS\_WdgM\_00154

SWS\_WdgM\_00413, SWS\_WdgM\_00414

SWS\_WdgM\_00063, SWS\_WdgM\_00074, SWS\_WdgM\_00076, SWS\_WdgM\_00077, SWS\_WdgM\_00078, SWS\_WdgM\_00083, SWS\_WdgM\_00098, SWS\_WdgM\_00115, SWS\_WdgM\_00117, SWS\_WdgM\_00213, SWS\_WdgM\_00214, SWS\_WdgM\_00413

36 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

and enum types shall be

structure type shall be passed as a reference to a

type shall be passed as a reference to the constant

initialization shall follow a

SRS\_BSW\_00489 Reporting of security events SWS\_WdgM\_00345 SRS\_BSW\_00490 List possible security events SWS\_WdgM\_00345

conditions and context data

with a pointer datatype

watchdog instances

shall support multiple

supervised by the Watchdog Manager shall be configurable at pre-compile

shall provide an initialization

prohibit the disabling of

shall provide a service interface, to select a mode of the Watchdog Manager

shall cyclically check the periodicity of the supervised

shall provide a service

passed as a value.

constant structure

array base type

naming rule

SRS\_BSW\_00485 Input parameters of

SRS\_BSW\_00486 Input parameters of array

SRS\_BSW\_00487 Errors for module

SRS\_BSW\_00488 Classification of security events

SRS\_BSW\_00491 Specification of trigger

SRS\_BSW\_00492 Reporting of security events

SRS\_BSW\_00493 Definition of security event

SRS\_BSW\_00494 ServiceInterface argument

SRS\_ModeMgm\_09028 The Watchdog Manager

SRS\_ModeMgm\_09106 The list of entities

time

SRS\_ModeMgm\_09107 The Watchdog Manager

SRS\_ModeMgm\_09109 It shall be possible to

SRS\_ModeMgm\_09110 The watchdog Manager

SRS\_ModeMgm\_09112 The Watchdog Manager

SRS\_ModeMgm\_09125 The Watchdog Manager

entities

service

watchdog

during startup

ID symbols

SWS\_WdgM\_00129, SWS\_WdgM\_00408

SWS\_WdgM\_00148, SWS\_WdgM\_00150

SWS\_WdgM\_00077, SWS\_WdgM\_00215, SWS\_WdgM\_00219, SWS\_WdgM\_00220

SWS\_WdgM\_00133, SWS\_WdgM\_00134,

SWS\_WdgM\_00246, SWS\_WdgM\_00252, SWS\_WdgM\_00271, SWS\_WdgM\_00273, SWS\_WdgM\_00274, SWS\_WdgM\_00295, SWS\_WdgM\_00297, SWS\_WdgM\_00331

SWS\_WdgM\_00246, SWS\_WdgM\_00252, SWS\_WdgM\_00271, SWS\_WdgM\_00273, SWS\_WdgM\_00274, SWS\_WdgM\_00295, SWS\_WdgM\_00297, SWS\_WdgM\_00331

SWS\_WdgM\_00148, SWS\_WdgM\_00150

SWS\_WdgM\_CONSTR\_06500

SWS\_WdgM\_00083

SWS\_WdgM\_00145

SWS\_WdgM\_00223

SWS\_WdgM\_00150

SWS\_WdgM\_00223

37 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

allowing the Update temporal program flow

shall set the triggering condition during inactive

shall support Post build time and mode dependent selectable configuration sets for the Watchdog

shall report failure of temporal or program flow

shall provide the indication of failed temporal

shall reset the triggering condition in the Watchdog Driver in Case of temporal

shall be able to notify the software of an upcoming

configure a delay before provoking a watchdog reset

shall be able to immediately

shall check the correct sequence of code execution

shall provide a service allowing the Update logical program flow monitoring

shall provide the indication of failed logical monitoring

shall reset reset the triggering condition in the Watchdog Driver in Case of logical program flow

in supervised entities

monitoring to DEM

monitoring

monitoring

Manager

SRS\_ModeMgm\_09143 The Watchdog Manager

SRS\_ModeMgm\_09158 The Watchdog Manager

SRS\_ModeMgm\_09159 The Watchdog Manager

SRS\_ModeMgm\_09160 The Watchdog Manager

SRS\_ModeMgm\_09161 The Watchdog Manager

failure

watchdog reset

reset the MCU

SRS\_ModeMgm\_09162 The Watchdog Manager

SRS\_ModeMgm\_09163 It shall be possible to

SRS\_ModeMgm\_09169 The Watchdog Manager

SRS\_ModeMgm\_09221 The Watchdog Manager

SRS\_ModeMgm\_09222 The Watchdog Manager

SRS\_ModeMgm\_09225 The Watchdog Manager

SRS\_ModeMgm\_09226 The Watchdog Manager

violation

monitoring

SWS\_WdgM\_00264

38 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

SRS\_ModeMgm\_09232 The Watchdog Manager

shall provide a service to cause a watchdog reset

39 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

<span id="page-38-0"></span>**7 Functional Specification**

The available *Supervision Functions* are:

one from *Logical Supervision*).

correct/incorrect result.

Start Checkpoint.

*External* or *Internal Graph*.

reporting of *Start Checkpoint*.

reporting of *Start Checkpoint*

result.

 *Alive Supervision* (see Chapter [7.2.1\)](#page-51-1) *Deadline Supervision* (see Chapter [7.2.2\)](#page-55-0) *Logical Supervision* (see Chapter [7.2.3\)](#page-60-0)

**7.1 Interaction of Supervision Functions**

<span id="page-38-1"></span>the Watchdog Manager module.

<span id="page-38-2"></span>**7.1.1 Overview**

combination of them.

This chapter presents the specification details of the internal functional behavior of

*Supervised Entities* are the units of supervision for the Watchdog Manager module. Each *Supervised Entity* can be supervised by a different *Supervision Function* or a

Each of three *Supervision Functions* results with a list of Results of *Supervision Function* for each *Supervised Entity* (highlighted in **Blue** on [Figure 1\)](#page-40-0), where each *Result* is either correct or incorrect. At Watchdog Manager initialization, all the R*esults* are set to correct. This means that for every *Supervised Entity* there are three partial results (one from *Alive Supervision*, one from *Deadline Supervision* and

In a given *Mode*, each *Supervised Entity* may have zero, one or more *Alive Supervisions* (WdgMAliveSupervision), each having one correct/incorrect

In a given *Mode*, each *Supervised Entity* may have zero, one or more *Deadline Supervisions* (WdgMDeadlineSupervision), each having one

Note: *Deadline Supervision* is the combination of the mechanisms for detection of: *early arrivals: End Checkpoint* reported before WdgMDeadlineMin since

*delays*: *End Checkpoint* reported after WdgMDeadlineMax since reporting of

*timeouts*: *End Checkpoint* not reported even after WdgMDeadlineMax since

In a given *Mode*, each *Supervised Entity* may have zero, one or more *Logical Supervision*s (i.e. *Graphs*) configured (WdgMExternalLogicalSupervision for one *External Graph*, a set of WdgMInternalTransition-s for one *Internal Graph*), each having one correct/incorrect result. Each *Logical Supervision* is for one

In case there are zero active supervisions in a given *Mode*, then Main Function sees

Based on the results of *Supervision Functions* (correct/incorrect), the *Local Supervision Status* of each *Supervised Entity* (highlighted in **Green** on [Figure 1\)](#page-40-0) is determined by means of the *Local Supervision Status* state machine (see Chapter

Based on *Local Supervision Status* of each *Supervised Entity*, the *Global Supervision Status* highlighted in **Red** on [Figure 1\)](#page-40-0) is determined by means of *Global Supervision* 

Based on the *Global Supervision Status*, the error handling (see Chapter [7.3\)](#page-68-0) and

no EXPIRED local status, so WdgIf\_SetTriggerCondition can be invoked.

[7.1.2\)](#page-42-0).

*Status* state machine (see Chapter [7.1.3\)](#page-47-0)*.*

watchdog handling (see Chapter [7.3\)](#page-68-0) take place.

40 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

For each SE

Alive Supervision of SE

Result of each Alive Supervision of SE (correct/incorrect)

Determine the Local Supervision Status of SE

Local Supervision Status of SE (state)

Determine Global Supervision Status

Global Supervision Status (state)

Handle errors

Set condition for HW watchdog triggering

SE context OS Scheduler context

WdgM\_CheckpointReached() WdgM\_MainFunction()

Deadline Supervision of SE (timeouts

Result of each Deadline Supervision of SE (correct/incorrect)

Alive Indication Counters

Result of each Logical Supervision of SE (correct/incorrect)

Deadline Supervision of SE (early arrivals and delays)

Increment Alive Indication Counter of Checkpoint

Logical Supervision of SE

41 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

The determination of supervision result for *Deadline Supervision* (timeout detection part) and *Alive Supervision* is executed within the function WdgM\_MainFunction.

result for one particular *Supervised Entity* only.

**Figure 1: Overview of Watchdog Manager Supervision**

<span id="page-40-0"></span>The determination of supervision result for *Deadline Supervision* (detection of early arrivals and delays) and *Logical Supervision* is executed within the function WdgM\_CheckpointReached. During one execution of this function, it updates the

42 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

To be able to continue *Alive Supervision* and *Deadline Supervision* (timeout detection part) even if a *Supervised Entity* had a deadlock, each WdgM\_MainFunction must

During one execution of this function, it updates the Results of *Deadline Supervision*

**[SWS\_WdgM\_00406]** ⌈The WdgM module shall start both the *Supervision Functions* (for all *Supervision Algorithms*, including *Supervision Reference Cycles*) and the Watchdog Handling during the first invocation of the WdgM\_MainFunction after the

Note: If the WdgM module is not initialized, its Main Function will return immediately without performing any functionality and without raising any errors (see [SWS\_BSW\_00037]). Also, the module cannot use RTE APIs before first invocation of the Main Function (see [SWS\_BSW\_00218]). Therefore, the first call of the Main Function after initialization should be considered as the starting point of the *Supervision Functions* and the resulting handling of the hardware watchdog instances (using the WdgIf module), to have consistent behavior as a Safety-related

**[SWS\_WdgM\_00407]** ⌈The WdgM module shall stop the *Supervision Functions* (for

all *Supervision Algorithms*) and Watchdog Handling in the WdgM\_DeInit. ⌋

**[SWS\_WdgM\_CONSTR\_06510]** ⌈The following shall be available for the operation

**[SWS\_WdgM\_CONSTR\_06511]** ⌈ It shall be ensured by the callers of WdgM module, that the functions WdgM\_DeInit, WdgM\_Init and WdgM\_SetMode are not

This can be achieved by the integrator by means of appropriate coordination of

**{DRAFT}** Note that, in the case of clustered software architecture (WdgMSwClusterSupport = ENABLE\_SW\_CLUSTER\_SUPPORT), the WdgM\_MainFunction instances in Applicative SWCLs can be called at any time, regardless of the concurrent invocation of the functions WdgM\_DeInit, WdgM\_Init

3. initialized WdgM - by invocation of WdgM\_Init() function, and

4. periodic invocation of WdgM\_MainFunction() function. ⌋()

(timeout detection part) and/or *Alive Supervision* for all *Supervised Entities*.

initialization of the module.⌋ (SRS\_BSW\_00450)

*Supervision Functions* of Watchdog Manager: 1. availability of initialized Wdg Interface,

invoked concurrently to the WdgM\_MainFunction.⌋()

2. availability of initialized OS,

initialization and task scheduling.

and WdgM\_SetMode in the Host SWCL.

Monitoring Mechanism.

(SRS\_BSW\_00450)

be mapped to the tasks which don't contain *Supervised Entities* to be supervised by

**[SWS\_WdgM\_CONSTR\_00275]** ⌈The OS task which is executing the main function WdgM\_MainFunction shall be separated from the OS task(s) calling any function

The *Local Supervision Status* state machine determines the status of the *Supervised* 

2. Current values of result of *Alive Supervision*, result of *Deadline Supervision*,

**[SWS\_WdgM\_00409] {DRAFT}** ⌈The *Local Supervision Status* state machine shall be calculated in every call of the function WdgM\_MainFunction which the

**[SWS\_WdgM\_00410] {DRAFT}** ⌈ The state machine shall be initialized by the

The Watchdog Manager module provides a feature to provide fault tolerance (corresponding to the local supervision status WDGM\_LOCAL\_STATUS\_FAILED) for *Alive Supervision* for a configurable amount of (cumulative) time measured in multiples of the *Supervision Cycle* (*Supervision Cycle* is the period at which WdgM\_MainFunction is called), named *Failed Supervision Reference Cycles* (see configuration parameter WdgMFailedAliveSupervisionRefCycleTol). If this parameter is set to 0, then there is no tolerance for *Alive Supervision* and then *Alive Supervision* behaves in the same way as *Deadline Supervision* and *Logical Supervision*, where the first incorrect result causes the transition to

the WdgM\_MainFunction instance.

<span id="page-42-0"></span>**7.1.2 Local Supervision Status**

from a *Supervised Entity* under supervision.⌋()

*Entity*. This is done based on the following:

result of *Logical Supervision*.

Supervised Entity is belonging to.⌋()

WDGM\_LOCAL\_STATUS\_EXPIRED.

WdgMFailedAliveSupervisionRefCycleTol.

*Supervision Status* of each *Supervised Entity*.⌋()

function WdgM\_Init.⌋()

1. Previous value of the *Local Supervision Status*,

43 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

Note that, *Deadline* and *Logical Supervisions* will not be affected by

**[SWS\_WdgM\_00200]** ⌈The Watchdog Manager module shall track the *Local* 

WDGM\_LOCAL\_STATUS\_DEACTIVATED

(11)

(8)

44 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**[SWS\_WdgM\_00269]** ⌈If the function WdgM\_Init is successfully called, then for each *Supervised Entity* that is not referenced from the *Initial Mode* (WdgMInitialMode), the function WdgM\_Init shall set the *Local Supervision*

[Figure 2](#page-43-0) shows the state machine for *Local Supervision Status* of a *Supervised Entity*

WDGM\_LOCAL\_STATUS\_FAILED

**Figure 2: Local Supervision Status**

<span id="page-43-0"></span>For the transitions between the states of the *Local Supervision Status* the following

**[SWS\_WdgM\_00268]** ⌈If the function WdgM\_Init is successfully called, then for each *Supervised Entity* that is referenced from the *Initial Mode* (WdgMInitialMode) (i.e. each *Supervised Entity* that is activated in the *Initial Mode*), the function WdgM\_Init shall set the *Local Supervision Status* for this *Supervised Entity* to WDGM\_LOCAL\_STATUS\_OK. And the counter for *Failed Supervision Reference Cycles* shall be set to zero (0). (see Transition (10) in Figure 2).⌋(SRS\_BSW\_00101)

(9)

(12)

(4)

(7)

with all possible states.

(1)

WDGM\_LOCAL\_STATUS\_OK

(10)

(3)

(6)

(5)

WDGM\_LOCAL\_STATUS\_EXPIRED

(2)

rules apply:

*Status* for this *Supervised Entity* to WDGM\_LOCAL\_STATUS\_DEACTIVATED (see

If the function WdgM\_Init is successfully called and the parameter WdgMInitialMode [\[ECUC\\_WdgM\\_00336\]](#page-135-2) of this *Supervised Entity* in WdgMInitialMode is **not** configured to WDGM\_LOCAL\_STATUS\_OK then the Watchdog Manager module shall set the *Local Supervision Status* for this *Supervised Entity* to WDGM\_LOCAL\_STATUS\_DEACTIVATED. (see Transition (11) in [Figure](#page-43-0) 

**[SWS\_WdgM\_00201]** ⌈If all values in three sets of results of *Supervision* (results of *Alive Supervision*, results of *Deadline Supervision*, results of *Logical Supervision*) for the *Supervised Entity* are correct and the *Supervised Entity* was in *Local Supervision Status* WDGM\_LOCAL\_STATUS\_OK, then the function WdgM\_MainFunction shall keep the *Supervised Entity* in the *Local Supervision* 

**[SWS\_WdgM\_00202]** ⌈If the *Supervised Entity* was in *Local Supervision Status*

1. (At least one result of *Alive Supervision* of the *Supervised Entity* is incorrect and a *Failure Tolerance* of zero is configured (see configuration parameter WdgMFailedAliveSupervisionRefCycleTol

2. If the result of at least one *Deadline Supervision* of the *Supervised Entity* or the result of at least one *Logical supervision* of the *Supervised Entity* is

THEN the function WdgM\_MainFunction shall change the *Local Supervision Status*

The below requirements show the important difference of *Alive Supervision* versus *Deadline* and *Logical Supervision*: The *Alive Supervision* has an error tolerance for

**[SWS\_WdgM\_00203]** ⌈If the *Supervised Entity* was in *Local Supervision Status*

1. (If the result of at least one *Alive Supervision* of the *Supervised Entity* is incorrect and a *Failure Tolerance* greater than zero is configured (see configuration parameter WdgMFailedAliveSupervisionRefCycleTol

2. If all the results of *Deadline Supervision* of the *Supervised Entity* and all results of *Logical Supervision* of the *Supervised Entity* are correct),

to WDGM\_LOCAL\_STATUS\_EXPIRED (see Transition (2) in [Figure 2\)](#page-43-0).⌋()

*Status* WDGM\_LOCAL\_STATUS\_OK (see Transition (1) in [Figure 2\)](#page-43-0).⌋()

Transition (11) in Figure 2).

[2\)](#page-43-0)⌋(SRS\_BSW\_00101)

WDGM\_LOCAL\_STATUS\_OK AND:

[\[ECUC\\_WdgM\\_00327\]](#page-148-2)) OR

incorrect),

failed reference cycles.

WDGM\_LOCAL\_STATUS\_OK AND:

[\[ECUC\\_WdgM\\_00327\]](#page-148-2)) AND

45 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

46 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**[SWS\_WdgM\_00206]** ⌈If the *Supervised Entity* was in *Local Supervision Status*

THEN the function WdgM\_MainFunction shall change the *Local Supervision Status* to WDGM\_LOCAL\_STATUS\_FAILED and increment the counter for *Failed* 

**[SWS\_WdgM\_00204]** ⌈If the *Supervised Entity* was in *Local Supervision Status*

1. (If the result of at least one *Alive Supervision* is incorrect and the counter for *failed supervision reference cycles* is less than the configured *Failure Tolerance* (see parameter WdgMFailedAliveSupervisionRefCycleTol

2. If all the results of *Deadline Supervisions* of the *Supervised Entity* and all the

result of *Logical Supervision* of the *Supervised Entity* are correct),

THEN the function WdgM\_MainFunction shall keep the *Local Supervision Status* in WDGM\_LOCAL\_STATUS\_FAILED and increment the counter for *Failed Supervision* 

**[SWS\_WdgM\_00300]** ⌈If the *Supervised Entity* was in *Local Supervision Status*

and the counter for *Failed Supervision Reference Cycles* is > 1) AND

result of *Logical Supervision* of the *Supervised Entity* are correct),

*Supervision Reference Cycles* (see Transition (4) in [Figure 2\)](#page-43-0).⌋()

THEN the function WdgM\_MainFunction shall keep the *Local Supervision Status* in WDGM\_LOCAL\_STATUS\_FAILED and decrement the counter for *Failed* 

**[SWS\_WdgM\_00205]** ⌈If the *Supervised Entity* was in *Local Supervision Status*

1. (If all the results of *Alive Supervision* of the *Supervised Entity* are correct and the counter for *Failed Supervision Reference Cycles* equals 1) AND

2. If all the results of *Deadline Supervisions* of the *Supervised Entity* and all the

results of *Logical Supervision* of the *Supervised Entity* are correct),

THEN the function WdgM\_MainFunction shall change the *Local Supervision Status* to WDGM\_LOCAL\_STATUS\_OK and decrement the counter for *Failed Supervision* 

1. (If all the results of *Alive Supervision* of the *Supervised Entity* are correct

2. If all the result of *Deadline Supervision* of the *Supervised Entity* and all the

*Supervision Reference Cycles* (see Transition (3) in [Figure 2\)](#page-43-0).⌋()

WDGM\_LOCAL\_STATUS\_FAILED AND:

[\[ECUC\\_WdgM\\_00327\]](#page-148-2)) AND

WDGM\_LOCAL\_STATUS\_FAILED AND:

WDGM\_LOCAL\_STATUS\_FAILED AND:

WDGM\_LOCAL\_STATUS\_FAILED AND:

*Reference Cycles* (see Transition (5) in [Figure 2\)](#page-43-0).⌋()

*Reference Cycles* (see Transition (4) in [Figure 2\)](#page-43-0).⌋()

1. (If at least one result of *Alive Supervision* is incorrect and the counter for *Failed Supervision Reference Cycles* is equal to the configured *Failure Tolerance* (see configuration parameter WdgMFailedAliveSupervisionRefCycleTol [\[ECUC\\_WdgM\\_00327\]](#page-148-2))

2. If at least one result of *Deadline Supervision* of the *Supervised Entity* or at least one the result of *Logical Supervision* of the *Supervised Entity* is

THEN the function WdgM\_MainFunction shall change the *Local Supervision Status*

**[SWS\_WdgM\_00207]** ⌈If the *Supervised Entity* was in *Local Supervision Status* WDGM\_LOCAL\_STATUS\_OK and if a call of WdgM\_SetMode switches to a mode which deactivates the *Supervised Entity* (see [\[SWS\\_WdgM\\_00283\]](#page-74-0)), then the Watchdog Manager module shall change the *Local Supervision Status* to

**[SWS\_WdgM\_00291]** ⌈If the *Supervised Entity* was in *Local Supervision Status* WDGM\_LOCAL\_STATUS\_FAILED and if a call of WdgM\_SetMode switches to a mode in which the *Supervised Entity* is Deactivated (see [\[SWS\\_WdgM\\_00283\]](#page-74-0)), then the Watchdog Manager module shall change the *Local Supervision Status* to

Note that the above requirement is only applicable for the WDGM\_LOCAL\_STATUS\_FAILED status, but not for

**[SWS\_WdgM\_00208]** ⌈If the *Supervised Entity* was in the *Local Supervision Status* WDGM\_LOCAL\_STATUS\_DEACTIVATED, the functions WdgM\_CheckpointReached and WdgM\_MainFunction shall not perform any *Supervision Functions* for this *Supervised Entity* and keep the *Local Supervision Status* in the state WDGM\_LOCAL\_STATUS\_DEACTIVATED. (see Transition (8) in

**[SWS\_WdgM\_00209]** ⌈If the *Supervised Entity* was in *Local Supervision Status* WDGM\_LOCAL\_STATUS\_DEACTIVATED and if a call of WdgM\_SetMode switches to a mode in which the *Supervised Entity* is active (see [\[SWS\\_WdgM\\_00282\]](#page-73-3)), then the Watchdog Manager module shall change the *Local Supervision Status* to WDGM\_LOCAL\_STATUS\_OK. And the counter for *Failed Supervision Reference* 

to WDGM\_LOCAL\_STATUS\_EXPIRED (see Transition (6) in [Figure 2\)](#page-43-0).⌋()

WDGM\_LOCAL\_STATUS\_DEACTIVATED (see Transition (7) in [Figure 2\)](#page-43-0).⌋()

WDGM\_LOCAL\_STATUS\_DEACTIVATED (see Transition (12) in [Figure 2\)](#page-43-0).⌋()

OR

incorrect),

WDGM\_LOCAL\_STATUS\_EXPIRED.

[Figure 2\)](#page-43-0)⌋()

47 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Cycles* shall be set to zero (0). (see Transition (9) in [Figure 2\)](#page-43-0)⌋()

48 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**[SWS\_WdgM\_00387]** ⌈ *Global Supervision Status* shall be statically initialized with

Based on the *Local Supervision Status* of all *Supervised Entities*, the *Global* 

The *Global Supervision Status* has similar values as the *Local Supervision Status*. The main differences are the addition of the WDGM\_GLOBAL\_STATUS\_STOPPED

value. [Figure 3](#page-47-1) shows the values and transitions between them.

WDGM\_GLOBAL\_STATUS\_FAILED

(5)

(9)

(2)

(3)

(4)

(8)

**Figure 3: Global Supervision Status**

<span id="page-47-1"></span>**[SWS\_WdgM\_00213]** ⌈The Watchdog Manager module shall have one *Global* 

*Supervision Status* for the whole monitored software.⌋(SRS\_ModeMgm\_09112)

WDGM\_GLOBAL\_STATUS\_DEACTIVATED (see Transition (18) in Figure 4). ⌋()

(15)

(7)

WDGM\_GLOBAL\_STATUS\_EXPIRED

(9)

(16)

WDGM\_GLOBAL\_STATUS\_STOPPED

(7)

(12)

<span id="page-47-0"></span>**7.1.3 Global Supervision Status**

*Supervision Status* is computed.

WDGM\_GLOBAL\_STATUS\_OK

(14)

(13)

(1)

(12)

WDGM\_GLOBAL\_STATUS\_DEACTIVATED

(18)

AUTOSAR CP R21-11

(17)

(8)

49 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

The Watchdog Manager module provides a feature to postpone the error reaction (the error reaction being not setting a correct trigger condition) for a configurable amount of time measured in multiples of the *Supervision Cycle*, named *Expired Supervision Tolerance* (see configuration parameter

The *Expired Supervision Tolerance* is implemented within the state machine of the *Global Supervision Status*. The defined state machine is in the state

**[SWS\_WdgM\_00214] {DRAFT}** ⌈The function WdgM\_MainFunction shall calculate the *Global Supervision Status* in every *Main Function Period*. The function shall compute the *Global Supervision Status* after computation of every *Local Supervision* 

The cyclic update of *Global Supervision Status* is necessary to trigger the timely transition from WDGM\_GLOBAL\_STATUS\_EXPIRED to

**{DRAFT}** Note that, in case of clustered software architecture, multiple WdgM\_MainFunction instances may exist. In this case, Global Supervision Status

**[SWS\_WdgM\_00285]** ⌈If the function WdgM\_Init [SWS\_WdgM\_00151] was successfully called then the function shall change the *Global Supervision Status* to WDGM\_GLOBAL\_STATUS\_OK. And the *Expired Cycle Counter* shall be set to zero

**[SWS\_WdgM\_00286]** ⌈If the *Global Supervision Status* was WDGM\_GLOBAL\_STATUS\_OK and the function WdgM\_DeInit [SWS\_WdgM\_00261] is successfully called, then the function shall change the *Global Supervision Status* to WDGM\_GLOBAL\_STATUS\_DEACTIVATED (see

It has to be considered carefully that a deactivation of WdgM when it is in states WDGM\_GLOBAL\_STATUS\_EXPIRED or WDGM\_GLOBAL\_STATUS\_STOPPED

**[SWS\_WdgM\_00078]** ⌈If the *Global Supervision Status* was WDGM\_GLOBAL\_STATUS\_OK and the *Local Supervision Status* of all *Supervised Entities* are either WDGM\_LOCAL\_STATUS\_OK or WDGM\_LOCAL\_STATUS\_DEACTIVATED then the function WdgM\_MainFunction

WdgMExpiredSupervisionCycleTol [\[ECUC\\_WdgM\\_00329\]](#page-137-1)).

can be updated every call of any WdgM\_MainFunction instance.

(0). (see Transition (13) in Figure 4).⌋(SRS\_BSW\_00101)

Transitions (14), (15), (16) and (17) in Figure 4).⌋()

can hinder error reporting or error reaction.

Following rules shall be used to calculate the *Global Supervision Status*:

*Status*.⌋(SRS\_ModeMgm\_09112)

WDGM\_GLOBAL\_STATUS\_STOPPED.

WDGM\_GLOBAL\_STATUS\_EXPIRED while the blocking is postponed.

shall keep the *Global Supervision Status* WDGM\_GLOBAL\_STATUS\_OK (see

**[SWS\_WdgM\_00076]** ⌈If the *Global Supervision Status* was WDGM\_GLOBAL\_STATUS\_OK, the *Local Supervision Status* of at least one *Supervised Entity* is WDGM\_LOCAL\_STATUS\_FAILED, and no *Supervised Entity* is in *Local Supervision Status* WDGM\_LOCAL\_STATUS\_EXPIRED, then the function WdgM\_MainFunction shall change the *Global Supervision Status* to WDGM\_GLOBAL\_STATUS\_FAILED (see Transition (2) in [Figure](#page-47-1) 

The Watchdog Manager module supports a feature to delay the error reaction (switching to WDGM\_LOCAL\_STATUS\_EXPIRED) for a configurable amount of time. This could be used to allow clean-up activities before a watchdog reset, e.g.

**[SWS\_WdgM\_00215]** ⌈If the *Global Supervision Status* was WDGM\_GLOBAL\_STATUS\_OK, the *Local Supervision Status* of at least one *Supervised Entity* is WDGM\_LOCAL\_STATUS\_EXPIRED, and the *Expired Supervision Tolerance* is configured to a value larger than zero (see configuration parameter WdgMExpiredSupervisionCycleTol [\[ECUC\\_WdgM\\_00329\]](#page-137-1)), then function WdgM\_MainFunction shall change the *Global Supervision Status* to WDGM\_GLOBAL\_STATUS\_EXPIRED. And increment the *Expired Cycle Counter*.

**[SWS\_WdgM\_00216]** ⌈If the *Global Supervision Status* was WDGM\_GLOBAL\_STATUS\_OK, the *Local Supervision Status* of at least one *Supervised Entity* is WDGM\_LOCAL\_STATUS\_EXPIRED, and the *Expired Supervision Tolerance* is configured to zero (see configuration parameter WdgMExpiredSupervisionCycleTol [\[ECUC\\_WdgM\\_00329\]](#page-137-1)), then the function WdgM\_MainFunction shall change the *Global Supervision Status* to

**[SWS\_WdgM\_00217]** ⌈If the *Global Supervision Status* was WDGM\_GLOBAL\_STATUS\_FAILED, the *Local Supervision Status* of at least one *Supervised Entity* is WDGM\_LOCAL\_STATUS\_FAILED, and no *Supervised Entity* is in *Local Supervision Status* WDGM\_LOCAL\_STATUS\_EXPIRED, then function WdgM\_MainFunction shall remain in *Global Supervision Status*

WDGM\_GLOBAL\_STATUS\_STOPPED (see Transition (4) in [Figure 3\)](#page-47-1).⌋()

WDGM\_GLOBAL\_STATUS\_FAILED. (see Transition (5) in [Figure 3\)](#page-47-1)⌋()

Transition (1) in [Figure 3\)](#page-47-1).⌋(SRS\_ModeMgm\_09112)

[3\)](#page-47-1).⌋(SRS\_ModeMgm\_09112)

writing the error cause, writing NVRAM data.

(see Transition (3) in [Figure 3\)](#page-47-1).⌋(SRS\_ModeMgm\_09163)

50 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**[SWS\_WdgM\_00218]** ⌈If the *Global Supervision Status* was WDGM\_GLOBAL\_STATUS\_FAILED and the *Local Supervision Status* of all *Supervised Entities* is either WDGM\_LOCAL\_STATUS\_OK or WDGM\_LOCAL\_STATUS\_DEACTIVATED then function WdgM\_MainFunction

shall change the *Global Supervision Status* to WDGM\_GLOBAL\_STATUS\_OK (see

**[SWS\_WdgM\_00077]** ⌈If the *Global Supervision Status* was WDGM\_GLOBAL\_STATUS\_FAILED, the *Local Supervision Status* of at least one *Supervised Entity* is WDGM\_LOCAL\_STATUS\_EXPIRED, and the *Expired Supervision Tolerance* is configured to a value larger than zero (see configuration parameter WdgMExpiredSupervisionCycleTol [\[ECUC\\_WdgM\\_00329\]](#page-137-1)), then function WdgM\_MainFunction shall change the *Global Supervision Status* to WDGM\_GLOBAL\_STATUS\_EXPIRED. And increment the *Expired Cycle Counter*. (see Transition (7) in [Figure 3\)](#page-47-1).⌋(SRS\_ModeMgm\_09112, SRS\_ModeMgm\_09163)

**[SWS\_WdgM\_00117]** ⌈If the *Global Supervision Status* was WDGM\_GLOBAL\_STATUS\_FAILED, the *Local Supervision Status* of at least one *Supervised Entity* is WDGM\_LOCAL\_STATUS\_EXPIRED, and the *Expired Supervision Tolerance* is configured to zero (see configuration parameter WdgMExpiredSupervisionCycleTol [\[ECUC\\_WdgM\\_00329\]](#page-137-1)), then function WdgM\_MainFunction shall change the *Global Supervision Status* to WDGM\_GLOBAL\_STATUS\_STOPPED (see Transition (8) in [Figure](#page-47-1) 

**[SWS\_WdgM\_00219]** ⌈If the *Global Supervision Status* was WDGM\_GLOBAL\_STATUS\_EXPIRED, the *Local Supervision Status* of at least one *Supervised Entity* is WDGM\_LOCAL\_STATUS\_EXPIRED, and the *Expired Cycle Counter* is less than the configured *Expired Supervision Tolerance* (see configuration parameter WdgMExpiredSupervisionCycleTol [\[ECUC\\_WdgM\\_00329\]](#page-137-1)), then function WdgM\_MainFunction shall keep *Global Supervision Status* WDGM\_GLOBAL\_STATUS\_EXPIRED and increment the *Expired Cycle Counter*

**[SWS\_WdgM\_00220]** ⌈If the *Global Supervision Status* was WDGM\_GLOBAL\_STATUS\_EXPIRED, the *Local Supervision Status* of at least one *Supervised Entity* is WDGM\_LOCAL\_STATUS\_EXPIRED, and the *Expired Cycle Counter* is equal to the configured *Expired Supervision Tolerance* (see configuration parameter WdgMExpiredSupervisionCycleTol [\[ECUC\\_WdgM\\_00329\]](#page-137-1)), then function WdgM\_MainFunction shall change the *Global Supervision Status* to WDGM\_GLOBAL\_STATUS\_STOPPED (see Transition (10) in [Figure](#page-47-1) 

(see Transition (9) in [Figure 3\)](#page-47-1).⌋(SRS\_ModeMgm\_09163)

Transition (6) in [Figure 3\)](#page-47-1).⌋()

[3\)](#page-47-1).⌋(SRS\_ModeMgm\_09112)

[3\)](#page-47-1).⌋(SRS\_ModeMgm\_09163)

Transition (11) in [Figure 3\)](#page-47-1).⌋()

51 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**[SWS\_WdgM\_00221]** ⌈If the *Global Supervision Status* was WDGM\_GLOBAL\_STATUS\_STOPPED, then function WdgM\_MainFunction shall remain in *Global Supervision Status* WDGM\_GLOBAL\_STATUS\_STOPPED (see

52 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

To provide *Alive Supervision*, the *Checkpoints* and their timing constraints need to be configured. The simplest configuration for *Alive Supervision* is one *Checkpoint*

<span id="page-51-2"></span>**[SWS\_WdgM\_00139]** ⌈If a call to WdgIf\_SetMode fails (see chapter [7.5.2\)](#page-72-0), function shall assume a global supervision failure and set the *Global Supervision Status* to WDGM\_GLOBAL\_STATUS\_STOPPED. (see Transition (12) in Figure 9)

This is the final state and the failure recovery mechanisms will be started. Usually a

**[SWS\_WdgM\_00413] {DRAFT}** ⌈ *Alive Supervision* and *Deadline Supervision* (timeout detection part) for each *Supervised Entity* shall be executed within the corresponding Main Function instance, which is identified by WdgMMainFunctionPartitionRef. ⌋ (SRS\_ModeMgm\_09112,

**[SWS\_WdgM\_00063] {DRAFT}** ⌈If the *Global Supervision Status* is not in the state WDGM\_GLOBAL\_STATUS\_DEACTIVATED, then the WdgM\_MainFunction() shall execute *Alive Supervision* according to the configured *Supervision* 

**[SWS\_WdgM\_00414] {DRAFT}** ⌈If the *Global Supervision Status* is not in the state WDGM\_GLOBAL\_STATUS\_DEACTIVATED, then the WdgM\_MainFunction() shall execute *Deadline Supervision* (timeout detection part) according to the

*Alive Supervision* is one of the *Supervision Functions* of the Watchdog Manager module. The *Alive Supervision* offers a mechanism to periodically check the execution reliability of one or several *Supervised Entities*. This mechanism supports

a check of cyclic timing constraints of independent *Supervised Entities*.

configured *Main Function Period*. ⌋(SRS\_ModeMgm\_09125)

<span id="page-51-0"></span>watchdog reset will occur after the hardware watchdog has expired.

⌋(SRS\_ModeMgm\_09110)

**7.2 Supervision Functions**

SRS\_ModeMgm\_09125)

*Cycle*.⌋(SRS\_ModeMgm\_09112)

<span id="page-51-1"></span>**7.2.1 Alive Supervision**

**7.2.1.1 Alive Supervision Configuration**

without any *Transitions*, as shown in [Figure 4.](#page-52-0)

53 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

SE3

**CP3-1**

WdgMExpectedAliveIndications

WdgMSupervisionReferenceCycle

**Figure 4: Simplest Alive Supervision Checkpoint Configuration**

<span id="page-52-0"></span>The above configuration provides backward compatibility to *Alive Supervision* as defined in versions before AUTOSAR Classic Platform R4.0.1, where each

Moreover, it is also possible to have more than one *Checkpoint* as shown in [Figure 5.](#page-53-0)

*Supervised Entity* could be supervised with one set of parameters only.

WdgMMaxMargin WdgMMinMargin

54 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**Figure 5: Multiple Checkpoints for Alive Supervision in one Supervised Entity**

<span id="page-53-0"></span>Each *Checkpoint* has its own set of *Alive Supervision Parameters*. *Transitions* are not used by *Alive Supervision*. Although each *Checkpoint* has its own parameters, it is the *Supervised Entity* for which status is determined based on the frequency of

SE3

**CP3-1**

WdgMExpectedAliveIndications

WdgMSupervisionReferenceCycle

WdgMExpectedAliveIndications

WdgMSupervisionReferenceCycle

WdgMExpectedAliveIndications

WdgMSupervisionReferenceCycle

**CP3-2**

**CP3-3**

WdgMMaxMargin WdgMMinMargin

WdgMMaxMargin WdgMMinMargin

WdgMMaxMargin WdgMMinMargin

*Checkpoints*.

The parameters of the *Alive Supervision* (see WdgMAliveSupervision) depend on the Watchdog Manager *Mode* and are defined for per *Checkpoint* (and not globally

None, some, or all of the *Checkpoints* of a *Supervised Entity* can be configured for *Alive Supervision* in a given *Mode*. Moreover, in each *Mode* the *Alive Supervision*

The WdgMExpectedAliveInidications [\[ECUC\\_WdgM\\_00311\]](#page-140-0) (EAI) specifies the amount of expected alive indications from a given *Checkpoint*, within a fixed

An acceptable negative variation (WdgMMinMargin [\[ECUC\\_WdgM\\_00312\]](#page-140-1)) and acceptable positive variation (WdgMMaxMargin [\[ECUC\\_WdgM\\_00313\]](#page-140-2)) can be

The Watchdog Manager module has to support a configurable amount of independent *Supervised Entities*. As a consequence, the following general issue has

**[SWS\_WdgM\_00085]** ⌈The Watchdog Manager module shall derive the required number of independent data resources to perform the *Alive Supervision* within the Watchdog Manager module from the number of *Supervised Entities*, number of

Examples of independent data resources in context of the Watchdog Manager module are: *Alive Counters*, *Supervision Cycles* counters, *Failed Supervision Reference Cycles* counters, *Expired Supervision Cycles* counters, *Local Supervision* 

To send an *Alive Indication*, a *Supervised Entity* invokes the function WdgM\_CheckpointReached, which results with incrementation of an *Alive Counter*

*Alive Supervision* is performed by counting the number of reports from *Supervised* 

This Supervision is executed by WdgM\_MainFunctions with configurable cycle times. The cyclic examination of the Counter of each *Checkpoint* of a *Supervised Entity* by the Main Function happens at every *Supervision Reference Cycle* (which is

The *Supervision Cycle* and *Supervision Reference Cycle* (see WdgMSupervisionReferenceCycle) are the properties of an *Alive Supervision* of

*Entities* (by WdgM\_CheckpointReached) during a configurable period.

WdgMModes and their WdgMAliveSupervisions.⌋(SRS\_ModeMgm\_09106)

for the whole *Supervised Entity*).

period of *Supervision Cycles*.

configured.

*Status*.

for the *Checkpoint*.

to be considered.

options of *Checkpoints* can be different.

**7.2.1.2 Alive Supervision Algorithm**

a multiple of *Supervision Cycle*).

a *Checkpoint* in a given Watchdog Manager *Mode*.

55 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**[SWS\_WdgM\_00098]** ⌈The function WdgM\_MainFunction shall perform for each *Alive Supervision* (WdgMAliveSupervision) configured in the active *Mode*, the

examination of the A*live Counter* of each *Checkpoint* of the *Supervised Entity*. The examination shall be done at the period WdgMSupervisionReferenceCycle of the corresponding *Alive Supervision*

Note: During the intermediate *Supervision Cycles of the Alive Supervision,* the function WdgM\_MainFunction does not perform the examination of *Alive Counters*.

**[SWS\_WdgM\_00074]** ⌈The function WdgM\_MainFunction shall examine an *Alive Counter* by checking if it is within the allowed tolerance (Expected – Min Margin; Expected + Max Margin) (see WdgMExpectedAliveIndications [\[ECUC\\_WdgM\\_00311\]](#page-140-0), WdgMMinMargin,

If any *Checkpoint* of a *Supervised Entity* fails the examination, then the result of A*live* 

**[SWS\_WdgM\_00115]** ⌈If the function WdgM\_MainFunction detects a deviation between the counted *Alive Indications* and the expected amount of *alive indications* [\[ECUC\\_WdgM\\_00311\]](#page-140-0) (including tolerance margins [\[ECUC\\_WdgM\\_00312\]](#page-140-1), [\[ECUC\\_WdgM\\_00313\]](#page-140-2)) for any *Checkpoint* of a *Supervised Entity*, then *Alive Supervision* at this *Supervision Reference Cycle* for this *Supervised Entity* shall be defined as incorrect. Otherwise, it shall be defined as correct.

If a *Checkpoint* is not Alive-Supervised in a mode, then it is ignored by Watchdog

**[SWS\_WdgM\_00083]** ⌈The function WdgM\_MainFunction shall not perform the examination of the *Alive Counter of a Checkpoint* if no corresponding *Alive Supervision* (WdgMAliveSupervision) is defined in the active Watchdog Manager

*Deadline Supervision* checks the timing constraints of non-cyclic *Supervised Entities*. In these *Supervised Entities*, a certain event happens and a following event happens within a given time span. This time span can have a maximum and minimum

(WdgMAliveSupervision).⌋(SRS\_ModeMgm\_09112)

*Supervision* for the *Supervised Entity* is set to incorrect.

*Mode*.⌋(SRS\_ModeMgm\_09112, SRS\_ModeMgm\_09143)

**7.2.2.1 Deadline Supervision Configuration**

WdgMMaxMargin)*.*⌋(SRS\_ModeMgm\_09112)

⌋(SRS\_ModeMgm\_09112)

<span id="page-55-0"></span>**7.2.2 Deadline Supervision**

deadline (time window).

Manager.

56 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

For every *Deadline Supervision*, two *Checkpoints* connected by a *Transition* are configured. The *Deadline* is attached to the *Transition* from the start *Checkpoint* to

the *End Checkpoint*. The simplest *Deadline Supervision* configuration contains two

SE4

CP4-1

CP4-2

**Figure 6: Simplest Deadline Supervision Configuration**

<span id="page-56-0"></span>More than one *Transition* can be defined in a *Supervised Entity*. The *Transitions* and *Checkpoints* do not have to form a closed graph. Since only the *Start* and *End Checkpoints* are considered by this *Supervision Function*, there can be independent

graphs, as shown in [Figure 7.](#page-57-0) Moreover, the *Checkpoints* can be chained.

+ WdgMDeadlineMin,+ WdgMDeadlineMax

*Checkpoints* and one *Transition*, as shown in [Figure 6.](#page-56-0)

57 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

CP4-3

CP4-4

+ WdgMDeadlineMin,+ WdgMDeadlineMax

58 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**[SWS\_WdgM\_00293]** ⌈The Watchdog Manager module shall derive the required number of independent data resources to perform the Deadline Supervision within

**Figure 7: Multiple Transitions for Deadline Supervision in one Supervised Entity**

The parameters of the *Deadline Supervision* (see WdgMDeadlineSupervision) depend on the Watchdog Manager *Mode* (WdgMMode) and are defined for per a set of two *Checkpoints*. None, some, or all of the *Checkpoints* of a *Supervised Entity* can

A *Deadline Supervision* is defined as a set of *Transitions* with time constraints. A *Transition* is defined as two references to two *Checkpoints*, called *Deadline Start Checkpoint* and *Deadline End Checkpoint* (WdgMDeadlineStartRef and WdgMDeadlineEndRef). A *Transition* has minimum and maximum time ( WdgMDeadlineMin [\[ECUC\\_WdgM\\_00317\]](#page-142-0), WdgMDeadlineMax

<span id="page-57-0"></span>The configuration of *Deadline Supervision* is similar to the one of *Alive Supervision*.

SE4

CP4-1

CP4-2

+ WdgMDeadlineMin,+ WdgMDeadlineMax

CP4-5

[\[ECUC\\_WdgM\\_00318\]](#page-142-1)).

be configured for *Deadline Supervision* in a given *Mode*.

+WdgMDeadlineMin, +WdgMDeadlineMax

the Watchdog Manager module from the number of *Supervised Entities*, number of

For each *Deadline Start Checkpoints* (i.e. *Checkpoint* referenced by WdgMDeadlineStartRef), Watchdog Manager has a timestamp variable storing

A timestamp variable for *Deadline Supervision* is obtained by reading OS tick. For

An OS counter can be shared between *Supervised Entities*, or a separate OS counter can be used for each *Supervised Entity* (implementation-specific). In case OS-Applications/partitioning is used and a counter is shared across *Supervised Entities* belonging to different OS-applications, then the list of allowed OS-Applications to access the counter needs to be configured

**[SWS\_WdgM\_CONSTR\_06513]** ⌈For each *Supervised Entity*, an OS counter shall be configured (see WdgMOSCounter, ECUC\_WdgM\_00361) if at least one *Deadline Supervision* is configured for the *Supervised Entity* in any of the Watchdog Manager

**[SWS\_WdgM\_CONSTR\_06514]** ⌈The OS counters for each *Supervised Entity* shall be configured to be accessible from the OsApplication which contains the *Supervised* 

**[SWS\_WdgM\_CONSTR\_06515]** ⌈The OS counters for each *Supervised Entity* shall be configured to be also accessible from the OsApplication which calls

**[SWS\_WdgM\_00373]** ⌈To determine the timestamp and to compute the timestamp differences, the function WdgM\_CheckpointReached shall use OS function GetElapsedValue, using as 1st parameter the CounterID that is configured for

To determine the timestamp and to compute the timestamp differences, the function WdgM\_CheckpointReached (for detection of both early arrivals and delays) and the function WdgM\_MainFunction (for detection of timeouts) shall use OS function GetElapsedValue, using as 1st parameter the CounterID that is configured for the *Supervised Entity* (see WdgMOSCounter, ECUC\_WdgM\_00361) ⌋

WdgM\_MainFunction, if WdgMEnableTimeoutDetection is set to true.⌋()

WdgMModes and their WdgMDeadlineSupervisions.⌋()

**7.2.2.2 Deadline Supervision Algorithm**

(OsCounterAccessingApplication).

*Modes*.⌋()

*Entity*.⌋()

the *Supervised Entity*.

(RS\_HM\_09235)

the time when that *Checkpoint* has been reached.

each *Supervised Entity,* an OS counter is configured.

59 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

60 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

timestamp of the corresponding *Deadline Start Checkpoint*.⌋()

**[SWS\_WdgM\_00229]** ⌈When the *Deadline End Checkpoint* is reached and this *Checkpoint* is referenced in the active *Mode*, and timestamp of the corresponding *Deadline Start Checkpoint* is <>0, then the function WdgM\_CheckpointReached shall measure the time difference between current timestamp and the corresponding *Deadline Start Checkpoint* timestamp. Then, the function shall clear (i.e. set to 0) the

The timestamps are in ticks. However, the Watchdog deadline configuration is in

**[SWS\_WdgM\_00374]** ⌈ For scaling of timestamp difference to the limit values (WdgMDeadlineMin and WdgMDeadlineMax) (see SWS\_WdgM\_00294), the function WdgM\_CheckpointReached (for detection of early arrivals and delays) and the function WdgM\_MainFunction (for detection of timeouts) shall use

During the initialization, all the timestamps of *Deadline Start Checkpoints* (i.e.

**[SWS\_WdgM\_00298]** ⌈The function WdgM\_Init shall for all Deadline Start

When a *Deadline Start Checkpoint* (i.e. *Checkpoint* referenced by WdgMDeadlineStartRef) is reached, a *Supervised Entity* invokes the function WdgM\_CheckpointReached, which results with the execution of *Deadline* 

**[SWS\_WdgM\_00228]** ⌈When the *Deadline Start Checkpoint* is reached and this *Checkpoint* is referenced in the active *Mode,* then the function WdgM\_CheckpointReached shall record the current timestamp under the timestamp of the reached *Deadline Start Checkpoint*. The current timestamp shall be used as the reference for examining the time of the corresponding *Deadline End* 

The function WdgM\_CheckpointReached shall determine the current timestamp by

SWS\_WdgM\_00228 means that the timestamp of the reached *Deadline Start Checkpoint* is overwritten by the current timestamp, regardless of the value (just before the overwriting) of the reached *Deadline Start Checkpoint.* Moreover, SWS\_WdgM\_00228 means that it is not considered as an error by *Deadline Supervision* if a given *Deadline Start Checkpoint* is reached several times without reaching the corresponding *Deadline End Checkpoint* (each time the timestamp is

*Checkpoint* referenced by WdgMDeadlineStartRef) are cleared – set to 0.

seconds. The scaling between ticks and seconds is configured in OS.

OsSecondsPerTick configuration parameter.⌋(RS\_HM\_09235)

*Checkpoints* set their timestamps to 0.⌋(SRS\_BSW\_00101)

*Supervision*.

*Checkpoint*.⌋()

just updated).

invoking the OS functions ()

61 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**[SWS\_WdgM\_00354]** ⌈When the *Deadline End Checkpoint* is reached and this *Checkpoint* is referenced in the active *Mode*, and timestamp of the corresponding *Deadline Start Checkpoint* is =0, then the function WdgM\_CheckpointReached

SWS\_WdgM\_00354 means that it is not considered as an error by *Deadline Supervision* if a given *Deadline End Checkpoint* is reached several times in a

**[SWS\_WdgM\_00294]** ⌈If the measured time difference (see SWS\_WdgM\_00229) is not within the minimum and the maximum limits (that is, the time difference is either less than WdgMDeadlineMin or greater than WdgMDeadlineMax), then the function WdgM\_CheckpointReached shall define the result of *Deadline Supervision* for this

Note: If the maximum limit (WdgMDeadlineMax) is configured with value 'INF', it is

**[SWS\_WdgM\_00299]** ⌈For any reported *Checkpoint* that is neither a *Deadline Start Checkpoint* nor a *Deadline End Checkpoint*, the function WdgM\_CheckpointReached [SWS\_WdgM\_00263] shall ignore this *Checkpoint*

**[SWS\_WdgM\_00403]** ⌈ If Deadline Timeout detection is enabled [i.e. WdgMEnableTimeoutDetection (ECUC\_WdgM\_00363) is set to 'true'] then, for all *Deadline Supervision*s configured in the active mode, if timestamp of the corresponding *Deadline Start Checkpoint* is <>0 (i.e. if the *Start Checkpoint* is reported but corresponding *End Checkpoint* is not yet reported), then the function WdgM\_MainFunction shall measure the time difference between current timestamp and the corresponding *Deadline Start Checkpoint* timestamp. If the measured time difference exceeds (is greater than) maximum limit (WdgMDeadlineMax), then the function WdgM\_MainFunction shall define the result of *Deadline Supervision* for the

Note: With this, it is possible to detect error in case *Deadline End Checkpoint* is

*Logical Supervision* checks if the code of *Supervised Entities* is executed in the

and not update the result of the *Deadline Supervision* for the *Supervised Entity*.⌋()

*Supervised Entity* as incorrect. Otherwise, it shall be defined as correct. ⌋()

not necessary to check whether time difference is greater than the limit.

*Supervised Entity* as incorrect. ⌋(RS\_HM\_09235)

**7.2.3 Logical Supervision**

correct sequence.

<span id="page-60-0"></span>never reached (timeout detection part of *Deadline Supervision*).

shall exit with success (without measuring the time difference).⌋()

sequence.

62 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**7.2.3.1 Logical Supervision Configuration**

which contains the *Checkpoints* CP0-0 to CP0-6.

Watchdog Manager module.

CP0-0 i = 0;

CP0-5 i++;

CP0-4

CP0-6 }

CP0-1 while(i < n) {

else

CP0-2 if (a[i] < b[i]) CP0-3 a[i] = b[i];

a[i] = 0;

For every *Logical Supervision*, there is a *Graph* of *Checkpoints* connected by *Transitions*. The *Graph* abstracts the behavior of the *Supervised Entity* for the

As an example for a *Supervised Entity*, let us consider the following code fragment,

This *Supervised Entity* can be represented by the *Graph* shown by [Figure 8.](#page-62-0)

63 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

SE0

CP0-0

CP0-1

CP0-2

CP0-3 CP0-4

CP0-5

CP0-6

**Figure 8: Example Control Flow Graph**

<span id="page-62-0"></span>A more abstract view of the *Supervised Entity* is given by the *Graph* shown in [Figure](#page-63-0) 

[9,](#page-63-0) where the *Checkpoint* CP0-1 represents the complete while loop.

64 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

SE0

CP0-0

CP0-1

CP0-6

**Figure 9: Abstracted Example Control Flow Graph**

<span id="page-63-0"></span>There are two types of *Graphs* for *Logical Supervision*. Firstly, there is an *Internal Graph*, in which all the *Checkpoints* belong to the same *Supervised Entity* and the

Second, there is an *External Graph*, in which at least two *Checkpoints* belong to different *Supervised Entities*. The *Checkpoints* are connected with *External* 

There are two types of *Graphs* for *Logical Supervision*. The main difference of the *Internal Graphs* and *External Graphs* is that an *Internal Graph* is a property of a *Supervised Entity* and is *Mode* independent (i.e. its structure does not change by switching *Watchdog Manager Mode*s, even though its supervision behavior can be

*Checkpoints* are connected by *Internal Transitions*.

*Transitions*.

65 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

Each *Graph* may have one or more *Initial Checkpoints*. *Initial Checkpoints* are

disabled if the *Supervised Entity* is disabled in a *Mode*), whereas an *External Graph*

The parameters of the *Logical Supervision* for *Internal Graphs* are *Internal Transitions* (see WdgMInternalTransition), which are contained in a *Supervised Entity* (WdgMSupervisedEntity). Each *Internal Transition* connects two *Checkpoints*. This means that all the modes share the same *Internal Transitions*. It is only possible to deactivate a *Supervised Entity* in a *Mode*, which makes its L*ogical* 

The parameters of the *External Graphs* (see WdgMExternalLogicalSupervision) are contained in a *Mode* (WdgMMode).

**[SWS\_WdgM\_00366]** ⌈The Watchdog Manager module shall derive the required number of independent data resources to perform the *Logical Supervision* within the Watchdog Manager module from the number of *Supervised Entities*, number of WdgMModes and their WdgMExternalLogicalSupervisions and

Immediately after initialization of the Watchdog Manager there has not yet been a *Checkpoint* reported, i.e. *Logical Supervision* for the *Supervised Entity* is inactive.

Each *Internal Graph* represents one *Logical Supervision*. Assuming N *Internal Graphs*, this means that a *Supervised Entity* has N results from *Logical Supervision* for the *Supervised Entity* (Note: currently N is limited up to one per *Supervised* 

Each *External Graph* represents one *Logical Supervision*, but it spans across possibly several *Supervised Entities*. Assuming M *External Graphs* that cross a *Supervised Entity*, this results with M results from the *Logical Supervision* for the

**[SWS\_WdgM\_00271]** ⌈The Watchdog Manager module shall maintain an *Activity* 

**[SWS\_WdgM\_00296]** ⌈The function WdgM\_Init shall set the *Activity Flag* for each

*Flag* for each *Graph*.⌋(SRS\_ModeMgm\_09221, SRS\_ModeMgm\_09222)

This information is held in the *Activity Flag* (one flag per *Graph*).

The *Checkpoints* exist irrespective if they are connected by any *Transitions*.

is *Mode* dependent.

*Supervision* of *Internal Transitions* inactive.

WdgMInternalTransitions.⌋()

*Entity)*.

*Supervised Entity*.

**7.2.3.2 Logical Supervision Algorithm**

*Graph* to false.⌋(SRS\_BSW\_00101)

*Checkpoints* with which a *Graph* can start.

Each *External Transition* connects two *Checkpoints*.

66 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

3. Else (i.e. *Activity Flag* is true, but at least one *Checkpoint* in this *Graph* was

To notify reaching a *Checkpoint*, a *Supervised Entity* invokes the function WdgM\_CheckpointReached, which results with execution of *Logical Supervision*

To verify if transitions are valid, the algorithm needs to store the most recently reached *Checkpoint*. For every *External* and *Internal Graph*, the Watchdog Manger

Because a *Checkpoint* can belong to multiple *Graph*s, the function WdgM\_CheckpointReached has to be able to identify to which *Graph*(s) a

**[SWS\_WdgM\_00295] {DRAFT}** ⌈The Watchdog Manager module shall identify to

which *Graph*(s) each *Checkpoint* belongs.⌋(SRS\_ModeMgm\_09221,

**[SWS\_WdgM\_00246] {DRAFT}** ⌈The function WdgM\_CheckpointReached shall store the *Checkpoint* that has been most recently reported by a *Supervised Entity*, for

If the *Activity Flag* for a *Graph* is true, the function WdgM\_CheckpointReached checks for each new *Checkpoint* if the *Transition* between the stored *Checkpoint* and the newly reported *Checkpoint* is allowed.⌋(SRS\_ModeMgm\_09221,

**[SWS\_WdgM\_00274]** ⌈The function WdgM\_CheckpointReached [SWS\_WdgM\_00263] shall verify if the reported *Checkpoint* belonging to an *Internal* 

1. If the *Activity Flag* for the *Graph* of the reported *Checkpoint* is false, then:

2. Else if *Activity Flag* is true and all previously called *Checkpoints* of this *Graph*

a. If the *Checkpoint* is an *Initial Checkpoint* (WdgMInternalCheckpointInitialRef) the result of *Logical Supervision* for the *Supervised Entity* is correct, otherwise

a. If the reported *Checkpoint* is a successor of the stored *Checkpoint* within the *Graph* of the reported *Checkpoint* (this means there is an WdgMInternalTransition with WdgMInternalTransitionSourceRef and WdgMInternalTransitionDestRef), then the result of this *Logical Supervision* of the *Supervised Entity* is correct, otherwise

each *Graph* (see WdgM\_CheckpointReached [SWS\_WdgM\_00263]).

algorithm.

*Checkpoint* belongs.

SRS\_ModeMgm\_09222)

SRS\_ModeMgm\_09222)

stores the most recently reached *Checkpoint*.

*Graph* is a correct one by the following checks:

incorrect.

incorrect.

were called in the right sequence, then:

previously called in a wrong sequence):

a. The result of this *Logical Supervision* of the *Supervised Entity* keeps

a. If the *Checkpoint* is an *Initial Checkpoint* (WdgMExternalCheckpointInitialRef), then the result of this *Logical Supervision* within the S*upervised Entity* of the reported

a. If the reported *Checkpoint* is a successor of the stored *Checkpoint* within the *Graph* of the reported *Checkpoint* (this means there is an WdgMExternalTransition with WdgMExternalTransitionSourceRef and WdgMExternalTransitionDestRef), then the result of this *Logical Supervision* for *Supervised Entity* of the reported *Checkpoint* is

incorrect.⌋(SRS\_ModeMgm\_09221, SRS\_ModeMgm\_09222)

**[SWS\_WdgM\_00252]** ⌈The function WdgM\_CheckpointReached [SWS\_WdgM\_00263] shall verify if the reported *Checkpoint* belonging to an *External*

1. If the *Activity Flag* for the *Graph* of the reported *Checkpoint* is false, then:

2. Else if *Activity Flag* is true and all previously called *Checkpoints* of this *Graph*

3. Else (i.e. *Activity Flag* is true, but at least one *Checkpoint* in this *Graph* was

The above requirement means that in case of an incorrect *External Transition*, the *Supervised Entity* that is considered as erroneous is the one that reported the

If a Checkpoint is one of the initial *Checkpoints* of a *Graph*, then the *Graph* is set as

**[SWS\_WdgM\_00273]** ⌈If the function WdgM\_CheckpointReached determines that the result of the *Logical Supervision* for the given *Checkpoint* is correct, and the *Checkpoint* is defined as an initial one, then the function WdgM\_CheckpointReached shall set the *Activity Flag* of the corresponding *Graph*

incorrect *Checkpoint*.⌋(SRS\_ModeMgm\_09221, SRS\_ModeMgm\_09222)

a. The result of this *Logical Supervision* of the *Supervised Entity* keeps

A similar check takes place for *Checkpoints* belonging to *External Graphs*.

*Checkpoint* is correct, otherwise incorrect.

*Graph* is a correct one by the following checks:

were called in the right sequence, then:

correct, otherwise incorrect.

to true.⌋(SRS\_ModeMgm\_09221, SRS\_ModeMgm\_09222)

The reverse applies for the *Final Checkpoint*.

previously called in a wrong sequence):

incorrect.

active.

67 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**[SWS\_WdgM\_00331]** ⌈If the function WdgM\_CheckpointReached determines that the result of the *Logical Supervision* for the given *Checkpoint* is correct, and the *Checkpoint* is defined as a final one, then the function WdgM\_CheckpointReached

68 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

shall set the *Activity Flag* of the corresponding *Graph* to

As a result, after the report from a *Final Checkpoint*, the correct reports within the same *Graph* are only from *Initial Checkpoint*s (Note: for an evaluation of the *Graph*, any reports from the Checkpoints not belonging to the *Graph* are ignored, see

A *Checkpoint* can belong to multiple *Graphs* (can be a combination of *Internal* and *External Graph*s). This means that both the check defined in **SWS\_WdgM\_00274** and the one in **SWS\_WdgM\_00252** can be executed simultaneously, and also means that, in any execution of WdgM\_CheckpointReached and if the reported checkpoint belongs to any *Internal* or *External Graphs*, the function can set the result of *Logical Supervision* for each corresponding *Supervised Entity* to correct (for all

If the reported *Checkpoint* does not belong to any *Graph*, then the result of *Logical Supervision* is not be updated. This is because the *Checkpoint* may be used by other

**[SWS\_WdgM\_00297]** ⌈For any reported *Checkpoint* that does not belong to any *Graph*, the function WdgM\_CheckpointReached [SWS\_WdgM\_00263] shall ignore it and not update the result of the *Logical Supervision* for the *Supervised* 

belonging *Graph*s) or incorrect (for all or a part of belonging *Graph*s).

false.⌋(SRS\_ModeMgm\_09221, SRS\_ModeMgm\_09222)

**SWS\_WdgM\_00297**).

*Supervision Functions* (*Alive* or *Deadline*).

*Entity*.⌋(SRS\_ModeMgm\_09221, SRS\_ModeMgm\_09222)

69 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

Manager module to request a restart/shutdown of the corresponding partition.⌋()

<span id="page-68-0"></span>**7.3 Error Handling / Failure Recovery**

**7.3.1 RTE Mode Mechanism Notifications**

<span id="page-68-1"></span>*Entity* to a global reset of the ECU.

actions based on that error entry.

SRS\_ModeMgm\_09159)

partition.

<span id="page-68-3"></span>**7.3.3 Partition Shutdown / Restart {OBSOLETE}**

[\[SWS\\_WdgM\\_00198\]](#page-121-1)).

The Watchdog Manager module initiates a number of mechanisms to recover from supervision failures. These range from local error recovery within the *Supervised* 

The Watchdog Manager module informs SW-Cs and CDDs about supervision failures via the RTE Mode mechanism. The SW-C and CDDs can then take its actions to recover from that failure. (see [\[SWS\\_WdgM\\_00197\]](#page-121-0),

The Watchdog Manager module registers an entry with the Diagnostic Event Manager (DEM) when Watchdog Manages reaches the state WDGM\_GLOBAL\_STATUS\_STOPPED. An SW-C or a CDD can take recovery

**[SWS\_WdgM\_00129]** ⌈Within the first call of WdgM\_MainFunction after WdgM\_Init and when the reset-cause was that in the previous operation cycle the *Global Supervision Status* had reached WDGM\_GLOBAL\_STATUS\_STOPPED and if the parameter WDGM\_E\_SUPERVISION is configured, the Watchdog Manager module shall report an error status FAILED for WDGM\_E\_SUPERVISION to the DEM.⌋ (SRS\_BSW\_00339, SRS\_BSW\_00458, SRS\_BSW\_00469, SRS\_BSW\_00470,

**{OBSOLETE}** If the Watchdog Manager module detects a supervision failure for a *Supervised Entity* that is located in a non-trusted partition it can restart/shutdown that

**[SWS\_WdgM\_00225] {OBSOLETE}** ⌈If the *Local Supervision Status* of a *Supervised Entity* changes to WDGM\_LOCAL\_STATUS\_FAILED and this *Supervised Entity* has a corresponding OS Application configured (see configuration parameter WdgMEcucPartitionRef), then the Watchdog Manager module shall call the API function BswM\_WdgM\_RequestPartitionReset of the Basic Software Mode Manager module to request a restart/shutdown of the Basic Software Mode

<span id="page-68-2"></span>**7.3.2 Report to DEM in WDGM\_GLOBAL\_STATUS\_STOPPED**

70 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

<span id="page-69-0"></span>**7.3.4 Not Setting the Watchdog Trigger Condition**

<span id="page-69-1"></span>See chapter [7.4.2](#page-70-2) for the corresponding requirements.

**7.3.5 MCU Reset**

reset of the MCU.

module.⌋(SRS\_ModeMgm\_09169)

mechanism.⌋(SRS\_ModeMgm\_09169)

(SRS\_ModeMgm\_09169)

timeout of the hardware watchdog, it will cause a reset of the ECU.

In the state WDGM\_GLOBAL\_STATUS\_STOPPED, the Watchdog Manager module stops setting the trigger condition to Watchdog Interface. As a result, after the

For applications which need a microcontroller reset as soon as an unrecoverable supervision failure is detected, or to have the independent shutdown path from the Hardware Watchdog, the Watchdog Manager module can perform an immediate

<span id="page-69-2"></span>**[SWS\_WdgM\_00133]** ⌈If the configuration parameter WdgMImmediateReset [\[ECUC\\_WdgM\\_00339\]](#page-126-0) is set to TRUE and the *Global Supervision Status* has reached the state WDGM\_GLOBAL\_STATUS\_STOPPED, the Watchdog Manager module shall call the MCU service Mcu\_PerformReset on the MCU Driver

**[SWS\_WdgM\_CONSTR\_06500] Interface provision in MCU driver** ⌈ The parameter WdgMImmediateReset [\[ECUC\\_WdgM\\_00339\]](#page-126-0) may only be set to TRUE if the McuPerformResetApi (defined in SWS\_Mcu\_Driver) is set to TRUE. ⌋

**[SWS\_WdgM\_00134]** ⌈In case of an immediate MCU reset, the Watchdog Manager module shall not provide a notification to the application via the RTE mode

71 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

The handling of watchdogs is an important feature of the Watchdog Manager module. It prevents the ECU from resets by expired hardware watchdog instances

Usually hardware watchdogs have their own timing constraints and the trigger for each watchdog instance must be performed cyclically within a maximum time span or within a defined time window according to the timing constraints of the corresponding watchdog instance. If the trigger does not occur, the corresponding hardware

The actual timing of watchdog triggering is encapsulated in the Watchdog Driver. The Watchdog Manager only sets via the Watchdog Interface a triggering condition that

Some hardware platforms can be designed to have multiple watchdog instances (i.e.

**[SWS\_WdgM\_00002]** ⌈The Watchdog Manager module shall support the parallel

The Watchdog Manager module uses the service WdgIf\_SetTriggerCondition of the Watchdog Interface modules to set (update) the trigger condition of the watchdogs. This service requires the watchdog device index and the timeout/counter as a parameter (see configuration parameter WdgMTrigger [\[ECUC\\_WdgM\\_00331\]](#page-146-2)).

**[SWS\_WdgM\_00223]** ⌈The Watchdog Manager module shall update the trigger condition every time the *Global Supervision Status* has been recomputed. The following rules shall be used to derive the decision, how to set the triggering

1. For the states WDGM\_GLOBAL\_STATUS\_OK, WDGM\_GLOBAL\_STATUS\_FAILED and WDGM\_GLOBAL\_STATUS\_EXPIRED, the function WdgM\_MainFunction

2. For the state WDGM\_GLOBAL\_STATUS\_STOPPED, the function WdgM\_MainFunction shall set the trigger condition to 0, which results in a

3. For the state WDGM\_GLOBAL\_STATUS\_DEACTIVATED, the function WdgM\_MainFunction shall not perform setting of the trigger condition (because this state means that the Watchdog Manager module is not properly

<span id="page-70-0"></span>**7.4 Watchdog Handling**

while program execution is running properly.

<span id="page-70-1"></span>instructs the Watchdog Driver to continue triggering.

**7.4.1 Support for Multiple Watchdog Instances**

an internal and an external watchdog in parallel).

**7.4.2 Setting the Trigger Conditions**

condition:

<span id="page-70-2"></span>usage of multiple watchdogs.⌋(SRS\_ModeMgm\_09028)

shall correctly set the trigger conditions.

reset through HW watchdog(s).

initialized).

watchdog instance will cause a reset.

72 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

A *Mode* switch changes the supervision parameters of the *Supervised Entities*.

The function WdgM\_SetMode (see [SWS\_WdgM\_00154]) is used to switch between different modes. The modes are statically configured and contained in the Watchdog

⌋(SRS\_ModeMgm\_09161, SRS\_ModeMgm\_09226)

**[SWS\_WdgM\_00119]** ⌈If the *Global Supervision Status* has recomputed as WDGM\_GLOBAL\_STATUS\_OK, then the Watchdog Manager module shall call WdgIf\_SetTriggerCondition for all watchdogs not configured as WDGIF\_OFF\_MODE [\[ECUC\\_WdgM\\_00332\]](#page-146-3) with <parameter for id> set to WdgMWatchdogDeviceRef [\[ECUC\\_WdgM\\_00348\]](#page-134-2) and <parameter for trigger

**[SWS\_WdgM\_00120]** ⌈If the *Global Supervision Status* has recomputed as WDGM\_GLOBAL\_STATUS\_FAILED, then the Watchdog Manager module shall call WdgIf\_SetTriggerCondition for all watchdogs not configured as WDGIF\_OFF\_MODE [\[ECUC\\_WdgM\\_00332\]](#page-146-3) with <parameter for id> set to WdgMWatchdogDeviceRef [\[ECUC\\_WdgM\\_00348\]](#page-134-2) and <parameter for trigger

**[SWS\_WdgM\_00121]** ⌈If the *Global Supervision Status* has recomputed as WDGM\_GLOBAL\_STATUS\_EXPIRED, then the Watchdog Manager module shall call WdgIf\_SetTriggerCondition for all watchdogs not configured as WDGIF\_OFF\_MODE [\[ECUC\\_WdgM\\_00332\]](#page-146-3) with <parameter for id> set to WdgMWatchdogDeviceRef [\[ECUC\\_WdgM\\_00348\]](#page-134-2) and <parameter for trigger

**[SWS\_WdgM\_00122]** ⌈If the *Global Supervision Status* has recomputed as WDGM\_GLOBAL\_STATUS\_STOPPED, then the Watchdog Manager module shall call WdgIf\_SetTriggerCondition for all watchdogs not configured as WDGIF\_OFF\_MODE [\[ECUC\\_WdgM\\_00332\]](#page-146-3) with <parameter for id> set to WdgMWatchdogDeviceRef [\[ECUC\\_WdgM\\_00348\]](#page-134-2) and <parameter for trigger

Setting the trigger condition to zero will immediately prevent the Watchdog Driver

condition> set to WdgMTriggerCondition [\[ECUC\\_WdgM\\_00333\]](#page-146-4).⌋()

condition> set to WdgMTriggerCondition [\[ECUC\\_WdgM\\_00333\]](#page-146-4).⌋()

condition> set to WdgMTriggerCondition [\[ECUC\\_WdgM\\_00333\]](#page-146-4).⌋()

condition> set to zero.⌋()

**7.5 Switching Modes**

<span id="page-71-1"></span>**7.5.1 Effect on Supervision Status**

Manager module configuration set.

<span id="page-71-0"></span>module from triggering the hardware watchdog.

73 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

There is also the possibility to forbid switching off the watchdogs (see

**[SWS\_WdgM\_00182]** ⌈If the current global status is WDGM\_GLOBAL\_STATUS\_OK or WDGM\_GLOBAL\_STATUS\_FAILED then for each *Supervised Entity* that is activated in the new mode (passed to function WdgM\_SetMode as parameter), the

Switching to the mode where a *Supervised Entity* is deactivated clears also errors

**[SWS\_WdgM\_00315]** ⌈If the current global status is WDGM\_GLOBAL\_STATUS\_OK or WDGM\_GLOBAL\_STATUS\_FAILED then for each *Supervised Entity* that is deactivated in the new mode (passed to function WdgM\_SetMode as parameter), the function WdgM\_SetMode shall change the state of the *Supervised Entity* to WDGM\_LOCAL\_STATUS\_DEACTIVATED; It shall set its Results of *Active*, *Deadline* and *Logical Supervision* to correct; It shall also clear its failed reference cycle

Executing a mode switch is possible when the Watchdog Manager module is in the state WDGM\_GLOBAL\_STATUS\_OK or WDGM\_GLOBAL\_STATUS\_FAILED. In other modes the function WdgM\_SetMode has no effect (see [SWS\_WdgM\_00145]).

**[SWS\_WdgM\_00316]** ⌈If the current global status is not WDGM\_GLOBAL\_STATUS\_OK nor WDGM\_GLOBAL\_STATUS\_FAILED then the

**[SWS\_WdgM\_00186]** ⌈If function WdgM\_SetMode (see [SWS\_WdgM\_00154]) is called, the Watchdog Manager module shall apply the configured watchdog mode parameters (see WdgMWatchdogMode [\[ECUC\\_WdgM\\_00332\]](#page-146-3)) to each watchdog by

Note: If a call to WdgIf\_SetMode service fails, the Watchdog Manager module assumes a global supervision failure and set the *Global Supervision Status* to WDGM\_GLOBAL\_STATUS\_STOPPED (see [\[SWS\\_WdgM\\_00139\]](#page-51-2)). This will cause a reset, either when the first watchdog expires or immediately, if an immediate reset

function WdgM\_SetMode shall return without doing any actions.⌋()

A mode switch also changes the parameters for watchdog triggering.

function WdgM\_SetMode shall retain the current state of the *Supervised Entity*.

that had resulted with the WDGM\_GLOBAL\_STATUS\_FAILED status.⌋()

counter to 0.⌋()

<span id="page-72-0"></span>**7.5.2 Effect on Watchdogs**

[\[SWS\\_WdgM\\_00031\]](#page-92-0)).

calling the WdgIf\_SetMode service.⌋()

of the Watchdog Manager module is configured.

74 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

<span id="page-73-0"></span>**7.5.3 Watchdog Handling during Sleep**

consequence of the concept "Windowed Watchdogs".

<span id="page-73-1"></span>**7.6 Watchdog Manager Configuration**

<span id="page-73-2"></span>**7.6.1 Mode-independent Supervision Settings**

unique in the scope of a Watchdog Manager configuration.⌋()

**7.6.1.1 Supervised Entity**

dependent on *Modes*.

be fulfilled:

calls the service WdgM\_DeInit.

reset.

ECU.

When the ECU State Manager enters SLEEP state it activates the sleep mode and

The WdgM\_DeInit (see [SWS\_WdgM\_00261]) updates the trigger conditions via a Watchdog Manager *Mode* switch to a sleep mode defined by the integrator and deinitializes the Watchdog Manager module. The mode switch is needed to update the watchdogs trigger conditions of all running watchdogs to a timeout that allows the rest of the shutdown to be executed without a watchdog reset. This is needed as a

While the ECU is in SLEEP state, the normal execution of code and therefore also of the Watchdog Manager module is suspended. If the hardware watchdogs cannot or shall not be deactivated during SLEEP, this would inevitably lead to a watchdog

Thus, the watchdogs have to be triggered at some time during SLEEP. BSW components which are still in-service (like the BswM or the EcuM) have to care about the triggering of the hardware watchdogs while the Watchdog Manager module is

To support portability of SW-Cs across platforms, the Watchdog Manager module needs to be adapted to the amount of *Supervised Entities* located on the respective

**[SWS\_WdgM\_CONSTR\_06502] {DRAFT}** ⌈A unique *Supervised Entity* identifier for each *Supervised Entity* is provided in configuration parameter WdgMSupervisedEntityID (see [\[ECUC\\_WdgM\\_00304\]](#page-130-0)). The Identifier shall be

The *Supervised Entities* and *Checkpoints* exist irrespective of *Modes*. On the other side, the *Supervision Functions* exist partially irrespective of *Modes*, and partially

<span id="page-73-3"></span>**[SWS\_WdgM\_00282]** ⌈In order to have a *Supervised Entity* with supervision activated in a given mode (in short: Activated *Supervised Entity*), the following shall

deactivated. The Integrator has to configure the needed modes accordingly.

1. The *Supervised Entity* shall be referenced from the *Mode* (see WdgMMode WdgMLocalStatusParams WdgMLocalStatusSupervisedEntityRef

2. At least one of mode-dependent settings of *Supervision Functions* shall be set

<span id="page-74-0"></span>**[SWS\_WdgM\_00283]** ⌈In order to have a *Supervised Entity* with supervision deactivated in a given mode (in short: Deactivated *Supervised Entity*), the following

1. The *Supervised Entity* shall not be referenced from the *Mode* (see WdgMMode WdgMLocalStatusParams WdgMLocalStatusSupervisedEntityRef WdgMSupervisedEntity

2. No mode-dependent settings of *Supervision Functions* shall be set for the

As the *Logical supervision* for *Internal Graphs* is a property of a *Supervised Entity*, the configurations of *Logical Supervision* for *Internal Graphs* do not impact the

**[SWS\_WdgM\_CONSTR\_06501] {OBSOLETE} Only non-trusted OS-Application can be restarted** ⌈The WdgM only supports the partition restart of EcuC Partitions

Each *Supervised Entity* can have a configured control flow that is supervised by Watchdog Manager. This control flow is abstracted by its *Checkpoints* and *Transitions* (see [\[ECUC\\_WdgM\\_00303\]](#page-129-2)). At least one of the *Checkpoints* per *Graph*

**[SWS\_WdgM\_CONSTR\_06506]** ⌈*Internal Transitions* (see WdgMInternalTransition) in a *Supervised Entity* shall not connect *Checkpoints*

To switch on and off the *Logical Supervision* of an *Internal Graph* depending on the mode, it is needed to reference (or respectively do not reference) the *Supervised* 

(WdgMEcucPartitionRef) which are linked to non-trusted OS-Applications.⌋()

given *Mode* (*Alive*, *Deadline*, *Logical* for *External Graphs*)

for the given *Mode* (*Alive*, *Deadline*, *Logical* for *External Graphs*)⌋()

WdgMSupervisedEntity AND

deactivation/activation status of *Supervised Entity*.⌋()

**7.6.1.2 Relation to OS-Application {Obsolete}**

**7.6.1.3 Logical Supervision of Internal Graphs**

is marked as the initial one (see [\[ECUC\\_WdgM\\_00343\]](#page-130-1)).

that do not both belong to the same *Supervised Entity*.⌋()

*Entity* from each mode (see WdgMLocalStatusParams).

shall be fulfilled:

AND

75 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

CP2-1

CP2-2

It is possible to have zero or one *Internal Graphs* per *Supervised Entity*. Not all

The *Internal Transitions* and *Internal Graphs* are a property of *Supervised Entity*. These *Internal Transitions* depend only on the control flow within the *Supervised Entity*. Thus, the developer of an SW-C or BSW module that contains the *Supervised Entity* can deliver this configuration of *Checkpoints* and *Internal Transitions* independently of other *Supervised Entities*. [Figure 10](#page-75-1) shows a configuration of two independently *Supervised Entities*, with independently configured *Internal Graphs*.

SE1 SE2

*Checkpoints* of a *Supervised Entity* need to be a part of its *Internal Graph*.

CP1-1

CP1-2 CP1-3

CP1-4

<span id="page-75-0"></span>**7.6.2 Mode-Dependent Parameters**

**7.6.2.1 Mode**

76 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

Changing the mode of the Watchdog Manager module (Watchdog Manager *Mode*) also leads to changed conditions for handling the watchdogs, such as different watchdog modes. Therefore the Watchdog Manager module provides for each

<span id="page-75-1"></span>**Figure 10: Two Supervised Entities with their Checkpoints and Internal Transitions**

configured mode and for each watchdog a number of statically configured watchdog

**[SWS\_WdgM\_00181]** ⌈For each watchdog instance, the watchdog mode shall be

The corresponding watchdog can be disabled by configuring the watchdog mode to

The Watchdog Manager module has a set of statically configured supervision parameters for each configured mode (WdgMMode [\[ECUC\\_WdgM\\_00335\]](#page-137-2)) and for

There are also *Transitions* that cross the boundaries of *Supervised Entities*. These *External Transitions* appear when the Watchdog Manager module should also supervise the execution sequence of multiple *Supervised Entities*. The *External* 

Thus, *External Transitions* have to be configured independently from the *Internal Transitions* and only in the context of *Logical Supervision*. (see

When we integrate the two *Supervised Entities* from [Figure 10,](#page-75-1) we can for example decide that *Supervised Entity* SE1 must always be executed to *Checkpoint* CP1-4 and then *Supervised Entity* SE2 has to start execution at *Checkpoint* CP2-1. Then it is necessary to configure a *Transition* from CP1-4 to CP2-1. This *Transition* does

There is a significant difference in configuring *Internal* and *External Transitions*. An *Internal Transition* belongs to one *Supervised Entity* and it does not depend on the Watchdog Manager *Modes*. One can configure to activate/deactivate an SE in a given mode by referencing it from the mode. However, it is not possible to have different *Transitions* or *Checkpoints* within the same SE depending on the mode. In contrary, *External Transitions* are contained in a particular Watchdog Manager *Mode*. There can be several *External Transition Graphs* per mode. In case two different *Modes* have same global *Graphs* of global *Transitions*, then they need to be

statically configured and represented by the parameter WdgMWatchdogMode.⌋()

each *Supervised Entity* that is expected to be supervised in the given mode.

WdgMExternalLogicalSupervision [\[ECUC\\_WdgM\\_00319\]](#page-143-2))

neither belong to SE1 nor to SE2. Figure 6 shows the *External Transition*.

parameters (see WdgMTrigger [\[ECUC\\_WdgM\\_00331\]](#page-146-2)).

**7.6.2.2 Logical Supervision of External Graphs**

*Transitions* form *External Graphs*.

WDG\_OFF\_MODE.

duplicated.

77 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

CP2-1

CP2-2

SE1 SE2

CP1-1

CP1-2 CP1-3

CP1-4

Watchdog Manager *Mode* (see [\[ECUC\\_WdgM\\_00319\]](#page-143-2)).

[\[ECUC\\_WdgM\\_00335\]](#page-137-2)) is defined by:

[\[ECUC\\_WdgM\\_00319\]](#page-143-2)),

WdgMTrigger [\[ECUC\\_WdgM\\_00331\]](#page-146-2))

78 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

Different modes are needed for different phases in the ECU life cycle. E.g. one mode is active during startup and shutdown, another during normal operation and yet another during sleep. Even during normal operation, multiple modes could be

**Figure 11: Two Supervised Entities with an External Transition** 

<span id="page-77-0"></span>The start points (see [\[ECUC\\_WdgM\\_00324\]](#page-143-3)), endpoints (see [\[ECUC\\_WdgM\\_00323\]](#page-144-0)) and the *External Transitions* are configured for each

The Watchdog Manager module supports a number of different modes (see WdgMConfigSet [\[ECUC\\_WdgM\\_00337\]](#page-135-3)) of operation. Each mode (see WdgMMode

the set of *Activated Supervised Entities* (see [\[SWS\\_WdgM\\_00282\]](#page-73-3)) and their

 the *Supervision Functions* (see WdgMAliveSupervision [\[ECUC\\_WdgM\\_00308\]](#page-139-2), WdgMDeadlineSupervision [\[ECUC\\_WdgM\\_00314\]](#page-141-2), WdgMProgramFlow- Supervision

the set of watchdogs to have their trigger condition updated (see

parameters (see WdgMLocalStatusParams [\[ECUC\\_WdgM\\_00325\]](#page-148-3)),

needed: when multiple applications run on the same ECU, one application could be shutdown already and require no supervision, while another application still runs and

**[SWS\_WdgM\_00178]** ⌈Each mode of the Watchdog Manager module has an

**[SWS\_WdgM\_00179]** ⌈The Watchdog Manager module has one initial mode WdgMMInitialMode [\[ECUC\\_WdgM\\_00336\]](#page-135-2) which shall be activated when it is

The timing constraints of each *Checkpoint* are represented by configurable parameters of the Watchdog Manager module (see WdgMAliveSupervision [\[ECUC\\_WdgM\\_00308\]](#page-139-2)). Although the timing constraints are defined for a *Checkpoint*, the Watchdog Manager determines the result of the *Alive Supervision* for

The acceptable amount of *Failed Supervision Reference Cycles* is based on application context of each *Supervised Entity*. Therefore the individual thresholds to check if *Alive Supervision* of the corresponding *Supervised Entity* has failed finally, needs to be a configurable parameter (see

When the *Alive Supervision* has reached expired conditions by any *Local Supervision Status*, this will make recovery obsolete. As a consequence the watchdog triggering will be stopped, but to ensure a certain time-period for any further reactions on this condition, the blocking of watchdog triggering could be postponed for an amount of consecutive *Supervision Cycles* (see WdgMExpiredSupervisionCycleTol

**[SWS\_WdgM\_CONSTR\_00320]** ⌈No two WdgMAliveSupervisions aggregated

**[SWS\_WdgM\_CONSTR\_06505]** ⌈*Deadline Supervision* (WdgMDeadlineSupervision) of a *Supervised Entity* shall refer to *Checkpoints* (WdgMDeadlineStartRef, WdgMDeadlineEndRef) that both belong to that *Supervised Entity*. In other words, any of the referred *Checkpoints* shall not belong to

WdgMFailedAliveSupervisionRefCycleTol [\[ECUC\\_WdgM\\_00327\]](#page-148-2)).

by the same WdgMMode shall refer to the identical WdgMCheckpoint.⌋()

identifier (see WdgMModeId [\[ECUC\\_WdgM\\_00307\]](#page-137-3)) which shall be unique.⌋()

needs to be supervised.

**7.6.2.3 Alive Supervision**

the whole *Supervised Entity*.

[\[ECUC\\_WdgM\\_00329\]](#page-137-1)).

**7.6.2.4 Deadline Supervision**

other *Supervised Entities*.⌋()

initialized.⌋()

79 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

80 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

Note that, if there're multiple Main Functions in the master side within Host SWCL, following design decision will be required, but not standardized in this specification

**[SWS\_WdgM\_CONSTR\_06512]** ⌈Any ordered set of two *Checkpoints* shall not have

more than one *Deadline Supervision* (WdgMDeadlineSupervision) defined.⌋()

<span id="page-79-0"></span>**7.7 Support for Clustered Software Architecture using Software** 

This section is applicable to clustered software architecture (WdgMSwClusterSupport = ENABLE\_SW\_CLUSTER\_SUPPORT) only, i.e. not

For an ECU Software which supports clustered software architecture (with or without a multi-partition configuration), it is assumed that the Watchdog Manager will be allocated to each Software Cluster (SWCL) with the fashion below (also illustrated in

 Within the Host SWCL, the WdgM shall provide complete sets of APIs (WdgM\_MainFunction, WdgM\_CheckpointReached etc.). At least one WdgM\_MainFunction will be available per EcucPartition. These API sets perform: - Alive, Deadline and Logical Supervision within the Host SWCL, per

- Logical Supervision over SWCLs, based on Cross-Cluster Graph (only in the

- Recovery Actions based on Global Supervision Status (only in the master) - Watchdog Handling (incl. Watchdog Trigger via WdgIf and Wdg modules)

 Within the Host SWCL, WdgM shall provide satellites (WdgM\_MainFunctions) on all EcucPartitions, that can be connected to WdgM masters within every Applicative SWCL. This ensures that each WdgM (master) in an Applicative Software Cluster can get access to the WdgM in the Host Software Cluster on

Within each Applicative SWCL, WdgM shall provide subsets of APIs. At least one

- Alive, Deadline and Logical Supervision within the Host SWCL, per

**Cluster Connector (SwCluC)**

applicable to non-clustered software architecture.

Figure 12):

<span id="page-79-1"></span>**7.7.1 Software Architectural Assumptions and Constraints**

EcucPartition (i.e. in the master and in every satellites)

- Determination of Local Supervision Status per Supervised Entity - Determination of Global Supervision Status (only in the master)

EcucPartition which contains master side of WdgM)

- Recovery Actions based on Local Supervision Status

WdgM\_MainFunction will be available per EcucPartition.

- Recovery Actions based on Local Supervision Status

Mapping of Recovery Action etc. to Main Functions

EcucPartition (i.e. in the master and in every satellites) - Determination of Local Supervision Status per Supervised Entity

(because realization of master-satellite pattern is implementation specific).

(only in the master)

the same partition.

81 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**Figure 12: Overview of Watchdog Manager with Software Clustering**

**[SWS\_WdgM\_CONSTR\_06516] {DRAFT} SW Cluster related configurations cannot be used with disabled SW Cluster Support** ⌈In case of non-clustered software architecture (WdgMSwClusterSupport is not set or set to DISABLE\_SW\_CLUSTER\_SUPPORT), the parameters and containers WdgMCrossClusterTransition, WdgMTransitionProxy and

**[SWS\_WdgM\_CONSTR\_06517] {DRAFT} Valid cross cluster transition** ⌈A

from a WdgMTransitionProxy to another WdgMTransitionProxy (in Host

 from a WdgMTransitionProxy to the identical WdgMTransitionProxy (in Applicative Software Cluster only for the case that no WdgMCheckpoint has to

 from a WdgMCheckpoint to a WdgMCheckpoint (in case the cross cluster transition graph is entirely described with WdgMCrossClusterTransition

Hereby the "from" is configured with the WdgMCrossClusterTransitionSourceRef, and the "to" is given by the

WdgMCrossClusterTransition is only valid in following configurations:

 from a WdgMCheckpoint to a WdgMTransitionProxy from a WdgMTransitionProxy to a WdgMCheckpoint

be reached in the Applicative Software Cluster), or

WdgMCrossClusterTransitionDestRef.⌋()

Availability of Init / DeInit APis etc.

<span id="page-80-1"></span><span id="page-80-0"></span>**7.7.2 Configuration Aspects**

WdgMBaseSocket shall not exist.⌋()

Software Cluster only)

containers).

**[SWS\_WdgM\_CONSTR\_06518] {DRAFT} WdgMBaseSocket relates only to a CpSoftwareClusterServiceResource of category SWCLUSTER\_RES\_WDGM\_BASES\_SOCKET** ⌈The WdgMBaseSocket.WdgMResourceRef shall only reference a CpSoftwareClusterServiceResource of category

**[SWS\_WdgM\_CONSTR\_06519] {DRAFT} WdgMTransitionProxy relates only to a CpSoftwareClusterServiceResource of category SWCLUSTER\_RES\_WDGM\_TRANSITION** ⌈The WdgMTransitionProxy.WdgMResourceRef shall only reference a CpSoftwareClusterServiceResource of category

A *Supervised Entity ID* can be reused in different Software Clusters (see also

WdgMMode and WdgMInitialMode configuration must be consistent over

Note that, type of Software Cluster can be identified by SwCluCGeneral.

*Cross-Cluster External Graph* is an extension of *External Graph* to model *Graphs*

To model *Graphs* with inter-Cluster *Transitions*, following configuration elements can

 WdgMCrossClusterTransition (instead of WdgMExternalTransition) which represents a *Transition* to other SWCL (contains reference to destination *Checkpoint* in other SWCL) or a *Transition* from other SWCL (contains reference

WdgMTransitionProxy (instead of WdgMCheckpoint) which represents a

that spans over multiple Software Clusters for clustered software architecture.

SWCLUSTER\_RES\_WDGM\_BASES\_SOCKET.⌋()

SWCLUSTER\_RES\_WDGM\_TRANSITION.⌋()

SWCLs (Host SWCL and Applicative SWCLs)

**7.7.2.1 Configuration for Cross-Cluster External Graphs**

[SWS\_WdgM\_CONSTR\_06502])

to source *Checkpoint* in other SWCL)

*Checkpoint* in other SWCL

SwCluCDefinitionSelection.

be used:

ECU Configuration will be made per Software Cluster. Therefore,

82 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*code*

83 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Type of error Related error code Error* 

*Type of error Related error* 

API service used in wrong context (without module initialization) WDGM\_E\_

API service Wdg\_Init was called with an erroneous configuration set WDGM\_E\_

API service called with wrong "mode" parameter WDGM\_E\_

API service called with wrong "supervised entity identifier" parameter WDGM\_E\_

API service used in wrong context - WdgM\_Init called when module is not deinitialized (global status is not WDGM\_GLOBAL\_STATUS\_

API service called with a null pointer parameter

SRS\_BSW\_00481, SRS\_BSW\_00487)

Disabling of watchdog not allowed (e.g. in safety-related

API service used with a checkpoint of a Supervised Entity that is deactivated in the current Watchdog Manager mode.

<span id="page-82-2"></span>**7.8.2 Runtime Errors**

**[SWS\_WdgM\_00402]**⌈

systems)

API service called with invalid pointer WDGM\_E\_INV\_

Initialization failed, e.g. selected configuration set doesn't exist WDGM\_E\_INIT\_

API service used with an invalid CheckpointId. WDGM\_E\_CPID 0x16

⌋(SRS\_BSW\_00327, SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00480,

<span id="page-82-0"></span>**7.8 Error classification**

<span id="page-82-1"></span>**7.8.1 Development Errors**

**[SWS\_WdgM\_00004]**⌈

DEACTIVATED)

AUTOSAR CP R21-11

UNINIT 0x10

PARAM\_CONFIG 0x11

PARAM\_MODE 0x12

PARAM\_SEID 0x13

POINTER 0x14

DEINIT 0x1A

FAILED 0x1B

0x1C

*value*

WDGM\_E\_NO\_

WDGM\_E\_ PARAM\_ POINTER

WDGM\_E\_DISABLE\_

WDGM\_E\_

NOT\_ALLOWED 0x15

SEDEACTIVATED 0x19

*Error value*

84 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

Watchdog drivers' mode switch has failed WDGM\_E\_SET\_MODE 0x1D

⌋(SRS\_BSW\_00327, SRS\_BSW\_00337, SRS\_BSW\_00385)

*Error Name:* WDGM\_E\_SUPERVISION

occur.

*Time Required:* depending on configuration of WdgM *Monitor Frequency* periodic supervision within WdgM

each start up (see [SWS\_Dem\_00391]).

SRS\_BSW\_00471, SRS\_ModeMgm\_09159)

The Watchdog Manager module detects the following production errors:

*Short Description:* Supervision has failed and a watchdog reset will occur

Pass After a start up.

*Long Description:* Supervision has failed (Global Supervision Status has reached

⌋(SRS\_BSW\_00327, SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00458)

Note: The stored DTC will never show up as "confirmed", because it will be reset at

Note: The stored DTC may not show up "test failed (event active)" even if DemStatusBitStorageTestFailed were set to true, because storage of the DTC cannot be always ensured after reaching *Global Supervision Status* = WDGM\_GLOBAL\_STATUS\_STOPPED (see [SWS\_Dem\_00388] and

**[SWS\_WdgM\_00408]** ⌈ Within the first call of WdgM\_MainFunction after WdgM\_Init, but after [SWS\_WdgM\_00129] is executed and if the parameter WDGM\_E\_SUPERVISION is configured, the Watchdog Manager module shall report an error status PASSED for WDGM\_E\_SUPERVISION to the DEM. ⌋ (SRS\_BSW\_00339, SRS\_BSW\_00458, SRS\_BSW\_00469, SRS\_BSW\_00470,

reached, the reset will occur.

WDGM\_GLOBAL\_STATUS\_STOPPED) and a watchdog reset will

Fail WDGM\_GLOBAL\_STATUS\_STOPPED has been

<span id="page-83-0"></span>**7.8.3 Transient Faults**

<span id="page-83-1"></span>There are no transient faults.

**7.8.4 Production Errors**

**[SWS\_WdgM\_00375]**⌈

*Detection Criteria:*

*Secondary Parameters:* -

[SWS\_Dem\_00525]).

85 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

<span id="page-84-0"></span>**7.8.5 Extended Production Errors**

There are no extended production errors.

86 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

<span id="page-85-0"></span>**8 API Specification**

The following data types are used by Watchdog Manager module.

Rte\_Dem\_Type.h Dem\_EventIdType

Os.h ApplicationType

Os.h StatusType

Os.h TickRefType

Rte\_Os\_Type.h CounterType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

SwCluC\_BManif.h SwCluC\_BManif\_HandleIndexType (draft)

SwCluC\_BManif.h SwCluC\_BManif\_SwClusterIdType (draft)

SwCluC\_BManif.h SwCluC\_BManif\_TableIndexType (draft)

<span id="page-85-3"></span>The following Data Types are used for the functions defined in this specification.

Os.h TickType

WdgIf WdgIf.h WdgIf\_ModeType

Rte\_Dem\_Type.h Dem\_EventStatusType

*Module Header File Imported Type*

<span id="page-85-1"></span>**8.1 Imported Types**

**[SWS\_WdgM\_00011]**⌈

Dem

Os

Std

SwCluC

<span id="page-85-2"></span>⌋(SRS\_BSW\_00357)

**8.2 Type Definitions**

**8.2.1 WdgM\_ConfigType**

*Name* WdgM\_ConfigType

implementation specific

*Type* --

**[SWS\_WdgM\_00355]**⌈

*Kind* Structure

*Elements*

*Comment* The contents of this structure depends on the configuration variant.

This structure contains all post-build configurable parameters of the Watchdog Manager. A pointer to this structure is passed to the Watchdog Manager initialization

*Description*

*Available* 

⌋()

*via* WdgM.h

function for configuration.

87 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

88 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**[SWS\_WdgM\_00411] {DRAFT}** ⌈ For clustered software architecture (one Host SWCL and zero or more Applicative SWCL), Host SWCL shall provide all APIs which

**[SWS\_WdgM\_00412] {DRAFT}** ⌈For clustered software architecture, Applicative

SWCL shall provide following APIs which are permanently available or enabled by

void WdgM\_Init (

*Parameters (in)* ConfigPtr Pointer to post-build configuration data

)

*Description* Initializes the Watchdog Manager.

⌋(SRS\_BSW\_00310, SRS\_BSW\_00358, SRS\_ModeMgm\_09107)

const WdgM\_ConfigType\* ConfigPtr

<span id="page-87-0"></span>**8.3 Function Definitions**

 WdgM\_GetVersionInfo WdgM\_CheckpointReached

WdgM\_GetLocalStatus

configuration.

⌋()

WdgM\_GetMode

<span id="page-87-1"></span>**8.3.1 WdgM\_Init**

*Syntax*

**[SWS\_WdgM\_00151]**⌈

*Service Name* WdgM\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* WdgM.h

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

are permanently available or enabled by configuration.⌋()

This function initializes the Watchdog Manager. After execution of this function, supervision is activated according to the list of *Supervised Entities* defined in the

To perform a module reinitialization (e.g. after error), the caller can invoke

**[SWS\_WdgM\_00018]** ⌈The function WdgM\_Init shall initialize all module variables

(global and static) of the Watchdog Manager module.⌋(SRS\_BSW\_00101,

**[SWS\_WdgM\_00135]** ⌈The function WdgM\_Init shall establish the initial mode of

Note: If a call to WdgIf\_SetMode service fails during WdgM\_Init, then the MCU Reset API is called directly (only if configured, see [\[SWS\\_WDGM\\_00133\]](#page-69-2)) and the Watchdog Manager module will be in state initialized afterwards with *Global Supervision Status* = WDGM\_GLOBAL\_STATUS\_STOPPED (see [\[SWS\\_WdgM\\_00139\]](#page-51-2)). This will cause a reset, either when the first watchdog expires (if an immediate reset of the Watchdog Manager module is not configured) or

**[SWS\_WdgM\_00030]** ⌈If the WdgMOffModeEnabled [\[ECUC\\_WdgM\\_00340\]](#page-126-1) switch is not enabled, and the initial mode provided by the configuration (ConfigPtr) will disable the watchdog (WDGIF\_OFF\_MODE) then the function WdgM\_Init shall return with E\_NOT\_OK without any action, and the function WdgM\_Init shall report runtime error code WDGM\_E\_DISABLE\_NOT\_ALLOWED to the Default Error Tracer.

There are optional checks that are executed if and only if WdgMDevErrorDetect is

**[SWS\_WdgM\_00389]** ⌈If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-125-3) is enabled: The function WdgM\_Init shall report the error to default error tracer with error code WDGM\_E\_UNINIT, without any further effect, if the Watchdog Manager is in WDGM\_GLOBAL\_STATUS\_DEACTIVATED.⌋

⌋(SRS\_BSW\_00323, SRS\_BSW\_00452, SRS\_ModeMgm\_09109)

the Watchdog Manager module.⌋(SRS\_BSW\_00101, SRS\_ModeMgm\_09107)

initial *Mode*.

enabled.

WdgM\_DeInit() and then WdgM\_Init().

immediately (if an immediate reset is configured).

(SRS\_BSW\_00323, SRS\_BSW\_00350)

SRS\_ModeMgm\_09107)

89 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**[SWS\_WdgM\_00390]** ⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-125-3) is disabled: The function WdgM\_Init shall return without any effect if the Watchdog Manager is not in

90 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

This function deinitializes the Watchdog Manager module and updates the trigger conditions of all Watchdog Drivers via a mode switch (see [SWS\_WdgM\_00154]).

WDGM\_GLOBAL\_STATUS\_DEACTIVATED. ⌋ (SRS\_BSW\_00323,

**[SWS\_WdgM\_00010]** ⌈If the WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-125-3) switch is enabled and the configuration variant is VARIANT-POST-BUILD, the function WdgM\_Init shall check the contents of the given configuration set for being within the allowed boundaries. If the function WdgM\_Init detects an error, then it shall not execute the initialization of the Watchdog Manager module and it shall report the error code WDGM\_E\_PARAM\_CONFIG to the Det\_ReportError service of the

**[SWS\_WdgM\_00370]** ⌈The function WdgM\_Init shall clear from the non-initialized RAM the double-inverse value storing the SEID that first reached the EXIRED state.

void WdgM\_DeInit (

void

)

*Description* De-initializes the Watchdog Manager.

Default Error Tracer.⌋(SRS\_BSW\_00323, SRS\_BSW\_00350)

See *[8.3.10](#page-100-0)* for more information.⌋(SRS\_BSW\_00101)

*Service Name* WdgM\_DeInit

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* WdgM.h

⌋(SRS\_BSW\_00310, SRS\_BSW\_00336)

SRS\_BSW\_00350)

<span id="page-89-0"></span>**8.3.2 WdgM\_DeInit**

**[SWS\_WdgM\_00261]**⌈

*Syntax*

Note this service is needed as a consequence of the concept "Windowed Watchdogs". Before the Watchdog Manager module stops working, it has to set the trigger conditions of all running watchdogs to a timeout that allows the rest of the

There are optional checks that are executed if and only if WdgMDevErrorDetect is

**[SWS\_WdgM\_00288]** ⌈If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-125-3) is enabled: The function WdgM\_DeInit shall report the error to default error tracer with error code WDGM\_E\_UNINIT, without any further effect, if the Watchdog Manager is in WDGM\_GLOBAL\_STATUS\_DEACTIVATED.⌋

**[SWS\_WdgM\_00388]** ⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-125-3) is disabled: The function WdgM\_DeInit shall return without any effect if the Watchdog Manager is in WDGM\_GLOBAL\_STATUS\_DEACTIVATED. ⌋ (SRS\_BSW\_00323,

shutdown to be executed without a watchdog reset.

(SRS\_BSW\_00323, SRS\_BSW\_00350)

enabled.

<span id="page-90-0"></span>SRS\_BSW\_00350)

**[SWS\_WdgM\_00153]**⌈

*Service ID [hex]* 0x02

*Parameters (in)* None

*(inout)* None

*Parameters (out)* Version

*Return value* None

*Available via* WdgM.h

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

**8.3.3 WdgM\_GetVersionInfo**

*Service Name* WdgM\_GetVersionInfo

)

Info

void WdgM\_GetVersionInfo (

WdgM.

*Description* Returns the version information of this module.

Std\_VersionInfoType\* VersionInfo

91 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

Pointer to where to store the version information of the module

92 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**[SWS\_WdgM\_00145]** ⌈The Watchdog Manager module shall only execute the service [WdgM\\_SetMode](#page-91-0) if the *Global Supervision Status* is equal to

The behavior of this service and the corresponding functional requirements are

**[SWS\_WdgM\_00256]** ⌈If the WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-125-3) switch is enabled, the function WdgM\_GetVersionInfo shall check if a NULL pointer is passed for the VersionInfo parameter. In case of an error the remaining function WdgM\_GetVersionInfo shall not be executed and the function WdgM\_GetVersionInfo shall report development error code WDGM\_E\_INV\_POINTER to the Det\_ReportError service of the Default Error

Std\_ReturnType WdgM\_SetMode (

*Parameters (in)* Mode One of the configured Watchdog Manager modes.

*Return value* Std\_ReturnType E\_OK: Successfully changed to the new mode

E\_NOT\_OK: Changing to the new mode failed

WdgM\_ModeType Mode

*Description* Sets the current mode of Watchdog Manager.

⌋(SRS\_BSW\_00310, SRS\_ModeMgm\_09110)

⌋(SRS\_BSW\_00310)

<span id="page-91-0"></span>**8.3.4 WdgM\_SetMode**

**[SWS\_WdgM\_00154]**⌈

*Service ID [hex]* 0x03

*Parameters (inout)* None

*Parameters (out)* None

*Available via* WdgM.h

described in chapter [7.5.](#page-71-0)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service Name* WdgM\_SetMode

)

Tracer.⌋(SRS\_BSW\_00323, SRS\_BSW\_00350)

93 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**[SWS\_WdgM\_00392]** ⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-125-3) is disabled: The function WdgM\_SetMode shall return without any effect if the Watchdog Manager is in WDGM\_GLOBAL\_STATUS\_DEACTIVATED. ⌋ (SRS\_BSW\_00323,

[WDGM\_GLOBAL\_STATUS\_OK or WDGM\_GLOBAL\_STATUS\_FAILED.⌋

**[SWS\_WdgM\_00142]** ⌈If the function WdgM\_SetMode [SWS\_WdgM\_00154] fails because a call to WdgIf\_SetMode service fails [SWS\_WdgM\_00139], the Watchdog Manager shall report to the Default Error Tracer a runtime error with the value

<span id="page-92-0"></span>**[SWS\_WdgM\_00031]** ⌈If disabling the watchdog is not allowed by setting the parameter WdgMOffModeEnabled [\[ECUC\\_WdgM\\_00340\]](#page-126-1) to FALSE, the routine shall check if the requested mode would disable the watchdog

2. The error shall be reported to the Default Error Tracer with the runtime error

There are optional checks that are executed if and only if WdgMDevErrorDetect is

**[SWS\_WdgM\_00020]** ⌈If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-125-3) is enabled, the parameter Mode shall be checked for being in the allowed range. In case of an error, the mode switch shall not be executed and the error shall be reported to the Default Error Tracer with the value

**[SWS\_WdgM\_00021]** ⌈If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-125-3) is enabled: The function WdgM\_SetMode shall report the error to default error tracer with error code WDGM\_E\_UNINIT, without any further effect, if the Watchdog Manager is in WDGM\_GLOBAL\_STATUS\_DEACTIVATED.⌋ (

(WDGIF\_OFF\_MODE). In this case (i.e. it would disable while it is not allowed),

WDGM\_E\_SET\_MODE.⌋(SRS\_BSW\_00339, SRS\_BSW\_00452)

1. The mode switch shall not be executed.

code WDGM\_E\_DISABLE\_NOT\_ALLOWED.

3. The routine shall return the value E\_NOT\_OK.

⌋(SRS\_BSW\_00323, SRS\_BSW\_00452, SRS\_ModeMgm\_09109)

WDGM\_E\_PARAM\_MODE.⌋(SRS\_BSW\_00323, SRS\_BSW\_00350)

SRS\_BSW\_00323, SRS\_BSW\_00350, SRS\_BSW\_00406)

(SRS\_ModeMgm\_09158)

enabled.

SRS\_BSW\_00350)

94 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**[SWS\_WdgM\_00395]** ⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-125-3) is disabled: The function WdgM\_GetMode shall return without any effect if the Watchdog Manager is in

<span id="page-93-0"></span>**8.3.5 WdgM\_GetMode**

**[SWS\_WdgM\_00168]**⌈

*Service ID [hex]* 0x0b

*Parameters (in)* None

*Parameters (inout)* None

*Available via* WdgM.h

⌋(SRS\_BSW\_00310)

enabled.

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Service Name* WdgM\_GetMode

)

Std\_ReturnType WdgM\_GetMode (

*Parameters (out)* Mode Current mode of the Watchdog Manager.

*Description* Returns the current mode of the Watchdog Manager.

the new mode has not been completely activated.⌋()

(SRS\_BSW\_00323, SRS\_BSW\_00350)

*Return value* Std\_ReturnType E\_OK: Current mode successfully returned

**[SWS\_WdgM\_00170]** ⌈The WdgM\_GetMode service shall return the currently active mode of the Watchdog Manager. If the WdgM\_SetMode service is active while this service is called, WdgM\_GetMode shall return the previously active mode as long as

There are optional checks that are executed if and only if WdgMDevErrorDetect is

**[SWS\_WdgM\_00253]** ⌈If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-125-3) is enabled: The function WdgM\_GetMode shall report the error to default error tracer with error code WDGM\_E\_UNINIT, without any further effect, if the Watchdog Manager is in WDGM\_GLOBAL\_STATUS\_DEACTIVATED.⌋

E\_NOT\_OK: Returning current mode failed

WdgM\_ModeType\* Mode

95 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**[SWS\_WdgM\_00321]** ⌈The function WdgM\_CheckpointReached() shall increment

E\_NOT\_OK: Update failed

*Description* Indicates to the Watchdog Manager that a Checkpoint within a Supervised Entity

WDGM\_GLOBAL\_STATUS\_DEACTIVATED. ⌋ (SRS\_BSW\_00323,

**[SWS\_WdgM\_00254]** ⌈If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-125-3) is enabled, the routine shall check if NULL pointers are passed for OUT parameters. In case of an error, the service shall not be executed and the error shall be reported to the Default Error Tracer with the error code

> Std\_ReturnType WdgM\_CheckpointReached ( WdgM\_SupervisedEntityIdType SEID, WdgM\_CheckpointIdType CheckpointID

> > been reached.

SEID Identifier of the Supervised Entity that reports a Checkpoint.

CheckpointID Identifier of the Checkpoint within a Supervised Entity that has

E\_OK: Successfully updated alive counter

WDGM\_E\_INV\_POINTER.⌋(SRS\_BSW\_00323, SRS\_BSW\_00350)

SRS\_BSW\_00350)

<span id="page-94-0"></span>**8.3.6 WdgM\_CheckpointReached**

)

*Service Name* WdgM\_CheckpointReached

**[SWS\_WdgM\_00263]**⌈

*Service ID [hex]* 0x0e

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* WdgM.h

⌋(SRS\_BSW\_00310)

Type

has been reached.

the *Alive Counter* of reported *Checkpoint*.⌋()

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

96 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**[SWS\_WdgM\_00322]** ⌈The function WdgM\_CheckpointReached() shall perform the *Deadline Supervision* (detection of early arrivals and delays) for the reported *Supervised Entity* using the reported *Checkpoint*. The output shall be an updated

**[SWS\_WdgM\_00323]** ⌈The function WdgM\_CheckpointReached() shall perform the *Logical Supervision* for the reported Supervised Entity using the reported *Checkpoint*. The output shall be an updated result of *Logical Supervision* for the

**[SWS\_WdgM\_00319]** ⌈The routine shall check if *Supervised Entity* to which the parameter CheckpointID belongs, is activated in the current mode. In case of an error (i.e. the *Supervised Entity* is deactivated in the current mode), the service shall return with E\_NOT\_OK without any action, and the error shall be reported to the Default Error Tracer with the runtime error code

result of *Deadline Supervision* for the *Supervised Entity*.⌋(RS\_HM\_09235)

*Supervised Entity*.⌋()

WDGM\_E\_SEDEACTIVATED.⌋(SRS\_BSW\_00452)

97 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

There are optional checks that are executed if and only if WdgMDevErrorDetect is

**[SWS\_WdgM\_00393]** ⌈If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-125-3) is enabled: The function WdgM\_CheckpointReached shall report the error to default error tracer with error code WDGM\_E\_UNINIT, without any further effect, if the Watchdog Manager is in WDGM\_GLOBAL\_STATUS\_DEACTIVATED.⌋ (SRS\_BSW\_00323,

**[SWS\_WdgM\_00394]** ⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-125-3) is disabled: The function WdgM\_CheckpointReached shall return without any effect if the Watchdog Manager is in WDGM\_GLOBAL\_STATUS\_DEACTIVATED. ⌋ (SRS\_BSW\_00323,

**[SWS\_WdgM\_00278]** ⌈If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-125-3) is enabled, the parameter SEID shall be checked for being in the list of the entities under control of the Watchdog Manager. In case of an error, the service shall not be executed and the error shall be reported to the Default Error Tracer with the error code WDGM\_E\_PARAM\_SEID.⌋(SRS\_BSW\_00323,

**[SWS\_WdgM\_00279]** ⌈If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-125-3) is enabled: The function WdgM\_CheckpointReached shall report the error to default error tracer with error code WDGM\_E\_UNINIT, without any further effect, if the Watchdog Manager is in WDGM\_GLOBAL\_STATUS\_DEACTIVATED.⌋( SRS\_BSW\_00323,

**[SWS\_WdgM\_00396]** ⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-125-3) is disabled: The function WdgM\_CheckpointReached shall return without any effect if the Watchdog Manager is in WDGM\_GLOBAL\_STATUS\_DEACTIVATED. ⌋ (SRS\_BSW\_00323,

enabled.

SRS\_BSW\_00350)

SRS\_BSW\_00350)

SRS\_BSW\_00350)

SRS\_BSW\_00350)

SRS\_BSW\_00350)

98 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**[SWS\_WdgM\_00171]** ⌈The WdgM\_GetLocalStatus service shall return the

There are optional checks that are executed if and only if WdgMDevErrorDetect is

**[SWS\_WdgM\_00172]** ⌈If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-125-3) is enabled, the parameter SEID shall be checked for being in the list of entities under control of the Watchdog Manager. In case of an error, the service shall not be executed and the error shall be reported to the Default Error

**[SWS\_WdgM\_00284]** ⌈If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-125-3) is enabled, the routine shall check if the parameter CheckpointID is within the set of *Checkpoints* (see [\[ECUC\\_WdgM\\_00303\]](#page-129-2)) associated with the *Supervised Entity* given by the parameter SEID. In case of an error, the service shall not be executed and the error shall be reported to the Default Error Tracer with the error code WDGM\_E\_CPID.⌋(SRS\_BSW\_00323,

> Std\_ReturnType WdgM\_GetLocalStatus ( WdgM\_SupervisedEntityIdType SEID, WdgM\_LocalStatusType\* Status

> > be returned.

*Parameters (out)* Status Supervision status of the given supervised entity.

*Description* Returns the supervision status of an individual Supervised Entity.

individual supervision status of the given *Supervised Entity*.⌋()

*Parameters (in)* SEID Identifier of the supervised entity whose supervision status shall

E\_OK: Current supervision status successfully returned

E\_NOT\_OK: Returning current supervision status failed

<span id="page-97-0"></span>SRS\_BSW\_00350)

**[SWS\_WdgM\_00169]**⌈

*Service ID [hex]* 0x0c

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Return value* Std\_Return-

*Available via* WdgM.h

⌋(SRS\_BSW\_00310)

enabled.

Type

*Syntax*

*Parameters* 

**8.3.7 WdgM\_GetLocalStatus**

*Service Name* WdgM\_GetLocalStatus

)

99 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Return value* Std\_ReturnType E\_OK: Current supervision status successfully returned

E\_NOT\_OK: Returning current supervision status failed

*Parameters (out)* Status Global supervision status of the Watchdog Manager.

Tracer with the error code WDGM\_E\_PARAM\_SEID.⌋(SRS\_BSW\_00323,

**[SWS\_WdgM\_00257]** ⌈If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-125-3) is enabled, the routine shall check if NULL pointers are passed for OUT parameters. In case of an error, the service shall not be executed and the error shall be reported to the Default Error Tracer with the error code

**[SWS\_WdgM\_00173]** ⌈If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-125-3) is enabled: The function WdgM\_GetLocalStatus shall report the error to default error tracer with error code WDGM\_E\_UNINIT, without any further effect, if the Watchdog Manager is in WDGM\_GLOBAL\_STATUS\_DEACTIVATED.⌋ ( SRS\_BSW\_00323,

**[SWS\_WdgM\_00397]** ⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-125-3) is disabled: The function WdgM\_GetLocalStatus shall return without any effect if the Watchdog Manager is in WDGM\_GLOBAL\_STATUS\_DEACTIVATED. ⌋ (SRS\_BSW\_00323,

> Std\_ReturnType WdgM\_GetGlobalStatus ( WdgM\_GlobalStatusType\* Status

WDGM\_E\_INV\_POINTER.⌋(SRS\_BSW\_00323, SRS\_BSW\_00350)

SRS\_BSW\_00350)

SRS\_BSW\_00350)

SRS\_BSW\_00350)

**[SWS\_WdgM\_00175]**⌈

*Service ID [hex]* 0x0d

*Parameters (in)* None

*Parameters (inout)* None

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

<span id="page-98-0"></span>**8.3.8 WdgM\_GetGlobalStatus**

*Service Name* WdgM\_GetGlobalStatus

)

100 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

void WdgM\_PerformReset (

*Description* Returns the global supervision status of the Watchdog Manager.

**[SWS\_WdgM\_00344]** ⌈If development error detection for the Watchdog Manager module is enabled, then the function WdgM\_GetGlobalStatus shall check whether the parameter Status is a NULL pointer (NULL\_PTR). If Status is a NULL pointer, then the function shall raise the development error WDGM\_E\_INV\_POINTER (i.e.

There are optional checks that are executed if and only if WdgMDevErrorDetect is

**[SWS\_WdgM\_00258]** ⌈If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-125-3) is enabled, the routine shall check if NULL pointers are passed for OUT parameters. In case of an error, the service shall not be executed and the error shall be reported to the Default Error Tracer with the error code

**[SWS\_WdgM\_00176]** ⌈If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-125-3) is enabled, the routine shall check if the Watchdog Manager is initialized. In case of an error, the service shall not be executed and the error shall be reported to the Default Error Tracer with the error code

WDGM\_E\_INV\_POINTER.⌋(SRS\_BSW\_00323, SRS\_BSW\_00350)

WDGM\_E\_UNINIT.⌋(SRS\_BSW\_00323, SRS\_BSW\_00350)

void

)

<span id="page-99-0"></span>**8.3.9 WdgM\_PerformReset**

*Service ID [hex]* 0x0f

*Parameters (in)* None

*Parameters (inout)* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service Name* WdgM\_PerformReset

**[SWS\_WdgM\_00264]**⌈

*Syntax*

*Available via* WdgM.h

invalid pointer), without any further effect.⌋()

⌋(SRS\_BSW\_00310)

enabled.

101 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Parameters (out)* None

*Return value* None

*Available via* WdgM.h

anymore.

enabled.

SRS\_BSW\_00350)

**[SWS\_WdgM\_00346]**⌈

⌋(SRS\_BSW\_00310, SRS\_ModeMgm\_09232)

shall not update the trigger condition anymore.⌋()

(SRS\_BSW\_00323, SRS\_BSW\_00350)

<span id="page-100-0"></span>**8.3.10 WdgM\_GetFirstExpiredSEID**

*Service Name* WdgM\_GetFirstExpiredSEID

*Description* Instructs the Watchdog Manager to cause a watchdog reset.

the trigger condition for all configured Watchdog Drivers to 0 (zero).⌋()

Thereby, the hardware watchdogs will cause an external hardware reset.

**[SWS\_WdgM\_00232]** ⌈When this service is called, the Watchdog Manager shall set

**[SWS\_WdgM\_00233]** ⌈After this service has been called, the Watchdog Manager

When this API has been called, *Global Supervision Status* is not considered

There are optional checks that are executed if and only if WdgMDevErrorDetect is

**[SWS\_WdgM\_00270]** ⌈If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-125-3) is enabled: The function WdgM\_PerformReset shall report the error to default error tracer with error code WDGM\_E\_UNINIT, without any further effect, if the Watchdog Manager is in WDGM\_GLOBAL\_STATUS\_DEACTIVATED.⌋

**[SWS\_WdgM\_00401]** ⌈ If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-125-3) is disabled: The function WdgM\_PerformReset shall return without any effect if the Watchdog Manager is in WDGM\_GLOBAL\_STATUS\_DEACTIVATED. ⌋ (SRS\_BSW\_00323,

102 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

Std\_ReturnType WdgM\_GetFirstExpiredSEID ( WdgM\_SupervisedEntityIdType\* SEID

*(out)* SEID Identifier of the supervised entity that first reached the state WDGM\_LOCAL\_STATUS\_EXPIRED.

*Description* Returns SEID that first reached the state WDGM\_LOCAL\_STATUS\_EXPIRED.

**[SWS\_WdgM\_00347]** ⌈If development error detection for the Watchdog Manager module is enabled, then the function WdgM\_GetFirstExpiredSEID() shall check whether the parameter SEID is a NULL pointer (NULL\_PTR). If Status is a NULL pointer, then the function shall raise the development error WDGM\_E\_INV\_POINTER

**[SWS\_WdgM\_00348]** ⌈ The function WdgM\_GetFirstExpiredSEID() shall be

**[SWS\_WdgM\_00349]** ⌈The function WdgM\_GetFirstExpiredSEID() shall read the SEID from non-initialized RAM location, stored as a double-inverse value. In case the value and the inverse value do not correspond to each other, then the function shall return E\_NOT\_OK and shall write 0 to \*SEID. In case the value and the inverse value correspond, the function shall return E\_OK and set write the read value to

E\_NOT\_OK: Error when returning the SEID

E\_OK: SEID successfully returned

*Syntax*

)

*Service ID [hex]* 0x10

*Parameters (in)* None

*(inout)* None

*Return value* Std\_Return-

*Available via* WdgM.h

Type

(i.e. invalid pointer), without any further effect.⌋()

available before WdgM\_Init.⌋()

**8.4 Call-back Notifications**

*Parameters* 

*Parameters* 

⌋()

<span id="page-101-0"></span>\*SEID.⌋()

Not Applicable

*Sync/Async* Synchronous

*Reentrancy* Reentrant

103 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

<span id="page-102-0"></span>**8.5 Scheduled Functions**

**8.5.1 WdgM\_MainFunction**

*Service Name* WdgM\_MainFunction

)

⌋(SRS\_BSW\_00310, SRS\_BSW\_00373)

void

**[SWS\_WdgM\_00159]**⌈

*Service ID [hex]* 0x08

*Available via* SchM\_WdgM.h

*Syntax*

<span id="page-102-1"></span>These functions are directly called by Basic Software Scheduler.

void WdgM\_MainFunction (

*Description* Performs the processing of the cyclic Watchdog Manager jobs.

**[SWS\_WdgM\_00324]** ⌈The function WdgM\_MainFunction()shall perform the *Alive Supervision* for the reported *Supervised Entity* using the reported *Checkpoint*. The input of this function shall be the *Alive Counters* of the *Checkpoint*. The output of this

**[SWS\_WdgM\_00404]** ⌈ The function WdgM\_MainFunction() shall perform the *Deadline Supervision* (detection of timeouts) for the all *Supervised Entities* with active *Deadline Supervision*s (e.g. reached a *Deadline Start Checkpoints* and before reaching the corresponding *Deadline End Checkpoint*). The output shall be an

updated result of *Deadline Supervision* for the *Supervised Entity*.⌋(RS\_HM\_09235)

**[SWS\_WdgM\_00325]** ⌈Based on the results from *Alive*, *Deadline* and *Logical Supervision*, for each activated *Supervised Entity* the function

**[SWS\_WdgM\_00351]** ⌈For the first *Supervised Entity* that switched to the state WDGM\_LOCAL\_STATUS\_EXPIRED since the last time WdgM\_Init() was called, the function WdgM\_MainFunction() shall store the SEID of that *Supervised Entity*

WdgM\_MainFunction() shall determine the *Local Supervision Status*.⌋()

in a non-initialized RAM, as a double-inverted value (i.e. SEID and ~SEID).⌋()

function shall be the *Results* of *Alive Supervision* for the *Supervised Entity*.⌋()

104 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**[SWS\_WdgM\_00326]** ⌈Based on the *Local Supervision Status* of each activated *Supervised Entity*, the function WdgM\_MainFunction() shall determine the *Global* 

**[SWS\_WdgM\_00415] {DRAFT}** ⌈If multiple Main Functions were configured (see WdgMMainFunction), each Main Function shall have function name WdgM\_MainFunction\_<shortName>. The suffix <shortName> shall be derived from the short name of the WdgMMainFunction configuration container in the ECU

**[SWS\_WdgM\_00039]** ⌈If the configuration parameter WdgMDevErrorDetect [\[ECUC\\_WdgM\\_00301\]](#page-125-3) is enabled, the routine shall check if the Watchdog Manager is initialized. In case of an error, the main function shall not be executed and the development error shall be reported to the Default Error Tracer with the error code

WDGM\_E\_UNINIT.⌋(SRS\_BSW\_00323, SRS\_BSW\_00350, SRS\_BSW\_00406)

Note: BswM\_WdgM\_RequestPartitionReset has been set to obsolete since R21-11.

In this chapter all interfaces required from other modules are listed.

*Supervision Status*.⌋()

configuration.⌋()

<span id="page-103-0"></span>**8.6 Expected Interfaces**

105 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

This chapter defines all interfaces which are required to fulfill an optional functionality

«module» WdgM

«mandatory»

Det\_ReportRuntimeError

<span id="page-104-2"></span><span id="page-104-0"></span>**8.6.1 Mandatory Interfaces**

**[SWS\_WdgM\_00161]**⌈

*API Function Header* 

**8.6.2 Optional Interfaces**

*File Description*

the module.

Det\_Report-

WdgIf\_Set-

of the module.

<span id="page-104-1"></span>⌋()

AUTOSAR CP R21-11

Mcu\_PerformReset

«optional»

«optional»

**Figure 13: Expected Interfaces**

This chapter defines all interfaces, which are required to fulfill the core functionality of

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then this callout shall be called.

GetElapsedValue Os.h This service gets the number of ticks between the current tick value and a previously read tick value.

WdgIf\_SetMode WdgIf.h Map the service WdgIf\_SetMode to the service Wdg\_SetMode of the corresponding Watchdog Driver.

TriggerCondition WdgIf.h Map the service WdgIf\_SetTriggerCondition to the service Wdg\_Set

TriggerCondition of the corresponding Watchdog Driver.

«optional»

«mandatory»

«optional»

«mandatory»

«mandatory»

BswM\_WdgM\_RequestPartitionReset

Det\_ReportError

Dem\_SetEventStatus

GetElapsedValue

WdgIf\_SetMode

WdgIf\_SetTriggerCondition

Function called by WdgM to request a partition reset.

Called by SW-Cs or BSW modules to report monitor status information to the Dem. BSW modules calling Dem\_SetEvent Status can safely ignore the return value. This API will be available only if ({Dem/DemConfigSet/DemEventParameter/ DemEventReportingType} == STANDARD\_REPORTING)

Returns the Id of the connected Software Cluster for a Notifier Handle of a Provide Resource Entry or Provide Handle of a

Returns the Id of the connected Software Cluster for a Notifier Handle of a Provide Resource Entry or a Provide Handle of a

Returns the Id of the connected Software Cluster for a Notifier Handle of a Provide Resource Entry or a Provide Handle of a

Returns a handle of a Resource Entry in a Resource Entry

Returns the number of actually used - and thereby connected

Returns the number of actually used - and thereby connected

**Tags:** atp.Status=obsolete

Require Resource Entry **Tags:** atp.Status=draft

Require Resource Entry **Tags:** atp.Status=draft

Require Resource Entry **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

106 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**[SWS\_WdgM\_00162]**⌈

BswM\_WdgM\_- RequestPartitionReset

(obsolete)

*API Function Header* 

Dem\_SetEventStatus Dem.h

SwCluC\_BManif\_Get-ConSwClusterId\_<- ResourceEntryGroup>- \_<Handle> (draft)

SwCluC\_BManif\_Get-ConSwClusterId\_<- ResourceEntryGroup>- \_<ResourceEntry>\_<- Handle> (draft)

SwCluC\_BManif\_Get-Handle\_<Resource-EntryGroup>\_<Handle>

SwCluC\_BManif\_Get-Handle\_<Resource-EntryGroup>\_<- ResourceEntry>\_<- Handle> (draft)

SwCluC\_BManif\_Get-NoOfHandleSets\_<- Resource Entry Group>

SwCluC\_BManif\_Get-NoOfHandleSets\_<- Resource Entry - Group>\_<Resource -

**8.6.3 Configurable Interfaces**

Entry> (draft)

Not Applicable

(draft)

(draft)

<span id="page-105-0"></span>⌋()

*File Description*

Det\_ReportError Det.h Service to report development errors.

Mcu\_PerformReset Mcu.h The service performs a microcontroller reset.

Group

- handle sets.

- handle sets

BswM\_ WdgM.h

SwCluC\_ BManif.h

SwCluC\_ BManif.h

SwCluC\_ BManif.h

SwCluC\_ BManif.h

SwCluC\_ BManif.h

SwCluC\_ BManif.h

107 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

<span id="page-106-0"></span>**8.6.4 Job End Notification**

Not Applicable

108 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

This chapter specifies the AUTOSAR Interfaces which are provided by the Watchdog Manager module. The SW-C description of the Watchdog Manager Service will define the Watchdog Manager ports available to SW-Cs and CDDs. Each AUTOSAR SW-C or CDD that uses the service must contain service ports in its own description. These ports are typed with the same interfaces and have to be connected to the ports of the Watchdog Manager module, so that the RTE can generate the

The *Local Supervision Status* and the *Global Supervision Status* of the Watchdog Manager module are reported to SW-Cs and CDDs through mode ports. An SW-C and CDD can define its own mode port with the same interface as the mode ports of the Watchdog Manager module. Afterwards the SW-C or CDD can query the status and will be informed of status changes via the mode port. In addition, the SW-C can define Runnables that are started or stopped by the RTE because of status changes.

BSW modules can call the WdgM API functions directly and taking into account the

**[SWS\_WdgM\_00416] {DRAFT}** ⌈ For clustered software architecture (one Host SWCL and zero or more Applicative SWCL), Host SWCL shall provide all Ports and corresponding Port Interfaces with all Operations and ModeGroups which are

**[SWS\_WdgM\_00417] {DRAFT}** ⌈For clustered software architecture, Applicative SWCL shall provide following Ports and corresponding Port Interfaces with listed Operations and ModeGroups which are permanently available or enabled by

 Port: localSupervision\_{SupervisedEntityCheckpointName} [SWS\_WdgM\_00147] (Port Interface: WdgM\_LocalSupervision

 Port: globalSupervision [SWS\_WdgM\_91002] (Port Interface: WdgM\_GlobalSupervision [SWS\_WdgM\_91001] with the Operation:

 Port: mode\_{SupervisedEntityName} [SWS\_WdgM\_00149] (Port Interface: WdgM\_LocalMode [SWS\_WdgM\_00335] with the ModeGroup: currentMode)

[SWS\_WdgM\_00333] with the Operation: CheckpointReached)

<span id="page-107-0"></span>**8.7 Service Interfaces**

configuration.

GetMode)

⌋()

appropriate IDs and the required symbols.

mapping by RTE, or call them via Service Ports using RTE.

permanently available or enabled by configuration.⌋()

109 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Description* This type identifies an individual Supervised Entity for the Watchdog Manager.

<span id="page-108-0"></span>**8.7.1 Ports and Port Interface for Supervision** 

To reduce the number of ports provided by the Watchdog Manager module all interfaces between SW-Cs / CDD and the service are modeled as Client/Server communication. To report *Checkpoints* the sender-receiver paradigm may seem more appropriate, but this kind of modeling would double the number of ports. Therefore, also for this functionality, the Client/Server paradigm has been chosen.

The unique *Supervised Entity* IDs are used to identify the *Supervised Entities* within an ECU. In order to keep the application code independent of the configuration of ECU-dependent *Supervised Entity* IDs, the IDs used by SW-Cs and CDDs are not modeled explicitly as data elements to be passed between SW-C and service. These IDs are modeled as "port defined argument values" of the Provide Ports of the Watchdog Manager module. As a consequence, the *Supervised Entity* IDs will not show up as arguments in the operations of the client-server interface. As a further consequence for this approach, there will be separate ports for each *Supervised* 

The information passed between the application and the service are:

1. ID to identify a *Supervised Entity* (as port defined argument value) and

The type for this *Supervised Entity Identifier* shall be based on the type *[WdgM\\_SupervisedEntityIdType](#page-87-0)*. This type is defined as uint16. Therefore, the

The range of valid IDs depends on the number of

configured Supervised Entities.

**8.7.1.1 General Approach**

*Entity*.

**8.7.1.2 Data Types**

**[SWS\_WdgM\_00356]**⌈

*Kind* Type

*from* uint16

*Variation* --

*Available* 

⌋()

*Derived* 

2. ID to identify a *Checkpoint*.

following type description is required:

*Range* 0-<Number of Supervised

*via* Rte\_WdgM\_Type.h

Entities> --

*Name* WdgM\_SupervisedEntityIdType

The range of valid IDs depends on the maximum number of configured Checkpoints within all configured

110 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

The type for this *Checkpoint Identifier* shall be based on the type *[WdgM\\_CheckpointIdType](#page-109-0)*. This type is defined as uint16. Therefore, the following

Supervised Entities.

Beware, that the *Checkpoint* ID by itself is not unique. Only the pair of *Supervised* 

All operations are put into two interfaces (one with operations specific for an

This type identifies a Checkpoint in the context of a Supervised Entity for the Watchdog Manager. Note that an individual Checkpoint can only be identified by the

type description is required:

*Name* WdgM\_CheckpointIdType

*Range* 0-<Maximum number of

*via* Rte\_WdgM\_Type.h

**8.7.1.3 Port Interfaces**

**[SWS\_WdgM\_00333]**⌈

*Possible Errors*

*Comment* --

*Variation* --

*IsService* true

Checkpoints> --

pair of Supervised Entity ID and Checkpoint ID.

*Entity* ID and *Checkpoint* ID uniquely identifies a *Checkpoint*.

individual *Supervised Entity*, and one for global WdgM operations).

*Name* WdgM\_LocalSupervision

<span id="page-109-0"></span>**[SWS\_WdgM\_00357]**⌈

*Kind* Type

*from* uint16

*Derived* 

*Description*

*Available* 

⌋()

*Variation* --

111 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Comment* Indicates to the Watchdog Manager that a Checkpoint within a Supervised Entity

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Comment* Supervision status of the given supervised entity.

*Comment* Returns the supervision status of an individual Supervised Entity.

*Type* WdgM\_LocalStatusType

*Operation* CheckpointReached

E\_OK E\_NOT\_OK

*Variation* --

**[SWS\_WdgM\_91004]**⌈

*Possible Errors*

*Variation* --

*Possible Errors* E\_OK

**[SWS\_WdgM\_91001]**⌈

*Comment* --

*Variation* --

*IsService* true

*Parameters*

⌋()

*Comment* --

*Variation* --

*IsService* true

*Operation* GetLocalStatus

Status

*Direction* OUT

*Variation* --

E\_NOT\_OK

*Name* WdgM\_GlobalSupervision

*Possible Errors*

⌋()

has been reached.

*Name* WdgM\_LocalSupervisionStatus

0 E\_OK Operation successful

*Comment* Identifier of the supervised entity that first reached the state WDGM\_

*Comment* Global supervision status of the Watchdog Manager.

1 E\_NOT\_OK Operation failed

*Comment* Returns SEID that first reached the state WDGM\_LOCAL\_STATUS\_EXPIRED.

*Type* WdgM\_SupervisedEntityIdType

LOCAL\_STATUS\_EXPIRED.

*Comment* Returns the global supervision status of the Watchdog Manager.

*Type* WdgM\_GlobalStatusType

*Comment* Returns the current mode of the Watchdog Manager.

*Direction* OUT

*Type* WdgM\_ModeType

112 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Comment* Current mode of the Watchdog Manager.

*Possible Errors*

*Variation* --

*Parameters*

*Possible Errors*

*Parameters*

*Parameters*

*Operation* GetFirstExpiredSEID

SEID

*Direction* OUT

*Variation* --

Status

*Direction* OUT

*Variation* --

E\_NOT\_OK

Mode

E\_OK E\_NOT\_OK

*Operation* GetGlobalStatus

*Variation* --

*Possible Errors* E\_OK

*Variation* --

*Operation* GetMode

113 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

Compared to the API, the "WdgM\_" prefix in the names is not required, because the names given here will show up in the XML not globally but as part of an interface

[Figure 14](#page-113-0) shows how AUTOSAR Software components (single or multiple instances) are connected via service ports to the Watchdog Manager module. On the left side, there are two instances (swc1 and swc2) of component SWC Type A and one

*Variation* --

*Comment* Instructs the Watchdog Manager to cause a watchdog reset.

E\_NOT\_OK

*Comment* Sets the current mode of Watchdog Manager.

*Direction* IN

*Variation* --

E\_NOT\_OK

instance (swc3) of component SWC Type B.

*Type* WdgM\_ModeType

*Comment* One of the configured Watchdog Manager modes.

Mode

*Possible Errors* E\_OK

*Variation* --

*Possible Errors* --

*Variation* --

*Possible Errors* E\_OK

*Parameters*

description.

**8.7.1.4 Service Ports**

⌋()

*Operation* SetMode

*Operation* PerformReset

alive000 / alive000

WdgM\_LocalSupervision

WdgM\_LocalSupervision

WdgM\_LocalSupervision

WdgM\_LocalSupervision

WdgM\_LocalSupervision

<span id="page-113-0"></span>**Figure 14: Example of SW-Cs connected to the Watchdog Manager via service ports**

On the Watchdog Manager side, there is one port per *Supervised Entity* providing all the services of the interface WdgM\_AliveSupervision described above. Each *Supervised Entity* has one port for requiring those services for each *Supervised* 

**[SWS\_WdgM\_00146]** ⌈The Watchdog Manager module shall provide a single

To be able to match a *Supervision* port with its corresponding mode port for Status

The *Local Supervision* ports of the Watchdog Manager module is named as follows:

service port for *Supervision* for each *Supervised Entity* that is configured.

*Kind* ProvidedPort *Interface* WdgM\_LocalSupervision

*Name* localSupervision\_{SupervisedEntityCheckpointName}

swc1: SWC Type A

swc2: SWC Type A

swc3: SWC Type B

*Entity* associated with that application.

**[SWS\_WdgM\_00147]**⌈

Reporting, a naming convention is necessary.⌋()

se1 / se1

se2 / se2

se1 / se1

se2 / se2

se / se

alive001 / alive001

alive002 / alive002

alive003 / alive003

alive004 / alive004

114 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Description* This port provides the Supervision interface of one Supervised Entity Checkpoint

AUTOSAR CP R21-11

:WdgM

115 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

to a SWC.

*Type* WdgM\_SupervisedEntityIdType

MSupervisedEntity/WdgMCheckpoint.SHORT-NAME)}

*Kind* ProvidedPort *Interface* WdgM\_LocalSupervisionStatus

*Description* This port provides the Supervision status interface of one Supervised

*Type* WdgM\_SupervisedEntityIdType

*Variation* SupervisedEntityName = {ecuc(WdgM/WdgMGeneral/WdgMSupervised

The *Global Supervision* ports of the Watchdog Manager module is named as follows:

*Kind* ProvidedPort *Interface* WdgM\_GlobalSupervision

*Description* This port provides the Global Supervision interface of the WdgM.

The *Supervision* service does not return any service specific error codes.

*Type* WdgM\_CheckpointIdType

*Name* localSupervisonStatus\_{SupervisedEntityName}

Entity to a SWC.

Entity.SHORT-NAME)}

*Value* {ecuc(WdgM/WdgMGeneral/WdgMSupervisedEntity/Wdg

*Value* ecuc{WdgM/WdgMGeneral/WdgMSupervisedEntity/Wdg MCheckpoint/WdgMCheckpointId}

SupervisedEntityCheckpointName = {ecuc(WdgM/WdgMGeneral/Wdg

*Value* {ecuc(WdgM/WdgMGeneral/WdgMSupervisedEntity/Wdg

MSupervisedEntityId.value)}

MSupervisedEntityId.value)}

MSupervisedEntity.SHORT-NAME)}\_{ecuc(WdgM/WdgMGeneral/Wdg

*Port Defined* 

**[SWS\_WdgM\_91003]**⌈

*Port Defined Argument Value(s)*

**[SWS\_WdgM\_91002]**⌈

*Variation* --

**8.7.1.5 Error Codes**

*Name* globalSupervision

*Argument Value(s)*

*Variation*

⌋()

⌋()

⌋()

116 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Description* The category of ModeDeclarationGroup WdgM\_Mode is EXPLICIT\_ORDER, The

SUPERVISION\_OK 0

SUPERVISION\_FAILED 1

SUPERVISION\_EXPIRED 2

SUPERVISION\_STOPPED 3

SUPERVISION\_DEACTIVATED 4

<span id="page-115-0"></span>**8.7.2 Ports and Port Interface for Status Reporting**

To control the state-dependent behavior of SW-Cs and CDDs, the RTE provides the mechanism of mode ports. A mode manager can switch between different modes that are defined in the mode port. The SW-C / CDD that connects to the mode port

The SW-C / CDD can declare Runnables that are started or stopped by the

According to RTE Specification [\[5\]](#page-18-5) a mode port has a ModeSwitchInterface. The mode manager, here the Watchdog Manager module, is the sender and the SW-Cs

The Watchdog Manager module uses mode ports to provide two kinds of information: First, it provides the *Local Supervision Status* of each *Supervised Entity*. Therefore, the Watchdog Manager module has a mode port for each

 Second, the Watchdog Manager module provides the *Global Supervision Status* which reflects the combined *Supervision Status* of all *Supervised* 

The mode declaration group WdgM\_Mode represents the modes of the Watchdog

The SW-C / CDD can query the current mode via the mode port.

*Entities*. Therefore, it has one additional mode port.

Manager module that will be notified to the SW-Cs / CDDs and the RTE.

**8.7.2.1 General Approach**

are the receivers.

**8.7.2.2 Data Types**

**[SWS\_WdgM\_00334]**⌈

*On transition value* <sup>255</sup>

*Modes*

*Name* WdgM\_Mode

*Kind* ModeDeclarationGroup

*Category* EXPLICIT\_ORDER

*Initial mode* SUPERVISION\_OK

*Supervised Entity*.

can use the mode information in two ways:

RTE because of mode changes.

117 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

attribute value for the ModeDeclaration are set as following:

failures.

2

4

disabled.

*Description* This type shall be used for variables that represent the current status of supervision for

The onTransitionValue is defined as 255

= 4

*Name* WdgM\_LocalStatusType

WDGM\_LOCAL\_ STATUS\_OK <sup>0</sup>

WDGM\_LOCAL\_ STATUS\_FAILED <sup>1</sup>

WDGM\_LOCAL\_ STATUS\_ EXPIRED

WDGM\_LOCAL\_ STATUS\_ DEACTIVATED

individual Supervised Entities.

**[SWS\_WdgM\_00359]**⌈

*Kind* Type

*from* uint8

*Derived* 

*Range*

*Variation* --

*via* Rte\_WdgM\_Type.h

*Name* WdgM\_GlobalStatusType

**[SWS\_WdgM\_00360]**⌈

*Kind* Type

*from* uint8

*Derived* 

*Available* 

⌋()

⌋()

"SUPERVISION\_OK" = 0 "SUPERVISION\_FAILED" = 1 "SUPERVISION\_ EXPIRED" = 2 "SUPERVISION\_STOPPED" = 3 "SUPERVISION\_DEACTIVATED"

The supervision of this Supervised Entity has not shown any

The supervision of this Supervised Entity has failed but can still be "healed". I.e., if the Supervised Entity returns to a normal behavior, its supervision state will also return to WDGM\_LOCAL\_STATUS\_OK. Furthermore, the number of times that the supervision has failed has not yet exceeded a configurable limit. When this limit has been exceeded the state will change to WDGM\_LOCAL\_STATUS\_EXPIRED.

The supervision of this Supervised Entity has failed

The supervision of this Supervised Entity is temporarily

permanently. This state cannot be left.

Supervision has failed but is still within the limit of

Supervision has failed, the allowed limit of failures has been exceeded, but the Watchdog Driver has not yet

Supervision has failed, the allowed limit of failures has been exceeded, and the Watchdog Driver has been instructed to stop triggering. A watchdog reset is about

WdgM is not initialized and therefore will not manage

The actual upper limit depends on the number of configured

118 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

There are two different interfaces to indicate changes in the *Supervision Status* to

modes for Watchdog Manager.

*Description* This type distinguishes the different modes that were configured for the Watchdog

*Range*

*Variation* --

*Available* 

⌋()

WDGM\_GLOBAL\_

WDGM\_GLOBAL\_

WDGM\_GLOBAL\_

WDGM\_GLOBAL\_

WDGM\_GLOBAL\_

STATUS\_ DEACTIVATED

*via* Rte\_WdgM\_Type.h

*Name* WdgM\_ModeType

*Range* 0-<Number of

*via* Rte\_WdgM\_Type.h

**8.7.2.3 Port Interfaces**

Manager.

interested SW-Cs / CDDs and the RTE.

Modes> --

**[SWS\_WdgM\_00358]**⌈

*Kind* Type

*from* uint8

*Variation* --

*Available* 

⌋()

*Derived* 

STATUS\_FAILED <sup>1</sup>

STATUS\_EXPIRED <sup>2</sup>

STATUS\_STOPPED <sup>3</sup>

Watchdog Manager module.

STATUS\_OK <sup>0</sup> Supervision did not show any failures.

allowed failures.

to happen.

the watchdogs.

*Description* This type shall be used for variables that represent the global supervision status of the

4

been instructed to stop triggering.

119 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

ph[se].Switch\_currentMode(RTE\_MODE\_WdgM\_Mode\_SUPERVISION\_OK);

Rte\_Ports\_WdgM\_LocalMode\_P();

\* Called within WdgM. Reports the status/mode of the SE

void WdgM\_NotifyOKToSE(WdgM\_SupervisedEntityIdType se)

The interface WdgM\_LocalMode is used to signal the *Local Supervision Status* of a

The interface WdgM\_GlobalMode is used to signal the *Global Supervision Status*

The reason for defining two different interfaces is the way these interfaces are used. For the WdgM\_GlobalMode interfaces the Watchdog Manager module provides only one single port with that interface. By contrast, for the WdgM\_LocalMode interface the Watchdog Manager module provides as many ports as there are *Supervised Entities*. In order to access these ports efficiently, the Indirect Port API of the RTE can be used. This API provides a list of all ports that have the same interface, e.g.:

*ModeGroup* currentMode WdgM\_Mode

*ModeGroup* currentMode WdgM\_Mode

that is combined from all individual *Supervised Entities*.

*Name* WdgM\_GlobalMode

\* to SW-Cs / CDDs through Rte

Rte\_PortHandle\_WdgM\_LocalMode\_P ph =

single *Supervised Entity*.

**[SWS\_WdgM\_00335]**⌈

**[SWS\_WdgM\_00336]**⌈

*Comment* --

*Variation* --

*IsService* true

⌋()

⌋()

/\*\*

\*/

{

*Comment* --

*Variation* --

*IsService* true

*Name* WdgM\_LocalMode

120 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

To avoid that the mode port for the *Global Supervision Status* shows up in this list, this port uses a different interface, i.e. WdgM\_GlobalMode instead of

[Figure 15](#page-120-0) shows how AUTOSAR Software components (single or multiple instances) are connected via mode and service ports to the Watchdog Manager module. On the left side, there are two instances (swc1 and swc2) of component SWC Type A and one instance (swc3) of component SWC Type B. Each component is connected to the mode ports that correspond to its own *Supervised Entities*. In addition, swc3 is connected to the global mode port and can therefore react to changes in the

combined *Supervision Status* of all *Supervised Entities*.

}

WdgM\_LocalMode.

**8.7.2.4 Mode Ports**

alive000 / alive000

mode000 / mode000

alive001 / alive001

mode001 / mode001

alive003 / alive003

mode003 / mode003

mode002 / mode002

WdM\_LocalMode

WdgM\_LocalSupervision

WdgM\_LocalSupervision

WdM\_LocalMode

WdgM\_LocalSupervision

WdM\_LocalMode

WdgM\_LocalSupervision

WdM\_LocalMode

alive004 / alive004

mode004 / mode004

globalMode / globalMode

alive002 / alive002

121 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

WdgM\_GlobalMode

<span id="page-120-0"></span>**Figure 15: Example of SW-Cs connected to the Watchdog Manager via service ports and mode ports**

**[SWS\_WdgM\_00148]** ⌈The Watchdog Manager module shall provide a single mode port for reporting the *Local Supervision Status* of each *Supervised Entity* that is

WdgM\_LocalSupervision

WdM\_LocalMode

swc1: SWC Type A

swc2: SWC Type A

swc3: SWC Type B

configured.

se1 / se1

> se1Mode / se1Mode

> se2Mode / se2Mode

se1Mode / se1Mode

se2Mode / se2Mode

ecuMode / ecuMode

This results in one mode port per *Supervised Entity*.

seMode / seMode

se2 / se2

se / se

se2 / se2

se1 / se1

AUTOSAR CP R21-11

:WdgM

To be able to match a Supervision port with its corresponding mode port for Status Reporting, a naming convention is necessary.⌋(SRS\_ModeMgm\_09160,

The Watchdog Manager provides mode ports for reporting the *Supervision Status* of

*Variation* SupervisedEntityName = {ecuc(WdgM/WdgMGeneral/WdgMSupervisedEntity/Wdg

<span id="page-121-0"></span>**[SWS\_WdgM\_00197]** ⌈When the *Local Supervision Status* of a single *Supervised Entity* changes, the Watchdog Manager module shall report that change via the

The Watchdog Manager module provides one mode port for reporting the *Global* 

mode port for that *Supervised Entity* immediately after it has been recognized.⌋()

*Kind* ProvidedPort *Interface* WdgM\_GlobalMode

⌋(SRS\_ModeMgm\_09160, SRS\_ModeMgm\_09225, SRS\_ModeMgm\_09162)

Manager module shall report that change via the global mode port.⌋()

resulting *Global Supervision Status* only once.⌋()

<span id="page-121-1"></span>**[SWS\_WdgM\_00198]** ⌈When the *Global Supervision Status* changes, the Watchdog

**[SWS\_WdgM\_00199]** ⌈After computing the *Global Supervision Status* from all *Local Supervision Status*, the Watchdog Manager module shall report any change in the

*Kind* ProvidedPort *Interface* WdgM\_LocalMode

MSupervisedEntityId.SHORT-NAME)}

SRS\_ModeMgm\_09225)

each *Supervised Entity*:

**[SWS\_WdgM\_00149]**⌈

*Description* --

*Supervision Status*:

**[SWS\_WdgM\_00150]**⌈

*Description* --

*Variation* --

*Name* globalmode

⌋()

*Name* mode\_{SupervisedEntityName}

122 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

The resulting behavior is that first all changes in *Local Supervision Status* are reported. Afterwards the *Global Supervision Status* is reported only once and only if it

For instance, if in one *Supervision Cycle* SE1 goes from WDGM\_LOCAL\_STATUS\_OK to WDGM\_LOCAL\_STATUS\_FAILED, WDGM\_LOCAL\_STATUS\_FAILED is reported on the local mode port for SE1. In the same *Supervision Cycle* SE2 goes from WDGM\_LOCAL\_STATUS\_OK to WDGM\_LOCAL\_STATUS\_EXPIRED directly, WDGM\_LOCAL\_STATUS\_EXPIRED is reported on the local mode port for SE2. The resulting *Global Supervision Status* in this *Supervision Cycle* changes from WDGM\_GLOBAL\_STATUS\_OK to WDGM\_GLOBAL\_STATUS\_EXPIRED and only WDGM\_GLOBAL\_STATUS\_EXPIRED is reported on the global mode port. In that example WDGM\_GLOBAL\_STATUS\_FAILED is not reported on the global mode port, because it was only an intermediate state while evaluating a subset of

changed due to the individual changes.

*Supervised Entities*.

123 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

After the initialization of the OS the EcuM should initialize

WdgIf\_SetMode(Std\_ReturnType, uint8, WdgIf\_ModeType)

the Watchdog Manager.

WdgM\_SetMode(Std\_ReturnType,

WdgM\_ModeType)

<span id="page-123-2"></span>**Figure 16: Initialization of the Watchdog Manager module**

124 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

This chapter shows the interactions between the Watchdog Manager and other BSW

The diagram shows the initialization of the Watchdog Manager module. The initialization should be done at a late phase of ECU initialization after the initialization

:EcuM :WdgM :WdgIf

<span id="page-123-0"></span>**9 Sequence Diagrams**

**9.1 Initialization**

of the OS.

<span id="page-123-1"></span>modules as well as *Supervised Entities*.

WdgM\_Init(const WdgM\_ConfigType\*)

125 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

Within this chapter, you find a brief introduction of terms, which are used to differentiate type of configuration parameters. In the subchapter you find concrete

For details refer to the chapter 10.1 "Introduction to configuration specification" in

**[SWS\_WdgM\_00025]** ⌈The parameters of the Watchdog Manager module that shall minimally be configurable at system generation and / or system compile time (pre-

**[SWS\_WdgM\_00029]** ⌈The parameters of the Watchdog Manager module that shall

**[SWS\_WdgM\_00104]** ⌈The precompile options shall be used for code implementations that are not directly generated out of code generators. Therefore, the precompile options support the optimization of re-used source code-file of the Watchdog Manager module according to settings of static

specification issue for parameters in Watchdog Manager context.

<span id="page-124-0"></span>**10 Configuration Specification**

<span id="page-124-1"></span>**10.1Parameter Differentiation**

**10.1.1 Static Configuration Parameters**

**10.1.2 Runtime Configuration Parameters**

configuration.⌋(SRS\_BSW\_00345, SRS\_BSW\_00171)

<span id="page-124-5"></span>**10.2Containers and Configuration Parameters**

<span id="page-124-6"></span>The following variants are supported by Watchdog Manager module:

For details refer to the chapter 10.1.2 "Variants" in *SWS\_BSWGeneral.*

<span id="page-124-4"></span>be configurable at post-build time.⌋()

**10.1.3 Precompile Options**

**10.2.1 Variants**

<span id="page-124-3"></span>compile).⌋(SRS\_BSW\_00345)

<span id="page-124-2"></span>*SWS\_BSWGeneral.*

WdgMGeneral: EcucParamConfContainerDef

WdgMConfigSet: EcucParamConfContainerDef

126 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Link time* --

<span id="page-125-0"></span>**10.2.2 WdgM**

*Included Containers*

*Module Name WdgM*

*Post-Build Variant Support* true

*SWS Item* **ECUC\_WdgM\_00001 :** 

WdgM: EcucModuleDef

upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-125-2"></span><span id="page-125-1"></span>**10.2.3 WdgMGeneral**

*Parent Container* WdgM

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*SWS Item* **ECUC\_WdgM\_00300 :** 

*SWS Item* **ECUC\_WdgM\_00301 :**  *Name* WdgMDevErrorDetect

*Type* EcucBooleanParamDef

<span id="page-125-3"></span>Manager.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* WdgMGeneral

*Parent Container* WdgMGeneral

*Container Name Multiplicity Scope / Dependency* 

*Module Description* Configuration of the WdgM (Watchdog Manager) module.

WdgM.

WdgMConfigSet 1 This container describes one of multiple configuration sets of

WdgMGeneral 1 Container defines all general configuration parameters of the Watchdog Manager.

+container

+container

**Figure 17: Configuration Module WdgM**

*Description* Container defines all general configuration parameters of the Watchdog

*Description* Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

*Supported Config Variants* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

127 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Post-build time* --

*Description* This parameter enables the timeout detection part of the Deadline

false : Timeout detection is disabled.

<span id="page-126-0"></span>*Link time* -- *Post-build time* --

alive-supervision failure.

*Value Configuration Class Pre-compile time* X All Variants

watchdog driver.

*Value Configuration Class Pre-compile time* X All Variants

true: Immediate reset is enabled false: Immediate reset is disabled

<span id="page-126-1"></span>*Link time* -- *Post-build time* --

*Description* This parameter enables/disables the selection of the "OffMode" of the

true: "OffMode" selection is allowed false: "OffMode" selection is disallowed

*Link time* -- *Post-build time* --

*Description* This parameter enables/disablse the immediate reset feature in case of

checkpoint is never reached). true : Timeout detection is enabled.

*Value Configuration Class Pre-compile time* X All Variants

Supervision (needed to detect deadline supervision violation when end

Note: By default this option is disabled for backward compatibility reasons.

*Scope / Dependency* scope: local

*Parent Container* WdgMGeneral

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* WdgMGeneral

*Scope / Dependency* scope: local

*Parent Container* WdgMGeneral

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_WdgM\_00365 :** 

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_WdgM\_00363 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_WdgM\_00339 :**  *Name* WdgMImmediateReset

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_WdgM\_00340 :**  *Name* WdgMOffModeEnabled

*Type* EcucBooleanParamDef

*Name* WdgMEnableTimeoutDetection

Watchdog Manager integration into a SW Architecture with Software Clusters

Watchdog Manger integration into a SW Architecture with Software Clusters is

is disabled. **Tags:**

enabled. **Tags:**

ENABLE\_SW\_CLUSTER\_SUPPORT Additional functionality to support the

WdgM\_GetVersionInfo. Shall be used to remove unneeded code

atp.Status=draft

atp.Status=draft

This container configures how many EcucPartitions specific infrastructure links are required for the WdgM instances in Applicative Software Clusters provided by the Host Software

the initialization of Applicative Software Cluster WdgM

the transmission of supervision results from Applicative Software Cluster WdgM instances to Host WdgM instance

128 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

Such infrastructure links serve for:

instances by Host WdgM instance

*Name* WdgMSwClusterSupport

**Tags:**

*Type* EcucEnumerationParamDef

atp.Status=draft

*Default value* DISABLE\_SW\_CLUSTER\_SUPPORT

scope: local

*SWS Item* **ECUC\_WdgM\_00302 :**  *Name* WdgMVersionInfoApi *Parent Container* WdgMGeneral

*Type* EcucBooleanParamDef

segments.

true: API is enabled false: API is disabled

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Description* This parameter selects the support for SW Architecture with Software Clusters.

*Range* DISABLE\_SW\_CLUSTER\_SUPPORT Additional functionality to support the

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Preprocessor switch to enable/disable the existence of the API

*Link time* -- *Post-build time* --

Cluster.

If the parameter is not set the default behavior DISABLE\_SW\_CLUSTER\_SUPPORT applies.

*Parent Container* WdgMGeneral

*Multiplicity* 0..1

*Post-Build Variant Value* false

*Scope / Dependency* 

*Multiplicity* 1

*Included Containers* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

WdgMBaseSocket 0..\*

*Configuration* 

*Value* 

*Class* 

any other implementation specific purpose which is need for the interaction of Applicative Software Cluster WdgM instances

If the infrastructure connection is specific to one or several EcucPartition(s) the WdgMSocketEcucPartitionRef(s) denotes

Reference to the WdgMInstanceMainFunction which this Supervised Entity belongs to. Relevant to Alive Supervision

This container collects all common (mode-independent) parameters of a Supervised Entity to be supervised by the

This container collects all common (mode-independent) parameters of a Watchdog to be triggered by the Watchdog

and Host WdgM instance

the applicable EcucPartition.

and Deadline Supervision

**Tags:**

**Tags:**

Manager.

WdgMMainFunction 0..\*

WdgMSupervisedEntity 0..65535

WdgMWatchdog 0..255

atp.Status=draft

atp.Status=draft

Watchdog Manager.

129 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

130 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Description* This container collects all common (mode-independent) parameters of a

<span id="page-129-2"></span>Supervised Entity to be supervised by the Watchdog Manager.

WdgMImmediateReset: EcucBooleanParamDef upperMultiplicity = 1 lowerMultiplicity = 0

WdgMOffModeEnabled: EcucBooleanParamDef upperMultiplicity = 1 lowerMultiplicity = 0

WdgMSupervisedEntity: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

WdgMWatchdog: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

+subContainer

+subContainer

+parameter

+subContainer

+subContainer

<span id="page-129-1"></span><span id="page-129-0"></span>**10.2.4 WdgMSupervisedEntity**

*Parent Container* WdgMGeneral

*SWS Item* **ECUC\_WdgM\_00303 :**  *Container Name* WdgMSupervisedEntity

+parameter

+parameter

+parameter

+parameter

+parameter

WdgMEnableTimeoutDetection: EcucBooleanParamDef defaultValue = false

WdgMBaseSocket: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = 1

WdgMMainFunction: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 18: Configuration Container WdgMGeneral**

WdgMSwClusterSupport: EcucEnumerationParamDef defaultValue = DISABLE\_SW\_CLUSTER\_SUPPORT

WdgMVersionInfoApi: EcucBooleanParamDef defaultValue = false

WdgMDevErrorDetect: EcucBooleanParamDef defaultValue = false

WdgMGeneral: EcucParamConfContainerDef AUTOSAR CP R21-11

DISABLE\_SW\_CLUSTER\_SUPPORT: EcucEnumerationLiteralDef

ENABLE\_SW\_CLUSTER\_SUPPORT: EcucEnumerationLiteralDef

+literal

+literal

131 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Description* This is the reference to the final Checkpoint(s) for this Supervised Entity.

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..65535

*Scope / Dependency* scope: local

*Multiplicity* 0..65535

*Post-Build Variant* false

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

*SWS Item* **ECUC\_WdgM\_00304 :**  *Name* WdgMSupervisedEntityId *Parent Container* WdgMSupervisedEntity

*Description* This parameter shall contain the unique identifier of the supervised entity.

*Description* Denotes in which "EcucPartition" the supervised entity is executed. When

*Pre-compile time* X All Variants

the partition is stopped, the supervised entity shall be de-activated in the

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-130-0"></span>*Link time* -- *Post-build time* --

WdgM to avoid an ECU reset.

*Link time* -- *Post-build time* --

<span id="page-130-1"></span>*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This is the reference to the initial Checkpoint for this Supervised Entity.

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ WdgMCheckpoint ]

*Type* Symbolic name reference to [ WdgMCheckpoint ]

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_WdgM\_00360 : (Obsolete)** 

**Tags:**

*Type* Reference to [ EcucPartition ]

*Name* WdgMEcucPartitionRef *Parent Container* WdgMSupervisedEntity

*Pre-compile time* X All Variants

*Description* Reference to the WdgMInstanceMainFunction which this Supervised Entity

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* OS counter used by Watchdog Manager to perform the deadline supervision of the Supervised Entity.

> *Link time* -- *Post-build time* --

> *Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Pre-compile time* X All Variants

belongs to. Relevant to Alive Supervision and Deadline Supervision

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

132 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

WdgMInternalTransition 0..65535 This container defines the graph of Internal Transitions within this Supervised Entity.

WdgMCheckpoint 1..65535 This container collects all Checkpoints of this Supervised

Entity. Each Supervised Entity has at least one Checkpoint.

*Multiplicity* 

*Class* 

*Class* 

*Class* 

*Post-Build Variant Value* false *Multiplicity Configuration* 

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

*SWS Item* **ECUC\_WdgM\_00368 :**  *Name* WdgMMainFunctionRef *Parent Container* WdgMSupervisedEntity

**Tags:**

*Type* Reference to [ WdgMMainFunction ]

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

+destination

+destination

+destination

+subContainer

+destination

133 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Description* This container collects all Checkpoints of this Supervised Entity. Each Supervised Entity has at least one Checkpoint.

WdgMSupervisedEntityId: EcucIntegerParamDef symbolicNameValue = true

WdgMInternalCheckpointInitialRef: EcucReferenceDef

WdgMInternallCheckpointFinalRef: EcucReferenceDef

WdgMInternalTransition: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

WdgMOSCounter: EcucReferenceDef

WdgMMainFunctionRef: EcucReferenceDef

**Figure 19: Configuration Container WdgMSupervisedEntity**

lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-132-1"></span><span id="page-132-0"></span>Note: WdgMEcucPartitionRef has been set to obsolete since R21-11.

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 65535 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 65535 requiresSymbolicNameValue = true

+subContainer

+reference

+reference

+parameter

+reference

+reference

**10.2.5 WdgMCheckpoint**

*SWS Item* **ECUC\_WdgM\_00305 :**  *Container Name* WdgMCheckpoint *Parent Container* WdgMSupervisedEntity

max = 65535 min = 0

WdgMSupervisedEntity: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

AUTOSAR CP R21-11

WdgMCheckpointId: EcucIntegerParamDef symbolicNameValue = true

max = 65535 min = 0

+parameter

WdgMCheckpoint: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

OsCounter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

WdgMMainFunction: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

WdgMCheckpointId: EcucIntegerParamDef symbolicNameValue = true

max = 65535 min = 0

+parameter

**Figure 20: Configuration Container WdgMCheckpoint**

*Description* This container defines the graph of Internal Transitions within this

within this Supervised Entity.

*Link time* --

Supervised Entity.

*Type* Symbolic name reference to [ WdgMCheckpoint ]

*Value Configuration Class Pre-compile time* X All Variants

134 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Description* This is the reference to the destination Checkpoint of a Internal Transition

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

*Range* 0 .. 65535

*Scope / Dependency* scope: local

WdgMCheckpoint: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

<span id="page-133-1"></span><span id="page-133-0"></span>**10.2.6 WdgMInternalTransition**

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*SWS Item* **ECUC\_WdgM\_00345 :**  *Container Name* WdgMInternalTransition *Parent Container* WdgMSupervisedEntity

*SWS Item* **ECUC\_WdgM\_00351 :** 

*Parent Container* WdgMInternalTransition

*Name* WdgMInternalTransitionDestRef

*SWS Item* **ECUC\_WdgM\_00306 :**  *Name* WdgMCheckpointId *Parent Container* WdgMCheckpoint

*Description* This parameter shall contain the unique identifier of Checkpoint.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

135 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Post-build time* --

within this Supervised Entity.

*Link time* -- *Post-build time* --

*Type* Symbolic name reference to [ WdgMCheckpoint ]

*Value Configuration Class Pre-compile time* X All Variants

+reference

*Description* This is the reference to the source Checkpoint of a Internal Transition

WdgMInternalTransitionSourceRef: EcucReferenceDef requiresSymbolicNameValue = true

WdgMInternalTransitionDestRef: EcucReferenceDef requiresSymbolicNameValue = true

<span id="page-134-1"></span>**Figure 21: Configuration Container WdgMInternalTransition**

*Description* This container collects all common (mode-independent) parameters of a

*Description* This parameter shall contain the name of the watchdog instance.

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-134-2"></span>Watchdog to be triggered by the Watchdog Manager.

+reference +destination

*Scope / Dependency* scope: local

*Multiplicity* 1

*No Included Containers* 

WdgMInternalTransition: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-134-0"></span>**10.2.7 WdgMWatchdog**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_WdgM\_00347 :**  *Container Name* WdgMWatchdog *Parent Container* WdgMGeneral

*SWS Item* **ECUC\_WdgM\_00348 :**  *Name* WdgMWatchdogName *Parent Container* WdgMWatchdog

*Type* EcucStringParamDef

*SWS Item* **ECUC\_WdgM\_00350 :** 

*Parent Container* WdgMInternalTransition

*Name* WdgMInternalTransitionSourceRef

AUTOSAR CP R21-11

WdgMCheckpoint: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

136 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Description* This container describes one of multiple configuration sets of WdgM.

*Link time* -- *Post-build time* --

*Description* Reference to one device container of Watchdog Interface. In the

*Link time* -- *Post-build time* --

> WdgMWatchdogName: EcucStringParamDef

WdgMWatchdogDeviceRef: EcucReferenceDef requiresSymbolicNameValue = true

WdgIfDevice: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

<span id="page-135-3"></span>**Figure 22: Configuration Container WdgMWatchdog**

+destination

*Type* Symbolic name reference to [ WdgIfDevice ]

+reference

+parameter

*Value Configuration Class Pre-compile time* X All Variants

referenced container WdgIfDevice, the parameter WdgIfDeviceIndex

contains the Index parameter that WdgM has to use for WdgIf\_SetTriggerCondition calls for that watchdog instance.

*Scope / Dependency* scope: local

*Multiplicity* 1

*No Included Containers* 

WdgMWatchdog: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-135-1"></span><span id="page-135-0"></span>**10.2.8 WdgMConfigSet**

*Parent Container* WdgM

*Configuration Parameters* 

*SWS Item* **ECUC\_WdgM\_00337 :**  *Container Name* WdgMConfigSet

<span id="page-135-2"></span>*SWS Item* **ECUC\_WdgM\_00336 :**  *Name* WdgMInitialMode *Parent Container* WdgMConfigSet

*Parent Container* WdgMWatchdog

*SWS Item* **ECUC\_WdgM\_00349 :**  *Name* WdgMWatchdogDeviceRef AUTOSAR CP R21-11

WdgIfDeviceIndex: EcucIntegerParamDef symbolicNameValue = true

min = 0 max = 255

+parameter

137 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Description* Reference to the DemEventParameter which shall be issued when the

specific error references.

*Description* The mode that the Watchdog Manager is in after it has been initialized.

*Post-build time* X VARIANT-POST-BUILD

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can

be extended by vendor-specific error references.

WDGM\_E\_SUPERVISION: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

error occurs. The EventId is taken from the referenced

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

WdgMMode 1..255 The container describes one of several modes of the

+reference

**Figure 23: Configuration Container WdgMConfigSet**

Watchdog Manager.

*Type* Symbolic name reference to [ WdgMMode ]

*Container Name Multiplicity Scope / Dependency* 

0..1

WdgMMode: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 1

+destination

WdgMInitialMode: EcucReferenceDef requiresSymbolicNameValue = true

WdgMDemEventParameterRefs: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

*Multiplicity* 1

*Included Containers* 

WdgMConfigSet: EcucParamConfContainerDef

*Description* 

*Configuration Parameters* 

s

WdgMDemEventParameterRef

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

+reference

+subContainer

<span id="page-136-1"></span><span id="page-136-0"></span>**10.2.9 WdgMDemEventParameterRefs**

*Container Name* WdgMDemEventParameterRefs

*SWS Item* **ECUC\_WdgM\_00353 :** 

*SWS Item* **ECUC\_WdgM\_00362 :**  *Name* WDGM\_E\_SUPERVISION *Parent Container* WdgMDemEventParameterRefs

*Parent Container* WdgMConfigSet

+subContainer

AUTOSAR CP R21-11

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

error "Supervision has failed (Global Supervision Status has reached WDGM\_GLOBAL\_STATUS\_STOPPED) and a watchdog reset will occur"

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

<span id="page-137-2"></span>*Post-build time* X VARIANT-POST-BUILD

has occurred.

*Type* Symbolic name reference to [ DemEventParameter ]

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* The container describes one of several modes of the Watchdog Manager.

*Description* This parameter shall be used to define a value that fixes the amount of

REACHED THE STATE EXPIRED.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

<span id="page-137-1"></span>expired supervision cycles for how long the blocking of watchdog triggering shall be postponed, AFTER THE GLOBAL SUPERVISION STATUS HAS

<span id="page-137-3"></span>*Post-build time* X VARIANT-POST-BUILD

instance passed as a parameter to the WdgM\_SetMode service.

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Container Name* WdgMMode *Parent Container* WdgMConfigSet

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

<span id="page-137-0"></span>*No Included Containers* 

**10.2.10 WdgMMode**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Class* 

138 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Description* This parameter fixes the identifier for the mode. This identifier is for

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Value Configuration Class Pre-compile time* X All Variants

139 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Link time* -- *Post-build time* --

*Description* This parameter defines the Supervision Cycle which is multiple of the

period of the corresponding main function WdgM\_MainFunction.

This container collects all configuration parameters of Alive-Supervision of one Checkpoint. Note that each Checkpoint may have different parameters. For example, it

may have different min and max margin.

Local Status of a Supervised Entity.

triggering of hardware watchdogs.

Deadline Supervision for a Supervised Entity.

0..65535 This container collects all configuration parameters for Logical Supervision for one external graph.

This container provides configuration values for a

WdgMMainFunction which apply in a specific WdgMMode.

*Scope / Dependency* scope: local

*Parent Container* WdgMMode

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

n

*Range* ]0 .. INF[

*Scope / Dependency* scope: ECU

WdgMAliveSupervision 0..65535

WdgMMainFunctionModeProps 0..\*

WdgMExternalLogicalSupervisio

*SWS Item* **ECUC\_WdgM\_00330 : (Obsolete)** 

Unit: [s] **Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Link time* -- *Post-build time* --

WdgMDeadlineSupervision 0..65535 This container collects all configuration parameters for

WdgMLocalStatusParams 0..65535 This container collects all configuration parameters for the

atp.Status=draft WdgMTrigger 0..255 This container collects all configuration parameters for the

**Tags:**

*Name* WdgMSupervisionCycle

*Type* EcucFloatParamDef

140 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

<span id="page-139-2"></span>This container collects all configuration parameters of Alive-Supervision of

one Checkpoint. Note that each Checkpoint may have different parameters. For example, it may have different min and max margin.

WdgMModeId: EcucIntegerParamDef

symbolicNameValue = true

WdgMAliveSupervision: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

WdgMDeadlineSupervision: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

WdgMTrigger: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 255

WdgMMainFunctionModePropsTimePeriod: EcucFloatParamDef

**Figure 24: Configuration Container WdgMMode**

WdgMMainFunctionModePropsMainFunctionRef: EcucReferenceDef

WdgMExpiredSupervisionCycleTol: EcucIntegerParamDef

WdgMExternalLogicalSupervision: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

WdgMLocalStatusParams: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

min = 0 max = 65535

min = 0 max = INF

+reference

+parameter

<span id="page-139-1"></span><span id="page-139-0"></span>**10.2.11 WdgMAliveSupervision**

*Parent Container* WdgMMode

*SWS Item* **ECUC\_WdgM\_00308 :**  *Container Name* WdgMAliveSupervision

+parameter

+subContainer

+subContainer

+subContainer

+parameter

+subContainer

+subContainer

lowerMultiplicity = 1 upperMultiplicity = 1

max = 255 min = 0

WdgMMode: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 1

WdgMMainFunctionModeProps: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

*Description* 

*Configuration Parameters* 

AUTOSAR CP R21-11

WdgMMainFunction: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

141 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Description* This parameter shall contain the amount of supervision cycles to be used

*SWS Item* **ECUC\_WdgM\_00311 :** 

*Parent Container* WdgMAliveSupervision

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WdgM\_00313 :**  *Name* WdgMMaxMargin *Parent Container* WdgMAliveSupervision

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WdgM\_00312 :**  *Name* WdgMMinMargin *Parent Container* WdgMAliveSupervision

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WdgM\_00310 :** 

*Parent Container* WdgMAliveSupervision

*Type* EcucIntegerParamDef

*Name* WdgMSupervisionReferenceCycle

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Name* WdgMExpectedAliveIndications

*Description* This parameter contains the amount of expected alive indications of the

*Description* This parameter contains the amount of alive indications of the Checkpoint

*Description* This parameter contains the amount of alive indications of the Checkpoint

the corresponding supervision reference cycle.

the corresponding supervision reference cycle.

according to corresponding SE.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

<span id="page-140-0"></span>Checkpoint within the referenced amount of defined supervision cycles

that are acceptable to be additional to the expected alive indications within

that are acceptable to be missed from the expected alive indications within

as reference by the alive-supervision mechanism to perform the checkup

<span id="page-140-2"></span>*Post-build time* X VARIANT-POST-BUILD

<span id="page-140-1"></span>*Post-build time* X VARIANT-POST-BUILD

<span id="page-140-3"></span>*Post-build time* X VARIANT-POST-BUILD

with counted alive indications according to corresponding SE.

142 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Description* This container collects all configuration parameters for Deadline Supervision for a Supervised Entity.

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_WdgM\_00309 :** 

*Parent Container* WdgMAliveSupervision

*Name* WdgMAliveSupervisionCheckpointRef

supervised.

*Type* Symbolic name reference to [ WdgMCheckpoint ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Reference to Checkpoint within a Supervised Entity that shall be

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

> WdgMExpectedAliveIndications: EcucIntegerParamDef

WdgMMinMargin: EcucIntegerParamDef

WdgMMaxMargin: EcucIntegerParamDef

<span id="page-141-2"></span>**Figure 25: Configuration Container WdgMAliveSupervision**

WdgMSupervisionReferenceCycle: EcucIntegerParamDef

WdgMAliveSupervisionCheckpointRef: EcucReferenceDef requiresSymbolicNameValue = true

min = 0 max = 65535

+parameter

+reference

+parameter

+parameter

+parameter

<span id="page-141-1"></span><span id="page-141-0"></span>**10.2.12 WdgMDeadlineSupervision**

*Parent Container* WdgMMode

*SWS Item* **ECUC\_WdgM\_00314 :**  *Container Name* WdgMDeadlineSupervision

min = 0 max = 255

min = 0 max = 255

min = 1 max = 65535

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*No Included Containers* 

WdgMAliveSupervision: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

AUTOSAR CP R21-11

WdgMCheckpoint: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

143 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Description* This is the reference to the stop Checkpoint for Deadline Supervision.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Multiplicity* 1

*Post-Build Variant Value* true

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Range* [0 .. INF]

*Scope / Dependency* scope: local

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

*Description* This parameter contains the longest time span after which the deadline is

*Description* This parameter contains the shortest time span after which the deadline is

<span id="page-142-0"></span>*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

<span id="page-142-1"></span>considered to be met.

considered to be met.

*Type* Symbolic name reference to [ WdgMCheckpoint ]

*Type* Symbolic name reference to [ WdgMCheckpoint ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This is the reference to the start Checkpoint for Deadline Supervision.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

+destination

WdgMDeadlineStartRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference +destination

WdgMDeadlineStopRef: EcucReferenceDef requiresSymbolicNameValue = true

WdgMDeadlineMin: EcucFloatParamDef

WdgMDeadlineMax: EcucFloatParamDef

**Figure 26: Configuration Container WdgMDeadlineSupervision**

*Description* This container collects all configuration parameters for Logical Supervision

*Description* This is the reference to the final Checkpoint(s) for this External Graph

transitions with a WdgMTransitionProxy.

*Type* Choice symbolic name reference to [ WdgMCheckpoint , WdgMTransitionProxy ]

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

inside the same WdgMExternalLogicalSupervision.

which can end with a WdgMCheckpoint or in case of cross cluster

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

Both WdgMCheckpoint(s) and WdgMTransitionProxy(s) could be mixed

min = 0 max = INF

+parameter

+parameter

<span id="page-143-3"></span><span id="page-143-2"></span>for one external graph.

<span id="page-143-1"></span><span id="page-143-0"></span>**10.2.13 WdgMExternalLogicalSupervision**

*Container Name* WdgMExternalLogicalSupervision

*Name* WdgMExternalCheckpointFinalRef *Parent Container* WdgMExternalLogicalSupervision

*SWS Item* **ECUC\_WdgM\_00319 :** 

*SWS Item* **ECUC\_WdgM\_00324 :** 

*Parent Container* WdgMMode

*Multiplicity* 1..65535

*Scope / Dependency* scope: local

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Configuration Parameters* 

+reference

min = 0 max = INF

144 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Scope / Dependency* scope: local

*No Included Containers* 

WdgMDeadlineSupervision: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

AUTOSAR CP R21-11

WdgMCheckpoint: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

145 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

or final reference.

atp.Status=draft

**Tags:**

*SWS Item* **ECUC\_WdgM\_00323 :** 

*Multiplicity* 1..65535

*Scope / Dependency* scope: local

WdgMCrossClusterTransition 0..65535

WdgMTransitionProxy 0..65535

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Included Containers* 

*Class* 

*Name* WdgMExternalCheckpointInitialRef *Parent Container* WdgMExternalLogicalSupervision

*Container Name Multiplicity Scope / Dependency* 

*Description* This is the reference to the initial Checkpoint(s) for this External Graph

transitions with a WdgMTransitionProxy.

*Type* Choice symbolic name reference to [ WdgMCheckpoint , WdgMTransitionProxy ]

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

inside the same WdgMExternalLogicalSupervision.

<span id="page-144-0"></span>which can start with a WdgMCheckpoint or in case of cross cluster

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

containers)

Transition across Supervised Entities.

Software Cluster and vice versa.

**Tags:**

atp.Status=draft WdgMExternalTransition 0..65535 This container collects the Checkpoints for an External

This container configures a cross cluster transition. A WdgMCrossClusterTransition can be configured

from a WdgMTransitionProxy to another

from a WdgMTransitionProxy to the identical

reached in the Applicative Software Cluster) from a WdgMCheckpoint to a WdgMCheckpoint (in case the cross cluster transition graph is entirely described with WdgMCrossClusterTransition

The WdgMTransitionProxy defines a proxy for a transition between the Host Software Cluster and an Applicative

From the Host Software Cluster perspective a Cross Cluster Transition graph leaves the host after the transition which has the WdgMTransitionProxy as a destination or initial reference and returns in this WdgMTransitionProxy after the configured transitions are occurred in the related Application Software Cluster. Afterwards the transition in the host are expected which are referencing the WdgMTransitionProxy by a source

 from a WdgMCheckpoint to a WdgMTransitionProxy from a WdgMTransitionProxy to a WdgMCheckpoint

WdgMTransitionProxy (in Host Software Cluster only)

WdgMTransitionProxy (in Applicative Software Cluster only for the case that no WdgMCheckpoint has to be

Both WdgMCheckpoint(s) and WdgMTransitionProxy(s) could be mixed

146 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Description* This is the reference to the source Checkpoint of an External Transition.

*Post-build time* X VARIANT-POST-BUILD

WdgMExternalTransition: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

+subContainer

+reference

+reference

<span id="page-145-0"></span>**10.2.14 WdgMExternalTransition**

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_WdgM\_00320 :**  *Container Name* WdgMExternalTransition

*SWS Item* **ECUC\_WdgM\_00322 :** 

*Parent Container* WdgMExternalTransition

*SWS Item* **ECUC\_WdgM\_00321 :** 

*Parent Container* WdgMExternalTransition

*Name* WdgMExternalTransitionSourceRef

*Parent Container* WdgMExternalLogicalSupervision

*Name* WdgMExternalTransitionDestRef

Transition.

Supervised Entities.

*Type* Symbolic name reference to [ WdgMCheckpoint ]

lowerMultiplicity = 1 upperMultiplicity = 65535 requiresSymbolicNameValue = true WdgMExternalCheckpointFinalRef: EcucChoiceReferenceDef

lowerMultiplicity = 1 upperMultiplicity = 65535 requiresSymbolicNameValue = true

<span id="page-145-1"></span>**Figure 27: Configuration Container WdgMExternalLogicalSupervision**

*Description* This container collects the Checkpoints for an External Transition across

*Description* This is the reference to the destination Checkpoint of an External

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

WdgMExternalCheckpointInitialRef: EcucChoiceReferenceDef

WdgMExternalLogicalSupervision: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

+subContainer

WdgMMode: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 1

AUTOSAR CP R21-11

WdgMCheckpoint: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

+destination

147 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Description* This parameter contains the watchdog mode that shall be used for the referenced

*Type* Symbolic name reference to [ WdgMCheckpoint ]

+reference

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Post-build time* X VARIANT-POST-BUILD

WdgMExternalTransitionSourceRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference +destination

WdgMExternalTransitionDestRef: EcucReferenceDef requiresSymbolicNameValue = true

**Figure 28: Configuration Container WdgMExternalTransition**

*Description* This container collects all configuration parameters for the triggering of

WdgIf\_SetTriggerCondition for this watchdog.

<span id="page-146-3"></span>*Post-build time* X VARIANT-POST-BUILD

<span id="page-146-4"></span><span id="page-146-2"></span>hardware watchdogs.

*Description* This parameter shall contain the value that is passed to

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Post-Build Variant Value* true

*No Included Containers* 

WdgMExternalTransition: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

<span id="page-146-1"></span><span id="page-146-0"></span>**10.2.15 WdgMTrigger**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*SWS Item* **ECUC\_WdgM\_00331 :** 

*SWS Item* **ECUC\_WdgM\_00333 :**  *Name* WdgMTriggerConditionValue

*Type* EcucIntegerParamDef

*Container Name* WdgMTrigger *Parent Container* WdgMMode

*Parent Container* WdgMTrigger

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*Parent Container* WdgMTrigger

*SWS Item* **ECUC\_WdgM\_00332 :**  *Name* WdgMWatchdogMode

*Scope / Dependency* scope: local

AUTOSAR CP R21-11

WdgMCheckpoint: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

<span id="page-147-0"></span>148 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**Figure 29: Configuration Container WdgMTrigger**

WdgMWatchdog : EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

+destination

WdgMTriggerWatchdogRef : EcucSymbolicNameReferenceDef

WdgMTriggerConditionValue : EcucIntegerParamDef

WdgMWatchdogMode : EcucEnumerationParamDef

min = 1 max = 65535

+parameter

+parameter

+reference

watchdog in this Watchdog Manager mode. Implementation Type: WdgIf\_ModeType

WDGIF\_OFF\_MODE -- WDGIF\_SLOW\_MODE --

*Link time* --

*Description* This parameter is a reference to the configured watchdog.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope /* 

*Value* 

*Class* 

*Configuration* 

*Dependency* 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_WdgM\_00334 :**  *Name* WdgMTriggerWatchdogRef

*Type* Reference to [ WdgMWatchdog ]

*Parent Container* WdgMTrigger

*Scope / Dependency* scope: local

*Multiplicity* 1

*No Included Containers* 

WdgMTrigger : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 255

*Post-Build Variant Value* true

*Range* WDGIF\_FAST\_MODE --

AUTOSAR CP R21-11

WdgMWatchdogName : EcucStringParamDef symbolicNameValue = true

WDGIF\_FAST\_MODE : EcucEnumerationLiteralDef

+literal

+literal

+literal

+parameter

WDGIF\_OFF\_MODE : EcucEnumerationLiteralDef

WDGIF\_SLOW\_MODE : EcucEnumerationLiteralDef

<span id="page-148-1"></span>149 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**Figure 30: Configuration Container WdgMLocalStatusParams**

WdgMFailedAliveSupervisionRefCycleTol: EcucIntegerParamDef

WdgMLocalStatusSupervisedEntityRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference +destination

<span id="page-148-0"></span>**10.2.16 WdgMLocalStatusParams**

*Parent Container* WdgMMode

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

WdgMLocalStatusParams: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_WdgM\_00325 :**  *Container Name* WdgMLocalStatusParams

*SWS Item* **ECUC\_WdgM\_00327 :** 

*Parent Container* WdgMLocalStatusParams

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WdgM\_00326 :** 

*Parent Container* WdgMLocalStatusParams

*Name* WdgMLocalStatusSupervisedEntityRef

*Description* This container collects all configuration parameters for the Local Status of

*Description* This parameter shall contain the acceptable amount of reference cycles

*Description* This is the reference to the Supervised Entity for which the Local Status

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

parameters are specified.

*Type* Symbolic name reference to [ WdgMSupervisedEntity ]

min = 0 max = 255

+parameter

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

with incorrect/failed alive supervisions for this Supervised Entity.

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

<span id="page-148-3"></span><span id="page-148-2"></span>a Supervised Entity.

*Name* WdgMFailedAliveSupervisionRefCycleTol

AUTOSAR CP R21-11

WdgMSupervisedEntity: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

Reference to the WdgMInstanceMainFunction which this Supervised Entity

instance is assigned to. For the software architecture with single partition,

belongs to. Relevant to Alive Supervision and Deadline Supervision

*Pre-compile time* X All Variants

*Description* Reference to EcucPartition, where the according WdgM\_MainFunction

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

this reference is unnecessary.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

<span id="page-149-1"></span>150 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**Figure 31: Configuration Container WdgMMainFunction**

WdgMMainFunctionPartitionRef: EcucReferenceDef

+reference +destination

lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-149-0"></span>**10.2.17 WdgMMainFunction**

*Description* 

*Class* 

*Class* 

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*No Included Containers* 

WdgMGeneral: EcucParamConfContainerDef

WdgMMainFunction: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

*SWS Item* **ECUC\_WdgM\_00373 :**  *Container Name* WdgMMainFunction *Parent Container* WdgMGeneral

*SWS Item* **ECUC\_WdgM\_00369 :** 

*Parent Container* WdgMMainFunction

*Name* WdgMMainFunctionPartitionRef

**Tags:**

*Type* Reference to [ EcucPartition ]

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

**Tags:**

atp.Status=draft

AUTOSAR CP R21-11

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from EcucPartition)*

This container provides configuration values for a WdgMMainFunction

WdgM\_MainFunction in seconds. This parameter may be used by the WdgM generator to transform the values of the WdgMModes and/or WdhMSupervisedEntities timing configuration parameters of the WdgM module to internal implementation specific counter or tick values. The WdgM module's internal timing handling is implementation specific. The WdgM module (generator) may rely on the fact that Wdg\_MainFunction is

which apply in a specific WdgMMode.

*Link time* -- *Post-build time* --

*Description* The period between successive calls to according instance of

*Pre-compile time* X All Variants

scheduled according to the value configured here.

151 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

<span id="page-150-0"></span>**10.2.18 WdgMMainFunctionModeProps**

*Container Name* WdgMMainFunctionModeProps

**Tags:**

atp.Status=draft

*Name* WdgMMainFunctionModePropsTimePeriod

*SWS Item* **ECUC\_WdgM\_00372 :** 

*SWS Item* **ECUC\_WdgM\_00370 :** 

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_WdgM\_00371 :** 

*Parent Container* WdgMMainFunctionModeProps

**Tags:**

*Type* Reference to [ WdgMMainFunction ]

*Parent Container* WdgMMainFunctionModeProps

Unit: [s] **Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Name* WdgMMainFunctionModePropsMainFunctionRef

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to the WdgMMainFunction for which the

*Link time* -- *Post-build time* --

WdgMMainFunctionModeProps apply.

*Link time* -- *Post-build time* --

*Parent Container* WdgMMode

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false

*No Included Containers* 

*Scope / Dependency* scope: local

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Description* 

*Class* 

152 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

<span id="page-151-0"></span>**10.2.19 WdgMCrossClusterTransition**

*SWS Item* **ECUC\_WdgM\_00376 :**  *Container Name* WdgMCrossClusterTransition *Parent Container* WdgMExternalLogicalSupervision

**Tags:**

*Name* WdgMCrossClusterTransitionDestRef

**Tags:**

*SWS Item* **ECUC\_WdgM\_00375 :** 

*Parent Container* WdgMCrossClusterTransition

atp.Status=draft

atp.Status=draft

*Type* Choice symbolic name reference to [ WdgMCheckpoint , WdgMTransitionProxy ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* -- *Post-build time* --

*Description* This is the reference to the source of a cross cluster transition.

*Type* Choice symbolic name reference to [ WdgMCheckpoint , WdgMTransitionProxy ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* -- *Post-build time* --

This container configures a cross cluster transition.

A WdgMCrossClusterTransition can be configured

Host Software Cluster only)

Applicative Software Cluster)

*Description* This is the reference to the destination of a cross cluster transition.

 from a WdgMCheckpoint to a WdgMTransitionProxy from a WdgMTransitionProxy to a WdgMCheckpoint

cluster transition graph is entirely described with WdgMCrossClusterTransition containers)

from a WdgMTransitionProxy to the identical

from a WdgMTransitionProxy to another WdgMTransitionProxy (in

from a WdgMCheckpoint to a WdgMCheckpoint (in case the cross

case that no WdgMCheckpoint has to be reached in the

WdgMTransitionProxy (in Applicative Software Cluster only for the

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 1

*Post-Build Variant Value* true

*No Included Containers* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_WdgM\_00374 :** 

*Parent Container* WdgMCrossClusterTransition

*Name* WdgMCrossClusterTransitionSourceRef

atp.Status=draft

**Tags:**

WdgMCrossClusterTransitionSourceRef: EcucChoiceReferenceDef requiresSymbolicNameValue = true

WdgMCrossClusterTransitionDestRef: EcucChoiceReferenceDef requiresSymbolicNameValue = true

+destination

+destination

+destination

+reference

+reference

153 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

<span id="page-152-1"></span>**Figure 32: Configuration Container WdgMCrossClusterTransition (for Clustered Software Architecture)**

WdgMResourceRef: EcucForeignReferenceDef destinationType = CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE

SoftwareCluster::CpSoftwareClusterServiceResource

*CpSoftwareClusterResource*

WdgMExternalTransition: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

WdgMCrossClusterTransition: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

WdgMExternalCheckpointInitialRef: EcucChoiceReferenceDef

WdgMExternalCheckpointFinalRef: EcucChoiceReferenceDef

lowerMultiplicity = 1 upperMultiplicity = 65535 requiresSymbolicNameValue = true

lowerMultiplicity = 1 upperMultiplicity = 65535 requiresSymbolicNameValue = true

WdgMExternalLogicalSupervision: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

+subContainer

WdgMTransitionProxy: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

+subContainer

+destination

+destination

+destination +destination

+subContainer

+reference

+reference

+subContainer

+reference

<span id="page-152-0"></span>**10.2.20 WdgMTransitionProxy**

*SWS Item* **ECUC\_WdgM\_00364 :**  *Container Name* WdgMTransitionProxy

WdgMMode: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 1

AUTOSAR CP R21-11

WdgMCheckpoint: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

The WdgMTransitionProxy defines a proxy for a transition between the Host Software Cluster and an Applicative Software Cluster and vice versa. From the Host Software Cluster perspective a Cross Cluster Transition

WdgMTransitionProxy as a destination or initial reference and returns in this WdgMTransitionProxy after the configured transitions are occurred in the related Application Software Cluster. Afterwards the transition in the host are expected which are referencing the WdgMTransitionProxy by a

This container configures how many EcucPartitions specific infrastructure links are required for the WdgM instances in Applicative Software Clusters

the initialization of Applicative Software Cluster WdgM instances by Host

the transmission of supervision results from Applicative Software Cluster

any other implementation specific purpose which is need for the interaction of Applicative Software Cluster WdgM instances and Host WdgM instance

If the infrastructure connection is specific to one or several EcucPartition(s) the WdgMSocketEcucPartitionRef(s) denotes the applicable EcucPartition.

graph leaves the host after the transition which has the

154 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Parent Container* WdgMExternalLogicalSupervision

**Tags:**

**Tags:**

]

*SWS Item* **ECUC\_WdgM\_00377 :**  *Container Name* WdgMBaseSocket *Parent Container* WdgMGeneral

*SWS Item* **ECUC\_WdgM\_00367 :**  *Name* WdgMResourceRef *Parent Container* WdgMTransitionProxy

atp.Status=draft

atp.Status=draft

WdgM instance

atp.Status=draft

**Tags:**

*SWS Item* **ECUC\_WdgM\_00378 :**  *Name* WdgMResourceRef *Parent Container* WdgMBaseSocket

source or final reference.

*Description* Reference to the CpSoftwareClusterServiceResource.

*Type* Foreign reference to [ CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE

provided by the Host Software Cluster. Such infrastructure links serve for:

WdgM instances to Host WdgM instance

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

<span id="page-153-0"></span>*No Included Containers* 

*Description* 

*Class* 

*Multiplicity Configuration* 

*Configuration Parameters* 

*Scope / Dependency* scope: ECU

**10.2.21 WdgMBaseSocket**

155 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

<span id="page-154-0"></span>**Figure 33: Configuration Container WdgMBaseSocket (for Clustered Software Architecture)**

WdgMSocketEcucPartitionRef: EcucReferenceDef

SoftwareCluster::CpSoftwareClusterServiceResource

WdgMResourceRef: EcucForeignReferenceDef destinationType = CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE

*SoftwareCluster:: CpSoftwareClusterResource* + globalResourceId: PositiveInteger [0..1] + isMandatory: Boolean [0..1]

*Identifiable*

+destination

lowerMultiplicity = 0 upperMultiplicity = \*

*Description* Reference to the CpSoftwareClusterServiceResource.

*Type* Foreign reference to [ CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

atp.Status=draft

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

**Tags:**

]

*Description* Reference to the EcucPartition. **Tags:**

*Type* Reference to [ EcucPartition ]

+reference

+reference

*SWS Item* **ECUC\_WdgM\_00366 :**  *Name* WdgMSocketEcucPartitionRef

*Parent Container* WdgMBaseSocket

*Multiplicity* 1

*Multiplicity* 0..\*

*Scope / Dependency* scope: ECU

*Multiplicity Configuration* 

*No Included Containers* 

WdgMBaseSocket: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

WdgMGeneral: EcucParamConfContainerDef

*Class* 

*Scope / Dependency* scope: ECU

AUTOSAR CP R21-11

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from EcucPartition)*

156 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

<span id="page-155-0"></span>**10.3Published Information**

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

157 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

Note that f(EAI, SRC) has a constant value and can be preliminary computed if EAI

<span id="page-156-0"></span>**11 Annex A: Example Implementation of Alive Supervision** 

For the *Alive Supervision*, an algorithm to detect mismatching timing constraints of the *Checkpoints* is provided in order to clearly define the parameters needed for the

Doing this with incremental *Alive Counters* for the *Checkpoints* brings up a representation of aliveness by a counted number of *alive indications* in relationship

A) The *alive indications* of a *Checkpoint* are expected to occur at least one time within one *supervision cycle*. The number of *alive indications (AI)* within one

B) The *alive indication* of a *Checkpoint* is expected to occur less often than the *supervision cycle*. The number of *supervision cycles (SC)* between two *alive* 

We also need the parameter WdgMExpectedAliveIndications [\[ECUC\\_WdgM\\_00311\]](#page-140-0) (EAI) which represents the expected amount of *alive indications* of the *Checkpoint* within the referenced amount of *supervision cycles* also called *supervision reference cycle* [\[ECUC\\_WdgM\\_00310\]](#page-140-3) (SRC). The value of this parameter should have been determined during the design phase and defined by

To avoid the detection of too many supervision errors for the *Checkpoints*, there are parameters WdgMMinMargin [\[ECUC\\_WdgM\\_00312\]](#page-140-1) and WdgMMaxMargin

WdgMMinMargin represents the allowed number of missing executions of the

WdgMMaxMargin represents the allowed number of additional executions of the

With this approach, it must be possible to deal with two different scenarios:

To cope with these two scenarios, it is necessary to count both AI and SC.

[\[ECUC\\_WdgM\\_00313\]](#page-140-2) to define tolerances on the timing constraints.

(n (AI) – n (SC) + f(EAI, SRC) <= WdgMMaxMargin ) and

(n (AI) – n (SC) + f(EAI, SRC) >= - WdgMMinMargin ),

**Algorithm**

with the *Alive Supervision* period.

*indications (AI)* has to be counted.

Therefore, the algorithm becomes:

where the function f is defined as

f(EAI, SRC) = SRC - EAI .

and SRC are constant.

*supervision cycle (SC)* shall be counted.

*Alive Supervision*.

configuration.

*Checkpoint*.

*Checkpoint*.

158 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

The *alive indications* (AI) of a *Checkpoint* are expected to occur at least one time

Example: 2 alive indications are expected in one supervision cycle which represents

When SC occurs, the number of supervision cycles is incremented (n (SC) = 1) and the regularly checkup is performed during each supervision cycle (supervision

After performing the check, the current numbers of alive indications and supervision

For our examples, Max and Min margins are set to 0 for more simplicity, so the

This brings the compare algorithm to a negative result if not enough alive indications occurred before the supervision cycle. If the number of alive indications fits exactly to the expected number, the result is 0. If more alive indications have occurred, the

The result of the algorithm represents exactly the number of "extra" alive indications

the supervision reference cycle then the value of f(EAI, SRC) is:

reference cycle = 1 supervision cycle) with the algorithm.

<span id="page-157-0"></span>**11.1Scenario A**

within one *supervision cycle*.

f(EAI, SRC) = 1 - 2 = -1

cycles are reset.

algorithm used is

n (AI) – n (SC) + f(EAI, SRC) = 0.

within the last supervision cycle.

number is bigger than 0.

159 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

reset of the *Alive Counter* and *Supervision Counter* after this compare-operation.

**Figure 34: Alive-supervision algorithm – Scenario A**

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

The *supervision cycle* is expected more often than the *alive indication*. In this case, we have to count the *supervision cycles*, which have occurred, until the *Alive Counter* is incremented again. The check of aliveness should be performed during each

The *alive indication* must occur at least within a predefined number of *supervision* 

Example: one *alive indication* is expected within 2 *supervision cycles* (*supervision* 

The *Alive Counter* has to be incremented by 1 with every *alive indication*. Aliveness should be evaluated in the *supervision cycle* corresponding to the *supervision reference cycle*. The compare-conditions of the algorithm remain in the same manner, but the detected incrementation of the *Alive Counter* should also invoke a

*supervision reference cycle* and the same algorithm should be used:

*cycles* which represent the *supervision reference cycle*.

**scenario A : one or several alive indications within one** 

t (WdgM\_MainFunction ) T (SC) Alive Indications for SE (A)

<span id="page-158-0"></span>**11.2Scenario B**

<span id="page-158-1"></span>supervision cycle ;

**supervision cycle**

5 n (AI)

n (SC)

n

perform check of alive counter (reference cycle )

n () : counted number of AI : alive indications SC : supervision cycle

f(EAI) : -expected n (AI) + 1 = -1

MinMargin = MaxMargin = 0

supervision reference cycle = 1 SC

in this example : expected n (AI) = 2 ; 2 expected alive indications within one

= - 1

1 3

2 4

n (AI) – n (SC) + f(EAI, SRC) = 0

f(EAI, SRC) = 2 – 1 = +1

*reference cycle* = 2 *supervision cycles*):

AUTOSAR CP R21-11

SC 4

corrupted aliveness recovering aliveness corrupted

t

t

o.k. o.k.

**...**

**not o.k.**

**not o.k.**

160 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

**Figure 35: Alive Supervision algorithm – Scenario B**

continuous aliveness corrupted aliveness recovering

(

CYCLE 3 : n(AI) - n (SC) + f(EAI) =1 - 2 + 1 = 0 cycle 3 cycle 3

CYCLE 5 : n(AI) - n (SC) + f(EAI) =0 - 2 + 1 = -1

cycle 5 cycle 5

CYCLE 7 : n(AI) - n (SC) + f(EAI) = 0 - 1 + 1 = 0

cycle 7 cycle 7

n(AI) - n (SC) + f(EAI) =1 - 2 + 1 = 0 cycle 1 cycle 1

SC 3 SC 4 SC 5 SC 6 SC 7

CYCLE 1 :

missing Alive Indication for SE(B)

reset supervision counter

caused by detected corruption ) and alive counter

t (WdgM\_MainFunction\_ AliveSupervision)

n

n () : counted number of AI : alive indication SC : supervision cycle f(EAI) :expected n(SC)

supervision reference cycle = 2 SC

MinMargin = MaxMargin = 0

in this example : expected n(SC) = 2 ;

- 1 = 1

<span id="page-159-0"></span>max. 2 expected supervision cycles, before AI must occur ;

perform check of alive counter (reference cycle)

T (SC) Alive Indications for SE(B)

**scenario B : alive indication period longer than one supervision cycle**

reset supervision counter (caused by Alive indication ) and alive counter

n(AI) n (SC)

SC 1 SC 2

AUTOSAR CP R21-11

o.k.

o.k.

o.k.

aliveness continuous aliveness t

**not o.k.**

t

t

**...**

161 of 161 Document ID 80: AUTOSAR\_SWS\_WatchdogManager

<span id="page-160-0"></span>**12 Not applicable requirements**

**[SWS\_WdgM\_00345]** ⌈These requirements are not applicable to this specification.⌋

(SRS\_BSW\_00003, SRS\_BSW\_00004, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00159, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00167, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00172, SRS\_BSW\_00300, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00304, SRS\_BSW\_00305, SRS\_BSW\_00306, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00312, SRS\_BSW\_00314, SRS\_BSW\_00318, SRS\_BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00333, SRS\_BSW\_00334, SRS\_BSW\_00335, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00344, SRS\_BSW\_00346, SRS\_BSW\_00347, SRS\_BSW\_00348, SRS\_BSW\_00351, SRS\_BSW\_00353, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00361, SRS\_BSW\_00369, SRS\_BSW\_00374, SRS\_BSW\_00375, SRS\_BSW\_00377, SRS\_BSW\_00378, SRS\_BSW\_00379, SRS\_BSW\_00380, SRS\_BSW\_00383, SRS\_BSW\_00384, SRS\_BSW\_00386, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00401, SRS\_BSW\_00402, SRS\_BSW\_00403, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00407, SRS\_BSW\_00408, SRS\_BSW\_00409, SRS\_BSW\_00410, SRS\_BSW\_00411, SRS\_BSW\_00413, SRS\_BSW\_00414, SRS\_BSW\_00415, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00419, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_00439, SRS\_BSW\_00440, SRS\_BSW\_00441, SRS\_BSW\_00447, SRS\_BSW\_00448, SRS\_BSW\_00449, SRS\_BSW\_00451, SRS\_BSW\_00453, SRS\_BSW\_00454, SRS\_BSW\_00456, SRS\_BSW\_00457, SRS\_BSW\_00459, SRS\_BSW\_00460, SRS\_BSW\_00461, SRS\_BSW\_00462, SRS\_BSW\_00463, SRS\_BSW\_00464, SRS\_BSW\_00465, SRS\_BSW\_00466, SRS\_BSW\_00467, SRS\_BSW\_00472, SRS\_BSW\_00473, SRS\_BSW\_00477, SRS\_BSW\_00478, SRS\_BSW\_00479, SRS\_BSW\_00482, SRS\_BSW\_00483, SRS\_BSW\_00484, SRS\_BSW\_00485, SRS\_BSW\_00486, SRS\_BSW\_00488, SRS\_BSW\_00489, SRS\_BSW\_00490, SRS\_BSW\_00491, SRS\_BSW\_00492, SRS\_BSW\_00493, SRS\_BSW\_00494)