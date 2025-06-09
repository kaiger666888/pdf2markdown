Fixes for Partial Networking and

Rework of Partial Networking Fixes for Partial Networking

Harmonizing error sections Partial Networking extensions

Clarification for CAN FD usage Extended Wait Bus Sleep Handling Changed Document Status from

Removed obsolete elements Fixed documentation structure

Runtime Errors introduced

support and dependencies Transmission of additional NM

Introduction of Reliable TX

Improved post-build parameter

message on NM Coordinator Ready

API Harmonizations

Sleep Bit change

Confirmation

Node Detection Configuration per

PNC Shutdown

extensions

introduced

channel

Final to published

Header File Cleanup

Improved traceability

1 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Document Change History**

**Document Title** Specification of CAN Network

Management

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2022-11-24 R22-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 13

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

Clarification NM message

Clarification of configuration

Clarification NM timers while communication is disabled

Partial Network Handling

Const usage in APIs reworked

Rewording and improving Partial Networking Algorithm Requirements Remote Sleep Indication Timeout

Network Release handling during communication control clarified

Fixed Message Cycle Time Offset

Corrected Active Wakeup Handling

Removed chapter(s) on change

Coordinator Support improved

Support for Partial Networking

Immediate Transmission of NM-

Support of a coordinated shutdown with multiple connected gateways

Changed Signature of RxIndication

Support for Car Wakeup

and TriggerTransmit Faster NM wakeup

Partial Network Handling corrected

Start-up Handling from Prepare-Bus

Removed obsolete configuration

transmission start

dependencies

parameters

Improvements

handling corrected

Editorial changes

documentation

Sleep clarified

PDUs

Handling

**Document Change History**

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

2009-12-18 4.0.1 AUTOSAR

2 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

Nm User Data accessible through

Changed PDU handle ID exchange

No more instance specific CanNm

Merge CAN NM and Generic NM

Document meta information

Small layout adaptations made

configuration variant introduced Configurable NMPDU format

**Document Change History**

PduR

with CanIf

extended

introduced

Initial Release

MainFunction() APIs Legal disclaimer revised

Legal disclaimer revised

Post build and link-time

Passive mode introduced

Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2005-05-31 1.0 AUTOSAR

3 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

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

4 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

<span id="page-7-1"></span>(for limitations refer to chapter [4.1\)](#page-11-1). Its main purpose is to

<span id="page-7-0"></span>**1 Introduction and Functional Overview**

(CanNm).

network.

ready to sleep.

refer to [\[7\].](#page-9-4)

can only be used on CAN<sup>1</sup>

This document describes the concept, core functionality, configurable features, interfaces and configuration issues of the AUTOSAR CAN Network Management

The AUTOSAR CAN Network Management is a hardware independent protocol that

coordinate the transition between normal operation and bus-sleep mode of the

In addition to the core functionality configurable features are provided e.g. to implement a service to detect all present nodes or to detect if all other nodes are

The CAN Network Management (CanNm) function provides an adaptation between Network Management Interface (NmIf) and CAN Interface (CanIf) module. For a general understanding of the AUTOSAR Network Management functionality please

8 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

<sup>1</sup> This includes all in AUTOSAR specified CAN protocols like CAN 2.0, CAN FD or TT CAN.

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

*Description:*

**CanIf** Abbreviation for the CAN Interface

**EIRA** External and Internal Request Array

**CBV** Control Bit Vector **CWU** Car Wakeup

**ERA** External Request Array

**NM** Network Management **PNC** Partial Network Cluster **PNI** Partial Network Information **PNL** Partial Network Learning **SNI** Source Node Identifier

*Term Description:*

*Acronym/abb reviation:*

**PDU** 

**Repeat Message Request Bit Indication**

**transmission ability is disabled**

**Top-level PNC coordinator**

**Intermediate** 

**PN shutdown message**

**PNC coordinator**

module that are not included in the AUTOSAR glossary.

**CanNm** Abbreviation for CAN Network Management

the service CanNm\_DisableCommunication.

**PN filter mask** Vector of filter mask bytes defined by configuration container(s)

received Network Management PDU.

CanNmPnFilterMaskByte

coordinator is supported.

The glossary below includes acronyms and abbreviations relevant to the CanNm

This means that the Network Management PDU transmission has been disabled by

CanNm\_RxIndication finds the RptMsgRequest set in the Control Bit Vector of a

An ECU acts as top-level PNC coordinator for those PNCs which are actively coordinated on all assigned channels. This ECU has the PNC gateway functionality enabled. The top-level PNC coordinator triggers for those PNCs a synchronized

synchronized PNC shutdown is enabled. Note: For different PNCs it is possible to have different top-level PNC coordinators. But for the same PNC only one top-level

An ECU acts as intermediate PNC coordinator for those PNCs which are passively coordinated on at least one channel. This ECU has the PNC gateway functionality

PNC shutdown, if no other ECU in the network requests them and if the

enabled. The intermediate PNC coordinator forwards a synchronized PNC shutdown to active coordinated channels for PNCs which are passively

A top-level PNC coordinator transmit PN shutdown messages to indicate a

synchronized PNC shutdown across the PN topology. A PN shutdown message is as NM message which has PNSR bit in the control bit vector and all PNCs which

network. It processes PN shutdown message as usual NM messages.

coordinated, if the synchronized PNC shutdown is enabled. **PNC leaf node** A PNC leaf node is an ECU that acts not as a PNC coordinator at all in the

are indicated for a synchronized shutdown set to '1'.

9 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

<span id="page-9-0"></span>**3 Related documentation**

AUTOSAR\_SRS\_BSWGeneral.pdf

<span id="page-9-8"></span>[3] Requirements on Network Management AUTOSAR\_RS\_NetworkManagement.pdf

AUTOSAR\_SWS\_CANInterface.pdf

<span id="page-9-14"></span>[6] Specification of ECU Configuration

<span id="page-9-13"></span>[9] Specification of Standard Types

<span id="page-9-12"></span>[5] Specification of Communication Stack Types

AUTOSAR\_TPS\_ECUConfiguration.pdf

<span id="page-9-9"></span>[8] Specification of Communication Manager AUTOSAR\_SWS\_ComManager.pdf

AUTOSAR\_SWS\_StandardTypes.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_TPS\_SystemTemplate.pdf

<span id="page-9-2"></span>**3.2 Related standards and norms**

<span id="page-9-3"></span>**3.3 Related specification**

Not available.

<span id="page-9-11"></span>[12] Specification of Guide to Mode Management AUTOSAR\_EXP\_ModeManagementGuide.pdf

<span id="page-9-10"></span>[11] Specification of SystemTemplate

<span id="page-9-5"></span>[10] General Specification of Basic Software Modules

AUTOSAR\_SWS\_CommunicationStackTypes.pdf

<span id="page-9-4"></span>[7] Specification of Generic Network Management Interface AUTOSAR\_SWS\_NetworkManagementInterface.pdf

<span id="page-9-6"></span>[4] Specification of CAN Interface

<span id="page-9-7"></span>[1] General Requirements on Basic Software Modules

[2] Specification of the AUTOSAR Network Management Protocol

AUTOSAR\_PRS\_NetworkManagementProtocol.pdf

<span id="page-9-1"></span>**3.1 Input documents** 

10 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

AUTOSAR provides a General Specification on Basic Software modules [\[10\]](#page-9-5) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

BSW General), which is also valid for CAN Network Management.

required specification for CAN Network Management.

11 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

<span id="page-11-0"></span>**4 Constraints and assumptions**

channel of CanNm in one node.

<span id="page-11-3"></span><span id="page-11-2"></span>**4.2 Applicability to car domains**

above.

3. CanNm is only applicable for CAN[1](#page-7-1) systems.

example ECU that contains at least one CanNm cluster.

1. One channel of CanNm is associated with only one network management

cluster in one network. One network management cluster can have only one

2. One channel of CanNm is associated with only one network within the same

The [Figure 4-1](#page-11-3) presents an AUTOSAR Network Management stack within an

«module» :CanNm

«module» :CanIf

**Figure 4-1 AUTOSAR NM Stack on CAN**

The CanNm module can be applied to any car domain under limitations provided

«module» :Nm

<span id="page-11-1"></span>**4.1 Limitations**

ECU.

12 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

«derived\_generic\_interface» PduR\_CanNmRxIndication

«optional»

<span id="page-12-0"></span>**5 Dependencies to other modules**

CanNm\_Transmit «derived\_generic\_interface»

PduR\_CanNmTriggerTransmit

«optional»

CanIf\_Transmit

«realize»

«derived\_generic\_interface»

CAN Network Management (CanNm) mainly uses services of CAN Interface (CanIf [\[4\]\)](#page-9-6) and provides services to the Generic Network Management Interface (NmIf [\[7\]\)](#page-9-4).

> «derived\_generic\_interface» PduR\_CanNmTxConfirmation

> > «module» CanNm

**Figure 5-1 Dependencies to other modules**

«derived\_generic\_interface» CanNm\_Types Nm\_PrepareBusSleepMode Nm\_CarWakeUpIndication

«optional»

«realize» «mandatory» «optional»

Nm\_NetworkStartIndication CanNm Nm\_Types

«optional» «realize» «mandatory» «mandatory»

13 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

AUTOSAR CP R22-11

Det\_ReportError

«optional»

<span id="page-13-0"></span>**5.1 File Structure**

<span id="page-13-1"></span>**5.1.1 Code File Structure**

<span id="page-13-2"></span>**5.1.2 Header File Structure**

Tracer.⌋(SRS\_BSW\_00301)

is enabled.⌋ (SRS\_BSW\_00301)

(SRS\_BSW\_00301)

management types.⌋(SRS\_BSW\_00301)

14 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

Please refer to the chapter 5.1.6 Code file structure in "SWS\_BSWGeneral" [\[10\].](#page-9-5)

Please refer to the chapter 5.1.7 Header file structure in "SWS\_BSWGeneral" [\[10\].](#page-9-5)

Note: The following header files are indirectly included by ComStack\_Types.h

**[SWS\_CanNm\_00308]** ⌈Det.h shall be included for interfacing the Default Error

**[SWS\_CanNm\_00309]** ⌈NmStack\_Types.h shall be included for common network

**[SWS\_CanNm\_00326]** ⌈PduR\_CanNm.h shall be included if COM user data support

**[SWS\_CanNm\_00312]** ⌈CanIf.h shall be included for interfacing the CanIf.⌋

**[SWS\_CanNm\_00305]** ⌈ComStack\_Types.h shall be included.

 Std\_Types.h (for AUTOSAR standard types ) Platform\_Types.h (for platform specific types) ⌋ (SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00301)

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_00129

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_00091

SWS\_CanNm\_00166

SWS\_CanNm\_00088

SWS\_CanNm\_00157

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_00104, SWS\_CanNm\_00105

SWS\_CanNm\_00103, SWS\_CanNm\_00104, SWS\_CanNm\_00105, SWS\_CanNm\_00106, SWS\_CanNm\_00110, SWS\_CanNm\_00118

SWS\_CanNm\_00097, SWS\_CanNm\_00114, SWS\_CanNm\_00115, SWS\_CanNm\_00126,

SWS\_CanNm\_00150, SWS\_CanNm\_00153

SWS\_CanNm\_00064, SWS\_CanNm\_00065, SWS\_CanNm\_00066, SWS\_CanNm\_00193, SWS\_CanNm\_00194, SWS\_CanNm\_00446

SWS\_CanNm\_00052, SWS\_CanNm\_00069, SWS\_CanNm\_00071, SWS\_CanNm\_00156,

<span id="page-14-0"></span>**6 Requirements traceability**

RS\_Nm\_00043 Nm shall not prohibit bus traffic

RS\_Nm\_00044 The Nm shall be applicable to

mode.

other

Time

RS\_Nm\_00047 Nm shall provide a service to

RS\_Nm\_00048 Nm shall put the communication

RS\_Nm\_00050 The Nm shall provide the current state of Nm

RS\_Nm\_00051 Nm shall inform application when

RS\_Nm\_00052 The Nm interface shall signal to the

ready to sleep.

RS\_Nm\_00054 There shall be a deterministic time

RS\_Nm\_00137 Nm shall perform communication

RS\_Nm\_00142 Nm shall provide a mechanism to limit its bus load.

RS\_Nm\_00144 Nm shall support communication

RS\_Nm\_00145 On a properly configured node, Nm

RS\_Nm\_00146 The Nm shall tolerate a time jitter

ECUs

clusters of up to 64 ECUs

number of Nm messages

shall tolerate a loss of a predefined

of Nm messages in one or more

behavior.

RS\_Nm\_00045 Nm shall provide services to

RS\_Nm\_00046 It shall be possible to trigger the

with Nm not being initialized

coordinate shutdown of Nmclusters independently of each

startup of all Nodes at any Point in

request to keep the bus awake and a service to cancel this request.

controller into sleep mode if there

application that all other ECUs are

from the point where all nodes agree to go to bus sleep to the point where bus is switched off.

system error handling for errors that have impact on the Nm

is no bus communication

Nm state changes occur.

different types of communication systems which are in the scope of Autosar and support a bus sleep

**Requirement Description Satisfied by**

15 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

SWS\_CanNm\_00099, SWS\_CanNm\_00124,

SWS\_CanNm\_00014, SWS\_CanNm\_00111, SWS\_CanNm\_00112, SWS\_CanNm\_00113, SWS\_CanNm\_00119, SWS\_CanNm\_00120,

SWS\_CanNm\_00013, SWS\_CanNm\_00159, SWS\_CanNm\_00328, SWS\_CanNm\_00351,

SWS\_CanNm\_00151, SWS\_CanNm\_00152,

SWS\_CanNm\_00072, SWS\_CanNm\_00161

SWS\_CanNm\_00170, SWS\_CanNm\_00173, SWS\_CanNm\_00176, SWS\_CanNm\_00178

SWS\_CanNm\_00104, SWS\_CanNm\_00105

SWS\_CanNm\_00088

SWS\_CanNm\_00127

SWS\_CanNm\_00121

SWS\_CanNm\_00510

SWS\_CanNm\_00074

SWS\_CanNm\_00132

SWS\_CanNm\_00133

SWS\_CanNm\_00153

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

RS\_Nm\_00149 The timing of Nm shall be configurable.

RS\_Nm\_00151 The Network Management

RS\_Nm\_00152 The specification and

Nm cluster

RS\_Nm\_00153 The Network Management shall

RS\_Nm\_00154 The Network Management API

RS\_Nm\_02503 The Nm API shall optionally give

RS\_Nm\_02505 The Nm shall optionally set the

message

RS\_Nm\_02508 Every node shall have a node

RS\_Nm\_02509 The Nm interface shall signal to the

RS\_Nm\_02511 It shall be possible to configure the

RS\_Nm\_02512 The Nm shall give the possibility to

active Nm node

RS\_Nm\_02513 Nm shall provide functionality

RS\_Nm\_02514 It shall be possible to group

Clusters

RS\_Nm\_02515 Nm shall offer a generic possibility

management related

RS\_Nm\_02506 The Nm API shall give the

RS\_Nm\_00150 Specific features of the Network

Management shall be configurable

algorithm shall allow any node to integrate into an already running

implementation shall be split-up into a communication system independent and communication

optionally provide a possibility to

shall be independent from the

the possibility to send user data

local node identifier to the Nm-

identifier of the sender

unique in the Nm-cluster.

not ready to sleep anymore.

enable or disable the network

which enables upper layers to control the sleep mode.

networks into Nm Coordination

to run other Nms than the

communication configured for an

possibility to read the source node

identifier associated with it that is

application that at least one ECU is

Network Management of a node so that it does not contribute to the cluster shutdown decision.

system dependent parts.

detect present nodes

communication bus

16 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

SWS\_CanNm\_00130, SWS\_CanNm\_00187, SWS\_CanNm\_00226, SWS\_CanNm\_00280

SWS\_CanNm\_00409, SWS\_CanNm\_00410, SWS\_CanNm\_00411, SWS\_CanNm\_00413, SWS\_CanNm\_00414, SWS\_CanNm\_00444, SWS\_CanNm\_00502, SWS\_CanNm\_00503, SWS\_CanNm\_00511, SWS\_CanNm\_00518

SWS\_CanNm\_00045, SWS\_CanNm\_00413, SWS\_CanNm\_00414, SWS\_CanNm\_00511,

SWS\_CanNm\_00333, SWS\_CanNm\_00410, SWS\_CanNm\_00411, SWS\_CanNm\_00502,

SWS\_CanNm\_00045, SWS\_CanNm\_00519

SWS\_CanNm\_00074, SWS\_CanNm\_00075,

SWS\_CanNm\_00461, SWS\_CanNm\_00504

SWS\_CanNm\_00045, SWS\_CanNm\_00111, SWS\_CanNm\_00112, SWS\_CanNm\_00113,

SWS\_CanNm\_00518

SWS\_CanNm\_00503

SWS\_CanNm\_00444

SWS\_CanNm\_00128

SWS\_CanNm\_00501

SWS\_CanNm\_00521

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_00045

SWS\_CanNm\_00045

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

AUTOSAR-Nms RS\_Nm\_02516 All AUTOSAR Nm instances shall

Networking on CAN

RS\_Nm\_02517 CanNm shall support Partial

RS\_Nm\_02519 The Nm Control Bit Vector shall

RS\_Nm\_02527 Nm shall implement a filter

the ECU

buses

RS\_Nm\_02528 Nm shall provide a service which

Nm messages.

RS\_Nm\_02535 The Nm coordination shall support

RS\_Nm\_02536 Nm shall provide functionality to

RS\_Nm\_02537 The Nm Coordinator shall be able

RS\_Nm\_02540 The Nm Control Bit Vector shall

RS\_Nm\_02541 Nm shall define a common layout of Nm messages.

PNC is released

RS\_Nm\_02544 Nm shall forward the indication of a PN shutdown message

RS\_Nm\_02547 Nm shall be able to propagate and

RS\_Nm\_02548 Nm shall be able to propagate and

(optional)

RS\_Nm\_02549 Nm shall offer interfaces to

Networking on Ethernet

evaluate the need for Partial Networking Learning (optional)

level PNC coordinator or intermediate PNC coordinator

Request and indicate Repeat

evaluate the need for synchronized PNC shutdown in the role of a top-

RS\_Nm\_02542 The Nm of the top-level PNC

RS\_Nm\_02546 UdpNm shall support Partial

network.

Information) bit.

support the Nm Coordinator functionality including Bus synchronization on demand

contain a PNI (Partial Network

messages that are not relevant for

allows for instantaneous sending of

the coordination of nested sub-

start-up without requesting the

to abort the coordinated shutdown

contain a PN shutdown request bit.

coordinator shall set the PN shutdown request bit if a least one

algorithm dropping all Nm

17 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

Message Request (optional) SWS\_CanNm\_00119, SWS\_CanNm\_00120,

RS\_Nm\_02550 FrNm shall support Partial

RS\_Nm\_02561 Nm shall support Partial Networking

ERA

RS\_Nm\_02567 Nm shall support a global

channels

RS\_Nm\_02571 Nm shall handle requests for

RS\_Nm\_02572 Nm shall transmit requests for

NM-PDU

RS\_Nm\_02573 Nm shall handle retransmission of NM-PDUs

RS\_Nm\_02574 Nm shall provide a confirmation

SRS\_BSW\_00010 The memory consumption of all

platforms.

SRS\_BSW\_00160 Configuration files of AUTOSAR

SRS\_BSW\_00168 SW components shall be tested by

SRS\_BSW\_00170 The AUTOSAR SW Components

SRS\_BSW\_00172 The scheduling strategy that is built

API in the Basis-SW

state PNC bit vector

RS\_Nm\_02562 Nm shall support channel-specific storage of IRA

RS\_Nm\_02563 Nm shall calculate the combined

RS\_Nm\_02564 Nm shall calculate the status of the

RS\_Nm\_02565 Nm shall communicate EIRA and

RS\_Nm\_02566 Nm shall support channel-specific configuration for ERA

using dedicated APIs

Networking on FlexRay

partial network request status EIRA

external partial network requests

ERA requests to the upper layers

configuration for EIRA over all

synchronized PNC shutdown

synchronized PNC shutdown as

API to indicate the transmission

Basic SW Modules shall be documented for a defined configuration for all supported

Basic SW module shall be readable for human beings

a function defined in a common

shall provide information about their dependency from faults, signal qualities, driver demands

inside the Basic Software Modules shall be compatible with the strategy used in the system

SWS\_CanNm\_00121

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_00517

SWS\_CanNm\_00514

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00000

SWS\_CanNm\_NA\_00000

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_00515, SWS\_CanNm\_00516,

SWS\_CanNm\_00513, SWS\_CanNm\_00519, SWS\_CanNm\_00520, SWS\_CanNm\_00521, SWS\_CanNm\_00522, SWS\_CanNm\_00523, SWS\_CanNm\_91005, SWS\_CanNm\_91006

SWS\_CanNm\_00502

18 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

SWS\_CanNm\_00326

SWS\_CanNm\_00244

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_91002, SWS\_CanNm\_NA\_00006

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_00352

SWS\_CanNm\_00305

SWS\_CanNm\_00192, SWS\_CanNm\_00195, SWS\_CanNm\_00352, SWS\_CanNm\_00507

SWS\_CanNm\_00305

SWS\_CanNm\_00305, SWS\_CanNm\_00308, SWS\_CanNm\_00309, SWS\_CanNm\_00312,

SRS\_BSW\_00301 All AUTOSAR Basic Software

SRS\_BSW\_00323 All AUTOSAR Basic Software

SRS\_BSW\_00330 It shall be allowed to use macros

SRS\_BSW\_00331 All Basic Software Modules shall

SRS\_BSW\_00334 All Basic Software Modules shall

the meta data

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00341 Module documentation shall

SRS\_BSW\_00343 The unit of time for specification

SRS\_BSW\_00345 BSW Modules shall support pre-

SRS\_BSW\_00348 All AUTOSAR standard types and

header file

SRS\_BSW\_00350 All AUTOSAR Basic Software

SRS\_BSW\_00351 Encapsulation of compiler specific

SRS\_BSW\_00353 All integer type definitions of target

SRS\_BSW\_00357 For success/failure of an API call a

type header

defined

API

SRS\_BSW\_00369 All AUTOSAR Basic Software

SRS\_BSW\_00377 A Basic Software Module can

SRS\_BSW\_00383 The Basic Software Module

physical time unit

compile configuration

Modules shall allow the

methods to map objects

information

Modules shall only import the

Modules shall check passed API

instead of functions where source code is used and runtime is critical

strictly separate error and status

provide an XML file that contains

contains all needed informations

and configuration of Basic SW modules shall be preferably in

constants shall be placed and organized in a standard type

enabling/disabling of detection and reporting of development errors.

and compiler specific scope shall be placed and organized in a single

standard return type shall be

Modules shall not return specific development error codes via the

return a module specific types

specifications shall specify which

SRS\_BSW\_00312 Shared code shall be reentrant SWS\_CanNm\_NA\_00008

necessary information

parameters for validity

19 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00007

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00007

SWS\_CanNm\_NA\_00008

other configuration files from other modules they use at least in the

specifications shall specify at least in the description which other

configuration and conditions for

configuration parameters that are defined for the same object

specifications shall specify the scope of the configuration

specifications shall specify the supported configuration classes for changing values and multiplicities for each parameter/container

a separate segment and shall be

specifications shall specify for each parameter/container whether it supports different values or

multiplicity in different configuration

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

initialized shall be configurable

SW-C shall report error events only after the Dem is fully operational.

parameter is implemented as const

specifications shall list all configuration parameter

SRS\_BSW\_00389 Containers shall have names SWS\_CanNm\_NA\_00008

SRS\_BSW\_00392 Parameters shall have a type SWS\_CanNm\_NA\_00008 SRS\_BSW\_00393 Parameters shall have a range SWS\_CanNm\_NA\_00008

description SRS\_BSW\_00384 The Basic Software Module

SRS\_BSW\_00386 The BSW shall specify the

modules they require

detecting an error

SRS\_BSW\_00388 Containers shall be used to group

SRS\_BSW\_00390 Parameter content shall be unique within the module

SRS\_BSW\_00394 The Basic Software Module

SRS\_BSW\_00395 The Basic Software Module

SRS\_BSW\_00396 The Basic Software Module

SRS\_BSW\_00403 The Basic Software Module

sets

parameters

dependencies

SRS\_BSW\_00399 Parameter-sets shall be located in

SRS\_BSW\_00406 A static status variable denoting if a

SRS\_BSW\_00416 The sequence of modules to be

SRS\_BSW\_00417 Software which is not part of the

SRS\_BSW\_00419 If a pre-compile time configuration

loaded after the code

20 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00000

SWS\_CanNm\_NA\_00003

SWS\_CanNm\_NA\_00004

SWS\_CanNm\_NA\_00003

SWS\_CanNm\_NA\_00005

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00000

SWS\_CanNm\_NA\_00000

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00000

SWS\_CanNm\_NA\_00008

SWS\_CanNm\_NA\_00007

SWS\_CanNm\_NA\_00007

SWS\_CanNm\_NA\_00007

SWS\_CanNm\_NA\_00007

it should be placed into a separate

information is done within the Dem

interfaces shall be describable with the means of the SW-C Template

template shall provide means to model the defined trigger

conditions of schedulable objects

documented in the BSW module

main processing functions for read/receive and write/transmit

requirements from other modules

Autosar Application Software shall

SRS\_BSW\_00453 BSW Modules shall be harmonized SWS\_CanNm\_NA\_00008

SRS\_BSW\_00458 Classification of production errors SWS\_CanNm\_NA\_00007

return a Std\_ReturnType

parameter of category

DATA\_REFERENCE shall be

order to harmonize BSW Modules

shall have unique requirement Id /

production errors and extended

detection of production errors - the ability to heal from previously

software components shall be invoked by the Basis SW

consistency of data which is shared

c-file

SRS\_BSW\_00422 Pre-de-bouncing of error status

SRS\_BSW\_00423 BSW modules with AUTOSAR

SRS\_BSW\_00425 The BSW module description

SRS\_BSW\_00426 BSW Modules shall ensure data

SRS\_BSW\_00427 ISR functions shall be defined and

SRS\_BSW\_00432 Modules should have separate

data path

SRS\_BSW\_00448 Module SWS shall not contain

SRS\_BSW\_00454 An alternative interface without a

available.

SRS\_BSW\_00456 A Header file shall be defined in

SRS\_BSW\_00457 Callback functions of Application

SRS\_BSW\_00462 All Standardized Autosar Interfaces

production errors

production errors

SRS\_BSW\_00470 Execution frequency of production error detection

number

SRS\_BSW\_00466 Classification of extended

SRS\_BSW\_00469 Fault detection and healing of

SRS\_BSW\_00471 Do not cause dead-locks on

SRS\_BSW\_00449 BSW Service APIs used by

between BSW modules

description template

21 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

SWS\_CanNm\_00035, SWS\_CanNm\_00091, SWS\_CanNm\_00132, SWS\_CanNm\_00133, SWS\_CanNm\_00138, SWS\_CanNm\_00153, SWS\_CanNm\_00159, SWS\_CanNm\_00333, SWS\_CanNm\_00351, SWS\_CanNm\_00510

SWS\_CanNm\_NA\_00007

SWS\_CanNm\_NA\_00002

SWS\_CanNm\_NA\_00002

SWS\_CanNm\_NA\_00002

SWS\_CanNm\_NA\_00008

detected production errors

errors with the same root cause.

SRS\_BSW\_00473 Classification of transient faults SWS\_CanNm\_NA\_00007 SRS\_BSW\_00478 Timing limits of main functions SWS\_CanNm\_NA\_00008

SRS\_BSW\_00488 Classification of security events SWS\_CanNm\_NA\_00002 SRS\_BSW\_00489 Reporting of security events SWS\_CanNm\_NA\_00002 SRS\_BSW\_00490 List possible security events SWS\_CanNm\_NA\_00002

SRS\_BSW\_00472 Avoid detection of two production

SRS\_BSW\_00483 BSW Modules shall handle buffer alignments internally

SRS\_BSW\_00491 Specification of trigger conditions and context data

SRS\_BSW\_00492 Reporting of security events during

SRS\_BSW\_00495 If tracing is enabled, all AUTOSAR

Basic Software Modules should allow tracing its entry and exit

Details about the SRS Requirements can be found in AUTOSAR General

Requirements on Basic Software Modules [\[1\]](#page-9-7) and AUTOSAR Requirements on Basic

startup

points.

Software, Module NM [\[3\].](#page-9-8)

SRS\_BSW\_00493 Definition of security event ID symbols

22 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

<span id="page-22-0"></span>**7 Functional specification**

<span id="page-22-1"></span>**7.1 Coordination algorithm**

within the communication system.

please refer to the AUTOSAR SWS ComM [\[8\].](#page-9-9)

otherwise it shall transmit no Network Management PDUs.⌋()

of view of one single node in the network management cluster.⌋()

following two key-requirements:

RS\_Nm\_00149)

API specification chapter 8).

follows:

23 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Note**: An UML state chart of the AUTOSAR CanNm state machine from point of view of one single node in the network management cluster can be found in detail in the

The AUTOSAR CanNm is based on decentralized direct network management strategy, which means that every network node performs activities self-sufficient depending on the Network Management PDUs only that are received or transmitted

The AUTOSAR CanNm algorithm is based on periodic Network Management PDUs, which are received by all nodes in the cluster via broadcast transmission. Reception of Network Management PDUs indicates that sending nodes want to keep the network management cluster awake. If any node is ready to go to the Bus-Sleep Mode, it stops sending Network Management PDUs, but as long as Network Management PDUs from other nodes are received, it postpones transition to the Bus-Sleep Mode. Finally, if a dedicated timer elapses because no Network Management PDUs are received anymore, every node initiates transition to the Bus-Sleep Mode.

If any node in the network management cluster requires bus-communication, it can wake-up the network management cluster from the Bus-Sleep Mode by transmitting Network Management PDUs. For more details concerning wakeup procedure itself

The main concept of the AUTOSAR CanNm algorithm can be defined by the

**[SWS\_CanNm\_00087]** ⌈Every network node in a CanNm cluster shall transmit periodic Network Management PDUs as long as it requires bus-communication;

**[SWS\_CanNm\_00088]** ⌈If CanNmStayInPbsEnabled is disabled and bus communication in a CanNm cluster is released and there are no Network Management PDUs on the bus for a configurable amount of time determined by CanNmTimeoutTime + CanNmWaitBusSleepTime (both configuration parameters) transition into the Bus-Sleep Mode shall be performed.⌋(RS\_Nm\_00054,

The overall state machine of the AUTOSAR CanNm algorithm can be defined as

**[SWS\_CanNm\_00089]** ⌈The AUTOSAR CanNm state machine shall contain states, transitions and triggers required for the AUTOSAR CanNm algorithm seen from point

**Note**: State transitions have to be performed latest within the next main function.

In the following chapter operational modes of the AUTOSAR CanNm algorithm are

**[SWS\_CanNm\_00092]** ⌈The AUTOSAR CanNm shall contain three operational

**[SWS\_CanNm\_00093]** ⌈Changes of the AUTOSAR CanNm operational modes shall

**[SWS\_CanNm\_00091**] ⌈When CanNm\_GetState is called CanNm shall return the

**[SWS\_CanNm\_00094]** ⌈The Network Mode shall consist of three internal states:

<span id="page-23-3"></span>**[SWS\_CanNm\_00314]** ⌈When the Network Mode is entered from Bus-Sleep, by

<span id="page-23-2"></span>**[SWS\_CanNm\_00315]** ⌈When the Network Mode is entered from Prepare Bus-Sleep

<span id="page-23-4"></span>**[SWS\_CanNm\_00096]** ⌈When the Network Mode is entered, the CanNm module

**[SWS\_CanNm\_00097]** ⌈When the Network Mode is entered, CanNm shall notify the upper layer of the new current operational mode by calling the callback function

<span id="page-23-5"></span>**[SWS\_CanNm\_00098]** ⌈At successful reception of a Network Management PDU (call of CanNm\_RxIndication) in the Network Mode, the CanNm module shall restart

<span id="page-23-6"></span>**[SWS\_CanNm\_00099]** ⌈At successful transmission of a Network Management PDU (call of CanNm\_TxConfirmation with E\_OK) in the Network Mode, the CanNm module

Mode, by default, the CanNm module shall enter the Repeat Message State.⌋()

be notified to the upper layer by means of callback functions.⌋()

current NM state and mode.⌋(RS\_Nm\_00050, SRS\_BSW\_00483)

default, the CanNm module shall enter the Repeat Message State.⌋()

the NM-Timeout Timer if PDU transmission ability is enabled.⌋()

shall restart the NM-Timeout Timer.⌋(RS\_Nm\_00151)

<span id="page-23-0"></span>**7.2 Operational Modes**

modes visible at the module's interface:

Prepare Bus-Sleep Mode

described in detail.

Network Mode

<span id="page-23-1"></span>**7.2.1 Network Mode**

 Repeat Message State Normal Operation State Ready Sleep State⌋()

shall start the NM-Timeout Timer.⌋()

Nm\_NetworkMode**.**⌋(RS\_Nm\_00051)

Bus-Sleep Mode⌋()

24 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Note:** If CanNmImmediateTxConfEnabled is enabled it is assumed that each Network Management PDU transmission request results in a successful Network

<span id="page-24-4"></span>**[SWS\_CanNm\_00206]** ⌈The CAN NM module shall reset the NM-Timeout Timer

**[SWS\_CanNm\_00147]** ⌈If CanNm\_PassiveStartUp is called in the Network Mode, the

<span id="page-24-0"></span>**[SWS\_CanNm\_00380]** ⌈If function CanNm\_PnLearningRequest is called on a channel where CanNmDynamicPncToChannelMappingEnabled is set to TRUE and CanNm is in the Network Mode the CanNm module shall set the Repeat Message Bit and the Partial Network Learning Bit in the CBV to 1 on this channel and change to or restart

<span id="page-24-1"></span>**[SWS\_CanNm\_00381]** ⌈If the bits Partial Network Learning and Repeat Message Request both are received with value 1 on a channel where CanNmDynamicPncToChannelMappingEnabled is set to TRUE and CanNm is in the Network Mode, then CanNm shall set the Partial Network Learning Bit in the CBV to

**Note:** Restart in **[\[SWS\\_CanNm\\_00380\]](#page-24-0)** or **[\[SWS\\_CanNm\\_00381\]](#page-24-1)** means that CanNm is already in Repeat Message State and then a complete re-entry of the

For nodes that are not in passive mode (refer to chapter [7.9.3\)](#page-39-0) the Repeat Message State ensures, that any transition from Bus-Sleep or Prepare Bus-Sleep to the Network Mode becomes visible to the other nodes on the network. Additionally, it ensures that any node stays active for a minimum amount of time. It can be used for

**[SWS\_CanNm\_00100]** ⌈When the Repeat Message State is entered the CanNm module shall (re-)start transmission of Network Management PDUs unless passive

<span id="page-24-2"></span>**[SWS\_CanNm\_00101]** ⌈When the NM-Timeout Timer expires in the Repeat

<span id="page-24-3"></span>**[SWS\_CanNm\_00193]** ⌈When the NM-Timeout Timer expires in the Repeat Message State the CanNm module shall report CANNM\_E\_NETWORK\_TIMEOUT to the

**[SWS\_CanNm\_00102]** ⌈The network management state machine shall stay in the Repeat Message State for a configurable amount of time determined by the CanNmRepeatMessageTime (configuration parameter); after that time the CanNm

Message State, the CanNm module shall (re-)start the NM-Timeout Timer.⌋()

CanNm module shall not execute this service and shall return E\_NOT\_OK.⌋()

1 on this channel and change to or restart the Repeat Message State.⌋()

Repeat Message State has to be performed once.

mode is enabled and/or communication is disabled.⌋ ()

module shall leave the Repeat Message State.⌋()

Management PDU transmission.

the Repeat Message State.⌋()

**7.2.1.1 Repeat Message State**

detection of present nodes.

DET.⌋ (RS\_Nm\_00137)

every time it is started or restarted.⌋()

25 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**[SWS\_CanNm\_00103]** ⌈When Repeat Message State is left and if the network has been requested (see [SWS\\_CanNm\\_00104\)](#page-29-2), the CanNm module shall enter the

**[SWS\_CanNm\_00106]** ⌈When Repeat Message State is left and if the network has been released (see [SWS\\_CanNm\\_00105\)](#page-29-3), the CanNm module shall enter the Ready

**[SWS\_CanNm\_00107]** ⌈If CanNmNodeDetectionEnabled is set to TRUE CanNm shall

**[SWS\_CanNm\_00137]** ⌈If the service CanNm\_RepeatMessageRequest is called in Repeat Message State, Prepare Bus-Sleep Mode or Bus-Sleep Mode, the CanNm

**[SWS\_CanNm\_00382]** ⌈If CanNmDynamicPncToChannelMappingEnabled is set to TRUE CanNm shall clear the Partial Network Learning Bit when leaving the Repeat

The Normal Operation State ensures that any node can keep the network

**[SWS\_CanNm\_00116]** ⌈When the Normal Operation State is entered from Ready Sleep State, the CanNm module shall start transmission of Network Management

**Note**: If passive mode is enabled or the Network Management PDU transmission ability has been disabled no NM PDUs are transmitted, therefore no action is

<span id="page-25-0"></span>**[SWS\_CanNm\_00117]** ⌈When the NM-Timeout Timer expires in the Normal

<span id="page-25-1"></span>**[SWS\_CanNm\_00194]** ⌈When the NM-Timeout Timer expires in the Normal Operation State the CanNm module shall report CANNM\_E\_NETWORK\_TIMEOUT to the

**[SWS\_CanNm\_00118]** ⌈When the network is released and the current state is Normal Operation State, the CanNm module shall enter the Ready Sleep state (refer

**[SWS\_CanNm\_00119]** ⌈If CanNmNodeDetectionEnabled is set to TRUE and Repeat Message Request Bit is received in the Normal Operation State, the CanNm module

Operation State, the CanNm module shall (re-)start the NM-Timeout Timer.⌋()

clear the Repeat Message Bit when leaving the Repeat Message State.⌋()

module shall not execute the service and return E\_NOT\_OK.⌋()

management cluster awake as long as the network is requested.

Normal Operation State.⌋(RS\_Nm\_00047)

Sleep State.⌋(RS\_Nm\_00047)

**7.2.1.2 Normal Operation State**

Message State.⌋()

PDUs.⌋()

required.

DET. ⌋ (RS\_Nm\_00137)

to [SWS\\_CanNm\\_00105\)](#page-29-3).⌋(RS\_Nm\_00047)

26 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

shall enter the Repeat Message State.⌋(RS\_Nm\_00153, RS\_Nm\_02549)

**[SWS\_CanNm\_00120]** ⌈If CanNmNodeDetectionEnabled is set to TRUE and function CanNm\_RepeatMessageRequest is called in the Normal Operation State, the CanNm module shall enter the Repeat Message State.⌋(RS\_Nm\_00153, RS\_Nm\_02549)

**[SWS\_CanNm\_00121]** ⌈If CanNmNodeDetectionEnabled is set to TRUE and function CanNm\_RepeatMessageRequest is called in the Normal Operation State the CanNm

The Ready Sleep State ensures that any node in the network management cluster waits with transition to the Prepare Bus-Sleep Mode as long as any other node keeps

**[SWS\_CanNm\_00108]** ⌈When the Ready Sleep State is entered from Repeat Message State or Normal Operation State, the CanNm module shall stop

**Note**: If passive mode is enabled no NM PDUs are transmitted, therefore no action is

**Note**: If passive mode is disabled in some cases NM PDUs have to be transmitted in Ready Sleep State to grant a synchronized shutdown in the network, e.g. re-

<span id="page-26-1"></span>**[SWS\_CanNm\_00109]** ⌈When the NM-Timeout Timer expires in the Ready Sleep

**[SWS\_CanNm\_00110]** ⌈When the network is requested and the current state is the Ready Sleep State, the CanNm module shall enter Normal Operation State (refer to

**[SWS\_CanNm\_00111]** ⌈If CanNmNodeDetectionEnabled is set to TRUE and Repeat Message Request Bit is received in the Ready Sleep State, the CanNm module shall

**[SWS\_CanNm\_00112]** ⌈If CanNmNodeDetectionEnabled is set to TRUE and function CanNm\_RepeatMessageRequest is called in the Ready Sleep State, the CanNm module shall enter the Repeat Message State.⌋(RS\_Nm\_00153, RS\_Nm\_02549)

**[SWS\_CanNm\_00113]** ⌈If CanNmNodeDetectionEnabled is set to TRUE and function CanNm\_RepeatMessageRequest is called in Ready Sleep State the CanNm module

State, the CanNm module shall enter the Prepare Bus-Sleep Mode.⌋ ()

enter the Repeat Message State.⌋(RS\_Nm\_00153, RS\_Nm\_02549)

shall set the Repeat Message Bit.⌋(RS\_Nm\_00153, RS\_Nm\_02549)

module shall set the Repeat Message Bit.⌋(RS\_Nm\_00153, RS\_Nm\_02549)

**7.2.1.3 Ready Sleep State**

required.

the network management cluster awake.

transmission of PN shutdown messages.

[SWS\\_CanNm\\_00104\)](#page-29-2).⌋ (RS\_Nm\_00047)

<span id="page-26-0"></span>**7.2.2 Prepare Bus-Sleep Mode**

transmission of Network Management PDUs.⌋()

27 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

The purpose of the Prepare Bus-Sleep Mode is to ensure that all nodes have time to stop their network activity before the Bus-Sleep Mode is entered. In Prepare Bus-Sleep Mode the bus activity is calmed down (i.e. queued messages are transmitted in order to make all Tx-buffers empty) and finally there is no activity on the bus in the

**[SWS\_CanNm\_00114]** ⌈When Prepare Bus-Sleep Mode is entered, the CanNm module shall notify the upper layer by calling

**[SWS\_CanNm\_00115]** ⌈If CanNmStayInPbsEnabled is disabled CanNm shall stay in the Prepare Bus-Sleep Mode for a configurable amount of time determined by the CanNmWaitBusSleepTime (configuration parameter); after that time the Prepare Bus-Sleep Mode shall be left and the Bus-Sleep Mode shall be entered.⌋(RS\_Nm\_00051)

Note: This requirement implicitly contains that if CanNmStayInPbsEnabled is enabled CanNm will never be left due to a timeout, i.e. CanNm will stay in Prepare Bus-Sleep Mode until either ECU goes to Power Off or any restart reason applies (e.g. see

**[SWS\_CanNm\_00124]** ⌈At successful reception of a Network Management PDU in the Prepare Bus-Sleep Mode, the CanNm Module shall enter the Network Mode; by default the CanNm Module shall enter the Repeat Message State (refer to

**[SWS\_CanNm\_00123]** ⌈When the network is requested in the Prepare Bus-Sleep Mode, the CanNm module shall enter the Network Mode; by default the CanNm

**[SWS\_CanNm\_00122]** ⌈When the network has been requested (see [SWS\\_CanNm\\_00104\)](#page-29-2) in the Prepare Bus-Sleep Mode and the CanNm module has entered Network Mode and if CanNmImmediateRestartEnabled (configuration parameter) is set to TRUE, the CanNm module shall transmit a Network

**Rationale**: Other nodes in the cluster are still in Prepare Bus-Sleep Mode; in the exceptional situation described above transition into the Bus-Sleep Mode shall be

Caused by the transmission offset for Network Management PDUs in CanNm, the transmission of the first Network Management PDU in Repeat Message State can be delayed significantly. In order to avoid a delayed re-start of the network the

**Note**: If CanNmImmediateRestartEnabled is set to TRUE and a wake-up line is used, a burst of Network Management PDUs occurs if all network nodes get a network

avoided and bus-communication shall be restored as fast as possible.

transmission of a Network Management PDU can be requested immediately.

Module shall enter the Repeat Message State (refer to [SWS\\_CanNm\\_00315\)](#page-23-2).⌋()

Prepare Bus-Sleep Mode.

following requirements).

Management PDU.⌋()

request in Prepare Bus-Sleep Mode.

Nm\_PrepareBusSleepMode.⌋(RS\_Nm\_00051)

[SWS\\_CanNm\\_00315\)](#page-23-2).⌋(RS\_Nm\_00151)

28 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

The purpose of the Bus-Sleep Mode is to reduce power consumption in the node when no messages are to be exchanged. The communication controller is switched into the sleep mode, respective wakeup mechanisms are activated and finally power

If CanNmStayInPbsEnabled is disabled and a configurable amount of time determined by the CanNmTimeoutTime + CanNmWaitBusSleepTime (both configuration parameters) is identically configured for all nodes in the network management cluster, all nodes in the network management cluster that are coordinated with use of the AUTOSAR NM algorithm perform the transition into the Bus-Sleep Mode at

**Note:** The parameters CanNmTimeoutTime and CanNmWaitBusSleepTime should have the same values within all network nodes of the network management cluster. Depending on the specific implementation, transition into the Bus-Sleep Mode takes place exactly or approximately at the same time; time jitter for this transition depends

 NM-task cycle time (if tasks are not synchronized with a global time), Network Management PDU waiting time in the Tx-queue (if transmission

In the best case only oscillator's drift should be taken into account for a configurable amount of time determined by the value CanNmTimeoutTime +

**[SWS\_CanNm\_00126]** ⌈When Bus-Sleep Mode is entered, except by default at initialization, the CanNm module shall notify the upper layer by calling the callback

**[SWS\_CanNm\_00127]** ⌈When the CanNm module successfully receives a Network Management PDU (call of CanNm\_RxIndication) in the Bus-Sleep Mode, the CanNm module shall notify the upper layer by calling the callback function

**Rationale**: To avoid race conditions and state inconsistencies between Network and Mode Management, CanNm will not automatically perform the transition from Bus-Sleep Mode to Network Mode. CanNm will only inform the upper layers which have to make the wake-up decision. Network Management PDU reception in Bus-Sleep Mode must be handled depending on the current state of the ECU shutdown/startup

confirmation is made immediately after transmit request).

consumption is reduced to the adequate level in the Bus-Sleep Mode.

internal clock precision (oscillator's drift),

CanNmWaitBusSleepTime (both configuration parameters).

function Nm\_BusSleepMode.⌋(RS\_Nm\_00051)

Nm\_NetworkStartIndication**.**⌋(RS\_Nm\_00151)

<span id="page-28-0"></span>**7.2.3 Bus-Sleep Mode**

approximately the same time.

on the following factors:

process.

29 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**[SWS\_CanNm\_00336]** ⌈When the CanNm module successfully receives a Network Management PDU (call of CanNm\_RxIndication) in the Bus-Sleep Mode, the CanNm

module shall report the error CANNM\_E\_NET\_START\_IND to the DET.⌋()

**[SWS\_CanNm\_00128]** ⌈If CanNm\_PassiveStartUp is called in the Bus-Sleep Mode or Prepare Bus-Sleep Mode, the CanNm module shall enter the Network Mode; by

**Note:** In the Prepare Bus-Sleep Mode and Bus-Sleep Mode is assumed that the

**[SWS\_CanNm\_00129]** ⌈When the network is requested in Bus-Sleep Mode, the CanNm module shall enter the Network Mode; by default the CanNm module shall enter the Repeat Message State (refer to [SWS\\_CanNm\\_00314](#page-23-3) and

Network states (i.e. 'requested' and 'released') are two additional states of the AUTOSAR CanNm state machine that exist in parallel to the state machine. Network states denote, whether the software components need to communicate on the bus (the network state is then 'requested'); or whether the software components don't have to communicate on the bus (the bus network state is then 'released'); note that if the network is released an ECU may still communicate because some other ECU

<span id="page-29-2"></span>**[SWS\_CanNm\_00104]** ⌈The function call CanNm\_NetworkRequest shall request the network. I.e. the CanNm module shall change network state to 'requested'.⌋

<span id="page-29-3"></span>**[SWS\_CanNm\_00105]** ⌈The function call CanNm\_NetworkRelease shall release the network. I.e. the CanNm module shall change network state to 'released'.⌋

**[SWS\_CanNm\_00141]** ⌈If the initialization of the CanNm module (CanNm\_Init) is successful, the CanNm module shall set the Network Management State to Bus-

**Note:** The CanNm module should be initialized after CanIf is initialized and before

**[SWS\_CanNm\_00143]** ⌈When initialized, by default, the CanNm module shall set the

default the CanNm module shall enter the Repeat Message State (refer to

[SWS\\_CanNm\\_00314](#page-23-3) and [SWS\\_CanNm\\_00315\)](#page-23-2).⌋ (RS\_Nm\_02536)

network is released, unless bus communication is explicitly requested.

[SWS\\_CanNm\\_00104\)](#page-29-2).⌋(RS\_Nm\_00046)

(RS\_Nm\_00045, RS\_Nm\_00047, RS\_Nm\_02513)

(RS\_Nm\_00045, RS\_Nm\_00047, RS\_Nm\_02513)

any other network management service is called.

<span id="page-29-0"></span>**7.3 Network states**

still request the network.

<span id="page-29-1"></span>**7.4 Initialization**

network state to 'released'⌋()

the Bus-Sleep Mode.⌋()

Sleep Mode.⌋()

30 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**[SWS\_CanNm\_00144]** ⌈When initialized, by default, the CanNm module shall enter

**[SWS\_CanNm\_00060]** ⌈The function CanNm\_Init shall select the active configuration set by means of a configuration pointer parameter being passed (see

<span id="page-30-4"></span>**[SWS\_CanNm\_00061]** ⌈If CanNmGlobalPnSupport is set to TRUE and CanNm is initialized (call of CanNm\_Init) then CanNm shall stop the NM Message Tx Timeout

**[SWS\_CanNm\_00023]** ⌈During initialization the CanNm module shall deactivate the

**Note:** If CanNmPassiveModeEnabled is set to TRUE the CanNm Message Cycle is not needed, because no Network Management PDUs are transmitted by such nodes.

**[SWS\_CanNm\_00025]** ⌈During initialization the CanNm module shall set each byte

<span id="page-30-3"></span>**[SWS\_CanNm\_00085]** ⌈During initialization the CanNm module shall set the Control

**[SWS\_CanNm\_00511]** ⌈If CanNmSynchronizedPncShutdownEnabled is set to TRUE, the CanNm module shall consider transmission of PN shutdown message as inactive

**[SWS\_CanNm\_00146]** ⌈The AUTOSAR CanNm algorithm shall be processor independent, which means; it shall not rely on any processor specific hardware support and thus shall be realizable on any processor architecture that is in the

**[SWS\_CanNm\_00500]** ⌈During initialization and if CanNmPnEnabled is TRUE, the

CanNm module shall set each byte of the PNC bit vector to 0x00.⌋()

after initialization .⌋(RS\_Nm\_02517, RS\_Nm\_02519)

**[SWS\_CanNm\_00033]** ⌈ After initialization the CanNm module shall stop the transmission of Network Management PDUs by stopping the Message Cycle

[8.3.1\)](#page-54-1).⌋()

Timer.⌋()

Timer.⌋()

bus load reduction.⌋()

of the user data to 0xFF.⌋()

Bit Vector to 0x00.⌋()

<span id="page-30-0"></span>**7.5 Execution**

scope of AUTOSAR.⌋()

<span id="page-30-2"></span>**7.5.2 Timing parameters** 

<span id="page-30-1"></span>**7.5.1 Processor architecture**

31 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**[SWS\_CanNm\_00246]** ⌈The configuration parameter CanNmTimeoutTime shall

determine the AUTOSAR CanNm timing parameter NM-Timeout Time.⌋()

**[SWS\_CanNm\_00247]** ⌈The configuration parameter CanNmRepeatMessageTime shall determine the AUTOSAR CanNm timing parameter Repeat Message Time.⌋()

**[SWS\_CanNm\_00248]** ⌈The configuration parameter CanNmWaitBusSleepTime shall

**[SWS\_CanNm\_00249]** ⌈The configuration parameter CanNmRemoteSleepIndTime shall determine the AUTOSAR CanNm timing parameter Remote Sleep Indication

The figure below shows the format of the Network Management PDU for an example with 8 bytes where Source Node Identifier (SNI) is located in the first byte and the Control Bit Vector (CBV) at the second byte, user data is used and partial network is enabled. User data range is located between the system bytes and the PNC bit

**Figure 7-1 Network Management PDU Format Example**

**[SWS\_CanNm\_00074]** ⌈The location of the Source Node Identifier shall be configurable by means of CanNmPduNidPosition to Byte 0, Byte 1, or off.⌋

**Note**: Setting the CanNmPduNidPosition to off means that in the NM PDU no space is occupied by the Source Node Identifier. Hence one more byte is available for user

**[SWS\_CanNm\_00075]** ⌈The location of the Control Bit Vector shall be configurable

Setting the CanNmPduCbvPosition to off means that in the NM PDU no space is

 The location of the PNC bit vector is configurable by means of NmPncBitVectorOffset and NmPncBitVectorLength of the corresponding NMchannel. The location of the PNC bit vector is placed after the system bytes

occupied by the CBV. Hence one more byte is available for user data.

by means of CanNmPduCbvPosition to Byte 0, Byte 1, or off.⌋(RS\_Nm\_02541)

(CBV and SNI) and within the PduLength of the NM-PDU.

Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0

determine the AUTOSAR CanNm timing parameter Wait Bus-Sleep Time.⌋()

<span id="page-31-0"></span>**7.6 Network Management PDU Structure** 

Byte 7 PNC bit vector - byte 3 Byte 6 PNC bit vector - byte 2 Byte 5 PNC bit vector - byte 1 Byte 4 PNC bit vector - byte 0 Byte 3 User data 1 Byte 2 User data 0 Byte 1 Control Bit Vector Byte 0 Source Node Identifier

(RS\_Nm\_02505, RS\_Nm\_02541)

data or PNC bit vector.

**Note**:

Time.⌋()

vector:

32 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**[SWS\_CanNm\_00501]** ⌈The remaining bytes not assigned to Nm System Bytes or

**Note:** According to [\[11\]](#page-9-10) (TPS\_SYST\_03069, TPS\_SYST\_03070, TPS\_SYST\_03071, TPS\_SYST\_03072) the use and location of user data is configurable. If user data is used, the user data is placed within the PduLength of the NM-PDU and does not

functionaliy is enabled (CanNmPnEnabled is set to TRUE) and user data is used, the user data range is exclusively located either between the system bytes and the PNC bit vector or between the PNC bit vector and the end of the NM-PDU. The length of

- If the user data range resides between the system bytes and the PNC bit

vector, then the length of the user data range is determined by the difference

difference of the NM-PDU length and the position/index of the last byte of the

- If the user data range resides between the PNC bit vector and the end of the NM-PDU, then the length of the user data range is determined by the

**Note**: The length of the Network Management PDU is defined by the PduLength parameter in the "global" ECUC module ([EcuC003\_Conf], see Ecu Configuration

Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0

**Figure 7-2 Control Bit Vector**

0: NM message does not contain synchronized Partial Network shutdown

1: NM message does contain synchronized Partial Network shutdown request

NM Coordinat or Sleep Ready Bit

Reserved

PN Shutdown Request Bit

Repeat Message Request

overlap with the range of system bytes or PNC bit vector. If partial network

user data range has to be calculated according to the following restrictions:

of the PNC bit vector offset and the length of the system bytes.

PNC bit vector (defined by PNC bit offset + PNC bit vector length) If partial network functionaliy is disabled (CanNmPnEnabled is set to FALSE) and user data is used, the user data range is determined by the difference of NM-PDU length

The figure below describes the format of the Control Bit Vector:

Active Wakeup Bit

Note: Bits 1 and 2 were used in R3.2 as NM Coordinator ID (Low Bit)

0: Node has not woken up the network (passive wakeup) 1: Node has woken up the network (active Wakeup)

**[SWS\_CanNm\_00045]** ⌈The Control Bit Vector shall consist of

0: Repeat Message State not requested 1: Repeat Message State requested

Partial Network Learnin g Bit

and the length of the system bytes.

Partial Network Informat ion Bit

Bit 0: Repeat Message Request Bit

for at least one PNC Bit 3: NM Coordinator Sleep Bit

request

Bit 4 Active Wakeup Bit

Bit 1: PN Shutdown Request Bit (PNSR)

specification).

CBV Reserv ed

PNC bit vector shall be available for User Data.⌋(RS\_Nm\_02541)

33 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

0: Start of synchronized shutdown is not requested by main coordinator 1: Start of synchronized shutdown is requested by main coordinator

Bit 5 Partial Network Learning Bit (PNL)

0: PNC Learning is not requested 1: PNC Learning is requested Bit 6 Partial Network Information Bit (PNI)

Bit 2 and 7 are reserved for future extensions

[SWS\\_CanNm\\_00085\)](#page-30-3).

off.⌋ (RS\_Nm\_02503)

ActiveWakeupBit in the CBV.⌋()

<span id="page-33-1"></span>**7.7.1 Transmission**

(RS\_Nm\_02511)

<span id="page-33-0"></span>**7.7 Communication Scheduling**

CanNmPassiveModeEnabled is FALSE.

Management PDUs periodically.⌋ ()

Network Management PDU transmission ability is enabled.

the CBV.⌋()

RS\_Nm\_02547, RS\_Nm\_02548, RS\_Nm\_02549)

0: NM PDU contains no Partial Network request information 1: NM PDU contains Partial Network request information

0: Disabled / Reserved for future usage⌋ (RS\_Nm\_02519, RS\_Nm\_02540,

**Note**: The CBV is initialized with 0x00 during initialization (also refer to

**[SWS\_CanNm\_00013]** ⌈The CanNm module shall set the Source Node Identifier with the configuration parameter CanNmNodeId unless CanNmPduNidPosition is set to

**[SWS\_CanNm\_00401]** ⌈If the CanNm performs a state change from Bus Sleep Mode or Prepare Bus Sleep Mode to Network Mode due to a call to CanNm\_NetworkRequest (i.e. due to an active wakeup) and CanNmActiveWakeupBitEnabled is TRUE, the CanNm shall set the ActiveWakeupBit in

**[SWS\_CanNm\_00402]** ⌈If the CanNm module leaves the Network Mode and CanNmActiveWakeupBitEnabled is TRUE, the CanNm module shall clear the

**Note**: The transmission mechanisms described in this chapter are only relevant if the

<span id="page-33-2"></span>**[SWS\_CanNm\_00072]** ⌈The Network Management PDUs transmission capability shall be configurable by means of CanNmPassiveModeEnabled (see chapter [10.2\)](#page-80-2).⌋

**Note**: The transmission mechanisms described in this chapter are only relevant if

**[SWS\_CanNm\_00237]** ⌈The CanNm module shall provide the periodic transmission mode. In this transmission mode the CanNm module shall send Network

34 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**[SWS\_CanNm\_00238]** ⌈The CanNm module shall optionally provide the periodic transmission mode with bus load reduction. In this transmission mode the CanNm

The periodic transmission mode is used in "Repeat Message State" and "Normal Operation State". Periodic transmission mode with bus load reduction is only

**Note**: The periodic transmission mode is used in the "Repeat Message State" and

The periodic transmission mode with bus load reduction is only used, in the "Normal

**[SWS\_CanNm\_00071]** ⌈The immediate transmission confirmation mechanism shall be configurable by means of the CanNmImmediateTxConfEnabled (see [10.2\)](#page-80-2).⌋

**Note**: The immediate transmission confirmation mechanism is used for systems

**Rationale**: If the bus access is completely regulated through an offline system design tool, the actual transmit confirmation to inform the Nm about a successful transmission can be regarded as redundant. Since the maximum arbitration time is known it is acceptable to immediately raise the confirmation at the transmission

Moreover, implementation of superfluous actual transmission confirmation in such a system only for one NM message would mean a significant performance loss regarding the execution time of the overall CAN Interface/Driver layer making the

transmission of NM PDU shall be delayed by CanNmMsgCycleOffset after entering the

<span id="page-34-0"></span>**[SWS\_CanNm\_00334]** ⌈When entering the Repeat Message State from Bus Sleep Mode or Prepare Bus Sleep Mode because of CanNm\_NetworkRequest() (active

wakeup) and if CanNmImmediateNmTransmissions is greater zero, the NM PDUs shall be transmitted using CanNmImmediateNmCycleTime as cycle time. The transmission of the first NM PDU shall be triggered as soon as possible. After the transmission the Message Cycle Timer shall be reloaded with CanNmImmediateNmCycleTime. The

**[SWS\_CanNm\_00006]** ⌈If Normal Operation State is entered from Ready Sleep

<span id="page-34-2"></span>**[SWS\_CanNm\_00005]** ⌈If the Repeat Message State is not entered via CanNm\_NetworkRequest OR CanNmImmediateNmTransmissions is zero the

CanNmMsgCycleOffset shall not be applied in this case.⌋ ()

State the transmission of NM PDUs shall be started immediately.⌋()

"Normal Operation State" if the bus load reduction mechanism is disabled.

Operation State" if the bus load reduction mechanism is enabled.

which don't want to use the actual confirmation from the CanIf.

module shall transmit Network Management PDUs due to a specific algorithm.⌋()

available in "Normal Operation State"

calculated time schedule inefficient.

repeat message state.⌋()

(RS\_Nm\_00142)

request time.

35 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

<span id="page-34-1"></span>**[SWS\_CanNm\_00454]** ⌈If CanNmPnHandleMultipleNetworkRequests is set to TRUE CanNm\_NetworkRequest shall trigger a state transition from Network Mode to Repeat

Message state. If PDU transmission ability is enabled the NM PDUs shall be

transmitted using CanNmImmediateNmCycleTime as cycle time. The transmission of the first NM PDU shall be triggered as soon as possible. After the transmission the Message Cycle Timer shall be reloaded with CanNmImmediateNmCycleTime. The

**Note**: CanNmImmediateNmTransmissions has to be greater zero in this case due to

**[SWS\_CanNm\_00335]** ⌈If NM PDUs shall be transmitted with CanNmImmediate-NmCycleTime (See **[\[SWS\\_CanNm\\_00334\]](#page-34-0)** and **[\[SWS\\_CanNm\\_00454\]](#page-34-1)**), CanNm shall ensure that CanNmImmediateNmTransmissions (including first immediate

transmission) with this timing are requested succesfully. If a transmission request to CanIf fails (E\_NOT\_OK is returned), CanNm shall retry the transmission request in the

**Note**: While transmitting NM PDUs using the CanNmImmediateNmCycleTime no other Nm PDUs shall be transmitted (i.e. the CanNmMsgCycleTime transmission cycle is

<span id="page-35-0"></span>**[SWS\_CanNm\_00512]** ⌈If transmission of Network Management PDUs has been started, the CanNm Message Cycle Timer expires and when CanNmSynchronizedPncShutdownEnabled is set to either FALSE or if set to TRUE and additionally the transmission of PN shutdown messages is inactive, then the CanNm

**Note**: If the function call of CanIf\_Transmit fails the Transmission Error handling

**[SWS\_CanNm\_00513]** ⌈If transmission of Network Management PDUs has been started, the CanNm Message Cycle Timer expires and when CanNmSynchronizedPncShutdownEnabled is set to TRUE and the transmission of PN shutdown messages is active, the transmission of this NM PDU shall be postponed

- NM-PDU transmitted as PN Shutdown message has to be sent immediately and therefore processing of cylic NM-PDUs transmitted with CanNmMsgCycleTime have to be delayed. In rare cases this could lead to a

- The NM timing has to consider that an NM message transmitted with CanNmMsgCycleTime may be delayed for more than one main function cycle time. Therefore, the following condition has to be fulfilled to tolerate multiple

(NmPnResetTime – CanNmMsgCycleTime) > n \* CanNmMainFunctionPeriod, where n denotes the number of tolerated delays before the PnResetTime expires, if no

module shall transmit a Network Management PDU by calling CanIf\_Transmit.⌋()

CanNmMsgCycleOffset shall not be applied in this case.⌋ ()

Afterwards CanNm shall continue transmitting NM PDUs using the

described in chapter [7.12](#page-46-1) informs the CanNm module.

to the next CanNm\_Mainfunction call.⌋( RS\_Nm\_02572)

delay of more than one main function cycle time.

delays of those NM Messages:

NM message is received.

ECUC\_CanNm\_00056.

next main function.

stopped).

**Note:**

CanNmMsgCycleTime.⌋ ()

36 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**[SWS\_CanNm\_00514]** ⌈ If the CanNm module has requested a transmission of a NM-PDU, CanNmSynchronizedPncShutdownEnabled is set to TRUE, the transmission of PN shutdown messages is active, CanNm\_TxConfirmation is called with result E\_NOT\_OK or the transmission request for this NM-PDU was not accepted (CanIf\_Transmit returned E\_NOT\_OK), then the CanNm module shall perform a retransmission of a NM-PDU for this NM-Channel in the next main function call.⌋(

- CanNm has to perform a retry transmission handling for a NM-PDU in the context of the main function calls, if the transmission of PN shutdown messages is active and if the transmission of this NM-PDU was not accepted or was not confirmed by the lower layer. The retry transmission requests should cover error cases, where the lower layer cannot transmit the Nm

- The dependency to a pending transmission confirmation indicated by the lower layer, should support reliable communication, e.g. ensure PN shutdown message was transmitted on the bus or avoid transmissions of outdated PN shutdown messages, if for example queueing in the lower layer is configured.

<span id="page-36-2"></span>**[SWS\_CanNm\_00040]** ⌈If the CanNm Message Cycle Timer expires the CanNm

<span id="page-36-3"></span>**[SWS\_CanNm\_00051]** ⌈If transmission of Network Management PDUs has been

If a NM PDU has been successfully received, the CanIf module will call the callback

**[SWS\_CanNm\_00035]** ⌈On the call of the callback function CanNm\_RxIndication, the CanNm module shall copy the data of the Network Management PDU referenced in

The transmission period of Network Management PDUs is usually determined by the timing parameter CanNmMsgCycleTime. This parameter has to be equal for all NM nodes which belong to a network management cluster. Without any action this would lead to a bus load which depends on the amount of members of the network management cluster. Even if bursts are prevented through a node specific timing parameter called CanNmMsgCycleOffset a mechanism is necessary which reduces the

stopped the CanNm module shall cancel the Message Cycle Timer.⌋ ()

the function parameter to an internal buffer.⌋ (SRS\_BSW\_00483)

bus load independently of the size of the network management cluster.

In order to achieve that the following two aspects have to be considered:

RS\_Nm\_02573)

messages.

<span id="page-36-0"></span>**7.7.2 Reception**

function CanNm\_RxIndication.

module shall restart with CanNmMsgCycleTime.⌋ ()

<span id="page-36-1"></span>**7.8 Bus Load Reduction Mechanism**

**Note:**

37 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

1. If a Network Management PDU is received the CanNm Message Cycle Timer is reloaded with the node specific timing parameter CanNmMsgReducedTime. The node specific time CanNmMsgReducedTime should be greater than *½* 

2. If a Network Management PDU is been transmitted the CanNm Message Cycle

Timer is reloaded with the network management cluster specific timing parameter

Only the two nodes with the smallest CanNmMsgReducedTime time transmit alternating Network Management PDUs on the network. If one of the nodes stops transmission, the node with the next smallest CanNmMsgReducedTime time will start to transmit Network Management PDUs. If there is only one node on the network that requires bus communication, one Network Management PDU per

The algorithm ensures that the bus load is limited to a maximum two Network

**[SWS\_CanNm\_00052]** ⌈The bus load reduction mechanism shall be statically configurable by means of the CanNmBusLoadReductionEnabled parameter (see

**[SWS\_CanNm\_00156]** ⌈When the Repeat Message State is entered from Bus-Sleep Mode, Prepare Bus-Sleep Mode, Normal Operation or Ready Sleep State the

**[SWS\_CanNm\_00157]** ⌈When the Normal Operation State is entered from Repeat Message State or Ready Sleep State and CanNmBusLoadReductionEnabled is TRUE

<span id="page-37-2"></span>**[SWS\_CanNm\_00069]** ⌈If the bus load reduction mechanism is globally enabled (CanNmBusLoadReductionEnabled is TRUE), for a particular network activated, PDU transmission ability is enabled and the function CanNm\_RxIndication is called for this network, the CanNm module shall restart the CanNm Message Cycle Timer with the

CanNm module shall deactivate the busload reduction.⌋(RS\_Nm\_00142)

the CanNm module shall activate the busload reduction.⌋(RS\_Nm\_00142)

node specific time CanNmMsgReducedTime*.*⌋(RS\_Nm\_00142)

CanNmMsgCycleTime and less than CanNmMsgCycleTime**.**

CanNmMsgCycleTime.

This leads to the following behavior:

CanNmMsgCycleTime is transmitted*.*

An example can be found in chapter [11.](#page-114-0)

[10.2\)](#page-80-2).⌋(RS\_Nm\_00142)

<span id="page-37-0"></span>**7.9 Additional features**

<span id="page-37-1"></span>**7.9.1 Detection of Remote Sleep Indication**

Management PDUs per CanNmMsgCycleTime.

38 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

The "Remote Sleep Indication" denotes a situation, where a node in Normal Operations States finds all other nodes in the cluster are ready to sleep (in Ready-

**[SWS\_CanNm\_00149]** ⌈Detection of remote sleep indication shall be statically configurable with use of the CanNmRemoteSleepIndEnabled switch (configuration

**[SWS\_CanNm\_00150]** ⌈If the CanNm module receives no Network Management PDUs in the Normal Operation State for a configurable amount of time determined by CanNmRemoteSleepIndTime (configuration parameter), the CanNm module shall call

With a call of Nm\_RemoteSleepIndication CanNm notifies the module Nm that all

**[SWS\_CanNm\_00151]** ⌈If Remote Sleep Indication has been previously detected and if a Network Management PDU is received in the Normal Operation State or Ready Sleep State again, the module CanNm shall call the callback function

**[SWS\_CanNm\_00152]** ⌈If Remote Sleep Indication has been previously detected and if Repeat Message State is entered from Normal Operation State or Ready Sleep State, the module CanNm shall call the callback function

With a call of Nm\_RemoteSleepCancellation CanNm notifies the module Nm that some nodes in the cluster are not ready to sleep anymore (the so-called 'Remote Sleep

**[SWS\_CanNm\_00154]** ⌈When the service CanNm\_CheckRemoteSleepIndication is called and the state is Bus-Sleep Mode, Prepare Bus-Sleep Mode or Repeat Message State the CanNm module shall not execute the service and shall return

**[SWS\_CanNm\_00158]** ⌈Support of NM user data shall be statically configurable

**[SWS\_CanNm\_00159]** ⌈When CanNm\_SetUserData is called the CanNm module shall set the Network Management user data for the Network Management PDUs

**[SWS\_CanNm\_00160]** ⌈When CanNm\_GetUserData is called CanNm module shall return the Network Management user data of the most recently received Network

with use of the CanNmUserDataEnabled switch (configuration parameter).⌋()

transmitted next on the bus.⌋ (RS\_Nm\_02503, SRS\_BSW\_00483)

Management PDU.⌋(RS\_Nm\_02504. SRS\_BSW\_00483)

nodes in the cluster are ready to sleep (the so-called 'Remote Sleep Indication').

Seep State). The node in Normal Operation State will still keep the bus awake.

the callback function Nm\_RemoteSleepIndication**.**⌋(RS\_Nm\_00052)

Nm\_RemoteSleepCancellation.⌋(RS\_Nm\_02509)

Nm\_RemoteSleepCancellation.⌋(RS\_Nm\_02509)

parameter).⌋()

Cancellation').

E\_NOT\_OK.⌋()

<span id="page-38-0"></span>**7.9.2 User Data**

39 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Note**: If user data is configured it will be sent for sure in Repeat Message State. In Normal Operation State it depends on the configuration of busload reduction whether

Alternatively to the usage of the CanNm APIs to set and get user data, CanNm may

**[SWS\_CanNm\_00328] ⌈**If CanNmComUserDataSupport is enabled and NM-PDU is not configured for triggered transmission in CanIf (CanIfTxPduTriggerTransmit set to FALSE) CanNm shall collect the NM User Data from the referenced NM I-PDU by calling PduR\_CanNmTriggerTransmit and combine the user data with the further NM bytes each time before it requests the transmission of the corresponding NM PDU.⌋

**Note:** In case of triggered transmission no data is needed at the transmission

Note: The transmission of outdated NM data can be avoided by not stopping the IPdu

CanNm\_TxConfirmation is called CanNm shall forward the transmission confirmation

**[SWS\_CanNm\_00332]** ⌈If CanNmComUserDataSupport is enabled and the number of available user data bytes does not match to the length of the referenced I-PDU an

In the Passive Mode the node is only receiving Network Management PDUs but not

**[SWS\_CanNm\_00161]** ⌈Passive Mode shall be statically configurable with use of the CanNmPassiveModeEnabled switch (configuration parameter).⌋ (RS\_Nm\_02511)

request, just the length is needed. The data will be collected within CanNm\_TriggerTransmit (see chapter [8.4.4](#page-73-0) [CanNm\\_TriggerTransmit\)](#page-73-0).

**[SWS\_CanNm\_00450]** ⌈If CanNmComUserDataSupport is enabled and PduR\_CanNmTriggerTransmit returns E\_NOT\_OK, the NM shall use the last

**[SWS\_CanNm\_00329]** ⌈If CanNmComUserDataSupport is enabled and

**[SWS\_CanNm\_00327]** ⌈If CanNmComUserDataSupport is enabled the API

user data is sent. In Ready Sleep State user data will not be sent.

**7.9.2.1 COM User Data**

(RS\_Nm\_02503)

use the COM to retrieve its user data.

transmitted value for NmUserData.⌋()

in COM used for NmUserData transmission.

error shall be reported at generation time.⌋()

transmitting any Network Management PDUs.

<span id="page-39-0"></span>**7.9.3 Passive Mode**

one ECU.

result to PduR by calling PduR\_CanNmTxConfirmation.⌋()

CanNm\_SetUserData shall not be available.⌋()

40 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Note:** Passive Mode has to be either enabled or disabled for all NM networks within

<span id="page-40-0"></span>**7.9.4 Network Management PDU Rx Indication**

CanNmStateChangeIndEnabled is TRUE).⌋(RS\_Nm\_00051)

<span id="page-40-1"></span>**7.9.5 State change notification**

<span id="page-40-2"></span>**7.9.6 Communication Control**

main function.⌋ (RS\_Nm\_02512)

the Remote Sleep Indication Detection.⌋()

(RS\_Nm\_02512)

parameter CanNmComControlEnabled.

**[SWS\_CanNm\_00037]** ⌈On the call of the callback function CanNm\_RxIndication, the CanNm module shall call the Nm callback function Nm\_PduRxIndication, if and only if

**[SWS\_CanNm\_00166]** ⌈All changes of the AUTOSAR CanNm states shall be notified to the upper layer by calling Nm\_StateChangeNotification if the callback Nm\_StateChangeNotification is enabled (configuration parameter

**Note:** Communication Control is statically configurable by the configuration

**[SWS\_CanNm\_00170]** ⌈If the service CanNm\_DisableCommunication is called the CanNm module shall disable the Network Management PDU transmission ability.⌋

**Note:** This behavior shall also be applied in Repeat Message State. Communication

<span id="page-40-5"></span>**[SWS\_CanNm\_00173]** ⌈When the Network Management PDU transmission ability is disabled, the CanNm module shall stop the CanNm Message Cycle Timer in order to

<span id="page-40-3"></span>**[SWS\_CanNm\_00174]** ⌈When the Network Management PDU transmission ability is

<span id="page-40-7"></span>**[SWS\_CanNm\_00175]** ⌈When the Network Management PDU transmission ability is disabled, the CanNm module shall stop the Remote Sleep Indication Detection.⌋()

<span id="page-40-6"></span>**[SWS\_CanNm\_00178]** ⌈When the Network Management PDU transmission ability is enabled, the transmission of NM PDUs shall be started latest within the next NM

<span id="page-40-4"></span>**[SWS\_CanNm\_00179]** ⌈When the Network Management PDU transmission ability is

<span id="page-40-8"></span>**[SWS\_CanNm\_00180]** ⌈If CanNmRemoteSleepIndEnabled is TRUE and the Network Management PDU transmission ability is enabled, the CanNm module shall re-start

Control feature does not influence the duration of the Repeat Message State.

stop the transmission of Network Management PDUs.⌋ (RS\_Nm\_02512)

disabled, the CanNm module shall stop the NM-Timeout Timer.⌋()

enabled, the CanNm module shall restart the NM-Timeout Timer.⌋()

CanNmPduRxIndicationEnabled (configuration parameter) is set to TRUE.⌋()

41 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**[SWS\_CanNm\_00181]** ⌈The service CanNm\_RequestBusSynchronization shall return

When having more than one coordinator connected to the same bus a special bit in the CBV, the *NmCoordinatorSleepReady* bit is used to indicate that the main coordinator requests to start shutdown sequence. The main functionality of the

**[SWS\_CanNm\_00341]** ⌈If CanNmCoordinatorSyncSupport is set to TRUE and CanNm has entered Network Mode or called Nm\_CoordReadyToSleepCancellation before it shall notify the Nm by calling Nm\_CoordReadyToSleepIndication on the first reception

**[SWS\_CanNm\_00348]** ⌈If CanNmCoordinatorSyncSupport is set to TRUE and CanNm called Nm\_CoordReadyToSleepIndication and is still in Network Mode it shall notify the Nm by calling Nm\_CoordReadyToSleepCancellation on the first reception of a NM PDU

**[SWS\_CanNm\_00342]** ⌈If CanNmCoordinatorSyncSupport is set to TRUE and the API CanNm\_SetSleepReadyBit is called CanNm shall set the "NM Coordinator Sleep ready

**[SWS\_CanNm\_00405]** ⌈The position of the Car Wakeup bit in the NM-PDU is defined by the configuration parameters CanNmCarWakeUpBytePosition and

**[SWS\_CanNm\_00406]** ⌈If the Car Wakeup bit within any received NM-PDU is 1, CanNmCarWakeUpRxEnabled is TRUE, and CanNmCarWakeUpFilterEnabled is FALSE CanNm shall call Nm\_CarWakeUpIndication and perform the standard Rx indication

**[SWS\_CanNm\_00407]** ⌈If CanNm\_GetPduData is called in the context of Nm\_CarWakeUpIndication and if CannNmNodeDetectionEnabled or CanNmUserDataEnabled or CanNmNodeIdEnabled is set to TRUE CanNm shall return

the PDU data of the PDU that causes the call of Nm\_CarWakeUpIndication.⌋()

of a NM PDU with the *NmCoordinatorSleepReady* bit (see CBV) set to 1. ⌋ ()

Bit" to the passed value and trigger a single Network Management PDU.⌋ ()

with the NmCoordinatorSleepReady bit (see CBV) set to 0.⌋ ()

E\_NOT\_OK if the Network Management PDU transmission ability is disabled.⌋()

<span id="page-41-0"></span>**7.9.7 Coordinator Synchronization Support**

algorithm is described in the Nm module.

<span id="page-41-1"></span>**7.10Car Wakeup**

<span id="page-41-2"></span>**7.10.1 Rx Path**

handling.⌋()

Wakeup request.

CanNmCarWakeUpBitPosition.⌋()

42 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Note**: This is required to enable the ECU to identify detail about the sender of the Car

**[SWS\_CanNm\_00408]** ⌈If CanNmCarWakeUpFilterEnabled is TRUE, the Car Wakeup bit within any received NM-PDU is 1, CanNmCarWakeUpRxEnabled is TRUE and the Node ID in the received NM-PDU is equal to CanNmCarWakeUpFilterNodeId the CanNm module shall call Nm\_CarWakeUpIndication and perform the standard Rx

**Note**: The Car Wakeup filter is necessary to realize sub gateways that only consider

The transmission of the Car Wakeup bit shall be handled by the application using the

**[SWS\_CanNm\_00409]** ⌈If the CanNmPnEnabled is FALSE, the CanNm shall not drop NM PDUs from further Rx Indication handling and the partial networking extensions

**[SWS\_CanNm\_00410]** ⌈If CanNmPnEnabled is TRUE, the PNI bit in the received NM-PDU is 0 and CanNmAllNmMessagesKeepAwake is TRUE, the CanNm module shall not drop NM PDUs from further Rx Indication handling omitting the extensions for partial

**Note**: This is required to enable the Gateway to stay awake on any kind of NM-PDU.

**[SWS\_CanNm\_00411]** ⌈If CanNmPnEnabled is TRUE, the PNI bit in the received NM-PDU is 0 and CanNmAllNmMessagesKeepAwake is FALSE, the CanNm module shall

**[SWS\_CanNm\_00502]** ⌈If CanNmPnEnabled is set to TRUE, the PNI bit in the received

then the CanNm module shall extract the PNC bit vector from the received NM-PDU according to the partial network configuration (NmPncBitVectorOffset and NmPncBitVectorLength of the corresponding NM-channel) and forward the PNC bit vector by calling Nm\_PncBitVectorRxIndication.⌋(RS\_Nm\_02517, RS\_Nm\_02527,

CanNmSynchronizedPncShutdownEnabled is set to TRUE and the PNSR bit is set

ignore the received NM-PDU.⌋ (RS\_Nm\_02517, RS\_Nm\_02527)

NM-PDU is set to 1 and one of the following pre-conditions is valid: CanNmSynchronizedPncShutdownEnabled is set to FALSE

An overview regarding the partial network cluster functionality can be found in

the Car Wakeup of the central Gateway to avoid wrong wakeups.

NM user data mechanism provided by the CanNm module.

Indication handling.⌋()

<span id="page-42-1"></span>**7.11Partial Networking**

<span id="page-42-2"></span>**7.11.1 Rx Handling of NM PDUs**

shall be disabled.⌋ (RS\_Nm\_02517)

to 0

RS\_Nm\_02565)

document Guide to Mode Management [\[12\].](#page-9-11)

networking.⌋ (RS\_Nm\_02517, RS\_Nm\_02527)

<span id="page-42-0"></span>**7.10.2 Tx Path**

43 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

Note: The PNSR bit shall be evaluated only if

<span id="page-43-0"></span>**[SWS\_CanNm\_00503]** ⌈If CanNmPnEnabled is set to TRUE and Nm\_PncBitVectorRxIndication was called, a received NM PDU shall only be

CanNmAllNmMessagesKeepAwake is required to enable a gateway to stay

 If PN availability was not confirmed by CanSM, all PNC requests are considered as relevant and therefore the Nm restarts the NM-Timeout Timer when receiving a NM-PDU. This is required to allow a malfunctioning partial network depending hardware (e.g. PN capable CAN transceiver) to shut down

 As consequence of **[\[SWS\\_CanNm\\_00503\]](#page-43-0)**, a NM PDU is not considered for further processing if not all messages shall keep the ECU awake and the PN

availability was confirmed but no relevant PNC bit vector was detected.

Byte 0 Byte 1 Byte 2 Byte 3 Byte 4 Byte 5 Byte 6 Byte 7

0x40 0x00 0xFF 0xFF 0x12 0x8E 0x80 0x01

For this example, four NmPnFilterMaskBytes are defined. The values of the PN filter

 NmPnFilterMaskByteIndex = 0 with NmPnFilterMaskByteValue = 0x01 NmPnFilterMaskByteIndex = 1 with NmPnFilterMaskByteValue = 0x97 NmPnFilterMaskByteIndex = 2 with NmPnFilterMaskByteValue = 0x00 NmPnFilterMaskByteIndex = 3 with NmPnFilterMaskByteValue = 0x00

CBV NID User Data PNC bit vector

CanNmSynchronizedPncShutdownEnabled is set to TRUE.

⌋(RS\_Nm\_02517, RS\_Nm\_02527)

awake on any kind of NM-PDU.

 CanNmPduCbvPosition = 0 CanNmPduNidPosition = 1 NmPncBitVectorOffset = 4 NmPncBitVectorLength = 4

synchronously with the remaining network.

Calculated length of user data range = 2

Byte 2 and Byte 3 of the NM PDU contain user data and Byte 4 to Byte 7 of the NM PDU contain the PNC bit vector:

**Figure 7-3 Example NM PDU containing relevant PNC bit vector**

mask are used according to the partial network design e.g:

**Note:**

**Example**:

considered for further processing under the following conditions: CanNmAllNmMessagesKeepAwake is set to TRUE OR

CanNm\_ConfirmPnAvailability has not been called yet OR

the output value of RelevantPncRequestDetectedPtr is set to TRUE

44 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Note:** The offset for the PNC bit vector is derived from the Nm module (NmPncBitVectorOffset). The PNC bit vector length is derived form the Nm module per NM-channel (NmPncBitVectorLength). The PN filter mask

(NmPnFilterMaskByteIndex and NmPnFilterMaskByteValue) is located and used in

**[SWS\_CanNm\_00461]** ⌈If CanNmSynchronizedPncShutdownEnabled is set to TRUE, when a NM PDU is received where PNI bit and PNSR bit are 1 and the corresponding ComMChannel configured via CanNmComMNetworkHandleRef is actively coordinated (ComMPncGatewayType set to COMM\_GATEWAY\_TYPE\_ACTIVE), CanNm module shall report the runtime error CANNM\_E\_INVALID\_PN\_SYNC\_SHUTDOWN\_REQUEST to DET, ignore the PNSR bit and

Note: The handling should support the robustness of the PN regarding a

**[SWS\_CanNm\_00504]** ⌈ If CanNmSynchronizedPncShutdownEnabled is TRUE, the PNI bit in the received NM-PDU is set to 1 and the PNSR bit is set to 1, CanNm module shall extract the PNC bit vector from the received NM-PDU according to the partial network configuration (NmPncBitVectorOffset and NmPncBitVectorLength of the corresponding NM-channel) and forward the PNC bit vector by calling

**Note:** PNSR Bit set to 1 is only possible if a synchronized PNC shutdown is requested. A synchronized PNC shutdown should be handled across the PN topology. Therefore, it is assumed that either all coordinators have the synchronized PNC shutdown enabled or all coordinators have the synchronized PNC shutdown disabled. A mixture of both would lead to an unsynchronized PNC shutdown, which

**[SWS\_CanNm\_00413]** ⌈If CanNmPnEnabled is TRUE the CanNm module shall set the

**[SWS\_CanNm\_00414]** ⌈If CanNmPnEnabled is FALSE the CanNm module shall set the

<span id="page-44-1"></span>**[SWS\_CanNm\_00515]** ⌈If CanNmGlobalPnSupport is set to TRUE, the CanNm module shall store the latest PNC bit vector per NM-channel everytime the PNC bit vector has been fetched from the Nm modul via call of Nm\_PncBitVectorTxIndication.⌋(

**[SWS\_CanNm\_00516]** ⌈If CanNmGlobalPnSupport is set to TRUE, a NM-PDU has been transmitted on a NM-Channel and CanNm\_TxConfirmation is called with result E\_OK for this NM-PDU, then the CanNm shall forward the confirmation to Nm by calling Nm\_PncBitVectorTxConfirmation with the stored PNC bit vector (see **[\[SWS\\_CanNm\\_00515\]](#page-44-1)**) for this NM-channel with result set to E\_OK.⌋(

value of the transmitted PNI bit to 1.⌋ (RS\_Nm\_02517, RS\_Nm\_02519)

**Note:** The usage of the CBV is mandatory in case Partial Networking is used.

value of the transmitted PNI bit always to 0.⌋ (RS\_Nm\_02517, RS\_Nm\_02519)

synchronized shutdown handling, if the NM of an ECU is malfunction.

handle the PDU as usual NM PDU.⌋(RS\_Nm\_02544)

Nm\_ForwardSynchronizedPncShutdown.⌋(RS\_Nm\_02544)

the Nm module.

has to be avoided.

RS\_Nm\_02571)

RS\_Nm\_02571)

<span id="page-44-0"></span>**7.11.2 Tx Handling of NM PDUs**

45 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Note:** The confirmation towards the Nm is always performed, independent of the reason for transmission of a NM-PDU (e.g. cyclic NM-PDU transmitted with

**[SWS\_CanNm\_00517]** ⌈If CanNmGlobalPnSupport is set to TRUE, a NM-PDU has been transmitted on a NM-Channel and CanNm\_TxConfirmation is called with result E\_NOT\_OK or the transmission request for this NM-PDU was not accepted (CanIf\_Transmit returned E\_NOT\_OK) for this NM-PDU, then the CanNm module shall forward the confirmation to Nm by calling Nm\_PncBitVectorTxConfirmation with the stored PNC bit vector (see **[\[SWS\\_CanNm\\_00515\]](#page-44-1)**) for this NM-Channel with result

**Note:** The call of Nm\_PncBitVectorTxConfirmation with E\_NOT\_OK is used by the Nm module to perform the synchronized PNC shutdown handling if PNC shutdown

<span id="page-45-1"></span>**[SWS\_CanNm\_00518]** ⌈If CanNmPnEnabled is TRUE and a NM-PDU has to be transmitted (either as cylic NM-PDU transmitted with CanNmMsgCycleTime (see **[\[SWS\\_CanNm\\_00512](#page-35-0)**) or as PN shutdown message), the CanNm module shall additionally fetch the PNC bit vector by calling Nm\_PncBitVectorTxIndication and copy the PNC bit vector with respect to NmPncBitVectorOffset and NmPncBitVectorLength of the corresponding NM-channel to the NM-PDU before requesting the transmission of

- The transmission of a NM-PDU has to consider user data if the usage of user

- PNC bit vector is always fetched up front to a transmission request independent if CanIfTxPduTriggerTransmit is set to TRUE or FALSE. This should ensure to re-start the PN reset timer of the affected PNC in the Nm on a

**[SWS\_CanNm\_00519]** ⌈If CanNmSynchronizedPncShutdownEnabled is set to TRUE, the transmission of PN shutdown messages is active for this NM-Channel and no transmission confirmation of a previous call to transmit a NM-PDU as PN shutdown message on this NM-Channel is pending, then the CanNm module shall request in the next main function call a transmission of a NM-PDU as PN shutdown message

**Note:** Transmission of PNC shutdown message is processed with higher priority, due to SWS\_CanNm\_00513. Cyclic NM messages are not transmitted in the same main function as the synchronized PNC shutdown message. They are delayed to the next mainfunction cycle as long as synchronized PNC shutdown requests are pending.

CanNmMsgCycleTime or NM-PDU transmitted as PN shutdown message).

set to E\_NOT\_OK⌋( RS\_Nm\_02571)

transmission request.

the NM-PDU.⌋( RS\_Nm\_02517, RS\_Nm\_02519)

data is configured. Please refer to [7.9.2](#page-38-0) [User Data.](#page-38-0)

by calling CanIf\_Transmit.⌋(RS\_Nm\_02540, RS\_Nm\_02572)

<span id="page-45-0"></span>**7.11.3 Handling of Internal Requested Partial Network Clusters**

handling is configured.

Note:

46 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

All internal PNC requests are maintained by ComM. ComM forwards the aggregated internal PNC requests per channel as PNC bit vector to NmIf. This PNC bit vector carries the so-called "**I**nternal **R**equest **A**rray". The CanNm has to retrieve the latest IRA from NmIf every time an NM PDU is transmitted. NmIf provides the IRA

information to CanNm and updates the PNC reset timer (each time a relevant PNC

**Note:** For all configured NM-channel where CanNmPnEnabled is set TRUE, the CanNm will call Nm\_PncBitVectorTxIndication(<NM-channel>, < buffer to store the unfiltered PNC bit vector of aggregated internal PNC requests>) (see **[\[SWS\\_CanNm\\_00518\]](#page-45-1)**, **[\[SWS\\_CanNm\\_00521\]](#page-69-2)** and **[\[SWS\\_CanNm\\_00523\]](#page-70-2)**) to indicate the transmission and to retrieve the current internal PNC requests as PNC bit vector with respect to the configured NmPncBitVectorLength. The CanNm will copy received internal PNC

<span id="page-46-0"></span>**7.11.4 Spontaneous Transmission of NM PDUs via CanNm\_NetworkRequest**

**[SWS\_CanNm\_00444]** ⌈If CanNm\_NetworkRequest is called, CanNmPnHandleMultipleNetworkRequests is TRUE and CanNm is in Ready Sleep State, Normal Operation State or Repeat Message State, CanNm shall change to or restart

**Note:** If CanNmPnHandleMultipleNetworkRequests is set to TRUE the CanNm feature

**Note:** The PNC Control Module (e.g. ComM) is responsible to call

Depending on configuration the CanNm will evaluate the confirmation function that a Network Management PDU has been successfully transmitted or not. CanNm will monitor these confirmations and alarm the upper layers if a transmission confirmation is received with result E\_NOT\_OK or not received within a specific amount of time. Timeout Monitoring is required for Partial Networking to ensure that the first message gets acknowledged when all ECUs on the network use Partial Network transceivers. Otherwise CanSM is informed and will restart CAN Driver (see also SWS CanSM).

**[SWS\_CanNm\_00073]** ⌈If CanNmPassiveModeEnabled is set to TRUE (see [SWS\\_CanNm\\_00072\)](#page-33-2) or CanNmImmediateTxConfEnabled is set to TRUE CanNm shall not perform transmission error handling and omit the requirements [SWS\\_CanNm\\_00061,](#page-30-4) [SWS\\_CanNm\\_00064,](#page-46-2) [SWS\\_CanNm\\_00065,](#page-47-1)

**Rationale**: Transmission error handling makes only sense if a node is allowed to transmit Network Management PDUs and the real confirmation from the CanIf is

<span id="page-46-2"></span>**[SWS\_CanNm\_00064]** ⌈If CanNmGlobalPnSupport is set to TRUE and CanNmMsgTimeoutTime is defined and CanNm requests the transmission of a NM PDU (call of CanIf\_Transmit) then CanNm shall start the NM Message Tx Timeout Timer

is transmitted, the PNC reset timer is re-started).

requests to the PNC bit vector bytes of the NM-PDU.

'Immediate Transmission' is mandatory.

<span id="page-46-1"></span>**7.12Transmission Error Handling**

the Repeat Message State.⌋ (RS\_Nm\_02517, RS\_Nm\_02528)

CanNm\_NetworkRequest if the PNC request bits changes.

[SWS\\_CanNm\\_00066](#page-47-2) and [SWS\\_CanNm\\_00446.](#page-47-3) ⌋ ()

with CanNmMsgTimeoutTime.⌋ (RS\_Nm\_00137)

evaluated.

47 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

<span id="page-47-1"></span>**[SWS\_CanNm\_00065]** ⌈If CanNmGlobalPnSupport is set to TRUE and CanNmMsgTimeoutTime is defined and CanNm\_TxConfirmation is called then CanNm

<span id="page-47-2"></span>**[SWS\_CanNm\_00066]** ⌈If CanNm\_TxConfirmation is called with result E\_NOT\_OK or if CanNmGlobalPnSupport is set to TRUE and NM Message Tx Timeout Timer has expired

<span id="page-47-3"></span>**[SWS\_CanNm\_00446]** ⌈If CanNmGlobalPnSupport is set to TRUE and NM Message Tx Timeout Timer has expired then CanNm shall call the function

**[SWS\_CanNm\_00014]** ⌈If CanNmRepeatMsgIndEnabled is set to TRUE and the Repeat Message Request bit is received CanNm module shall call the callout function Nm\_RepeatMessageIndication only the first time until Repeat Message State has been left again. In case the Partial Network Learning Bit is also received with value 1 and CanNmDynamicPncToChannelMappingEnabled is set to TRUE the parameter pnLearningBitSet shall be set to TRUE in this function call, otherwise to

**Note:** When Repeat Message Bit is received NM will enter or restart Repeat Message State, but the bits will still be received as requestor will send until he leaves Repeat Message State to be fault-tolerant regarding possible loss of messages. State Change and callout are only needed once the first time the node received it.

**[SWS\_CanNm\_00086]** ⌈If CanNmUserDataEnabled is enabled but no user data bytes are available, the CanNm module shall raise an error during configuration or

then CanNm shall call the function Nm\_TxTimeoutException.⌋ (RS\_Nm\_00137)

shall stop the NM Message Tx Timeout Timer.⌋ (RS\_Nm\_00137)

CanSM\_TxTimeoutException.⌋(RS\_Nm\_00137)

FALSE.⌋ (RS\_Nm\_00153)

compilation time.⌋()

<span id="page-47-0"></span>**7.13Functional requirements on CanNm API**

48 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

CHANNEL 0x02

PDUID 0x03

POINTER 0x12

CANNM\_E\_NOT\_IN\_BUS\_ SLEEP 0x13

<span id="page-48-0"></span>**7.14Error classification**

may occur in BSW modules.

<span id="page-48-1"></span>**7.14.1 Development Errors**

**[SWS\_CanNm\_00316]**⌈

in Bus Sleep mode

triggered systems

<span id="page-48-2"></span>**7.14.2 Runtime Errors**

**[SWS\_CanNm\_00317]**⌈

⌋()

the respective subsections below.

Section 7.x "Error Handling" of the document "General Specification of Basic Software Modules" [\[1\]](#page-9-7) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

The following development errors shall be detectable by the CanNm.

API service called with wrong channel handle CANNM\_E\_INVALID\_

API service called with wrong PDU-ID CANNM\_E\_INVALID\_

Null pointer has been passed as an argument CANNM\_E\_PARAM\_

CanNm initialization has failed, e.g. selected configuration

DeInit API service called when not all CAN networks are

NM-Timeout Timer has abnormally expired outside of the Ready Sleep State; it may happen: (1) because of Bus-Off state,(2)if some ECU requests bus communication or node detection shortly before the NM-Timeout Timer expires so that a Network Management PDU can not be transmitted in time; this race condition applies to event-

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error* 

API service used without module initialization CANNM\_E\_UNINIT 0x01

set doesn't exist. CANNM\_E\_INIT\_FAILED 0x05

49 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

A NM message with PN Shutdown Request Bit was received on a CANNM\_E\_ 0x20

*Type of error Related error code Error* 

Reception of NM PDUs in Bus-Sleep Mode. CANNM\_E\_NET\_

AUTOSAR CP R22-11

*value*

*value*

0x11

START\_IND 0x04

CANNM\_E\_ NETWORK\_ TIMEOUT

SYNC\_ SHUTDOWN\_ REQUEST

channel that is actively coordinated by the ComM PNC Gateway. INVALID\_PN\_

⌋()

<span id="page-49-0"></span>**7.14.3 Transient Faults**

There are no transient faults.

There are no production errors.

<span id="page-49-2"></span>**7.14.5 Extended Production Errors**

There are no extended production errors.

<span id="page-49-3"></span>**7.15Scheduling of the main function**

<span id="page-49-6"></span>**7.16.2 Coordination of coupled networks**

Nm\_SynchronizationPoint is not supported.

Type of timing Requirements

<span id="page-49-7"></span>**7.17Summary of CanNm Timing Requirements**

this section does not require any specific way of implementation

<span id="page-49-1"></span>**7.14.4 Production Errors**

<span id="page-49-4"></span>**7.16Application notes**

<span id="page-49-5"></span>**7.16.1 Wakeup notification**

(configuration parameter).⌋()

50 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

This section gives a summary of the CanNm timing requirements. Please note that this chapter is a summary only and does not replace or act as requirement. Moreover

For details refer to the chapter 8.5 "Scheduled functions" in *SWS\_BSWGeneral [\[10\].](#page-9-5)*

Wakeup notification is defined in detail in the ECU State Manager specification.

**[SWS\_CanNm\_00185]** ⌈Support of bus synchronization on demand shall be statically configurable with use of the CanNmBusSynchronizationEnabled switch

**Note:** Since the shutdown of CanNm can be done at any time, the call of the API

Nm timeout related [SWS\\_CanNm\\_00061](#page-30-4) [SWS\\_CanNm\\_00096](#page-23-4) [SWS\\_CanNm\\_00098](#page-23-5)

[SWS\\_CanNm\\_00178](#page-40-6) [SWS\\_CanNm\\_00512](#page-35-0)

[SWS\\_CanNm\\_00175](#page-40-7) [SWS\\_CanNm\\_00180](#page-40-8)

Tx confirmation timeout related

Remote sleep indication related

related

NmPdu transmission

[SWS\\_CanNm\\_00099](#page-23-6) [SWS\\_CanNm\\_00101](#page-24-2) [SWS\\_CanNm\\_00109](#page-26-1) [SWS\\_CanNm\\_00117](#page-25-0) [SWS\\_CanNm\\_00174](#page-40-3) [SWS\\_CanNm\\_00179](#page-40-4) [SWS\\_CanNm\\_00193](#page-24-3) [SWS\\_CanNm\\_00194](#page-25-1) [SWS\\_CanNm\\_00206](#page-24-4)

[SWS\\_CanNm\\_00064](#page-46-2) [SWS\\_CanNm\\_00065](#page-47-1) [SWS\\_CanNm\\_00066](#page-47-2)

[SWS\\_CanNm\\_00005](#page-34-2) [SWS\\_CanNm\\_00040](#page-36-2) [SWS\\_CanNm\\_00051](#page-36-3) [SWS\\_CanNm\\_00061](#page-30-4) [SWS\\_CanNm\\_00069](#page-37-2) [SWS\\_CanNm\\_00173](#page-40-5)

51 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

Ready Sleep State

The following figure shows an UML state diagram with respect to the API specification. Mode change related transitions are denoted in green, error handling related transitions in red and optional node detection / Dynamic PNC-to-channel-

PowerOff

PowerOff

Bus-Sleep Mode Prepare Bus-Sleep Mode

Wait Bus-Sleep Timer has

/ Nm\_BusSleepMode();

CanNm\_RxIndication();

Network Mode

Network Mode

/ Start NM-Timeout Timer; Start Repeat Message Timer; Nm\_NetworkMode();

Repeat Message State

Repeat Message Timer has expired;

entry / Stop Bus Load Reduction

CanNm\_NetworkRequest();

expired

Repeat Message

CanNm\_NetworkRequest();

FALSE]

[CanNmPnHandleMultipleNetworkRequests ==

CanNm\_NetworkRelease();

[Network Requested] [Network Released]

<span id="page-51-0"></span>**7.18UML State chart diagram**

mapping related transitions in blue.

CanNm\_Init() /Initialization of CanNm

PowerOn

CanNm\_DeInit()

CanNm\_RxIndication(); /Nm\_NetworkStartIndication();

CanNm\_RxIndication(); / Start NM-Timeout Timer;

Normal Operation State

expired

Tx Timeout Timer has

Repeat Message Bit Received || CanNm\_RepeatMessageRequest(); /Start Repeat Message Timer;

/Nm\_TxTimeoutException();

CanNm\_TxConfirmation(Result: E\_OK); / Start NM-Timeout Timer;

Partial Network Learning + Repeat Message Bit Received || CanNm\_PnLearningRequest; /Start Repeat Message Timer;

CanNm\_PassiveStartup();

entry / Start Bus Load Reduction

**Figure 7-4 CanNm Algorithm**

NM-Timeout Timer has

expired / Start NM-Timeout Timer;

NM-Timeout Timer has expired / Start NM-Timeout Timer;

52 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

AUTOSAR CP R22-11

NM-Timeout Timer has

/ Start Wait Bus-Sleep Timer; Nm\_PrepareBusSleepMode();

expired

CanNm\_NetworkRequest()

CanNm\_PassiveStartUp();

CanNm\_NetworkRequest(); / Start NM-Timeout Timer; Start Repeat Message Timer; Nm\_NetworkMode();

/Start Repeat Message Timer

Repeat Message Bit received || CanNm\_RepeatMessageRequest(); /Start Repeat Message Timer;

expired

TRUE]

[CanNmPnHandleMultipleNetworkRequests ==

Tx Timeout Timer has

/Nm\_TxTimeoutException();

**[SWS\_CanNm\_00189]** ⌈The CanNm module shall not return development errors by API functions; in case of a development error, the execution of the respective API

**[SWS\_CanNm\_00190]** ⌈The CanNm module shall not return production errors by API functions; in case of a production error, the execution of the respective API

**[SWS\_CanNm\_00192]** ⌈When a CanNm service with an invalid network handle is called, the called function shall not be executed and it shall return E\_NOT\_OK to the calling function if applicable. If development error detection is enabled (CanNmDevErrorDetect is set to TRUE) the corresponding error

function shall be aborted and E\_NOT\_OK shall be returned, if applicable.⌋()

function shall be aborted and E\_NOT\_OK shall be returned, if applicable.⌋()

CANNM\_E\_INVALID\_CHANNEL shall be reported to DET.⌋(SRS\_BSW\_00350)

CANNM\_E\_PARAM\_POINTER shall be reported to DET.⌋(SRS\_BSW\_00350)

CANNM\_E\_INVALID\_PDUID shall be reported to DET.⌋(SRS\_BSW\_00350)

In this chapter all types included from the following modules are listed:

*Module Header File Imported Type*

**Note**: The network handle is invalid if it is different from allowed configured values.

**[SWS\_CanNm\_00507]** ⌈ When a Null pointer has been passed to a CanNm service, the called function shall not be executed and it shall return E\_NOT\_OK to the calling function if applicable. If development error detection is enabled (CanNmDevErrorDetect is set to TRUE) the corresponding error

**[SWS\_CanNm\_00195]** ⌈When a CanNm service with an invalid PDU ID is called, the called function shall not be executed and it shall return E\_NOT\_OK to the calling function if applicable. If development error detection is enabled (CanNmDevErrorDetect is set to TRUE) the corresponding error

**[SWS\_CanNm\_00244]** ⌈The CanNm module shall reject the execution of a service

AUTOSAR CanNm API consists of services, which are CAN specific and can be called whenever they are required; each service apart from CanNm\_Init refers to one

called with an invalid parameter and shall inform the DET.⌋(SRS\_BSW\_00323)

<span id="page-52-0"></span>**8 API specification**

NM channel only.

<span id="page-52-1"></span>**8.1 Imported Types**

**[SWS\_CanNm\_00245]**⌈

ComStack\_Types

53 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

ComStack\_Types.h NetworkHandleType

ComStack\_Types.h PduIdType

ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

NmStack\_types.h Nm\_ModeType

NmStack\_types.h Nm\_StateType

Std\_Types.h Std\_ReturnType

For further details of these types refer to the according specifications [\[5\],](#page-9-12) [\[7\]](#page-9-4) and [\[9\].](#page-9-13)

*Type* --

*Comment* --

*Description* This type shall contain at least all parameters that are post-build able according to

Std\_Types.h Std\_VersionInfoType

Nm

Std

⌋()

<span id="page-53-0"></span>**8.2 Type Definitions**

*Kind* Structure

*via* CanNm.h

*Elements*

*Available* 

⌋()

<span id="page-53-1"></span>**8.2.1 CanNm\_ConfigType [SWS\_CanNm\_00447]**⌈

*Name* CanNm\_ConfigType

chapter 10.

implementation specific

54 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

<span id="page-54-0"></span>**8.3 Function Definitions**

*Service Name* CanNm\_Init

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

*Description* Initialize the CanNm module.

void CanNm\_Init (

const CanNm\_ConfigType\* cannmConfigPtr

*Parameters (in)* cannmConfigPtr Pointer to a selected configuration structure

**[SWS\_CanNm\_00253]** ⌈Caveats of CanNm\_Init: The function CanNm\_Init has to be

void CanNm\_DeInit (

 void )

<span id="page-54-1"></span>**8.3.1 CanNm\_Init**

*Syntax*

⌋()

*Syntax*

**[SWS\_CanNm\_00208]**⌈

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

<span id="page-54-2"></span>**8.3.2 CanNm\_DeInit**

**[SWS\_CanNm\_91002]**⌈

*Available via* CanNm.h

called after initialization of the CanIf.⌋()

*Service ID [hex]* 0x10

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Service Name* CanNm\_DeInit

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

55 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

*Return value* None

⌋(SRS\_BSW\_00336)

[SWS\_BSW\_00233].

the Bus Sleep mode.

*Available via* CanNm.h

*Description* De-initializes the CanNm module.

[SWS\_BSW\_00152], [SWS\_BSW\_00072], [SWS\_BSW\_00232],

enabled: The function CanNm\_DeInit shall raise the error

*Reentrancy* Reentrant (but not for the same NM-Channel)

*(in)* nmChannelHandle Identification of the NM-channel

Caveats: CanNm is initialized correctly.

mode.⌋(SRS\_BSW\_00369, SRS\_BSW\_00350)

<span id="page-55-0"></span>**8.3.3 CanNm\_PassiveStartUp**

)

*Sync/Async* Asynchronous

*Service Name* CanNm\_PassiveStartUp

**[SWS\_CanNm\_00211]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*[hex]* 0x01

*(inout)* None

*(out)* None

*Return value* Std\_ReturnType

*Available via* CanNm.h

**Note:** General behavior and constraints on de-initialization functions are specified by

**Caveat:** Caller of the CanNm\_DeInit function has to ensure all CAN networks are in

**[SWS\_CanNm\_00352]** ⌈ If development error detection for the CanNm module is

CANNM\_E\_NOT\_IN\_BUS\_SLEEP if not all CAN networks are in Bus Sleep

Std\_ReturnType CanNm\_PassiveStartUp ( NetworkHandleType nmChannelHandle

56 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

E\_OK: No error

failed

E\_NOT\_OK: Passive startup of network management has

Passive startup of the AUTOSAR CAN NM. It triggers the transition from Bus-Sleep Mode or Prepare Bus Sleep Mode to the Network Mode in Repeat Message State.

E\_NOT\_OK: Requesting of network has failed

**[SWS\_CanNm\_00254]** ⌈Caveats of CanNm\_PassiveStartUp: The CanNm module is

Std\_ReturnType CanNm\_NetworkRequest ( NetworkHandleType nmChannelHandle

⌋()

*Syntax*

⌋()⌋()

initialized correctly.⌋()

**[SWS\_CanNm\_00213]**⌈

*Service ID [hex]* 0x02

*Parameters (inout)* None

*Parameters (out)* None

*Available via* CanNm.h

Network state to 'requested'.⌋()

<span id="page-56-1"></span>**8.3.5 CanNm\_NetworkRelease**

*Service Name* CanNm\_NetworkRelease

)

initialized correctly.⌋()

**[SWS\_CanNm\_00214]**⌈

*Syntax*

*Sync/Async* Asynchronous

<span id="page-56-0"></span>**8.3.4 CanNm\_NetworkRequest** 

*Service Name* CanNm\_NetworkRequest

)

*Reentrancy* Reentrant (but not for the same NM-channel)

*Return value* Std\_ReturnType E\_OK: No error

available if CanNmPassiveModeEnabled is not defined).⌋()

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Description* Request the network, since ECU needs to communicate on the bus.

**[SWS\_CanNm\_00255]** ⌈The function CanNm\_NetworkRequest shall change the

**[SWS\_CanNm\_00256]** ⌈Caveats of CanNm\_NetworkRequest: The CanNm module is

**[SWS\_CanNm\_00257]** ⌈Configuration of CanNm\_NetworkRequest: Optional (Only

57 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

Std\_ReturnType CanNm\_NetworkRelease ( NetworkHandleType nmChannelHandle

E\_NOT\_OK: Releasing of network has failed

E\_NOT\_OK: Disabling of NM PDU transmission ability has

*Service ID [hex]* 0x03

*Parameters (inout)* None

*Parameters (out)* None

*Available via* CanNm.h

initialized correctly.⌋()

**[SWS\_CanNm\_00215]**⌈

*Service ID [hex]* 0x0c

*(inout)* None

*Parameters (out)* None

*Return value* Std\_ReturnType

*Available via* CanNm.h

⌋()

*Syntax*

*Parameters* 

*Sync/Async* Asynchronous

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* Std\_ReturnType E\_OK: No error

available if CanNmPassiveModeEnabled is not defined)⌋()

*Reentrancy* Reentrant (but not for the same NM-channel)

Control (28hex) service

*Parameters (in)* nmChannelHandle Identification of the NM-channel

<span id="page-57-0"></span>**8.3.6 CanNm\_DisableCommunication**

)

*Sync/Async* Asynchronous

*Service Name* CanNm\_DisableCommunication

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Description* Release the network, since ECU doesn't have to communicate on the bus.

**[SWS\_CanNm\_00259]** ⌈Caveats of CanNm\_NetworkRelease: The CanNm module is

**[SWS\_CanNm\_00260]** ⌈Configuration of CanNm\_NetworkRelease: Optional (Only

Std\_ReturnType CanNm\_DisableCommunication (

NetworkHandleType nmChannelHandle

58 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

E\_OK: No error

*Description* Disable the NM PDU transmission ability due to a ISO14229 Communication

failed

**[SWS\_CanNm\_00261]** ⌈Caveats of CanNm\_DisableCommunication: The CanNm

**[SWS\_CanNm\_00262]** ⌈Configuration of CanNm\_DisableCommunication: Optional

**[SWS\_CanNm\_00172]** ⌈The service CanNm\_DisableCommunication shall return

Std\_ReturnType CanNm\_EnableCommunication (

E\_OK: No error

*Description* Enable the NM PDU transmission ability due to a ISO14229 Communication

**[SWS\_CanNm\_00176]** ⌈The service CanNm\_EnableCommunication shall enable the Network Management PDU transmission ability if the Network Management PDU

**[SWS\_CanNm\_00177]** ⌈The service CanNm\_EnableCommunication shall return

**[SWS\_CanNm\_00295]** ⌈The service CanNm\_EnableCommunication shall return

E\_NOT\_OK if the Network Management PDU transmission ability is enabled.⌋()

failed

E\_NOT\_OK: Enabling of NM PDU transmission ability has

NetworkHandleType nmChannelHandle

(Only available if CanNmComControlEnabled is set to TRUE)⌋()

E\_NOT\_OK, if the current mode is not Network Mode.⌋()

*Reentrancy* Reentrant (but not for the same NM-channel)

Control (28hex) service

transmission ability is disabled.⌋ (RS\_Nm\_02512)

E\_NOT\_OK, if the current mode is not Network Mode.⌋()

*Parameters (in)* nmChannelHandle Identification of the NM-channel

<span id="page-58-0"></span>**8.3.7 CanNm\_EnableCommunication**

)

*Sync/Async* Asynchronous

*Service Name* CanNm\_EnableCommunication

**[SWS\_CanNm\_00216]**⌈

*Service ID [hex]* 0x0d

*(inout)* None

*Parameters (out)* None

*Return value* Std\_ReturnType

*Available via* CanNm.h

*Syntax*

*Parameters* 

⌋()

⌋()

module is initialized correctly.⌋()

59 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**[SWS\_CanNm\_00263]** ⌈Caveats of CanNm\_EnableCommunication: The CanNm

**[SWS\_CanNm\_00264]** ⌈Configuration of CanNm\_EnableCommunication: Optional

(Only available if CanNmComControlEnabled is set to TRUE).⌋()

Std\_ReturnType CanNm\_SetUserData ( NetworkHandleType nmChannelHandle,

Handle Identification of the NM-channel

shall be copied from

E\_OK: No error

*Description* Set user data for NM PDUs transmitted next on the bus.

nmUserDataPtr Pointer where the user data for the next transmitted NM PDU

E\_NOT\_OK: Setting of user data has failed

const uint8\* nmUserDataPtr

*Reentrancy* Reentrant (but not for the same NM-channel)

nmChannel

module is initialized correctly.⌋()

<span id="page-59-0"></span>**8.3.8 CanNm\_SetUserData** 

*Service Name* CanNm\_SetUserData

)

**[SWS\_CanNm\_00217]**⌈

*Service ID [hex]* 0x04

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* CanNm.h

initialized correctly.⌋()

<span id="page-59-1"></span>**8.3.9 CanNm\_GetUserData** 

*Service Name* CanNm\_GetUserData

**[SWS\_CanNm\_00218]**⌈

not defined)⌋()

Type

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Syntax*

60 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**[SWS\_CanNm\_00265]** ⌈Caveats of CanNm\_SetUserData: The CanNm module is

**[SWS\_CanNm\_00266]** ⌈Configuration of CanNm\_SetUserData: Optional (Only available if CanNmUserDataEnabled is set to TRUE and CanNmPassiveModeEnabled is

Std\_ReturnType CanNm\_GetUserData ( NetworkHandleType nmChannelHandle,

Handle Identification of the NM-channel

E\_OK: No error

*Description* Get user data out of the most recently received NM PDU.

available if CanNmUserDataEnabled is set to TRUE).⌋()

PduIdType TxPduId,

*(out)* nmUserDataPtr Pointer where user data out of the most recently received NM PDU shall be copied to

**[SWS\_CanNm\_00267]** ⌈Caveats of CanNm\_GetUserData: The CanNm module is

**[SWS\_CanNm\_00268]** ⌈Configuration of CanNm\_GetUserData: Optional (Only

Std\_ReturnType CanNm\_Transmit (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Data.

const PduInfoType\* PduInfoPtr

E\_NOT\_OK: Getting of user data has failed

uint8\* nmUserDataPtr

)

*Service ID [hex]* 0x05

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* nmChannel

*Return value* Std\_Return-

*Available via* CanNm.h

initialized correctly.⌋()

<span id="page-60-0"></span>**8.3.10 CanNm\_Transmit**

**[SWS\_CanNm\_00331]**⌈

*Service ID [hex]* 0x49

*Parameters* None

*Parameters (in)*

*Sync/Async* Synchronous

*Service Name* CanNm\_Transmit

)

Type

*(inout)* None

*Syntax*

*Parameters* 

*Parameters* 

⌋()

*Syntax*

61 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

TxPduId Identifier of the PDU to be transmitted

PduInfoPtr Length of and pointer to the PDU data and pointer to Meta

E\_OK: Transmit request has been accepted.

**[SWS\_CanNm\_00330]** ⌈If CanNmComUserDataSupport or CanNmGlobalPnSupport is

**[SWS\_CanNm\_00333]** ⌈If CanNmComUserDataSupport is enabled and if CanNm is in RepeatMessage state or NormalOperation state and if CanNm\_Transmit() is called CanNm shall request an additional transmission of the NM PDU with the current user

enabled the CanNm implementation shall provide an API CanNm\_Transmit.⌋()

**Note:** The call of CanNm\_Transmit request to transmit a NM PDU between the periodic transmissions with the current data (e.g., system bytes, user data and PNC

> Std\_ReturnType CanNm\_GetNodeIdentifier ( NetworkHandleType nmChannelHandle,

Handle Identification of the NM-channel

E\_OK: No error

handle.

PDU shall be copied to

E\_NOT\_OK: Transmit request has not been accepted.

*(inout)*

⌋()

bit vector)

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(in)*

*(out)*

*[hex]* 0x06

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* CanNm.h

Type

data.⌋ (RS\_Nm\_02527, SRS\_BSW\_00483)

<span id="page-61-0"></span>**8.3.11 CanNm\_GetNodeIdentifier**

)

*Service Name* CanNm\_GetNodeIdentifier

nmChannel

nmNodeId

Ptr

Type

*Return value* Std\_Return-

uint8\* nmNodeIdPtr

**[SWS\_CanNm\_00219]**⌈

*Description* Requests transmission of a PDU.

62 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

Pointer where node identifier out of the most recently received NM

E\_NOT\_OK: Getting of the node identifier out of the most recently received NM PDU has failed or is not configured for this network

*Description* Get node identifier out of the most recently received NM PDU.

**[SWS\_CanNm\_00132]** ⌈The service call CanNm\_GetNodeIdentifier shall provide the node identifier out of the most recently received Network Management PDU if

**[SWS\_CanNm\_00269]** ⌈Caveats of CanNm\_GetNodeIdentifier: The CanNm module is

Std\_ReturnType CanNm\_GetLocalNodeIdentifier (

NetworkHandleType nmChannelHandle,

Handle Identification of the NM-channel

E\_OK: No error

*Description* Get node identifier configured for the local node.

*(out)* nmNodeIdPtr Pointer where node identifier of the local node shall be copied to

E\_NOT\_OK: Getting of the node identifier of the local node has

failed or is not configured for this network handle.

CanNmNodeIdEnabled is set to TRUE.⌋ (RS\_Nm\_02506, SRS\_BSW\_00483)

*Available via* CanNm.h

initialized correctly.⌋()

**[SWS\_CanNm\_00220]**⌈

<span id="page-62-0"></span>**8.3.12 CanNm\_GetLocalNodeIdentifier**

*Service Name* CanNm\_GetLocalNodeIdentifier

)

uint8\* nmNodeIdPtr

⌋()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

⌋()

*[hex]* 0x07

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* nmChannel

*Return value* Std\_Return-

*Available via* CanNm.h

Type

TRUE.⌋(RS\_Nm\_02508, SRS\_BSW\_00483)

module is initialized correctly.⌋()

*(inout)* None

63 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**[SWS\_CanNm\_00271]** ⌈Caveats of CanNm\_GetLocalNodeIdentifier: The CanNm

**[SWS\_CanNm\_00133]** ⌈The service call CanNm\_GetLocalNodeIdentifier shall provide the node identifier configured for the local host node if CanNmNodeIdEnabled is set to

E\_NOT\_OK: Setting of Repeat Message Request Bit has failed or

is not configured for this network handle.

<span id="page-63-0"></span>**8.3.13 CanNm\_RepeatMessageRequest**

*Service Name* CanNm\_RepeatMessageRequest

*Reentrancy* Reentrant (but not for the same NM-channel)

Std\_ReturnType CanNm\_RepeatMessageRequest (

NetworkHandleType nmChannelHandle

Handle Identification of the NM-channel

E\_OK: No error

Std\_ReturnType CanNm\_GetPduData ( NetworkHandleType nmChannelHandle,

uint8\* nmPduDataPtr

*Parameters (in)* nmChannel Identification of the NM-channel

*Description* Set Repeat Message Request Bit for NM PDUs transmitted next on the bus.

**[SWS\_CanNm\_00273]** ⌈Caveats of CanNm\_RepeatMessageRequest: The CanNm

**[SWS\_CanNm\_00221]**⌈

*[hex]* 0x08

)

*Sync/Async* Asynchronous

*Parameters (in)* nmChannel

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* CanNm.h

module is initialized correctly.⌋()

*Service Name* CanNm\_GetPduData

)

<span id="page-63-1"></span>**8.3.14 CanNm\_GetPduData**

**[SWS\_CanNm\_00222]**⌈

*Service ID [hex]* 0x0a

*Sync/Async* Synchronous

*Reentrancy* Reentrant

Type

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

⌋**()**

*Syntax*

64 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

E\_NOT\_OK: Getting of NM PDU Data has failed or is not

Handle

Type

*(out)* nmPduDataPtr Pointer where NM PDU shall be copied to

E\_OK: No error

*Description* Get the whole PDU data out of the most recently received NM PDU.

Std\_ReturnType CanNm\_GetState ( NetworkHandleType nmChannelHandle,

 Nm\_StateType\* nmStatePtr, Nm\_ModeType\* nmModePtr

configured for this network handle.

**[SWS\_CanNm\_00275]** ⌈Caveats of **CanNm\_GetPduData**: The CanNm module is

**[SWS\_CanNm\_00138]** ⌈The service call CanNm\_GetPduData shall provide whole PDU data (Node ID, Control Bit Vector and User Data) of the most recently received Network Management PDU if CanNmNodeDetectionEnabled or CannNmUserDataEnabled or CanNmNodeIdEnabled is set to TRUE.⌋(

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*Return value* Std\_Return-

*Available via* CanNm.h

initialized correctly.⌋()

SRS\_BSW\_00483)

*Syntax*

*Parameters* 

*Parameters (out)*

<span id="page-64-0"></span>**8.3.15 CanNm\_GetState** 

**[SWS\_CanNm\_00223]**⌈

*Service ID [hex]* 0x0b

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* nmChannel

*(inout)* None

*Service Name* CanNm\_GetState

)

*Return value* Std\_ReturnType E\_OK: No error

65 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

nmStatePtr Pointer where state of the network management shall be

nmModePtr Pointer where the mode of the network management shall be

Handle Identification of the NM-channel

copied to

copied to

E\_NOT\_OK: Getting of NM state has failed

*Description* Returns the state and the mode of the network management.

void CanNm\_GetVersionInfo ( Std\_VersionInfoType\* versioninfo

*Description* This service returns the version information of this module.

**[SWS\_CanNm\_00277]** ⌈Caveats of CanNm\_GetState: The CanNm module is

*Available via* CanNm.h

<span id="page-65-0"></span>**8.3.16 CanNm\_GetVersionInfo**

*Service Name* CanNm\_GetVersionInfo

)

initialized correctly.⌋()

**[SWS\_CanNm\_00224]**⌈

*Service ID [hex]* 0xf1

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

**[SWS\_CanNm\_00226]**⌈

*Service ID [hex]* 0xc0

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Available via* CanNm.h

<span id="page-65-1"></span>**8.3.17 CanNm\_RequestBusSynchronization**

)

*Service Name* CanNm\_RequestBusSynchronization

⌋()

*Syntax*

⌋()

*Syntax*

66 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

Std\_ReturnType CanNm\_RequestBusSynchronization (

NetworkHandleType nmChannelHandle

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Parameters (out)* versioninfo Pointer to where to store the version information of this module

E\_NOT\_OK: Requesting of bus synchronization has failed

*Parameters (inout)* None

*Parameters (out)* None

*Available via* CanNm.h

module is initialized correctly.⌋()

⌋(RS\_Nm\_02516)

*Return value* Std\_ReturnType E\_OK: No error

CanNmPassiveModeEnabled is not defined.⌋(RS\_Nm\_02516)

*Description* Request bus synchronization.

and shall return E\_NOT\_OK.⌋(RS\_Nm\_02516)

**[SWS\_CanNm\_00227]**⌈

*Service ID [hex]* 0xd0

*(inout)* None

*Sync/Async* Synchronous

*Parameters (out)* nmRemoteSleep

IndPtr

*Reentrancy* Reentrant

)

*Syntax*

*Parameters* 

<span id="page-66-0"></span>**8.3.18 CanNm\_CheckRemoteSleepIndication** 

*Service Name* CanNm\_CheckRemoteSleepIndication

67 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

be copied to

Pointer where check result of remote sleep indication shall

**[SWS\_CanNm\_00279]** ⌈Caveats of CanNm\_RequestBusSynchronization: The CanNm

**[SWS\_CanNm\_00280]** ⌈Configuration of CanNm\_RequestBusSynchronization: Optional (Only available if CanNmBusSynchronizationEnabled is set to TRUE) and

**[SWS\_CanNm\_00130]** ⌈The service call CanNm\_RequestBusSynchronization shall trigger transmission of a single Network Management PDU if CanNmPassiveModeEnabled (configuration parameter) is not defined.⌋(RS\_Nm\_02516)

**Rationale**: This service is typically used for supporting the NM gateway extensions.

**[SWS\_CanNm\_00187]** ⌈If CanNm\_RequestBusSynchronization is called in Bus-Sleep Mode and Prepare Bus-Sleep Mode the CanNm module shall not execute the service

Std\_ReturnType CanNm\_CheckRemoteSleepIndication (

NetworkHandleType nmChannelHandle,

boolean\* nmRemoteSleepIndPtr

*Parameters (in)* nmChannelHandle Identification of the NM-channel

E\_NOT\_OK: Checking of remote sleep indication bits has

E\_OK: No error

**[SWS\_CanNm\_00153]** ⌈Service call CanNm\_CheckRemoteSleepIndication shall provide the information about current status of Remote Sleep Indication (i.e. already

**[SWS\_CanNm\_00281]** ⌈Caveats of CanNm\_CheckRemoteSleepIndication: The

**[SWS\_CanNm\_00282]** ⌈Configuration of CanNm\_CheckRemoteSleepIndication:

failed

detected or not).⌋(RS\_Nm\_00052, RS\_Nm\_02509, SRS\_BSW\_00483)

Optional (Only available if CanNmRemoteSleepIndEnabled is set to TRUE).⌋()

Std\_ReturnType CanNm\_SetSleepReadyBit ( NetworkHandleType nmChannelHandle,

Handle Identification of the NM-channel

nmSleepReadyBit Value written to ReadySleep Bit in CBV

E\_OK: No error

failed

*Description* Set the NM Coordinator Sleep Ready bit in the Control Bit Vector

E\_NOT\_OK: Writing of remote sleep indication bit has

boolean nmSleepReadyBit

*Reentrancy* Reentrant (but not for the same NM-channel)

nmChannel

*Description* Check if remote sleep indication takes place or not.

*Return value* Std\_ReturnType

CanNm module is initialized correctly.⌋()

<span id="page-67-0"></span>**8.3.19 CanNm\_SetSleepReadyBit**

*Service Name* CanNm\_SetSleepReadyBit

)

**[SWS\_CanNm\_00338]**⌈

*Service ID [hex]* 0x17

*(inout)* None

*Parameters (out)* None

*Return value* Std\_ReturnType

*Available via* CanNm.h

*Parameters (in)*

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Syntax*

*Available via* CanNm.h

⌋()

68 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**[SWS\_CanNm\_00339]** ⌈ Caveats of CanNm\_SetSleepReadyBit: The CanNm module

**[SWS\_CanNm\_00340]** ⌈ Configuration of CanNm\_SetSleepReadyBit: Optional (Only

Std\_ReturnType CanNm\_PnLearningRequest ( NetworkHandleType nmChannelHandle

Handle Identification of the NM-channel

E\_OK: No error

E\_NOT\_OK: PN Learning Requesthas failed or is not

configured for this network handle.

Set Repeat Message Request Bit and Partial Network Learning Bit for NM messages transmitted next on the bus. This will force all nodes to enter the PNC Learning Phase. This is needed for the optional Dynamic PNC-to-channel-mapping

available if CanNmCoordinatorSyncSupport is set to TRUE).⌋()

*Reentrancy* Reentrant (but not for the same NM-channel)

is initialized correctly.⌋()

**[SWS\_CanNm\_91004]**⌈

)

*Sync/Async* Asynchronous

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

*Return value* Std\_ReturnType

*Available via* CanNm.h

feature.

E\_NOT\_OK shall be returned.⌋()

*(in)*

*[hex]* 0xf2

<span id="page-68-0"></span>**8.3.20 CanNm\_PnLearningRequest**

*Name* CanNm\_PnLearningRequest

nmChannel

69 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**[SWS\_CanNm\_00384]** ⌈If the function CanNm\_PnLearningRequest is called in Prepare

Bus-Sleep Mode or Bus Sleep Mode no functionality shall be executed and

**[SWS\_CanNm\_00385]** ⌈The function CanNm\_PnLearningRequest shall only be

available if CanNmDynamicPncToChannelMappingSupport is set to TRUE. ⌋()

<span id="page-69-0"></span>**8.3.21 CanNm\_ActivateTxPnShutdownMsg**

*Service Name* CanNm\_ActivateTxPnShutdownMsg

Std\_ReturnType CanNm\_ActivateTxPnShutdownMsg (

*Reentrancy* Reentrant for different nmChannelHandle. Non reentrant for the same nmChannel

E\_NOT\_OK: Request has not been accepted.

NM indicate to activate the transmission of PN shutdown messages on the given NM-Channel. This results in transmission of a NM-PDU with PNSR bit set to 1 (PN

*(in)* nmChannelHandle Identifier of the NM-Channel where the PNC shutdown process is started.

NetworkHandleType nmChannelHandle

*Return value* Std\_ReturnType E\_OK:Request has been accepted.

shutdown message).

**[SWS\_CanNm\_91005]**⌈

)

Handle.

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Available via* CanNm.h

**[SWS\_CanNm\_91006]**⌈

)

*Syntax*

⌋(RS\_Nm\_02572)

RS\_Nm\_02572)

*[hex]* 0xf4

70 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

Std\_ReturnType CanNm\_DeactivateTxPnShutdownMsg (

**[SWS\_CanNm\_00520]** ⌈ If CanNmSynchronizedPncShutdownEnabled is set to TRUE the CanNm implementation shall provide the API CanNm\_ActivateTxPnShutdownMsg.⌋(

<span id="page-69-2"></span>**[SWS\_CanNm\_00521]** ⌈If CanNmSynchronizedPncShutdownEnabled is set to TRUE and

message transmission as active on the given NM-channel, set PNSR bit in the CBV

(nmChannelHandle), then the CanNm module shall consider the PN shutdown

CanNm\_ActivateTxPnShutdownMsg is called with a valid NM-Channel

NetworkHandleType nmChannelHandle

to 1 and return with E\_OK.⌋( RS\_Nm\_02542, RS\_Nm\_02572)

<span id="page-69-1"></span>**8.3.22 CanNm\_DeactivateTxPnShutdownMsg**

*Service Name* CanNm\_DeactivateTxPnShutdownMsg

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

0.

CanNm implementation shall provide the API

to 0 and return with E\_OK.⌋(RS\_Nm\_02572)

<span id="page-70-0"></span>**8.4 Call-back Notifications**

<span id="page-70-1"></span>**8.4.1 CanNm\_TxConfirmation**

*Service Name* CanNm\_TxConfirmation

)

**[SWS\_CanNm\_00228]**⌈

*Service ID [hex]* 0x40

*Sync/Async* Synchronous

*Syntax*

CanNm\_DeactivateTxPnShutdownMsg.⌋(RS\_Nm\_02572)

*Available via* CanNm.h

⌋(RS\_Nm\_02572)

*[hex]* 0xf5

*Sync/Async* Synchronous

Handle.

71 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

*Reentrancy* Reentrant for different nmChannelHandle. Non reentrant for the same nmChannel

E\_NOT\_OK: Request has not been accepted.

NM indicate to deactive the transmission of PN shutdown messages on the given NM-Channel. This result in transmission of a usual NM-PDUs with PNSR bit set to

**[SWS\_CanNm\_00522]** ⌈ If CanNmSynchronizedPncShutdownEnabled is set to TRUE the

<span id="page-70-2"></span>**[SWS\_CanNm\_00523]** ⌈If CanNmSynchronizedPncShutdownEnabled is set to TRUE and

message transmission as inactive on the given NM-channel, set PNSR bit in the CBV

CanNm\_DeactivateTxPnShutdownMsg is called with a valid NM-Channel

void CanNm\_TxConfirmation (

 PduIdType TxPduId, Std\_ReturnType result

(nmChannelHandle), then the CanNm module shall consider the PN shutdown

*(in)* nmChannelHandle Identifier of the NM-Channel where the PNC shutdown process is stopped.

*Return value* Std\_ReturnType E\_OK:Request has been accepted.

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU failed.

PDU, or the failure to transmit a PDU.

**[SWS\_CanNm\_00283]** ⌈Caveats of CanNm\_TxConfirmation:

The CanNm module is initialized correctly.⌋()

void CanNm\_RxIndication ( PduIdType RxPduId,

const PduInfoType\* PduInfoPtr

Id ID of the received PDU.

PDU.

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

TxPduId ID of the PDU that has been transmitted.

*Description* The lower layer communication interface module confirms the transmission of a

 The call context is either on interrupt level (interrupt mode) or on task level (polling mode). This callback service is re-entrant for multiple CAN controller

**[SWS\_CanNm\_00284]** ⌈Configuration of CanNm\_TxConfirmation: Optional (Only available if CanNmPassiveModeEnabled and CanNmImmediateTxConfEnabled are set to

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* CanNm.h

usage.

<span id="page-71-0"></span>**8.4.2 CanNm\_RxIndication**

*Service Name* CanNm\_RxIndication

)

RxPdu

Pdu InfoPtr

**[SWS\_CanNm\_00231]**⌈

FALSE).⌋ ()

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x42

*Sync/Async* Synchronous

72 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

Contains the length (SduLength) of the received PDU, a pointer to a buffer (SduDataPtr) containing the PDU, and the MetaData related to this

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Return value* None

of the CAN Driver.

*Available via* CanNm.h

73 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

*Description* Enables the PN filter functionality on the indicated NM channel. Availability: The API is only available if CanNmGlobalPnSupport is TRUE.

*Description* Indication of a received PDU from a lower layer communication interface module.

**Note**: The callback function CanNm\_RxIndication called by the CAN Interface and implemented by the CanNm module. It is called in case of a receive indication event

 Until this service returns the CAN Interface will not access canSduPtr. The canSduPtr is only valid and can be used by upper layers until the indication returns. CAN Interface guarantees that the number of configured bytes for this canNmRxPduId is valid. The call context is either on interrupt level (interrupt mode) or on task level (polling mode). This callback service is re-entrant for

**[SWS\_CanNm\_00285]** ⌈Caveats of CanNm\_RxIndication:

The CanNm module is initialized correctly.⌋()

*Reentrancy* Reentrant (but not for the same NM-channel)

void CanNm\_ConfirmPnAvailability ( NetworkHandleType nmChannelHandle

*(in)* nmChannelHandle Identification of the NM-channel

multiple CAN controller usage.

<span id="page-72-0"></span>**8.4.3 CanNm\_ConfirmPnAvailability**

*Service Name* CanNm\_ConfirmPnAvailability

)

**[SWS\_CanNm\_00344]**⌈

*[hex]* 0x16

*(inout)* None

*(out)* None

*Return value* None

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Available via* CanNm.h

module is initialized correctly.⌋()

<span id="page-73-0"></span>**8.4.4 CanNm\_TriggerTransmit**

*Name* CanNm\_TriggerTransmit

)

*Sync/Async* Synchronous

*(inout)* PduInfoPtr

Std\_- Return-Type

*(out)* None

 PduIdType TxPduId, PduInfoType\* PduInfoPtr

**[SWS\_CanNm\_91001]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

⌋()

*Available via* CanNm.h

*[hex]* 0x41

⌋()

74 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Note:** The PNC bit vector is not updated within the call of CanNm\_TriggerTransmit but upfront of each NM message transmission request (see SWS\_CanNm\_00518). This

**[SWS\_CanNm\_00345]** ⌈ Caveats of CanNm\_ConfirmPnAvailability: The CanNm

**[SWS\_CanNm\_00346]** ⌈ Configuration of CanNm\_ConfirmPnAvailability: Optional

(Only available if CanNmGlobalPnSupport is set to TRUE).⌋()

Std\_ReturnType CanNm\_TriggerTransmit (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*(in)* TxPduId ID of the SDU that is requested to be transmitted.

copied bytes.

NOT\_OK without changing PduInfoPtr.

Contains a pointer to a buffer (SduDataPtr) to where the SDU data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU data in SduLength.

E\_OK: SDU has been copied and SduLength indicates the number of

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid data.

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_

ensures a common handling independent of the CanIfTxPduTriggerTransmit setting

CanNmComUserDataSupport is enabled, CanNm shall collect the NM User Data from the referenced NM I-PDU by calling PduR\_CanNmTriggerTransmit and copy the data to

**[SWS\_CanNm\_00351]** ⌈The function CanNm\_TriggerTransmit shall copy the NM

the user data range of the NM-PDU.⌋(RS\_Nm\_02503, SRS\_BSW\_00483)

PDU data of the according NM PDU requested by TxPduId⌋(RS\_Nm\_02503,

**Note:** The function CanNm\_TriggerTransmit might be called by the CanIf in an

*Description* Main function of the CanNm which processes the algorithm describes in that

Note that as requirement SWS\_BSW\_00037 specifies, CanNm\_MainFunction will

return without executing any functionality if the module is not initialized.

In this chapter all interfaces required from other modules are listed.

**[SWS\_CanNm\_00510]** ⌈If CanNm\_TriggerTransmit is called and

void CanNm\_MainFunction (

(TRUE or FALSE).

SRS\_BSW\_00483)

interrupt context.

*Syntax*

⌋()

*Service ID* 

<span id="page-74-0"></span>**8.5 Scheduled Functions**

<span id="page-74-1"></span>**8.5.1 CanNm\_MainFunction**

*Service Name* CanNm\_MainFunction

 void )

document.

*Available via* SchM\_CanNm.h

<span id="page-74-2"></span>**8.6 Expected Interfaces**

<span id="page-74-3"></span>**8.6.1 Mandatory Interfaces**

**[SWS\_CanNm\_00324]**⌈

the module.

**[SWS\_CanNm\_00234]**⌈

*[hex]* 0x13

75 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

This chapter defines all interfaces which are required to fulfill the core functionality of

*API Function Header* 

Det\_Report-

Nm\_BusSleep-

Nm\_Network-

Nm\_Network-

Nm\_Prepare-

of the module.

CanSM\_Tx-TimeoutException

Nm\_CarWakeUp-

Nm\_CoordReady-

Nm\_CoordReady-

Nm\_Forward-SynchronizedPnc-

Shutdown

Nm\_PduRx-

ToSleep-Cancellation

⌋()

StartIndication Nm.h

<span id="page-75-0"></span>**8.6.2 Optional Interfaces**

**[SWS\_CanNm\_00325]**⌈

*API Function Header* 

*File Description*

Mode.

Sleep Mode.

*File Description*

CanIf\_Transmit CanIf.h Requests transmission of a PDU.

Det\_ReportError Det.h Service to report development errors.

request.

CanSM\_ CanIf.h

Nm.h

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then

Mode Nm.h Notification that the network management has entered Network Mode.

BusSleepMode Nm.h Notification that the network management has entered Prepare Bus-

This chapter defines all interfaces which are required to fulfill an optional functionality

Indication Nm.h This function is called by a <Bus>Nm to indicate reception of a CWU

the Control Bit Vector is set back to 0.

ToSleepIndication Nm.h Sets an indication, when the NM Coordinator Sleep Ready bit in the

Control Bit Vector is set

Indication Nm.h Notification that a NM message has been received.

Notification that a NM-message has been received in the Bus-Sleep Mode, what indicates that some nodes in the network have already

This function shall notify the CanSM module, that the CanNm has detected for the affected partial CAN network a tx timeout exception, which shall be recovered within the respective network state machine

Nm.h Cancels an indication, when the NM Coordinator Sleep Ready bit in

Notification that the network management has received a PN

shutdown message on a particular NM-channel. This is used to grant a nearly synchronized PNC shutdown across the entire PN topology.

Mode Nm.h Notification that the network management has entered Bus-Sleep

this callout shall be called.

entered the Network Mode.

of the CanSM module.

76 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

Nm\_PncBitVector- Nm.h Indication that a bus specific network management has received a

vector. This is used to aggregate the external PNC requests. The function evaluate if a relevant PNC request (PNC bit set to '1') is available in the given PNC bit vector. If a relevant PNC request is available (PNC bit passes the PNC bit vector filter), then the RelevantPncRequestDetectedPtr refers to a boolean with value set to TRUE. Otherwise refer to booelan with value set to FALSE. RelevantPncRequestDetectedPtr is evaluated by the callee <Bus>Nm module to qualify the further processing of the received

transmission for the given PNC bit vector on the given NM-Channel.

Notification that the network management has detected that not all other nodes on the network are longer ready to enter Bus-Sleep

Service to indicate that an NM message with set Repeat Message Re- quest Bit has been received. This is needed for node detection

PNC requests for transmission within the Nm message.

nodes on the network are ready to enter Bus-Sleep Mode.

and the Dynamic PNC-to-channel-mapping feature.

Nm.h Notification that the state of the lower layer <Bus>Nm has changed.

Indication of a received PDU from a lower layer communication

The lower layer communication interface module confirms the transmission of a PDU, or the failure to transmit a PDU.

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by Pdu InfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_

RxIndication NM message on a particular NM-channel that contain a PNC bit

NM-PDU.

Mode.

TxConfirmation Nm.h Function called by <Bus>Nms to confirm the state of the

TxIndication Nm.h Function called by <Bus>Nms to request the aggregated internal

SleepIndication Nm.h Notification that the network management has detected that all other

Exception Nm.h Service to indicate that an attempt to send an NM message failed.

NOT\_OK without changing PduInfoPtr.

interface module.

Nm\_PncBitVector-

Nm\_PncBitVector-

SleepCancellation Nm.h

Nm.h

PduR\_ Can Nm.h

PduR\_ Can Nm.h

PduR\_ Can Nm.h

CanNm does not provide any configurable interfaces.

<span id="page-76-0"></span>**8.6.3 Configurable interfaces**

<span id="page-76-1"></span>**8.6.4 Job End Notification**

Nm\_Remote-

Nm\_Remote-

Nm\_Repeat-Message-Indication

Nm\_State-Change-Notification

Nm\_TxTimeout-

PduR\_CanNmRx-

PduR\_CanNm-TriggerTransmit

PduR\_CanNmTx-Confirmation

⌋()

Indication

77 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

CanNm does not provide any job end notifications.

CanNm does not provide any service interfaces.

<span id="page-77-0"></span>**8.7 Service Interfaces**

78 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

Message Timeout Timer

> Message Timeout Timer

Message Cycle Timer

CanIf\_Transmit()

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

CanNm\_TxConfirmation(PduIdType, E\_OK)

CanNm\_TxConfirmation()

Message Cycle Timer

CanNm\_RxIndication(PduIdType, PduInfoType\*)

CanNm\_RxIndication

()

StartTimer(CANNM\_MSG\_TIMEOUT\_TIME)

StartTimer(CANNM\_MSG\_REDUCED\_TIME)

StartTimer(CANNM\_MSG\_TIMEOUT\_TIME)

StopTimer()

TimerExpired()

StartTimer(CANNM\_MSG\_CYCLE\_TIME)

<span id="page-78-0"></span>**9 Sequence diagrams**

<span id="page-78-1"></span>**9.1 CanNm Transmission**

loop Repeated for every Transmission

Status: Proposed (CanNm 1.8.0), changes due

<span id="page-78-2"></span>**9.2 CanNm Reception**

opt CANNM\_BUS\_LOAD\_REDUCTION\_ENABLED = ON

to CAN NM merge by UH9 Comments:

> «module» CanNm

loop Repeated for every Reception

Status: Proposed (CanNm 1.8.0), changes due

to CAN NM merge by UH9

Comments:

«module» CanNm

79 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

AUTOSAR CP R22-11

«module» CanIf

«module» CanIf

«module» CanNm

Network Mode Normal Operation

Prepare Bus-Sleep Mode

Bus-Sleep Mode

Timer expires ()

Timer expires ()

Network Mode Ready Sleep

No Communication

No Communication

Silent Communication

«module» FrNm

Network Mode Normal Operation

Nm\_RemoteSleepIndication(NetworkHandleType)

Nm\_RemoteSleepIndication(NetworkHandleType)

Start shutdown timers()

Shutdown timer expires()

FrNm\_NetworkRelease(Std\_ReturnType,

Nm\_SynchronizationPoint(NetworkHandleType)

FrNm\_RequestBusSynchronization(Std\_ReturnType,

NetworkHandleType)

NetworkHandleType)

Network Mode Ready Sleep

Repetition cycle boundary()

Last repetition cycle finished()

Repetition cycle boundary()

Bus Sleep Mode

CanNm\_NetworkRelease(Std\_ReturnType,

CanNm\_RequestBusSynchronization(Std\_ReturnType,

FrSM\_RequestComMode(ComM\_ModeType,

Nm\_PrepareBusSleepMode(NetworkHandleType)

CanSM\_RequestComMode(Std\_ReturnType, NetworkHandleType,

Nm\_BusSleepMode(NetworkHandleType)

CanSM\_RequestComMode(Std\_ReturnType, NetworkHandleType,

NetworkHandleType)

NetworkHandleType)

ComM\_ModeType)

ComM\_ModeType)

Shutdown timer expires()

NetworkHandleType)

Nm\_BusSleepMode(NetworkHandleType)

<span id="page-79-0"></span>**9.3 Nm Coordination**

«module» Nm

«module» ComM

The NM Coordinator ECU "ready to sleep" but cluster to be coordinated is not. Thus NM must not "release bus communication" yet.

NetworkHandleType)

Nm\_NetworkRelease(Std\_ReturnType,

par synchronous NM shutdown

ComM\_Nm\_BusSleepMode (NetworkHandleType)

[FlexRay]

[CAN]

ComM\_Nm\_PrepareBusSleepMode

(NetworkHandleType)

ComM\_Nm\_BusSleepMode (NetworkHandleType)

80 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

AUTOSAR CP R22-11

«module» FrSm

«module» CanSM

<span id="page-80-0"></span>**10 Configuration specification**

<span id="page-80-1"></span>**10.1 How to read this chapter**

*SWS\_BSWGeneral [\[10\].](#page-9-5)*

CanNm.

specific.

specific.

CanNm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification chapter 10.1 describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave chapter 10.1 in the specification to guarantee comprehension.

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

Additionally it is highly recommended to read the document *Specification of ECU* 

The following chapters summarize all configuration parameters. The detailed

The configuration parameters as defined in this chapter are used to create a data model for an AUTOSAR tool chain. The realization in the code is implementation

The configuration parameters as defined in this chapter are used to create a data model for an AUTOSAR tool chain. The realization in the code is implementation

The configuration parameters are divided in parameters which are used to enable features, parameters which affect all channels of the CanNm and parameters which

*Configuration* [\[6\].](#page-9-14) This document describes the AUTOSAR configuration methodology and the AUTOSAR configuration meta model in detail.

meanings of the parameters are described in the chapters [7](#page-22-0) and [7.17.](#page-49-7)

<span id="page-80-2"></span>**10.2 Containers and configuration parameters**

affect the respective channels of the CanNm.

<span id="page-80-3"></span>**10.2.1 CanNm Global Configuration Overview**

**Figure 10-1 CanNm top level configuration overview**

Chapter 10.3 specifies published information of the module CanNm.

81 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

CanNmGlobalConfig:

+container EcucParamConfContainerDef +subContainer

AUTOSAR CP R22-11

CanNmChannelConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

CanNmDevErrorDetect: EcucBooleanParamDef

CanNmVersionInfoApi: EcucBooleanParamDef

CanNmUserDataEnabled: EcucBooleanParamDef

CanNmRemoteSleepIndEnabled: EcucBooleanParamDef

CanNmBusSynchronizationEnabled: EcucBooleanParamDef

> CanNmGlobalPnSupport: EcucBooleanParamDef

defaultValue = false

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

+parameter

+parameter

+parameter

+subContainer

+parameter

**Figure 10-2 Parameters of CanNm global configuration**

**SWS Item** [ECUC\_CanNm\_00087]

<span id="page-81-0"></span>**10.2.2 CanNm**

**Module Name** CanNm

+parameter

CanNmBusLoadReductionEnabled: EcucBooleanParamDef

CanNmPassiveModeEnabled: EcucBooleanParamDef

CanNmPduRxIndicationEnabled: EcucBooleanParamDef

CanNmStateChangeIndEnabled: EcucBooleanParamDef

CanNmComControlEnabled: EcucBooleanParamDef

CanNmImmediateRestartEnabled: EcucBooleanParamDef

CanNmImmediateTxconfEnabled: EcucBooleanParamDef

CanNmComUserDataSupport: EcucBooleanParamDef

CanNmChannelConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

CanNmDynamicPncToChannelMappingSupport: EcucBooleanParamDef

defaultValue = false

defaultValue = false

CanNmGlobalConfig: EcucParamConfContainerDef

82 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

AUTOSAR CP R22-11

CanNmMainFunctionPeriod: EcucFloatParamDef max = INF min = 0

+parameter

+parameter

CanNmCoordinatorSyncSupport: EcucBooleanParamDef

VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-

This container contains the global configuration parameter of the Can Nm. The parameters and the parameters of the sub containers shall be mapped to the C data type CanNm\_ConfigType (for parameters where

it is possible) which is passed to the CanNm\_Init function.

This container contains the global configuration parameter of the CanNm. The parameters and the parameters of the sub containers shall be mapped to the C data type CanNm\_ConfigType (for parameters where it is possible) which is passed to the

**Description** Configuration Parameters for the Can Nm module.

COMPILE

**Name Multiplicity Scope / Dependency**

**Post-Build Variant** 

**Supported Config** 

**Included Containers**

**Variants**

**Container** 

CanNm-Global-Config

**Container** 

**Description**

**Parent** 

**Support** true

1

<span id="page-82-0"></span>**10.2.3 CanNmGlobalConfig SWS Item** [ECUC\_CanNm\_00001]

**Name** CanNmGlobalConfig

CanNm\_Init function.

**Parameter Name** CanNmBusLoadReductionEnabled

**Description** Pre-processor switch for enabling busload reduction support.

**SWS Item** [ECUC\_CanNm\_00040]

**Parent Container** CanNmGlobalConfig

**Type** EcucBooleanParamDef

**Container** CanNm

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Configuration** 

**Value** 

83 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Link time** --

**Pre-compile time** X All Variants

dependency: CanNmBusLoadReductionEnabled = false if CanNmPassive

ModeEnabled == true or CanNmGlobalPnSupport == true

**Description** Pre-processor switch for enabling bus synchronization support. This feature is

**Pre-compile time** X All Variants

then Equal(NmBusSynchronizationEnabled) else Equal(False)

dependency: calculationFormula = If (CanNmPassiveModeEnabled == False)

**Link time** --

**Post-build time** --

**Description** Pre-processor switch for enabling the Communication Control support.

required for gateway nodes only.

**Class Post-build time** --

scope: local

**Parameter Name** CanNmBusSynchronizationEnabled

scope: ECU

**SWS Item** [ECUC\_CanNm\_00013]

**Parent Container** CanNmGlobalConfig

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: ECU

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Parameter Name** CanNmComControlEnabled

**SWS Item** [ECUC\_CanNm\_00006]

**Parent Container** CanNmGlobalConfig

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

**Scope / Dependency**

84 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

dependency: If (CanNmPassiveModeEnabled == False) then Equal(NmCom

ControlEnabled) else Equal(False)

Setting of NMUserData via SWC.

**Description** Preprocessor switch for enabling the Tx path of Com User Data. Use case:

**Pre-compile time** X All Variants

dependency: If CanNmPassiveModeEnabled == True OR if all bytes of the NM PDU are used for NM System Bytes and for the PNC bit vector and no space is left for user data, then CanNmComUserDataSupport shall be set to False.

**Link time** --

**Post-build time** --

**Description** Enables/disables the coordinator synchronization support.

**SWS Item** [ECUC\_CanNm\_00044]

**Parent Container** CanNmGlobalConfig

**Type** EcucBooleanParamDef

scope: ECU

**SWS Item** [ECUC\_CanNm\_00080]

**Parent Container** CanNmGlobalConfig

**Type** EcucBooleanParamDef

**Parameter Name** CanNmCoordinatorSyncSupport

scope: ECU

**Multiplicity** 1

**Default value** --

**Variant Value** false

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Scope / Dependency**

**Class**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Parameter Name** CanNmComUserDataSupport

85 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Link time** --

**Post-build time** --

NmPassiveModeEnabled is set to TRUE.

**Pre-compile time** X All Variants

dependency: CanNmCoordinatorSyncSupport has to be set to FALSE if Can

Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

**Pre-compile time** X All Variants

Precompile time switch to enable the dynamic PNC-to-channel-mapping

False: Dynamic PNC-to-channel-mapping is disabled True: Dynamic PNC-to-

dependency: CanNmDynamicPncToChannelMappingSupport == TRUE only allowed if CanNmGlobalPnSupport == TRUE and CanNmPassiveMode

**Link time** --

**Post-build time** --

**SWS Item** [ECUC\_CanNm\_00002]

**Parameter Name** CanNmDevErrorDetect

**Type** EcucBooleanParamDef

**Parent Container** CanNmGlobalConfig

**Description**

**Description**

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_CanNm\_00094]

**Parent Container** CanNmGlobalConfig

**Type** EcucBooleanParamDef

handling.

scope: ECU

Enabled == FALSE

**Parameter Name** CanNmDynamicPncToChannelMappingSupport

channel-mapping is enabled

**Value Configuration Class**

86 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**SWS Item** [ECUC\_CanNm\_00086]

**Parameter Name** CanNmGlobalPnSupport

**Description** Pre-processor switch for enabling partial networking support globally.

**Link time** --

**Post-build time** --

**Description** Pre-processor switch for enabling the immediate transmission of a NM PDU

upon bus-communication request in Prepare-Bus-Sleep mode.

**Pre-compile time** X All Variants

dependency: Must not be defined if CanNmPassiveModeEnabled==true

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Parent Container** CanNmGlobalConfig

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_CanNm\_00009]

**Parent Container** CanNmGlobalConfig

**Type** EcucBooleanParamDef

**Parameter Name** CanNmImmediateRestartEnabled

scope: local

**Parameter Name** CanNmImmediateTxconfEnabled

**SWS Item** [ECUC\_CanNm\_00041]

**Parent Container** CanNmGlobalConfig

**Value Configuration Class**

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

87 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Description** Enable/disable the immediate tx confirmation.

scope: ECU

**SWS Item** [ECUC\_CanNm\_00032]

**Parent Container** CanNmGlobalConfig

**Type** EcucFloatParamDef

**Parameter Name** CanNmMainFunctionPeriod

**Pre-compile time** X All Variants

**time** <sup>X</sup> VARIANT-PRE-COMPILE

BUILD

VARIANT-LINK-TIME, VARIANT-POST-

dependency: CanNmImmediateTxconfEnabled shall not be enabled if Can

**Link time** --

**Post-build time** --

NmPasiveModeEnabled is enabled.

**Description** Call cycle in seconds of CanNm\_MainFunction.

**Pre-compile** 

**Link time** X

**Post-build time** --

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Scope / Dependency**

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item** [ECUC\_CanNm\_00010]

**Parent Container** CanNmGlobalConfig

**Parameter Name** CanNmPassiveModeEnabled

**Range** ]0 .. INF[

**Class**

**Type** EcucBooleanParamDef

88 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Description** Pre-processor switch for enabling support of the Passive Mode.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: calculationFormula = Equal(NmPduRxIndicationEnabled)

**Link time** --

**Post-build time** --

**Description** Pre-processor switch for enabling remote sleep indication support. This feature is required for gateway nodes only.

**Link time** --

**Post-build time** --

**Type** EcucBooleanParamDef

**Default value** --

**Value Configuration Class**

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_CanNm\_00055]

**Parent Container** CanNmGlobalConfig

**Type** EcucBooleanParamDef

**Parameter Name** CanNmRemoteSleepIndEnabled

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_CanNm\_00011]

**Parent Container** CanNmGlobalConfig

**Type** EcucBooleanParamDef

**Parameter Name** CanNmPduRxIndicationEnabled

**Description** Pre-processor switch for enabling the PDU Rx Indication.

89 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Value Pre-compile time** X All Variants

dependency: calculationFormula = If (CanNmPassiveModeEnabled == False)

**Pre-compile time** X All Variants

dependency: calculationFormula = Equal(NmStateChangeIdEnabled)

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Pre-processor switch for enabling the CAN NM state change

then Equal(NmRemoteSleepIndEnabled) else Equal(False)

scope: local

**SWS Item** [ECUC\_CanNm\_00012]

**Parent Container** CanNmGlobalConfig

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Parameter** 

**Multiplicity** 1

**Default value** --

**Variant Value** false

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Parent** 

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_CanNm\_00004]

**Name** CanNmUserDataEnabled

**Container** CanNmGlobalConfig

**Type** EcucBooleanParamDef

**Parameter Name** CanNmStateChangeIndEnabled

notification.

**Description** Pre-processor switch for enabling user data support.

**Configuration** 

**Class**

**Scope / Dependency**

90 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

dependency: CanNmUserDataEnabled shall be set to FALSE, if all bytes of the NM PDU are used for NM System Bytes and for the PNC bit vector and no space is left for user data. Otherwise the parameter shall be set according the following

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

Config 1..\* This container contains the channel specific configuration parameter of the CanNm.

**[SWS\_CanNm\_00202]** ⌈The container CanNmChannelConfig specifies configuration parameter that shall be located in a data structure of type **CanNm\_ConfigType**.⌋()

**[SWS\_CanNm\_00203]** ⌈Runtime configurable parameters listed below shall be

configurable for each network management cluster separately.⌋()

formular: calculationFormula =Equal(NmUserDataEnabled).

**Description** Pre-processor switch for enabling version info API support.

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_CanNm\_00003]

**Parameter Name** CanNmVersionInfoApi

**Parent Container** CanNmGlobalConfig

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Container Name Multiplicity Scope / Dependency**

<span id="page-90-0"></span>**10.2.4 CanNm Channel Configuration Overview**

**Value Configuration Class**

**Included Containers**

CanNmChannel-

91 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

CanNmChannelConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

> CanNmMsgCycleTime: EcucFloatParamDef max = 65.535 min = 0.001

CanNmRemoteSleepIndTime: EcucFloatParamDef min = 0.001 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

CanNmBusLoadReductionActive: EcucBooleanParamDef

CanNmTimeoutTime: EcucFloatParamDef max = 65.535 min = 0.002

CanNmWaitBusSleepTime: EcucFloatParamDef min = 0.001 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1 CanNmRepeatMessageTime: EcucFloatParamDef max = 65.535 min = 0

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

CanNmMsgCycleOffset: EcucFloatParamDef max = 65.535 min = 0

CanNmPduCbvPosition: EcucEnumerationParamDef

CanNmPduNidPosition: EcucEnumerationParamDef

CanNmMsgReducedTime: EcucFloatParamDef max = 65.535 min = 0.001

CanNmMsgTimeoutTime: EcucFloatParamDef min = 0.001 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

CanNmImmediateNmTransmissions: EcucIntegerParamDef

max = 255 CanNmImmediateNmCycleTime:

+parameter

+parameter

+parameter

+reference

+reference

min = 0

+subContainer

+subContainer

+parameter

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

CanNmTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CanNmRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> CanNmNodeDetectionEnabled: EcucBooleanParamDef CanNmRepeatMsgIndEnabled: EcucBooleanParamDef

CanNmComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

CanNmDynamicPncToChannelMappingEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

CanNmNodeIdEnabled: EcucBooleanParamDef

92 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

+parameter

+destination

+parameter

CanNmNodeId: EcucIntegerParamDef max = 255 min = 0

CanNmActiveWakeupBitEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

CANNM\_PDU\_OFF: EcucEnumerationLiteralDef

CANNM\_PDU\_BYTE\_0: EcucEnumerationLiteralDef

CANNM\_PDU\_OFF: EcucEnumerationLiteralDef

CANNM\_PDU\_BYTE\_1: EcucEnumerationLiteralDef

CanNmCarWakeUpRxEnabled: EcucBooleanParamDef defaultValue = false

CanNmCarWakeUpBitPosition: EcucIntegerParamDef max = 7 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

CanNmCarWakeUpBytePosition: EcucIntegerParamDef min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1 CanNmCarWakeUpFilterEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

CanNmCarWakeUpFilterNodeId: EcucIntegerParamDef max = 255 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+literal

+literal

+literal

+literal

+literal

+literal

CANNM\_PDU\_BYTE\_0: EcucEnumerationLiteralDef CANNM\_PDU\_BYTE\_1: EcucEnumerationLiteralDef

CanNmTxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

EcucFloatParamDef min = 0.0010 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

CanNmRxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

> CanNmStayInPbsEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

CanNmSynchronizedPncShutdownEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

VARIANT-PRE-COMPILE, VARIANT-LINK-TIME,

VARIANT-LINK-TIME, VARIANT-POST-

VARIANT-LINK-TIME, VARIANT-POST-

VARIANT-POST-BUILD

**Figure 10-3 CanNm Channel Configuration Overview**

**SWS Item** [ECUC\_CanNm\_00017]

**Container Name** CanNmChannelConfig

**Parent Container** CanNmGlobalConfig

the CanNm.

**Pre-compile time** <sup>X</sup>

**Post-build time** --

**SWS Item** [ECUC\_CanNm\_00084]

**Parent Container** CanNmChannelConfig

**Type** EcucBooleanParamDef

**Parameter Name** CanNmActiveWakeupBitEnabled

Nm module.

**Link time** X

**Post-build time** --

**Link time** X

**Post-build time** --

**Link time** --

<span id="page-92-0"></span>**10.2.5 CanNmChannelConfig**

**Post-Build Variant** 

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** false

**Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**Post-Build Variant** 

**Class**

**Multiplicity** 

**Multiplicity** true

93 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

BUILD

BUILD

**Description** This container contains the channel specific configuration parameter of

**Description** Enables/Disables the handling of the Active Wakeup Bit in the Can

dependency: This parameter is only valid if CanNmPassiveMode

false: Only NM PDUs with a PNI bit = true and containing a PN request for this

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: only valid if NmPnEiraCalcEnabled == true or NmPnEraCalc

ECU triggers the standard RX indication handling true: Every NM PDU

**Scope / Dependency**

**Description**

**Multiplicity** 0..1

**Default value** false

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

**SWS Item** [ECUC\_CanNm\_00068]

**Parent Container** CanNmChannelConfig

**Type** EcucBooleanParamDef

**Parameter Name** CanNmAllNmMessagesKeepAwake

scope: local

Enabled is False.

Specifies if CanNm drops irrelevant NM PDUs.

triggers the standard RX indication handling

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** --

**Post-build time** --

scope: local

**Parameter Name** CanNmBusLoadReductionActive

is active or not.

**SWS Item** [ECUC\_CanNm\_00042]

**Parent Container** CanNmChannelConfig

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** --

Enabled == true

94 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Description** This parameter defines if bus load reduction for the respective NM channel

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** --

ReductionEnabled == false

**Description** Specifies the Bit position of the CWU within the NM PDU.

**Pre-compile** 

**Pre-compile** 

scope: local

TRUE

**SWS Item** [ECUC\_CanNm\_00076]

**Parent Container** CanNmChannelConfig

**Parameter Name** CanNmCarWakeUpBytePosition

**Link time** X

**Post-build time** --

**Link time** X

**Post-build time** --

scope: local

**Parameter Name** CanNmCarWakeUpBitPosition

**SWS Item** [ECUC\_CanNm\_00075]

**Parent Container** CanNmChannelConfig

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 .. 7

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**Scope / Dependency**

**Class**

**Default value** --

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: CanNmBusLoadReductionActive = false if CanNmBusLoad

**time** <sup>X</sup> VARIANT-PRE-COMPILE

**time** <sup>X</sup> VARIANT-PRE-COMPILE

BUILD

dependency: only available if CanNmCarWakeUpRxEnabled ==

BUILD

VARIANT-LINK-TIME, VARIANT-POST-

VARIANT-LINK-TIME, VARIANT-POST-

**Post-Build Variant** 

**Value Configuration** 

**Scope / Dependency**

**Class**

**Value** false

95 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Description** Specifies the Byte position of the CWU within the NM PDU.

**Post-build time** --

**Post-build time** --

scope: local

**SWS Item** [ECUC\_CanNm\_00077]

**Parent Container** CanNmChannelConfig

**Type** EcucBooleanParamDef

**Parameter Name** CanNmCarWakeUpFilterEnabled

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: only available if CanNmCarWakeUpRxEnabled == TRUE Can NmCarWakeupBytePosition >= number of enabled system bytes (CBV, NID)

If CWU filtering is supported, only the CWU bit within the NM PDU with source node identifier CanNmCarWakeUpFilterNodeId is considered as CWU request. FALSE - CWU filtering is not supported TRUE - CWU filtering is supported

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Multiplicity** 0..1

**Range** 0 .. 7

**Multiplicity** false

**Value** false

**Default value** --

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Description**

**Multiplicity** 0..1

**Default value** false

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Multiplicity** 

**Class**

**Type** EcucIntegerParamDef

96 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Post-build time** --

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

FilterNodeId is considered as CWU request.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** --

**Post-build time** --

scope: local

**SWS Item** [ECUC\_CanNm\_00074]

**Parent Container** CanNmChannelConfig

**Parameter Name** CanNmCarWakeUpRxEnabled

**Post-build time** --

scope: local

**Parameter Name** CanNmCarWakeUpFilterNodeId

**SWS Item** [ECUC\_CanNm\_00078]

**Parent Container** CanNmChannelConfig

**Type** EcucIntegerParamDef

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Source node identifier for CWU filtering. If CWU filtering is supported, only the CWU bit within the NM PDU with source node identifier CanNmCarWakeUp

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: only available if CanNmCarWakeUpFilterEnabled == TRUE

PDUs. FALSE - CarWakeUp not supported TRUE - CarWakeUp supported

dependency: only available if CanNmCarWakeUpRxEnabled == TRUE

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Multiplicity** 0..1

**Range** 0 .. 255

**Default value** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

**Multiplicity** 1

**Configuration** 

97 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Description** Enables or disables support of CarWakeUp bit evaluation in received NM

**Type** EcucBooleanParamDef

**Default value** false

**Dependency** scope: ECU

**Multiplicity** 0..1

**Default value** false

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Scope / Dependency**

**Multiplicity** 0..1

**Class**

**SWS Item** [ECUC\_CanNm\_00093]

**Parent Container** CanNmChannelConfig

**Type** EcucBooleanParamDef

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Description**

**Configuration** 

98 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Description** Defines the immediate NM PDU cycle time in seconds which is used for

CanNmImmediateNmTransmissions NM PDU transmissions.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** --

**Parameter Name** CanNmDynamicPncToChannelMappingEnabled

to-channel-mapping is enabled

**Post-build time** --

scope: ECU

**SWS Item** [ECUC\_CanNm\_00057]

**Parent Container** CanNmChannelConfig

**Type** EcucFloatParamDef

**Parameter Name** CanNmImmediateNmCycleTime

Support is TRUE

mapping feature.

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Channel-specific parameter to enable the dynamic PNC-to-channel-

**Pre-compile time** X VARIANT-PRE-COMPILE

False: Dynamic PNC-to-channel-mapping is disabled True: Dynamic PNC-

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: Shall only be TRUE if CanNmDynamicPncToChannelMapping

VARIANT-LINK-TIME, VARIANT-POST-

VARIANT-LINK-TIME, VARIANT-POST-

**Range** [0.001 .. 65.535]

**Default value** --

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Multiplicity** 1

**Default value** --

**Variant Value** false

**Range** 0 .. 255

**Multiplicity** 

**Class**

99 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

then "CanNmImmediateNmTransmissions > 0

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** --

scope: local

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

BUILD

BUILD

dependency: This parameter is only valid if CanNmImmediateNm

Defines the number of immediate NM PDUs which shall be transmitted. If the value is zero no immediate NM PDUs are transmitted. The cycle time of immeditate NM PDUs is defined by CanNmImmediateNmCycleTime.

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: If CanNmImmediateRestartEnabled = true then CanNmImmediate NmTransmissions = 0 If CanNmPnHandleMultipleNetworkRequests == True"

**Link time** X

**Post-build time** --

**Link time** X

**Post-build time** --

Transmissions is greater one.

scope: local

**Parameter Name** CanNmImmediateNmTransmissions

**SWS Item** [ECUC\_CanNm\_00056]

**Parent Container** CanNmChannelConfig

**Type** EcucIntegerParamDef

**SWS Item** [ECUC\_CanNm\_00029]

**Parameter Name** CanNmMsgCycleOffset

**Parent Container** CanNmChannelConfig

**Type** EcucFloatParamDef

**Range** [0 .. 65.535]

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** true

**Value Configuration** 

**Class**

**Scope / Dependency**

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Multiplicity** 1

**Default value** --

**Variant Value** false

100 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** --

scope: ECU

**Description** Time offset in the periodic transmission node. It determines the start delay of

**Pre-compile time** X VARIANT-PRE-COMPILE

only valid if CanNmPassiveModeEnabled is False.

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: Parameter value < CanNmMsgCycleTime This parameter is

Period of a NM PDU in seconds. It determines the periodic rate in the "periodic transmission mode with bus load reduction" and is the basis for transmit scheduling in the "periodic transmission mode without bus load reduction".

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: This parameter is only valid if CanNmPassiveModeEnabled is

the transmission. Specified in seconds.

**Post-build time** --

scope: local

**SWS Item** [ECUC\_CanNm\_00028]

**Parameter Name** CanNmMsgCycleTime

**Parent Container** CanNmChannelConfig

**Type** EcucFloatParamDef

**Range** [0.001 .. 65.535]

False.

**SWS Item** [ECUC\_CanNm\_00043]

**Name** CanNmMsgReducedTime

**Container** CanNmChannelConfig

**Type** EcucFloatParamDef

**Range** [0.001 .. 65.535]

**Parameter** 

**Multiplicity** 1

**Default value** --

**Variant Value** true

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant** true

**Post-Build Variant Multiplicity** true

**Parent** 

101 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Description** Node specific bus cycle time in the periodic transmission mode with bus load

**Pre-compile time** X VARIANT-PRE-COMPILE

Enabled == False Otherwise this parameter is notused.

Time and provides an error notification otherwise.

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: 0,5 \* CanNmMsgCycleTime <= CanNmMsgReducedTime < CanNm MsgCycleTime This parameter is only valid if CanNmBusLoadReductionEnabled == True and CanNmBusLoadReductionActive == True and CanNmPassiveMode

When using Partial Network and this timeout is defined then CanNm monitors that a NM-PDU is transmitted successfully within this Transmission Timeout

reduction. Specified in seconds.

**Post-build time** --

scope: local

**SWS Item** [ECUC\_CanNm\_00030]

**Parameter Name** CanNmMsgTimeoutTime

**Parent Container** CanNmChannelConfig

**Type** EcucFloatParamDef

**Range** [0.001 .. 65.535]

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** --

**Post-build time** --

**Description** Precompile time switch to enable the node detection feature.

**Post-build time** --

scope: ECU

**SWS Item** [ECUC\_CanNm\_00031]

**Parent Container** CanNmChannelConfig

**Type** EcucIntegerParamDef

**Description** Node identifier of local node.

**Parameter Name** CanNmNodeId

**Multiplicity** 1

**Range** 0 .. 255

scope: local

**SWS Item** [ECUC\_CanNm\_00088]

**Parent Container** CanNmChannelConfig

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

**Parameter Name** CanNmNodeDetectionEnabled

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

parameter is only valid if CanNmPassiveModeEnabled and CanNmImmediate TxConfEnabled are set to FALSE and CanNmPnEnabled is set to TRUE.

dependency: CanNmMsgTimeoutTime < CanNmMsgCycleTime This

**Value**

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

**Multiplicity Configuration** 

102 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: Only valid if CanNmNodeIdEnabled is set to TRUE If CanNm

PassiveModeEnabled == True then CanNmNodeDetection = False

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**time** <sup>X</sup> VARIANT-PRE-COMPILE

BUILD

dependency: calculationFormula = Equal(NmNodeIdEnabled)

The value of the parameter represents the location of the Control Bit Vector in the NM PDU (CanNmPduByte0 means byte 0, CanNmPduByte1 means byte 1, Can

VARIANT-LINK-TIME, VARIANT-POST-

**Post-build time** X VARIANT-POST-BUILD

dependency: This parameter is only valid if CanNmNodeIdEnabled ==

**Default value** --

**Value Configuration** 

**Scope / Dependency**

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Parameter** 

**Description**

**Multiplicity** 1

**Parent** 

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_CanNm\_00026]

**Name** CanNmPduCbvPosition

**Container** CanNmChannelConfig

**Type** EcucEnumerationParamDef

**Class**

**Post-Build Variant Value** true

scope: local

**Pre-compile** 

**Link time** X

**Post-build time** --

**Description** Pre-processor switch for enabling the source node identifier.

True

**SWS Item** [ECUC\_CanNm\_00090]

**Parameter Name** CanNmNodeIdEnabled

**Parent Container** CanNmChannelConfig

**Type** EcucBooleanParamDef

103 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

Defines the position of the control bit vector within the NM PDU.

ImplementationType: CanNm\_PduPositionType

NmPduOff means source node identifier is not part of the NM PDU)

VARIANT-LINK-TIME, VARIANT-POST-

VARIANT-LINK-TIME, VARIANT-POST-

CANNM\_PDU\_BYTE\_0 Byte 0 is used

CANNM\_PDU\_BYTE\_1 Byte 1 is used

NmPduCbvPosition = CANNM\_PDU\_BYTE0

ImplementationType: CanNm\_PduPositionType

CANNM\_PDU\_BYTE\_0 Byte 0 is used

CANNM\_PDU\_BYTE\_1 Byte 1 is used

**Link time** X

**Post-build time** --

**Link time** X

**Post-build time** --

scope: ECU

**SWS Item** [ECUC\_CanNm\_00025]

**Name** CanNmPduNidPosition

**Container** CanNmChannelConfig

NM PDU)

**Type** EcucEnumerationParamDef

CANNM\_PDU\_OFF Control Bit Vector is not used

**Pre-compile time** X VARIANT-PRE-COMPILE

BUILD

dependency: CanNmPduNidPosition; If CanNmNodeDetectionEnabled == true then CanNmPduCbvPosition != CANNM\_PDU\_OFF if(CanNmPduCbvPosition != CANNM\_PDU\_OFF && CanNmPduNidPosition != CANNM\_PDU\_OFF) then Can NmPduCbvPosition != CanNmPduNidPosition if(CanNmPduCbvPosition != CANNM\_PDU\_OFF && CanNmPduNidPosition == CANNM\_PDU\_OFF) then Can

Defines the position of the source node identifier within the NM PDU.

The value of the parameter represents the location of the source node identifier in the NM PDU (CANNM\_PDU\_BYTE\_0 means byte 0, CANNM\_PDU\_BYTE\_1 means byte 1, CANNM\_PDU\_OFF means source node identifier is not part of the

**Range**

**Value** 

**Class**

**Scope / Dependency**

**Parameter** 

**Description**

**Range**

**Value** 

**Class**

**Post-Build** 

**Configuration** 

**Variant Value** false

**Multiplicity** 1

**Parent** 

**Post-Build** 

**Configuration** 

**Variant Value** false

104 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

CANNM\_PDU\_OFF Node Identification is not used

**Pre-compile time** X VARIANT-PRE-COMPILE

BUILD

dependency: CanNmPduCbvPosition; If CanNmNodeIdEnabled == true then Can NmPduNidPosition != CANNM\_PDU\_OFF if(CanNmPduNidPosition != CANNM\_ PDU\_OFF && CanNmPduCbvPosition != CANNM\_PDU\_OFF) then CanNmPdu NidPosition != CanNmPduCbvPosition if(CanNmPduNidPosition != CANNM\_ PDU\_OFF && CanNmPduCbvPosition == CANNM\_PDU\_OFF) then CanNmPdu

Enables or disables support of partial networking.

false: Partial networking Range not supported true: Partial

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: only valid if CanNmGlobalPnSupport == true

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Scope / Dependency**

**Description**

**Post-Build Variant** 

**Class**

scope: ECU

**SWS Item** [ECUC\_CanNm\_00066]

**Parent Container** CanNmChannelConfig

**Type** EcucBooleanParamDef

**Parameter Name** CanNmPnEnabled

**Multiplicity** 0..1

**Default value** false

**Multiplicity** true

**Post-Build Variant Value** true

**Multiplicity Configuration** 

**Value Configuration Class**

**Multiplicity** 0..1

**Default value** false

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_CanNm\_00073]

**Parent Container** CanNmChannelConfig

**Type** EcucBooleanParamDef

**Parameter Name** CanNmPnHandleMultipleNetworkRequests

NidPosition = CANNM\_PDU\_BYTE0

networking supported

105 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Description** Specifies if CanNm performs an additional transition from Network Mode to Repeat Message State (true) or not (false).

VARIANT-LINK-TIME, VARIANT-POST-

VARIANT-LINK-TIME, VARIANT-POST-

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

BUILD

BUILD

dependency: only valid if CanNmGlobalPnSupport == true

**Description** Timeout for Remote Sleep Indication. It defines the time in seconds how long it shall take to recognize that all other nodes are ready to sleep.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** --

scope: local

true

**Name** CanNmRepeatMessageTime

**SWS Item** [ECUC\_CanNm\_00022]

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: CanNmRemoteSleepIndTime >= CanNmMsgCycleTime CanNm RemoteSleepIndTime is only required if CanNmRemoteSleepIndEnabled =

**Link time** X

**Post-build time** --

**Link time** X

**Post-build time** --

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope / Dependency**

**Parameter** 

**Configuration** 

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_CanNm\_00023]

**Parent Container** CanNmChannelConfig

**Type** EcucFloatParamDef

**Range** [0.001 .. 65.535]

**Parameter Name** CanNmRemoteSleepIndTime

**Multiplicity** 

**Class**

**Multiplicity** false

**Value** false

106 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Parent** 

**Multiplicity** 1

**Default value** --

**Variant Value** false

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Parameter** 

**Multiplicity** 1

**Default value** --

**Variant Value** false

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Parent** 

**Container** CanNmChannelConfig

**Type** EcucFloatParamDef

**Range** [0 .. 65.535]

**Description** Timeout for Repeat Message State. It defines the time in seconds how long the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: CanNmRepeatMessageTime = n \* CanNmMsgCycleTime; CanNm RepeatMessageTime > CanNmImmediateNmTransmissions \* CanNmImmediate NmCycleTime Typically it should be equal to: n \* CanNmMsgCycleTime, where n denotes the number of NM PDUs that are normally sent in the Repeat Message State. The value of n decremented by one determines the amount of lost NM PDUs that can be tolerated by the node detection procedure. The value 0 denotes that no Repeat Message State is configured. It means that Repeat Message State is transient what implicates that it is left immediately after entrance and in result no start-up stability is guaranteed and no node detection procedure is possible.

NM shall stay in the Repeat Message State.

**Post-build time** --

scope: local

**SWS Item** [ECUC\_CanNm\_00089]

**Container** CanNmChannelConfig

**Type** EcucBooleanParamDef

**Name** CanNmRepeatMsgIndEnabled

received.

**Post-build time** --

107 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Description** Enable/disable the notification that a RepeatMessageRequest bit has been

dependency: CanNmRepeatMsgIndEnabled = FALSE if CanNmPassiveMode Enabled == TRUE or (CanNmNodeDetectionEnabled == FALSE && CanNm DynamicPncToChannelMappingEnabled == FALSE). CanNmRepeatMsgInd Enabled = TRUE if CanNmDynamicPncToChannelMappingEnabled == TRUE.

If this parameter is disabled Prepare Bus-Sleep Mode is left after CanNmWait BusSleepTime. If this parameter is enabled Prepare Bus-Sleep Mode can only

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Specifies if CanNm handle PN shutdown messages to support a synchronized PNC shutdown across a PN topology. This is only used for ECUs in the role of a top-level PNC coordinator or intermediate PNC coordinator. Thus, the PNC gateway functionality is enabled and therefore ERA calculation is used.

be left if ECU is powered off or any restart reason applies.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** --

**Parameter Name** CanNmSynchronizedPncShutdownEnabled

**Scope / Dependency**

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Description**

**Post-Build Variant Multiplicity**

**Multiplicity** 0..1

**Default value** false

**Post-Build** false

**Multiplicity** 1

**Default value** false

**Variant Value** false

**Dependency** scope: local

**SWS Item** [ECUC\_CanNm\_00097]

**Parent Container** CanNmChannelConfig

**Type** EcucBooleanParamDef

false

scope: ECU

**SWS Item** [ECUC\_CanNm\_00092]

**Parent Container** CanNmChannelConfig

**Type** EcucBooleanParamDef

**Parameter Name** CanNmStayInPbsEnabled

108 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

FALSE: synchronized PNC shutdown is disabled TRUE: synchronized PNC shutdown is enabled

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: Only available if CanNmPnEnabled == TRUE and NmPnEraCalc

Network Timeout for NM PDUs. It denotes the time in seconds how long the NM shall stay in the Ready Sleep State before transition into the Prepare Bus-

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: CanNmTimeoutTime > CanNmMsgCycleTime It shall be equal for

Timeout for bus calm down phase. It denotes the time in seconds how long the NM shall stay in the Prepare Bus-Sleep Mode before transition into Bus-Sleep

all nodes in the cluster. It shall be greater than CanNmMsgCycleTime.

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Post-build time** --

**Post-build time** --

scope: local

**SWS Item** [ECUC\_CanNm\_00020]

**Parameter Name** CanNmTimeoutTime

**Parent Container** CanNmChannelConfig

**Type** EcucFloatParamDef

**Range** [0.002 .. 65.535]

Enabled == TRUE.

Sleep Mode is initiated.

**Post-build time** --

Mode shall take place.

scope: ECU

**SWS Item** [ECUC\_CanNm\_00021]

**Parent Container** CanNmChannelConfig

**Parameter Name** CanNmWaitBusSleepTime

**Variant Value**

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Multiplicity** 1

**Default value** --

**Variant Value** false

**Configuration** 

109 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Pre-compile time** X VARIANT-PRE-COMPILE

**Multiplicity** 0..1

**Default value** --

**Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Container** 

**Configuration** 

**Included Containers**

**Dependency** scope: local

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Type** EcucFloatParamDef

**Range** [0.001 .. 65.535]

110 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

CanNmRxPdu 1..\* This container is used to configure the Rx PDU properties that are used for the CanNm Channel.

CanNmTxPdu 0..1 This container contains the CanNmTxConfirmationPduId and the

CanNmTxPduRef.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Description** This reference points to the unique channel defined by the ComMChannel and

**Pre-compile time** X VARIANT-PRE-COMPILE

provides access to the unique channel index value in ComMChannelId.

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Post-build time** --

parameter shall be mandatory.

scope: local

**Parameter Name** CanNmComMNetworkHandleRef

**Type** Symbolic name reference to ComMChannel

**Post-build time** --

**Name Multiplicity Scope / Dependency**

**SWS Item** [ECUC\_CanNm\_00018]

**Parent Container** CanNmChannelConfig

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: It shall be equal for all nodes in the cluster. It shall be long enough to make all Tx-buffer empty. In case CanNmStayInPbsEnabled is disabled this

This optional container is used to configure the UserNm PDU. This container is only available if CanNmComUserDataSupport is

CanNmUser-

**Container** 

**Parent** 

DataTxPdu 0..1

<span id="page-110-0"></span>**10.2.6 CanNmRxPdu**

**Name** CanNmRxPdu

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**SWS Item** [ECUC\_CanNm\_00039]

**Parameter Name** CanNmRxPduRef

**Parent Container** CanNmRxPdu

**SWS Item** [ECUC\_CanNm\_00038]

**Container** CanNmChannelConfig

CanNm Channel.

**SWS Item** [ECUC\_CanNm\_00054]

**Parameter Name** CanNmRxPduId

**Parent Container** CanNmRxPdu

enabled.

**Description** This container is used to configure the Rx PDU properties that are used for the

**Description** This parameter defines the Rx PDU ID of the CanIf L-PDU range that is

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

associated with this CanNm channel.

111 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Description** Reference to the global PDU that is used by this CanNm channel.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_CanNm\_00036]

**Container** CanNmChannelConfig

Ref.

**SWS Item** [ECUC\_CanNm\_00048]

**Parent Container** CanNmTxPdu

**Parameter Name** CanNmTxConfirmationPduId

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Parent** 

<span id="page-111-0"></span>**10.2.7 CanNmTxPdu**

**Container Name** CanNmTxPdu

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

112 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Pre-compile time** X All Variants

**Description** This container contains the CanNmTxConfirmationPduId and the CanNmTxPdu

**Description** Handle Id to be used by the Lower Layer to confirm the transmission of the

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

CanNmTxPdu to the LowerLayer.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**SWS Item** [ECUC\_CanNm\_00037]

**Description** The reference to the common PDU structure.

**Parameter Name** CanNmTxPduRef

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-112-0"></span>**10.2.8 CanNmUserDataTxPdu SWS Item** [ECUC\_CanNm\_00045]

**Name** CanNmUserDataTxPdu

**Container** CanNmChannelConfig

**SWS Item** [ECUC\_CanNm\_00047]

**Parameter Name** CanNmTxUserDataPduId

**Parent Container** CanNmUserDataTxPdu

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Range** 0 .. 65535

**Parent Container** CanNmTxPdu

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Container** 

**Parent** 

113 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Description** This parameter defines the Handle ID of the NM User Data I-PDU.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** This optional container is used to configure the UserNm PDU. This container is only

available if CanNmComUserDataSupport is enabled.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** --

**Post-build time** --

**Description** Reference to the NM User Data I-PDU in the global PDU collection.

**Value Configuration Class**

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

*[\[10\].](#page-9-5)*

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_CanNm\_00046]

**Parent Container** CanNmUserDataTxPdu

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-113-0"></span>**10.3Published parameters**

**Parameter Name** CanNmTxUserDataPduRef

114 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral*

<span id="page-114-0"></span>**11 Examples**

<span id="page-114-1"></span>**reduction**

to T (see Figure 11-3).

**Figure 11-1Example for Bus Load Reduction**

**11.1 Example of periodic transmission mode with bus load** 

node on the bus only node 3 is sending messages with CanNmMsgCycleTime.

Three nodes are connected to the bus and are in "normal operation" state. The nodes (Node 1 and Node 2) with the smallest CanNmMsgReducedTime are sending alternating their Network Management PDUs. After a while node 1 goes into "ready sleep" state. Now node 2 and node 3 are sending alternating Network Management PDU. After a while also node 2 goes into "ready sleep" state. Since node 3 is the last

115 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

<span id="page-114-2"></span>**11.2Example timing behavior for Network Management PDUs**

Assume an example network of three nodes 1, 2, 3 (see also Figure 11-2). Nodes specific cycle offsets are equal respectively to t1 < t2 < t3 < T. NM cycle time is equal

Network Management PDUs sent on the bus within the Repeat Message State are presented in the Figure 11-4, and within the Normal Operation / Ready Sleep State in

Figure 11-5. Each dot in Figure 11-5 denotes restart of the NM-Timeout Timer.

**Figure 11-2 Example for 3 ECUs connected to a network**

116 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Figure 11-3 Example for NM Transmission Start of different ECUs**

**Figure 11-4 Example for NM Transmission Handling of multiple ECUs**

**Figure 11-5 Example for NM Timeout Handling**

<span id="page-116-0"></span>**12 Not applicable requirements**

SRS\_BSW\_00454, SRS\_BSW\_00457)

SRS\_BSW\_00492, SRS\_BSW\_00493)

(SRS\_BSW\_00426)

(SRS\_BSW\_00432)

(SRS\_BSW\_00336)

SRS\_BSW\_00473)

SWS.⌋ (SRS\_BSW\_00425, SRS\_BSW\_00427)

**[SWS\_CanNm\_NA\_00000]** ⌈This specification item references requirements that are

**[SWS\_CanNm\_NA\_00001]** ⌈This specification item references requirements that are not applicable, because CanNm does not implement any interrupts, is not a driver or

**[SWS\_CanNm\_NA\_00002]** ⌈This specification item references requirements that are

**[SWS\_CanNm\_NA\_00003]** ⌈This specification item references requirements that are not applicable, because BSW module description template is not part of the CanNm

**[SWS\_CanNm\_NA\_00004]** ⌈This specification item references requirements that are

**[SWS\_CanNm\_NA\_00005]** ⌈This specification item references requirements that are not applicable, because CanNm does not propagate data through different layers.⌋

**[SWS\_CanNm\_NA\_00006]** ⌈This specification item references requirements that are

**[SWS\_CanNm\_NA\_00007]** ⌈This specification item references requirements that are

**[SWS\_CanNm\_NA\_00008]** ⌈This specification item references requirements that are not applicable, because it is no requirement against CanNm SWS or only against ECUC elements.⌋ (SRS\_BSW\_00160, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00341, SRS\_BSW\_00334, SRS\_BSW\_00416, SRS\_BSW\_00312, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00343, SRS\_BSW\_00345, SRS\_BSW\_00351, SRS\_BSW\_00357, SRS\_BSW\_00377, SRS\_BSW\_00383, SRS\_BSW\_00384, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390,

(SRS\_BSW\_00417, SRS\_BSW\_00386, SRS\_BSW\_00458, SRS\_BSW\_00466, SRS\_BSW\_00469, SRS\_BSW\_00470, SRS\_BSW\_00471, SRS\_BSW\_00472,

not applicable, because CanNm does not share any data with other BSW.⌋

not applicable, because CanNm does not have any shutdown functionality.⌋

not applicable, because CanNm does not report any DEM errors.⌋

(SRS\_BSW\_00488, SRS\_BSW\_00489, SRS\_BSW\_00490, SRS\_BSW\_00491,

not applicable, because CanNm has no interdepencies to SW Components.⌋ (SRS\_BSW\_00170, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00449,

MCAL abstraction layer or has any direct access to OS.⌋ (SRS\_BSW\_00375, SRS\_BSW\_00424, SRS\_BSW\_00429, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00413,

SRS\_BSW\_00347, SRS\_BSW\_00314. SRS\_BSW\_00479)

not applicable, because CanNm does not report any security events.⌋

117 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_00399, SRS\_BSW\_00403, SRS\_BSW\_00406, SRS\_BSW\_00419, SRS\_BSW\_00422, SRS\_BSW\_00448, SRS\_BSW\_00453, SRS\_BSW\_00456, SRS\_BSW\_00462, SRS\_BSW\_00478, SRS\_BSW\_00495, RS\_Nm\_00043, RS\_Nm\_00044, RS\_Nm\_00048, RS\_Nm\_00145, RS\_Nm\_00146, RS\_Nm\_00150, RS\_Nm\_00154, RS\_Nm\_02514, RS\_Nm\_02515, RS\_Nm\_02535, RS\_Nm\_02537, RS\_Nm\_02574, RS\_Nm\_00144, RS\_Nm\_00152, RS\_Nm\_02546, RS\_Nm\_02550, RS\_Nm\_02561, RS\_Nm\_02562, RS\_Nm\_02563, RS\_Nm\_02564,

RS\_Nm\_02566, RS\_Nm\_02567)

118 of 118 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement