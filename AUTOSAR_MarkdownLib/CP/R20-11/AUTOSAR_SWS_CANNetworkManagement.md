Harmonizing error sections Partial Networking extensions

Clarification for CAN FD usage

 Removed obsolete elements Fixed documentation structure

Runtime Errors introduced

 Improved post-build parameter support and dependencies Transmission of additional NM

message on NM Coordinator Ready

API Harmonizations

Sleep Bit change

transmission start

dependencies

Confirmation

Introduction of Reliable TX

Clarification NM message

Clarification of configuration

 Clarification NM timers while communication is disabled

Node Detection Configuration per

 Extended Wait Bus Sleep Handling Changed Document Status from

introduced

channel

Final to published

Header File Cleanup

1 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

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

2020-11-30 R20-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 13

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

Removed obsolete configuration

Partial Network Handling

Const usage in APIs reworked

Rewording and improving Partial

Remote Sleep Indication Timeout

 Network Release handling during communication control clarified

Fixed Message Cycle Time Offset

Corrected Active Wakeup Handling

Removed chapter(s) on change

Coordinator Support improved

Support for Partial Networking

Immediate Transmission of NM-

 Support of a coordinated shutdown with multiple connected gateways

Changed Signature of RxIndication

Nm User Data accessible through

Changed PDU handle ID exchange

No more instance specific CanNm

Support for Car Wakeup

and TriggerTransmit

MainFunction() APIs Legal disclaimer revised

Legal disclaimer revised

Faster NM wakeup

Partial Network Handling corrected

Start-up Handling from Prepare-Bus

Networking Algorithm Requirements

parameters

Improvements

handling corrected

Handling

Editorial changes

documentation

Sleep clarified

PDUs

PduR

with CanIf

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Administration

Administration

Administration

Administration

Administration

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

Merge CAN NM and Generic NM

Document meta information

Post build and link-time

Passive mode introduced

 Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

Small layout adaptations made

Configurable NMPDU format

configuration variant introduced

extended

introduced

Initial Release

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2008-02-01 3.0.2 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2005-05-31 1.0 AUTOSAR

3 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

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

4 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

10.2.5 CanNmChannelConfig [.............................................................................95](#page-94-0) 10.2.6 [CanNmRxPdu.........................................................................................107](#page-106-0) 10.2.7 [CanNmTxPdu.........................................................................................108](#page-107-0) 10.2.8 [CanNmUserDataTxPdu..........................................................................109](#page-108-0) 10.2.9 [CanNmPnInfo.........................................................................................109](#page-108-1) 10.2.10 [CanNmPnFilterMaskByte.......................................................................110](#page-109-0) 10.3 [Published parameters.......................................................................................111](#page-110-0) 11 [Examples............................................................................................................112](#page-111-0) 11.1 [Example of periodic transmission mode with bus load reduction](#page-111-1) ....................112 11.2 [Example timing behavior for Network Management PDUs..............................112](#page-111-2) 12 Not applicable requirements [..............................................................................114](#page-113-0)

8 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

<span id="page-8-1"></span>(for limitations refer to chapter [4.1\)](#page-11-1). Its main purpose is to

<span id="page-8-0"></span>**1 Introduction and Functional Overview**

(CanNm).

network.

ready to sleep.

refer to [\[7\].](#page-10-4)

can only be used on CAN<sup>1</sup>

This document describes the concept, core functionality, configurable features, interfaces and configuration issues of the AUTOSAR CAN Network Management

The AUTOSAR CAN Network Management is a hardware independent protocol that

coordinate the transition between normal operation and bus-sleep mode of the

In addition to the core functionality configurable features are provided e.g. to implement a service to detect all present nodes or to detect if all other nodes are

The CAN Network Management (CanNm) function provides an adaptation between Network Management Interface (NmIf) and CAN Interface (CanIf) module. For a general understanding of the AUTOSAR Network Management functionality please

9 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

<sup>1</sup> This includes all in AUTOSAR specified CAN protocols like CAN 2.0, CAN FD or TT CAN.

<span id="page-9-0"></span>**2 Acronyms and abbreviations**

*Description:*

**CanIf** Abbreviation for the CAN Interface

**EIRA** External and Internal Request Array

**CBV** Control Bit Vector **CWU** Car Wakeup

**ERA** External Request Array

**NM** Network Management **PNC** Partial Network Cluster **PNI** Partial Network Information **PNL** Partial Network Learning

*Term Description:*

them.

*Acronym/abb reviation:*

**PDU** 

**Repeat Message Request Bit Indication**

**transmission ability is disabled**

**Top-level PNC coordinator**

**Intermediate** 

**Subordinated PNC node**

**PN shutdown message**

**PNC coordinator**

module that are not included in the AUTOSAR glossary.

**CanNm** Abbreviation for CAN Network Management

the service CanNm\_DisableCommunication.

**PN filter mask** Vector of filter mask bytes defined by configuration container(s)

received Network Management PDU.

CanNmPnFilterMaskByte

The glossary below includes acronyms and abbreviations relevant to the CanNm

This means that the Network Management PDU transmission has been disabled by

CanNm\_RxIndication finds the RptMsgRequest set in the Control Bit Vector of a

The top-level PNC coordinator is an ECU that acts as PNC gateway in the network

channels. If synchronized PNC shutdown is enabled, the top-level PNC coordinator triggers for these PNCs the shutdown, if no other ECU in the network request

and that handles at least one PNC as actively coordinated on all assigned

An intermediate PNC coordinator is an ECU that acts as PNC gateway in the network and that handles at least one PNC as passively coordinated on at least one assigned channel. If synchronized PNC shutdown is enabled, it forwards received shutdown requests for these PNCs to the corresponding actively

A subordinated PNC node is an ECU that acts not as a PNC coordinator at all in the network. It processes PN shutdown message as usual NM messages.

synchronized PNC shutdown across the PN topology. A PN shutdown message is as NM message which has PNSR bit in the control bit vector and all PNCs which

A top-level PNC coordinator transmit PN shutdown messages to indicate a

coordinated channels and starts their shutdown accordingly.

are indicated for a synchronized shutdown set to '1'.

10 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

<span id="page-10-0"></span>**3 Related documentation**

AUTOSAR\_SRS\_BSWGeneral.pdf

<span id="page-10-8"></span>[3] Requirements on Network Management

AUTOSAR\_SWS\_CANInterface.pdf

<span id="page-10-12"></span>[6] Specification of ECU Configuration

<span id="page-10-11"></span>[9] Specification of Standard Types

<span id="page-10-3"></span>**3.3 Related specification**

Not available.

<span id="page-10-6"></span>[4] Specification of CAN Interface

AUTOSAR\_SRS\_NetworkManagement.pdf

<span id="page-10-10"></span>[5] Specification of Communication Stack Types

AUTOSAR\_TPS\_ECUConfiguration.pdf

<span id="page-10-9"></span>[8] Specification of Communication Manager AUTOSAR\_SWS\_ComManager.pdf

AUTOSAR\_SWS\_StandardTypes.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-10-2"></span>**3.2 Related standards and norms**

<span id="page-10-5"></span>[10] General Specification of Basic Software Modules

required specification for CAN Network Management.

AUTOSAR\_SWS\_CommunicationStackTypes.pdf

<span id="page-10-4"></span>[7] Specification of Generic Network Management Interface AUTOSAR\_SWS\_NetworkManagementInterface.pdf

<span id="page-10-7"></span>[1] General Requirements on Basic Software Modules

[2] Specification of the AUTOSAR Network Management Protocol

AUTOSAR\_PRS\_NetworkManagementProtocol.pdf

<span id="page-10-1"></span>**3.1 Input documents** 

11 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

AUTOSAR provides a General Specification on Basic Software modules [\[10\]](#page-10-5) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

BSW General), which is also valid for CAN Network Management.

<span id="page-11-0"></span>**4 Constraints and assumptions**

channel of CanNm in one node.

<span id="page-11-3"></span><span id="page-11-2"></span>**4.2 Applicability to car domains**

above.

3. CanNm is only applicable for CAN[1](#page-8-1) systems.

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

12 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

<span id="page-12-0"></span>**5 Dependencies to other modules**

«generic\_interface» Transmit

«optional»

«realize»

+CanIf

CAN Network Management (CanNm) mainly uses services of CAN Interface (CanIf [\[4\]\)](#page-10-6) and provides services to the Generic Network Management Interface (NmIf [\[7\]\)](#page-10-4).

> «generic\_interface» TxConfirmation

> > «module» CanNm

**Figure 5-1 Dependencies to other modules**

«realize» «realize» «optional»

«optional»

CanNm\_Types Nm\_PrepareBusSleepMode Nm\_CarWakeUpIndication

«optional»

«mandatory»

«mandatory» «mandatory»

«generic\_interface» RxIndication

CanNm Nm\_Cbk Nm\_Types

«generic\_interface» TriggerTransmit

«optional»

13 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

AUTOSAR CP R20-11

Det\_ReportError

«optional»

<span id="page-13-0"></span>**5.1 File Structure**

<span id="page-13-1"></span>**5.1.1 Code File Structure**

<span id="page-13-2"></span>**5.1.2 Header File Structure**

Tracer.⌋(SRS\_BSW\_00301)

is enabled.⌋ (SRS\_BSW\_00301)

(SRS\_BSW\_00301)

14 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

Please refer to the chapter 5.1.6 Code file structure in "SWS\_BSWGeneral" [\[10\].](#page-10-5)

Please refer to the chapter 5.1.7 Header file structure in "SWS\_BSWGeneral" [\[10\].](#page-10-5)

Note: The following header files are indirectly included by ComStack\_Types.h

o Compiler.h (for compiler specific language extensions)⌋

(SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00361,

**[SWS\_CanNm\_00307]** ⌈Nm.h shall be included for CanNm callbacks to the Generic

**[SWS\_CanNm\_00308]** ⌈Det.h shall be included for interfacing the Default Error

**[SWS\_CanNm\_00309]** ⌈NmStack\_Types.h shall be included for common network

**[SWS\_CanNm\_00326]** ⌈PduR\_CanNm.h shall be included if COM user data support

**[SWS\_CanNm\_00312]** ⌈CanIf.h shall be included for interfacing the CanIf.⌋

o Std\_Types.h (for AUTOSAR standard types ) o Platform\_Types.h (for platform specific types)

**[SWS\_CanNm\_00305]** ⌈ComStack\_Types.h shall be included.

SRS\_BSW\_00301)

management types.⌋(SRS\_BSW\_00301)

Network Management Interface.⌋(SRS\_BSW\_00301)

<span id="page-14-0"></span>**6 Requirements traceability**

SRS\_BSW\_00010 The memory consumption

SRS\_BSW\_00160 Configuration files of

SRS\_BSW\_00161 The AUTOSAR Basic

SRS\_BSW\_00162 The AUTOSAR Basic

SRS\_BSW\_00164 The Implementation of

SRS\_BSW\_00168 SW components shall be

SRS\_BSW\_00170 The AUTOSAR SW

Basis-SW

demands

information

SRS\_BSW\_00314 All internal driver modules

SRS\_BSW\_00172 The scheduling strategy

SRS\_BSW\_00301 All AUTOSAR Basic

SRS\_BSW\_00005 Modules of the µC

**Requirement Description Satisfied by**

SWS\_CanNm\_NA\_1

SWS\_CanNm\_NA\_8

SWS\_CanNm\_NA\_8

SWS\_CanNm\_NA\_1

SWS\_CanNm\_NA\_1

SWS\_CanNm\_NA\_1

SWS\_CanNm\_NA\_0

SWS\_CanNm\_NA\_0

SWS\_CanNm\_NA\_8

SWS\_CanNm\_NA\_1

SWS\_CanNm\_00305, SWS\_CanNm\_00307, SWS\_CanNm\_00308, SWS\_CanNm\_00309, SWS\_CanNm\_00312, SWS\_CanNm\_00326

Abstraction Layer (MCAL) may not have hard coded horizontal interfaces

of all Basic SW Modules shall be documented for a defined configuration for all supported platforms.

AUTOSAR Basic SW module shall be readable

Software shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

Software shall provide a hardware abstraction layer

interrupt service routines shall be done by the

drivers or modules

Operating System, complex

tested by a function defined in a common API in the

Components shall provide information about their dependency from faults, signal qualities, driver

that is built inside the Basic Software Modules shall be compatible with the

strategy used in the system

shall separate the interrupt frame definition from the

Software Modules shall only import the necessary

for human beings

15 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

SWS\_CanNm\_00244

SWS\_CanNm\_NA\_1

SWS\_CanNm\_NA\_8

SWS\_CanNm\_NA\_8

SWS\_CanNm\_NA\_1

SWS\_CanNm\_00305

SWS\_CanNm\_00305

SWS\_CanNm\_00305

SWS\_CanNm\_00352

SWS\_CanNm\_NA\_1

SWS\_CanNm\_NA\_1

SWS\_CanNm\_NA\_2

SWS\_CanNm\_NA\_7

SWS\_CanNm\_91002, SWS\_CanNm\_NA\_6

service routine

Software Modules shall check passed API parameters for validity

service routines and

functions that are running in interrupt context shall be

shall provide an XML file that contains the meta data

shall contains all needed

different instances of BSW drivers shall be in place

types and constants shall be placed and organized in a standard type header file

of target and compiler specific scope shall be placed and organized in a

standardized keywords of compiler specific scope shall be placed and organized in a compiler specific type and keyword

Software Modules shall not return specific development error codes via the API

shall report wake-up

of the instances of BSW modules shall be done

to be initialized shall be

of the SW-C shall report

single type header

SRS\_BSW\_00323 All AUTOSAR Basic

SRS\_BSW\_00325 The runtime of interrupt

kept short

SRS\_BSW\_00334 All Basic Software Modules

SRS\_BSW\_00336 Basic SW module shall be

SRS\_BSW\_00341 Module documentation

SRS\_BSW\_00347 A Naming seperation of

SRS\_BSW\_00348 All AUTOSAR standard

SRS\_BSW\_00353 All integer type definitions

header

SRS\_BSW\_00375 Basic Software Modules

reasons

SRS\_BSW\_00413 An index-based accessing

SRS\_BSW\_00416 The sequence of modules

SRS\_BSW\_00417 Software which is not part

configurable

SRS\_BSW\_00369 All AUTOSAR Basic

SRS\_BSW\_00361 All mappings of not

able to shutdown

informations

16 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

SWS\_CanNm\_NA\_0

SWS\_CanNm\_NA\_1

SWS\_CanNm\_NA\_3

SWS\_CanNm\_NA\_4

SWS\_CanNm\_NA\_3

SWS\_CanNm\_NA\_5

SWS\_CanNm\_NA\_8

SWS\_CanNm\_NA\_8

SWS\_CanNm\_00129

SWS\_CanNm\_NA\_8

SWS\_CanNm\_00104, SWS\_CanNm\_00105

SWS\_CanNm\_00104, SWS\_CanNm\_00105

error events only after the DEM is fully operational.

AUTOSAR interfaces shall be describable with the means of the SW-C

processing functions shall not be allowed to enter a

description template shall provide means to model the defined trigger conditions of

data consistency of data which is shared between

defined and documented in

SRS\_BSW\_00429 Access to OS is restricted SWS\_CanNm\_NA\_1

separate main processing functions for read/receive and write/transmit data path

traffic with NM not being

to coordinate shutdown of NM-clusters independently

trigger the startup of all Nodes at any Point in Time.

to request to keep the bus awake and a service to cancel this request.

communication controller into sleep mode if there is no bus communication

to different types of communication systems which are in the scope of Autosar and support a bus

schedulable objects

SRS\_BSW\_00423 BSW modules with

SRS\_BSW\_00424 BSW module main

SRS\_BSW\_00425 The BSW module

Template

wait state

SRS\_BSW\_00426 BSW Modules shall ensure

SRS\_BSW\_00427 ISR functions shall be

SRS\_BSW\_00432 Modules should have

SRS\_Nm\_00043 NM shall not prohibit bus

initialized

SRS\_Nm\_00044 The NM shall be applicable

sleep mode.

of each other

SRS\_Nm\_00045 NM has to provide services

SRS\_Nm\_00046 It shall be possible to

SRS\_Nm\_00048 NM shall put the

SRS\_Nm\_00047 NM shall provide a service

BSW modules

the BSW module description template

17 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

SWS\_CanNm\_00097, SWS\_CanNm\_00114, SWS\_CanNm\_00115, SWS\_CanNm\_00126,

SWS\_CanNm\_00150, SWS\_CanNm\_00153

SWS\_CanNm\_00103, SWS\_CanNm\_00106, SWS\_CanNm\_00109, SWS\_CanNm\_00110,

SWS\_CanNm\_00064, SWS\_CanNm\_00065, SWS\_CanNm\_00066, SWS\_CanNm\_00193, SWS\_CanNm\_00194, SWS\_CanNm\_00446

SWS\_CanNm\_00091

SWS\_CanNm\_00166

SWS\_CanNm\_00118

SWS\_CanNm\_00088

SWS\_CanNm\_NA\_8

SWS\_CanNm\_NA\_8

SWS\_CanNm\_NA\_8

SWS\_CanNm\_NA\_8

SWS\_CanNm\_NA\_8

SWS\_CanNm\_NA\_8

SWS\_CanNm\_NA\_8

SWS\_CanNm\_00088, SWS\_CanNm\_NA\_8

SRS\_Nm\_00050 The NM shall provide the

SRS\_Nm\_00051 NM shall inform application

occur.

SRS\_Nm\_00053 NM on a node which is or

Behavior

SRS\_Nm\_00054 There shall be a

off.

behavior.

SRS\_Nm\_00142 NM shall guarantee an

SRS\_Nm\_00143 The bus load caused by

SRS\_Nm\_00145 On a properly configured

SRS\_Nm\_00146 The NM shall tolerate a

SRS\_Nm\_00147 The NM algorithm shall be

SRS\_Nm\_00149 The timing of NM shall be configurable.

SRS\_Nm\_00150 Specific functions of the

SRS\_Nm\_00148 The specification and

SRS\_Nm\_00137 NM shall perform

SRS\_Nm\_00052 The NM interface shall

current state of NM

when NM state changes

signal to the application that all other ECUs are

become bus unavailable shall have a deterministic

deterministic time from the point where all nodes agree to go to bus sleep to the point where bus is switched

communication system error handling for errors that have impact on the NM

upper limit for the bus load generated by NM itself.

NM shall be predictable.

node, NM shall tolerate a loss of a predefined number of NM messages

time jitter of NM messages in one or more ECUs

processor independent.

implementation shall be

communication system independent and communication system dependent parts

Network Management shall be statically configurable at

pre-compile time

split-up into a

ready to sleep.

18 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

SRS\_Nm\_00151 The Network Management SWS\_CanNm\_00099, SWS\_CanNm\_00124,

SWS\_CanNm\_00014, SWS\_CanNm\_00111, SWS\_CanNm\_00112, SWS\_CanNm\_00113, SWS\_CanNm\_00119, SWS\_CanNm\_00120,

SWS\_CanNm\_00013, SWS\_CanNm\_00159, SWS\_CanNm\_00328, SWS\_CanNm\_00350,

SWS\_CanNm\_00151, SWS\_CanNm\_00152,

SWS\_CanNm\_00071, SWS\_CanNm\_00072, SWS\_CanNm\_00100, SWS\_CanNm\_00284

SWS\_CanNm\_00170, SWS\_CanNm\_00173, SWS\_CanNm\_00176, SWS\_CanNm\_00178

SWS\_CanNm\_00104, SWS\_CanNm\_00105

SWS\_CanNm\_00127

SWS\_CanNm\_00121

SWS\_CanNm\_NA\_8

SWS\_CanNm\_00351

SWS\_CanNm\_00160

SWS\_CanNm\_00074

SWS\_CanNm\_00132

SWS\_CanNm\_NA\_8

SWS\_CanNm\_00153

SWS\_CanNm\_00161

algorithm shall allow any node to integrate into an already running NM cluster

shall optionally provide a possibility to detect present

API shall be independent from the communication

SRS\_Nm\_002543 - SWS\_CanNm\_00467

give the possibility to send

give the possibility to get

the local node identifier to

the NM-message

the NM-cluster

possibility to read the source node identifier of the

associated with it a node identifier that is unique in

signal to the application that at least one other ECUs is not ready to sleep

optionally possible to immediately transmit the

configure the Network Management of a node in

possibility to enable or disable the network management related communication configured for an active NM node

functionality which enables upper layers to control the

Cluster Shutdown

SRS\_Nm\_00153 The Network Management

nodes

SRS\_Nm\_00154 The Network Management

SRS\_Nm\_02503 The NM API shall optionally

user data

SRS\_Nm\_02504 The NM API shall optionally

user data

SRS\_Nm\_02505 The NM shall optionally set

SRS\_Nm\_02506 The NM API shall give the

sender

SRS\_Nm\_02508 Every node shall have

SRS\_Nm\_02509 The NM interface shall

SRS\_Nm\_02510 For CAN NM it shall be

SRS\_Nm\_02511 It shall be possible to

SRS\_Nm\_02512 The NM shall give the

SRS\_Nm\_02513 NM shall provide

anymore.

confirmation

sleep mode.

bus

19 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

SWS\_CanNm\_00130, SWS\_CanNm\_00226,

SWS\_CanNm\_00403, SWS\_CanNm\_00404, SWS\_CanNm\_00409, SWS\_CanNm\_00410, SWS\_CanNm\_00411, SWS\_CanNm\_00412, SWS\_CanNm\_00413, SWS\_CanNm\_00414, SWS\_CanNm\_00415, SWS\_CanNm\_00416, SWS\_CanNm\_00417, SWS\_CanNm\_00419, SWS\_CanNm\_00420, SWS\_CanNm\_00421, SWS\_CanNm\_00424, SWS\_CanNm\_00426, SWS\_CanNm\_00427, SWS\_CanNm\_00428, SWS\_CanNm\_00429, SWS\_CanNm\_00431, SWS\_CanNm\_00432, SWS\_CanNm\_00435, SWS\_CanNm\_00437, SWS\_CanNm\_00438, SWS\_CanNm\_00439, SWS\_CanNm\_00442, SWS\_CanNm\_00443, SWS\_CanNm\_00444,

SWS\_CanNm\_00411, SWS\_CanNm\_00412, SWS\_CanNm\_00413, SWS\_CanNm\_00414

SWS\_CanNm\_00410, SWS\_CanNm\_00411,

SWS\_CanNm\_00424, SWS\_CanNm\_00426, SWS\_CanNm\_00427, SWS\_CanNm\_00428, SWS\_CanNm\_00429, SWS\_CanNm\_00431

SWS\_CanNm\_00435, SWS\_CanNm\_00437, SWS\_CanNm\_00438, SWS\_CanNm\_00439,

SWS\_CanNm\_00432, SWS\_CanNm\_00443

SWS\_CanNm\_00333, SWS\_CanNm\_00403, SWS\_CanNm\_00404, SWS\_CanNm\_00415, SWS\_CanNm\_00417, SWS\_CanNm\_00419,

SWS\_CanNm\_NA\_8

SWS\_CanNm\_NA\_8

SWS\_CanNm\_00280

SWS\_CanNm\_00445

SWS\_CanNm\_00412

SWS\_CanNm\_00413

SWS\_CanNm\_00442

SWS\_CanNm\_NA\_8

SWS\_CanNm\_NA\_8

SRS\_Nm\_02514 It shall be possible to group

SRS\_Nm\_02515 NM shall offer a generic

SRS\_Nm\_02517 Nm shall support Partial

SRS\_Nm\_02518 Nm shall be able to

Messages

SRS\_Nm\_02520 Nm shall evaluate the PNI

SRS\_Nm\_02521 Nm shall set the PNI bit for

SRS\_Nm\_02522 Nm shall calculate the

SRS\_Nm\_02523 Nm shall calculate the

SRS\_Nm\_02524 Nm shall communicate

SRS\_Nm\_02525 Nm shall support channel-

ERA

SRS\_Nm\_02526 Nm shall support a global

SRS\_Nm\_02527 CanNm shall implement a

all channels

virtual PDUs

functionality

SRS\_Nm\_02516 All AUTOSAR NM

networks into NM Coordination Clusters

NM Coordinator

possibility to run other NMs than the AUTOSAR-NMs

instances shall support the

functionality including Bus synchronization on demand

Networking on CAN, FlexRay and Ethernet

distinguish between NM

bit in the NM message

requesting Partial Network

combined partial network request status EIRA

status of the external partial network requests ERA

EIRA and ERA requests to the upper layers using

specific configuration for

configuration for EIRA over

filter algorithm dropping all NM messages that are not

20 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

relevant for the ECU SWS\_CanNm\_00420, SWS\_CanNm\_00421

SWS\_CanNm\_00444

SWS\_CanNm\_00446

SWS\_CanNm\_NA\_8

SWS\_CanNm\_NA\_8

SWS\_CanNm\_NA\_8

SWS\_CanNm\_NA\_8

SWS\_CanNm\_NA\_8

SWS\_CanNm\_NA\_8

SWS\_CanNm\_00128

SWS\_CanNm\_NA\_8

SWS\_CanNm\_00463

SWS\_CanNm\_00466

SWS\_CanNm\_00463

SRS\_Nm\_02528 CanNm shall provide a

SRS\_Nm\_02529 If partial networking is

frame.

TX filter

SRS\_Nm\_02532 When full communication is

SRS\_Nm\_02533 CanSm shall provide the

SRS\_Nm\_02534 CanSm shall support a

SRS\_Nm\_02536 NM shall provide an

sequence

SRS\_Nm\_02535 NM coordination on Nested Sub-Buses

SRS\_Nm\_02537 The NM Coordinator shall

SRS\_Nm\_02540 The NM Control Bit Vector

SRS\_Nm\_02541 The Nm of intermediate

frames.

released

SRS\_Nm\_02542 The NM of the top-level

the transceiver

CanIf TX filter

the transceiver

network awake

be able to abort the coordinated shutdown

shall contain a PN shutdown request bit.

PNC coordinators shall evaluate the PN shutdown request bit of received Nm

PNC coordinator shall set the PN shutdown request bit if a least one PNC is

validPN shutdown

SRS\_Nm\_02530 CanIf shall provide an

SRS\_Nm\_02531 CanIf shall provide the

service which allows for spontaneous sending of

used, the ECU shall secure that the first message on the bus is the wakeup

optional channel-specific

possibility to initiate clear and check wake-up flags in

requested, CanSm shall enable pass mode on the

possibility to initiate clear and check wake-up flags in

interface which triggers the transition to the Network Mode without keeping the

NM messages.

21 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

SRS\_Nm\_02545 NM shall handle requests SWS\_CanNm\_00460, SWS\_CanNm\_00462,

SWS\_CanNm\_00463, SWS\_CanNm\_00464, SWS\_CanNm\_00465, SWS\_CanNm\_00469,

SWS\_CanNm\_91003

for synchronized PNC

Details about the SRS Requirements can be found in AUTOSAR General

Requirements on Basic Software Modules [\[1\]](#page-10-7) and AUTOSAR Requirements on Basic

shutdown

Software, Module NM [\[3\].](#page-10-8)

22 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

<span id="page-22-0"></span>**7 Functional specification**

<span id="page-22-1"></span>**7.1 Coordination algorithm**

within the communication system.

please refer to the AUTOSAR SWS ComM [\[8\].](#page-10-9)

otherwise it shall transmit no Network Management PDUs.⌋()

of view of one single node in the network management cluster.⌋()

following two key-requirements:

SRS\_Nm\_00149)

follows:

23 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Note**: State transitions have to be performed latest within the next main function.

The AUTOSAR CanNm is based on decentralized direct network management strategy, which means that every network node performs activities self-sufficient depending on the Network Management PDUs only that are received or transmitted

The AUTOSAR CanNm algorithm is based on periodic Network Management PDUs, which are received by all nodes in the cluster via broadcast transmission. Reception of Network Management PDUs indicates that sending nodes want to keep the network management cluster awake. If any node is ready to go to the Bus-Sleep Mode, it stops sending Network Management PDUs, but as long as Network Management PDUs from other nodes are received, it postpones transition to the Bus-Sleep Mode. Finally, if a dedicated timer elapses because no Network Management PDUs are received anymore, every node initiates transition to the Bus-Sleep Mode.

If any node in the network management cluster requires bus-communication, it can wake-up the network management cluster from the Bus-Sleep Mode by transmitting Network Management PDUs. For more details concerning wakeup procedure itself

The main concept of the AUTOSAR CanNm algorithm can be defined by the

**[SWS\_CanNm\_00087]** ⌈Every network node in a CanNm cluster shall transmit periodic Network Management PDUs as long as it requires bus-communication;

**[SWS\_CanNm\_00088]** ⌈If CanNmStayInPbsEnabled is disabled and bus communication in a CanNm cluster is released and there are no Network Management PDUs on the bus for a configurable amount of time determined by CanNmTimeoutTime + CanNmWaitBusSleepTime (both configuration parameters) transition into the Bus-Sleep Mode shall be performed.⌋(SRS\_Nm\_00054,

The overall state machine of the AUTOSAR CanNm algorithm can be defined as

**[SWS\_CanNm\_00089]** ⌈The AUTOSAR CanNm state machine shall contain states, transitions and triggers required for the AUTOSAR CanNm algorithm seen from point

**Note**: An UML state chart of the AUTOSAR CanNm state machine from point of view of one single node in the network management cluster can be found in detail in the

In the following chapter operational modes of the AUTOSAR CanNm algorithm are

**[SWS\_CanNm\_00092]** ⌈The AUTOSAR CanNm shall contain three operational

**[SWS\_CanNm\_00093]** ⌈Changes of the AUTOSAR CanNm operational modes shall

**[SWS\_CanNm\_00091**] ⌈When CanNm\_GetState is called CanNm shall return the

**[SWS\_CanNm\_00094]** ⌈The Network Mode shall consist of three internal states:

<span id="page-23-3"></span>**[SWS\_CanNm\_00314]** ⌈When the Network Mode is entered from Bus-Sleep, by

<span id="page-23-2"></span>**[SWS\_CanNm\_00315]** ⌈When the Network Mode is entered from Prepare Bus-Sleep

<span id="page-23-4"></span>**[SWS\_CanNm\_00096]** ⌈When the Network Mode is entered, the CanNm module

**[SWS\_CanNm\_00097]** ⌈When the Network Mode is entered, CanNm shall notify the upper layer of the new current operational mode by calling the callback function

Mode, by default, the CanNm module shall enter the Repeat Message State.⌋()

default, the CanNm module shall enter the Repeat Message State.⌋()

be notified to the upper layer by means of callback functions.⌋()

API specification chapter 8).

<span id="page-23-0"></span>**7.2 Operational Modes**

modes visible at the module's interface:

current NM state and mode.⌋(SRS\_Nm\_00050)

Prepare Bus-Sleep Mode

described in detail.

Network Mode

<span id="page-23-1"></span>**7.2.1 Network Mode**

 Repeat Message State Normal Operation State Ready Sleep State⌋()

shall start the NM-Timeout Timer.⌋()

Nm\_NetworkMode**.**⌋(SRS\_Nm\_00051)

Bus-Sleep Mode⌋()

24 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

<span id="page-24-0"></span>**[SWS\_CanNm\_00098]** ⌈At successful reception of a Network Management PDU (call of CanNm\_RxIndication) in the Network Mode, the CanNm module shall restart

<span id="page-24-1"></span>**[SWS\_CanNm\_00099]** ⌈At successful transmission of a Network Management PDU (call of CanNm\_TxConfirmation with E\_OK) in the Network Mode, the CanNm module

**Note:** If CanNmImmediateTxConfEnabled is enabled it is assumed that each Network Management PDU transmission request results in a successful Network

<span id="page-24-3"></span>**[SWS\_CanNm\_00206]** ⌈The CAN NM module shall reset the NM-Timeout Timer

**[SWS\_CanNm\_00147]** ⌈If CanNm\_PassiveStartUp is called in the Network Mode, the

**[SWS\_CanNm\_00380] DRAFT** ⌈If function CanNm\_PnLearningRequest is called on a channel where CanNmDynamicPncToChannelMappingEnabled is set to TRUE and CanNm is in the Network Mode the CanNm module shall set the Repeat Message Bit and the Partial Network Learning Bit in the CBV to 1 on this channel and change to

**[SWS\_CanNm\_00381] DRAFT** ⌈If the bits Partial Network Learning and Repeat Message Request both are received with value 1 on a channel where CanNmDynamicPncToChannelMappingEnabled is set to TRUE and CanNm is in the Network Mode, then CanNm shall set the Partial Network Learning Bit in the CBV to

For nodes that are not in passive mode (refer to chapter [7.9.3\)](#page-40-0) the Repeat Message State ensures, that any transition from Bus-Sleep or Prepare Bus-Sleep to the Network Mode becomes visible to the other nodes on the network. Additionally, it ensures that any node stays active for a minimum amount of time. It can be used for

**[SWS\_CanNm\_00100]** ⌈When the Repeat Message State is entered the CanNm module shall (re-)start transmission of Network Management PDUs unless passive

CanNm module shall not execute this service and shall return E\_NOT\_OK.⌋()

1 on this channel and change to or restart the Repeat Message State.⌋()

mode is enabled and/or communication is disabled.⌋ (SRS\_Nm\_02510)

Message State, the CanNm module shall (re-)start the NM-Timeout Timer.⌋()

the NM-Timeout Timer if PDU transmission ability is enabled.⌋()

shall restart the NM-Timeout Timer.⌋(SRS\_Nm\_00151)

Management PDU transmission.

every time it is started or restarted.⌋()

or restart the Repeat Message State.⌋()

**7.2.1.1 Repeat Message State**

detection of present nodes.

25 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

<span id="page-24-2"></span>**[SWS\_CanNm\_00101]** ⌈When the NM-Timeout Timer expires in the Repeat

<span id="page-25-0"></span>**[SWS\_CanNm\_00193]** ⌈When the NM-Timeout Timer expires in the Repeat Message State the CanNm module shall report CANNM\_E\_NETWORK\_TIMEOUT to the

**[SWS\_CanNm\_00102]** ⌈The network management state machine shall stay in the Repeat Message State for a configurable amount of time determined by the CanNmRepeatMessageTime (configuration parameter); after that time the CanNm

**[SWS\_CanNm\_00103]** ⌈When Repeat Message State is left and if the network has been requested (see [SWS\\_CanNm\\_00104\)](#page-30-1), the CanNm module shall enter the

**[SWS\_CanNm\_00106]** ⌈When Repeat Message State is left and if the network has been released (see [SWS\\_CanNm\\_00105\)](#page-30-2), the CanNm module shall enter the Ready

**[SWS\_CanNm\_00107]** ⌈If CanNmNodeDetectionEnabled is set to TRUE CanNm shall

**[SWS\_CanNm\_00137]** ⌈If the service CanNm\_RepeatMessageRequest is called in Repeat Message State, Prepare Bus-Sleep Mode or Bus-Sleep Mode, the CanNm

**[SWS\_CanNm\_00382] DRAFT** ⌈If CanNmDynamicPncToChannelMappingSupport is set to TRUE CanNm shall clear the Partial Network Learning Bit when leaving the

The Normal Operation State ensures that any node can keep the network

**[SWS\_CanNm\_00116]** ⌈When the Normal Operation State is entered from Ready Sleep State, the CanNm module shall start transmission of Network Management

**Note**: If passive mode is enabled or the Network Management PDU transmission ability has been disabled no NM PDUs are transmitted, therefore no action is

clear the Repeat Message Bit when leaving the Repeat Message State.⌋()

module shall not execute the service and return E\_NOT\_OK.⌋()

management cluster awake as long as the network is requested.

DET.⌋ (SRS\_Nm\_00137)

module shall leave the Repeat Message State.⌋()

Normal Operation State.⌋(SRS\_Nm\_00053)

Sleep State.⌋(SRS\_Nm\_00053)

Repeat Message State.⌋()

PDUs.⌋()

required.

**7.2.1.2 Normal Operation State**

26 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

<span id="page-26-1"></span>**[SWS\_CanNm\_00117]** ⌈When the NM-Timeout Timer expires in the Normal

<span id="page-26-2"></span>**[SWS\_CanNm\_00194]** ⌈When the NM-Timeout Timer expires in the Normal Operation State the CanNm module shall report CANNM\_E\_NETWORK\_TIMEOUT to the

**[SWS\_CanNm\_00118]** ⌈When the network is released and the current state is Normal Operation State, the CanNm module shall enter the Ready Sleep state (refer

**[SWS\_CanNm\_00119]** ⌈If CanNmNodeDetectionEnabled is set to TRUE and Repeat Message Request Bit is received in the Normal Operation State, the CanNm module

**[SWS\_CanNm\_00120]** ⌈If CanNmNodeDetectionEnabled is set to TRUE and function CanNm\_RepeatMessageRequest is called in the Normal Operation State, the CanNm

**[SWS\_CanNm\_00121]** ⌈If CanNmNodeDetectionEnabled is set to TRUE and function CanNm\_RepeatMessageRequest is called in the Normal Operation State the CanNm

The Ready Sleep State ensures that any node in the network management cluster waits with transition to the Prepare Bus-Sleep Mode as long as any other node keeps

**[SWS\_CanNm\_00108]** ⌈When the Ready Sleep State is entered from Repeat Message State or Normal Operation State, the CanNm module shall stop

**Note**: If passive mode is enabled no NM PDUs are transmitted, therefore no action is

<span id="page-26-0"></span>**[SWS\_CanNm\_00109]** ⌈When the NM-Timeout Timer expires in the Ready Sleep

State, the CanNm module shall enter the Prepare Bus-Sleep Mode.⌋

Operation State, the CanNm module shall (re-)start the NM-Timeout Timer.⌋()

DET. ⌋ (SRS\_Nm\_00137)

**7.2.1.3 Ready Sleep State**

required.

(SRS\_Nm\_00053)

the network management cluster awake.

transmission of Network Management PDUs.⌋()

to [SWS\\_CanNm\\_00105\)](#page-30-2).⌋(SRS\_Nm\_00053)

shall enter the Repeat Message State.⌋(SRS\_Nm\_00153)

module shall enter the Repeat Message State.⌋(SRS\_Nm\_00153)

module shall set the Repeat Message Bit.⌋(SRS\_Nm\_00153)

27 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**[SWS\_CanNm\_00110]** ⌈When the network is requested and the current state is the Ready Sleep State, the CanNm module shall enter Normal Operation State (refer to

**[SWS\_CanNm\_00111]** ⌈If CanNmNodeDetectionEnabled is set to TRUE and Repeat Message Request Bit is received in the Ready Sleep State, the CanNm module shall

**[SWS\_CanNm\_00112]** ⌈If CanNmNodeDetectionEnabled is set to TRUE and function CanNm\_RepeatMessageRequest is called in the Ready Sleep State, the CanNm module

**[SWS\_CanNm\_00113]** ⌈If CanNmNodeDetectionEnabled is set to TRUE and function CanNm\_RepeatMessageRequest is called in Ready Sleep State the CanNm module

The purpose of the Prepare Bus-Sleep Mode is to ensure that all nodes have time to stop their network activity before the Bus-Sleep Mode is entered. In Prepare Bus-Sleep Mode the bus activity is calmed down (i.e. queued messages are transmitted in order to make all Tx-buffers empty) and finally there is no activity on the bus in the

**[SWS\_CanNm\_00114]** ⌈When Prepare Bus-Sleep Mode is entered, the CanNm module shall notify the upper layer by calling

**[SWS\_CanNm\_00115]** ⌈If CanNmStayInPbsEnabled is disabled CanNm shall stay in the Prepare Bus-Sleep Mode for a configurable amount of time determined by the CanNmWaitBusSleepTime (configuration parameter); after that time the Prepare Bus-Sleep Mode shall be left and the Bus-Sleep Mode shall be

Note: This requirement implicitly contains that if CanNmStayInPbsEnabled is enabled CanNm will never be left due to a timeout, i.e. CanNm will stay in Prepare Bus-Sleep Mode until either ECU goes to Power Off or any restart reason applies (e.g. see

[SWS\\_CanNm\\_00104\)](#page-30-1).⌋ (SRS\_Nm\_00053)

enter the Repeat Message State.⌋(SRS\_Nm\_00153)

shall enter the Repeat Message State.⌋(SRS\_Nm\_00153)

shall set the Repeat Message Bit.⌋(SRS\_Nm\_00153)

Nm\_PrepareBusSleepMode.⌋(SRS\_Nm\_00051)

<span id="page-27-0"></span>**7.2.2 Prepare Bus-Sleep Mode**

Prepare Bus-Sleep Mode.

entered.⌋(SRS\_Nm\_00051)

following requirements).

28 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**[SWS\_CanNm\_00124]** ⌈At successful reception of a Network Management PDU in the Prepare Bus-Sleep Mode, the CanNm Module shall enter the Network Mode; by

default the CanNm Module shall enter the Repeat Message State (refer to

**[SWS\_CanNm\_00123]** ⌈When the network is requested in the Prepare Bus-Sleep Mode, the CanNm module shall enter the Network Mode; by default the CanNm

**[SWS\_CanNm\_00122]** ⌈When the network has been requested (see [SWS\\_CanNm\\_00104\)](#page-30-1) in the Prepare Bus-Sleep Mode and the CanNm module has entered Network Mode and if CanNmImmediateRestartEnabled (configuration parameter) is set to TRUE, the CanNm module shall transmit a Network

**Rationale**: Other nodes in the cluster are still in Prepare Bus-Sleep Mode; in the exceptional situation described above transition into the Bus-Sleep Mode shall be

Caused by the transmission offset for Network Management PDUs in CanNm, the transmission of the first Network Management PDU in Repeat Message State can be delayed significantly. In order to avoid a delayed re-start of the network the

**Note**: If CanNmImmediateRestartEnabled is set to TRUE and a wake-up line is used, a burst of Network Management PDUs occurs if all network nodes get a network

The purpose of the Bus-Sleep Mode is to reduce power consumption in the node when no messages are to be exchanged. The communication controller is switched into the sleep mode, respective wakeup mechanisms are activated and finally power

If CanNmStayInPbsEnabled is disabled and a configurable amount of time determined by the CanNmTimeoutTime + CanNmWaitBusSleepTime (both configuration parameters) is identically configured for all nodes in the network management cluster, all nodes in the network management cluster that are coordinated with use of the AUTOSAR NM algorithm perform the transition into the Bus-Sleep Mode at

**Note:** The parameters CanNmTimeoutTime and CanNmWaitBusSleepTime should have the same values within all network nodes of the network management cluster. Depending on the specific implementation, transition into the Bus-Sleep Mode takes place exactly or approximately at the same time; time jitter for this transition depends

avoided and bus-communication shall be restored as fast as possible.

consumption is reduced to the adequate level in the Bus-Sleep Mode.

internal clock precision (oscillator's drift),

transmission of a Network Management PDU can be requested immediately.

Module shall enter the Repeat Message State (refer to [SWS\\_CanNm\\_00315\)](#page-23-2).⌋()

[SWS\\_CanNm\\_00315\)](#page-23-2).⌋(SRS\_Nm\_00151)

Management PDU.⌋()

request in Prepare Bus-Sleep Mode.

<span id="page-28-0"></span>**7.2.3 Bus-Sleep Mode**

approximately the same time.

on the following factors:

29 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

NM-task cycle time (if tasks are not synchronized with a global time),

Network Management PDU waiting time in the Tx-queue (if transmission

In the best case only oscillator's drift should be taken into account for a configurable amount of time determined by the value CanNmTimeoutTime + CanNmWaitBusSleepTime

**[SWS\_CanNm\_00126]** ⌈When Bus-Sleep Mode is entered, except by default at initialization, the CanNm module shall notify the upper layer by calling the callback

**[SWS\_CanNm\_00127]** ⌈When the CanNm module successfully receives a Network Management PDU (call of CanNm\_RxIndication) in the Bus-Sleep Mode, the CanNm module shall notify the upper layer by calling the callback function

**Rationale**: To avoid race conditions and state inconsistencies between Network and Mode Management, CanNm will not automatically perform the transition from Bus-Sleep Mode to Network Mode. CanNm will only inform the upper layers which have to make the wake-up decision. Network Management PDU reception in Bus-Sleep Mode must be handled depending on the current state of the ECU shutdown/startup

**[SWS\_CanNm\_00336]** ⌈When the CanNm module successfully receives a Network Management PDU (call of CanNm\_RxIndication) in the Bus-Sleep Mode, the CanNm

**[SWS\_CanNm\_00128]** ⌈If CanNm\_PassiveStartUp is called in the Bus-Sleep Mode or

**Note:** In the Prepare Bus-Sleep Mode and Bus-Sleep Mode is assumed that the

**[SWS\_CanNm\_00129]** ⌈When the network is requested in Bus-Sleep Mode, the CanNm module shall enter the Network Mode; by default the CanNm module shall enter the Repeat Message State (refer to [SWS\\_CanNm\\_00314](#page-23-3) and

Prepare Bus-Sleep Mode, the CanNm module shall enter the Network Mode; by

default the CanNm module shall enter the Repeat Message State (refer to

[SWS\\_CanNm\\_00314](#page-23-3) and [SWS\\_CanNm\\_00315\)](#page-23-2).⌋ (SRS\_Nm\_02536)

network is released, unless bus communication is explicitly requested.

[SWS\\_CanNm\\_00104\)](#page-30-1).⌋(SRS\_Nm\_00046)

<span id="page-29-0"></span>**7.3 Network states**

module shall report the error CANNM\_E\_NET\_START\_IND to the DET.⌋()

confirmation is made immediately after transmit request).

(both configuration parameters).

process.

function Nm\_BusSleepMode.⌋(SRS\_Nm\_00051)

Nm\_NetworkStartIndication**.**⌋(SRS\_Nm\_00151)

30 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

Network states (i.e. 'requested' and 'released') are two additional states of the AUTOSAR CanNm state machine that exist in parallel to the state machine. Network

states denote, whether the software components need to communicate on the bus (the network state is then 'requested'); or whether the software components don't have to communicate on the bus (the bus network state is then 'released'); note that if the network is released an ECU may still communicate because some other ECU

<span id="page-30-1"></span>**[SWS\_CanNm\_00104]** ⌈The function call CanNm\_NetworkRequest shall request the

network. I.e. the CanNm module shall change network state to 'requested'.⌋

<span id="page-30-2"></span>**[SWS\_CanNm\_00105]** ⌈The function call CanNm\_NetworkRelease shall release the

network. I.e. the CanNm module shall change network state to 'released'.⌋

**[SWS\_CanNm\_00141]** ⌈If the initialization of the CanNm module (CanNm\_Init) is successful, the CanNm module shall set the Network Management State to Bus-

**Note:** The CanNm module should be initialized after CanIf is initialized and before

**[SWS\_CanNm\_00143]** ⌈When initialized, by default, the CanNm module shall set the

**[SWS\_CanNm\_00144]** ⌈When initialized, by default, the CanNm module shall enter

**[SWS\_CanNm\_00060]** ⌈The function CanNm\_Init shall select the active configuration set by means of a configuration pointer parameter being passed (see

<span id="page-30-3"></span>**[SWS\_CanNm\_00061]** ⌈If CanNmGlobalPnSupport is set to TRUE and CanNm is

initialized (call of CanNm\_Init) then CanNm shall stop the NM Message Tx Timeout

**[SWS\_CanNm\_00023]** ⌈During initialization the CanNm module shall deactivate the

(SRS\_Nm\_00045, SRS\_Nm\_00047, SRS\_Nm\_02513)

(SRS\_Nm\_00045, SRS\_Nm\_00047, SRS\_Nm\_02513)

any other network management service is called.

still request the network.

<span id="page-30-0"></span>**7.4 Initialization**

network state to 'released'⌋()

the Bus-Sleep Mode.⌋()

[8.3.1\)](#page-59-1).⌋()

Timer.⌋()

bus load reduction.⌋()

Sleep Mode.⌋()

31 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**[SWS\_CanNm\_00033]** ⌈ After initialization the CanNm module shall stop the transmission of Network Management PDUs by stopping the Message Cycle

**Note:** If CanNmPassiveModeEnabled is set to TRUE the CanNm Message Cycle is not needed, because no Network Management PDUs are transmitted by such nodes.

**[SWS\_CanNm\_00025]** ⌈During initialization the CanNm module shall set each byte

<span id="page-31-4"></span>**[SWS\_CanNm\_00085]** ⌈During initialization the CanNm module shall set the Control

**[SWS\_CanNm\_00146]** ⌈The AUTOSAR CanNm algorithm shall be processor independent, which means; it shall not rely on any processor specific hardware support and thus shall be realizable on any processor architecture that is in the

**[SWS\_CanNm\_00246]** ⌈The configuration parameter CanNmTimeoutTime shall

**[SWS\_CanNm\_00247]** ⌈The configuration parameter CanNmRepeatMessageTime shall

**[SWS\_CanNm\_00248]** ⌈The configuration parameter CanNmWaitBusSleepTime shall

**[SWS\_CanNm\_00249]** ⌈The configuration parameter CanNmRemoteSleepIndTime shall

determine the AUTOSAR CanNm timing parameter Remote Sleep Indication Time.⌋()

determine the AUTOSAR CanNm timing parameter NM-Timeout Time.⌋()

determine the AUTOSAR CanNm timing parameter Repeat Message Time.⌋()

determine the AUTOSAR CanNm timing parameter Wait Bus-Sleep Time.⌋()

<span id="page-31-3"></span>**7.6 Network Management PDU Structure** 

Timer.⌋()

of the user data to 0xFF.⌋()

<span id="page-31-1"></span>**7.5.1Processor architecture**

scope of AUTOSAR.⌋()

<span id="page-31-2"></span>**7.5.2Timing parameters** 

Bit Vector to 0x00.⌋()

<span id="page-31-0"></span>**7.5 Execution**

32 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

The figure below shows the format of the Network Management PDU for an example with 8 bytes where source node identifier is located in the first byte and the control bit

**Figure 7-1 Network Management PDU Format Example**

**[SWS\_CanNm\_00074]** ⌈The location of the source node identifier shall be

configurable by means of CanNmPduNidPosition to Byte 0, Byte 1, or off.⌋

**Note**: Setting the CanNmPduNidPosition to off means that in the NM PDU no space is occupied by the source node identifier. Hence one more byte is available for user

**[SWS\_CanNm\_00075]** ⌈The location of the Control Bit Vector shall be configurable

**Note**: Setting the CanNmPduCbvPosition to off means that in the NM PDU no space is occupied by the control bit vector. Hence one more byte is available for user data.

**Note**: The length of the Network Management PDU is defined by the PduLength parameter in the "global" ECUC module ([EcuC003\_Conf], see Ecu Configuration specification). The difference between number of enabled system bytes and length is

Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0

**Figure 7-2 Control Bit Vector**

NM Coordinat or Sleep Ready Bit

Reserved

PN Shutdown Request Bit

Repeat Message Request

by means of CanNmPduCbvPosition to Byte 0, Byte 1, or off.⌋()

The figure below describes the format of the Control Bit Vector:

Active Wakeup Bit

Note: Bit 1 and 2 were used in R3.2 as NM Coordinator ID (Low Bit)

**[SWS\_CanNm\_00045] DRAFT** ⌈The Control Bit Vector shall consist of

Partial Network Learnin g Bit

0: Repeat Message State not requested 1: Repeat Message State requested

Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0

vector at the second byte:

(SRS\_Nm\_02505)

the amount of user data bytes.

Partial Network Informat ion Bit

Bit 0: Repeat Message Request Bit

Bit 1: PN Shutdown Request Bit (PNSR)

CBV Reserv ed

data.

Byte 7 User data 5 Byte 6 User data 4 Byte 5 User data 3 Byte 4 User data 2 Byte 3 User data 1 Byte 2 User data 0 Byte 1 Control Bit Vector Byte 0 Source Node Identifier

33 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

0: NM message does not contain synchronized Partial Network shutdown

0: Start of synchronized shutdown is not requested by main coordinator 1: Start of synchronized shutdown is requested by main coordinator

**Note**: The Control Bit Vector is initialized with 0x00 during initialization (also refer to

**[SWS\_CanNm\_00013]** ⌈The CanNm module shall set the source node identifier with

the configuration parameter CanNmNodeId unless CanNmPduNidPosition is set to off.⌋

**[SWS\_CanNm\_00401]** ⌈If the CanNm performs a state change from Bus Sleep Mode or Prepare Bus Sleep Mode to Network Mode due to a call to CanNm\_NetworkRequest (i.e. due to an active wakeup) and CanNmActiveWakeupBitEnabled is TRUE, the CanNm shall set the ActiveWakeupBit in

**[SWS\_CanNm\_00402]** ⌈If the CanNm module leaves the Network Mode and CanNmActiveWakeupBitEnabled is TRUE, the CanNm module shall clear the

0: Node has not woken up the network (passive wakeup) 1: Node has woken up the network (active Wakeup)

0: NM PDU contains no Partial Network request information 1: NM PDU contains Partial Network request information

1: NM message does contain synchronized Partial Network shutdown request

request

Bit 4 Active Wakeup Bit

[SWS\\_CanNm\\_00085\)](#page-31-4).

(SRS\_Nm\_02503)

the CBV.⌋()

ActiveWakeupBit in the CBV.⌋()

<span id="page-33-1"></span>**7.7.1 Transmission**

<span id="page-33-0"></span>**7.7 Communication Scheduling**

Network Management PDU transmission ability is enabled.

for at least one PNC Bit 3: NM Coordinator Sleep Bit

Bit 5 Partial Network Learning Bit (PNL)

0: PNC Learning is not requested 1: PNC Learning is requested Bit 6 Partial Network Information Bit (PNI)

Bit 2 and 7 are reserved for future extensions

0: Disabled / Reserved for future usage⌋ ()

34 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Note**: The transmission mechanisms described in this chapter are only relevant if the

<span id="page-34-1"></span>**[SWS\_CanNm\_00072]** ⌈The Network Management PDUs transmission capability

shall be configurable by means of CanNmPassiveModeEnabled (see chapter [10.2\)](#page-84-2).⌋

**Note**: The transmission mechanisms described in this chapter are only relevant if

**[SWS\_CanNm\_00237]** ⌈The CanNm module shall provide the periodic transmission mode. In this transmission mode the CanNm module shall send Network

**[SWS\_CanNm\_00238]** ⌈The CanNm module shall optionally provide the periodic transmission mode with bus load reduction. In this transmission mode the CanNm

The periodic transmission mode is used in "Repeat Message State" and "Normal Operation State". Periodic transmission mode with bus load reduction is only

**Note**: The periodic transmission mode is used in the "Repeat Message State" and

The periodic transmission mode with bus load reduction is only used, in the "Normal

**[SWS\_CanNm\_00071]** ⌈The immediate transmission confirmation mechanism shall

be configurable by means of the CanNmImmediateTxConfEnabled (see [10.2\)](#page-84-2).⌋

**Note**: The immediate transmission confirmation mechanism is used for systems

**Rationale**: If the bus access is completely regulated through an offline system design tool, the actual transmit confirmation by CanIf can be regarded as redundant. Since the maximum arbitration time is assumed to be known it is acceptable to immediately

CanNm\_NetworkRequest OR CanNmImmediateNmTransmissions is zero the transmission

of NM PDU shall be delayed by CanNmMsgCycleOffset after entering the repeat

Mode or Prepare Bus Sleep Mode because of CanNm\_NetworkRequest() (active wakeup) and if CanNmImmediateNmTransmissions is greater zero, the NM PDUs shall

"Normal Operation State" if the bus load reduction mechanism is disabled.

Operation State" if the bus load reduction mechanism is enabled.

which don't want to use the actual confirmation from the CanIf.

<span id="page-34-2"></span>**[SWS\_CanNm\_00005]** ⌈If the Repeat Message State is not entered via

raise the confirmation at the transmission request time.

module shall transmit Network Management PDUs due to a specific algorithm.⌋()

(SRS\_Nm\_02510)

(SRS\_Nm\_02510)

message state.⌋()

CanNmPassiveModeEnabled is FALSE.

Management PDUs periodically.⌋ ()

available in "Normal Operation State"

35 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

<span id="page-34-0"></span>**[SWS\_CanNm\_00334]** ⌈When entering the Repeat Message State from Bus Sleep

be transmitted using CanNmImmediateNmCycleTime as cycle time. The transmission of the first NM PDU shall be triggered as soon as possible. After the transmission the Message Cycle Timer shall be reloaded with CanNmImmediateNmCycleTime. The

**[SWS\_CanNm\_00006]** ⌈If Normal Operation State is entered from Ready Sleep

<span id="page-35-0"></span>**[SWS\_CanNm\_00454]** ⌈If CanNmPnHandleMultipleNetworkRequests is set to TRUE

Message state. If PDU transmission ability is enabled the NM PDUs shall be

first NM PDU shall be triggered as soon as possible. After the transmission the

Message Cycle Timer shall be reloaded with CanNmImmediateNmCycleTime. The

**[SWS\_CanNm\_00335]** ⌈If NM PDUs shall be transmitted with CanNmImmediate-NmCycleTime (See **[\[SWS\\_CanNm\\_00334\]](#page-34-0)** and **[\[SWS\\_CanNm\\_00454\]](#page-35-0)**), CanNm shall ensure that CanNmImmediateNmTransmissions (including first immediate

Afterwards CanNm shall continue transmitting NM PDUs using the

described in chapter [7.12](#page-51-1) informs the CanNm module.

transmission) with this timing are requested succesfully. If a transmission request to CanIf fails (E\_NOT\_OK is returned), CanNm shall retry the transmission request in the

**Note**: While transmitting NM PDUs using the CanNmImmediateNmCycleTime no other Nm PDUs shall be transmitted (i.e. the CanNmMsgCycleTime transmission cycle is

<span id="page-35-1"></span>**[SWS\_CanNm\_00032] DRAFT** ⌈ If transmission of Network Management PDUs has been started, the CanNm Message Cycle Timer expires and when CanNmSynchronizedPncShutdownEnabled is set to either FALSE or if set to TRUE and additionally no request for a synchronized PNC shutdown is pending, then the CanNm module shall transmit a Network Management PDU by calling

CanNm\_NetworkRequest shall trigger a state transition from Network Mode to Repeat

transmitted using CanNmImmediateNmCycleTime as cycle time. The transmission of the

**Note**: CanNmImmediateNmTransmissions has to be greater zero in this case due to

CanNmMsgCycleOffset shall not be applied in this case.⌋ ()

CanNmMsgCycleOffset shall not be applied in this case.⌋ ()

ECUC\_CanNm\_00056.

next main function.

CanIf\_Transmit.⌋ ()

stopped).

CanNmMsgCycleTime.⌋ ()

State the transmission of NM PDUs shall be started immediately.⌋()

36 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Note**: If the function call of CanIf\_Transmit fails the Transmission Error handling

<span id="page-36-2"></span>**[SWS\_CanNm\_00460] DRAFT** ⌈If transmission of NM PDUs has been started, the CanNm Message Cycle Timer expires and when CanNmSynchronizedPncShutdownEnabled is set to TRUE and requests for synchronized PNC shutdown are pending, the transmission of the NM PDU shall be postponed to

- The synchronized PNC shutdown has to be sent immediately and therefore processing of cylic NM messages transmitted with CanNmMsgCycleTime has to be delayed. In rare cases this could lead to a delay of more than one main

- The NM timing has to consider that an NM message transmitted with CanNmMsgCycleTime may be delayed for more than one main function cycle time. Therefore, the following condition has to be fulfilled to tolerate multiple

(CanNmPnResetTime – CanNmMsgCycleTime) > n \* CanNmMainFunctionPeriod, where n denotes the number of tolerated delays before the PnResetTime

<span id="page-36-3"></span>**[SWS\_CanNm\_00040]** ⌈If the CanNm Message Cycle Timer expires the CanNm

<span id="page-36-4"></span>**[SWS\_CanNm\_00051]** ⌈If transmission of Network Management PDUs has been

If a NM PDU has been successfully received, the CanIf module will call the callback

**[SWS\_CanNm\_00035]** ⌈On the call of the callback function CanNm\_RxIndication, the CanNm module shall copy the data of the Network Management PDU referenced

stopped the CanNm module shall cancel the Message Cycle Timer.⌋ ()

the next CanNm\_Mainfunction call.⌋(SRS\_Nm\_02545)

function cycle time.

<span id="page-36-0"></span>**7.7.2 Reception**

function CanNm\_RxIndication.

delays of those NM Messages:

expires, if no NM message is received.

module shall restart with CanNmMsgCycleTime.⌋ ()

in the function parameter to an internal buffer.⌋ ()

<span id="page-36-1"></span>**7.8 Bus Load Reduction Mechanism**

**Note:**

37 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

the bus load independently of the size of the network management cluster.

The transmission period of Network Management PDUs is usually determined by the timing parameter CanNmMsgCycleTime. This parameter has to be equal for all NM nodes which belong to a network management cluster. Without any action this would lead to a bus load which depends on the amount of members of the network management cluster. Even if bursts are prevented through a node specific timing parameter called CanNmMsgCycleOffset a mechanism is necessary which reduces

In order to achieve that the following two aspects have to be considered:

CanNmMsgCycleTime and less than CanNmMsgCycleTime**.**

CanNmMsgCycleTime.

transmitted*.*

[10.2\)](#page-84-2).⌋()

This leads to the following behavior:

Management PDUs per CanNmMsgCycleTime.

CanNm module shall deactivate the busload reduction.⌋()

the CanNm module shall activate the busload reduction.⌋()

node specific time CanNmMsgReducedTime*.*⌋()

An example can be found in chapter [11.](#page-111-0)

1. If a Network Management PDU is received the CanNm Message Cycle Timer is reloaded with the node specific timing parameter CanNmMsgReducedTime. The node specific time CanNmMsgReducedTime should be greater than *½* 

2. If a Network Management PDU is been transmitted the CanNm Message Cycle

Timer is reloaded with the network management cluster specific timing parameter

Only the two nodes with the smallest CanNmMsgReducedTime time transmit alternating Network Management PDUs on the network. If one of the nodes stops transmission, the node with the next smallest CanNmMsgReducedTime time will start to transmit Network Management PDUs. If there is only one node on the network that requires bus communication, one Network Management PDU per CanNmMsgCycleTime is

The algorithm ensures that the bus load is limited to a maximum two Network

**[SWS\_CanNm\_00052]** ⌈The bus load reduction mechanism shall be statically configurable by means of the CanNmBusLoadReductionEnabled parameter (see

**[SWS\_CanNm\_00156]** ⌈When the Repeat Message State is entered from Bus-Sleep Mode, Prepare Bus-Sleep Mode, Normal Operation or Ready Sleep State the

**[SWS\_CanNm\_00157]** ⌈When the Normal Operation State is entered from Repeat Message State or Ready Sleep State and CanNmBusLoadReductionEnabled is TRUE

<span id="page-37-0"></span>**[SWS\_CanNm\_00069]** ⌈If the bus load reduction mechanism is globally enabled (CanNmBusLoadReductionEnabled is TRUE), for a particular network activated, PDU transmission ability is enabled and the function CanNm\_RxIndication is called for this network, the CanNm module shall restart the CanNm Message Cycle Timer with the

38 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

<span id="page-38-0"></span>**7.9 Additional features**

parameter).⌋()

Sleep Cancellation').

E\_NOT\_OK.⌋()

<span id="page-38-2"></span>**7.9.2 User Data**

<span id="page-38-1"></span>**7.9.1 Detection of Remote Sleep Indication**

Nm\_RemoteSleepCancellation.⌋(SRS\_Nm\_02509)

Nm\_RemoteSleepCancellation.⌋(SRS\_Nm\_02509)

The "Remote Sleep Indication" denotes a situation, where a node in Normal Operations States finds all other nodes in the cluster are ready to sleep (in Ready-

**[SWS\_CanNm\_00149]** ⌈Detection of remote sleep indication shall be statically configurable with use of the CanNmRemoteSleepIndEnabled switch (configuration

**[SWS\_CanNm\_00150]** ⌈If the CanNm module receives no Network Management PDUs in the Normal Operation State for a configurable amount of time determined by CanNmRemoteSleepIndTime (configuration parameter), the CanNm module shall call

With a call of Nm\_RemoteSleepIndication CanNm notifies the module Nm that all

**[SWS\_CanNm\_00151]** ⌈If Remote Sleep Indication has been previously detected and if a Network Management PDU is received in the Normal Operation State or Ready Sleep State again, the module CanNm shall call the callback function

**[SWS\_CanNm\_00152]** ⌈If Remote Sleep Indication has been previously detected and if Repeat Message State is entered from Normal Operation State or Ready Sleep State, the module CanNm shall call the callback function

With a call of Nm\_RemoteSleepCancellation CanNm notifies the module Nm that some nodes in the cluster are not ready to sleep anymore (the so-called 'Remote

**[SWS\_CanNm\_00154]** ⌈When the service CanNm\_CheckRemoteSleepIndication is called and the state is Bus-Sleep Mode, Prepare Bus-Sleep Mode or Repeat Message State the CanNm module shall not execute the service and shall return

nodes in the cluster are ready to sleep (the so-called 'Remote Sleep Indication').

the callback function Nm\_RemoteSleepIndication**.**⌋(SRS\_Nm\_00052)

Seep State). The node in Normal Operation State will still keep the bus awake.

39 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**[SWS\_CanNm\_00158]** ⌈Support of NM user data shall be statically configurable

**[SWS\_CanNm\_00159]** ⌈When CanNm\_SetUserData is called the CanNm module shall set the Network Management user data for the Network Management PDUs

**[SWS\_CanNm\_00160]** ⌈When CanNm\_GetUserData is called CanNm module shall return the Network Management user data of the most recently received Network

**Note**: If user data is configured it will be sent for sure in Repeat Message State. In Normal Operation State it depends on the configuration of busload reduction whether

Alternatively to the usage of the CanNm APIs to set and get user data, CanNm may

**[SWS\_CanNm\_00328]** ⌈If CanNmComUserDataSupport is enabled and NM-PDU is not

configured for triggered transmission in CanIf (CanIfTxPduTriggerTransmit set to FALSE) CanNm shall collect the NM User Data from the referenced NM I-PDU by calling PduR\_CanNmTriggerTransmit and combine the user data with the further NM bytes each time before it requests the transmission of the corresponding NM PDU.⌋

**Note:** In case of triggered transmission no data is needed at the transmission

PduR\_CanNmTriggerTransmit returns E\_NOT\_OK, the NM shall use the last

request, just the length is needed. The data will be collected within CanNm\_TriggerTransmit (see chapter [8.4.4](#page-77-0) [CanNm\\_TriggerTransmit\)](#page-77-0).

**[SWS\_CanNm\_00450]** ⌈If CanNmComUserDataSupport is enabled and

**[SWS\_CanNm\_00329]** ⌈If CanNmComUserDataSupport is enabled and

**[SWS\_CanNm\_00327]** ⌈If CanNmComUserDataSupport is enabled the API

user data is sent. In Ready Sleep State user data will not be sent.

with use of the CanNmUserDataEnabled switch (configuration parameter).⌋()

transmitted next on the bus.⌋ (SRS\_Nm\_02503)

Management PDU.⌋( SRS\_Nm\_02504)

use the COM to retrieve its user data.

transmitted value for NmUserData.⌋()

in COM used for NmUserData transmission.

result to PduR by calling PduR\_CanNmTxConfirmation.⌋()

CanNm\_SetUserData shall not be available.⌋()

**7.9.2.1 COM User Data**

(SRS\_Nm\_02503)

40 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

CanNm\_TxConfirmation is called CanNm shall forward the transmission confirmation

Note: The transmission of outdated NM data can be avoided by not stopping the IPdu

**[SWS\_CanNm\_00332]** ⌈If CanNmComUserDataSupport is enabled and the number of available user data bytes does not match to the length of the referenced I-PDU an

In the Passive Mode the node is only receiving Network Management PDUs but not

**[SWS\_CanNm\_00161]** ⌈Passive Mode shall be statically configurable with use of

**Note:** Passive Mode has to be either enabled or disabled for all NM networks within

**[SWS\_CanNm\_00037]** ⌈On the call of the callback function CanNm\_RxIndication, the CanNm module shall call the Nm callback function Nm\_PduRxIndication, if and

**[SWS\_CanNm\_00166]** ⌈All changes of the AUTOSAR CanNm states shall be notified to the upper layer by calling Nm\_StateChangeNotification if the callback Nm\_StateChangeNotification is enabled (configuration parameter

**Note:** Communication Control is statically configurable by the configuration

**[SWS\_CanNm\_00170]** ⌈If the service CanNm\_DisableCommunication is called the

CanNm module shall disable the Network Management PDU transmission ability.⌋

**Note:** This behavior shall also be applied in Repeat Message State. Communication

Control feature does not influence the duration of the Repeat Message State.

only if CanNmPduRxIndicationEnabled (configuration parameter) is set to TRUE.⌋()

the CanNmPassiveModeEnabled switch (configuration parameter).⌋ (SRS\_Nm\_02511)

error shall be reported at generation time.⌋()

transmitting any Network Management PDUs.

<span id="page-40-1"></span>**7.9.4 Network Management PDU Rx Indication**

CanNmStateChangeIndEnabled is TRUE).⌋(SRS\_Nm\_00051)

<span id="page-40-2"></span>**7.9.5 State change notification**

<span id="page-40-3"></span>**7.9.6 Communication Control**

(SRS\_Nm\_02512)

parameter CanNmComControlEnabled.

<span id="page-40-0"></span>**7.9.3 Passive Mode**

one ECU.

41 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

<span id="page-41-3"></span>**[SWS\_CanNm\_00173]** ⌈When the Network Management PDU transmission ability is disabled, the CanNm module shall stop the CanNm Message Cycle Timer in order

<span id="page-41-1"></span>**[SWS\_CanNm\_00174]** ⌈When the Network Management PDU transmission ability

<span id="page-41-5"></span>**[SWS\_CanNm\_00175]** ⌈When the Network Management PDU transmission ability

<span id="page-41-4"></span>**[SWS\_CanNm\_00178]** ⌈When the Network Management PDU transmission ability is enabled, the transmission of NM PDUs shall be started latest within the next NM

<span id="page-41-2"></span>**[SWS\_CanNm\_00179]** ⌈When the Network Management PDU transmission ability

<span id="page-41-6"></span>**[SWS\_CanNm\_00180]** ⌈If CanNmRemoteSleepIndEnabled is TRUE and the Network Management PDU transmission ability is enabled, the CanNm module shall re-start

**[SWS\_CanNm\_00181]** ⌈The service CanNm\_RequestBusSynchronization shall return

When having more than one coordinator connected to the same bus a special bit in the CBV, the *NmCoordinatorSleepReady* bit is used to indicate that the main coordinator requests to start shutdown sequence. The main functionality of the

**[SWS\_CanNm\_00341]** ⌈If CanNmCoordinatorSyncSupport is set to TRUE and CanNm has entered Network Mode or called Nm\_CoordReadyToSleepCancellation before it shall notify the Nm by calling Nm\_CoordReadyToSleepIndication on the first reception

**[SWS\_CanNm\_00348]** ⌈If CanNmCoordinatorSyncSupport is set to TRUE and CanNm

called Nm\_CoordReadyToSleepIndication and is still in Network Mode it shall notify the Nm by calling Nm\_CoordReadyToSleepCancellation on the first reception of a NM PDU

of a NM PDU with the *NmCoordinatorSleepReady* bit (see CBV) set to 1. ⌋ ()

with the NmCoordinatorSleepReady bit (see CBV) set to 0.⌋ ()

E\_NOT\_OK if the Network Management PDU transmission ability is disabled.⌋()

is disabled, the CanNm module shall stop the Remote Sleep Indication Detection.⌋()

to stop the transmission of Network Management PDUs.⌋ (SRS\_Nm\_02512)

is disabled, the CanNm module shall stop the NM-Timeout Timer.⌋()

is enabled, the CanNm module shall restart the NM-Timeout Timer.⌋()

main function.⌋ (SRS\_Nm\_02512)

the Remote Sleep Indication Detection.⌋()

<span id="page-41-0"></span>**7.9.7 Coordinator Synchronization Support**

algorithm is described in the Nm module.

42 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**[SWS\_CanNm\_00342]** ⌈If CanNmCoordinatorSyncSupport is set to TRUE and the API

CanNm\_SetSleepReadyBit is called CanNm shall set the "NM Coordinator Sleep ready

**[SWS\_CanNm\_00405]** ⌈The position of the Car Wakeup bit in the NM-PDU is defined by the configuration parameters CanNmCarWakeUpBytePosition and

**[SWS\_CanNm\_00406]** ⌈If the Car Wakeup bit within any received NM-PDU is 1, CanNmCarWakeUpRxEnabled is TRUE, and CanNmCarWakeUpFilterEnabled is FALSE CanNm shall call Nm\_CarWakeUpIndication and perform the standard Rx indication

**[SWS\_CanNm\_00407]** ⌈If CanNm\_GetPduData is called in the context of Nm\_CarWakeUpIndication and if CannNmNodeDetectionEnabled or CanNmUserDataEnabled or CanNmNodeIdEnabled is set to TRUE CanNm shall return the

**Note**: This is required to enable the ECU to identify detail about the sender of the Car

**[SWS\_CanNm\_00408]** ⌈If CanNmCarWakeUpFilterEnabled is TRUE, the Car Wakeup bit within any received NM-PDU is 1, CanNmCarWakeUpRxEnabled is TRUE and the Node ID in the received NM-PDU is equal to CanNmCarWakeUpFilterNodeId the CanNm module shall call Nm\_CarWakeUpIndication and perform the standard Rx Indication

**Note**: The Car Wakeup filter is necessary to realize sub gateways that only consider

PDU data of the PDU that causes the call of Nm\_CarWakeUpIndication.⌋()

the Car Wakeup of the central Gateway to avoid wrong wakeups.

NM user data mechanism provided by the CanNm module.

Bit" to the passed value and trigger a single Network Management PDU.⌋ ()

<span id="page-42-0"></span>**7.10Car Wakeup**

<span id="page-42-1"></span>**7.10.1 Rx Path**

handling.⌋()

Wakeup request.

handling.⌋()

<span id="page-42-2"></span>**7.10.2 Tx Path**

CanNmCarWakeUpBitPosition.⌋()

43 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

The transmission of the Car Wakeup bit shall be handled by the application using the

<span id="page-43-0"></span>**7.11Partial Networking**

SRS\_Nm\_02520)

set to TRUE.

SRS\_Nm\_02521)

<span id="page-43-2"></span>**7.11.2 Tx Handling of NM PDUs**

⌋()

<span id="page-43-1"></span>**7.11.1 Rx Handling of NM PDUs**

shall be disabled.⌋ (SRS\_Nm\_02517)

networking.⌋ (SRS\_Nm\_02517, SRS\_Nm\_02520)

(SRS\_Nm\_02517, SRS\_Nm\_02518, SRS\_Nm\_02520)

module shall ignore the received NM-PDU. Additionally, CanNm shall

44 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Note:** The usage of the CBV is mandatory in case Partial Networking is used.

**[SWS\_CanNm\_00413]** ⌈If CanNmPnEnabled is TRUE the CanNm module shall set the

value of the transmitted PNI bit to 1.⌋ (SRS\_Nm\_02517, SRS\_Nm\_02518,

**[SWS\_CanNm\_00409]** ⌈If the CanNmPnEnabled is FALSE, the CanNm shall not drop NM PDUs from further Rx Indication handling and the partial networking extensions

**[SWS\_CanNm\_00410]** ⌈If CanNmPnEnabled is TRUE, the PNI bit in the received NM-PDU is 0 and CanNmAllNmMessagesKeepAwake is TRUE, the CanNm module shall not drop NM PDUs from further Rx Indication handling omitting the extensions for partial

**Note**: This is required to enable the Gateway to stay awake on any kind of NM-PDU.

**[SWS\_CanNm\_00411]** ⌈If CanNmPnEnabled is TRUE, the PNI bit in the received NM-PDU is 0 and CanNmAllNmMessagesKeepAwake is FALSE, the CanNm module shall ignore the received NM-PDU.⌋ (SRS\_Nm\_02517, SRS\_Nm\_02518,

**[SWS\_CanNm\_00412]** ⌈If CanNmPnEnabled is TRUE and the PNI bit in the received NM-PDU is 1, CanNm module shall process the Partial Networking Information of the NM-PDU as described in chapter [7.11.3](#page-45-0) NM PDU Filter Algorithm.⌋

**[SWS\_CanNm\_00461] DRAFT** ⌈If CanNmSynchronizedPncShutdownEnabled is set to TRUE, when a NM PDU is received where PNI bit and PNSR bit are 1 and the corresponding ComMChannel configured via CanNmComMNetworkHandleRef is actively coordinated (ComMPncGatewayType set to COMM\_GATEWAY\_TYPE\_ACTIVE), CanNm

 report the runtime error CANNM\_E\_INVALID\_PN\_SYNC\_SHUTDOWN\_REQUEST to DET request transmission of a NM PDU (with current PN information) latest in the the next main function call, if CanNmPnSyncShutdownErrorReactionEnabled is

**[SWS\_CanNm\_00414]** ⌈If CanNmPnEnabled is FALSE the CanNm module shall set the

**[SWS\_CanNm\_00462] DRAFT** ⌈If CanNmSynchronizedPncShutdownEnabled is set to TRUE and the service CanNm\_RequestSynchronizedPncShutdown is called the CanNm module shall store the given PNC (pncId) per given NM-Channel (nmChannelHandle)

value of the transmitted PNI bit always to 0.⌋ (SRS\_Nm\_02517, SRS\_Nm\_02518)

as a pending request for a synchronized PNC shutdown.⌋ (SRS\_Nm\_02545)

CBV to 1) is done asynchronously in the context of CanNm\_Mainfunction.

Set the PNSR bit in the CBV to 1

 byteIndex = (PncId div 8) bitIndex = (PncId mod 8)

(SRS\_Nm\_02545)

shutdown to 1 and all other bits to 0.

ongoing transmission of a PN shutdown NM frame.

⌋ (SRS\_Nm\_02540, SRS\_Nm\_02542, SRS\_Nm\_02545)

**Note:** The aggregation of all PNCs which are requested for a synchronized PNC shutdown and the transmission as PN shutdown message (set the PNSR bit in the

<span id="page-44-0"></span>**[SWS\_CanNm\_00463] DRAFT** ⌈If CanNmSynchronizedPncShutdownEnabled is set to TRUE, requests for synchronized PNC shutdown are pending and no transmission confirmation (indicated via CanNm\_TxConfirmation) of a previous call is pending, then the CanNm module shall request in the next main function call a transmission of a NM message by calling CanIf\_Transmit. In case the NM-PDU is not configured for triggered transmission in CanIf (CanIfTxPduTriggerTransmit set to FALSE), CanNm shall set for this message additionally the following data beneath the normal data:

Overwrite the PN information in the user data (after NM User Data has been

corresponds to PNC IDs stored as pending request for a synchronized PNC

fetched, if CanNmComUserDataSupport is enabled) by setting bits that

**Note:** The CanNm modul has to aggregate all PNCs which were indicated for a

bitindex within the PN Info range of PN bit can be determined as follows:

synchronized PNC shutdown and transfer the pncId's to a byte array (PN Info range). Each bit (PN bit) of the PN Info range represent a particular PNC. The byteIndex and

**[SWS\_CanNm\_00464] DRAFT** ⌈If CanNmSynchronizedPncShutdownEnabled is set to TRUE, the CanNm module has requested a transmission due to synchronized PNC shutdown (see **[\[SWS\\_CanNm\\_00463\]](#page-44-0)**) and CanNm\_TxConfirmation is called with result E\_OK, the CanNm shall consider those PNC IDs stored as pending request for a synchronized PNC shutdown as completed and remove them from storage.⌋

**Note:** CanNm has to ensure that new request for a synchronized PNC shutdown (indicated via CanNm\_RequestSynchronizedPncShutdown) are not lost, during an

**[SWS\_CanNm\_00465] DRAFT** ⌈If CanNmSynchronizedPncShutdownEnabled is set to TRUE, the CanNm module has requested a transmission due to synchronized PNC shutdown (see **[\[SWS\\_CanNm\\_00463\]](#page-44-0)**), CanNm\_TxConfirmation is called with result

45 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

E\_NOT\_OK or an expected transmission confirmation (via CanNm\_TxConfirmation) is pending, the CanNm shall keep those PNC IDs stored as pending request for a synchronized PNC shutdown long as the corresponding EIRA PN reset timer is running and the PN is neither externally nor internally requested again.⌋

- CanNm has to perform a retry transmission handling for PN shutdown messages in the context of the main function calls, if transmission of the PN shutdown message was not confirmed by the lower layer (CanNm\_TxConfirmation called with E\_NOT\_OK). The retry transmission requests should cover error cases, were the lower layer cannot transmit the Nm messages. In the worst case this collides with a post poned NM message transmitted with CanNmMsgCycleTime (see **[\[SWS\\_CanNm\\_00460\]](#page-36-2)**). But in any case, if the capability to transmitted NM messages is not re-covered within the PN reset time (EIRA), the PNCs will shutdown not synchronized, which

- The dependency to a pending transmission confirmation indicated by the lower layer, should support reliable communication, e.g. ensure PN shutdown message was transmitted on the bus or avoid transmissions of outdated PN shutdown messages, if for example queueing in the lower layer is configured.

The intention of the NM-PDU filter algorithm is to drop all received NM-PDUs that are not relevant for the ECU. If there is no NM-PDU on the network, that is relevant for the receiving ECU, the NM Timeout Timer is no longer restarted and the CanNm

In order to distinguish between NM-PDUs that are relevant for the ECU and PDUs that are not relevant, the CanNm evaluates the NM User Data that contains the PN requests provided by requesting ECU. Every bit of the PN request information

It is statically configured if the ECU (CanNm) is part of one specific partial network or not. The NM-PDUs are ignored if the ECU is not part of the requested partial

**[SWS\_CanNm\_00403]** ⌈During initialization CanNm shall disable the NM-PDU filter

algorithm on all networks where CanNmPnEnabled is TRUE.⌋ (SRS\_Nm\_02517,

**[SWS\_CanNm\_00404]** ⌈If the CanSm calls CanNm\_ConfirmPnAvailability the NM-

PDU filter algorithm shall be enabled on the indicated channel.⌋ (SRS\_Nm\_02517,

**Rationale**: This is required to allow a malfunctioning PN transceiver to shut down

module changes to Prepare Bus Sleep Mode during active bus communication.

migth lead to timeout errors on application level.

(SRS\_Nm\_02545)

<span id="page-45-0"></span>**7.11.3 NM PDU Filter Algorithm**

represents one PN.

SRS\_Nm\_02527)

SRS\_Nm\_02527)

synchronously with the remaining network.

networks.

**Note:**

46 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Note**: If the NM-PDU filter algorithm is not enabled (e.g. due to malfunctioning PN transceiver) the CanNm restarts the NM-Timeout Timer when receiving a NM-PDU.

**[SWS\_CanNm\_00415]** ⌈The NM-PDU filter algorithm shall evaluate the bytes of the received NM-PDU defined by CanNmPnInfoOffset (in bytes) starting from byte 0 and

**[SWS\_CanNm\_00416]** ⌈Every bit of the PN Info Range represents one Partial Network. If the bit is set to 1 the Partial Network is requested. If the bit is set to 0

**[SWS\_CanNm\_00417]** ⌈The filter algorithm shall compare (bitwise AND) the received PN information with the PN filter mask to detect if a relevant PN is requested or not. Each bit of the PN filter mask shall have the following meaning: 0 The PN request is irrelevant for the ECU. The communication stack of the ECU

1 The PN request is relevant for the ECU. The communication stack of the ECU

**[SWS\_CanNm\_00419]** ⌈If at least one relevant PN is requested in the received NM-

PDU the PDU shall not be dropped from further Rx Indication handling.⌋

**[SWS\_CanNm\_00420]** ⌈If no relevant PN is requested in the received NM-PDU and CanNmAllNmMessagesKeepAwake is FALSE the PDU shall be dropped from further

**[SWS\_CanNm\_00421]** ⌈If no relevant PN is requested in the received NM-PDU and CanNmAllNmMessagesKeepAwake is TRUE the PDU shall not be dropped from further Rx

**Note**: This is required to enable the Gateway to stay awake on any kind of NM-PDU.

is kept awake if this bit is set in a received NM-PDU.⌋ (SRS\_Nm\_02517,

CanNmPnInfoLength (in bytes). This range is called PN Info Range.⌋

is not kept awake if this bit is set in a received NM-PDU.

Therefore normal shutdown behavior is performed.

there is no request for this PN.⌋ (SRS\_Nm\_02517)

(SRS\_Nm\_02517, SRS\_Nm\_02527)

SRS\_Nm\_02527)

**Example**:

(SRS\_Nm\_02517, SRS\_Nm\_02527)

- CanNmPnInfoOffset = 4 - CanNmPnInfoLength = 2

processing.⌋ (SRS\_Nm\_02517, SRS\_Nm\_02527)

Indication handling.⌋ (SRS\_Nm\_02517, SRS\_Nm\_02527)

Only Byte 4 and Byte 5 of the NM PDU contain PN information:

47 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

Byte 0 Byte 1 Byte 2 Byte 3 Byte 4 Byte 5 Byte 6 Byte 7 CBV NID User Data PN Info User Data 0x40 0x00 0xFF 0xFF 0x12 0x8E 0xFF 0xFF

information)

information)

**Figure 7-3 Example NM PDU containing PN information**

The filter algorithm actions and result would then be:

**Figure 7-4 Example PN Filter Algorithm**

further Rx Indication handling.

corresponding PN are released.

transfer the data to the upper layers.

and every sent NM PDU (see below).

(SRS\_Nm\_02517, SRS\_Nm\_02522)

and a NM-PDU is received

(SRS\_Nm\_02517, SRS\_Nm\_02522)

CanNmPnEiraCalcEnabled is TRUE

**[SWS\_CanNm\_00426]** ⌈If

Internal Request Array (EIRA).

For this example two CanNmPnFilterMaskBytes would be defined, e.g

Filter Mask Value (Byte) Compared to received PN info Resulting in

0x01 (Byte 0) 0x12 (NM PDU Byte 4) 0x00 (no relevant PN

As one byte contains relevant information this NM PDU would not be dropped from

**Note**: This feature is used by every ECU that has to switch I-PDU-Groups because of the activity of partial networks. (e.g. to prevent false timeouts) I-PDU-Groups shall be switched on if the corresponding PN is requested internally or externally. I-PDU-Groups shall be switched off not until all internal and external requests for the

The logic for switching the IPDU-Groups is implemented by ComM. The CanNm only provides the information if a PN is requested or not. The COM module is used to

To switch the I-PDU-Groups synchronously on all direct connected ECUs, CanNm shall provide the information of a request change to the upper layer at (almost) the same time on every ECU. This is why the reset timer is restarted on every received

**[SWS\_CanNm\_00424]** ⌈If CanNmPnEiraCalcEnabled is TRUE CanNm shall provide the possibility to store external and internal requested PNs combined over all relevant channels (all CanNm channels where CanNmPnEnabled is TRUE). At initialization the values of all PNs shall be set to 0 (not requested).⌋

The aggregated state of the internal/external requested PNs is called External

<span id="page-47-0"></span>**7.11.4 Aggregation of Internal and External Requested Partial Networks**

0x97 (Byte 1) 0x8E (NM PDU Byte 5) 0x86 (relevant PN

- CanNmPnFilterMaskByteIndex = 0 with CanNmPnFilterMaskByteValue = 0x01 - CanNmPnFilterMaskByteIndex = 1 with CanNmPnFilterMaskByteValue = 0x97

48 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

then CanNm shall store the request information (value 1) for these PNs.⌋

and the requested PNs are set to 1 within the configured PN filter mask

and PNs are requested within this message (bits set to 1)

**[SWS\_CanNm\_00427]** ⌈If

CanNmPnEiraCalcEnabled is TRUE

(SRS\_Nm\_02517, SRS\_Nm\_02522)

and not dependent of the physical channel.

the next NM PDU.

Prepare Bus Sleep.

SRS\_Nm\_02524)

 and NM-PDU is beeing requested to send by CanNm and PNs are requested within this message (bits set to 1)

and the requested PNs are set to 1 within the configured PN filter mask

then CanNm shall store the request information (value 1) for these PNs.⌋

**[SWS\_CanNm\_00428]** ⌈If CanNmPnEiraCalcEnabled is TRUE CanNm shall provide a possibility to monitor for each PN if this PN is still externally or internally requested on

**Note**: This means, only one timer is required to handle one PN on multiple connected physical channels. For example: only 8 EIRA reset timers are required to handle the

This is possible because the switch of PN PDU-Groups is done global for the ECU

**[SWS\_CanNm\_00429]** ⌈If CanNmPnEiraCalcEnabled is TRUE and a PN is requested by message reception or sending (see SWS\_CanNm\_00426 and SWS\_CanNm\_00427) the monitoring for this PN shall be restarted with respect to

CanNmMsgCycleTime and only one ECU requests the PN, the request state toggles in the EIRA because request state is rested before the requesting ECU is able to send

**Note**: CanNmPnResetTime has to be configured to a value smaller than CanNmTimeoutTime to avoid that the timer could elapse after NM already changed to

**[SWS\_CanNm\_00431]** ⌈If CanNmPnEiraCalcEnabled is TRUE and a PN is not requested again within CanNmPnResetTime the corresponding stored value for this PN

**[SWS\_CanNm\_00432]** ⌈If CanNmPnEiraCalcEnabled is TRUE and the stored value for a PN is set to requested or back to not requested (see SWS\_CanNm\_00426, SWS\_CanNm\_00427 and SWS\_CanNm\_00429) CanNm shall inform the upper layers by calling PduR\_CanNmRxIndication() for the configured EIRA PDU (i.e. changed EIRA information shall be passed to COM).⌋ (SRS\_Nm\_02517,

shall be set to not requested (value 0).⌋ (SRS\_Nm\_02517, SRS\_Nm\_02522)

at least one of the relevant channels.⌋ (SRS\_Nm\_02517, SRS\_Nm\_02522)

requests of a Gateway with 6 physical channels and 8 partial networks.

the CanNmPnResetTime.⌋ (SRS\_Nm\_02517, SRS\_Nm\_02522)

**Note**: CanNmPnResetTime has to be configured to a value greater than

CanNmMsgCycleTime. If CanNmPnResetTime is configured to a value smaller than

49 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Note:** If a PN shutdown message is received (PNSR is set to 1), no special handling is needed, because the according PNC state machines need to stay in COMM\_PNC\_READY\_SLEEP. Only the ERA PDU is handled in a different way (see

**Note**: This feature is used by the Gateways to collect only the external PN requests. The external PN requests are mirrored back to the requesting bus and provided to other (required) physical channels of a central gateway. In case of a sub gateway the requests bit must not be mirrored back to the requesting physical channel in order to avoid static waking between central- and sub gateways. This logic shall be implemented by the ComM. The CanNm module provides the information if the PN is externally requested or not. The COM module is used for data transmission to the

The aggregated state of the external requested PNs is called "External Request

**[SWS\_CanNm\_00435]** ⌈If CanNmPnEraCalcEnabled is TRUE CanNm shall provide the possibility to store external requested PNs on each relevant channel. At initialization the values of all PNs shall be set to 0 (not requested).⌋ (SRS\_Nm\_02517,

<span id="page-49-0"></span>**7.11.5 Aggregation of External Requested Partial Networks**

**[\[SWS\\_CanNm\\_00466\]](#page-51-2)**)

upper layer.

Array" (ERA).

SRS\_Nm\_02523)

has to be avoided.

**[SWS\_CanNm\_00437]** ⌈If

and PNSR bit is 0

CanNmPnEraCalcEnabled is TRUE

and PNs are requested within this message (bits set to 1)

and the requested PNs are set to 1 within the configured PN filter mask

then CanNm shall store the request information (value 1) for these PNs. ⌋

**Note:** PNSR Bit set to 1 is only possible if a synchronized PNC shutdown is requested. A synchronized PNC shutdown should be handled across the PN topology. Therefore, it is assumed that either all coordinators have the synchronized PNC shutdown enabled or all coordinators have the synchronized PNC shutdown disabled. A mixture of both would lead to an unsynchronized PNC shutdown, which

and a NM-PDU is received

(SRS\_Nm\_02517, SRS\_Nm\_02523)

50 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**[SWS\_CanNm\_00438]** ⌈If CanNmPnEraCalcEnabled is TRUE CanNm shall provide a

possibility to monitor on each relevant channel and for each PN if this PN is still

**Note**: This means, a separate timer is required to handle one PN on multiple physical

For example: 48 ERA reset timers are required to handle the requests of a gateway with 6 physical channels and 8 partial networks. It is not possible to combine the reset timer like EIRA timers, because the external request mustn't be mirrored back to the requesting bus by a sub gateway. Thus it is required to detect the physical

<span id="page-50-0"></span>**[SWS\_CanNm\_00439]** ⌈If CanNmPnEraCalcEnabled is TRUE and a PN is requested

by message reception (see SWS\_CanNm\_00437) the monitoring for this PN shall be

restarted with respect to the CanNmPnResetTime. ⌋ (SRS\_Nm\_02517,

CanNmMsgCycleTime and only one ECU requests the PN, the request state toggles in the ERA because request state is rested before the requesting ECU is able to send

**Note**: CanNmPnResetTime has to be configured to a value smaller than CanNmTimeoutTime to avoid that the timer could elapse after NM already changed to

**[SWS\_CanNm\_00442]** ⌈If CanNmPnEraCalcEnabled is TRUE and a PN is not

requested again within CanNmPnResetTime the corresponding stored value for this PN

**[SWS\_CanNm\_00443]** ⌈If CanNmPnEraCalcEnabled is TRUE and the stored value for

a PN changes to requested or back to not requested (see SWS\_CanNm\_00437 and

SWS\_CanNm\_00442) CanNm shall inform the upper layers by calling

PduR\_CanNmRxIndication() for the configured ERA PDU (i.e. changed ERA

**[SWS\_CanNm\_00445]** ⌈If CanNmPnEiraCalcEnabled is TRUE and

CanNmPnEraCalcEnabled is TRUE , the PN status information has to be stored

separately for both, the EIRA and ERA information (compare SWS\_CanNm\_00435

shall be set to not requested (value 0).⌋ (SRS\_Nm\_02517, SRS\_Nm\_02523)

information shall be passed to COM).⌋ (SRS\_Nm\_02517, SRS\_Nm\_02524)

and SWS\_CanNm\_00424).⌋ (SRS\_Nm\_02517)

**Note**: CanNmPnResetTime has to be configured to a value greater than

CanNmMsgCycleTime. If CanNmPnResetTime is configured to a value smaller than

externally requested.⌋ (SRS\_Nm\_02517, SRS\_Nm\_02523)

channel that is the source of the request bit.

channels.

SRS\_Nm\_02523)

the next NM-PDU.

Prepare Bus Sleep.

51 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

<span id="page-51-2"></span>**[SWS\_CanNm\_00466] DRAFT** ⌈If CanNmSynchronizedPncShutdownEnabled is TRUE and the PNSR bit is set to 1 of the received NM PDU, the CanNm module shall set the bits in the ERA PDU to 0 of the corresponding bits which are set to 1 in the

received PN info range, stop the according monitoring for these externally requested PNs (see **[\[SWS\\_CanNm\\_00439\]](#page-50-0)**) and inform the upper layers in the given order:

call Nm\_ForwardSynchronizedPncShutdown() with the configured

**Note:** The PN information of a received PN shutdown message shall be used to release the PNCs for a synchronized shutdown and pass this ERA information to the ComM module by writing the corresponding ERA PDU. The synchronized PNC shutdown has to be handled as fast as possible. Therefore, the Nm module is

<span id="page-51-0"></span>**7.11.6 Spontaneous Transmission of NM PDUs via CanNm\_NetworkRequest**

restart the Repeat Message State.⌋ (SRS\_Nm\_02517, SRS\_Nm\_02528)

**[SWS\_CanNm\_00444]** ⌈If CanNm\_NetworkRequest is called, CanNmPnHandleMultipleNetworkRequests is TRUE and CanNm is in Ready Sleep State, Normal Operation State or Repeat Message State, CanNm shall change to or

**Note:** If CanNmPnHandleMultipleNetworkRequests is set to TRUE the CanNm feature

**Note:** The PN Control Module (e.G. ComM) is responsible to call

Depending on configuration the CanNm will evaluate the confirmation function that a Network Management PDU has been successfully transmitted or not. CanNm will monitor these confirmations and alarm the upper layers if a transmission confirmation is received with result E\_NOT\_OK or not received within a specific amount of time. Timeout Monitoring is required for Partial Networking to ensure that the first message gets acknowledged when all ECUs on the network use Partial Network transceivers. Otherwise CanSM is informed and will restart CAN Driver (see also SWS CanSM).

call PduR\_CanNmRxIndication() for the configured ERA PDU

NetworkHandle (CanNmComMNetworkHandleRef)

⌋ (SRS\_Nm\_02541)

informed immediately.

'Immediate Transmission' is mandatory.

<span id="page-51-1"></span>**7.12Transmission Error Handling**

CanNm\_NetworkRequest if the PN request bits changes.

[SWS\\_CanNm\\_00066](#page-52-3) and [SWS\\_CanNm\\_00446.](#page-52-4) ⌋ ()

52 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**[SWS\_CanNm\_00073]** ⌈If CanNmPassiveModeEnabled is set to TRUE (see [SWS\\_CanNm\\_00072\)](#page-34-1) or CanNmImmediateTxConfEnabled is set to TRUE CanNm shall not perform transmission error handling and omit the requirements [SWS\\_CanNm\\_00061,](#page-30-3) [SWS\\_CanNm\\_00064,](#page-52-1) [SWS\\_CanNm\\_00065,](#page-52-2)

**Rationale**: Transmission error handling makes only sense if a node is allowed to transmit Network Management PDUs and the real confirmation from the CanIf is

<span id="page-52-1"></span>**[SWS\_CanNm\_00064]** ⌈If CanNmGlobalPnSupport is set to TRUE and

CanNmMsgTimeoutTime is defined and CanNm requests the transmission of a NM PDU

(call of CanIf\_Transmit) then CanNm shall start the NM Message Tx Timeout Timer

<span id="page-52-2"></span>**[SWS\_CanNm\_00065]** ⌈If CanNmGlobalPnSupport is set to TRUE and

CanNmMsgTimeoutTime is defined and CanNm\_TxConfirmation is called then CanNm

<span id="page-52-3"></span>**[SWS\_CanNm\_00066]** ⌈If CanNm\_TxConfirmation is called with result E\_NOT\_OK or if

CanNmGlobalPnSupport is set to TRUE and NM Message Tx Timeout Timer has expired

<span id="page-52-4"></span>**[SWS\_CanNm\_00446]** ⌈If CanNmGlobalPnSupport is set to TRUE and NM Message Tx

Timeout Timer has expired then CanNm shall call the function

**[SWS\_CanNm\_00014] DRAFT** ⌈If CanNmRepeatMsgIndEnabled is set to TRUE and the Repeat Message Request bit is received CanNm module shall call the callout function Nm\_RepeatMessageIndication only the first time until Repeat Message State has been left again. In case the Partial Network Learning Bit is also received with value 1 and CanNmDynamicPncToChannelMappingEnabled is set to TRUE the parameter pnLearningBitSet shall be set to TRUE in this function call, otherwise to

**Note:** When Repeat Message Bit is received NM will enter or restart Repeat Message State, but the bits will still be received as requestor will send until he leaves Repeat Message State to be fault-tolerant regarding possible loss of messages. State Change and callout are only needed once the first time the node received it.

**[SWS\_CanNm\_00086]** ⌈If CanNmUserDataEnabled is enabled but no user data bytes are available, the CanNm module shall raise an error during configuration or

then CanNm shall call the function Nm\_TxTimeoutException.⌋ (SRS\_Nm\_00137)

shall stop the NM Message Tx Timeout Timer.⌋ (SRS\_Nm\_00137)

CanSM\_TxTimeoutException.⌋(SRS\_Nm\_00137, SRS\_Nm\_02529)

<span id="page-52-0"></span>**7.13Functional requirements on CanNm API**

FALSE.⌋ (SRS\_Nm\_00153)

compilation time.⌋()

with CanNmMsgTimeoutTime.⌋ (SRS\_Nm\_00137)

evaluated.

53 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

CHANNEL 0x02

PDUID 0x03

POINTER 0x12

CANNM\_E\_NOT\_IN\_BUS\_ SLEEP 0x13

<span id="page-53-0"></span>**7.14Error classification**

may occur in BSW modules.

<span id="page-53-1"></span>**7.14.1 Development Errors**

**[SWS\_CanNm\_00316]**⌈

in Bus Sleep mode

triggered systems

<span id="page-53-2"></span>**7.14.2 Runtime Errors**

**[SWS\_CanNm\_00317]**⌈

⌋()

the respective subsections below.

Section 7.x "Error Handling" of the document "General Specification of Basic Software Modules" [\[1\]](#page-10-7) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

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

54 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

A NM message with PN Shutdown Request Bit was received on a CANNM\_E\_ 0x20

*Type of error Related error code Error* 

Reception of NM PDUs in Bus-Sleep Mode. CANNM\_E\_NET\_

AUTOSAR CP R20-11

*value*

*value*

0x11

START\_IND 0x04

CANNM\_E\_ NETWORK\_ TIMEOUT

SYNC\_ SHUTDOWN\_ REQUEST

channel that is actively coordinated by the ComM PNC Gateway. INVALID\_PN\_

⌋()

<span id="page-54-0"></span>**7.14.3 Transient Faults**

There are no transient faults.

There are no production errors.

<span id="page-54-2"></span>**7.14.5 Extended Production Errors**

There are no extended production errors.

<span id="page-54-3"></span>**7.15Scheduling of the main function**

<span id="page-54-6"></span>**7.16.2 Coordination of coupled networks**

Nm\_SynchronizationPoint is not supported.

<span id="page-54-7"></span>**7.17Summary of CanNm Timing Requirements**

this section does not require any specific way of implementation

<span id="page-54-1"></span>**7.14.4 Production Errors**

<span id="page-54-4"></span>**7.16Application notes**

<span id="page-54-5"></span>**7.16.1 Wakeup notification**

(configuration parameter).⌋()

55 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

This section gives a summary of the CanNm timing requirements. Please note that this chapter is a summary only and does not replace or act as requirement. Moreover

For details refer to the chapter 8.5 "Scheduled functions" in *SWS\_BSWGeneral [\[10\].](#page-10-5)*

Wakeup notification is defined in detail in the ECU State Manager specification.

**[SWS\_CanNm\_00185]** ⌈Support of bus synchronization on demand shall be statically configurable with use of the CanNmBusSynchronizationEnabled switch

**Note:** Since the shutdown of CanNm can be done at any time, the call of the API

*Type of timing Requirements*

Tx confirmation timeout related

Remote sleep indication related

related

NmPdu transmission

Nm timeout related [SWS\\_CanNm\\_00061](#page-30-3) [SWS\\_CanNm\\_00096](#page-23-4) [SWS\\_CanNm\\_00098](#page-24-0)

[SWS\\_CanNm\\_00173](#page-41-3) [SWS\\_CanNm\\_00178](#page-41-4)

[SWS\\_CanNm\\_00175](#page-41-5) [SWS\\_CanNm\\_00180](#page-41-6)

[SWS\\_CanNm\\_00099](#page-24-1) [SWS\\_CanNm\\_00101](#page-24-2) [SWS\\_CanNm\\_00109](#page-26-0) [SWS\\_CanNm\\_00117](#page-26-1) [SWS\\_CanNm\\_00174](#page-41-1) [SWS\\_CanNm\\_00179](#page-41-2) [SWS\\_CanNm\\_00193](#page-25-0) [SWS\\_CanNm\\_00194](#page-26-2) [SWS\\_CanNm\\_00206](#page-24-3)

[SWS\\_CanNm\\_00064](#page-52-1) [SWS\\_CanNm\\_00065](#page-52-2) [SWS\\_CanNm\\_00066](#page-52-3)

[SWS\\_CanNm\\_00005](#page-34-2) [SWS\\_CanNm\\_00032](#page-35-1) [SWS\\_CanNm\\_00040](#page-36-3) [SWS\\_CanNm\\_00051](#page-36-4) [SWS\\_CanNm\\_00061](#page-30-3) [SWS\\_CanNm\\_00069](#page-37-0)

56 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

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

<span id="page-56-0"></span>**7.18UML State chart diagram**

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

**Figure 7-5 CanNm Algorithm**

NM-Timeout Timer has

expired / Start NM-Timeout Timer;

NM-Timeout Timer has expired / Start NM-Timeout Timer;

57 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

AUTOSAR CP R20-11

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

**Note**: The network handle is invalid if it is different from allowed configured values.

**[SWS\_CanNm\_00195]** ⌈When a CanNm service with an invalid PDU ID is called, the called function shall not be executed and it shall return E\_NOT\_OK to the calling function if applicable. If development error detection is enabled (CanNmDevErrorDetect is set to TRUE) the corresponding error

**[SWS\_CanNm\_00244]** ⌈The CanNm module shall reject the execution of a service

AUTOSAR CanNm API consists of services, which are CAN specific and can be called whenever they are required; each service apart from CanNm\_Init refers to one

called with an invalid parameter and shall inform the DET.⌋(SRS\_BSW\_00323)

In this chapter all types included from the following modules are listed:

*Module Header File Imported Type*

Nm NmStack\_types.h Nm\_ModeType

function shall be aborted and E\_NOT\_OK shall be returned, if applicable.⌋()

function shall be aborted and E\_NOT\_OK shall be returned, if applicable.⌋()

CANNM\_E\_INVALID\_CHANNEL shall be reported to DET.⌋()

CANNM\_E\_INVALID\_PDUID shall be reported to DET.⌋()

NM channel only.

<span id="page-57-1"></span>**8.1 Imported Types**

**[SWS\_CanNm\_00245]**⌈

ComStack\_Types

<span id="page-57-0"></span>**8 API specification**

58 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

ComStack\_Types.h NetworkHandleType

ComStack\_Types.h PNCHandleType

ComStack\_Types.h PduIdType

ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

NmStack\_types.h Nm\_StateType

Std\_Types.h Std\_ReturnType

For further details of these types refer to the according specifications [\[5\],](#page-10-10) [\[7\]](#page-10-4) and [\[9\].](#page-10-11)

*Type* --

*Comment* --

*Description* This type shall contain at least all parameters that are post-build able according to

Std\_Types.h Std\_VersionInfoType

Std

⌋()

<span id="page-58-0"></span>**8.2 Type Definitions**

*Kind* Structure

*via* CanNm.h

*Elements*

*Available* 

⌋()

<span id="page-58-1"></span>**8.2.1 CanNm\_ConfigType [SWS\_CanNm\_00447]**⌈

*Name* CanNm\_ConfigType

chapter 10.

implementation specific

59 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

<span id="page-59-0"></span>**8.3 Function Definitions**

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

<span id="page-59-1"></span>**8.3.1 CanNm\_Init**

*Syntax*

⌋()

*Syntax*

**[SWS\_CanNm\_00208]**⌈

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

<span id="page-59-2"></span>**8.3.2 CanNm\_DeInit**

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

60 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

*Return value* None

⌋(SRS\_BSW\_00336)

[SWS\_BSW\_00233].

the Bus Sleep mode.

<span id="page-60-0"></span>**8.3.3 CanNm\_PassiveStartUp**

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

*Available via* CanNm.h

*Description* De-initializes the CanNm module.

[SWS\_BSW\_00152], [SWS\_BSW\_00072], [SWS\_BSW\_00232],

not all CAN networks are in Bus Sleep mode.⌋(SRS\_BSW\_00369)

Std\_ReturnType CanNm\_PassiveStartUp ( NetworkHandleType nmChannelHandle

*Reentrancy* Reentrant (but not for the same NM-Channel)

*(in)* nmChannelHandle Identification of the NM-channel

Caveats: CanNm is initialized correctly.

**Note:** General behavior and constraints on de-initialization functions are specified by

**Caveat:** Caller of the CanNm\_DeInit function has to ensure all CAN networks are in

**[SWS\_CanNm\_00352]** ⌈ If development error detection for the CanNm module is

enabled: The function CanNm\_DeInit shall raise the error CANNM\_E\_NOT\_IN\_BUS\_SLEEP if

61 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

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

<span id="page-61-1"></span>**8.3.5 CanNm\_NetworkRelease**

*Service Name* CanNm\_NetworkRelease

initialized correctly.⌋()

**[SWS\_CanNm\_00214]**⌈

*Sync/Async* Asynchronous

<span id="page-61-0"></span>**8.3.4 CanNm\_NetworkRequest** 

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

62 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

E\_NOT\_OK: Releasing of network has failed

E\_NOT\_OK: Disabling of NM PDU transmission ability has

Std\_ReturnType CanNm\_NetworkRelease ( NetworkHandleType nmChannelHandle

*Description* Release the network, since ECU doesn't have to communicate on the bus.

**[SWS\_CanNm\_00259]** ⌈Caveats of CanNm\_NetworkRelease: The CanNm module is

**[SWS\_CanNm\_00260]** ⌈Configuration of CanNm\_NetworkRelease: Optional (Only

Std\_ReturnType CanNm\_DisableCommunication (

NetworkHandleType nmChannelHandle

*Syntax*

⌋()

)

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* Std\_ReturnType E\_OK: No error

available if CanNmPassiveModeEnabled is not defined)⌋()

*Reentrancy* Reentrant (but not for the same NM-channel)

*Parameters (in)* nmChannelHandle Identification of the NM-channel

<span id="page-62-0"></span>**8.3.6 CanNm\_DisableCommunication**

)

*Sync/Async* Asynchronous

*Service Name* CanNm\_DisableCommunication

*Parameters (in)* nmChannelHandle Identification of the NM-channel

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

*Syntax*

*Parameters* 

*Sync/Async* Asynchronous

63 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

E\_OK: No error

failed

*Description* Disable the NM PDU transmission ability due to a ISO14229 Communication

**[SWS\_CanNm\_00261]** ⌈Caveats of CanNm\_DisableCommunication: The CanNm

**[SWS\_CanNm\_00262]** ⌈Configuration of CanNm\_DisableCommunication: Optional

**[SWS\_CanNm\_00172]** ⌈The service CanNm\_DisableCommunication shall return

Std\_ReturnType CanNm\_EnableCommunication (

E\_OK: No error

*Description* Enable the NM PDU transmission ability due to a ISO14229 Communication

failed

E\_NOT\_OK: Enabling of NM PDU transmission ability has

NetworkHandleType nmChannelHandle

Control (28hex) service

(Only available if CanNmComControlEnabled is set to TRUE)⌋()

E\_NOT\_OK, if the current mode is not Network Mode.⌋()

*Reentrancy* Reentrant (but not for the same NM-channel)

Control (28hex) service

transmission ability is disabled.⌋ (SRS\_Nm\_02512)

*Parameters (in)* nmChannelHandle Identification of the NM-channel

<span id="page-63-0"></span>**8.3.7 CanNm\_EnableCommunication**

)

*Service Name* CanNm\_EnableCommunication

**[SWS\_CanNm\_00216]**⌈

*Service ID [hex]* 0x0d

*(inout)* None

*Parameters (out)* None

*Return value* Std\_ReturnType

*Available via* CanNm.h

*Sync/Async* Asynchronous

*Syntax*

*Parameters* 

⌋()

*Available via* CanNm.h

module is initialized correctly.⌋()

⌋()

64 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**[SWS\_CanNm\_00176]** ⌈The service CanNm\_EnableCommunication shall enable the Network Management PDU transmission ability if the Network Management PDU

**[SWS\_CanNm\_00177]** ⌈The service CanNm\_EnableCommunication shall return

**[SWS\_CanNm\_00295]** ⌈The service CanNm\_EnableCommunication shall return

**[SWS\_CanNm\_00263]** ⌈Caveats of CanNm\_EnableCommunication: The CanNm

**[SWS\_CanNm\_00264]** ⌈Configuration of CanNm\_EnableCommunication: Optional

E\_NOT\_OK if the Network Management PDU transmission ability is enabled.⌋()

E\_NOT\_OK, if the current mode is not Network Mode.⌋()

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

<span id="page-64-0"></span>**8.3.8 CanNm\_SetUserData** 

*Service Name* CanNm\_SetUserData

)

**[SWS\_CanNm\_00217]**⌈

*Service ID [hex]* 0x04

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* CanNm.h

Type

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Syntax*

65 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**[SWS\_CanNm\_00265]** ⌈Caveats of CanNm\_SetUserData: The CanNm module is

**[SWS\_CanNm\_00266]** ⌈Configuration of CanNm\_SetUserData: Optional (Only available if CanNmUserDataEnabled is set to TRUE and CanNmPassiveModeEnabled is

> Std\_ReturnType CanNm\_GetUserData ( NetworkHandleType nmChannelHandle,

Handle Identification of the NM-channel

E\_OK: No error

*Description* Get user data out of the most recently received NM PDU.

available if CanNmUserDataEnabled is set to TRUE).⌋()

*(out)* nmUserDataPtr Pointer where user data out of the most recently received NM PDU shall be copied to

**[SWS\_CanNm\_00267]** ⌈Caveats of CanNm\_GetUserData: The CanNm module is

**[SWS\_CanNm\_00268]** ⌈Configuration of CanNm\_GetUserData: Optional (Only

E\_NOT\_OK: Getting of user data has failed

uint8\* nmUserDataPtr

initialized correctly.⌋()

<span id="page-65-0"></span>**8.3.9 CanNm\_GetUserData** 

*Service Name* CanNm\_GetUserData

)

**[SWS\_CanNm\_00218]**⌈

*Service ID [hex]* 0x05

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* nmChannel

*Return value* Std\_Return-

*Available via* CanNm.h

initialized correctly.⌋()

<span id="page-65-1"></span>**8.3.10 CanNm\_Transmit**

**[SWS\_CanNm\_00331]**⌈

*Service Name* CanNm\_Transmit

Type

*(inout)* None

not defined)⌋()

*Syntax*

*Parameters* 

*Parameters* 

⌋()

66 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

Std\_ReturnType CanNm\_Transmit (

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Data.

TxPduId Identifier of the PDU to be transmitted

**[SWS\_CanNm\_00330]** ⌈If CanNmComUserDataSupport or CanNmGlobalPnSupport is

**[SWS\_CanNm\_00333]** ⌈If CanNmComUserDataSupport is enabled and if CanNm is in RepeatMessage state or NormalOperation state and if CanNm\_Transmit() is called CanNm shall request an additional transmission of the NM PDU with the current user

enabled the CanNm implementation shall provide an API CanNm\_Transmit.⌋()

Std\_ReturnType CanNm\_GetNodeIdentifier ( NetworkHandleType nmChannelHandle,

PduInfoPtr Length of and pointer to the PDU data and pointer to Meta

E\_OK: Transmit request has been accepted.

E\_NOT\_OK: Transmit request has not been accepted.

PduIdType TxPduId,

)

*Service ID [hex]* 0x49

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* CanNm.h

data.⌋ (SRS\_Nm\_02527)

**[SWS\_CanNm\_00219]**⌈

*Syntax*

*Service ID* 

*[hex]* 0x06

*Sync/Async* Synchronous

*Reentrancy* Reentrant

<span id="page-66-0"></span>**8.3.11 CanNm\_GetNodeIdentifier**

)

*Service Name* CanNm\_GetNodeIdentifier

uint8\* nmNodeIdPtr

Type

*Description* Requests transmission of a PDU.

*Parameters (in)*

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Syntax*

67 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

Pointer where node identifier out of the most recently received NM

E\_NOT\_OK: Getting of the node identifier out of the most recently received NM PDU has failed or is not configured for this network

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

nmChannel

nmNodeId

Ptr

Type

*Return value* Std\_Return-

*Available via* CanNm.h

is initialized correctly.⌋()

**[SWS\_CanNm\_00220]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*[hex]* 0x07

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* nmChannel

*Return value* Std\_Return-

Type

*(inout)* None

<span id="page-67-0"></span>**8.3.12 CanNm\_GetLocalNodeIdentifier**

*Service Name* CanNm\_GetLocalNodeIdentifier

)

Handle Identification of the NM-channel

E\_OK: No error

*Description* Get node identifier out of the most recently received NM PDU.

handle.

CanNmNodeIdEnabled is set to TRUE.⌋ (SRS\_Nm\_02506)

uint8\* nmNodeIdPtr

PDU shall be copied to

**[SWS\_CanNm\_00132]** ⌈The service call CanNm\_GetNodeIdentifier shall provide the node identifier out of the most recently received Network Management PDU if

**[SWS\_CanNm\_00269]** ⌈Caveats of CanNm\_GetNodeIdentifier: The CanNm module

Std\_ReturnType CanNm\_GetLocalNodeIdentifier (

NetworkHandleType nmChannelHandle,

Handle Identification of the NM-channel

E\_OK: No error

*(in)*

*(out)*

⌋()

68 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

E\_NOT\_OK: Getting of the node identifier of the local node has

*(out)* nmNodeIdPtr Pointer where node identifier of the local node shall be copied to

failed or is not configured for this network handle.

**[SWS\_CanNm\_00133]** ⌈The service call CanNm\_GetLocalNodeIdentifier shall provide the node identifier configured for the local host node if CanNmNodeIdEnabled is

**[SWS\_CanNm\_00271]** ⌈Caveats of CanNm\_GetLocalNodeIdentifier: The CanNm

Std\_ReturnType CanNm\_RepeatMessageRequest (

NetworkHandleType nmChannelHandle

Handle Identification of the NM-channel

E\_OK: No error

*Description* Set Repeat Message Request Bit for NM PDUs transmitted next on the bus.

E\_NOT\_OK: Setting of Repeat Message Request Bit has failed or

*Description* Get node identifier configured for the local node.

*Available via* CanNm.h

module is initialized correctly.⌋()

)

*Sync/Async* Asynchronous

*Parameters (in)* nmChannel

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* CanNm.h

module is initialized correctly.⌋()

Type

**[SWS\_CanNm\_00221]**⌈

*[hex]* 0x08

<span id="page-68-0"></span>**8.3.13 CanNm\_RepeatMessageRequest**

*Service Name* CanNm\_RepeatMessageRequest

*Reentrancy* Reentrant (but not for the same NM-channel)

set to TRUE.⌋()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

⌋**()**

⌋()

69 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**[SWS\_CanNm\_00273]** ⌈Caveats of CanNm\_RepeatMessageRequest: The CanNm

is not configured for this network handle.

<span id="page-69-0"></span>**8.3.14 CanNm\_GetPduData**

*Service Name* CanNm\_GetPduData

)

Std\_ReturnType CanNm\_GetPduData ( NetworkHandleType nmChannelHandle,

Handle Identification of the NM-channel

E\_OK: No error

*Description* Get the whole PDU data out of the most recently received NM PDU.

configured for this network handle.

**[SWS\_CanNm\_00275]** ⌈Caveats of **CanNm\_GetPduData**: The CanNm module is

**[SWS\_CanNm\_00138]** ⌈The service call CanNm\_GetPduData shall provide whole PDU data (Node ID, Control Bit Vector and User Data) of the most recently received Network Management PDU if CanNmNodeDetectionEnabled or CannNmUserDataEnabled

E\_NOT\_OK: Getting of NM PDU Data has failed or is not

*(out)* nmPduDataPtr Pointer where NM PDU shall be copied to

uint8\* nmPduDataPtr

**[SWS\_CanNm\_00222]**⌈

*Service ID [hex]* 0x0a

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* nmChannel

*Return value* Std\_Return-

*Available via* CanNm.h

initialized correctly.⌋()

<span id="page-69-1"></span>**8.3.15 CanNm\_GetState** 

**[SWS\_CanNm\_00223]**⌈

*Service ID [hex]* 0x0b

*Syntax*

*Service Name* CanNm\_GetState

)

Type

or CanNmNodeIdEnabled is set to TRUE.⌋()

*(inout)* None

*Syntax*

*Parameters* 

*Parameters* 

⌋()

70 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

Std\_ReturnType CanNm\_GetState ( NetworkHandleType nmChannelHandle,

 Nm\_StateType\* nmStatePtr, Nm\_ModeType\* nmModePtr

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* nmChannel

*Return value* Std\_ReturnType E\_OK: No error

*(inout)* None

*Available via* CanNm.h

initialized correctly.⌋()

**[SWS\_CanNm\_00224]**⌈

*Service ID [hex]* 0xf1

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* CanNm.h

<span id="page-70-0"></span>**8.3.16 CanNm\_GetVersionInfo**

*Service Name* CanNm\_GetVersionInfo

)

*Parameters* 

*Parameters (out)*

⌋()

*Syntax*

⌋()

Handle Identification of the NM-channel

copied to

copied to

**[SWS\_CanNm\_00277]** ⌈Caveats of CanNm\_GetState: The CanNm module is

*Description* Returns the state and the mode of the network management.

void CanNm\_GetVersionInfo (

*Description* This service returns the version information of this module.

Std\_VersionInfoType\* versioninfo

nmStatePtr Pointer where state of the network management shall be

nmModePtr Pointer where the mode of the network management shall be

E\_NOT\_OK: Getting of NM state has failed

71 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

*Parameters (out)* versioninfo Pointer to where to store the version information of this module

E\_NOT\_OK: Requesting of bus synchronization has failed

<span id="page-71-0"></span>**8.3.17 CanNm\_RequestBusSynchronization**

)

*Service Name* CanNm\_RequestBusSynchronization

*Return value* Std\_ReturnType E\_OK: No error

*Description* Request bus synchronization.

CanNm module is initialized correctly.⌋()

Std\_ReturnType CanNm\_RequestBusSynchronization (

NetworkHandleType nmChannelHandle

*Parameters (in)* nmChannelHandle Identification of the NM-channel

CanNmPassiveModeEnabled is not defined.⌋(SRS\_Nm\_02516)

**[SWS\_CanNm\_00226]**⌈

*Service ID [hex]* 0xc0

*Parameters (inout)* None

*Parameters (out)* None

*Available via* CanNm.h

defined.⌋(SRS\_Nm\_02516)

and shall return E\_NOT\_OK.⌋()

**[SWS\_CanNm\_00227]**⌈

<span id="page-71-1"></span>**8.3.18 CanNm\_CheckRemoteSleepIndication** 

⌋(SRS\_Nm\_02516)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

72 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**[SWS\_CanNm\_00279]** ⌈Caveats of CanNm\_RequestBusSynchronization: The

**[SWS\_CanNm\_00280]** ⌈Configuration of CanNm\_RequestBusSynchronization: Optional (Only available if CanNmBusSynchronizationEnabled is set to TRUE) and

**[SWS\_CanNm\_00130]** ⌈The service call CanNm\_RequestBusSynchronization shall trigger transmission of a single Network Management PDU if CanNmPassiveModeEnabled (configuration parameter) is not

**Rationale**: This service is typically used for supporting the NM gateway extensions.

**[SWS\_CanNm\_00187]** ⌈If CanNm\_RequestBusSynchronization is called in Bus-Sleep Mode and Prepare Bus-Sleep Mode the CanNm module shall not execute the service

Pointer where check result of remote sleep indication shall

E\_NOT\_OK: Checking of remote sleep indication bits has

Std\_ReturnType CanNm\_CheckRemoteSleepIndication (

NetworkHandleType nmChannelHandle,

be copied to

failed

E\_OK: No error

**[SWS\_CanNm\_00153]** ⌈Service call CanNm\_CheckRemoteSleepIndication shall provide the information about current status of Remote Sleep Indication (i.e. already

**[SWS\_CanNm\_00281]** ⌈Caveats of CanNm\_CheckRemoteSleepIndication: The

**[SWS\_CanNm\_00282]** ⌈Configuration of CanNm\_CheckRemoteSleepIndication:

Optional (Only available if CanNmRemoteSleepIndEnabled is set to TRUE).⌋()

boolean nmSleepReadyBit

boolean\* nmRemoteSleepIndPtr

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Description* Check if remote sleep indication takes place or not.

detected or not).⌋(SRS\_Nm\_00052, SRS\_Nm\_02509)

*Service Name* CanNm\_CheckRemoteSleepIndication

)

*Service ID [hex]* 0xd0

*(inout)* None

*Sync/Async* Synchronous

*Parameters (out)* nmRemoteSleep

*Return value* Std\_ReturnType

*Available via* CanNm.h

IndPtr

CanNm module is initialized correctly.⌋()

<span id="page-72-0"></span>**8.3.19 CanNm\_SetSleepReadyBit**

*Service Name* CanNm\_SetSleepReadyBit

)

**[SWS\_CanNm\_00338]**⌈

*Service ID [hex]* 0x17

*Sync/Async* Synchronous

*Syntax*

*Reentrancy* Reentrant

*Syntax*

*Parameters* 

⌋()

73 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

Std\_ReturnType CanNm\_SetSleepReadyBit ( NetworkHandleType nmChannelHandle,

E\_NOT\_OK: Writing of remote sleep indication bit has

*Reentrancy* Reentrant (but not for the same NM-channel)

Handle Identification of the NM-channel

nmSleepReadyBit Value written to ReadySleep Bit in CBV

E\_OK: No error

**[SWS\_CanNm\_00339]** ⌈Caveats of CanNm\_SetSleepReadyBit: The CanNm module

**[SWS\_CanNm\_00340]** ⌈Configuration of CanNm\_SetSleepReadyBit: Optional (Only

Std\_ReturnType CanNm\_PnLearningRequest ( NetworkHandleType nmChannelHandle

Handle Identification of the NM-channel

available if CanNmCoordinatorSyncSupport is set to TRUE).⌋()

failed

*Description* Set the NM Coordinator Sleep Ready bit in the Control Bit Vector

nmChannel

*Parameters (in)*

*Parameters* 

⌋()

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*(in)*

*[hex]* 0xf2

*(inout)* None

*Parameters (out)* None

*Return value* Std\_ReturnType

*Available via* CanNm.h

is initialized correctly.⌋()

<span id="page-73-0"></span>**8.3.20 CanNm\_PnLearningRequest**

*Name* CanNm\_PnLearningRequest (draft)

*Reentrancy* Reentrant (but not for the same NM-channel)

**[SWS\_CanNm\_91004]**{DRAFT} ⌈

)

*Sync/Async* Asynchronous

nmChannel

*Return value* Std\_ReturnType E\_OK: No error

74 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

E\_NOT\_OK: PN Learning Requesthas failed or is not

configured for this network handle.

Set Repeat Message Request Bit and Partial Network Learning Bit for NM messages transmitted next on the bus. This will force all nodes to enter the PNC Learning Phase. This is needed for the optional Dynamic PNC-to-channel-mapping

**[SWS\_CanNm\_00384] DRAFT** ⌈If the function CanNm\_PnLearningRequest is called in Prepare Bus-Sleep Mode or Bus Sleep Mode no functionality shall be executed and

Std\_ReturnType CanNm\_RequestSynchronizedPncShutdown (

pncId Identifier of the PNC which is requested for a synchronized

shutdown across the PN topology

E\_OK:Request has been accepted.

E\_NOT\_OK: Request has not been accepted.

Requests transmission of a NM-PDU with PNSR bit set to 1 (PN shutdown

Identifier of the NM-Channel where the given PNC (pncId) is

*Reentrancy* Reentrant for different nmChannelHandle. Non reentrant for the same nmChannel

*Description*

⌋()

*Syntax*

*Available via* CanNm.h

feature.

E\_NOT\_OK shall be returned.⌋()

**[SWS\_CanNm\_91003]**{DRAFT} ⌈

)

Handle.

nmChannel Handle

*Service ID [hex]* 0xf3

*Parameters (in)*

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* CanNm.h

⌋(SRS\_Nm\_02545)

Type

message)

**Tags:**atp.Status=draft

*Sync/Async* Synchronous

**Tags:**atp.Status=draft

<span id="page-74-0"></span>**8.3.21 CanNm\_RequestSynchronizedPncShutdown**

*Service Name* CanNm\_RequestSynchronizedPncShutdown (draft)

PNCHandleType pncId

NetworkHandleType nmChannelHandle,

assigned to.

75 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**[SWS\_CanNm\_00467] DRAFT** ⌈If CanNmSynchronizedPncShutdownEnabled is

set to TRUE the CanNm implementation shall provide the API

void CanNm\_TxConfirmation (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU failed.

PDU, or the failure to transmit a PDU.

**[SWS\_CanNm\_00283]** ⌈Caveats of CanNm\_TxConfirmation:

The CanNm module is initialized correctly.⌋()

TxPduId ID of the PDU that has been transmitted.

*Description* The lower layer communication interface module confirms the transmission of a

 The call context is either on interrupt level (interrupt mode) or on task level (polling mode). This callback service is re-entrant for multiple CAN controller

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

 PduIdType TxPduId, Std\_ReturnType result

<span id="page-75-0"></span>**8.4 Call-back Notifications**

<span id="page-75-1"></span>**8.4.1 CanNm\_TxConfirmation**

*Service Name* CanNm\_TxConfirmation

)

**[SWS\_CanNm\_00228]**⌈

*Service ID [hex]* 0x40

*(inout)* None

*(out)* None

*Return value* None

*Available via* CanNm.h

usage.

FALSE).⌋ (SRS\_Nm\_02510)

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Syntax*

CanNm\_RequestSynchronizedPncShutdown.⌋ (SRS\_Nm\_002543)

76 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**[SWS\_CanNm\_00284]** ⌈Configuration of CanNm\_TxConfirmation: Optional (Only available if CanNmPassiveModeEnabled and CanNmImmediateTxConfEnabled are set to

<span id="page-76-0"></span>**8.4.2 CanNm\_RxIndication**

*Service Name* CanNm\_RxIndication

)

RxPdu

Pdu InfoPtr

void CanNm\_RxIndication ( PduIdType RxPduId,

Id ID of the received PDU.

**[SWS\_CanNm\_00285]** ⌈Caveats of CanNm\_RxIndication:

The CanNm module is initialized correctly.⌋()

multiple CAN controller usage.

<span id="page-76-1"></span>**8.4.3 CanNm\_ConfirmPnAvailability**

**[SWS\_CanNm\_00344]**⌈

PDU.

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Contains the length (SduLength) of the received PDU, a pointer to a buffer (SduDataPtr) containing the PDU, and the MetaData related to this

**[SWS\_CanNm\_00231]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

of the CAN Driver.

*Available via* CanNm.h

*(in)*

⌋()

*[hex]* 0x42

*Sync/Async* Synchronous

77 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

*Description* Indication of a received PDU from a lower layer communication interface module.

**Note**: The callback function CanNm\_RxIndication called by the CAN Interface and implemented by the CanNm module. It is called in case of a receive indication event

 Until this service returns the CAN Interface will not access canSduPtr. The canSduPtr is only valid and can be used by upper layers until the indication returns. CAN Interface guarantees that the number of configured bytes for this canNmRxPduId is valid. The call context is either on interrupt level (interrupt mode) or on task level (polling mode). This callback service is re-entrant for

*Service Name* CanNm\_ConfirmPnAvailability

*Reentrancy* Reentrant (but not for the same NM-channel)

(Only available if CanNmGlobalPnSupport is set to TRUE).⌋()

 PduIdType TxPduId, PduInfoType\* PduInfoPtr

)

void CanNm\_ConfirmPnAvailability ( NetworkHandleType nmChannelHandle

*(in)* nmChannelHandle Identification of the NM-channel

*Description* Enables the PN filter functionality on the indicated NM channel. Availability: The API is only available if CanNmGlobalPnSupport is TRUE.

**[SWS\_CanNm\_00345]** ⌈Caveats of CanNm\_ConfirmPnAvailability: The CanNm

**[SWS\_CanNm\_00346]** ⌈Configuration of CanNm\_ConfirmPnAvailability: Optional

Std\_ReturnType CanNm\_TriggerTransmit (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*(in)* TxPduId ID of the SDU that is requested to be transmitted.

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

⌋()

*[hex]* 0x16

*(inout)* None

*(out)* None

*Return value* None

*Available via* CanNm.h

module is initialized correctly.⌋()

<span id="page-77-0"></span>**8.4.4 CanNm\_TriggerTransmit**

*Name* CanNm\_TriggerTransmit

)

*Sync/Async* Synchronous

**[SWS\_CanNm\_91001]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*[hex]* 0x41

*Sync/Async* Synchronous

78 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

Contains a pointer to a buffer (SduDataPtr) to where the SDU data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU data in SduLength.

E\_OK: SDU has been copied and SduLength indicates the number of

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid data.

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_

**[SWS\_CanNm\_00350]** ⌈If CanNmComUserDataSupport is enabled CanNm shall collect

PduR\_CanNmTriggerTransmit and combine the user data with the further NM bytes

**[SWS\_CanNm\_00351]** ⌈The function CanNm\_TriggerTransmit shall copy the NM

PDU data of the according NM PDU requested by TxPduId⌋(SRS\_Nm\_02503)

**Note:** The function CanNm\_TriggerTransmit might be called by the CanIf in an

**[SWS\_CanNm\_00469] DRAFT** ⌈If CanNmSynchronizedPncShutdownEnabled is set to TRUE and requests for synchronized PNC shutdown are pending, then the CanNm module shall set for this message additionally the following data beneath the normal

- Overwrite the PN information in the user data (after NM User Data has been

correspond to PNC IDs stored as pending request for a synchronized PNC

fetched, if CanNmComUserDataSupport is enabled) by setting bits that

**Note:** The CanNm modul has to aggregate all PNCs which were indicated for a

bitindex within the PN Info range of PN bit shall be determined as follows:

*Parameters* 

*Parameters* 

*Return value*

*Description*

⌋()

*Available via* CanNm.h

interrupt context.

⌋ (SRS\_Nm\_02545)

byteIndex = (PncId div 8)

*(inout)* PduInfoPtr

Std\_- Return-Type

copied bytes.

NOT\_OK without changing PduInfoPtr.

the NM User Data from the referenced NM I-PDU by calling

within the call of CanNm\_TriggerTransmit.⌋(SRS\_Nm\_02503)

data within the call of CanNm\_TriggerTransmit: - Set the PNSR bit in the CBV to 1

shutdown to 1 and all other bits to 0."

*(out)* None

79 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

synchronized PNC shutdown and transfer the pncId's to a byte array (PN Info range). Each bit (PN bit) of the PN Info range represent a particular PNC. The byteIndex and

bitIndex = (PncId mod 8)

<span id="page-79-0"></span>**8.5 Scheduled Functions**

<span id="page-79-1"></span>**8.5.1 CanNm\_MainFunction**

*Service Name* CanNm\_MainFunction

 void )

document.

*Available via* SchM\_CanNm.h

<span id="page-79-2"></span>**8.6 Expected Interfaces**

<span id="page-79-3"></span>**8.6.1 Mandatory Interfaces**

**[SWS\_CanNm\_00324]**⌈

*API Function Header* 

the module.

Det\_Report-

Nm\_BusSleep-

Nm\_Network-

Nm\_Network-

StartIndication Nm.h

void CanNm\_MainFunction (

*Description* Main function of the CanNm which processes the algorithm describes in that

Note that as requirement SWS\_BSW\_00037 specifies, CanNm\_MainFunction will

This chapter defines all interfaces which are required to fulfill the core functionality of

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then

Mode Nm.h Notification that the network management has entered Network Mode.

Notification that a NM-message has been received in the Bus-Sleep Mode, what indicates that some nodes in the network have already

Mode Nm.h Notification that the network management has entered Bus-Sleep

this callout shall be called.

entered the Network Mode.

return without executing any functionality if the module is not initialized.

In this chapter all interfaces required from other modules are listed.

*File Description*

Mode.

**[SWS\_CanNm\_00234]**⌈

*[hex]* 0x13

*Syntax*

⌋()

*Service ID* 

80 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

BusSleepMode Nm.h Notification that the network management has entered Prepare Bus-

This chapter defines all interfaces which are required to fulfill an optional functionality

Indication Nm.h This function is called by a <Bus>Nm to indicate reception of a CWU

the Control Bit Vector is set back to 0.

ToSleepIndication Nm.h Sets an indication, when the NM Coordinator Sleep Ready bit in the

This function shall notify the CanSM module, that the CanNm has detected for the affected partial CAN network a tx timeout exception, which shall be recovered within the respective network state machine

Nm.h Cancels an indication, when the NM Coordinator Sleep Ready bit in

Notification that the network management has received a PN

shutdown message on a particular NM-channel. This is used to grant a nearly synchronized PNC shutdown across the entire PN topology.

Notification that the network management has detected that not all other nodes on the network are longer ready to enter Bus-Sleep

Service to indicate that an NM message with set Repeat Message Re- quest Bit has been received. This is needed for node detection

nodes on the network are ready to enter Bus-Sleep Mode.

and the Dynamic PNC-to-channel-mapping feature.

Nm.h Notification that the state of the lower layer <BusNm> has changed.

Sleep Mode.

*File Description*

CanIf\_Transmit CanIf.h Requests transmission of a PDU.

Det\_ReportError Det.h Service to report development errors.

request.

of the CanSM module.

Control Bit Vector is set

**Tags:**atp.Status=draft

Indication Nm.h Notification that a NM message has been received.

Mode.

CanSM\_ CanIf.h

Nm.h

Nm.h

Nm.h

Nm\_Prepare-

of the module.

CanSM\_Tx-TimeoutException

Nm\_CarWakeUp-

Nm\_CoordReady-

Nm\_CoordReady-

Nm\_Forward-Synchronized-PncShutdown

Nm\_PduRx-

Nm\_Remote-Sleep-Cancellation

Nm\_Remote-

Nm\_Repeat-Message-Indication

Nm\_State-Change-Notification

ToSleep-Cancellation

<span id="page-80-0"></span>**8.6.2 Optional Interfaces**

**[SWS\_CanNm\_00325]**⌈

*API Function Header* 

⌋()

81 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

Nm\_TxTimeout- Nm.h Service to indicate that an attempt to send an NM message failed.

SleepIndication Nm.h Notification that the network management has detected that all other

Indication of a received PDU from a lower layer communication

The lower layer communication interface module confirms the transmission of a PDU, or the failure to transmit a PDU.

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by PduInfo Ptr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK

Exception

Indication

PduR\_CanNmRx-

PduR\_CanNm-TriggerTransmit

PduR\_CanNmTx-Confirmation

⌋()

PduR\_ Can Nm.h

PduR\_ Can Nm.h

PduR\_ Can Nm.h

CanNm does not provide any configurable interfaces.

CanNm does not provide any job end notifications.

CanNm does not provide any service interfaces.

<span id="page-81-0"></span>**8.6.3 Configurable interfaces**

<span id="page-81-1"></span>**8.6.4 Job End Notification**

<span id="page-81-2"></span>**8.7 Service Interfaces**

interface module.

without changing PduInfoPtr.

82 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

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

<span id="page-82-0"></span>**9 Sequence diagrams**

<span id="page-82-1"></span>**9.1 CanNm Transmission**

loop Repeated for every Transmission

Status: Proposed (CanNm 1.8.0), changes due

<span id="page-82-2"></span>**9.2 CanNm Reception**

opt CANNM\_BUS\_LOAD\_REDUCTION\_ENABLED = ON

to CAN NM merge by UH9 Comments:

> «module» CanNm

loop Repeated for every Reception

Status: Proposed (CanNm 1.8.0), changes due

to CAN NM merge by UH9

Comments:

«module» CanNm

83 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

AUTOSAR CP R20-11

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

Silent Communication

No Communication

«module» FrNm

Network Mode Normal Operation

Network Mode Ready Sleep

Bus Sleep Mode

Last repetition cycle finished()

Repetition cycle boundary()

Repetition cycle boundary()

CanNm\_NetworkRelease(Std\_ReturnType,

CanNm\_RequestBusSynchronization(Std\_ReturnType,

CanSM\_RequestComMode(Std\_ReturnType, NetworkHandleType, ComM\_ModeType)

CanSM\_RequestComMode(Std\_ReturnType, NetworkHandleType, ComM\_ModeType)

FrSM\_RequestComMode(ComM\_ModeType,

NetworkHandleType)

Shutdown timer expires

Nm\_BusSleepMode(NetworkHandleType)

NetworkHandleType)

()

NetworkHandleType)

<span id="page-83-0"></span>**9.3 Nm Coordination**

«module» Nm

Shutdown timer expires

Start shutdown timers()

FrNm\_RequestBusSynchronization(Std\_ReturnType,

Nm\_RemoteSleepIndication (NetworkHandleType)

FrNm\_NetworkRelease(Std\_ReturnType,

()

Nm\_SynchronizationPoint (NetworkHandleType)

Nm\_RemoteSleepIndication (NetworkHandleType)

NetworkHandleType)

NetworkHandleType)

«module» ComM

The NM Coordinator ECU "ready to sleep" but cluster to be coordinated is not. Thus NM must not "release bus communication" yet.

NetworkHandleType)

Nm\_NetworkRelease(Std\_ReturnType,

par synchronous NM shutdown

[FlexRay]

[CAN]

ComM\_Nm\_BusSleepMode (NetworkHandleType)

ComM\_Nm\_BusSleepMode (NetworkHandleType)

(NetworkHandleType)

ComM\_Nm\_PrepareBusSleepMode

84 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

Nm\_BusSleepMode(NetworkHandleType)

Nm\_PrepareBusSleepMode(NetworkHandleType)

AUTOSAR CP R20-11

«module» FrSm

«module» CanSM

<span id="page-84-0"></span>**10 Configuration specification**

<span id="page-84-1"></span>**10.1 How to read this chapter**

*SWS\_BSWGeneral [\[10\].](#page-10-5)*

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

*Configuration* [\[6\].](#page-10-12) This document describes the AUTOSAR configuration methodology and the AUTOSAR configuration meta model in detail.

meanings of the parameters are described in the chapters [7](#page-22-0) and [7.17.](#page-54-7)

<span id="page-84-2"></span>**10.2 Containers and configuration parameters**

affect the respective channels of the CanNm.

<span id="page-84-3"></span>**10.2.1 CanNm Global Configuration Overview**

**Figure 10-1 CanNm top level configuration overview**

Chapter 10.3 specifies published information of the module CanNm.

85 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

CanNmGlobalConfig:

+container EcucParamConfContainerDef +subContainer

AUTOSAR CP R20-11

CanNmChannelConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

CanNmDevErrorDetect: EcucBooleanParamDef

CanNmVersionInfoApi: EcucBooleanParamDef

CanNmUserDataEnabled: EcucBooleanParamDef

CanNmRemoteSleepIndEnabled: EcucBooleanParamDef

CanNmBusSynchronizationEnabled: EcucBooleanParamDef

> CanNmGlobalPnSupport: EcucBooleanParamDef

defaultValue = false

CanNmBusLoadReductionEnabled: EcucBooleanParamDef

CanNmPassiveModeEnabled: EcucBooleanParamDef

CanNmPduRxIndicationEnabled: EcucBooleanParamDef

CanNmStateChangeIndEnabled: EcucBooleanParamDef

CanNmComControlEnabled: EcucBooleanParamDef

CanNmImmediateRestartEnabled: EcucBooleanParamDef

CanNmImmediateTxconfEnabled: EcucBooleanParamDef

CanNmComUserDataSupport: EcucBooleanParamDef

CanNmChannelConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

CanNmMainFunctionPeriod: EcucFloatParamDef max = INF min = 0

+parameter

+parameter

**Figure 10-2 Parameters of CanNm global configuration**

+subContainer

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

CanNmCoordinatorSyncSupport: EcucBooleanParamDef

+parameter

+parameter

CanNmDynamicPncToChannelMappingSupport: EcucBooleanParamDef

CanNmPnSyncShutdownErrorReactionEnabled: EcucBooleanParamDef

defaultValue = false

defaultValue = false

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

CanNmGlobalConfig: EcucParamConfContainerDef

86 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

This container contains the global configuration parameter of the CanNm. The parameters and the parameters of the sub

CanNm\_ConfigType (for parameters where it is possible)

containers shall be mapped to the C data type

This container contains the global configuration parameter of the CanNm. The parameters and the parameters of the sub containers shall be mapped

to the C data type CanNm\_ConfigType (for parameters where it is

possible) which is passed to the CanNm\_Init function.

dependency: CanNmBusLoadReductionEnabled = false if

CanNmPassiveModeEnabled == true or CanNmGlobalPnSupport == true

dependency: calculationFormula = If (CanNmPassiveModeEnabled ==

which is passed to the CanNm\_Init function.

<span id="page-86-0"></span>**10.2.2 CanNm**

*Included Containers* 

*Description* 

*Module Name CanNm*

CanNmGlobalConfig 1

<span id="page-86-1"></span>**10.2.3 CanNmGlobalConfig**

*Parent Container* CanNm

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CanNm\_00001 :**  *Container Name* CanNmGlobalConfig

*SWS Item* **ECUC\_CanNm\_00040 :** 

*Parent Container* CanNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanNm\_00006 :** 

*Parent Container* CanNmGlobalConfig

*Type* EcucBooleanParamDef

*Name* CanNmBusSynchronizationEnabled

*Name* CanNmBusLoadReductionEnabled

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Pre-processor switch for enabling busload reduction support.

*Link time* -- *Post-build time* --

*Post-Build Variant Support* true

*SWS Item* **ECUC\_CanNm\_00087 :** 

*Container Name Multiplicity Scope / Dependency* 

*Module Description* Configuration Parameters for the Can Nm module.

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

87 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

*Description* Pre-processor switch for enabling bus synchronization support. This feature is required for gateway nodes only.

> *Link time* -- *Post-build time* --

False) then Equal(NmBusSynchronizationEnabled) else Equal(False)

dependency: If (CanNmPassiveModeEnabled == False) then

dependency: If CanNmPassiveModeEnabled == True then

dependency: CanNmCoordinatorSyncSupport has to be set to FALSE if

Equal(NmComControlEnabled) else Equal(False)

*Description* Pre-processor switch for enabling the Communication Control support.

*Link time* -- *Post-build time* --

*Description* Preprocessor switch for enabling the Tx path of Com User Data.

*Link time* -- *Post-build time* --

*Description* Enables/disables the coordinator synchronization support.

*Link time* -- *Post-build time* --

CanNmComUserDataSupport = False

Use case: Setting of NMUserData via SWC.

*SWS Item* **ECUC\_CanNm\_00013 :**  *Name* CanNmComControlEnabled

*Parent Container* CanNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanNm\_00044 :**  *Name* CanNmComUserDataSupport

*Parent Container* CanNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanNm\_00080 :** 

*Parent Container* CanNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanNm\_00002 :**  *Name* CanNmDevErrorDetect *Parent Container* CanNmGlobalConfig

*Name* CanNmCoordinatorSyncSupport

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: ECU

88 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

 true: detection and notification is enabled. false: detection and notification is disabled.

*Description* Switches the development error detection and notification on or off.

CanNmPassiveModeEnabled is set to TRUE.

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: ECU

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanNm\_00094 :** 

*Parent Container* CanNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanNm\_00086 :**  *Name* CanNmGlobalPnSupport *Parent Container* CanNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanNm\_00009 :** 

*Parent Container* CanNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanNm\_00041 :** 

*Name* CanNmImmediateRestartEnabled

*Value Configuration Class Pre-compile time* X All Variants

*Name* CanNmDynamicPncToChannelMappingSupport

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Pre-processor switch for enabling partial networking support globally.

*Description* Pre-processor switch for enabling the immediate transmission of a NM

PDU upon bus-communication request in Prepare-Bus-Sleep mode.

dependency: Must not be defined if CanNmPassiveModeEnabled==true

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

handling.

**Tags:**

*Link time* -- *Post-build time* --

*Description* Precompile time switch to enable the dynamic PNC-to-channel-mapping

False: Dynamic PNC-to-channel-mapping is disabled True: Dynamic PNC-to-channel-mapping is enabled

89 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

dependency: CanNmImmediateTxconfEnabled shall not be enabled if

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Name* CanNmImmediateTxconfEnabled

*Description* Enable/disable the immediate tx confirmation.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Call cycle in seconds of CanNm\_MainFunction.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Pre-processor switch for enabling support of the Passive Mode.

*Link time* -- *Post-build time* --

*Description* Pre-processor switch for enabling the PDU Rx Indication.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

CanNmPasiveModeEnabled is enabled.

*Parent Container* CanNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanNm\_00032 :**  *Name* CanNmMainFunctionPeriod *Parent Container* CanNmGlobalConfig

*Type* EcucFloatParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_CanNm\_00010 :**  *Name* CanNmPassiveModeEnabled

*Parent Container* CanNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanNm\_00011 :** 

*Parent Container* CanNmGlobalConfig

*Type* EcucBooleanParamDef

*Name* CanNmPduRxIndicationEnabled

*Scope / Dependency* scope: ECU

90 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

dependency: calculationFormula = Equal(NmPduRxIndicationEnabled)

*SWS Item* **ECUC\_CanNm\_00070 :**  *Name* CanNmPnEiraCalcEnabled *Parent Container* CanNmGlobalConfig

*Type* EcucBooleanParamDef

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 1

*SWS Item* **ECUC\_CanNm\_00096 :** 

**Tags:**

*Parent Container* CanNmGlobalConfig

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_CanNm\_00059 :**  *Name* CanNmPnResetTime *Parent Container* CanNmGlobalConfig

*Type* EcucFloatParamDef *Range* [0.001 .. 65.535]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Description* Specifies if CanNm calculates the PN request information for internal an

*Pre-compile time* X All Variants

*Description* Specifies the runtime of the reset timer in seconds. This reset time is valid

dependency: only valid if CanNmGlobalPnSupport == true

*Pre-compile time* X VARIANT-PRE-COMPILE

dependency: only valid if CanNmGlobalPnSupport == true.

received a PN shutdown message on a NM-channel which refer to a ComM channel that is actively coordinated by a PNC gateway.

CanNmPnResetTime > CanNmMsgCycleTime CanNmPnResetTime < CanNmTimeoutTime

for the reset of PN requests in the EIRA and in the ERA. The value shall be the same for every channel. Thus it is a global config parameter.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Name* CanNmPnSyncShutdownErrorReactionEnabled

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

external requests. (EIRA) true: PN request are calculated false: PN request are not calculated

91 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

*Description* Pre-processor switch for enabling reaction, if a top-level PNC coordinator

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanNm\_00055 :** 

*Parent Container* CanNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanNm\_00012 :** 

*Parent Container* CanNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanNm\_00004 :**  *Name* CanNmUserDataEnabled *Parent Container* CanNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanNm\_00003 :** 

*Name* CanNmStateChangeIndEnabled

*Name* CanNmRemoteSleepIndEnabled

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Pre-processor switch for enabling user data support.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

channel.

*Link time* -- *Post-build time* --

*Description* Pre-processor switch for enabling remote sleep indication support. This feature is required for gateway nodes only.

*Description* Pre-processor switch for enabling the CAN NM state change notification.

dependency: This parameter shall only be set to TRUE if

CanNmSynchronizedPncShutdownEnabled is set to TRUE on at least one

dependency: calculationFormula = If (CanNmPassiveModeEnabled == False) then Equal(NmRemoteSleepIndEnabled) else Equal(False)

dependency: calculationFormula = Equal(NmStateChangeIdEnabled)

dependency: calculationFormula = Equal(NmUserDataEnabled)

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

92 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

*Name* CanNmVersionInfoApi *Parent Container* CanNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanNm\_00072 :**  *Name* CanNmPnEiraRxNSduRef *Parent Container* CanNmGlobalConfig

*Type* Reference to [ Pdu ]

*Description* Reference to a Pdu in the COM-Stack.

*Container Name Multiplicity Scope / Dependency* 

<span id="page-92-0"></span>**10.2.4 CanNm Channel Configuration Overview**

CanNmPnInfo 0..1 PN information configuration

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

*Class* 

*Scope / Dependency* scope: ECU

*Description* Pre-processor switch for enabling version info API support.

*Link time* -- *Post-build time* --

aggregation over all Can Channels.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

CanNmChannelConfig 1..\* This container contains the channel specific configuration

**[SWS\_CanNm\_00202]** ⌈The container CanNmChannelConfig specifies configuration

parameter that shall be located in a data structure of type **CanNm\_ConfigType**.⌋()

**[SWS\_CanNm\_00203]** ⌈Runtime configurable parameters listed below shall be

configurable for each network management cluster separately.⌋()

parameter of the CanNm.

Only one SduRef is required for CanNm because the EIRA is the

*Pre-compile time* X VARIANT-PRE-COMPILE

dependency: only valid if CanNmPnEiraCalcEnabled == true

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X All Variants

93 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

CanNmChannelConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

> CanNmMsgCycleTime: EcucFloatParamDef max = 65.535 min = 0.001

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

CanNmRemoteSleepIndTime: EcucFloatParamDef min = 0.001 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

CanNmBusLoadReductionActive: EcucBooleanParamDef

CanNmTimeoutTime: EcucFloatParamDef max = 65.535 min = 0.002

CanNmWaitBusSleepTime: EcucFloatParamDef min = 0.001 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1 CanNmRepeatMessageTime: EcucFloatParamDef max = 65.535 min = 0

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

CanNmTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CanNmRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> CanNmNodeDetectionEnabled: EcucBooleanParamDef CanNmRepeatMsgIndEnabled: EcucBooleanParamDef

CanNmComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

CanNmDynamicPncToChannelMappingEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

CanNmNodeIdEnabled: EcucBooleanParamDef

+parameter

+reference

+parameter

+parameter

+parameter

+subContainer

+subContainer

94 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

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

CanNmCarWakeUpBytePosition: EcucIntegerParamDef min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1 CanNmCarWakeUpFilterEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1 CanNmCarWakeUpFilterNodeId: EcucIntegerParamDef max = 255 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+literal

+literal

+literal +literal

+literal

+literal

+parameter

+parameter

CANNM\_PDU\_BYTE\_0: EcucEnumerationLiteralDef CANNM\_PDU\_BYTE\_1: EcucEnumerationLiteralDef

CanNmTxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

EcucFloatParamDef min = 0.0010 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

CanNmRxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

> CanNmStayInPbsEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

CanNmSynchronizedPncShutdownEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10-3 CanNm Channel Configuration Overview**

CanNm.

*Description* This container contains the channel specific configuration parameter of the

*Link time* -- *Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Enables/Disables the handling of the Active Wakeup Bit in the CanNm

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: This parameter is only valid if CanNmPassiveModeEnabled

false: Only NM PDUs with a PNI bit = true and containing a PN request for

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

true: Every NM PDU triggers the standard RX indication handling

*Pre-compile time* X VARIANT-PRE-COMPILE

this ECU triggers the standard RX indication handling

*Pre-compile time* X VARIANT-PRE-COMPILE, VARIANT-

*SWS Item* **ECUC\_CanNm\_00017 :**  *Container Name* CanNmChannelConfig *Parent Container* CanNmGlobalConfig

*SWS Item* **ECUC\_CanNm\_00084 :** 

*Parent Container* CanNmChannelConfig

*Type* EcucBooleanParamDef

*Name* CanNmActiveWakeupBitEnabled

module.

is False.

*Name* CanNmAllNmMessagesKeepAwake

*Description* Specifies if CanNm drops irrelevant NM PDUs.

*SWS Item* **ECUC\_CanNm\_00068 :** 

*Parent Container* CanNmChannelConfig

*Type* EcucBooleanParamDef

<span id="page-94-0"></span>**10.2.5 CanNmChannelConfig**

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

95 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

*Post-build time* --

AUTOSAR CP R20-11

LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: only valid if CanNmPnEiraCalcEnabled == true or

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

CanNmPnEraCalcEnabled == true

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Specifies the Bit position of the CWU within the NM PDU.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Specifies the Byte position of the CWU within the NM PDU.

*Description* This parameter defines if bus load reduction for the respective NM channel

dependency: CanNmBusLoadReductionActive = false if

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: only available if CanNmCarWakeUpRxEnabled == TRUE

CanNmBusLoadReductionEnabled == false

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Range* 0 .. 7 *Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Range* 0 .. 7 *Default value* -- *Post-Build Variant* false

*SWS Item* **ECUC\_CanNm\_00076 :** 

*Parent Container* CanNmChannelConfig

*Type* EcucIntegerParamDef

*Name* CanNmCarWakeUpBytePosition

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_CanNm\_00042 :** 

*Parent Container* CanNmChannelConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanNm\_00075 :**  *Name* CanNmCarWakeUpBitPosition

*Parent Container* CanNmChannelConfig

*Type* EcucIntegerParamDef

*Name* CanNmBusLoadReductionActive

is active or not.

96 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* If CWU filtering is supported, only the CWU bit within the NM PDU with

FALSE - CWU filtering is not supported TRUE - CWU filtering is supported

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: only available if CanNmCarWakeUpRxEnabled == TRUE CanNmCarWakeupBytePosition ≥ number of enabled system bytes (CBV,

source node identifier CanNmCarWakeUpFilterNodeId is considered as

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: only available if CanNmCarWakeUpRxEnabled == TRUE

*Multiplicity* 

*Class* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Post-Build Variant* 

*Class* 

*Range* 0 .. 255 *Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*SWS Item* **ECUC\_CanNm\_00078 :** 

*Parent Container* CanNmChannelConfig

*Type* EcucIntegerParamDef

*Name* CanNmCarWakeUpFilterNodeId

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

NID)

*Name* CanNmCarWakeUpFilterEnabled

CWU request.

*SWS Item* **ECUC\_CanNm\_00077 :** 

*Parent Container* CanNmChannelConfig

*Type* EcucBooleanParamDef

*Multiplicity Configuration* 

97 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

*Post-build time* --

*Description* Source node identifier for CWU filtering. If CWU filtering is supported, only

the CWU bit within the NM PDU with source node identifier CanNmCarWakeUpFilterNodeId is considered as CWU request.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: only available if CanNmCarWakeUpFilterEnabled == TRUE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Enables or disables support of CarWakeUp bit evaluation in received NM

FALSE - CarWakeUp not supported TRUE - CarWakeUp supported

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Channel-specific parameter to enable the dynamic PNC-to-channel-

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

dependency: Shall only be TRUE if

False: Dynamic PNC-to-channel-mapping is disabled True: Dynamic PNC-to-channel-mapping is enabled

CanNmDynamicPncToChannelMappingSupport is TRUE

CanNmImmediateNmTransmissions NM PDU transmissions.

*Name* CanNmDynamicPncToChannelMappingEnabled

mapping feature.

atp.Status=draft

**Tags:**

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_CanNm\_00074 :**  *Name* CanNmCarWakeUpRxEnabled

PDUs.

*Parent Container* CanNmChannelConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanNm\_00093 :** 

*Parent Container* CanNmChannelConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanNm\_00057 :** 

*Parent Container* CanNmChannelConfig

*Type* EcucFloatParamDef *Range* [0.001 .. 65.535]

*Name* CanNmImmediateNmCycleTime

98 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

*Description* Defines the immediate NM PDU cycle time in seconds which is used for

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

CanNmImmediateNmTransmissions = 0

"CanNmImmediateNmTransmissions > 0

*Description* Time offset in the periodic transmission node. It determines the start delay of the transmission. Specified in seconds.

dependency: This parameter is only valid if

*Description* Defines the number of immediate NM PDUs which shall be transmitted. If

CanNmImmediateNmTransmissions is greater one.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

the value is zero no immediate NM PDUs are transmitted. The cycle time of immeditate NM PDUs is defined by CanNmImmediateNmCycleTime.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

This parameter is only valid if CanNmPassiveModeEnabled is False.

"periodic transmission mode with bus load reduction" and is the basis for transmit scheduling in the "periodic transmission mode without bus load

dependency: If CanNmImmediateRestartEnabled = true then

If CanNmPnHandleMultipleNetworkRequests == True" then

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CanNm\_00056 :** 

*Parent Container* CanNmChannelConfig

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_CanNm\_00029 :**  *Name* CanNmMsgCycleOffset *Parent Container* CanNmChannelConfig

*Type* EcucFloatParamDef

*Range* [0 .. 65.535]

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CanNm\_00028 :**  *Name* CanNmMsgCycleTime *Parent Container* CanNmChannelConfig

*Name* CanNmImmediateNmTransmissions

*Class* 

99 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

*Description* Period of a NM PDU in seconds. It determines the periodic rate in the

dependency: Parameter value < CanNmMsgCycleTime

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: This parameter is only valid if CanNmPassiveModeEnabled

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: 0,5 \* CanNmMsgCycleTime ≤ CanNmMsgReducedTime <

monitors that a NM-PDU is transmitted successfully within this

*Pre-compile time* X VARIANT-PRE-COMPILE

Transmission Timeout Time and provides an error notification otherwise.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

reduction".

is False.

*SWS Item* **ECUC\_CanNm\_00043 :**  *Name* CanNmMsgReducedTime *Parent Container* CanNmChannelConfig

*Type* EcucFloatParamDef *Range* [0.001 .. 65.535]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

This parameter is only valid if

Otherwise this parameter is notused.

*Description* When using Partial Network and this timeout is defined then CanNm

CanNmBusLoadReductionEnabled == True and CanNmBusLoadReductionActive == True and CanNmPassiveModeEnabled == False

CanNmMsgCycleTime

*Description* Node specific bus cycle time in the periodic transmission mode with bus load reduction. Specified in seconds.

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_CanNm\_00030 :**  *Name* CanNmMsgTimeoutTime *Parent Container* CanNmChannelConfig

*Type* EcucFloatParamDef *Range* [0.001 .. 65.535]

*Type* EcucFloatParamDef *Range* [0.001 .. 65.535]

*Scope / Dependency* scope: ECU

100 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: Only valid if CanNmNodeIdEnabled is set to TRUE If CanNmPassiveModeEnabled == True then CanNmNodeDetection =

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: This parameter is only valid if CanNmNodeIdEnabled ==

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: calculationFormula = Equal(NmNodeIdEnabled)

dependency: CanNmMsgTimeoutTime < CanNmMsgCycleTime

This parameter is only valid if CanNmPassiveModeEnabled and

CanNmImmediateTxConfEnabled are set to FALSE and

*Post-build time* --

CanNmPnEnabled is set to TRUE.

*Description* Precompile time switch to enable the node detection feature.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Pre-processor switch for enabling the source node identifier.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Scope / Dependency* scope: ECU

*Name* CanNmNodeId

*SWS Item* **ECUC\_CanNm\_00088 :**  *Name* CanNmNodeDetectionEnabled

*Parent Container* CanNmChannelConfig

*Type* EcucBooleanParamDef

False

True

*SWS Item* **ECUC\_CanNm\_00090 :**  *Name* CanNmNodeIdEnabled *Parent Container* CanNmChannelConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanNm\_00031 :** 

*Parent Container* CanNmChannelConfig *Description* Node identifier of local node.

*Type* EcucIntegerParamDef

101 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

POST-BUILD

POST-BUILD

The value of the parameter represents the location of the Control Bit Vector in the NM PDU (CanNmPduByte0 means byte 0, CanNmPduByte1 means byte 1, CanNmPduOff means source node identifier is not part of the NM PDU)

*SWS Item* **ECUC\_CanNm\_00026 :** *Name* CanNmPduCbvPosition *Parent Container* CanNmChannelConfig

*Type* EcucEnumerationParamDef

scope: ECU

*SWS Item* **ECUC\_CanNm\_00025 :**  *Name* CanNmPduNidPosition *Parent Container* CanNmChannelConfig

NM PDU)

*Type* EcucEnumerationParamDef

scope: ECU

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Configuration* 

*Value* 

*Class*

*Scope / Dependency* 

*Description* Defines the position of the control bit vector within the NM PDU.

*Range* CANNM\_PDU\_BYTE\_0 Byte 0 is used

ImplementationType: CanNm\_PduPositionType

*Post-build time* --

then CanNmPduCbvPosition != CANNM\_PDU\_OFF

*Description* Defines the position of the source node identifier within the NM PDU.

ImplementationType: CanNm\_PduPositionType

*Post-build time* --

CanNmPduNidPosition != CANNM\_PDU\_OFF

CANNM\_PDU\_BYTE\_1 Byte 1 is used

CANNM\_PDU\_OFF Node Identification is not used

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

dependency: CanNmPduCbvPosition; If CanNmNodeIdEnabled == true then

if(CanNmPduNidPosition != CANNM\_PDU\_OFF && CanNmPduCbvPosition != CANNM\_PDU\_OFF) then CanNmPduNidPosition != CanNmPduCbvPosition

*Range* CANNM\_PDU\_BYTE\_0 Byte 0 is used

CANNM\_PDU\_BYTE\_1 Byte 1 is used

CANNM\_PDU\_OFF Control Bit Vector is not used

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

dependency: CanNmPduNidPosition; If CanNmNodeDetectionEnabled == true

if(CanNmPduCbvPosition != CANNM\_PDU\_OFF && CanNmPduNidPosition != CANNM\_PDU\_OFF) then CanNmPduCbvPosition != CanNmPduNidPosition

if(CanNmPduCbvPosition != CANNM\_PDU\_OFF && CanNmPduNidPosition == CANNM\_PDU\_OFF) then CanNmPduCbvPosition = CANNM\_PDU\_BYTE0

The value of the parameter represents the location of the source node identifier in the NM PDU (CANNM\_PDU\_BYTE\_0 means byte 0, CANNM\_PDU\_BYTE\_1 means byte 1, CANNM\_PDU\_OFF means source node identifier is not part of the

102 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

if(CanNmPduNidPosition != CANNM\_PDU\_OFF && CanNmPduCbvPosition == CANNM\_PDU\_OFF) then CanNmPduNidPosition = CANNM\_PDU\_BYTE0

> *Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: only valid if CanNmGlobalPnSupport == true

*Pre-compile time* X VARIANT-PRE-COMPILE

dependency: only valid if CanNmGlobalPnSupport == true

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

false: Partial networking Range not supported

true: Partial networking supported

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Specifies if CanNm calculates the PN request information for external

false: PN request are not calculated true: PN request are calculated

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

requests. (ERA)

*SWS Item* **ECUC\_CanNm\_00066 :**  *Name* CanNmPnEnabled *Parent Container* CanNmChannelConfig

*Type* EcucBooleanParamDef

*Multiplicity* 0..1

*Default value* false

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*SWS Item* **ECUC\_CanNm\_00073 :** 

*Parent Container* CanNmChannelConfig

*Type* EcucBooleanParamDef

*Name* CanNmPnHandleMultipleNetworkRequests

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_CanNm\_00067 :**  *Name* CanNmPnEraCalcEnabled *Parent Container* CanNmChannelConfig

*Type* EcucBooleanParamDef

*Post-Build Variant* 

*Class* 

*Description* Enables or disables support of partial networking.

103 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

*Description* Specifies if CanNm performs an additional transition from Network Mode to Repeat Message State (true) or not (false).

*Pre-compile time* X VARIANT-PRE-COMPILE

dependency: only valid if CanNmGlobalPnSupport == true

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

other nodes are ready to sleep.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

CanNmImmediateNmCycleTime

CanNmRemoteSleepIndTime is only required if

CanNmRemoteSleepIndEnabled = true

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

It defines the time in seconds how long it shall take to recognize that all

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: CanNmRemoteSleepIndTime ≥ CanNmMsgCycleTime

It defines the time in seconds how long the NM shall stay in the Repeat

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: CanNmRepeatMessageTime = n \* CanNmMsgCycleTime; CanNmRepeatMessageTime > CanNmImmediateNmTransmissions \*

Typically it should be equal to: n \* CanNmMsgCycleTime, where n denotes the number of NM PDUs that are normally sent in the Repeat Message

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CanNm\_00022 :**  *Name* CanNmRepeatMessageTime *Parent Container* CanNmChannelConfig

*Type* EcucFloatParamDef

*Range* [0 .. 65.535]

*Scope / Dependency* scope: local

*Description* Timeout for Repeat Message State.

Message State.

*SWS Item* **ECUC\_CanNm\_00023 :**  *Name* CanNmRemoteSleepIndTime *Parent Container* CanNmChannelConfig

*Type* EcucFloatParamDef *Range* [0.001 .. 65.535]

*Description* Timeout for Remote Sleep Indication.

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

104 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

The value of n decremented by one determines the amount of lost NM

that Repeat Message State is transient what implicates that it is left immediately after entrance and in result no start-up stability is guaranteed

The value 0 denotes that no Repeat Message State is configured. It means

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

CanNmPassiveModeEnabled == TRUE or (CanNmNodeDetectionEnabled

== FALSE && CanNmDynamicPncToChannelMappingEnabled ==

CanNmWaitBusSleepTime. If this parameter is enabled Prepare Bus-Sleep Mode can only be left if ECU is powered off or any restart reason

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

synchronized PNC shutdown across a PN topology. This is only used for ECUs in the role of a top-level PNC coordinator or intermediate PNC coordinator. Thus, the PNC gateway functionality is enabled and therefore

PDUs that can be tolerated by the node detection procedure.

and no node detection procedure is possible.

*Description* Enable/disable the notification that a RepeatMessageRequest bit has been

dependency: CanNmRepeatMsgIndEnabled = FALSE if

CanNmDynamicPncToChannelMappingEnabled == TRUE.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

CanNmRepeatMsgIndEnabled = TRUE if

*Description* If this parameter is disabled Prepare Bus-Sleep Mode is left after

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Specifies if CanNm handle PN shutdown messages to support a

ERA calculation is used.

State.

received.

FALSE).

applies.

*Name* CanNmSynchronizedPncShutdownEnabled

*SWS Item* **ECUC\_CanNm\_00092 :**  *Name* CanNmStayInPbsEnabled *Parent Container* CanNmChannelConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanNm\_00097 :** 

*Parent Container* CanNmChannelConfig

*SWS Item* **ECUC\_CanNm\_00089 :**  *Name* CanNmRepeatMsgIndEnabled

*Parent Container* CanNmChannelConfig

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: ECU

105 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

FALSE: synchronized PNC shutdown is disabled

TRUE: synchronized PNC shutdown is enabled

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

transition into the Prepare Bus-Sleep Mode is initiated.

dependency: CanNmTimeoutTime > CanNmMsgCycleTime

dependency: Only available if CanNmPnEnabled == TRUE and

It denotes the time in seconds how long the NM shall stay in the Ready

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

It denotes the time in seconds how long the NM shall stay in the Prepare Bus-Sleep Mode before transition into Bus-Sleep Mode shall take place.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Tags:**

*Type* EcucBooleanParamDef

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CanNm\_00020 :**  *Name* CanNmTimeoutTime *Parent Container* CanNmChannelConfig

*Type* EcucFloatParamDef *Range* [0.002 .. 65.535]

*Description* Network Timeout for NM PDUs.

Sleep State before

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CanNm\_00021 :**  *Name* CanNmWaitBusSleepTime *Parent Container* CanNmChannelConfig

*Type* EcucFloatParamDef *Range* [0.001 .. 65.535]

*Description* Timeout for bus calm down phase.

*Post-Build Variant* 

*Class* 

atp.Status=draft

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

It shall be equal for all nodes in the cluster. It shall be greater than CanNmMsgCycleTime.

CanNmPnEraCalcEnabled == TRUE.

106 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

dependency: It shall be equal for all nodes in the cluster.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

It shall be long enough to make all Tx-buffer empty.

*Description* This reference points to the unique channel defined by the ComMChannel

and provides access to the unique channel index value in

mandatory.

ComMChannelId.

*Type* Symbolic name reference to [ ComMChannel ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Reference to a Pdu in the COM-Stack. The SduRef is required for every

CanNm Channel, because ERA is reported per channel.

*Pre-compile time* X VARIANT-PRE-COMPILE

dependency: only valid if CanNmPnEraCalcEnabled == true

are used for the CanNm Channel.

This container is only available if

CanNmComUserDataSupport is enabled.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

This optional container is used to configure the UserNm PDU.

*SWS Item* **ECUC\_CanNm\_00018 :** 

*Parent Container* CanNmChannelConfig

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

CanNmUserDataTxPdu 0..1

<span id="page-106-0"></span>**10.2.6 CanNmRxPdu**

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_CanNm\_00038 :** 

*Parent Container* CanNmChannelConfig

*Container Name* CanNmRxPdu

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

*Class* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CanNm\_00079 :**  *Name* CanNmPnEraRxNSduRef *Parent Container* CanNmChannelConfig

*Type* Reference to [ Pdu ]

*Name* CanNmComMNetworkHandleRef

In case CanNmStayInPbsEnabled is disabled this parameter shall be

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

107 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

*Description* This container is used to configure the Rx PDU properties that are used for

CanNmRxPdu 1..\* This container is used to configure the Rx PDU properties that

CanNmTxPdu 0..1 This container contains the CanNmTxConfirmationPduId and the CanNmTxPduRef.

the CanNm Channel.

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter defines the Rx PDU ID of the CanIf L-PDU range that is associated with this CanNm channel.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Description* Reference to the global PDU that is used by this CanNm channel.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This container contains the CanNmTxConfirmationPduId and the

CanNmTxPdu to the LowerLayer.

*Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

CanNmTxPduRef.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

<span id="page-107-0"></span>**10.2.7 CanNmTxPdu**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Container Name* CanNmTxPdu

*Parent Container* CanNmTxPdu

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_CanNm\_00039 :** 

*Name* CanNmRxPduRef *Parent Container* CanNmRxPdu

*Type* Reference to [ Pdu ]

*SWS Item* **ECUC\_CanNm\_00036 :** 

*SWS Item* **ECUC\_CanNm\_00048 :**  *Name* CanNmTxConfirmationPduId

*Parent Container* CanNmChannelConfig

*SWS Item* **ECUC\_CanNm\_00054 :** 

*Name* CanNmRxPduId *Parent Container* CanNmRxPdu

108 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

*Description* Handle Id to be used by the Lower Layer to confirm the transmission of the

*SWS Item* **ECUC\_CanNm\_00037 :** 

*Description* The reference to the common PDU structure.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This optional container is used to configure the UserNm PDU. This

*Description* This parameter defines the Handle ID of the NM User Data I-PDU.

*Link time* -- *Post-build time* --

*Description* Reference to the NM User Data I-PDU in the global PDU collection.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X All Variants

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

container is only available if CanNmComUserDataSupport is enabled.

*Name* CanNmTxPduRef *Parent Container* CanNmTxPdu

*Type* Reference to [ Pdu ]

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

<span id="page-108-1"></span>**10.2.9 CanNmPnInfo**

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_CanNm\_00046 :**  *Name* CanNmTxUserDataPduRef *Parent Container* CanNmUserDataTxPdu

*Type* Reference to [ Pdu ]

*SWS Item* **ECUC\_CanNm\_00071 :** 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-108-0"></span>**10.2.8 CanNmUserDataTxPdu**

*SWS Item* **ECUC\_CanNm\_00045 :**  *Container Name* CanNmUserDataTxPdu *Parent Container* CanNmChannelConfig

*SWS Item* **ECUC\_CanNm\_00047 :**  *Name* CanNmTxUserDataPduId *Parent Container* CanNmUserDataTxPdu

109 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: only valid if CanNmGlobalPnSupport == true

dependency: only valid if CanNmGlobalPnSupport == true

*Container Name* CanNmPnInfo *Parent Container* CanNmGlobalConfig

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 1 .. 63 *Default value* 1 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-109-0"></span>**10.2.10 CanNmPnFilterMaskByte**

*Parent Container* CanNmPnInfo

*SWS Item* **ECUC\_CanNm\_00069 :**  *Container Name* CanNmPnFilterMaskByte

*SWS Item* **ECUC\_CanNm\_00063 :**  *Name* CanNmPnFilterMaskByteIndex *Parent Container* CanNmPnFilterMaskByte

*Description* PN information configuration

byte array.

*Range* 1 .. 63 *Default value* 1 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Description* PN information configuration

*Description* Specifies the length of the PN request information in the NM PDU.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Specifies the offset of the PN request information in the NM PDU.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Container Name Multiplicity Scope / Dependency*  CanNmPnFilterMaskByte 1..63 PN information configuration

*SWS Item* **ECUC\_CanNm\_00061 :**  *Name* CanNmPnInfoLength *Parent Container* CanNmPnInfo

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_CanNm\_00060 :**  *Name* CanNmPnInfoOffset *Parent Container* CanNmPnInfo

*Type* EcucIntegerParamDef

110 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

*Description* Index of the filter mask byte. Specifies the position within the filter mask

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: only valid if CanNmGlobalPnSupport == true; CanNmPnFilterMaskByteIndex < CanNmPnInfoLength

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: only valid if CanNmGlobalPnSupport == true

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_CanNm\_00064 :**  *Name* CanNmPnFilterMaskByteValue *Parent Container* CanNmPnFilterMaskByte

*Type* EcucIntegerParamDef

*Description* Parameter to configure the filter mask byte.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral*

*Range* 0 .. 63 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 1

*No Included Containers* 

*[\[10\].](#page-10-5)*

*Range* 0 .. 255 *Default value* 0 *Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-110-0"></span>**10.3Published parameters**

111 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

<span id="page-111-0"></span>**11 Examples**

<span id="page-111-1"></span>**reduction**

to T (see Figure 11-3).

**Figure 11-1Example for Bus Load Reduction**

**11.1 Example of periodic transmission mode with bus load** 

node on the bus only node 3 is sending messages with CanNmMsgCycleTime.

Three nodes are connected to the bus and are in "normal operation" state. The nodes (Node 1 and Node 2) with the smallest CanNmMsgReducedTime are sending alternating their Network Management PDUs. After a while node 1 goes into "ready sleep" state. Now node 2 and node 3 are sending alternating Network Management PDU. After a while also node 2 goes into "ready sleep" state. Since node 3 is the last

112 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

<span id="page-111-2"></span>**11.2Example timing behavior for Network Management PDUs**

Figure 11-5. Each dot in Figure 11-5 denotes restart of the NM-Timeout Timer.

**Figure 11-2 Example for 3 ECUs connected to a network**

Assume an example network of three nodes 1, 2, 3 (see also Figure 11-2). Nodes specific cycle offsets are equal respectively to t1 < t2 < t3 < T. NM cycle time is equal

Network Management PDUs sent on the bus within the Repeat Message State are presented in the Figure 11-4, and within the Normal Operation / Ready Sleep State in

113 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

**Figure 11-3 Example for NM Transmission Start of different ECUs**

**Figure 11-4 Example for NM Transmission Handling of multiple ECUs**

**Figure 11-5 Example for NM Timeout Handling**

<span id="page-113-0"></span>**12 Not applicable requirements**

SRS\_BSW\_00347, SRS\_BSW\_00314)

SWS.⌋ (SRS\_BSW\_00425, SRS\_BSW\_00427)

(SRS\_BSW\_00416)

(SRS\_BSW\_00426)

(SRS\_BSW\_00432)

(SRS\_BSW\_00336)

**[SWS\_CanNm\_NA\_0]** ⌈This specification item references requirements that are not

**[SWS\_CanNm\_NA\_1]** ⌈This specification item references requirements that are not applicable, because CanNm does not implement any interrupts, is not a driver or MCAL abstraction layer or has any direct access to OS.⌋ (SRS\_BSW\_00375, SRS\_BSW\_00424, SRS\_BSW\_00429, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00413,

**[SWS\_CanNm\_NA\_2]** ⌈This specification item references requirements that are not

**[SWS\_CanNm\_NA\_3]** ⌈This specification item references requirements that are not

**[SWS\_CanNm\_NA\_4]** ⌈This specification item references requirements that are not

**[SWS\_CanNm\_NA\_5]** ⌈This specification item references requirements that are not

**[SWS\_CanNm\_NA\_6]** ⌈This specification item references requirements that are not

**[SWS\_CanNm\_NA\_7]** ⌈This specification item references requirements that are not

**[SWS\_CanNm\_NA\_8]** ⌈This specification item references requirements that are not applicable, because it is no requirement against CanNm SWS or only against ECUC

applicable, because CanNm does not report any DEM errors⌋ (SRS\_BSW\_00417)

applicable, because CanNm does not propagate data through different layers.⌋

applicable, because BSW module description template is not part of the CanNm

applicable, because CanNm does not share any data with other BSW.⌋

applicable, because CanNm does not have any shutdown functionality.⌋

elements.⌋ (SRS\_BSW\_00160, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00341, SRS\_BSW\_00334, SRS\_Nm\_00043, SRS\_Nm\_00044, SRS\_Nm\_00048, SRS\_Nm\_00142, SRS\_Nm\_00143, SRS\_Nm\_00145,

applicable, because CanNm does not influence sequence of module initialization.⌋

applicable, because CanNm has no interdepencies to SW Components.⌋

(SRS\_BSW\_00170, SRS\_BSW\_00168, SRS\_BSW\_00423)

114 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement 

SRS\_Nm\_00146, SRS\_Nm\_00147, SRS\_Nm\_00148, SRS\_Nm\_00149, SRS\_Nm\_00150, SRS\_Nm\_00154, SRS\_Nm\_02508, SRS\_Nm\_02514, SRS\_Nm\_02515, SRS\_Nm\_02525, SRS\_Nm\_02526, SRS\_Nm\_02530, SRS\_Nm\_02531, SRS\_Nm\_02532, SRS\_Nm\_02533, SRS\_Nm\_02534,

SRS\_Nm\_02535, SRS\_Nm\_02537)

115 of 115 Document ID 13: AUTOSAR\_SWS\_CANNetworkManagement