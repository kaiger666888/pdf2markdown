Network Management

No Content Changes

Final to published

Synchronization Header File Cleanup

channel

Changed Document Status from

use shortname instead of Ids Removed CBV configuration

Added new Nm notification call for

Node Detetcion Configuration per

Minor corrections with respect to

FrNmActiveWakeupBitEnabled

Clarification on initiatlization of FrNm

Removed obsolete elements

Default Error Tracer

dependency updated

Introduction of Reliable TX

Update in TriggerTransmit

API Harmonizations

Confirmation

Minor corrections

 Introduced Reliable TxConfirmation Multiple function instance updated to

**Document Title** Specification of FlexRay

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 28

1 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

FrNmPassiveModeEnabled

Debugging support marked as

Correction of Partial Networking

Harmonize description of identical

 Corrections for Partial Networking Correction in Initialization sequence

aggregation algorithm

Const usage consistent in

Modification in State Chart

with more clarifications

Timing dependencies between

Changes in Header file structure

 Revised configuration parameter related to Partial Networking Fix file inclusion in Chapter 5 Fix Mandatory Interfaces Revised Passive Startup

Removed chapter(s) on change

parameters in FrNm were updated

FrNmNumberOfClusters Clarity on scheduling of

Clarification on

Clarification on

MainFunction

Minor corrections

specifications

requirements Editorial changes

documentation

obsolete

API's

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

Fix potential deadlock in repeat

Fixes in the NM coordinator

FrNmReadySleepCnt and FrNmRepetitionCycle Improve PostBuild support Formal changes to improve

Support of a coordinated shutdown

coordinator is connected to the

Support of CarWakeup in NM user

if more than one gateway

Extension for Partial Network

message state

Clarification regarding

algorithm

traceability

same network

data

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

3 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

 Added SWS\_FrNm\_00066, SWS\_FrNm\_00220, SWS\_FrNm\_00395, SWS\_FrNm\_00387, SWS\_FrNm\_00388, SWS\_FrNm\_00389, SWS\_FrNm\_00390, SWS\_FrNm\_00391, SWS\_FrNm\_00392

Update SWS\_FrNm\_00235,

021 SWS\_FrNm\_00272, SWS\_FrNm\_00074, SWS\_FrNm\_00135, SWS\_Nm\_00192, SWS\_FrNm\_00154, SWS\_FrNm\_00155, SWS\_FrNm\_00324, SWS\_FrNm\_03829, SWS\_FrNm\_00394, SWS\_FrNm\_00181, SWS\_FrNm\_00229, SWS\_FrNm\_00066, SWS\_FrNm\_00359, SWS\_FrNm\_00106, SWS\_FrNm\_00035, SWS\_FrNm\_00257

 Improved configurable handling of bus faults to support a smooth

resynchronisation of the network to

coordination support dual channel and complex FlexRay networks Relaxed timing constraints of the

transition to sleep or a

ensure its coherency. Multiple variants of network

FrNm main function Legal disclaimer revised

SWS\_FrNm\_00074,SWS\_FrNm\_00

FRNM254

Modified

**Document Change History**

**Date Release Changed by Change Description**

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

Administration

4 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

Incorporation of core partner change

Updated chapter 8/10 after changes

FlexRay NM machine has been

communication controller Separation of NM vote and data

Support of Hardware NM Vector of

(transmission of NM vote and data can be done with different update

FlexRay NM State machine is now

synchronised to FlexRay communication cycle Document meta information

Small layout adaptations made

FlexRay NM machine has been

Support of Hardware NM Vector of

(transmission of NM vote and data can be done with different update

FlexRay NM State machine is now

synchronised to FlexRay communication cycle Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

 Added HYPERLINK \l "SWS\_FRNM\_00311"

reworked completely

communication controller Separation of NM vote and data

Layout adaptations

requests for R3.0 Legal disclaimer revised

in BSW UML model

reworked completely

intervals)

extended

intervals)

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

2009-02-04 3.1.2 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-07-24 2.1.16 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

5 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

Initial release

**Document Change History**

**Date Release Changed by Change Description**

Administration

2005-05-31 1.0 AUTOSAR

6 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

7 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

<span id="page-10-0"></span>**1 Introduction and functional overview**

network.

This document describes the concept, core functionality, optional features, interfaces and configuration issues of the AUTOSAR FlexRay Network Management (FrNm).

The AUTOSAR FlexRay Network Management is a hardware independent protocol that can only be used on FlexRay (for limitations see [4.1\)](#page-15-1). Its main purpose is to coordinate the transition between normal operation and bus-sleep mode of the

In addition to the core functionality optional features are provided e.g. to implement a service to detect all present nodes or to detect if all other nodes are ready to sleep.

11 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

<span id="page-11-0"></span>**2 Acronyms, abbreviations, and glossary**

**DET** Default Error Tracer. AUTOSAR Module for detection and reporting of errors

Acronym: Description

**CC** Communication Controller **NM** Network Management

**WCET** Worst Case Execution Time

**Com** Communication module

**OS** Operating system **SchM** Schedule Manager **PDU** Protocol data unit **CPU** Central processing unit

Abbreviation: Description

**HW** Hardware

**Network requested**

**Network released**

**Repeat Message Request active**

Term: Definition

**ECU** Electronic control unit **ComM** Communication manager **FrSm** FlexRay State Manager

during development. **SRS** Software requirements specification **SWS** Software working specification **API** Application program interface

**FrIf** Abbreviation for the FlexRay Interface

the sleep mode.

entered afterwards

has been called

Bus Sleep Mode is entered.

**FrNm** Abbreviation for the Network Management on FlexRay **NmIf** Abbreviation for the generic Network Management

12 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

**NM Data Cycle** Number of FlexRay cycles necessary for all nodes to be able to send NM

**Bus-Sleep Mode** Network mode where all interconnected communication controllers are in

Caution: The FlexRay Bus contains two FlexRay channels which cannot be handled independent of the other. Therefore the **NM-Network** covers

NM network is requested if FrNm\_NetworkRequest has been called and neither the network has been released nor Bus Sleep Mode has been

NM network is released if FrNm\_NetworkRelease has been called and

A Repeat Message Request is active if FrNm\_RepeatMessageRequest

or a NM PDU with Repeat Message Request bit set has been received in Network Mode. It is not active anymore if Repeat Message State is left or

both FlexRay bus channels. This is equivalent to one NM-Cluster

**NM-Network** Instance of the FlexRay NM to handle one physical FlexRay Bus.

network has not been requested afterwards

Data at least once.

NM Vote on the bus.

**NM-Cluster** Obsolete, equivalent to NM-Network

**CBV** Control bit vector

ECU to keep the bus awake

**NM-Data** Data related to NM transmitted using the FlexRay Bus.

NM-Vote PDU received or transmitted

**NM Repetition** 

**NM Voting Cycle**

**ClusterAwakeV**

**Positive NM-Vote in static segment**

**Positive NM-Vote in dynamic** 

**Negative NM-Vote in static segment**

**Negative NM-**

**segment**

**Vote**

**ote**

**Cycle**

**NM Message** Packet of information exchanged for purposes of the NM algorithm.

**NM Timeout** Timeout in the NM algorithm that initiates transition into Bus-Sleep Mode. **NM User Data** Supplementary application specific data that is sent independent of the

**NM-Vote** Information transmitted using the FlexRay Bus indicating the vote of a

**NM-Vector** FlexRay NM Vector is the aggregated data available when the FlexRay CC optional NM Hardware Vector Service is used.

improve the reliability of the voting. **NM Slot** Slot reserved for purposes of network management.

Number of FlexRay cycles where no change of voting behavior is possible. Value has to be a multiple of the NM Voting Cycle. Used to

Number of FlexRay cycles necessary for all nodes to vote at least once.

At least one Node other than itself votes for keeping the cluster awake.

NM-Vote PDU reception or transmission with Voting Bit set to '1'

NM-Vote PDU reception or transmission with Voting Bit set '0'

In dynamic segment: NM-Vote PDU is neither received nor transmitted

13 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

<span id="page-13-0"></span>**3 Related documenation**

[1] List of Basic Software Modules

[2] Layered Sofware Architecture,

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

[4] Requirements on Network Management

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-13-2"></span>**3.2 Related standards and norms**

<span id="page-13-3"></span>**3.3 Related AUTOSAR documents**

AUTOSAR\_SWS\_COMManager.pdf

<span id="page-13-7"></span>[9] Specification of FlexRay Interface

AUTOSAR\_SRS\_NetworkManagement.pdf

<span id="page-13-4"></span>[5] General Specification of Basic Software Modules

<span id="page-13-6"></span>[6] FlexRay Communications System Specifications, V2.1

[7] AUTOSAR Specification of Communication Manager

AUTOSAR\_SWS\_NetworkManagement.pdf

AUTOSAR\_SWS \_FlexRayInterface.pdf

<span id="page-13-5"></span>[10] Specification of ECU State Manager AUTOSAR\_SWS\_ECUStateManager.pdf

[11] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_SWS\_StandardTypes.pdf

AUTOSAR\_SWS\_PlatformTypes.pdf

[12] Specification of Standard Types

[13] Specification of Platform Types

<span id="page-13-8"></span>[8] Specification of Generic Network Management Interface

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

<span id="page-13-1"></span>**3.1 Input documents** 

14 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

[14] Specification of Compiler Abstraction

<span id="page-14-0"></span>[15] Specification of Operating System

AUTOSAR\_SWS\_OS.pdf

AUTOSAR\_SWS\_CompilerAbstraction.pdf

<span id="page-14-1"></span>[16] Specification of FlexRay State Manager AUTOSAR\_SWS\_FlexRayStateManager.pdf

AUTOSAR provides a General Specification on Basic Software modules [\[5\]](#page-13-4) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

BSW General), which is also valid for FlexRay Network Management.

required specification for FlexRay Network Management.

15 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

1. FlexRay NM can be applied to FlexRay communication systems that support bus sleep mode and that are implemented with appropriate wakeup

2. One instance of FlexRay NM can be applied to only one instance of FlexRay

3. One instance of FlexRay NM can be applied to only one FlexRay NM-Cluster in one FlexRay network. One FlexRay NM-Cluster can have only one instance of

4. FlexRay NM can be applied to both FlexRay channels of the same FlexRay Bus

Figure 4-1 presents an AUTOSAR NM stack within an example ECU belonging to a

:FrNm :FrNm

:FrIf :FrIf

Figure 4-1 AUTOSAR NM Stack on FlexRay

«module» Nm::Nm

<span id="page-15-0"></span>**4 Constraints and assumptions**

Interface within the same ECU.

<span id="page-15-2"></span>**4.2 Applicability to car domains**

used, under limitations provided above.

<span id="page-15-1"></span>**4.1 Limitations**

mechanisms.

FlexRay NM.

FlexRay NM-clusters.

at the same time.

16 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

AUTOSAR NM can be applied to any car domain, wherever FlexRay technology is

<span id="page-16-0"></span>**5 Dependencies to other modules**

and uses services of FlexRay Interface

additional modules (like the DET ).

Interface (NmIf)

*Module Dependencies*

according to the table defined in [\[15\]](#page-14-0)⌋ (SRS\_BSW\_00429)

PduR FlexRay NM uses services of the PDU Router

services

FlexRay NM provides services to the Generic Network Management Interface (NmIf)

17 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

Figure 5-1 NM Overview

Note: In addition to the modules depicted in Figure 5-1, FlexRay Nm uses some

**[SWS\_FrNm\_00220]** ⌈The FlexRay NM shall use only OS objects and/or related OS

Nm FlexRay NM provides services to the Generic Network Management

FrIf FlexRay NM uses services of the FlexRay Interface.

Management if supported by hardware.

development errors

the by the RTE.

Det The FlexRay Network Management informs the Default Error Tracer on

EcuM EcuM gets wake up event information from FlexRay Network

RTE The FlexRay Network Management main function may be scheduled by

18 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

<span id="page-18-0"></span>**5.1 File structure**

<span id="page-18-1"></span>**5.1.1 Code file structure**

19 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

For details refer to the chapter 5.1.6 "Code file structure" in *SWS\_BSWGeneral.*

SWS\_FrNm\_NA\_1

SWS\_FrNm\_00028

SWS\_FrNm\_00020

SWS\_FrNm\_NA\_1

SWS\_FrNm\_NA\_1

SWS\_FrNm\_NA\_1

SWS\_FrNm\_NA\_2

SWS\_FrNm\_NA\_1

SWS\_FrNm\_NA\_1

SWS\_FrNm\_00021

SWS\_FrNm\_NA\_1

SWS\_FrNm\_NA\_1

SWS\_FrNm\_00056, SWS\_FrNm\_00057

SWS\_FrNm\_NA\_1

SWS\_FrNm\_00071

SWS\_FrNm\_NA\_6

<span id="page-19-0"></span>**6 Requirements traceability**

interfaces

SRS\_BSW\_00005 Modules of the µC Abstraction Layer (MCAL)

SRS\_BSW\_00101 The Basic Software Module shall be able to

SRS\_BSW\_00159 All modules of the AUTOSAR Basic Software

SRS\_BSW\_00161 The AUTOSAR Basic Software shall provide

SRS\_BSW\_00162 The AUTOSAR Basic Software shall provide a hardware abstraction layer

SRS\_BSW\_00164 The Implementation of interrupt service

SRS\_BSW\_00168 SW components shall be tested by a function

SRS\_BSW\_00314 All internal driver modules shall separate the

SRS\_BSW\_00325 The runtime of interrupt service routines and

SRS\_BSW\_00331 All Basic Software Modules shall strictly

SRS\_BSW\_00333 For each callback function it shall be specified

SRS\_BSW\_00347 A Naming seperation of different instances of BSW drivers shall be in place

SRS\_BSW\_00369 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00375 Basic Software Modules shall report wake-up

SRS\_BSW\_00406 A static status variable denoting if a BSW

SRS\_BSW\_00417 Software which is not part of the SW-C shall

via the API

reasons

is called

operational.

separate error and status information

if it is called from interrupt context or not

shall be kept short

initialization function

software layers

routine

**Requirement Description Satisfied by**

may not have hard coded horizontal

initialize variables and hardware in a separate

a microcontroller abstraction layer which provides a standardized interface to higher

routines shall be done by the Operating

interrupt frame definition from the service

functions that are running in interrupt context

SRS\_BSW\_00336 Basic SW module shall be able to shutdown SWS\_FrNm\_NA\_5 SRS\_BSW\_00337 Classification of development errors SWS\_FrNm\_00021

not return specific development error codes

module is initialized shall be initialized with value 0 before any APIs of the BSW module

report error events only after the DEM is fully

System, complex drivers or modules

defined in a common API in the Basis-SW

shall support a tool based configuration

20 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

SWS\_FrNm\_NA\_2

SWS\_FrNm\_NA\_3

SWS\_FrNm\_NA\_4

SWS\_FrNm\_00255, SWS\_FrNm\_00449

SWS\_FrNm\_00034

SWS\_FrNm\_00168

SWS\_FrNm\_00101

SWS\_FrNm\_00106

SWS\_FrNm\_00181

SWS\_FrNm\_00035

SWS\_FrNm\_00101

SWS\_FrNm\_00035

SWS\_FrNm\_00179

SWS\_FrNm\_00225

SWS\_FrNm\_00077, SWS\_FrNm\_00179, SWS\_FrNm\_00180, SWS\_FrNm\_00187

SWS\_FrNm\_00034

SWS\_FrNm\_00043

SRS\_BSW\_00423 BSW modules with AUTOSAR interfaces

SRS\_BSW\_00426 BSW Modules shall ensure data consistency

SRS\_BSW\_00427 ISR functions shall be defined and

SRS\_BSW\_00432 Modules should have separate main

SRS\_Nm\_00045 NM has to provide services to coordinate

SRS\_Nm\_00046 It shall be possible to trigger the startup of all Nodes at any Point in Time.

SRS\_Nm\_00048 NM shall put the communication controller

SRS\_Nm\_00051 NM shall inform application when NM state

SRS\_Nm\_00052 The NM interface shall signal to the

SRS\_Nm\_00053 NM on a node which is or become bus

SRS\_Nm\_00054 There shall be a deterministic time from the

SRS\_Nm\_00137 NM shall perform communication system

SRS\_Nm\_00144 NM shall support communication clusters of

SRS\_Nm\_00147 The NM algorithm shall be processor

SRS\_Nm\_00150 Specific functions of the Network

SRS\_Nm\_00154 The Network Management API shall be

SRS\_Nm\_02503 The NM API shall optionally give the possibility to send user data

at pre-compile time

the NM behavior.

up to 64 ECUs

independent.

write/transmit data path

SW-C Template

modules

template

each other

communication

changes occur.

sleep.

Behavior

shall be describable with the means of the

of data which is shared between BSW

documented in the BSW module description

SRS\_BSW\_00429 Access to OS is restricted SWS\_FrNm\_00220

processing functions for read/receive and

shutdown of NM-clusters independently of

into sleep mode if there is no bus

SRS\_Nm\_00050 The NM shall provide the current state of NM SWS\_FrNm\_00104

application that all other ECUs are ready to

unavailable shall have a deterministic

point where all nodes agree to go to bus sleep to the point where bus is switched off.

error handling for errors that have impact on

SRS\_Nm\_00149 The timing of NM shall be configurable. SWS\_FrNm\_00036

Management shall be statically configurable

independent from the communication bus

21 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

SWS\_FrNm\_00044

SWS\_FrNm\_00222

SWS\_FrNm\_00047

SWS\_FrNm\_00037

SWS\_FrNm\_00185

SWS\_FrNm\_00187

SWS\_FrNm\_00359

SRS\_Nm\_02504 The NM API shall optionally give the possibility to get user data

SRS\_Nm\_02505 The NM shall optionally set the local node identifier to the NM-message

SRS\_Nm\_02506 The NM API shall give the possibility to read

SRS\_Nm\_02508 Every node shall have associated with it a

SRS\_Nm\_02509 The NM interface shall signal to the

SRS\_Nm\_02511 It shall be possible to configure the Network

SRS\_Nm\_02524 Nm shall communicate EIRA and ERA

PDUs

ready to sleep anymore.

the source node identifier of the sender

node identifier that is unique in the NM-cluster

application that at least one other ECUs is not

Management of a node in Cluster Shutdown

requests to the upper layers using virtual

22 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

<span id="page-22-0"></span>**7 Functional specification**

<span id="page-22-1"></span>**7.1 Coordination algorithm**

the communication system.

Management (see [\[10\],](#page-13-5) [\[16\]\)](#page-14-1).

found in chapter [7.8.5](#page-42-0) [Seite 43.](#page-42-0)

 1

started FlexRay cluster.

defined by the following key-requirements:

Periodic Update of FlexRay NM-PDU's

Encoding and Decoding of FlexRay NM-PDU's

changes of the FlexRay NM state machine

Transmission Error Handling for FlexRay NM-PDU's

23 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

The "wake-up" of the NM-cluster shall not be confused with "wake-up" of the FlexRay cluster, which is not part of the wake-up procedure of the FlexRay NM, as the FlexRay NM requires an already

The AUTOSAR FlexRay NM is based on a decentralized direct network management strategy, which means that every network node individually performs self-sufficient NM activities based only on the NM-messages that are received or transmitted within

The AUTOSAR FlexRay NM coordination algorithm is based on periodic NM-Vote messages received by all nodes in the cluster. Reception of an NM-Vote message indicates that the sending node wants to keep the NM-cluster awake. If any node is ready to enter the Bus-Sleep Mode, it stops sending NM-messages, but as long as NM-messages from other nodes are received, it postpones transition into the Bus-Sleep Mode. Ultimately, if a designated timer elapses as a result of prolonged absence of NM-messages, then the node initiates transition into the Bus-Sleep Mode.

If any node in the NM-cluster requires bus-communication, then it can "wake-up"<sup>1</sup>

FlexRay Network Management is responsible for the following functionalities:

NM-cluster from the Bus-Sleep Mode by transmitting NM-Vote messages. For additional details concerning the wakeup procedure, please refer to the Mode

Notification of the Generic Network Management Interface (NmIf) regarding

A special case is the possibility to configure the FrNm of a node as "passive". Such a "passive node" will listen to the NM-messages on the FlexRay Bus (to determine whether to stay awake or to go to sleep), but will not send any NM-messages itself. Thus such a node will follow the decisions the network global consensus but will not influence it. A more detailed description of the requirements of passive nodes can be

The main concept of the AUTOSAR FlexRay NM coordination algorithm can be

<span id="page-22-2"></span>**[SWS\_FrNm\_00100]** ⌈Every network node shall transmit periodic NM-Vote

messages to indicate if the node requires bus-communication. ⌋ ( )

AUTOSAR CP R19-11

the

**[SWS\_FrNm\_00101]** ⌈If bus communication is released the FlexRay NM module shall perform the transition into the Bus-Sleep Mode at the end of the **FrNmReadySleepCnt** + 1 repetition cycle without any positive NM vote. The absolute time until transition to Bus-Sleep is therefore given with the formula **(FrNmReadySleepCnt** +1) \* **FrNmRepetitionCycle** \* 'Duration of one FlexRay Cycle' and it starts at the completion of the last repetition cycle containing a positive NM

Example: FrNmReadySleepCnt = 3; Repetition Cycle = 4 FlexRay Cycle; FlexRay

**[SWS\_FrNm\_00102]** ⌈The AUTOSAR FlexRay NM state machine shall contain states, transitions and triggers required by the AUTOSAR FlexRay NM coordination algorithm as seen from the point of view of one single node in the NM-cluster. ⌋ ( )

**[SWS\_FrNm\_00103]** ⌈Transitions in the AUTOSAR FlexRay NM state machine shall be triggered by calls to selected interface functions or by the expiration of internal

<span id="page-23-0"></span>**[SWS\_FrNm\_00168]** ⌈The FrNm module shall synchronize state changes in the

Rationale: The FlexRay NM algorithm is based on the fact that all ECUs, which participate in the FlexRay NM, are synchronized to a global time (based on periodic repetition of its communication scheme, the so called Cycle – see [\[6\]\)](#page-13-6). To prevent asymmetric behavior of the ECUs (e.g., only a subset of the ECUs changes to sleep mode, while the remaining subset stays awake) the FlexRay NM aligns the state changes to a NM Repetition Cycle, which is aligned to a basic FlexRay communication cycle, to guarantee a synchronous behavior of the NM state

FlexRay NM state machine with the FlexRay periodic Schedule. ⌋ (SRS\_Nm\_00046)

Cycle = 5 msec: Ready Sleep Time = (3+1)\* 4\* 5 msec = 80 msec.

vote. ⌋ (SRS\_Nm\_00048, SRS\_Nm\_00054)

timers or counters. ⌋ ( )

SWS\_FrNm\_00168.

machines on all ECUs in the NM cluster.

24 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

Note: Section [7.7.2](#page-37-0) describes on how the implementation will fulfill

**[SWS\_FrNm\_00225]** ⌈The FrNm module's implementer shall realize the FlexRay NM coordination algorithm processor independent, which means the FlexRay NM coordination algorithm shall not rely on any processor specific hardware support and thus shall be realizable on any processor architecture that is in the scope of

In this chapter, the operational modes of the AUTOSAR FlexRay NM coordination algorithm are described in detail. [Figure 7-1](#page-30-2) (in chapter [7.4](#page-29-1) on page [30\)](#page-29-1) shows the

**[SWS\_FrNm\_00105]** ⌈The AUTOSAR FrNm shall consist of three operational

**[SWS\_FrNm\_00106]** ⌈Changes in the AUTOSAR FrNm operational modes shall be notified by the FrNm module to the Generic NM Interface module by calling callback

The Bus Sleep Mode is the default mode after the initialization of the FrNm State Machine, where it remains unless the NM is started (either with a passive startup request or with a network request) or when the power of the CPU is switched off.

In the Bus Sleep Mode, the communication controller can be switched into the sleep mode where wakeup detection mechanisms are activated and power consumption is reduced to a minimal level. The corresponding functionality (shut down of FlexRay, power down of the CPU) will be implemented in other modules. The FlexRay NM will

**[SWS\_FrNm\_00134]** ⌈When Bus-Sleep Mode is entered, the FlexRay NM shall

**Nm\_StateChangeNotification,** except when the Bus-Sleep Mode is entered by

<span id="page-24-0"></span>AUTOSAR. ⌋ (SRS\_Nm\_00147)

**7.2 Operational modes**

modes:

Bus-Sleep Mode Synchronize Mode Network Mode⌋ ( )

**7.2.1 Bus-Sleep Mode**

detailed UML state chart of the FlexRay NM.

only indicate the readiness of Sleep Mode.

default during initialization. ⌋ ( )

<span id="page-24-1"></span>function **Nm\_StateChangeNotification**. ⌋ (SRS\_Nm\_00051)

notify the Generic Network Management Interface by calling

adaptation layer). This notification is an optional interface.

25 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

Note: The FlexRay NM will notify the ComM via the Generic NM Interface (macro

**[SWS\_FrNm\_00135]** ⌈When Bus-Sleep Mode is entered, except by default at initialization, the FrNm module shall notify the upper layer by calling the call-back

<span id="page-25-2"></span>**[SWS\_FrNm\_00137]** ⌈When the FrNm module enters the Bus-Sleep Mode, the

<span id="page-25-1"></span>**[SWS\_FrNm\_00175]** ⌈ When the FrNm module successfully receives a positive Nm vote, and is currently in the Bus-Sleep Mode, it shall notify the ComM via the NmIf

Rationale: [SWS\\_FrNm\\_00175](#page-25-1) is required to avoid race conditions and state inconsistency between Network Management and Mode Management. NM-message reception handling in Bus-Sleep Mode is dependent on the current state of the ECU

Note: The FlexRay NM will notify the ComM via the Generic NM Interface (macro

**[SWS\_FrNm\_00316]** ⌈BusSleep Mode shall be left and the Synchronize Mode shall

**[SWS\_FrNm\_00317]** ⌈BusSleep Mode shall be left and the Synchronize Mode shall

In the Synchronize Mode, the FrNm state machine waits to be synchronized to the FrNm Repetition Cycle. This is necessary as the FlexRay NM is dependent on state

**[SWS\_FrNm\_00143]** ⌈The FrNm module shall leave the Synchronize Mode and

enter the Network Mode at the first boundary between two NM Repetition Cycles. ⌋ (

**[SWS\_FrNm\_00308]** ⌈When the FrNm module enters the Synchronize mode, it shall deactivate the transmission of NM-Data and deactivate the transmission of the NM-

**[SWS\_FrNm\_00340]** ⌈If FlexRay NM is in Synchronize state and FlexRay NM

then FlexRay NM shall remain in Synchronize state.⌋ ( )

receives the indication FrNm\_StartupError and if the network is requested,

be entered if Generic NM Interface calls FrNm\_NetworkRequest. ⌋ ( )

<span id="page-25-0"></span>be entered if Generic NM Interface calls FrNm\_PassiveStartUp. ⌋ ( )

changes being synchronized across the NM Cluster.

module shall deactivate the transmission of both NM-Data and NM-Vote. ⌋ ( )

function **Nm\_BusSleepMode**. ⌋ ( )

shutdown/startup process.

**7.2.2 Synchronize Mode**

)

Vote. ⌋ ( )

adaptation layer).

module by calling Nm\_NetworkStartIndication⌋ ()

26 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

**[SWS\_FrNm\_00376]** ⌈If FlexRay NM is in Synchronize state and FlexRay NM

receives the indication FrNm\_StartupError and if the network is released,

then FlexRay NM shall perform a transition to Bus Sleep State. ⌋ ( )

**[SWS\_FrNm\_00475]** ⌈When the FrNm module has entered Synchronize Mode, it shall notify the Generic NM Interface module by calling **Nm\_SynchronizeMode**. ⌋ ( )

**[SWS\_FrNm\_00107]** ⌈The Network Mode of the FrNm module shall consist of three

**[SWS\_FrNm\_00115]** ⌈The FrNm module shall synchronize all state changes into and within the Network Mode with the boundary between two NM Repetition Cycles.

Rationale: The FlexRay NM defines a number of FlexRay cycles as NM Repetition Cycle to improve the reliability of the NM vote transmission. Within a NM Repetition Cycle, the NM is not allowed to change the NM-vote. For details see chapter [7.9](#page-50-0)

**[SWS\_FrNm\_00108]** ⌈On entering the Network Mode state, the FlexRay Network

Management shall first enter the internal sub-state Repeat message state. ⌋ ( )

**[SWS\_FrNm\_00110]** ⌈When the FrNm module has entered the Network Mode, it

**[SWS\_FrNm\_00307]** ⌈The FrNm module shall immediately leave the Network mode

For nodes that are not configured as passive, the Repeat Message State ensures that any transition from the Bus-Sleep to the Network Mode becomes visible to the other nodes on the network. Additionally, it ensures that any node stays active for a minimum amount of time. Optionally it can be used for detection of present nodes

shall notify the Generic NM Interface module by calling **Nm\_NetworkMode**. ⌋ ( )

<span id="page-26-1"></span>when the function **FrNm\_Init** is called. ⌋ ( )

**7.2.3.1 Repeat Message State**

(see explanation in chapter [7.8.3\)](#page-40-0).

<span id="page-26-0"></span>**7.2.3 Network Mode**

Repeat Message State Normal Operation State Ready Sleep State ⌋ ( )

internal states:

⌋ ( )

[Seite 51.](#page-50-0)

27 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

**[SWS\_FrNm\_00116]** ⌈When the FrNm module enters the Repeat Message State, it shall activate the transmission of NM-Data if the node is configured for NM-Data transmissions and the node shall vote to keep the cluster awake if the node is

**[SWS\_FrNm\_00117]** ⌈When the FrNm module enters the Repeat Message State, it shall start the NM Repeat Message Timer (**time is configurable by parameter** 

<span id="page-27-0"></span>**[SWS\_FrNm\_00120]** ⌈The FrNm module shall leave the Repeat Message State if the NM Repeat Message Timer is expired. During this transition it shall clear the

**[SWS\_FrNm\_00121]** ⌈When the FlexRay NM module leaves the Repeat Message State (see [SWS\\_FrNm\\_00120\)](#page-27-0), it shall enter the Normal Operation State if the

**[SWS\_FrNm\_00122]** ⌈When the FlexRay NM module leaves the Repeat Message State (see [SWS\\_FrNm\\_00120\)](#page-27-0) it shall enter the Ready Sleep State if the network is

**[SWS\_FrNm\_00384]** ⌈If FlexRay NM is in Repeat Message State and global time could not be retrieved, then FlexRay NM shall perform a transition to Synchronize

The Normal Operation State ensures that any node can keep the NM-cluster awake

[\(SWS\\_FrNm\\_00187\)](#page-42-2). For such a node, it is up to the implementation to optimize this

**[SWS\_FrNm\_00123]** ⌈When the FrNm module enters the Normal Operation State, it

Note: This State will not be reached if the node is configured as "passive node"

shall activate the transmission of NM-Data and the Node shall vote to keep the

**Note**: This transition takes place at a repetition cycle boundary as FrNmRepeatMessageTime is an integer multiple of one repetition cycle.

configured to allow voting. ⌋ ( )

**'FrNmRepeastMessageTime'**). ⌋ ( )

Repeat Message Request Bit. ⌋ ( )

released. (see SWS\_FrNm\_00114). ⌋ ( )

**7.2.3.2 Normal Operation State**

as long as the network is requested.

state and remove the code corresponding to this state.

cluster awake (send "positive" NM-Votes). ⌋ ( )

network is requested. ⌋ ( )

<span id="page-27-1"></span>state. ⌋ ( )

28 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

**[SWS\_FrNm\_00124]** ⌈If **FrNmNodeDetectionEnabled** is set to TRUE the FlexRay NM module shall leave the Normal Operation State and enter the Repeat Message State at the end of a NM Repetition Cycle when a Repeat Message Request is active. During this transition it shall set the Repeat Message Request Bit if the Repeat

Message Request is active due to a call of FrNm\_RepeatMessageRequest.⌋ ( )

the network has been released and if a Repetition Cycle is completed. ⌋ ( )

Synchronize state. ⌋ ( )

**7.2.3.3 Ready Sleep State**

**FrNm\_RepeatMessageRequest**. ⌋ ( )

network has been requested.⌋ ( )

entered due to SWS\_FrNm\_129.

**[SWS\_FrNm\_00125]** ⌈The FlexRay NM module shall leave the Normal Operation State and enter the Ready Sleep State if no Repeat Message Request is active and

**[SWS\_FrNm\_00342]** ⌈If FlexRay NM is in Normal Operation state and FlexRay NM cannot retrieve global time, then FlexRay NM shall perform a transition to

The Ready Sleep State ensures that any node in the NM-cluster waits to transition to

**[SWS\_FrNm\_00126]** ⌈When the FrNm module enters the Ready Sleep State, it shall deactivate the transmission of NM-Data and shall transmit negative NM-Votes. ⌋ ( )

**[SWS\_FrNm\_00129]** ⌈The FlexRay NM module shall leave the Ready Sleep State

FrNmReadySleepCnt +1 NM Repetition Cycle without any positive NM-Votes. ⌋ ( )

**[SWS\_FrNm\_00130]** ⌈If **FrNmNodeDetectionEnabled** is set to TRUE the FlexRay NM module shall leave the Ready Sleep State and enter the Repeat Message State at the end of a NM Repetition Cycle when a Repeat Message Request is active and Ready Sleep Time has not expired. During this transition it shall set the Repeat Message Request Bit if the Repeat Message Request is active due to a call of

**[SWS\_FrNm\_00131]** ⌈The FlexRay NM module shall leave the Ready Sleep State and enter the Normal Operation State at the end of a NM Repetition Cycle if Ready Sleep Time has not expired and no Repeat Message Request is active and the

the Bus-Sleep Mode as long as any other node keeps the NM-cluster awake.

(and the Network Mode) and enter the Bus-Sleep Mode at the end of the

29 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

**[SWS\_FrNm\_00444]** If FlexRay NM is in Ready Sleep state, the configuration parameter **FRNM\_CYCLE\_COUNTER\_EMULATION** is set to FALSE, global time cannot be

Note: A local request to keep the network awake (i.e., Network Request) will be ignored in the Ready Sleep State in the last Repetition Cycle where sleep shall be

retrieved and network is requested again then FlexRay NM shall perform a transition

**[SWS\_FrNm\_00338]** ⌈If FlexRay NM is in Ready Sleep state, the configuration parameter **FRNM\_CYCLE\_COUNTER\_EMULATION** is set to FALSE, network is still not requested and on reception of FrNm\_StartupError the FlexRay NM shall perform a

**[SWS\_FrNm\_00378]** ⌈If FlexRay NM enters Ready Sleep state and the configuration parameter **FRNM\_CYCLE\_COUNTER\_EMULATION** is set to TRUE, the FlexRay NM shall provide a mechanism that detects the repetition cycle end independently from the

Note: SWS\_FRNM\_00378 could be fulfilled e.g. by a timer or counter which duration

**[SWS\_FrNm\_00379]** ⌈If FlexRay NM is in Ready Sleep state, the configuration parameter **FRNM\_CYCLE\_COUNTER\_EMULATION** is set to TRUE and the FlexRay Global Time could not be retrieved, every time the emulated repetition cycle end is reached, the FlexRay NM shall count this as one NM Repetition Cycle without any positive vote. If FlexRay NM counted FrNmReadySleepCnt plus one NM Repetition Cycles without any positive NM-Vote the FlexRay NM shall perform a transition to Bus Sleep

Network states (i.e., 'requested' and 'released') are two additional "states of the AUTOSAR FlexRay NM state machine" that exist in parallel to the state machine described in chapter [7.4.](#page-29-1) Network states distinguish between whether the software components need to communicate on the bus (the network state is then 'requested') or not (the network state is then 'released'). Note that if the network is released an ECU may still

This network states reflect the demand of an upper layer (e.g., ComM) on keeping

communicate because at least one other ECU still requests the network.

The figure shows an UML state diagram with respect to the API specification.

<span id="page-29-1"></span>the bus awake (network requested) or not (network released).

fits to one repetition cycle. As long as global time can be retrieved this timer or

to Synchronize state. ⌋ ( )

global time. ⌋ ( )

<span id="page-29-0"></span>state. ⌋ ( )

**7.3 Network states** 

**7.4 UML State Chart Diagram**

transition to Bus Sleep state. ⌋ ( )

counter could be synchronized to the exact timing.

30 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

Bus Sleep Mode

[FrNm\_Init OR (FrNm\_NetworkRequested == FALSE AND FrNm\_StartUp\_Error Indication)]

> Repetition Cycle completed [FrNm\_ReadySleepCnt

/Nm\_BusSleepMode

< 1]

Start

FrNm\_NetworkRelease() /FrNm\_NetworkRequest =

FALSE

Vote for keeping awake, Do data transmission

Vote for keeping awake, Do data transmission Synchronize

Repetition Cycle completed

Uninit

Nm\_NetworkRequest() /FrNm\_NetworkRequest =

Repeat Message

Start RepeateMessage Timer

Notify "Sychronize Mode"

TRUE

+ entry / entry

/Notify "Network Mode" FrNm\_RepeatMessage = TRUE

Normal Operation

Repetition Cycle completed [FrNm\_NetworkRequest = TRUE AND FrNm\_RepeatMessage =

RepeatMessagDetected /FrNm\_RepeatMessage =

<span id="page-30-2"></span><span id="page-30-0"></span>**7.5 Initialization and Startup**

private variable. ⌋ (SRS\_BSW\_00406)

FALSE]

Retrieve global

TRUE

service is called."

**7.6 Communication**

+ entry / entry

31 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

Network Mode

Retrieve global time fails [FrNmCycleCounterEmulation == FALSE AND Network is requested]

FrNm\_PassiveStartUp()

Repetition Cycle completed [FrNm\_ReaySleepCnt>0 AND FrNm\_NetworkRequest=TRUE AND FrNM\_RepeatMessage=FALSE ]

Figure 7-1 UML State Chart

**[SWS\_FrNm\_00071]** ⌈The FrNm module shall store the initialization status in a

"Note: The FrNm module's environment shall initialize the FrNm module after the corresponding FlexRay Interface is initialized and before any other FlexRay NM

**[SWS\_FrNm\_00136]** ⌈FlexRay NM shall set the flag FrNm\_NetworkRequest to

Using NM-Messages, FlexRay NM provides mechanisms for information exchange to coordinate shutdown. These messages are sent according to the schedule

[FrNm\_NetworkRequest=FALSE AND FrNm\_RepeatMessage=FALSE] /FrNm\_ReadySleepCnt = StartValue

Repetition Cycle completed [FrNm\_ReadySleepCnt>0 AND FrNm\_RepeatMessage=TRUE]

> FrNm\_NetworkRequest() /FrNm\_NetworkRequest=TRUE

No voting for keeping awake, No data transmission

+ entry / entry

FrNm\_Init()

TRUE

FrNm\_NetworkRequest() /FrNm\_NetworkRequest =

FrNm\_Init()

RepeatMessageTimer expired /FrNm\_RepeatMessage =

<span id="page-30-1"></span>FALSE after initialization and enter into bus sleep mode.⌋ ( )

configured within each ECU and coordinated across the NM Cluster.

time fails Repetition Cycle completed

Repetition Cycle completed [FrNm\_RepeatMessage = TRUE]

Retrieve global time fails

FALSE

FrNm\_NetworkRequest = FALSE FrNm\_RepeatMessage = FALSE AUTOSAR CP R19-11

Power Off

This transition should be immediately executed when the guard condition evaluates to TRUE in the current execution of the mainfunction.

> ClusterAwakeVote detected /FrNm\_ReadySleepCnt = StartValue

Terminate

No voting for keeping awake, No data transmission

Ready Sleep

Repetition Cycle completed [FrNm\_NetworkRequest=FALSE AND FrNm\_RepeatMessage=FALSE AND FrNm\_ReadSleepCnt>0] /FrNm\_ReadySleepCnt = FrNm\_ReadySleepCnt - 1

FrNm\_NetworkRelease() /FrNm\_NetworkRequest =

FALSE

FrNm\_Init()

The FrIf shall be configured for every node to receive all NM vote messages that are

Note: FlexRay supports an automatic aggregation of Network Management data called Network Management Vector (see chapter 9.3.3.4 Network management

The FlexRay Controller calculates this NM-Vector by exchanging the NM-Vector in selected network management enabled frames within the static segment of the communication cycle. Every node may be configured to send one NM-Vector in one

The FlexRay communication controller will maintain an aggregated network management vector throughout each communication cycle by applying a bit-wise OR between each received Network Management Vectors (regardless of whether the

This method is a powerful way to receive the NM-Vector from nodes on the network without involving the CPU, but requires at least one send-slot for every node

<span id="page-31-1"></span>**[SWS\_FrNm\_00058]** ⌈The FlexRay NM decisions shall be influenced by every

**[SWS\_FrNm\_00205]** ⌈A FlexRay NM Message shall only contain NM-Vote, NM-Data

<span id="page-31-2"></span>**[SWS\_FrNm\_00147]** ⌈The FrNm module shall be able to separately transmit NM

Rationale: The voting algorithm of FlexRay is kept independent of the transmission of the NM data as the FlexRay Protocol provides a HW support for sending and receiving NM votes (see [\[6\]\)](#page-13-6). To use this feature and to increase the update rate of NM-Votes (compared to the update rate of the NM-Data), the transmission of NM-

**[SWS\_FrNm\_00160]** ⌈It shall be configurable with the configuration parameter **FRNM\_PDU\_SCHEDULE\_VARIANT** which NM-message transmission format (NM-Data, NM-Vote and the combined NM-Data/Vote format) are recognized by the FrNm module. ⌋

Rationale: The FrNm module must be capable of receiving and processing the NMmessages which are on the FlexRay bus [\(SWS\\_FrNm\\_00058\)](#page-31-1). To optimize the resource need of the NM it must be configurable which formats are supported by the

received NM-Vote and every NM-Vote aggregated by the FlexRay controller. ⌋ ( )

<span id="page-31-0"></span>**7.6.1 General requirements**

of its transmission slots.

or both. ⌋ ( )

( )

Data and NM Vote. ⌋ ( )

Data and NM-Vote may be separated.

NM, in order to avoid the overhead of "unused" formats.

not aggregated by the FlexRay controller.

frame is subscribed to a receive buffer).

service, page 209, of the FlexRay protocol specification [\[6\]\)](#page-13-6).

(participating in the Network Management) in the static segment.

32 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

**[SWS\_FrNm\_00148]** ⌈Every FlexRay NM node shall be capable of sending the NM-Vote (in the either the static or the dynamic segment) of the FlexRay bus schedule if

Note: The FrIf configuration is responsible for the actual FlexRay schedule configuration. This requirement is to require that the FrNm will support such a

**[SWS\_FrNm\_00169]** ⌈In every FlexRay NM node it shall be independently configurable through the configuration parameter **FrNmHwVoteEnable** to use the FlexRay NM HW support for reception of NM-Votes that are transmitted in the static

**[SWS\_FrNm\_00151]** ⌈Every FlexRay NM node shall be capable of sending the NM-

Note: The FrIf and FrDv configuration is responsible for the actual FlexRay schedule configuration. This requirement requires that the FrNm support such a configuration. Although it is possible to use multiple FlexRay slots to transmit NM-Data, only one slot should be used in order to limit the number of FlexRay buffers needed for the

**[SWS\_FrNm\_00335]** ⌈When NM-Vector hardware service from the FlexRay CC is used, then **FrIf\_GetNmVector** will be used to retrieve the aggregated NM-Vector. ⌋ ( )

Rationale: The FlexRay NM must be able to go to Bus Sleep state after

As specified in [SWS\\_FrNm\\_00147](#page-31-2) the FlexRay NM is capable of sending NM-Vote and NM-Data independently. Therefore several corresponding PDU formats exist for the NM-Vote and for the NM-Data. To also support an associated transmission of NM-Vote and NM-Data in the static segment the NM-Data PDU contains an optional

the node is not configured as "Passive". ⌋ ( )

Data in either a static slot or in a dynamic slot. ⌋ ( )

reception of the NM-Data from different nodes.

configuration.

segment. ⌋ ( )

<span id="page-32-0"></span>synchronization is lost.

Voting Bit.

Byte 7 User data 5 Byte 6 User data 4 Byte 5 User data 3 Byte 4 User data 2 Byte 3 User data 1

**7.6.2 FlexRay NM-PDU format**

**7.6.2.1 FlexRay NM-Data PDU format**

33 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0

**[SWS\_FrNm\_00006]** ⌈FlexRay NM-Data PDU format shall be defined as follows:

The figure below shows an example for 8 bytes PDU length

**Table 7-1 FlexRay NM-Data PDU Format**

**[SWS\_FrNm\_00381]** ⌈If the parameter **FRNM\_SOURCE\_NODE\_IDENTIFIER\_ENABLED** (see

Note: The FrNmPduLength is defined by the PduLength parameter [EcuC003\_Conf]

**[SWS\_FrNm\_00313]** ⌈The ability of the FrNm module to send NM-Data PDU shall

**[SWS\_FrNm\_00155]** ⌈The difference between applied standardized bytes and the

**[SWS\_FrNm\_00156]** ⌈The NM-Data PDU Control Bit Vector of the FrNm module

Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0

NM Coordina tor Sleep Ready

Res Res RptMsg

Request

Active Wakeup Bit

Table 7-2 Control Bit Vector Format⌋ ( )

**[SWS\_FrNm\_00055]** ⌈The Control Bit Vector of the FrNm module shall contain a

Repeat Message Request Bit (RptMsgRequest) with the following meaning:

Note: In FrNm the control bit vector is mandatory and therefore not configurable.

**[SWS\_FrNm\_00222]** ⌈The support of the Source Node Identifier by the FrNm module shall be configurable at pre-compile time by the configuration parameter

**FRNM\_SOURCE\_NODE\_IDENTIFIER\_ENABLED** (see chapter 10). ⌋ (SRS\_Nm\_02505)

chapter 10) is set to FALSE, this byte shall be used for user data. ⌋ ( )

in the "global" ECUC module (see Ecu Configuration specification).

be configurable at pre-compile time by the configuration parameter

NM-Data PDU length in the FrNm module shall be user data. ⌋ ( )

Res

**FRNM\_USER\_DATA\_ENABLED** (see chapter 10). ⌋ ( )

Partial Network Informati on Bit

0: Repeat Message State not requested 1: Repeat Message State requested

0: Node has not woken up the network 1: Node has woken up the network

with the following meaning.

format shall be defined as follows:

Byte Set to "0"

Byte 2 User data 0

⌋ ( )

Byte 1 Source Node Identifier Byte 0 Set to "0" Control Bit Vector

34 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

The Control Bit Vector of the FlexRay NM module shall contain an Active Wakeup Bit

The Control Bit Vector of the FlexRay NM module shall contain a Partial Network

1: NM cluster is ready to sleep (All nodes of the NM cluster are ready to sleep) ⌋ ( )

Hint: In AutoSAR Release 3.2 Bit 1 and 2 of the CBV are used for the NM-

**[SWS\_FrNm\_00161]** ⌈The FrNm module shall set the reserved bit(s) of the Control

Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0

**Table 7-3 NM-Vote PDU Format**

**[SWS\_FrNm\_00216]** ⌈The NM-Vote PDU format of the FrNm module shall contain a

Note: In case of transmitting the NM-Vote (combined or separately) in the dynamic segment the vote bit is not needed as the presence of the NM PDU at all is sufficient.

When the NM-Vote and NM-Data are combined within one PDU (see chapter [7.9](#page-50-0) [Seite 51\)](#page-50-0) the content of the NM-Vote will be combined with the content of the Control Bit Vector (CBV) Byte of the NM-Data as shown in [Table 7-4](#page-35-4) [Seite 36.](#page-35-4) The following

Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0

NM Coordin ator Sleep Ready

Res Res RptMsg

Request

Therefore within the dynamic segment it is not necessary to set the vote bit.

**[SWS\_FrNm\_00215]** ⌈The NM-Vote PDU format of the FrNm module shall be

0: NM message contains no Partial Network request information 1: NM message contains Partial Network request information

Information Bit (PNI)

Coordinatior ID.

⌋ ( )

NM-Data PDU – CBV

Bit Vector to 0b. ⌋ ( )

NM Coordinator Sleep Ready Bit 0: NM cluster is not ready to sleep

**7.6.2.2 FlexRay NM-Vote PDU format**

defined as follows:

Voting Bit (Vote) with the following meaning:

0: vote against keeping awake 1: vote for keeping awake⌋ ( )

<span id="page-34-0"></span>**7.6.2.3 Combination of NM-PDUs**

requirements specify this combination.

Partial Network Informati on Bit

Res

Set to "0"

Byte 0 Vote Set to "0"

35 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

Active Wakeup Bit

**+** NM-Vote

Combined CBV and Vote

Vote

**7.6.3 FlexRay NM-PDU transmission**

**7.6.4 FlexRay NM-PDU reception**

<span id="page-35-3"></span>**7.7 Execution**

PDU Vote Set to "0"

Res

<span id="page-35-0"></span>shall transmit the NM-Vote in the same PDU as the NM-Data. ⌋ ( )

<span id="page-35-1"></span>can be used. For more details see FlexRay Interface SWS [\[9\].](#page-13-7)

<span id="page-35-2"></span>receptions. For more details see FlexRay Interface SWS [\[9\].](#page-13-7)

The following requirements define the available FlexRay NM functions.

**7.6.5 Functional requirements on FrNm API**

Active Wakeup Bit

**Table 7-4 Combined NM-Vote and NM-Data CBV Format**

<span id="page-35-4"></span>**[SWS\_FrNm\_00162]** ⌈The FrNm module shall combine the NM-Vote PDU Format with the Control Bit Vector Format of the NM-Data PDU in case the FrNm module

For the FlexRay NM-PDU transmission both decoupled or immediate buffer access

The FlexRay Reception Indication is used to indicate reception of FlexRay NM-PDU

**[SWS\_FrNm\_00037]** ⌈The set of the Source Node Identifier shall be configurable

The FlexRay NM State machine and hence the invocation of the FlexRay NM MainFunction has to be synchronized with the FlexRay communication schedule [\(SWS\\_FrNm\\_00168\)](#page-23-0). FlexRay NM decisions and state changes have to be aligned to the FlexRay communication cycle. To guarantee synchronized state changes and decisions of the FrNm, the FlexRay NM MainFunction (FrNm\_MainFunction\_<FrNmChannel.ShortName>) has to be executed within a specific time window as shown in [Figure 7](#page-36-1)-2. The borders of this window are defined on one side by the availability of all NM-Votes (and availability of the repeat message bit if node detection is enabled) of the actual cycle and on the other side by the last

using the configuration parameter **FrNmNodeId** (see chapter 10). ⌋ (SRS\_Nm\_02508)

NM Coordin ator Sleep Ready

Partial Network Informati on Bit

36 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

point in time where the own NM-Vote (of the next cycle) has to be sent.

AUTOSAR CP R19-11

Res Res RptMsg

Request

As the relative time for a FlexRay cycle may vary due to the FlexRay clock rate correction, and the FlexRay NM algorithm is dependent on the synchronisation to the FlexRay network, it is not recommended to use a CPU time service. Instead this can (for example) be achieved by using an AUTOSAR OS Schedule Table which is

are available Point in time where the own NM-PDU must be provided

FrNm MainFunction activation window

FlexRay Cycle <sup>N</sup> <sup>t</sup> FlexRay Cycle N+1

Frame with other NM-PDU (RX) Frame without NM-PDU

Frame with own NM-PDU (TX) FlexRay Nm Main Function

Figure 7-2 FlexRay NM Mainfunction Execution

<span id="page-36-1"></span>Note: The time duration denoted as FrIf RX-Time is the time duration between the end of transmission of the FlexRay frame till the call to **FrNm\_RxIndication** by the FlexRay Interface (FrIf). The time duration denoted as FrIf TX-Time is the time duration between the FrNm's call to **FrIf\_Transmit** till the start of the transmission of

The FlexRay NM MainFunction will hold the "automated" functionality of the FlexRay NM – as there is the periodic transmission of NM-Messages, the processing of received NM-Messages and the periodic processing of the FlexRay NM state

**[SWS\_FrNm\_00010]** ⌈The FrNm module shall call the FlexRay Interface function **FrIf\_Transmit** to transmit NM-Vote and NM-Data if the transmission of cyclic NM-

**FrNm\_TxConfirmation** with E\_OK when a NM-message is successfully transmitted and a transmit confirmation is supported and configured within the FlexRay Interface.

Note: The FlexRay Interface module shall call the FrNm module function

synchronized to the global (FlexRay) time.

FrIf RX-Time

**7.7.1 FlexRay NM-Main Function structure**

machine (at the boundary between two NM-Repetition Cycles)

Point in time where all NM-PDUs of the actual cycle

<span id="page-36-0"></span>the corresponding frame.

messages is started. ⌋ ( )

37 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

AUTOSAR CP R19-11

FrIf TX-Time

Note: The FlexRay Interface module shall call the FrNm module function **FrNm\_RxIndication** when a NM-message is received. It is up to the implementation as to how the FrNm module is to handle the data from the NM-message. It can be immediately processed (to reduce the memory consumption), or it can be stored to

**[SWS\_FrNm\_00375]** ⌈The FrNm module shall retrieve the current FlexRay

Note**:** The FlexRay NM module integrator shall define a schedule to activate the

MainFunction (FrNm\_MainFunction\_<FrNmChannel.ShortName>) at least once a FlexRay communication cycle, synchronous to the FlexRay global time when FlexRay global time is available within the time window depicted in [Figure 7-2.](#page-36-1) The execution of the FlexRay NM MainFunction should not cross a FlexRay cycle boundary. The FlexRay NM MainFunction should be executed periodically even when FlexRay global time is no longer available. The periodicity of FlexRay NM MainFunction is configurable in the SchM configuration which has to correspond to

Rationale: This is necessary because FlexRay NM state changes may influence whether the NM-Vote PDU should be transmitted in the subsequent cycle. Since state changes are influenced by the aggregated NM vote in a given cycle and the state change subsequently influences the NM-Vote, the FlexRay NM MainFunction must execute in a time window bounded by the cycle end and the transmission slot

Note: The AUTOSAR OS [\[15\]](#page-14-0) provides the method of Schedule Tables which can be synchronized with a Global Time. These could be used to fulfill the FlexRay NM execution requirements. The AUTOSAR FlexRay NM shall try to use the second absolute timer whenever possible as race conditions might occur between the FlexRay NM access to the first absolute timer and the FlexRay Interface Job List

**[SWS\_FrNm\_00356]** ⌈The state machine guards, transitions, conditions, and actions should be evaluated at most once in each execution of the

**[SWS\_FrNm\_00311]** ⌈ FlexRay NM module shall provide a configuration parameter named **FrNmMainAcrossFrCycle** to select adapt the behavior of the FlexRay NM

FlexRay NM MainFunction synchronously to the FlexRay communication cycle.

be available to be processed (to reduce computing time).

<span id="page-37-0"></span>communication cycle via the API FrIf\_GetGlobalTime(). ⌋ ( )

the value of the **FrNmMainFunctionPeriod** configuration parameter

**7.7.2 FlexRay NM-MainFunction execution**

Note: The FrNm module's environment (SchM<sup>2</sup>

for the NM-Vote PDU. [\(SWS\\_FrNm\\_00168\)](#page-23-0).

execution function access to the first absolute timer.

FrNm\_MainFunction\_<FrNmChannel.ShortName>.⌋ ( )

 2

part of the RTE module

38 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

AUTOSAR CP R19-11

) should execute the FlexRay NM

MainFunction to the point in time the FlexRay NM MainFunction is executed (see

Figure 7-3 FlexRay NM MainFunction Execution – Setting of FrNmMainAcrossFrCycle

<span id="page-38-0"></span>Note: If the FlexRay NM Vector is only available at the end of a FlexRay cycle then evaluation takes place in the following FlexRay cycle. - This depends on the configuration and implementation of the FlexRay communication controller hardware.

**[SWS\_FrNm\_00467]**⌈ The evaluation of the condition RepetitionCycleCompleted and thus the generation of the RepetitionCycleCompleted event (see [Figure 7-1\)](#page-30-2)

a) If **FrNmMainAcrossFrCycle** is set to **FALSE**, then a RepetitionCycleCompleted event shall be generated in the last FlexRay communication cycle of the repetition cycle

b) If **FrNmMainAcrossFrCycle** is set to **TRUE**, then a RepetitionCycleCompleted event shall be generated if a repetition cycle boundary has been crossed since the previous

Example for case a): If the votes are scheduled in cycles 1 and 2, and the repetition cycle period is 4 FlexRay communication cycles, then the RepetitionCycleCompleted

Example for case b): If the votes are scheduled in cycles 1 and 2, and the repetition cycle period is 4 FlexRay communication cycles, then the RepetitionCycleCompleted

Note: CycleNumber stands for the FlexRay communication cycle number whose value is anywhere between 0 and 63 as integers. RepetitionCycleLength is the number of communication cycles within one NM Repetition Cycle. FlexRay

call of the FlexRay NM MainFunction execution before any vote is transmitted.⌋ ( )

event can be generated (once only) any time during cycle 3, 7, 11, 15, etc..

can be generated (once only) any time during cycle 0, 4, 8, 12, 16, etc.⌋ **()**

[Figure 7-3\)](#page-38-0). ⌋ ( )

shall be subject to the following rules:

after we receive all the votes.

39 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

"CycleEnd" Event is the event generated at the boundary of two consecutive FlexRay

**[SWS\_FrNm\_00179]** ⌈The AUTOSAR FlexRay NM algorithm shall support up to 64

Note: The AUTOSAR FlexRay NM algorithm can support an arbitrary number of nodes per NM-cluster (even more than the maximum of 64 nodes per FlexRay cluster). This upper limit is only a matter of configuration, since the upper limit is not fixed and depends on the trade off between response time, fault-tolerance and resulting bus load configured for the AUTOSAR FlexRay NM coordination algorithm.

The "Remote Sleep Indication" signals a situation where a node detects that all other nodes are ready to sleep, but the node where the indication occurs is still keeping the

<span id="page-39-3"></span>**[SWS\_FrNm\_00180]** ⌈The detection of remote sleep indication by the FrNm module

Note: If a node is configured as Passive [\(SWS\\_FrNm\\_00187\)](#page-42-2), then the remote sleep indication shall not be used because the node cannot vote so it is incapable of being the only node keeping the NM Cluster awake. Consequently the remote sleep

**[SWS\_FrNm\_00181]** ⌈If no NM-messages with an indication to keep the bus awake

determined by the FrNmRemoteSleepIndTime, then the NM shall notify the Generic

'Remote Sleep Indication') by calling **Nm\_RemoteSleepIndication.** ⌋ (SRS\_Nm\_00052)

are received in the Normal Operation State for a configurable amount of time

NM Interface module that all other nodes in the cluster are ready to sleep (the

**[SWS\_FrNm\_00186]** ⌈The FrNm module shall reject a check of Remote Sleep Indication (**FrNm\_CheckRemoteSleepIndication**) when not in Network Mode. The function **FrNm\_CheckRemoteSleepIndication** shall immediately return the value **E\_NOT\_OK** when not in Network Mode and shall not execute any functionality. ⌋ ( )

shall be configurable at pre-compile time by the configuration parameter **FrNmRemoteSleepIndicationEnabled** (see chapter 10). ⌋ (SRS\_Nm\_00150)

nodes per NM-Cluster. ⌋ (SRS\_Nm\_00150, SRS\_Nm\_00144)

<span id="page-39-2"></span>**7.8.2 Detection of Remote Sleep Indication (optional)**

<span id="page-39-0"></span>communication cycles.

**7.8.1 Cluster size**

bus awake.

indication simply cannot occur.

<span id="page-39-1"></span>**7.8 Additional Features**

40 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

**[SWS\_FrNm\_00229]** ⌈If a Remote Sleep Indication has been previously detected by the FrNm module and if an NM-message with an indication to keep the bus awake is received in the Normal Operation State or Ready Sleep State, then the NM shall notify the Generic NM Interface module that some nodes in the cluster are not ready

**Nm\_RemoteSleepCancellation**. The Remote Sleep cancellation needs to be provided

Note: Specifically, this should not be delayed until the end of the repetition cycle

**[SWS\_FrNm\_00230]** ⌈If Remote Sleep Indication has been previously detected and the FrNm enters the Repeat Message State from the Normal Operation State or from the Ready Sleep State, then the NM shall notify the Generic NM Interface module that some nodes in the cluster are not ready to sleep anymore (the 'Remote Sleep

Note: In case of FrNmRemoteSleepIndTime = FrNmRepetitionCycle it is possible that NM calls RemoteSleepIndication() and RemoteSleepCancellation() within one Repetition Cycle. This does not affect any external behavior since NM does not change NM Mode. Therefore, the FrNmRemoteSleepIndTime should be greater than

**[SWS\_FrNm\_00322]** ⌈In order to support the NM Coordination algorithm in the NmIf module, an indication **Nm\_SynchronizationPoint** provided to the NmIf module only at the repetition cycle boundaries, when the FrNm module is in Network Mode, and when the configuration parameter **FRNM\_SYNCHRONIZATIONPOINT\_ENABLED** is set to

**[SWS\_FrNm\_00323]** ⌈**FRNM\_SYNCHRONIZATIONPOINT\_ENABLED** is allowed to be set to

Nodes that have the Node Detection Feature enabled will send Identification Data (NM-Data PDU) on the bus (see chapter [7.6.2\)](#page-32-0) if in the [Repeat Message State](#page-26-1) (see chapter [7.2.3.1\)](#page-26-1) or in the [Normal Operation State.](#page-27-1) These data can be received by

A node can identify (detect) nodes on the FlexRay Bus by repeatedly calling the

To ensure that all nodes (that are configured to do so) will send their Identification Data, the [FrNm\\_RepeatMessageRequest](#page-63-0) can be used to bring all nodes to the

<span id="page-40-0"></span>true only when **FRNM\_REMOTE\_SLEEP\_INDICATION\_ENABLED** is set to TRUE. ⌋ ( )

to sleep anymore (Remote Sleep Cancellation) by calling

boundary.

TRUE. ⌋ ( )

**7.8.3 Detection of Nodes (optional)**

previously mentioned function.

[Repeat Message State.](#page-26-1)

other nodes using the [FrNm\\_GetNodeIdentifier](#page-64-0) function.

as soon as a vote is received to keep the network awake. ⌋ ( )

Cancellation') by calling **Nm\_RemoteSleepCancellation.** ⌋ ( )

one FrNmRepetitionCycleto ensure that all possible votes are regarded.

41 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

<span id="page-41-1"></span>**[SWS\_FrNm\_00077]** ⌈The support for user data in the FrNm module shall be

**[SWS\_FrNm\_00447]** ⌈When **FrNm\_SetUserData** is called the FrNm module shall set the Network Management user data for the Network Management PDUs transmited

**[SWS\_FrNm\_00448]** When **FrNm\_GetUserData** is called FrNm module shall return the Network Management user data of the most recently received Network Management

Alternatively to the usage of the FrNm APIs to set and get user data, FrNm may use

**[SWS\_FrNm\_00446]** If **FrNmComUserDataSupport** is enabled the API

**[SWS\_FrNm\_00364]** ⌈If **FrNmComUserDataEnabled** is set to TRUE and NM-PDU is not configured for triggered transmission in FrIf (FrIfImmediate = TRUE) the FrNm shall collect the NM User Data from the referenced NM I-PDU by calling "PduR\_FrNmTriggerTransmit" and combine the user data with the further NM bytes each time before it requests the transmission of the corresponding NM message. ⌋ ( )

**[SWS\_FrNm\_00450]** When **PduR\_FrNmTriggerTransmit** () returns E\_NOT\_OK, the

Note: The transmission of outdated NM data can be avoided by not stopping the

**[SWS\_FrNm\_00365]** ⌈If **FrNmComUserDataEnabled** is set to TRUE the FrNm shall call "PduR\_FrNmTxConfirmation" within the message transmission confirmation function "FrNm\_TxConfirmation" called by the FrIf and with the result passed by FrIf.

**[SWS\_FrNm\_00366]** ⌈If **FrNmComUserDataEnabled** is set to TRUE the FrNm implementation shall provide an API FrNm\_Transmit (see SWS\_FrNm\_00401). FrNm\_Transmit shall be an empty function returning E\_OK at any time as an

additional asynchronous message transmission is not possible on FlexRay. ⌋ ( )

configurable at pre-compile time by the configuration parameter

**FrNmUserDataEnabled** (see chapter 10). ⌋ (SRS\_Nm\_00150)

<span id="page-41-0"></span>**7.8.4 User data (optional)**

next on the bus. ⌋ ( )

the COM to retrieve its user data.

FrNm\_SetUserData shall not be available. ⌋ ( )

FrNm shall use the last transmitted value for NmUserData.

IPdu in COM used for NmUserData transmission.

a SW-C / VFB concept supported.

PDU. ⌋ ( )

⌋ ( )

42 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

Hint: NM user data is handled by a SW-C like a "normal signal". User data consistency is guaranteed even if more than one SWC send user data. Relocation of

Hint: SW-C sends a signal containing user data, RTE propagates signal to COM, COM have to be configured that all user data signals of a channel are aggregated in one IPDU. Send type of that IPDU have to be configured "NONE" (-> COM never

Note: Missing abstraction of user data content and structure (length and structure of

Nodes that are configured as a "Passive" Mode shall participate in the cluster NM only in a passive way—unable to transmit any NM vote or NM data. Such nodes can only receive NM-Votes, but can not transmit votes that keep the cluster awake. Such a passive node can never change to the Normal Operation State (in the State Machine). It is a configuration error if the ComM calls the **Nm\_NetworkRequest** for such

<span id="page-42-2"></span>**[SWS\_FrNm\_00187]** ⌈The Passive Mode Configuration shall be configurable at pre-

Note: Configuration parameter **FrNmRemoteSleepIndicationEnabled** shall be set to

compile time by the configuration parameter **FRNM\_PASSIVE\_MODE\_ENABLED** (see

[\(SWS\\_FrNm\\_00187\)](#page-42-2), then the FrNm module shall not use the Remote Sleep

Upper layers could use the optional PDU Rx Indication to detect NM activity

(reception of a NM-Vote, NM-Data, or combined NM-Data and Vote PDU) on the FlexRay bus. However, since many NM PDUs could be received, especially when using the static segment for PDU transmission, it is not recommended to use this

<span id="page-42-3"></span>**[SWS\_FrNm\_00189]** ⌈The NM PDU Reception indication shall be configurable at pre-compile time by the configuration parameter **FrNmPduRxIndicationEnabled** (see

**[SWS\_FrNm\_00188]** ⌈If Passive Mode Configuration is enabled

Note: does not define a receive path for NM User Data.

<span id="page-42-0"></span>**7.8.5 Passive Node Configuration (optional)**

chapter 10). ⌋ (SRS\_Nm\_00150, SRS\_Nm\_02511)

Indication options [\(SWS\\_FrNm\\_00180\)](#page-39-3). ⌋ ( )

**7.8.6 NM PDU Rx Indication (optional)**

sends this signal)

a node.

<span id="page-42-1"></span>false.

service.

chapter 10). ⌋ ( )

NM user data is OEM specific

43 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

shall be forbidden in the next-to-last

**[SWS\_FrNm\_00190]** ⌈If NM PDU Reception indication is enabled [\(SWS\\_FrNm\\_00189\)](#page-42-3), then the FrNm module shall call the function **NM\_PduRxIndication** at the successful reception of an NM-PDU. ⌋ ( )

<span id="page-43-2"></span>**[SWS\_FrNm\_00191]** ⌈The inclusion of the optional state change notification service

**[SWS\_FrNm\_00192]** ⌈If the optional state change notification service is enabled [\(SWS\\_FrNm\\_00191\)](#page-43-2), then the FrNm module shall notify all state changes except when entering Bus Sleep Mode during initialization to the NmIf module by calling

As described in more detail in [7.9,](#page-50-0) the FlexRay NM shall support the transmission and reception of PDU on both FlexRay channels (A and B). For the static segment this feature is supported by the FrIf, where for the dynamic segment this feature must be provided by the FlexRay NM itself, by sending (and receiving) two PDUs (one for FlexRay channel A and one for FlexRay channel B). The following requirements

**[SWS\_FrNm\_00231]** ⌈The dual FlexRay channel PDU support of the FlexRay NM shall be statically configurable at pre-compile time by the configuration parameter

**[SWS\_FrNm\_00357]** ⌈Vote changes for all nodes except one in a FlexRay cluster in

repetition cycle before the Ready Sleep Counter expires, i.e., the NM votes transmitted by the Single-FlexRay channel nodes will be identical in both the last repetition cycle and the next-to-last repetition cycle if the Ready Sleep Counter were to expire. This shall be statically configurable at pre-compile time by the configuration

Rationale: One of the challenges with extending the current strategy to dual-FlexRay channel configurations is that votes transmitted by single-FlexRay channel nodes are not visible to single-FlexRay channel nodes on the opposite FlexRay channel. Avoidable race conditions might arise due to an inherent delay in forwarding the vote by the dual-FlexRay channel node for topologies where certain nodes are connected to only a single FlexRay channel and certain other nodes are connected to the other FlexRay channel. However, it can be readily mitigated with a slight modification

shall be configurable at pre-compile time by the configuration parameter

**FrNmStateChangeIndicationEnabled** (see chapter 10). ⌋ ( )

**7.8.8 Dual FlexRay Channel PDU support (optional)**

**FrNmDualChannelPduEnable** (see chapter 10). ⌋ ( )

parameter **FrNmVotingNextToLastRepetitionCycleDisable.** ⌋ ( )

Channel A, nodes attached only to Channel B, and nodes that are dual-channel.

certain dual-FlexRay channel topologies<sup>3</sup>

<span id="page-43-0"></span>**7.8.7 State change notification (optional)**

<span id="page-43-1"></span>Nm\_StateChangeNotification**.** ⌋ ( )

describe the required functionality.

 3

44 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

The challenging topology to manage effectively is the topology that has nodes attached only to

where vote changes by nodes voting only on a single FlexRay channel are forbidden to change their vote in the next-to-last repetition cycle before the possible expiration

**[SWS\_FrNm\_00402]** ⌈The position of the CWU bit in NM messages shall be defined

**[SWS\_FrNm\_00410]** ⌈If FrNmCwuRxEnabled is TRUE, FrNmCarWakeUpFilterEnabled is FALSE and NM PDU is received where the car wakeup bit is '1', FrNm shall call

**[SWS\_FrNm\_00411]** ⌈If FrNm\_GetPduData is called in the context of Nm\_CarWakeUpIndication, FrNm shall return the PDU data of the PDU that causes the

**Note**: This is required to enable the ECU to identify detail about the sender of the car

**[SWS\_FrNm\_00412]** ⌈If FrNmCwuRxEnabled is TRUE, FrNmCarWakeUpFilterEnabled is TRUE and a Nm PDU is received where the car wakeup bit is '1' and the received Node ID is equal to FrNmCarWakeUpFilterNodeId the FrNm module shall call

**Note**: The car wakeup filter is necessary to realize sub gateways that only consider

The transmission of the car wakeup bit shall be handled by the application using the

Nm\_CarWakeUpIndication and perform the standard Rx Indication handling. ⌋ ( )

the car wakeup of the central Gateway to avoid wrong wakeups.

NM user data mechanism provided by the FrNm module.

Nm\_CarWakeUpIndication and perform the standard Rx indication handling. ⌋ ( )

by FrNmCarWakeUpBytePosition and FrNmCarWakeUpBitPosition. ⌋ ( )

of the Ready Sleep Counter.

<span id="page-44-0"></span>**7.8.9 Car Wakeup (optional)**

call of Nm\_CarWakeUpIndication. ⌋ ( )

**7.8.9.1 Rx Path**

wakeup request.

**7.8.9.2 Tx Path**

45 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

FrNmCarWakeUpFilterNodeId == received Node ID

[false]

[false]

[true] [false]

[true]

46 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

When having more than one coordinator connected to the same bus a special bit in the CBV, the NmCoordinatorSleepReady bit is used to indicate that the main coordinator requests to start shutdown sequence. The main functionality of the

<span id="page-45-0"></span>Figure 7-4 CarWakeUp indication handling

algorithm is described in the Nm module.

**7.8.10 Coordinated Bus Shutdown (optional)**

FrNm\_RxIndication

FrNmCwuRxEnabled

CWU bit in NM message == 1

FrNmCarWakeUpFilterEnabled

copy data to internal buffer

call Nm\_CarWakeUpIndication()

[false]

[true]

[true]

Standard RX indication handling

end

**[SWS\_FrNm\_00396]** ⌈If FrNm has entered Network Mode or called Nm\_CoordReadyToSleepCancellation before it shall notify the Nm by calling Nm\_CoordReadyToSleepIndication on the first reception of a NM message with the

**[SWS\_FrNm\_00451]** If FrNm called Nm\_CoordReadyToSleepIndication and is still in Network Mode it shall notify the NmIf by calling Nm\_CoordReadyToSleepCancellation on the first reception of a NM Message with the NmCoordinatorSleepReady bit (See CBV) set to 0. The

Nm\_CoordReadyToSleepCancellation shall only be called in Network Mode. ⌋ ( )

**[SWS\_FrNm\_00397]** ⌈ The API FrNm\_SetSleepReadyBit() and the feature

**[SWS\_FrNm\_00398]** ⌈The *NMcoordinatorSleepReady* bit in the Control Bit Vector

"Coordinated Bus Shutdown" shall only be available if FrNmCoordinatorSyncSupport

To reduce the power consumption of communication domains, it shall be possible to switch off the communication stack of ECUs during active bus communication. To control the shutdown and wakeup of these ECUs (cluster) in a standardized way, the AUTOSAR Network Management shall be used. Thus the AUTOSAR FrNm must be

**[SWS\_FrNm\_00405]** ⌈The FrNm extensions for partial networking are enabled with

**[SWS\_FrNm\_00404]** ⌈FrNm shall be able to distinguish between an NM PDU without PN request information and an NM PDU with PN request information

contained in the NM user data. This is indicated by the Partial Network Information

**Note**: It is not possible to switch of only one ECU in a FlexRay cluster.

with the *NmCoordinatorSleepReady* bit (see CBV) set to 1. ⌋ ( )

shall be set via the API FrNm\_SetSleepReadyBit. ⌋ ( )

<span id="page-46-0"></span>**7.8.11 Extension for Partial Network (optional)**

extended by the following Features.

Bit (PNI) in the CBV of the NM PDU.

Meaning of the PNI bit:

Bit value Meaning:

the configuration switch FrNmPnEnabled. ⌋ ( )

0 -> NM PDU contains no PN request information 1 -> NM PDU contains PN request information⌋ ( )

the PN range shall have the following meaning:

is set to TRUE ⌋ ( )

47 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

**[SWS\_FrNm\_00453]**⌈The range of the PN request information in the NM user data is defined by the parameters FrNmPnInfoOffset and FrNmPnInfoLength. Each bit in

**Note**: FrNmPnInfoOffset + FrNmPnInfoLength shall not exceed the Length of the NM

**[SWS\_FrNm\_00418]** ⌈By means of the configuration parameter FrNmPnFilterMaskByte the FrNm is able to detect which PN request information is relevant for the ECU and which not. Each bit of FrNmPnFilterMaskByte has the

**[SWS\_FrNm\_00416]** ⌈The PN filter mask FrNmPnFilterMaskByte shall be a byte

**[SWS\_FrNm\_00406]** ⌈ **If FrNmPnEnabled is FALSE, FrNm shall perform the** 

**[SWS\_FrNm\_00407]** ⌈If FrNmPnEnabled is TRUE and the PNI bit in the NM PDU provided by FrNm\_RxIndication() has the value 0, FrNm shall perform the standard

**[SWS\_FrNm\_00408]** ⌈If FrNmPnEnabled is TRUE and the PNI bit in the NM PDU provided by FrNm\_RxIndication() has the value 1, FrNm module shall process the Partial Networking Information of the NM-PDU as described in chapter [7.8.11.3](#page-48-0) [Aggregation of internal and external requested PNs](#page-48-0) and [7.8.11.4](#page-49-0) [Aggregation of](#page-49-0) 

**[SWS\_FrNm\_00420]** ⌈If at least one bit within the PN request information Range of the received NM-PDU (defined by the parameters FrNmPnInfoOffset and FrNmPnInfoLength) matches with the corresponding bit in the PN filter mask, the PN

0 -> The PN request information is irrelevant for the ECU.

array with the length of FrNmPnInfoLength. ⌋ ( )

request information is relevant for the ECU. ⌋ ( )

**standard FrNm RxIndication.** ⌋ **()**

1 -> The PN request information is relevant for the ECU. ⌋ ( )

0 -> The PN is not requested 1 -> The PN is requested

PDU. ⌋ ( )

following meaning:

**7.8.11.1 RX-Path**

FrNm RxIndication. ⌋ ( )

[external requested PNs](#page-49-0)⌋ ( )

bit to 1 in transmitted NM PDUs.

Network Information in its NM user data. ⌋ ( )

**7.8.11.2 TX-Path**

48 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

**[SWS\_FrNm\_00409]** ⌈If FrNmPnEnabled is TRUE, FrNm shall set the value of the PNI

**Note**: If partial networking is used on the ECU, this ECU always has to send Partial

**[SWS\_FrNm\_00452]** ⌈If FrNmPnEnabled is FALSE, FrNm shall set the value of the PNI

This feature is used by every ECU that has to switch on/off Pdu-Groups because of the activity of partial networks. (e.g. to prevent false timeouts). The Pdu-Groups shall be switched on if the corresponding PN is requested internally or externally. The Pdu-

corresponding PN are released. The FrNm only provides the information if the PN is internally/externally requested or not. The logic for switching the Pdu-Groups shall be

Groups shall be switched off not until all internal and external requests for the

The aggregated state of the internal/external requested PNs is called External

**[SWS\_FrNm\_00421]** ⌈If FrNmPnEiraCalcEnabled is TRUE FrNm shall provide the possibility to store external and internal requested PNs combined over all relevant channels (all FrNm channels where FrNmPnEnabled is TRUE). At initialization the

\* and the requested PNs are set to 1 within the [configured PN filter mask] then FrNm shall store the request information (value 1) for these PNs. ⌋ ( )

\* and the requested PNs are set to 1 within the [configured PN filter mask] then FrNm shall store the request information (value 1) for these PNs. ⌋ ( )

requests of a Gateway with 6 physical channels and 8 partial networks.

**[SWS\_FrNm\_00425]** ⌈If FrNmPnEiraCalcEnabled is TRUE FrNm shall provide a

possibility to monitor for each PN if this PN is still externally or internally requested on

**Note**: This means, only one timer is required to handle one PN on multiple connected physical channels. For example: only 8 EIRA reset timers are required to handle the

This is possible because the external request is mirrored back to the requesting bus and provided to all other (required) physical channels. Thus it is not required to detect

<span id="page-48-0"></span>**7.8.11.3 Aggregation of internal and external requested PNs**

bit to 0 in transmitted NM PDUs. ⌋ ( )

implemented by an upper layer.

**[SWS\_FrNm\_00423]** ⌈If

\* a NM-PDU is received

**[SWS\_FrNm\_00424]** ⌈If :

\* FrNmPnEiraCalcEnabled is TRUE

\* FrNmPnEiraCalcEnabled is TRUE

Internal Requests Aggregated (EIRA).

values of all PNs shall be set to 0 (not requested)⌋ ( )

\* PNs are requested within this message (bits set to 1)

\* PNs are requested within this message (bits set to 1)

the physical channel that is the source of the request bit.

\* NM-PDU is being requested to send by FrNm

at least one of the relevant channels. ⌋ ( )

49 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

**[SWS\_FrNm\_00426]** ⌈If FrNmPnEiraCalcEnabled is TRUE and a PN is requested by message reception or sending (see SWS\_FrNm\_00423 and SWS\_FrNm\_00424) the

monitoring for this PN shall be restarted with respect to the FrNmPnResetTime. ⌋ ( )

**Note**: FrNmPnResetTime should be configured to a value greater than FlexRay NM

time and only one ECU requests the PN, the request state toggles in the EIRA because request state is rested before the requesting ECU is able to send the next

Rational: If FrNmPnResetTime is configured to a value smaller than FlexRay NM cycle

**[SWS\_FrNm\_00428]** ⌈If FrNmPnEiraCalcEnabled is TRUE and a PN is not requested again within FrNmPnResetTime the corresponding stored value for this PN shall be set

**[SWS\_FrNm\_00429]** ⌈If FrNmPnEiraCalcEnabled is TRUE and the stored value for a PN is set to requested or back to not requested (see SWS\_FrNm\_00423, SWS\_FrNm\_00424 and SWS\_FrNm\_00428) FrNm shall inform the upper layers by calling PduR\_FrNmRxIndication() for the configured EIRA PDU (i.e. changed EIRA

**Note**: This feature is used by the Gateways to collect **only the external** PN requests. The external PN Requests are mirrored back to the requesting bus and provided to other (required) physical channels in Case of Central-Gateway. In Case of a Sub-Gateway the requests bit mustn't be mirrored back to the requesting physical channel to avoid static waking between Central-Gateway and Sub-Gateways. This logic shall

be implemented by an upper layer (e.g.:ComM). The FrNm only provides the information if the PN is externally requested or not. The COM is used for data

The aggregated state of the external requested PNs is called "External Requests

**[SWS\_FrNm\_00432]** ⌈If FrNmPnEraCalcEnabled is TRUE FrNm shall provide the possibility to store external requested PNs on each relevant channel. At initialization

cycle time.

NM message.

to not requested (value 0).⌋ ( )

transmission to the upper layer.

Aggregated" (ERA).

**[SWS\_FrNm\_00434]** ⌈If:

\* a NM-PDU is received

\* FrNmPnEraCalcEnabled is TRUE

information shall be passed to COM).. ⌋ ( )

<span id="page-49-0"></span>**7.8.11.4 Aggregation of external requested PNs**

the values of all PNs shall be set to 0 (not requested). ⌋ ( )

\* PNs are requested within this message (bits set to 1)

50 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

\* and the requested PNs are set to 1 within the [configured PN filter mask] then FrNm shall store the request information (value 1) for these PNs. ⌋ ( )

**[SWS\_FrNm\_00435]** ⌈If FrNmPnEraCalcEnabled is TRUE FrNm shall provide a possibility to monitor on each relevant channel and for each PN if this PN is still

**[SWS\_FrNm\_00436]** ⌈If FrNmPnEraCalcEnabled is TRUE and a PN is requested by message reception (see SWS\_FrNm\_00434) the monitoring for this PN shall be

**Note**: FrNmPnResetTime should be configured to a value greater than FlexRay NM

Rational: If FrNmPnResetTime is configurd to a value smaller than FlexRay NM cycle time and only one ECU requests the PN, the request state toggles in the ERA because request state is rested before the requesting ECU is able to send the next

**[SWS\_FrNm\_00437]** ⌈If FrNmPnEraCalcEnabled is TRUE and a PN is not requested again within FrNmPnResetTime the corresponding stored value for this PN shall be set

**[SWS\_FrNm\_00438]** ⌈If FrNmPnEraCalcEnabled is TRUE and the stored value for a PN changes to requested or back to not requested (see SWS\_FrNm\_00434 and SWS\_FrNm\_00437) FrNm shall inform the upper layers by calling PduR\_FrNmRxIndication() for the configured ERA PDU (i.e. changed ERA

**[SWS\_FrNm\_00461]**⌈ If FrNmPnEiraCalcEnabled is TRUE and FrNmPnEraCalcEnabled is TRUE , the PN status information has to be stored separately for both, the EIRA and

The following sections describe requirements for the scheduling of NM PDUs on the

As mentioned in chapter [7.6,](#page-30-1) the FlexRay NM is configurable to transmit the NM-Vote and NM-Data in different PDUs. Therefore the FlexRay NM offers seven possibilities for the transmission of NM-messages. They are enumerated below and summarized

<span id="page-50-0"></span>ERA information (compare SWS\_FrNm\_00421 and SWS\_FrNm\_00432).⌋()

FlexRay bus – for both dynamic segment and static segment.

**Note**: This means, a separate timer is required to handle one PN on multiple connected physical channels. For example: 48 ERA reset timers are required to handle the requests of a Gateway with 6 physical channels and 8 partial networks. It is not possible to combine the reset timer like EIRA timers, because the external request mustn't be mirrored back to the requesting bus by a Sub-Gateway. Thus it is

required to detect the physical channel that is the source of the request bit.

restarted with respect to the FrNmPnResetTime. ⌋ ( )

externally requested. ⌋ ( )

cycle time.

NM message.

to not requested (value 0).⌋ ( )

**7.9 Schedule details**

in the subsequent table.

information shall be passed to COM). ⌋ ( )

51 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

The NM-Vote has to be realized as separate bit within the PDU.

1. NM-Vote and NM Data transmitted within one PDU in static segment.

FlexRay Segment Static Dynamic

2. NM-Vote and NM-Data transmitted within one PDU in dynamic segment.

3. NM-Vote and NM-Data are transmitted in the static segment in separate PDUs. This alternative is not recommended - Alternative 1 should be used instead. 4. NM-Vote transmitted in static and NM-Data transmitted in dynamic segment.

5. NM-Vote is transmitted in dynamic and NM-Data is transmitted in static segment. This alternative is not recommended - Possibility 2 or 6 should be used instead.

NM-Vote 3 and 4 5 and 6

NM-Data 3 and 5 4,6 and 7

NM-Vote and NM-Data 1 2

Combined NM-Vote and CBV 7 -

Note: If the NM-Vote is transmitted in the static segment of the FlexRay schedule

Although every node can be configured independently to one of the above seven

In addition to the above PDU transmission alternatives FlexRay offers two physical channels where data can be transmitted. Frames can be transmitted on FlexRay Channel A, FlexRay Channel B or on both FlexRay Channels. For the dynamic segment a transmission on both FlexRay channels requires two transmission- and receive-buffers as the FlexRay Protocol does not support shared transmission on FlexRay channel A and B in dynamic slots. In this special case the FlexRay NM can

**[SWS\_FrNm\_00234]** ⌈In the case when a combined NM-Vote and CBV is transmitted in static and dynamic segment (option 7 in [Table 7-5\)](#page-51-1), the FrNm module shall use the combined NM-Vote and CBV in the static part for the evaluation of the

(alternative 1, 3, 4 and 7), the usage of the HW NM-Vector support is possible.

options it is beneficial to choose a "common" transmission alternative.

be configured to support a double transmit and receive (see [7.8.8\)](#page-43-1).

<span id="page-51-1"></span>Table 7-5 Summary of FlexRay PDU schedule alternatives

6. NM-Vote and NM-Data are transmitted in dynamic segment in separate PDUs. 7. NM-Vote and a copy of the CBV are transmitted in the static segment (using the FlexRay NM Vector support) and NM-Data is transmitted in the dynamic segment

(see chapter [7.6.2.3\)](#page-34-0).

PDU Type

NM-Vote. ⌋ ( )

<span id="page-51-0"></span>**7.9.1 FlexRay NM Cycle requirements**

reliable transmission of FlexRay NM-messages.

The presence (or non-presence) of the PDU corresponds to the NM-Vote

52 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

This section defines the schedule specific requirements that are required for a

**[SWS\_FrNm\_00193]** ⌈The FrNm module's integrator shall define the FlexRay NM Voting Cycle (**FrNmVotingCycle** configuration parameter) as the number of cycles

Note: The value of the NM-Voting Cycle is typically determined by the number of cycles needed to transmit the votes of all nodes. For example, if only one slot in the dynamic segment is used, then the 3 nodes transmitting in the dynamic segment would require that the Voting Cycle is set to 4 – see also [SWS\\_FrNm\\_00195,](#page-52-1)

**[SWS\_FrNm\_00194]** ⌈The FrNm module's integrator shall define the FlexRay NM Data Cycle (**FrNmDataCycle** configuration parameter) as the number of cycles needed

Note: The value of the NM-Data Cycle is typically determined by the number of cycles needed to transmit the NM-Data of all nodes using the dynamic segment. For example, if only one slot in the dynamic segment is used and 5 nodes transmit their NM-Data in the dynamic segment, then the NM-Data Cycle is set to 8 – see also

<span id="page-52-1"></span>**[SWS\_FrNm\_00195]** ⌈The FlexRay NM schedule specific cycle configuration

<span id="page-52-2"></span>**[SWS\_FrNm\_00196]** ⌈The FlexRay NM Repetition Cycle (**FrNmRepetitionCycle** configuration parameter) shall be an integer multiple (including 1) of the NM Voting

<span id="page-52-0"></span>is not missed (e.g., due to a transmission error)—See [Figure 10-3](#page-116-1) [\(Seite 117\)](#page-116-1).

value chosen from among the values 1, 2, 4, 8, 16, 32 or 64. ⌋ ( )

parameters **FrNmVotingCycle, FrNmDataCycle** and **FrNmRepetitionCycle** shall have a

Rationale: The restriction of the configuration values to the mentioned values is because FlexRay Cycle Multiplexing is used, which are only defined for these values.

Rationale: To improve the reliability of FlexRay NM, a number of repetitions of the NM Voting Cycle can be used. This will increase the chance that a "keep-awake" vote

There are no scheduling requirements for the FlexRay NM messages. Anyhow, it is highly recommended for frames containing NM information that are sent in the dynamic segment of the FlexRay Schedule to choose the first slots in the dynamic segment and to contain only NM information (NM-Vote and/or NM-Data) for the

needed to transmit—at least once—the NM-Vote of every node. ⌋ ( )

[SWS\\_FrNm\\_00196](#page-52-2) and [Figure 10-3](#page-116-1) [\(Seite 117\)](#page-116-1).

[SWS\\_FrNm\\_00195](#page-52-1) and [Figure 10-4](#page-117-0) [\(Seite 118\)](#page-117-0).

**7.9.2 NM-Message scheduled requirements**

Cycle (**FrNmVotingCycle**). ⌋ ( )

following reasons:

cycles)

to transmit the NM-Data of every node at least once. ⌋ ( )

53 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

 Bandwidth (if no NM-messages are sent then less bandwidth is consumed) Flexibility (different nodes can transmit in the same slot but using different

Predictability (it is guaranteed that the first slot is transmitted in each cycle)

<span id="page-53-0"></span>Determinism (transmission in the first slot always occurs at the same point in

**[SWS\_FrNm\_00035]** ⌈If FrNm\_TxConfirmation is called with result E\_NOT\_OK then

Note: NM-message transmissions are expected to be sent whenever the API

Note: The phrase "NM cluster" must not be confused with the meaning of "FlexRay channel". The former is a logical unit, where the second is a physical bus interfaces line. FlexRay offers two channels per Communication controller, which are NOT

**[SWS\_FrNm\_00021]** ⌈The following errors shall be detectable by the FlexRay NM

Development FRNM\_E\_UNINIT 01h

Development FRNM\_E\_INVALID\_CHANNEL 02h

Development FRNM\_E\_PARAM\_POINTER 03h

Development FRNM\_E\_PDU\_ID\_INVALID 04h

Development FRNM\_E\_INIT\_FAILED 05h

*Type or error Relevance Related error code Value*

time in reference to the communication cycle start).

FrNm shall call the function Nm\_TxTimeoutException. ⌋ (SRS\_Nm\_00053,

<span id="page-53-1"></span>independent, and can therefore not be seen as independent "NM clusters".

depending on its build version (development/production mode).

**7.10Transmission Error Handling**

SRS\_Nm\_00137)

FrIf\_Transmit() is called

<span id="page-53-2"></span>**7.11Error classification**

**7.11.1 Development Errors**

API service used without module

API service called with invalid channel handle

API service called with Invalid pointer

API service called with invalid PDU ID as input

FrNm initialization has failed, e.g.

configuration set

⌋ (SRS\_BSW\_00337, SRS\_BSW\_00331)

initialization

parameter

selected

doesn't exist

54 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

<span id="page-54-0"></span>**7.11.2 Runtime Errors**

**7.11.3 Transient Faults**

**7.11.4 Production Errors**

**7.12Error detection**

applicable. ⌋ (SRS\_BSW\_00369)

applicable. ⌋ (SRS\_BSW\_00369)

**7.13Error notification**

**7.14Version check**

<span id="page-54-6"></span>Note: Currently no production errors are defined.

<span id="page-54-5"></span>E\_NOT\_OK. ⌋ ( )

values.

<span id="page-54-1"></span>< There are no runtime errors.>

<span id="page-54-2"></span>< There are no transient faults.>

<span id="page-54-3"></span>< There are no production errors.>

**7.11.5 Extended Production Errors**

<span id="page-54-4"></span>< There are no extended production errors.>

55 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

Note: The NM-cluster handle is invalid if it is different from the allowed configured

**[SWS\_FrNm\_00056]** ⌈Development errors shall not be returned by API functions. In case of a development error the corresponding API function shall return **E\_NOT\_OK**, if

**[SWS\_FrNm\_00057]** ⌈Production errors shall not be returned by API functions. In case of a production error the corresponding API function shall return **E\_NOT\_OK**, when

**[SWS\_FrNm\_00051]** ⌈If DET is enabled and the FlexRay NM API service is called

FRNM\_E\_INVALID\_CHANNEL error to the Default Error Tracer and it shall return

For details refer to the chapter 7.4 "Error notification" in *SWS\_BSWGeneral.*

with an invalid handle, then the corresponding function shall report

<span id="page-55-0"></span>**7.15Send ActiveWakeupBit in CBV**

ECU leaves the "Network Mode".

ActiveWakeupBit in the CBV⌋ ().

ActiveWakeupBit in the CBV.⌋ ()

To identify the ECU that awakes the Network, the FrNm shall send an information with every NM message whehter the ECU is responsible for the communication start or has been woken up by the communication. This information is pending until the

**[SWS\_FrNm\_00297]** ⌈ If the FrNm performs a state change from Synchronize Mode to Network Mode and the previous state change from state Bus Sleep Mode to Synchronize was caused by a call of FrNm\_NetworkRequest() (due to an active wakeup) and FrNmActiveWakeupBitEnabled is TRUE, the FrNm shall set the

**[SWS\_FrNm\_00298]** ⌈ If the FrNm module leaves the Network Mode and FrNmActiveWakeupBitEnabled is TRUE, the FrNm module shall clear the

56 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

FlexRay NM API consists of services that are FlexRay specific and can be called as

**[SWS\_FrNm\_00034]** ⌈Each service other than **FrNm\_Init** refers to one NM cluster

Note: The phrase "NM cluster" must not be confused with the meaning of "FlexRay channel". The former is a logical unit, where the second is a physical bus interface line. FlexRay offers two channels per Communication controller and these FlexRay channels are NOT independent, and can therefore should not confused with an

The following figure gives an overview of the available API services and interfaces:

*<BusNm>*

Nm\_Cbk

«optional»

«interface» FrNm\_FrSm

+ FrNm\_StartupError(NetworkHandleType)

API Specification (Overview)

«function»

In this chapter all types included from the following modules are listed:

*Module Header File Imported Type*

ComStack\_Types ComStack\_Types.h NetworkHandleType

«realize» «realize» «realize»

FrNm\_Init

«realize»

«module» FrNm

<span id="page-56-0"></span>**8 API specification**

independent "NM cluster".

only. ⌋ (SRS\_Nm\_00045, SRS\_Nm\_00154)

«interface» FrNm\_MainFunction\_<FrNmChannel.ShortName>

«realize»

+ FrNm\_CheckRemoteSleepIndication(Std\_ReturnType, NetworkHandleType, boolean\*\*) + FrNm\_DisableCommunication(Std\_ReturnType, NetworkHandleType) + FrNm\_EnableCommunication(Std\_ReturnType, NetworkHandleType) + FrNm\_GetLocalNodeIdentifier(Std\_ReturnType, NetworkHandleType, uint8\*\*) + FrNm\_GetNodeIdentifier(Std\_ReturnType, NetworkHandleType, uint8\*\*) + FrNm\_GetPduData(Std\_ReturnType, NetworkHandleType, uint8\*\*)

+ FrNm\_GetState(Std\_ReturnType, NetworkHandleType, Nm\_StateType\*\*, Nm\_ModeType\*\*)

«interface» <UL\_TransmissionTimeoutException>

+ FrNm\_GetUserData(Std\_ReturnType, NetworkHandleType, uint8\*\*)

+ FrNm\_GetVersionInfo(Std\_VersionInfoType\*\*) + FrNm\_NetworkRelease(Std\_ReturnType, NetworkHandleType) + FrNm\_NetworkRequest(Std\_ReturnType, NetworkHandleType) + FrNm\_RepeatMessageRequest(Std\_ReturnType, NetworkHandleType) + FrNm\_RequestBusSynchronization(Std\_ReturnType, NetworkHandleType) + FrNm\_SetSleepReadyBit(Std\_ReturnType, NetworkHandleType, boolean) + FrNm\_SetUserData(Std\_ReturnType, NetworkHandleType, const uint8\*)

+ FrNm\_MainFunction\_<FrNmChannel.ShortName>()

+ <Nm\_NetworkStartIndication>(NetworkHandleType) + <Nm\_PduRxIndication>(NetworkHandleType) + <UL\_RemoteSleepCancellation>(NetworkHandleType) + <UL\_RemoteSleepIndication>(NetworkHandleType) + <UL\_TransmissionTimeoutException>(NetworkHandleType)

<span id="page-56-1"></span>**8.1 Imported types**

**[SWS\_FrNm\_00235]**⌈

required.

«function»

«scheduled\_function»

«callback»

57 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

AUTOSAR CP R19-11

FrIf\_DisableTransceiverBranch

«realize»

«generic\_interface» TxConfirmation

«generic\_interface» RxIndication

FrNm\_PassiveStartUp

«realize»

«realize»

«use»

«generic\_interface» TriggerTransmit

Nm\_CarWakeUpIndication

«optional»

«generic\_interface» Transmit

«realize»

ComStack\_Types.h PduIdType

ComStack\_Types.h PduInfoType

Nm

Std

<span id="page-57-0"></span>⌋()

⌋()

<span id="page-57-1"></span>**8.2 Type Definitions** 

**8.2.2.1 FrNm\_ConfigType** 

**[SWS\_FrNm\_00454]**⌈

**8.2.1 Generic NM Type Definitions**

**8.2.2 FlexRay NM specific Type Definitions**

*Name* FrNm\_ConfigType

*Description* Contains configuration parameters.

For **FrNm\_ConfigType** see chapter [10.4](#page-99-0) [Seite 100.](#page-99-0)

*Kind* Structure

*Available via* FrNm.h

ComStack\_Types.h PduLengthType

NmStack\_types.h Nm\_ModeType

NmStack\_types.h Nm\_StateType

Std\_Types.h Std\_ReturnType

The FlexRay NM will use the type definitions as specified in [Specification of Generic](#page-13-8) 

<span id="page-57-2"></span>[Network Management Interface](#page-13-8) [\(\[8\]\)](#page-13-8) in chapter 8.2 Type definitions.

Std\_Types.h Std\_VersionInfoType

58 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

<span id="page-58-0"></span>**8.3 Function definitions**

*Service Name* FrNm\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* FrNm.h

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

void FrNm\_Init (

*Parameters (in)* nmConfigPtr Pointer to the selected configuration set.

*Description* Initializes the FlexRay NM and its internal state machine.

**[SWS\_FrNm\_00028]** ⌈The function **FrNm\_Init** shall initialize the FrNm module. ⌋

**[SWS\_FrNm\_00030]** ⌈The function **FrNm\_Init** shall deactivate the periodic transmission of NM-Vote and NM-Data after the initialization of the FrNm module

**[SWS\_FrNm\_00042]** ⌈After the initialization of the FrNm module, the function **FrNm\_Init** shall set the Reserved Bytes in the NM-Data and NM-Vote PDU to 0. ⌋ (

**[SWS\_FrNm\_00045]** ⌈Within the initialization of the FrNm module the function

Note: Please note that in case FrNmComUserDataSupport is enabled the initial values are for fail-safe only. They are overwritten before first transmission of NM

)

(see [SWS\\_FrNm\\_00100,](#page-22-2) [SWS\\_FrNm\\_00137\)](#page-25-2). ⌋ ( )

**FrNm\_Init** shall set the User Data bytes to FFh. ⌋ ( )

message by values retrieved from Com

const FrNm\_ConfigType\* nmConfigPtr

<span id="page-58-1"></span>**8.3.1 FrNm\_Init**

*Syntax*

⌋()

)

(SRS\_BSW\_00101)

**[SWS\_FrNm\_00236]**⌈

59 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

E\_NOT\_OK: Start of network management has failed

<span id="page-59-0"></span>**8.3.2 FrNm\_PassiveStartUp**

*Service Name* FrNm\_PassiveStartUp

)

Std\_ReturnType FrNm\_PassiveStartUp ( NetworkHandleType NetworkHandle

*Return value* Std\_ReturnType E\_OK: No error

⌋() **[SWS\_FrNm\_00258]** ⌈The function FrNm\_PassiveStartUp shall initiate the

<span id="page-59-2"></span>**[SWS\_FrNm\_00138]** ⌈The function FrNm\_PassiveStartUp shall trigger the transition from Bus-Sleep Mode to the Network Mode in Repeat Message State (via the

**[SWS\_FrNm\_00260]** ⌈ If the current state is not Bus-Sleep Mode, the function FrNm\_PassiveStartUp shall have no effect on the operation mode of the FrNm

<span id="page-59-1"></span>module and shall return E\_NOT\_OK (see [SWS\\_FrNm\\_00138\)](#page-59-2). ⌋ ( )

Std\_ReturnType FrNm\_NetworkRequest ( NetworkHandleType NetworkHandle

*Parameters (in)* NetworkHandle Identification of the NM-channel

*Description* Initiates the Passive Startup of the FlexRay NM.

**[SWS\_FrNm\_00237]**⌈

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Parameters (out)* None

*Available via* FrNm.h

Synchronize State). ⌋ ( )

**8.3.3 FrNm\_NetworkRequest**

*Service Name* FrNm\_NetworkRequest

)

**[SWS\_FrNm\_00238]**⌈

*Syntax*

*Service ID [hex]* 0x02

Passive Startup of the FlexRay NM. ⌋ ( )

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Syntax*

60 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

E\_NOT\_OK: Requesting of bus communication has failed

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*(in)* NetworkHandle Identification of the NM-channel

*Return value* Std\_ReturnType E\_OK: No error

*Description* This function requests the network because the ECU needs to communicate on

**[SWS\_FrNm\_00261]** ⌈The function FrNm\_NetworkRequest shall be only available if the configuration parameter FRNM\_PASSIVE\_MODE\_ENABLED is set to OFF. ⌋ ( )

the bus. Network state shall be changed to 'requested'.

Std\_ReturnType FrNm\_NetworkRelease ( NetworkHandleType NetworkHandle

*(in)* NetworkHandle Identification of the NM-channel

*Parameters* 

*Parameters* 

*Parameters* 

⌋()

*Syntax*

*Service ID [hex]* 0x03

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*(inout)* None

*(out)* None

*Available via* FrNm.h

<span id="page-60-0"></span>**8.3.4 FrNm\_NetworkRelease** 

*Service Name* FrNm\_NetworkRelease

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

**[SWS\_FrNm\_00239]**⌈

61 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

*Return value* Std\_ReturnType E\_OK: No error

E\_NOT\_OK: Releasing of bus communication has failed

*Description* This function releases the network because the ECU doesn't have to communicate

**[SWS\_FrNm\_00262]** ⌈The function FrNm\_NetworkRelease shall be only available if the configuration parameter FRNM\_PASSIVE\_MODE\_ENABLED is set to OFF. ⌋ ( )

on the bus. Network state shall be changed to 'released'.

Std\_ReturnType FrNm\_SetUserData ( NetworkHandleType NetworkHandle,

NetworkHandle Identification of the NM-channel

*Return value* Std\_ReturnType E\_OK: No error

⌋() **[SWS\_FrNm\_00043]** ⌈If user data handling is enabled for the FrNm module, then

**[SWS\_FrNm\_00263]** ⌈The function FrNm\_SetUserData shall be only available if the configuration parameter FrNmUserDataEnabled is set as ON (see

*Description* This function sets user data for NM-Data transmitted next on the bus.

the function **FrNm\_SetUserData** shall set the user data. ⌋ (SRS\_Nm\_02503)

nmUserDataPtr User data for the next transmitted NM message

E\_NOT\_OK: Setting of user data has failed

const uint8\* nmUserDataPtr

*Available via* FrNm.h

<span id="page-61-0"></span>**8.3.5 FrNm\_SetUserData**

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Parameters (out)* None

*Available via* FrNm.h

[SWS\\_FrNm\\_00077\)](#page-41-1). ⌋ ( )

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service Name* FrNm\_SetUserData

)

**[SWS\_FrNm\_00240]**⌈

⌋()

*Syntax*

*Parameters (in)*

62 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

Pointer to the location where the user data from the last

E\_OK: No error

successfully received NM message shall be copied.

E\_NOT\_OK: Getting of user data has failed

*Description* This function gets user data from the last successfully received NM message.

⌋() **[SWS\_FrNm\_00044]** ⌈If user data handling is enabled for the FrNm module, then the function **FrNm\_GetUserData** shall provide the user data from the last received NM-

**[SWS\_FrNm\_00264]** ⌈The function FrNm\_GetUserData shall be only available if the configuration parameter FrNmUserDataEnabled is set as ON (see

<span id="page-62-0"></span>**8.3.6 FrNm\_GetUserData**

*Service Name* FrNm\_GetUserData

)

nmUserData

Ptr

Type

*Return value* Std\_Return-

*Available via* FrNm.h

Data PDU. ⌋ (SRS\_Nm\_02504)

<span id="page-62-1"></span>[SWS\\_FrNm\\_00077\)](#page-41-1). ⌋ ( )

**8.3.7 FrNm\_GetPduData**

*Service Name* FrNm\_GetPduData

)

**[SWS\_FrNm\_00242]**⌈

*Syntax*

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* Network

*(inout)* None

Std\_ReturnType FrNm\_GetUserData ( NetworkHandleType NetworkHandle,

Handle Identification of the NM-channel

uint8\* nmUserDataPtr

**[SWS\_FrNm\_00241]**⌈

*Syntax*

*Service ID [hex]* 0x07

*Parameters* 

*Parameters* 

*(out)*

63 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

Std\_ReturnType FrNm\_GetPduData ( NetworkHandleType NetworkHandle,

uint8\* nmPduData

E\_OK: No error E\_NOT\_OK: Getting of NM PDU Data has failed or is not

*Service ID [hex]* 0x08

*Sync/Async* Synchronous

Handle Identification of the NM-channel

configured for this network handle.

Std\_ReturnType FrNm\_RepeatMessageRequest (

NetworkHandleType NetworkHandle

Handle Identification of the NM-channel

*(out)* nmPduData Pointer where NM PDU shall be copied to.

*Reentrancy* Reentrant

*Parameters (in)* Network

*(inout)* None

*Return value* Std\_Return-

*Available via* FrNm.h

**[SWS\_FrNm\_00243]**⌈

*Description* Gets PDU data.

Type

**8.3.8 FrNm\_RepeatMessageRequest**

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Parameters (in)* Network

*(inout)* None

*(out)* None

*Return value* Std\_Return-

Type

*Service Name* FrNm\_RepeatMessageRequest

*Parameters* 

*Parameters* 

<span id="page-63-0"></span>⌋()

*Syntax*

*Service ID [hex]* 0x09

*Parameters* 

*Parameters* 

64 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

is not configured for this network handle.

E\_OK: No error E\_NOT\_OK: Setting of Repeat Message Request Bit has failed or

*Description* This function causes a Repeat Message Request to be transmitted next on the

⌋() **[SWS\_FrNm\_00172]** ⌈The function **FrNm\_RepeatMessageRequest** shall request node detection on the FlexRay Bus NM nodes if **FrNmNodeDetectionEnabled** is set to

**[SWS\_FrNm\_00226]** ⌈If the FlexRay NM module's environment is calling the function FrNm\_RepeatMessageRequest in "Bus Sleep Mode" or "Synchronize" no

<span id="page-64-0"></span>functionality shall be executed and E\_NOT\_OK shall be returned. ⌋ ( )

Std\_ReturnType FrNm\_GetNodeIdentifier ( NetworkHandleType NetworkHandle,

Handle Identification of the NM-channel

bus.

**8.3.9 FrNm\_GetNodeIdentifier**

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Return value* Std\_-

*Available via* FrNm.h

*Service Name* FrNm\_GetNodeIdentifier

Network

nmNodeId

ReturnType

message.

Ptr

uint8\* nmNodeIdPtr

**[SWS\_FrNm\_00244]**⌈

*Available via* FrNm.h

TRUE. ⌋ ( )

*Syntax*

*Service ID [hex]* 0x0a

*Parameters* 

*Parameters* 

*Parameters* 

*(in)*

*(out)*

65 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

⌋() **[SWS\_FrNm\_00047]** ⌈The function **FrNm\_GetNodeIdentifier** shall provide the

*Description* This function gets the node identifier from the last successfully received NM-

Pointer to the location where the node identifier from the last

E\_OK: No error E\_NOT\_OK: Getting of the node identifier out of the last received NM-message has failed or is not configured for this network handle.

successfully received NM-message shall be copied.

Pointer the location where the node identifier of the local node shall

E\_OK: No error E\_NOT\_OK: Getting of the node identifier of the local node has

failed or is not configured for this network handle.

node identifier from the most recently received NM-message if

Std\_ReturnType FrNm\_GetLocalNodeIdentifier (

<span id="page-65-0"></span>**FrNmSourceNodeIdentifierEnabled** is set to TRUE. ⌋ (SRS\_Nm\_02506)

NetworkHandleType NetworkHandle,

Handle Identification of the NM-channel

be copied.

<span id="page-65-1"></span>**FrNmSourceNodeIdentifierEnabled** is set to TRUE. ⌋ ( )

**8.3.11 FrNm\_RequestBusSynchronization** 

*Service Name* FrNm\_RequestBusSynchronization

*Description* This function gets the node identifier configured for the local node.

**8.3.10 FrNm\_GetLocalNodeIdentifier**

*Service Name* FrNm\_GetLocalNodeIdentifier

nmNodeId

Ptr

Type

*Return value* Std\_Return-

*Available via* FrNm.h

**[SWS\_FrNm\_00246]**⌈

*Service ID* 0xc0

)

*Syntax*

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* Network

*(inout)* None

uint8\* nmNodeIdPtr

**[SWS\_FrNm\_00245]**⌈

*Syntax*

*Service ID [hex]* 0x0b

*Parameters* 

*Parameters* 

*(out)*

66 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

Std\_ReturnType FrNm\_RequestBusSynchronization (

NetworkHandleType NetworkHandle

⌋() **[SWS\_FrNm\_00046]** ⌈The function **FrNm\_GetLocalNodeIdentifier** shall provide the node identifier configured for the local host node (FrNmNodeId) if

*[hex]*

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* FrNm.h

Gateways) this function shall remain available.

**8.3.12 FrNm\_CheckRemoteSleepIndication** 

*Service Name* FrNm\_CheckRemoteSleepIndication

)

functionality. ⌋ ( )

<span id="page-66-0"></span>ON. ⌋ ( )

*Syntax*

**[SWS\_FrNm\_00247]**⌈

*Service ID [hex]* 0x0d

*Sync/Async* Synchronous

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*(in)* NetworkHandle Identification of the NM-Cluster

*Return value* Std\_ReturnType E\_OK: No error

*Description* This function has no functionality - the service is provided only to be compatible to future extensions and to be compatible to the CAN-NM interface.

⌋() **[SWS\_FrNm\_00174]** ⌈The FrNm module shall support the function **FrNm\_RequestBusSynchronization** by returning **E\_OK** without executing any

Rationale: As the FlexRay Bus is a synchronous bus, the FrNm cannot influence the bus synchronization. This functionality is handled by the FlexRay Controller and FlexRay Driver. Since this function might be used in future extensions (e.g.,

**[SWS\_FrNm\_00269]** ⌈The function FrNm\_RequestBusSynchronization shall be only available if the configuration parameter FrNmBusSynchronizationEnabled is set as

E\_NOT\_OK: Function failed

67 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

Std\_ReturnType FrNm\_CheckRemoteSleepIndication (

 NetworkHandleType NetworkHandle, boolean\* nmRemoteSleepIndPtr

Pointer to the location where the check result of remote sleep

E\_OK: No error E\_NOT\_OK: Checking of remote sleep indication bits has

indication shall be copied.

⌋() **[SWS\_FrNm\_00270]** ⌈The FrNm module and the NmIf module shall be initialized correctly before the FrNm module's environment is calling the function

**[SWS\_FrNm\_00185]** ⌈The FlexRay NM function **FrNm\_CheckRemoteSleepIndication**  shall provide the information about current status of Remote Sleep Indication (i.e., whether a Remote Sleep Indication has already been detected or not). ⌋

**[SWS\_FrNm\_00271]** ⌈The function FrNm\_CheckRemoteSleepIndication shall be only available if the configuration parameter FrNmRemoteSleepIndicationEnabled is

> Std\_ReturnType FrNm\_GetState ( NetworkHandleType NetworkHandle,

 Nm\_StateType\* nmStatePtr, Nm\_ModeType\* nmModePtr

*Reentrancy* Reentrant (but not for the same NM-Channel)

nmRemoteSleep

IndPtr

FrNm\_CheckRemoteSleepIndication. ⌋ ( )

*Return value* Std\_ReturnType

*Available via* FrNm.h

(SRS\_Nm\_02509)

<span id="page-67-0"></span>set as ON. ⌋ ( )

*Syntax*

**8.3.13 FrNm\_GetState** 

**[SWS\_FrNm\_00248]**⌈

*Service ID [hex]* 0x0e

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* Network

*Service Name* FrNm\_GetState

)

*Parameters* 

*Parameters* 

*(out)*

*(inout)* None

*Parameters (in)* NetworkHandle Identification of the NM-channel

failed

*Description* This function checks if remote sleep indication has taken place or not.

68 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

Handle Identification of the NM-channel

nmStatePtr Pointer to the location where the state of the network

nmModePtr Pointer to the location where the mode of the network

E\_NOT\_OK: Getting of NM state has failed

E\_OK: No error

Pointer to the location where the version information of this module

management shall be copied.

management shall be copied.

⌋() **[SWS\_FrNm\_00104]** ⌈The function **FrNm\_GetState** shall provide consistent information about the current state and the current mode of the NM state machine. ⌋

Note: Consistency between the provided values and the current values of the state

*Description* This function returns the state and the mode of the network management.

*Parameters* 

*Parameters* 

*(out)*

*(inout)* None

*Return value* Std\_Return-

*Available via* FrNm.h

<span id="page-68-0"></span>and mode should be ensured.

**8.3.14 FrNm\_GetVersionInfo**

*Service Name* FrNm\_GetVersionInfo

)

void FrNm\_GetVersionInfo (

Std\_VersionInfoType\* NmVerInfoPtr

shall be copied.

**[SWS\_FrNm\_00249]**⌈

*Service ID [hex]* 0x0f

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*(inout)* None

*Return value* None

*Available via* FrNm.h

*Parameters (out)* NmVerInfo

Ptr

*Description* Returns the version information.

*Parameters* 

*Syntax*

(SRS\_Nm\_00050)

Type

69 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

<span id="page-69-0"></span>⌋()

*Syntax*

*Parameters* 

*Parameters* 

<span id="page-69-1"></span>⌋()

*Syntax*

**8.3.15 FrNm\_StartupError**

*Service Name* FrNm\_StartupError

)

void FrNm\_StartupError (

NetworkHandleType NetworkHandle

*Parameters (in)* NetworkHandle Identification of the NM-channel

could not be achieved.

**[SWS\_FrNm\_00393]**⌈

*Service ID [hex]* 0x10

*(inout)* None

*(out)* None

*Return value* None

*Available via* FrNm.h

**8.3.16 FrNm\_Transmit**

**[SWS\_FrNm\_00359]**⌈

*Service ID [hex]* 0x49

*Sync/Async* Synchronous

*Service Name* FrNm\_Transmit

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

70 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

Std\_ReturnType FrNm\_Transmit (

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

PduIdType TxPduId,

*Description* This function is called by the FrSM when synchronization of the FlexRay cluster

E\_OK: Transmit request has been accepted. E\_NOT\_OK: Transmit request has not been accepted.

E\_OK: No error E\_NOT\_OK: Enabling of NM PDU transmission ability has

TxPduId Identifier of the PDU to be transmitted

Note: The FlexRay NM shall realize a Transmit function only if the node is configured as an active node, i.e., only if FRNM\_PASSIVE\_MODE\_ENABLED (configuration

Std\_ReturnType FrNm\_EnableCommunication (

NetworkHandleType nmChannelHandle

Data.

PduInfoPtr Length of and pointer to the PDU data and pointer to Meta

*Parameters (in)*

*Parameters* 

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* FrNm.h

<span id="page-70-0"></span>parameter) is set as OFF

**[SWS\_FrNm\_00387]**⌈

*Service ID [hex]* 0x05

*(inout)* None

*Parameters (out)* None

*Return value* Std\_ReturnType

*Sync/Async* Asynchronous

*Syntax*

*Parameters* 

**8.3.17 FrNm\_EnableCommunication**

)

*Service Name* FrNm\_EnableCommunication

*Reentrancy* Reentrant (but not for the same NM-channel)

Control (28hex) service

*Parameters (in)* nmChannelHandle Identification of the NM-channel

⌋(SRS\_Nm\_02524)

Type

*Description* Requests transmission of a PDU.

71 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

*Description* Enable the NM PDU transmission ability due to a ISO14229 Communication

failed

E\_OK: No error E\_NOT\_OK: Disabling of NM PDU transmission ability has

**[SWS\_FrNm\_00388]** ⌈The service FrNm\_EnableCommunication shall return

**[SWS\_FrNm\_00389]** ⌈If the module operates in passive mode (FRNM\_PASSIVE\_MODE\_ENABLED), then the service FrNm\_EnableCommunication shall have no effects and directly return E\_NOT\_OK. ⌋

Std\_ReturnType FrNm\_DisableCommunication (

NetworkHandleType nmChannelHandle

failed

E\_NOT\_OK, if the current mode is not Network Mode. ⌋ ( )

**8.3.18 FrNm\_DisableCommunication**

)

*Service Name* FrNm\_DisableCommunication

*Reentrancy* Reentrant (but not for the same NM-channel)

Control (28hex) service

E\_NOT\_OK if the current mode is not Network Mode. ⌋ ( )

*Parameters (in)* nmChannelHandle Identification of the NM-channel

**[SWS\_FrNm\_00390]**⌈

*Service ID [hex]* 0x0c

*(inout)* None

*Parameters (out)* None

*Available via* FrNm.h

*Return value* Std\_ReturnType

*Sync/Async* Asynchronous

*Available via* FrNm.h

⌋()

<span id="page-71-0"></span>( )

*Syntax*

*Parameters* 

⌋()

72 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

**[SWS\_FrNm\_00391]** ⌈The service FrNm\_DisableCommunication shall return

*Description* Disable the NM PDU transmission ability due to a ISO14229 Communication

E\_OK: No error E\_NOT\_OK: Writing of remote sleep indication bit has

**[SWS\_FrNm\_00392]** ⌈If the module operates in passive mode (FRNM\_PASSIVE\_MODE\_ENABLED), then the service FrNm\_DisableCommunication shall have no effect and directly return E\_NOT\_OK. ⌋ (

> Std\_ReturnType FrNm\_SetSleepReadyBit ( NetworkHandleType nmChannelHandle,

Handle Identification of the NM-channel

failed

*Description* Set the NM Coordinator Sleep Ready bit in the Control Bit Vector

nmSleepReadyBit Value written to ReadySleep Bit in CBV

boolean nmSleepReadyBit

<span id="page-72-0"></span>)

*Syntax*

**8.3.19 FrNm\_SetSleepReadyBit**

*Service Name* FrNm\_SetSleepReadyBit

)

nmChannel

**[SWS\_FrNm\_91001]**⌈

*Service ID [hex]* 0x12

*(inout)* None

*Parameters (out)* None

*Available via* FrNm.h

*Return value* Std\_ReturnType

<span id="page-72-2"></span>**8.4 Call-back notifications**

*Service Name* FrNm\_RxIndication

**8.4.1 FrNm\_RxIndication**

**[SWS\_FrNm\_00251]**⌈

*Parameters (in)*

*Parameters* 

<span id="page-72-1"></span>⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

73 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

Contains the length (SduLength) of the received PDU, a pointer to a buffer (SduDataPtr) containing the PDU, and the MetaData related to this

*Syntax*

*Service ID [hex]* 0x42

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* FrNm\_FrIf.h

FrNm\_RxIndication. ⌋ ( )

<span id="page-73-0"></span>in an interrupt context.

**[SWS\_FrNm\_00252]**⌈

*Service* 

*Syntax*

**8.4.2 FrNm\_TriggerTransmit**

*Name* FrNm\_TriggerTransmit

PduIdType TxPduId,

*(in)*

⌋()

)

RxPdu

Pdu InfoPtr

*Sync/Async* Synchronous

void FrNm\_RxIndication ( PduIdType RxPduId,

Id ID of the received PDU.

PDU.

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

74 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

Std\_ReturnType FrNm\_TriggerTransmit (

*Description* Indication of a received PDU from a lower layer communication interface module.

**[SWS\_FrNm\_00013]** ⌈The function **FrNm\_RxIndication** shall handle the data from an NM-message—this means that the function shall copy the received FlexRay NM PDU

**[SWS\_FrNm\_00276]** ⌈The FrIf module and the FrNm module must be initialized correctly before the FrNm module's environment calls the function

The function FrNm\_RxIndication might be called by the FrNm module's environment

and store it locally associated with the received FlexRay NM PDU ID. ⌋ ( )

Contains a pointer to a buffer (SduDataPtr) to where the SDU data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU data in SduLength.

E\_OK: SDU has been copied and SduLength indicates the number of copied bytes. E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be

used since it may contain a NULL pointer or point to invalid data.

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_

PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*(in)* TxPduId ID of the SDU that is requested to be transmitted.

NOT\_OK without changing PduInfoPtr.

within the call of FrNm\_TriggerTransmit.⌋ ( )

FrNm\_TriggerTransmit. ⌋ ( )

)

*Sync/Async* Synchronous

*(inout)* PduInfoPtr

*Available via* FrNm\_FrIf.h

Std\_- Return-Type

*(out)* None

*Service ID [hex]* 0x41

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

⌋()

FrIf. ⌋ ( )

context.

75 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

**[SWS\_FrNm\_00394]** ⌈If FrNmComUserDataEnabled is set to TRUE FrNm shall call PduR\_FrNmTriggerTransmit within the function FrNm\_TriggerTransmit called by the

**[SWS\_FrNm\_00280]** ⌈If FrNmComUserDataEnabled is enabled the FrNm shall collect the NM User Data from the referenced NM I-PDU by calling PduR\_FrNmTriggerTransmit and combine the user data with the further NM bytes

**[SWS\_FrNm\_00277]** ⌈The FrIf module and the FrNm module shall be initialized correctly before the FrNm module's environment calls the function

The function FrNm\_TriggerTransmit might be called by the FrIf in an interrupt

<span id="page-75-0"></span>**8.4.3 FrNm\_TxConfirmation**

*Service Name* FrNm\_TxConfirmation

)

void FrNm\_TxConfirmation (

PDU failed.

PDU, or the failure to transmit a PDU.

<span id="page-75-2"></span>**8.5.1 FrNm\_MainFunction\_< FrNmChannel.ShortName >** 

*Service Name* FrNm\_MainFunction\_<FrNmChannel.ShortName>

 void )

*Description* Main function of FlexRay NM.

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

TxPduId ID of the PDU that has been transmitted.

*Description* The lower layer communication interface module confirms the transmission of a

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

 PduIdType TxPduId, Std\_ReturnType result

**[SWS\_FrNm\_00460]**⌈

*Service ID [hex]* 0x40

*Parameters (in)*

*Parameters* 

*Parameters* 

<span id="page-75-1"></span>⌋()

*Syntax*

*(inout)* None

*(out)* None

*Return value* None

*Available via* FrNm\_FrIf.h

**8.5 Scheduled functions**

**[SWS\_FrNm\_00255]**⌈

*Service ID [hex]* 0xf0

*Sync/Async* Synchronous

*Syntax*

76 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

void FrNm\_MainFunction\_<FrNmChannel.ShortName> (

This cyclically executed API service of the FlexRay Network Management serves the purposes of maintenance of the FrNm State Machine (see [7.4\)](#page-29-1). Please refer to

This API service of the FlexRay Network Management is called cyclically from a task

Since the duration of a FlexRay Cycle may be different for two different Clusters, the calling period of this API service shall be configurable independently for each Cluster

**[SWS\_FrNm\_00283]** ⌈There shall be one dedicated FlexRay NM Main Function for

FrNm\_MainFunction\_<FrNmChannel.ShortName>() where <FrNmChannel.ShortName> is the Short Name of the corresponding FlexRay NM

**[SWS\_FrNm\_00449]** ⌈ It shall be possible to perform an independent processing of transmission- and reception-handling inside the main function according to

**FrNm\_MainFunction\_<FrNmChannel.ShortName>** shall be 0xf0 + NetworkHandle.

In this chapter all interfaces required from other modules are listed.

*Available via* SchM\_FrNm.h

body provided by the BSW Scheduler.

each NM cluster. The API names are therefore:

SRS\_BSW\_00432 [4]⌋ ( SRS\_BSW\_00432).

**[SWS\_FrNm\_00344]** ⌈The Service ID of

**8.6 Expected interfaces**

at system configuration time.

⌋(SRS\_BSW\_00432)

chapter [7.2](#page-24-0)

channel. ⌋ ( )

<span id="page-76-0"></span>⌋ ( )

77 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

Det\_ReportError

Nm\_Cbk

Nm\_RemoteSleepIndication

«generic\_interface» TriggerTransmit

«generic\_interface» TxConfirmation

Nm\_CarWakeUpIndication

Nm\_CoordReadyToSleepIndication

Nm\_CoordReadyToSleepCancellation

Nm\_StateChangeNotification

Nm\_RemoteSleepCancellation

Nm\_SynchronizationPoint

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«mandatory»

«mandatory»

«realize»

«mandatory»

«optional»

«optional»

«mandatory»

«optional»

«mandatory»

Nm\_BusSleepMode

Nm\_PduRxIndication

Nm\_NetworkMode

FrIf\_GetGlobalTime

FrIf\_GetNmVector

«generic\_interface» Transmit

+FrIf

«module» FrNm

78 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

Wraps the FlexRay Driver API function Fr\_GetGlobalTime(). Important Note: FrIf\_GetGlobalTime may be called within an

This chapter defines all interfaces which are required to fulfill the core functionality of

exclusive area.

Sleep Mode.

Network Mode.

failed.

*File Description*

Det\_ReportError Det.h Service to report development errors.

CWU request.

FrIf\_GetNmVector FrIf.h Derives the FlexRay NM Vector.

Nm\_BusSleepMode Nm.h Notification that the network management has entered Bus-

Nm\_NetworkMode Nm.h Notification that the network management has entered

Mode Nm.h Notification that the network management has entered Synchronize Mode.

Exception Nm.h Service to indicate that an attempt to send an NM message

Note: The Generic NM Interface is currently seen as thin adaptation layer (e.g.

This chapter defines all interfaces which are required to fulfill an optional functionality

<span id="page-78-1"></span>implemented as c-macros) which will be used to interface to the ComM. See [\[8\].](#page-13-8)

*File Description*

FrIf\_Transmit FrIf.h Requests transmission of a PDU.

<span id="page-78-0"></span>**8.6.1 Mandatory Interfaces**

*API Function Header* 

FrIf\_GetGlobalTime FrIf.h

Nm\_Synchronize-

Nm\_TxTimeout-

of the module.

Nm\_CarWakeUp-

Nm\_CoordReady-

ToSleep-Cancellation

**[SWS\_FrNm\_00257]**⌈

*API Function Header* 

**8.6.2 Optional Interfaces**

⌋()

**[SWS\_FrNm\_00256]**⌈

the module.

79 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

Nm\_CoordReady- Nm.h Sets an indication, when the NM Coordinator Sleep Ready bit in the

Indication Nm.h This function is called by a <Bus>Nm to indicate reception of a

the Control Bit Vector is set back to 0.

Nm.h Cancels an indication, when the NM Coordinator Sleep Ready bit in

Notification that a NM-message has been received in the Bus-Sleep Mode, what indicates that some nodes in the network have already

Notification that the network management has detected that not all other nodes on the network are longer ready to enter Bus-Sleep

other nodes on the network are ready to enter Bus-Sleep Mode.

Nm.h Notification to the NM Coordinator functionality that this is a suitable point in time to initiate the coordinated shutdown on.

> Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by Pdu InfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_

> The lower layer communication interface module confirms the

transmission of a PDU, or the failure to transmit a PDU.

ToSleepIndication Control Bit Vector is set

PduR\_ FrNm.h

PduR\_ FrNm.h entered the Network Mode.

Indication Nm.h Notification that the network management has detected that all

Notification Nm.h Notification that the state of the lower layer <BusNm> has changed.

NOT\_OK without changing PduInfoPtr.

The usage of certain external APIs by FlexRay network Manangement is defined by

FrIf\_GetNmVector Configured by configuration parameter FrIfGetNmVectorSupport

Nm\_NetworkStartIndication Configured if FrNmPduRxIndicationEnabled is configured (see

Nm\_PduRxIndication Configured if FrNmPduRxIndicationEnabled is configured (see

Nm\_RemoteSleepCancellation Configured by FrNmRemoteSleepIndicationEnabled

Nm\_RemoteSleepIndication Configured by FrNmRemoteSleepIndicationEnabled

Nm\_SynchronizationPoint Configured by FrNmSynchronizationPointEnabled (see

Nm\_StateChangeNotification Configured by FrNmStateChangeIndicationEnabled

Indication Nm.h Notification that a NM message has been received.

Mode.

Nm\_NetworkStart-

Nm\_RemoteSleep-

Nm\_RemoteSleep-

Nm\_StateChange-

Synchronization-

PduR\_FrNm-TriggerTransmit

PduR\_FrNmTx-Confirmation

configuration:

(see FrIf06100\_Conf)

[ECUC\\_FrNm\\_00046\)](#page-93-0)

[ECUC\\_FrNm\\_00046\)](#page-93-0)

(see [ECUC\\_FrNm\\_00044\)](#page-94-0)

(see [ECUC\\_FrNm\\_00044\)](#page-94-0)

(see [ECUC\\_FrNm\\_00047](#page-95-0))

[ECUC\\_FrNm\\_00021\)](#page-109-0)

Nm\_-

Point

⌋()

Nm\_PduRx-

Indication Nm.h

Cancellation Nm.h

80 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

**8.6.2.1 NetworkStartIndication**

)

*Sync/Async* Synchronous

*Name* <Nm\_NetworkStartIndication>

void <Nm\_NetworkStartIndication> ( NetworkHandleType nmNetworkHandle

*(in)* nmNetworkHandle Identification of the NM-Cluster

*Reentrancy* Reentrant for different FrNm Clusters. Non reentrant for the same FrNm Cluster

successfully received and the FrNm is in the Bus-Sleep Mode.

This API service of an upper layer Nm is called by the FlexRay Network Management to indicate to this upper layer BSW module that a NM-message was

**[SWS\_FrNm\_00470]**⌈

*Service* 

*Syntax*

*Service ID [hex]* 0x00

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*Syntax*

*Service ID [hex]* 0x00

*(inout)* None

*(out)* None

*Return value* None

*Available via* <none>

**8.6.2.2 PduRxIndication**

*Service Name* <Nm\_PduRxIndication>

)

*Sync/Async* Synchronous

void <Nm\_PduRxIndication> (

NetworkHandleType nmNetworkHandle

*Parameters* nmNetworkHandle Identification of the NM-Cluster

**[SWS\_FrNm\_00471]**⌈

81 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

*Reentrancy* Reentrant for different FrNm Clusters. Non reentrant for the same FrNm Cluster

This API service of an upper NM is called by the FlexRay Network Management to indicate to this upper layer BSW module Nm that a NM-message was successfully

This function is only available on the definition of \_PDU\_RX\_INDICATION\_

*(in)*

*Parameters* 

*Parameters* 

*Description*

⌋()

*Service* 

*Syntax*

*Service ID [hex]* 0x00

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* <none>

**[SWS\_FrNm\_00472]**⌈

)

*Sync/Async* Synchronous

received (see FRNM190)

ENABLED

**8.6.2.3 RemoteSleepCancellation**

*Name* <UL\_RemoteSleepCancellation>

previously detected .

void <UL\_RemoteSleepCancellation> ( NetworkHandleType nmNetworkHandle

*(in)* nmNetworkHandle Identification of the NM-Cluster

*Reentrancy* Reentrant for different FrNm Clusters. Non reentrant for the same FrNm Cluster

82 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

This API service of an upper layer BSW module <UL> (e.g. ComM) is called by the FlexRay Network Management to indicate to this upper layer BSW module that the "Remote Sleep" has been cancelled as an NM-message with an indication to keep the bus awake has been received and the Remote Sleep indication has been

*Available via* <none>

**[SWS\_FrNm\_00473]**⌈

**8.6.2.4 RemoteSleepIndication**

)

*Sync/Async* Synchronous

*Name* <UL\_RemoteSleepIndication>

void <UL\_RemoteSleepIndication> ( NetworkHandleType nmNetworkHandle

*Reentrancy* Reentrant for different FrNm Clusters. Non reentrant for the same FrNm Cluster

This API service of an upper layer BSW module <UL> (e.g. ComM) is called by the FlexRay Network Management to indicate to this upper layer BSW module that all other nodes in the cluster are ready to sleep (the 'Remote Sleep Indication'), as no NM-messages with an indication to keep the bus awake are received in the Normal Operation State for a configurable amount of time determined by the FRNM\_

*(in)* nmNetworkHandle Identification of the NM-Cluster

REMOTE\_SLEEP\_IND\_TIME (configuration parameter).

⌋()

*Service* 

*Syntax*

*Service ID [hex]* 0x00

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*Service* 

*Syntax*

*(inout)* None

*(out)* None

*Return value* None

*Available via* <none>

**[SWS\_FrNm\_00474]**⌈

**8.6.2.5 TransmissionTimeoutException**

*Name* <UL\_TransmissionTimeoutException>

83 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

void <UL\_TransmissionTimeoutException> ( NetworkHandleType nmNetworkHandle

)

*Sync/Async* Synchronous

*Service ID [hex]* 0x00

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

<span id="page-83-0"></span>⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* <none>

**8.6.3 Configurable interfaces**

There are no configurable interfaces.

84 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The names of these kind of

*Reentrancy* Reentrant for different FrNm Clusters. Non reentrant for the same FrNm Cluster

This API service of an upper layer BSW module <UL> is called by the FlexRay Network Management when FrIf calls FrNm\_TxConfirmation with result E\_NOT\_OK to indicate to this upper layer BSW module that NM-message could not be

*(in)* nmNetworkHandle Identification of the NM-Cluster

transmitted successfully.

interfaces is not fixed because they are configurable.

<span id="page-84-0"></span>**9 Sequence diagrams**

Network Management.

«module» EcuM

<span id="page-84-1"></span>**9.1 Use Case 01 – Initialization**

85 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

Sequence in Figure 9-1 [FrNm Init Sequence](#page-84-2) shows how to initialize the FlexRay

FrNm\_Init(nmConfigPtr)

FrNm\_Init()

<span id="page-84-2"></span>**Figure 9-1 FrNm Init Sequence**

AUTOSAR CP R19-11

«module» FrNm

Bus Sleep Mode

<span id="page-85-0"></span>**9.2 Use Case 02 – Passive Startup**

«module» Nm

Sequence in [Figure 9-2](#page-85-1) shows the normal passive startup.

FrNm\_PassiveStartUp(NetworkHandle)

FrNm\_PassiveStartUp()

Nm\_StateChangeNotification()

Nm\_StateChangeNotification()

Nm\_StateChangeNotification(nmNetworkHandle,

Nm\_StateChangeNotification(nmNetworkHandle,

nmPreviousState, nmCurrentState)

nmPreviousState, nmCurrentState)

86 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

<span id="page-85-1"></span>**Figure 9-2 FrNm passive startup sequence**

AUTOSAR CP R19-11

«module» FrNm

Bus Sleep Mode

Network Released

Network Requested

Synchronize Mode

> Network Mode

Normal Operation State

Repeat Message State

<span id="page-86-0"></span>**9.3 Use Case 03 – Passive Startup with a Network Request**

Network Mode has been reached.

«module» Nm

<span id="page-86-1"></span>Status: proposed Comments:

Sequence in [Figure 9-3](#page-86-1) shows a passive startup where a network is requested before

FrNm\_PassiveStartUp()

nmPreviousState, nmCurrentState)

Nm\_StateChangeNotification()

FrNm\_NetworkRequest()

Nm\_StateChangeNotification()

nmPreviousState, nmCurrentState)

Nm\_StateChangeNotification(nmNetworkHandle,

Nm\_StateChangeNotification(nmNetworkHandle,

FrNm\_NetworkRequest(NetworkHandle)

FrNm\_PassiveStartUp(NetworkHandle)

87 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

**Figure 9-3 FrNm passive startup with a "active" network request sequence**

AUTOSAR CP R19-11

«module» FrNm

Bus Sleep Mode

Network Released

Synchronize Mode

> Network Mode

Repeat Message State

Network Requested

Normal Operation State

<span id="page-87-0"></span>**9.4 Use Case 04 – Normal Operation**

«module» Nm

Sequence in [Figure 9-4](#page-87-1) shows how to request and release the network

FrNm\_NetworkRequest(NetworkHandle)

FrNm\_NetworkRequest()

Nm\_StateChangeNotification(nmNetworkHandle,

Nm\_StateChangeNotification()

Nm\_StateChangeNotification(nmNetworkHandle,

Nm\_StateChangeNotification()

FrNm\_NetworkRelease()

Nm\_StateChangeNotification()

nmPreviousState, nmCurrentState)

Nm\_StateChangeNotification(nmNetworkHandle,

FrNm\_NetworkRelease(NetworkHandle)

nmPreviousState, nmCurrentState)

nmPreviousState, nmCurrentState)

88 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

<span id="page-87-1"></span>**Figure 9-4 FrNm normal operation sequence**

AUTOSAR CP R19-11

«module» FrNm

Bus Sleep Mode

Network Released

Synchronize Mode

> Network Mode

Normal Operation State

Repeat Message State

Network Requested

Network Requested

<span id="page-88-0"></span>**9.5 Use Case 05 – Shutdown**

«module» Nm

<span id="page-88-1"></span>Figure 9-5 FrNm Shutdown

Sequence in [Figure 9-5](#page-88-1) shows a normal shutdown sequence.

Nm\_StateChangeNotification(nmNetworkHandle,

Nm\_StateChangeNotification()

nmPreviousState, nmCurrentState)

89 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

AUTOSAR CP R19-11

«module» FrNm

Network Mode

Repeat Message State

Bus Sleep Mode

Network Released

Network Requested

The following chapter contains tables of all configuration parameters and switches used to determine the functional units of the AUTOSAR Generic Network Management. The default values of configuration parameters are denoted as bold.

located outside the source code of the module. ⌋ (SRS\_BSW\_00159)

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter 10.1 describes fundamentals. It also specifies a template (table) for the parameter specification. Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

+subContainer

+subContainer

+subContainer

FrNmGlobalProperties : EcucParamConfContainerDef

*(from FrNmGlobalConfig)* FrNmGlobalFeatures : EcucParamConfContainerDef

*(from FrNmGlobalConfig)*

FrNmChannel : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

*(from FrNmChannelConfig)*

**[SWS\_FrNm\_00020]** ⌈Both static and runtime configuration parameters shall be

<span id="page-89-1"></span>FrNm. Chapter 10.3 specifies published information of the module FrNm.

FrNmGlobalConfig : EcucParamConfContainerDef

*(from FrNmGlobalConfig)*

FrNmChannelConfig : EcucParamConfContainerDef

*(from FrNmChannelConfig)*

<span id="page-89-0"></span>**10 Configuration specification**

**10.1 How to read this chapter**

**10.2 Configurable parameters**

+container

+container

<span id="page-89-2"></span>*SWS\_BSWGeneral*

FrNm :EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

90 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

AUTOSAR CP R19-11

FrNmChannelIdentifiers : EcucParamConfContainerDef

+subContainer

+subContainer

*(from FrNmChannelConfig)*

FrNmChannelTiming : EcucParamConfContainerDef

*(from FrNmChannelConfig)*

<span id="page-90-0"></span>**10.2.1 FrNm**

*SWS Item* **ECUC\_FrNm\_00083 :** 

*Module Description* The Flexray Nm module

<span id="page-90-1"></span>**10.3Global configurable parameters**

*SWS Item* **ECUC\_FrNm\_00001 :**  *Container Name* FrNmGlobalConfig

module.

*Container Name Multiplicity Scope / Dependency* 

*Container Name Multiplicity Scope / Dependency* 

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

FrNmChannelConfig 1 This container contains the configuration parameters for all FlexRay NM channels. FrNmGlobalConfig 1 This container contains all global configuration parameters for the FrNm module.

*Description* This container contains all global configuration parameters for the FrNm

FrNmGlobalFeatures 1 This container contains module features related to the FlexRay NM functionality. FrNmGlobalProperties 1 This container contains module properties related to the

FlexRay NM functionality.

*Module Name FrNm*

*Post-Build Variant Support* true

<span id="page-90-2"></span>**10.3.1 FrNmGlobalConfig**

*Parent Container* FrNm

*Configuration Parameters*

*Included Containers* 

*Included Containers* 

91 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

EcucParamConfContainerDef FrNmUserDataEnabled :

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

FrNmDevErrorDetect : EcucBooleanParamDef defaultValue = false FrNmVersionInfoApi : EcucBooleanParamDef defaultValue = false

FrNmMainAcrossFrCycle : EcucBooleanParamDef

EcucBooleanParamDef

FrNmControlBitVectorEnabled : EcucBooleanParamDef

FrNmPassiveModeEnabled : EcucBooleanParamDef

FrNmRemoteSleepIndicationEnabled : EcucBooleanParamDef

> FrNmHwVoteEnable : EcucBooleanParamDef

FrNmCoordinatorSyncSupport : EcucBooleanParamDef

FrNmVotingNextToLastRepetitionCycleDisable : EcucBooleanParamDef

FrNmGlobalConfig :

FrNmPduRxIndicationEnabled : EcucBooleanParamDef

FrNmComUserDataSupport : EcucBooleanParamDef

FrNmStateChangeIndicationEnabled : EcucBooleanParamDef

FrNmBusSynchronizationEnabled : EcucBooleanParamDef

FrNmDualChannelPduEnable : EcucBooleanParamDef

FrNmCycleCounterEmulation : EcucBooleanParamDef

<span id="page-91-0"></span>**10.3.2 FrNmGlobalFeatures**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* --

EcucParamConfContainerDef FrNmGlobalProperties :

+parameter

+parameter

+parameter

+subContainer

+subContainer

+parameter

*SWS Item* **ECUC\_FrNm\_00004 :**  *Container Name* FrNmGlobalFeatures *Parent Container* FrNmGlobalConfig

*SWS Item* **ECUC\_FrNm\_00048 :** 

*Parent Container* FrNmGlobalFeatures

*Type* EcucBooleanParamDef

*Name* FrNmBusSynchronizationEnabled

functionality.

+parameter

+parameter

EcucParamConfContainerDef

FrNmGlobalFeatures :

92 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

*Description* This container contains module features related to the FlexRay NM

*Description* Pre-processor switch for enabling the bus synchronization.

*Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* --

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrNm\_00054 :**  *Name* FrNmComUserDataSupport *Parent Container* FrNmGlobalFeatures

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrNm\_00081 :** 

*Parent Container* FrNmGlobalFeatures

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrNm\_00060 :**  *Name* FrNmCycleCounterEmulation

*Parent Container* FrNmGlobalFeatures

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrNm\_00049 :**  *Name* FrNmDualChannelPduEnable

*Parent Container* FrNmGlobalFeatures

*Type* EcucBooleanParamDef

*Name* FrNmCoordinatorSyncSupport

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Preprocessor switch for enabling the Tx path of Com User Data.

*Link time* -- *Post-build time* --

*Description* Enables/disables the coordinator synchronization support.

*Link time* -- *Post-build time* --

*Description* Pre-processor switch for enabling the cycle counter emulation.

*Link time* -- *Post-build time* --

and reception of NM messages.

FrNmPassiveModeEnabled is set to TRUE.

dependency: FrNmCoordinatorSyncSupport has to be set to FALSE if

Use case: Setting of NMUserData via SWC.

93 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

*Description* Pre-processor switch for enabling the support of dual channel transmission

*Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrNm\_00050 :**  *Name* FrNmHwVoteEnable *Parent Container* FrNmGlobalFeatures

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrNm\_00043 :**  *Name* FrNmPassiveModeEnabled *Parent Container* FrNmGlobalFeatures

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrNm\_00046 :** 

*Parent Container* FrNmGlobalFeatures

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrNm\_00067 :**  *Name* FrNmPnEiraCalcEnabled *Parent Container* FrNmGlobalFeatures

*Type* EcucBooleanParamDef

*Name* FrNmPduRxIndicationEnabled

*Value Configuration Class Pre-compile time* X All Variants

FrIf\_GetNmVector.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-93-0"></span>*Link time* -- *Post-build time* --

*Description* Pre-processor switch for enabling PDU reception indication.

*Link time* -- *Post-build time* --

external requests. (EIRA) true: PN request are calculated false: PN request are not calculated

*Description* Pre-processor switch for enabling Passive Node Configuration support.

*Link time* -- *Post-build time* --

*Description* Pre-processor switch for enabling the processing of FlexRay Hardware

aggregated NM-Votes. This switch enables/disables the optional API

94 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

*Description* Specifies if FrNm calculates the PN request information for internal an

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Pre-processor switch for enabling remote sleep indication.

*Link time* -- *Post-build time* --

Equal(False) else Equal(False or True)

<span id="page-94-0"></span>FrNm Channel.

*Value Configuration Class Pre-compile time* X All Variants

*Name* FrNmRemoteSleepIndicationEnabled

*Description* Specifies the runtime of the reset timer in seconds. This reset time is valid

FrNm Channel

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: only available if FrNmPnEnabled == true for at least one

for the reset of PN requests in the EIRA and in the ERA. The value shall be the same for every channel. Thus it is a global config parameter.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: only available if FrNmPnEnabled == true for at least one

calculationFormula = If (FrNmPassiveModeEnabled == True) then

*Pre-compile time* X VARIANT-PRE-COMPILE

*Default value* false *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrNm\_00044 :** 

*Parent Container* FrNmGlobalFeatures

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrNm\_00068 :**  *Name* FrNmPnResetTime *Parent Container* FrNmGlobalFeatures

*Type* EcucFloatParamDef *Range* [0.001 .. 65.535]

*Class* 

*Class* 

95 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

*SWS Item* **ECUC\_FrNm\_00047 :** 

*Parent Container* FrNmGlobalFeatures

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrNm\_00039 :**  *Name* FrNmUserDataEnabled *Parent Container* FrNmGlobalFeatures

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrNm\_00073 :** 

*Parent Container* FrNmGlobalFeatures

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrNm\_00069 :**  *Name* FrNmPnEiraRxNSduRef *Parent Container* FrNmGlobalFeatures

*Type* Reference to [ Pdu ]

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Name* FrNmStateChangeIndicationEnabled

*Description* Pre-processor switch for enabling state change indication.

<span id="page-95-0"></span>*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Pre-processor switch for disabling vote changes in the last two

*Link time* -- *Post-build time* --

repetition cycles before the Ready Sleep Counter expires.

Only one SduRef is required for FrNm because the EIRA is the

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X All Variants

*Description* Pre-processor switch for enabling user data support.

*Value Configuration Class Pre-compile time* X All Variants

*Name* FrNmVotingNextToLastRepetitionCycleDisable

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to a Pdu in the COM-Stack.

96 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

aggregation over all FlexRay Channels.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: only available if FrNmPnEnabled == true for at least one

dependency: only available if FrNmPnEnabled == true for at least one

dependency: only available if FrNmPnEnabled == true for at least one

*Post-build time* --

*Description* Specifies the length of the PN request information in the NM message.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Specifies the offset of the PN request information in the NM message.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

FrNm Channel.

FrNm Channel.

FrNm Channel.

*Container Name Multiplicity Scope / Dependency*  FrNmPnInfo 0..1 PN information configuration

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrNm\_00061 :** 

*Parent Container* FrNmGlobalFeatures

*SWS Item* **ECUC\_FrNm\_00063 :**  *Name* FrNmPnInfoLength *Parent Container* FrNmPnInfo

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_FrNm\_00062 :**  *Name* FrNmPnInfoOffset *Parent Container* FrNmPnInfo

*Type* EcucIntegerParamDef

*Description* PN information configuration

*Container Name* FrNmPnInfo

*Included Containers* 

<span id="page-96-0"></span>**10.3.3 FrNmPnInfo**

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Range* 1 .. 7 *Default value* 1 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 1 .. 7 *Default value* 1 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

97 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

*Included Containers* 

<span id="page-97-0"></span>**10.3.4 FrNmPnFilterMaskByte**

*Parent Container* FrNmPnInfo

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Range* 0 .. 255 *Default value* 0 *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 6 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrNm\_00064 :**  *Container Name* FrNmPnFilterMaskByte

*SWS Item* **ECUC\_FrNm\_00065 :**  *Name* FrNmPnFilterMaskByteIndex *Parent Container* FrNmPnFilterMaskByte

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_FrNm\_00066 :**  *Name* FrNmPnFilterMaskByteValue *Parent Container* FrNmPnFilterMaskByte

*Type* EcucIntegerParamDef

*Description* Filter mask byte configuration

byte array.

*Description* Parameter to configure the filter mask byte.

*Container Name Multiplicity Scope / Dependency*  FrNmPnFilterMaskByte 0..7 Filter mask byte configuration

98 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

*Description* Index of the filter mask byte. Specifies the position within the filter mask

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: only available if FrNmPnEnabled == true for at least one FrNm Channel. FrNmPnFilterMaskByteIndex < FrNmPnInfoLength

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: only available if FrNmPnEnabled== true for at least one FrNm Channel; FrNmPnFilterMaskByteIndex < FrNmPnInfoLength

<span id="page-98-0"></span>**10.3.5 FrNmGlobalProperties**

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrNm\_00003 :**  *Container Name* FrNmGlobalProperties *Parent Container* FrNmGlobalConfig

*SWS Item* **ECUC\_FrNm\_00036 :**  *Name* FrNmDevErrorDetect *Parent Container* FrNmGlobalProperties

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrNm\_00038 :**  *Name* FrNmMainAcrossFrCycle *Parent Container* FrNmGlobalProperties

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrNm\_00037 :**  *Name* FrNmVersionInfoApi *Parent Container* FrNmGlobalProperties

*Type* EcucBooleanParamDef

functionality.

*Value Configuration Class Pre-compile time* X All Variants

configured to TRUE.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Pre-processor switch for enabling version info API support.

*Link time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* This container contains module properties related to the FlexRay NM

*Description* Switches the development error detection and notification on or off.

*Link time* -- *Post-build time* --

*Description* If the FlexRay NM MainFunction is executed completely within the FlexRay

communication cycle where the last NM vote of the current vote cycle is received, the FrNmMainAcrossFrCycle shall be configured to FALSE. If the FlexRay NM MainFunction is executed completely within the FlexRay communication cycle subsequent to the one where the last NM vote of the current vote cycle is received, the FrNmMainAcrossFrCycle shall be

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

true: detection and notification is enabled.

false: detection and notification is disabled.

99 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

FrNmTxPdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 4

FrNmRxPdu : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FrNmUserDataTxPdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> FrNmCarWakeUpRxEnabled : EcucBooleanParamDef

FrNmCarWakeUpBitPosition : EcucIntegerParamDef

FrNmCarWakeUpFilterNodeId : EcucIntegerParamDef

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

*Post-build time* --

FrNmChannelIdentifiers : EcucParamConfContainerDef

+subContainer

+subContainer

+subContainer

+subContainer

FrNmChannel :EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

*Scope / Dependency* scope: local

<span id="page-99-0"></span>**10.4Channel configurable parameters**

FrNmNodeDetectionEnabled : EcucBooleanParamDef FrNmSourceNodeIdentifierEnabled : EcucBooleanParamDef

+reference

+parameter

+reference

FrNmPduScheduleVariant : EcucEnumerationParamDef

+parameter

+parameter

+parameter

+parameter

FrNmActiveWakeupBitEnabled : EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

*SWS Item* **ECUC\_FrNm\_00002 :**  *Container Name* FrNmChannelConfig

*No Included Containers* 

FrNmNodeId :EcucIntegerParamDef

FrNmChannelHandle :EcucReferenceDef requiresSymbolicNameValue = true

FrNmComMNetworkHandleRef : EcucReferenceDef requiresSymbolicNameValue = true

FrNmControlBitVectorActive : EcucBooleanParamDef FrNmSynchronizationPointEnabled : EcucBooleanParamDef

FRNM\_PDU\_SCHEDULE\_VARIANT\_1 : EcucEnumerationLiteralDef FRNM\_PDU\_SCHEDULE\_VARIANT\_2 : EcucEnumerationLiteralDef FRNM\_PDU\_SCHEDULE\_VARIANT\_3 : EcucEnumerationLiteralDef FRNM\_PDU\_SCHEDULE\_VARIANT\_4 : EcucEnumerationLiteralDef FRNM\_PDU\_SCHEDULE\_VARIANT\_5 : EcucEnumerationLiteralDef FRNM\_PDU\_SCHEDULE\_VARIANT\_6 : EcucEnumerationLiteralDef FRNM\_PDU\_SCHEDULE\_VARIANT\_7 : EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

<span id="page-99-1"></span>**10.4.1 FrNmChannelConfig**

*Parent Container* FrNm

+literal

+literal

+literal

+parameter

+parameter

min = 0 max = 255

100 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

**[SWS\_FrNm\_00036]** ⌈The following runtime configurable parameters shall be

configurable for each channel separately. ⌋ (SRS\_Nm\_00149)

AUTOSAR CP R19-11

FrNmTxPduRef :EcucReferenceDef

FrNmTxPduContainsVote : EcucBooleanParamDef FrNmTxPduContainsData : EcucBooleanParamDef

FrNmTxConfirmationPduId : EcucIntegerParamDef

FrNmRxPduId :EcucIntegerParamDef

FrNmRxPduContainsVote : EcucBooleanParamDef FrNmRxPduContainsData : EcucBooleanParamDef

FrNmTxUserDataPduRef : EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

> min = 2 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

FrNmCarWakeUpBytePosition : EcucIntegerParamDef

FrNmCarWakeUpFilterEnabled : EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

FrNmTxUserDataPduId : EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true

min = 0 max = 65535 symbolicNameValue = true FrNmRxPduRef :EcucReferenceDef

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

+reference

min = 0 max = 65535 symbolicNameValue = true

*Description* This container contains the configuration parameters for all FlexRay NM

FrNmChannel 1..\* This container contains the configuration parameters for a FlexRay NM Channel.

*Description* This container contains the configuration parameters for a FlexRay NM

FrNmChannelIdentifiers 1 This container contains instance specific identifiers related to

FrNmChannelTiming 1 This container contains instance-specific timing related to the

the respective FlexRay Channel.

respective FlexRay Channel.

*Link time* -- *Post-build time* --

*Pre-compile time* X VARIANT-PRE-COMPILE, VARIANT-

LINK-TIME, VARIANT-POST-BUILD

channels.

*Container Name Multiplicity Scope / Dependency* 

Channel.

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_FrNm\_00006 :** 

*Container Name* FrNmChannel *Parent Container* FrNmChannelConfig

*Configuration Parameters* 

*Included Containers* 

<span id="page-100-0"></span>**10.4.2 FrNmChannel**

*Post-Build Variant Multiplicity* false *Multiplicity Configuration* 

*Configuration Parameters* 

*Included Containers* 

*Class* 

101 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

FrNmMsgTimeoutTime : EcucFloatParamDef

FrNmReadySleepCnt : EcucIntegerParamDef

FrNmRepeatMessageTime : EcucFloatParamDef

FrNmDataCycle : EcucEnumerationParamDef

min = 0 max = 65.535 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535

min = 0 max = 65.535

+parameter

+parameter

+parameter

+parameter

FrNmChannelTiming : EcucParamConfContainerDef

FRNM\_CYCLE\_VALUE\_1 : EcucEnumerationLiteralDef FRNM\_CYCLE\_VALUE\_2 : EcucEnumerationLiteralDef FRNM\_CYCLE\_VALUE\_4 : EcucEnumerationLiteralDef FRNM\_CYCLE\_VALUE\_8 : EcucEnumerationLiteralDef FRNM\_CYCLE\_VALUE\_16 : EcucEnumerationLiteralDef FRNM\_CYCLE\_VALUE\_32 : EcucEnumerationLiteralDef FRNM\_CYCLE\_VALUE\_64 : EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

*Description* This container contains instance-specific timing related to the respective

*Description* Number of FlexRay Schedule Cycles needed to transmit the NM Data of all ECUs

FRNM\_CYCLE\_VALUE\_16 -- FRNM\_CYCLE\_VALUE\_2 -- FRNM\_CYCLE\_VALUE\_32 -- FRNM\_CYCLE\_VALUE\_4 -- FRNM\_CYCLE\_VALUE\_64 -- FRNM\_CYCLE\_VALUE\_8 --

+literal

+literal

+literal

+literal

+literal

+literal

+literal

FlexRay Channel.

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+parameter

+parameter

+subContainer

FrNmRepetitionCycle : EcucEnumerationParamDef

FrNmMainFunctionPeriod : EcucFloatParamDef max = INF min = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

<span id="page-101-0"></span>**10.4.3 FrNmChannelTiming**

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*SWS Item* **ECUC\_FrNm\_00008 :**  *Container Name* FrNmChannelTiming

on the FlexRay bus

*Range* FRNM\_CYCLE\_VALUE\_1 --

*Parent Container* FrNmChannel

*SWS Item* **ECUC\_FrNm\_00031 :**  *Name* FrNmDataCycle *Parent Container* FrNmChannelTiming

*Type* EcucEnumerationParamDef

FrNmVotingCycle : EcucEnumerationParamDef

upperMultiplicity = \* lowerMultiplicity = 1

FrNmChannel :EcucParamConfContainerDef

102 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

AUTOSAR CP R19-11

FrNmRemoteSleepIndTime : EcucFloatParamDef

FrNmVoteInhibitionEnabled : EcucBooleanParamDef

min = 0 max = 65.535

+parameter

+parameter

POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

> *Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

FrNmReadySleepCnt+1 repetition cycle without any NM vote. E.g. on a value of "1", the NM-State Machine will leave the Ready Sleep State after

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

long it shall take to recognize that all other nodes are ready to sleep. The value "0" denotes that no Remote Sleep Indication functionality is

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-

two NM Repetition Cycles with no "keep awake" votes.

dependency: Condition: FrNmReadySleepCnt ≥ 1

*Description* Timeout for Remote Sleep Indication. It defines the time in seconds how

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* FrNm switches to bus sleep mode at the end of the

module in seconds.

*Description* This parameter defines the processing cycle of the main function of FrNm

*Value* 

*Class* 

*Configuration* 

*Scope / Dependency* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrNm\_00051 :**  *Name* FrNmReadySleepCnt *Parent Container* FrNmChannelTiming

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_FrNm\_00029 :**  *Name* FrNmRemoteSleepIndTime *Parent Container* FrNmChannelTiming

*Type* EcucFloatParamDef

*Range* [0 .. 65.535]

configured.

scope: local

*SWS Item* **ECUC\_FrNm\_00035 :**  *Name* FrNmMainFunctionPeriod *Parent Container* FrNmChannelTiming

*Type* EcucFloatParamDef

103 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

BUILD

The value "0" denotes that no Repeat Message State is configured, which means that Repeat Message State is transient and implies that it is left immediately after entry and consequently no startup stability is guaranteed

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: Timing value shall be an integer multiple of the time for one

*Post-build time* --

dependency: Condition: FrNmRemoteSleepIndTime ≥ FrNmRepetitionCycle or FrNmRemoteSleepIndTime = 0

*Description* Timeout for Repeat Message State. Defines the time in seconds how long the NM shall stay in the Repeat Message State.

and no node detection procedure is possible.

*Description* Number of Flexray Schedule Cycles used to repeat the transmission of the Nm vote

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

dependency: Condition: FrNmRepetitionCycle = n \* FrNmVotingCycle; n =

next-to-last repetition cycle to the last repetition cycle before the Ready

POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

FRNM\_CYCLE\_VALUE\_16 -- FRNM\_CYCLE\_VALUE\_2 -- FRNM\_CYCLE\_VALUE\_32 -- FRNM\_CYCLE\_VALUE\_4 -- FRNM\_CYCLE\_VALUE\_64 -- FRNM\_CYCLE\_VALUE\_8 --

*Post-build time* --

repetition cycle.

of all ECUs on the Flexray Bus.

*Range* FRNM\_CYCLE\_VALUE\_1 --

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* 

*Configuration* 

*Value* 

*Class* 

*SWS Item* **ECUC\_FrNm\_00030 :**  *Name* FrNmRepeatMessageTime *Parent Container* FrNmChannelTiming

*Type* EcucFloatParamDef

*Range* [0 .. 65.535]

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_FrNm\_00033 :**  *Name* FrNmRepetitionCycle *Parent Container* FrNmChannelTiming

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_FrNm\_00053 :**  *Name* FrNmVoteInhibitionEnabled *Parent Container* FrNmChannelTiming

[1,2,4,8,16,32,64]

104 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

*Description* Pre-processor switch for enabling the inhibition of vote changes from the

Sleep Counter expires.

*Link time* -- *Post-build time* --

FRNM\_CYCLE\_VALUE\_16 -- FRNM\_CYCLE\_VALUE\_2 -- FRNM\_CYCLE\_VALUE\_32 -- FRNM\_CYCLE\_VALUE\_4 -- FRNM\_CYCLE\_VALUE\_64 -- FRNM\_CYCLE\_VALUE\_8 --

*Post-build time* --

*Description* This container contains instance specific identifiers related to the respective FlexRay Channel.

*Description* Number of FlexRay Schedule Cycles needed to transmit the Nm vote of all ECUs

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

POST-BUILD

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* 

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* false *Post-Build Variant* false

<span id="page-104-0"></span>**10.4.4 FrNmChannelIdentifiers**

*Parent Container* FrNmChannel

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrNm\_00032 :**  *Name* FrNmVotingCycle *Parent Container* FrNmChannelTiming

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_FrNm\_00007 :**  *Container Name* FrNmChannelIdentifiers

*SWS Item* **ECUC\_FrNm\_00082 :** 

*Parent Container* FrNmChannelIdentifiers

*Type* EcucBooleanParamDef

*Name* FrNmActiveWakeupBitEnabled

module.

*Type* EcucBooleanParamDef

on the FlexRay Bus.

*Range* FRNM\_CYCLE\_VALUE\_1 --

105 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

*Description* Enables/Disables the handling of the Active Wakeup Bit in the FrNm

*Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: only available if FrNmCarWakeUpRxEnabled == TRUE

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: only available if FrNmCarWakeUpRxEnabled == TRUE

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Specifies the Bit position of the CWU within the NM-Message.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Specifies the Byte position of the CWU within the NM-Message.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Multiplicity* 

*Class* 

*Class* 

*Class* 

*Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Range* 0 .. 7 *Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Range* 2 .. 7 *Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrNm\_00075 :** 

*Type* EcucIntegerParamDef

*Name* FrNmCarWakeUpBytePosition *Parent Container* FrNmChannelIdentifiers

*SWS Item* **ECUC\_FrNm\_00076 :**  *Name* FrNmCarWakeUpBitPosition *Parent Container* FrNmChannelIdentifiers

*Type* EcucIntegerParamDef

106 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

*SWS Item* **ECUC\_FrNm\_00077 :** 

*Parent Container* FrNmChannelIdentifiers

*Type* EcucBooleanParamDef

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrNm\_00074 :**  *Name* FrNmCarWakeUpRxEnabled *Parent Container* FrNmChannelIdentifiers

messages.

*SWS Item* **ECUC\_FrNm\_00078 :** 

*Type* EcucIntegerParamDef

*Name* FrNmCarWakeUpFilterNodeId *Parent Container* FrNmChannelIdentifiers

*Class* 

*Class* 

*Name* FrNmCarWakeUpFilterEnabled

*Description* If CWU filtering is supported, only the CWU bit within the NM message

FALSE - CWU Filtering is not supported TRUE - CWU Filtering is supported

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

the CWU bit within the NM

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

considered as CWU

request.

*Description* Source node identifier for CWU filtering. If CWU filtering is supported, only

FrNmCarWakeUpFilterNodeId is considered as CWU request.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: only available if FrNmCarWakeUpRxEnabled == TRUE

message with source node identifier FrNmCarWakeUpFilterNodeId is

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: only available if FrNmCarWakeUpRxEnabled == TRUE

with source node identifier

107 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

FALSE - CarWakeUp not supported

*Description* Enables or disables support of CarWakeUp bit evaluation in received NM

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: FrNmSourceNodeIdentifierEnabled needs to be TRUE to use

calculationFormula = If (FrNmPassiveModeEnabled == False)then

It is used for identifying the respective NM node in the NM-cluster.

It must be unique for each NM node within one NM cluster.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

TRUE - CarWakeUp supported

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* NM node identifier configured for the respective FlexRay Channel.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

FrNm Channel.

*Description* This parameter is used to enable or disable node detection support for a

this feature for the corresponding FrNm Channel.

Equal(NmNodeDetectionEnabled) else Equal(False)

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Name* FrNmNodeId

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrNm\_00022 :**  *Name* FrNmPduScheduleVariant *Parent Container* FrNmChannelIdentifiers

channel.

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrNm\_00086 :**  *Name* FrNmNodeDetectionEnabled *Parent Container* FrNmChannelIdentifiers

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrNm\_00017 :** 

*Parent Container* FrNmChannelIdentifiers

*Type* EcucIntegerParamDef

108 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

*Description* This parameter defines the PDU scheduling variant that should be used for this

Option 1 NM-Vote and NM-Data in static segment (one PDU) Option 2 NM-Vote and NM-Data in dynamic segment (one PDU) Option 3 NM-Vote and NM-Data in static segment (separate PDU) Option 4 NM-Vote in static segment and NM-Data in dynamic segment Option 5 NM-Vote in dynamic segment and NM-Data in static segment Option 6 NM-Vote and NM-Data in dynamic segment (separate PDU)

PDU)

Option 7 Combined NM-Vote and CBV in static segment and NM-Data in dynamic

FRNM\_PDU\_SCHEDULE\_VARIANT\_2 NM-Vote and NM-Data in

FRNM\_PDU\_SCHEDULE\_VARIANT\_3 NM-Vote and NM-Data in static

FRNM\_PDU\_SCHEDULE\_VARIANT\_4 NM-Vote in static segment and

FRNM\_PDU\_SCHEDULE\_VARIANT\_5 NM-Vote in dynamic segment

FRNM\_PDU\_SCHEDULE\_VARIANT\_7 Combined NM-Vote and CBV in

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME,

*Post-build time* --

true: Partial networking supported

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

FrNmComUserDataSupport = TRUE

*Description* Specifies if FrNm calculates the PN request information for external

false: PN request are not calculated true: PN request are calculated

requests. (ERA)

false: Partial networking Range not supported

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: If FrNmPnEnabled == TRUE then

*Description* Enables or disables support of partial networking.

FRNM\_PDU\_SCHEDULE\_VARIANT\_6 NM-Vote and NM-Data in

*Range* FRNM\_PDU\_SCHEDULE\_VARIANT\_1 NM-Vote and NM-Data in static

segment

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_FrNm\_00072 :**  *Name* FrNmPnEnabled

*Parent Container* FrNmChannelIdentifiers

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrNm\_00071 :**  *Name* FrNmPnEraCalcEnabled *Parent Container* FrNmChannelIdentifiers

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* true

*Multiplicity* 0..1

*Default value* false *Post-Build Variant* false

*Scope / Dependency* scope: local

*Configuration* 

*Value* 

*Class* 

109 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

AUTOSAR CP R19-11

segment (one PDU)

dynamic segment (one PDU)

NM-Data in dynamic segment

and NM-Data in static segment

static segment and NM-Data in

VARIANT-POST-BUILD

dynamic segment

dynamic segment (separate

segment (separate PDU)

*Pre-compile time* X VARIANT-PRE-COMPILE

dependency: only available if FrNmPnEnabled == true

*Description* This parameter is used to enable or disable SourceNodeIdentifier support

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

<span id="page-109-0"></span>*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Channel identifier configured for the respective instance of the NM.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This parameter defines if this channel shall provide the synchronization point indication to the NM Interface.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

The FrNmChannelHandle shall be encoded in the FrNmRxPduId

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

parameter which is passed to FrNm\_RxIndication() function called by the

*Multiplicity* 

*Class* 

*Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrNm\_00085 :** 

*Parent Container* FrNmChannelIdentifiers

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrNm\_00021 :** 

*Parent Container* FrNmChannelIdentifiers

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrNm\_00013 :**  *Name* FrNmChannelHandle *Parent Container* FrNmChannelIdentifiers

FrIf.

*Type* Symbolic name reference to [ FrIfCluster ]

*Name* FrNmSynchronizationPointEnabled

*Name* FrNmSourceNodeIdentifierEnabled

for a FrNm Channel.

110 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

*Scope / Dependency* scope: ECU

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrNm\_00070 :**  *Name* FrNmPnEraRxNSduRef *Parent Container* FrNmChannelIdentifiers

*Type* Reference to [ Pdu ]

*Scope / Dependency* scope: local

FrNmUserDataTxPdu 0..1

*Container Name Multiplicity Scope / Dependency* 

*Included Containers* 

*SWS Item* **ECUC\_FrNm\_00014 :** 

*Parent Container* FrNmChannelIdentifiers

*Name* FrNmComMNetworkHandleRef

ComMChannelId.

*Type* Symbolic name reference to [ ComMChannel ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to a global Pdu. The SduRef is required for every FrNm

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

FrNmRxPdu 1..\* This container describes the FlexRay NM RX PDU:s. FrNmTxPdu 0..4 This container describes the FlexRay NM TX PDU:s.

is enabled.

Channel, because ERA is reported per channel.

*Pre-compile time* X VARIANT-PRE-COMPILE

dependency: only available if FrNmPnEraCalcEnabled == true

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

> This optional container is used to configure the UserNm PDU. This container is only available if FrNmComUserDataSupport

*Description* This reference points to the unique channel defined by the ComMChannel

and provides access to the unique channel index value in

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: It must be unique for each NM instance within one ECU.

111 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

+destination

+destination

FrNmTxPduRef : EcucReferenceDef *(from FrNmChannelConfig)*

FrNmRxPduRef : EcucReferenceDef *(from FrNmChannelConfig)*

FrNmTxUserDataPduRef : EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 *(from FrNmChannelConfig)*

FrNmChannelHandle :EcucReferenceDef requiresSymbolicNameValue = true *(from FrNmChannelConfig)*

+reference

+subContainer +destination

+reference

+reference

FrNmComMNetworkHandleRef : EcucReferenceDef requiresSymbolicNameValue = true *(from FrNmChannelConfig)*

FrNmChannelIdentifiers : EcucParamConfContainerDef

FrNmTxPdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 4 *(from FrNmChannelConfig)*

FrNmRxPdu : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* *(from FrNmChannelConfig)*

+subContainer

*SWS Item* **ECUC\_FrNm\_00010 :** 

*Parent Container* FrNmChannelIdentifiers

*SWS Item* **ECUC\_FrNm\_00027 :**  *Name* FrNmRxPduContainsData

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrNm\_00026 :**  *Name* FrNmRxPduContainsVote

*Type* EcucBooleanParamDef

*Container Name* FrNmRxPdu

*Parent Container* FrNmRxPdu

*Scope / Dependency* scope: local

*Parent Container* FrNmRxPdu

+subContainer

FrNmUserDataTxPdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1 *(from FrNmChannelConfig)*

+reference

+reference

*Description* This container describes the FlexRay NM RX PDU:s.

*Description* This parameter defines if the PDU contains NM Data.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This parameter defines if the PDU contains NM Vote information.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME

<span id="page-111-0"></span>*(from FrNmChannelConfig)*

**10.4.5 FrNmRxPdu**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

112 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

AUTOSAR CP R19-11

Pdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from EcucPdu)* FrIfCluster : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 *(from FrIf)*

ComMChannel : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 *(from ComM)*

+destination

+destination

*Post-build time* X VARIANT-POST-BUILD

It is used for referring to the FlexRay Interface receive function.

It must be consistent with the value configured in the FlexRay Interface. This ID is used for the combined reception of NM Vote and NM Data or for the reception of the NM Vote if NM Data is received in a separate PDU.

AUTOSAR ECU Configuration Specification. This reference will be used by

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* PDU identifier configured for the respective FlexRay Channel.

ImplementationType: PduIdType

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* The reference to a PDU in the global PDU structure described in the

the FrIf module to derive the PDU Id.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This container describes the FlexRay NM TX PDU:s.

or FrNm\_TxConfirmation().

*Scope / Dependency* scope: local

*Name* FrNmRxPduId *Parent Container* FrNmRxPdu

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*No Included Containers* 

<span id="page-112-0"></span>**10.4.6 FrNmTxPdu**

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Name* FrNmRxPduRef *Parent Container* FrNmRxPdu

*SWS Item* **ECUC\_FrNm\_00012 :** 

*Type* Reference to [ Pdu ]

*SWS Item* **ECUC\_FrNm\_00009 :** 

*Parent Container* FrNmChannelIdentifiers

*SWS Item* **ECUC\_FrNm\_00018 :**  *Name* FrNmTxConfirmationPduId

*Container Name* FrNmTxPdu

*Parent Container* FrNmTxPdu

*SWS Item* **ECUC\_FrNm\_00025 :** 

113 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

*Description* Handle Id used by the Lower Layer when calling FrNm\_TriggerTransmit()

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameted defines if the PDU contains NM Data.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This parameted defines if the PDU contains NM Vote information.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* The reference to a PDU in the global PDU structure described in the

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

derive the PDU Id that is defined by the FrIf module.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

AUTOSAR ECU Configuration Specification. This reference is used to

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Parent Container* FrNmTxPdu

*Scope / Dependency* scope: local

*Parent Container* FrNmTxPdu

*Scope / Dependency* scope: local

*Name* FrNmTxPduRef *Parent Container* FrNmTxPdu

*SWS Item* **ECUC\_FrNm\_00024 :**  *Name* FrNmTxPduContainsData

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrNm\_00023 :**  *Name* FrNmTxPduContainsVote

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrNm\_00011 :** 

*Type* Reference to [ Pdu ]

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

114 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

<span id="page-114-0"></span>**10.4.7 FrNmUserDataTxPdu**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-114-1"></span>**10.5Published parameters**

**10.6Configuration constraints**

recommended for FlexRay NM:

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrNm\_00057 :**  *Name* FrNmTxUserDataPduRef *Parent Container* FrNmUserDataTxPdu

*Type* Reference to [ Pdu ]

*SWS Item* **ECUC\_FrNm\_00055 :**  *Container Name* FrNmUserDataTxPdu *Parent Container* FrNmChannelIdentifiers

*SWS Item* **ECUC\_FrNm\_00056 :**  *Name* FrNmTxUserDataPduId *Parent Container* FrNmUserDataTxPdu

*Description* This optional container is used to configure the UserNm PDU. This

*Description* This parameter defines the Handle ID of the NM User Data I-PDU.

*Link time* -- *Post-build time* --

*Description* Reference to the NM User Data I-PDU in the global PDU collection.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X All Variants

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

container is only available if FrNmComUserDataSupport is enabled.

115 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

 NM\_REPEAT\_MESSAGE\_TIME = 0 (conditions: (1) startup of all applications is completed as soon as the FlexRay communication is started and (2) node

<span id="page-114-2"></span>For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

**[SWS\_FrNm\_00069]** ⌈The following configuration constraints are conditionally

detection is not required in the FlexRay NM-cluster)

1 2 3 4 5 6

 FrNmReadySleepCnt = 0 (condition: bus communication is always shut down at the end of the NM Repetition Cycle in all nodes within the same FlexRay NM-

The following examples require FlexRay knowledge that is not described in the examples (e.g. the definition of a minislot). The [FlexRay Communications System](#page-13-6) 

Assume an example network of five nodes with the respective IDs of 1, 2, 3, 4 and 5

Node 1 Node 2 Node 3 Node 4 Node 5

The FlexRay Schedule allots 5 slots in the static segment and 6 (mini)slots in the dynamic segment as shown in [Figure 10-2](#page-115-3) [\(unterhalb\)](#page-115-3). To keep the example simple the nodes are assigned static numerically equivalent to the node numbers, e.g., Node

1 is sending in static Slot 1, Node2 is sending in static slot 2 and so on.

Slot 1 Slot 2 Slot 3 Slot 4 Slot 5 Minislot

cluster, even in presence of race conditions) ⌋ ( )

<span id="page-115-1"></span>[Specifications, V2.1](#page-13-6) [\(\[6\]\)](#page-13-6) contain the necessary information.

**10.7.1 Example of Bus-Schedule with NM-Vote PDUs**

as shown in [Figure 10-1](#page-115-2) [\(unterhalb\)](#page-115-2).

<span id="page-115-2"></span>Figure 10-1 Example of five Node Network

<span id="page-115-3"></span>Figure 10-2 Example of Bus Schedule

[10-3](#page-116-1) [\(Seite 117\)](#page-116-1).

<span id="page-115-0"></span>**10.7Examples**

116 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

Node 2 and 5 transmit their NM-Vote in the static segment, while the three remaining nodes 1, 3 and 4 transmit their NM-Vote in the dynamic segment as shown in [Figure](#page-116-1) 

Frame Header Frame Payload (Data) Frame Trailer (CRC) Static Segment Dynamic Segment

Static Segment

<sup>5</sup> #8 <sup>5</sup>

<sup>2</sup> <sup>1</sup> #2

NM votes of static segment

<span id="page-116-1"></span>Figure 10-3 Example of NM-Vote in dynamic and static segment

<span id="page-116-0"></span>Therefore every node will sent his vote twice.

segment [\(Figure 10-2](#page-115-3) [Seite 116\)](#page-115-3).

**10.7.2 Example of Bus Schedule with NM-Data PDUs**

<sup>2</sup> <sup>3</sup> <sup>2</sup> <sup>4</sup> <sup>2</sup>

<sup>2</sup> <sup>1</sup> <sup>2</sup> <sup>3</sup> <sup>2</sup> <sup>4</sup> <sup>2</sup>

2 1

#0

Cycle

#1

#3

#4

#5

#6

#7

117 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

This example uses the same setup as in the previous example [\(10.7.1\)](#page-115-1) – five nodes [\(Figure 10-1](#page-115-2) [Seite 116\)](#page-115-2), 5 slot in the static segment and 6 slots in the dynamic

NM vote of one cycle

Vote of Node # Frame Header Frame Payload (Data) Frame Trailer (CRC)

As three dynamic voters exist, the Voting Cycle will be 4 and is repeated, therefore, every four cycles (cycle 0-1-2-3 and 4-5-6-7 and so on). Notice that no NM-Vote will

In this example the Repetition Cycle is set to 2, which is twice the Voting cycle.

be transmitted in last cycle of the Voting Cycle as all nodes have already voted.

5

5

5

5

5

5

5

AUTOSAR CP R19-11

Dynamic Segment

NM vote of dyn. Seg.

Voting

Cycle

Repetition

Cyc

le

Five Node need to send their NM-Data, which leads to a Data Cycle of "8", as only 1,2,4,8,16,32 and 64 are allowed due the restriction of the FlexRay Cycle

[Figure 10-4](#page-117-0) [\(unterhalb\)](#page-117-0) shows that Node 1 will send its NM-Data in cycle 2, 10 and

305

As the Data Cycle is "8", all nodes will send their NM-Data only every 8 cycles.

<sup>2</sup> <sup>1</sup> D:2 #2

# NM-Vote of Node #

Frame Header Frame Payload (Data) Frame Trailer (CRC)

D:# NM-Data of Node #

<sup>2</sup> <sup>4</sup> <sup>2</sup>

5

5

5

5

5

5

5

<sup>2</sup> <sup>1</sup> <sup>2</sup> <sup>3</sup> <sup>2</sup> <sup>4</sup> <sup>2</sup>

2 1

multiplexing (see [SWS\\_FrNm\\_00195\)](#page-52-1).

2

<span id="page-117-0"></span>Figure 10-4 Example of Bus Schedule with NM-Data

#0

Cycle

#1

#3

#4

#5

#6

#7

so on. Node 2, 3, 4 and 5 will behave in a similar way.

<sup>5</sup> #8 <sup>5</sup>

Static Segment

118 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -

AUTOSAR CP R19-11

Dynamic Segment

D:1 D:4

3 D:3

D:5

D:2

Data

Cycle

<span id="page-118-0"></span>**11 Not applicable requirements**

SRS\_BSW\_00314, SRS\_BSW\_00333)

(SRS\_BSW\_00168, SRS\_BSW\_00423)

(SRS\_BSW\_00426)

(SRS\_BSW\_00427)

(SRS\_BSW\_00336)

SRS\_Nm\_02510)

**[SWS\_FrNm\_NA\_0]** ⌈This specification item references requirements that are not applicable, because it is no requirement against FrNm SWS or only against ECUC elements.⌋ (SRS\_BSW\_00334, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00341, SRS\_BSW\_00334, SRS\_Nm\_00044, SRS\_Nm\_00145, SRS\_Nm\_00146, and SRS\_Nm\_00148)

**[SWS\_FrNm\_NA\_1]** ⌈This specification item references requirements that are not applicable, because FrNm does not implement any interrupts, is not a driver or MCAL abstraction layer or has any direct access to OS. ⌋ (SRS\_BSW\_00375, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00347,

**[SWS\_FrNm\_NA\_2]** ⌈This specification item references requirements that are not applicable, because FrNm has no interdepencies to SW Components.⌋

**[SWS\_FrNm\_NA\_3]** ⌈This specification item references requirements that are not applicable, because FrNm does not share any data with other BSW.⌋

**[SWS\_FrNm\_NA\_4]** ⌈This specification item references requirements that are not applicable, because BSW module description template is not part of the FrNm SWS.⌋

**[SWS\_FrNm\_NA\_5]** ⌈This specification item references requirements that are not applicable, because FrNm does not have any shutdown functionality.⌋

**[SWS\_FrNm\_NA\_6]** ⌈This specification item references requirements that are not

**[SWS\_FrNm\_NA\_7]** ⌈The following requirements are not applicable to this specification, because they are either general BSW requirements, which apply to all BSW modules and not only especially to the FrNm module or they are not applicable at all.⌋ (SRS\_BSW\_00433, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00333, and

applicable, because FrNm does not report any DEM errors.⌋ (SRS\_BSW\_00417)

119 of 119 Document ID 28: AUTOSAR\_SWS\_FlexRayNetworkManagement - AUTOSAR confidential -